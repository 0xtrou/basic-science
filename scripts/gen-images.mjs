#!/usr/bin/env node
// Generates one editorial 3D illustration per lesson through the gateway image model, then converts it to WebP.
// Usage: node scripts/gen-images.mjs [--in build/knowledge.json] [--out web/static/assets/img/lessons] [--only a,b]
//          [--force] [--size 1024x1024] [--quality medium] [--api-url URL] [--src-dir build/images-src]
//          [--backoff-ms 1000] [--selftest]
// Env: SOLO_ENGINEER_API_URL (ends in /v1), SOLO_ENGINEER_API_KEY (Bearer, never printed), IMAGE_MODEL.
import fs from 'node:fs';
import http from 'node:http';
import os from 'node:os';
import path from 'node:path';
import { spawn, spawnSync } from 'node:child_process';
import { fileURLToPath } from 'node:url';

const SELF = fileURLToPath(import.meta.url);
const ROOT = path.resolve(path.dirname(SELF), '..');
const STYLE = 'Refined modern 3D illustration for a general science course read by adults of all ages: accurate scientific proportions and detail, believable materials (glass, brushed metal, matte ceramic, liquids), soft studio lighting, calm muted palette with a few warm accents, plain warm cream background, one centred subject with a few supporting objects, editorial and elegant. No cartoon faces, no toys, no mascots, no childish style, no text, no letters, no numbers, no logos, no watermark.';
const PY_WEBP = "import sys,io\nfrom PIL import Image\nim=Image.open(io.BytesIO(sys.stdin.buffer.read())).convert('RGB').resize((640,640),Image.LANCZOS)\nim.save(sys.argv[1],'WEBP',quality=82,method=6)";
const TIMEOUT_MS = 300000;
const MAX_RETRY_AFTER_MS = 60000;
const USAGE_RE = /usage limit|quota|exceeded your current/i;
const VALUE_FLAGS = ['--in', '--out', '--only', '--size', '--quality', '--api-url', '--src-dir', '--backoff-ms'];
const BOOL_FLAGS = ['--force', '--selftest'];

let secret = ''; // the API key; every string that reaches stdout/stderr passes through redact()
function redact(s) { const str = String(s); return secret ? str.split(secret).join('[REDACTED]') : str; }
function say(msg) { console.log(redact(msg)); }
function warn(msg) { console.error(redact(msg)); }
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

class UsageLimit extends Error {}
class Failure extends Error {}

function parseArgs(argv) {
  const opts = {};
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    const key = a.slice(2).replace(/-(\w)/g, (_, c) => c.toUpperCase());
    if (BOOL_FLAGS.includes(a)) { opts[key] = true; continue; }
    if (VALUE_FLAGS.includes(a) && i + 1 < argv.length) { opts[key] = argv[++i]; continue; }
    throw new Error(`unknown or incomplete argument: ${a}`);
  }
  return opts;
}

function imagesEndpoint(raw) {
  let base = String(raw).trim().replace(/\/+$/, '');
  if (base.endsWith('/images/generations')) base = base.slice(0, -'/images/generations'.length).replace(/\/+$/, '');
  return base + '/images/generations';
}

function promptFor(entry) {
  return `Illustration of "${entry.title.en}": ${entry.summary.en} ${STYLE}`;
}

// Returns PNG bytes. Throws UsageLimit (stop the run) or Failure (this lesson only).
async function requestImage({ endpoint, key, model, prompt, size, quality, backoffMs }) {
  let lastErr = '';
  for (let attempt = 0; attempt < 3; attempt++) {
    let delay = backoffMs * 2 ** attempt;
    let res;
    try {
      res = await fetch(endpoint, {
        method: 'POST',
        headers: { 'content-type': 'application/json', authorization: `Bearer ${key}` },
        body: JSON.stringify({ model, prompt, size, n: 1, quality }),
        signal: AbortSignal.timeout(TIMEOUT_MS),
      });
    } catch (e) {
      lastErr = `network ${e.name}: ${e.message}`;
      if (attempt < 2) await sleep(delay);
      continue;
    }
    const text = await res.text().catch(() => '');
    if (res.status === 429 && USAGE_RE.test(text)) throw new UsageLimit(text);
    if (res.ok) {
      let json = null;
      try { json = JSON.parse(text); } catch { /* handled below */ }
      const item = json?.data?.[0];
      if (item?.b64_json) return Buffer.from(item.b64_json, 'base64');
      if (item?.url) {
        const img = await fetch(item.url, { signal: AbortSignal.timeout(TIMEOUT_MS) });
        if (!img.ok) throw new Failure(`image download HTTP ${img.status}`);
        return Buffer.from(await img.arrayBuffer());
      }
      throw new Failure(`no image in response: ${text.slice(0, 200)}`);
    }
    if (res.status === 429 || res.status >= 500) {
      lastErr = `HTTP ${res.status}`;
      const ra = Number(res.headers.get('retry-after'));
      if (Number.isFinite(ra) && ra >= 0) delay = Math.min(ra * 1000, MAX_RETRY_AFTER_MS);
      if (attempt < 2) await sleep(delay);
      continue;
    }
    throw new Failure(`HTTP ${res.status} ${text.slice(0, 200)}`);
  }
  throw new Failure(`gave up after 3 attempts (${lastErr})`);
}

// Writes <outDir>/<slug>.webp via Pillow, then ImageMagick. Falls back to <slug>.png. Returns 'webp' or null.
function writeImage(png, outDir, slug) {
  fs.mkdirSync(outDir, { recursive: true });
  const webp = path.join(outDir, `${slug}.webp`);
  const tmp = `${webp}.tmp`;
  fs.rmSync(tmp, { force: true });
  const py = spawnSync('python3', ['-I', '-c', PY_WEBP, tmp], { input: png });
  if (py.status === 0 && fs.existsSync(tmp)) { fs.renameSync(tmp, webp); return 'webp'; }
  fs.rmSync(tmp, { force: true });
  const cv = spawnSync('convert', ['png:-', '-resize', '640x640', '-quality', '82', `webp:${tmp}`], { input: png });
  if (cv.status === 0 && fs.existsSync(tmp)) { fs.renameSync(tmp, webp); return 'webp'; }
  fs.rmSync(tmp, { force: true });
  const pngPath = path.join(outDir, `${slug}.png`);
  fs.writeFileSync(`${pngPath}.tmp`, png);
  fs.renameSync(`${pngPath}.tmp`, pngPath);
  return null;
}

async function main() {
  const opts = parseArgs(process.argv.slice(2));
  if (opts.selftest) return selftest();

  const inFile = path.resolve(opts.in ?? path.join(ROOT, 'build/knowledge.json'));
  const outDir = path.resolve(opts.out ?? path.join(ROOT, 'web/static/assets/img/lessons'));
  const srcDir = path.resolve(opts.srcDir ?? path.join(ROOT, 'build/images-src'));
  const size = opts.size ?? '1024x1024';
  const quality = opts.quality ?? 'medium';
  const model = process.env.IMAGE_MODEL || 'codex/gpt-image-2';
  const backoffMs = Number(opts.backoffMs ?? 1000);
  const apiUrl = opts.apiUrl ?? process.env.SOLO_ENGINEER_API_URL;
  const key = process.env.SOLO_ENGINEER_API_KEY;
  secret = key ?? '';

  const missing = [];
  if (!apiUrl) missing.push('SOLO_ENGINEER_API_URL');
  if (!key) missing.push('SOLO_ENGINEER_API_KEY');
  if (missing.length) {
    say(`${missing.join(' / ')} ${missing.length > 1 ? 'are' : 'is'} not set; nothing generated`);
    return;
  }

  const doc = JSON.parse(fs.readFileSync(inFile, 'utf8'));
  if (!Array.isArray(doc.plan)) throw new Error(`no plan array in ${inFile}`);
  const only = opts.only ? new Set(opts.only.split(',').map((s) => s.trim()).filter(Boolean)) : null;
  const known = new Set(doc.plan.map((l) => l.slug));
  for (const s of only ?? []) if (!known.has(s)) warn(`warn: unknown slug ${s}`);

  const todo = [];
  let skipped = 0;
  for (const l of doc.plan.filter((l) => !only || only.has(l.slug))) {
    if (!opts.force && fs.existsSync(path.join(outDir, `${l.slug}.webp`))) {
      say(`skip ${l.slug} (exists)`);
      skipped++;
    } else {
      todo.push(l);
    }
  }

  const endpoint = imagesEndpoint(apiUrl);
  let generated = 0;
  let errors = 0;
  for (let i = 0; i < todo.length; i++) {
    const l = todo[i];
    const t0 = Date.now();
    try {
      if (!l.title?.en || !l.summary?.en) throw new Failure('lesson lacks title.en or summary.en');
      const png = await requestImage({ endpoint, key, model, prompt: promptFor(l), size, quality, backoffMs });
      fs.mkdirSync(srcDir, { recursive: true });
      fs.writeFileSync(path.join(srcDir, `${l.slug}.png`), png);
      const kind = writeImage(png, outDir, l.slug);
      generated++;
      say(`gen  ${l.slug} (${((Date.now() - t0) / 1000).toFixed(1)} s)`);
      if (!kind) warn(`warn: no WebP converter (python3 with Pillow, or ImageMagick convert); kept ${path.join(outDir, l.slug + '.png')}; the renderer ignores PNG`);
    } catch (e) {
      if (e instanceof UsageLimit) {
        say(`usage limit reached; stopped after ${generated} generated, ${todo.length - i} left (rerun later)`);
        break;
      }
      errors++;
      warn(`ERR ${l.slug}: ${e.message}`);
    }
  }
  say(`images: ${generated} generated, ${skipped} skipped, ${errors} errors`);
}

function hasConverter() {
  return spawnSync('python3', ['-I', '-c', 'import PIL']).status === 0 || spawnSync('convert', ['-version']).status === 0;
}

function isWebp(file) {
  const b = fs.readFileSync(file);
  return b.toString('ascii', 0, 4) === 'RIFF' && b.toString('ascii', 8, 12) === 'WEBP';
}

function walk(dir) {
  return fs.readdirSync(dir, { withFileTypes: true }).flatMap((d) => {
    const p = path.join(dir, d.name);
    return d.isDirectory() ? walk(p) : [p];
  });
}

function runChild(args, env) {
  return new Promise((resolve) => {
    const child = spawn(process.execPath, [SELF, ...args], { env });
    let out = '';
    child.stdout.on('data', (d) => { out += d; });
    child.stderr.on('data', (d) => { out += d; });
    child.on('close', (code) => resolve({ code, out }));
  });
}

async function selftest() {
  const KEY = 'SECRET-KEY-123';
  const PNG_B64 = 'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==';
  const expect = (cond, msg) => { if (!cond) throw new Error(msg); };
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'gen-images-selftest-'));
  const inFile = path.join(dir, 'knowledge.json');
  const outDir = path.join(dir, 'lessons');
  const srcDir = path.join(dir, 'images-src');
  const scripted = { 'Alpha lesson': [500, 200], 'Beta lesson': [429], 'Gamma lesson': [200] };
  const seen = [];
  const counts = new Map();
  const server = http.createServer((req, res) => {
    let raw = '';
    req.on('data', (c) => { raw += c; });
    req.on('end', () => {
      if (req.method !== 'POST' || req.url !== '/v1/images/generations') { res.writeHead(404).end('{}'); return; }
      const body = JSON.parse(raw);
      const title = Object.keys(scripted).find((t) => body.prompt.includes(`"${t}"`));
      if (!title) { res.writeHead(400).end('{}'); return; }
      seen.push({ title, auth: req.headers.authorization, body });
      const n = counts.get(title) ?? 0;
      counts.set(title, n + 1);
      const list = scripted[title];
      const status = list[Math.min(n, list.length - 1)];
      const json = { 'content-type': 'application/json' };
      if (status === 200) res.writeHead(200, json).end(JSON.stringify({ data: [{ b64_json: PNG_B64 }] }));
      else if (status === 429) res.writeHead(429, json).end('{"error":{"message":"You exceeded your usage limit"}}');
      else res.writeHead(status, json).end('{"error":"boom"}');
    });
  });
  await new Promise((r) => server.listen(0, '127.0.0.1', r));
  const base = `http://127.0.0.1:${server.address().port}/v1`;
  const plan = [
    { slug: 'alpha', title: { vi: 'Alpha', en: 'Alpha lesson' }, summary: { vi: 'a', en: 'Alpha summary.' } },
    { slug: 'beta', title: { vi: 'Beta', en: 'Beta lesson' }, summary: { vi: 'b', en: 'Beta summary.' } },
    { slug: 'gamma', title: { vi: 'Gamma', en: 'Gamma lesson' }, summary: { vi: 'g', en: 'Gamma summary.' } },
  ];
  fs.writeFileSync(inFile, JSON.stringify({ plan }));
  const env = { ...process.env, SOLO_ENGINEER_API_KEY: KEY, SOLO_ENGINEER_API_URL: base };
  delete env.IMAGE_MODEL;
  const common = ['--in', inFile, '--out', outDir, '--src-dir', srcDir, '--backoff-ms', '1'];
  const alphaWebp = path.join(outDir, 'alpha.webp');
  const converter = hasConverter();
  const outputs = [];
  let failure = null;
  try {
    // Run 1: alpha 500 then 200; beta hits the usage limit and the run stops before gamma.
    const r1 = await runChild([...common, '--api-url', base], env);
    outputs.push(r1.out);
    expect(r1.code === 0, `run 1 exit code ${r1.code}`);
    expect(r1.out.includes('usage limit reached; stopped after 1 generated, 2 left'), 'run 1 did not stop on usage limit');
    expect(JSON.stringify(seen.map((s) => s.title)) === JSON.stringify(['Alpha lesson', 'Alpha lesson', 'Beta lesson']),
      `run 1 request order ${JSON.stringify(seen.map((s) => s.title))}`);
    for (const s of seen) {
      expect(s.auth === `Bearer ${KEY}`, 'authorization header wrong');
      expect(s.body.model === 'codex/gpt-image-2', `model ${s.body.model}`);
      expect(s.body.prompt.startsWith(`Illustration of "${s.title}": `), 'prompt prefix');
      expect(!/toy|plastic|cute/i.test(s.body.prompt.replace(/no toys/i, "")), 'adult style');
      expect(s.body.prompt.endsWith(' ' + STYLE), 'prompt STYLE suffix');
      expect(s.body.size === '1024x1024' && s.body.n === 1 && s.body.quality === 'medium', 'size/n/quality');
      expect(!('response_format' in s.body), 'response_format must not be sent');
    }
    if (converter) {
      expect(fs.existsSync(alphaWebp) && isWebp(alphaWebp), 'alpha.webp missing or not WEBP');
    } else {
      expect(r1.out.includes('no WebP converter'), 'missing no-converter warning');
      expect(fs.existsSync(path.join(outDir, 'alpha.png')), 'alpha.png fallback missing');
    }
    expect(!fs.existsSync(path.join(outDir, 'gamma.webp')) && !fs.existsSync(path.join(outDir, 'gamma.png')), 'gamma was generated');

    // Run 2: alpha exists, so no request at all (with a converter).
    const before2 = seen.length;
    const r2 = await runChild([...common, '--only', 'alpha', '--api-url', base], env);
    outputs.push(r2.out);
    expect(r2.code === 0, `run 2 exit code ${r2.code}`);
    if (converter) {
      expect(r2.out.includes('skip alpha (exists)'), 'run 2 did not skip');
      expect(seen.length === before2, 'run 2 made a request');
    }

    // Run 3: --force regenerates alpha once; the full /images/generations URL form is accepted.
    const before3 = seen.length;
    const r3 = await runChild([...common, '--force', '--only', 'alpha', '--api-url', `${base}/images/generations`], env);
    outputs.push(r3.out);
    expect(r3.code === 0, `run 3 exit code ${r3.code}`);
    expect(seen.length === before3 + 1, `run 3 made ${seen.length - before3} requests, expected 1`);
    if (converter) expect(isWebp(alphaWebp), 'run 3 alpha.webp not WEBP');

    // Run 4: no env vars, nothing generated, exit 0.
    const bare = { ...process.env };
    delete bare.SOLO_ENGINEER_API_KEY;
    delete bare.SOLO_ENGINEER_API_URL;
    delete bare.IMAGE_MODEL;
    const r4 = await runChild(common, bare);
    outputs.push(r4.out);
    expect(r4.code === 0, `run 4 exit code ${r4.code}`);
    expect(r4.out.includes('SOLO_ENGINEER_API_URL / SOLO_ENGINEER_API_KEY are not set; nothing generated'), 'run 4 message');

    for (const o of outputs) expect(!o.includes(KEY), 'API key appears in console output');
    for (const f of walk(dir)) expect(!fs.readFileSync(f).includes(Buffer.from(KEY)), `API key found in ${f}`);
  } catch (e) {
    failure = e;
  } finally {
    server.close();
    fs.rmSync(dir, { recursive: true, force: true });
  }
  if (failure) {
    console.log(`SELFTEST FAILED: ${failure.message}`);
    process.exitCode = 1;
  } else {
    console.log('SELFTEST OK');
  }
}

main().catch((e) => {
  warn(`ERR: ${e.message}`);
  process.exitCode = 1;
});
