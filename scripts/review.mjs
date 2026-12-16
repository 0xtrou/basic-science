#!/usr/bin/env node
// LLM fact check of every lesson. Reads build/knowledge.json, writes build/review/. Never edits Lean, dist/ or web/.
import fs from 'node:fs';
import path from 'node:path';
import os from 'node:os';
import http from 'node:http';
import { spawn } from 'node:child_process';
import { fileURLToPath } from 'node:url';
import { formatQuantity } from '../web/static/assets/js/format.js';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const DEFAULT_MODEL = 'auto/best-reasoning';
const MAX_ATTEMPTS = 4;
const MAX_DELAY_MS = 30000;
const MAX_RETRY_AFTER_S = 60;
const SEV_ORDER = { error: 0, warning: 1, note: 2 };
const USAGE = 'usage: node scripts/review.mjs [--in F] [--out D] [--only a,b] [--concurrency N] [--timeout-s S] [--backoff-ms MS] [--api-url URL] [--selftest]';
const NOT_RUN = 'Not run: SOLO_ENGINEER_API_URL / SOLO_ENGINEER_API_KEY are not set.';
const SYSTEM = 'You are a careful science editor. You check one bilingual (Vietnamese and English) lesson written for general readers against the pre-2016 Vietnamese textbooks (chương trình 2006: Vật lý 6-12, Hóa học 8-12, Sinh học 6-12) and against standard science. Check the Vietnamese text, the English text, and that they say the same thing. Report only real problems: wrong facts, wrong numbers or units, misleading simplifications, terminology that differs from the pre-2016 textbooks, translation mismatches. Do not report style or taste. Answer with ONLY a JSON object {"findings":[{"lessonSlug":string,"severity":"error"|"warning"|"note","field":string,"claim":string,"problem":string,"suggestion":string}]}. "field" is a path such as core[1].vi or sections[0].paras[2].en or confusions[0].en or selfCheck[1].a.vi. Use an empty list when you find no problem.';

let SECRET = ''; // set from the env in main(); every outgoing string passes through redact()

function redact(s) {
  return SECRET ? String(s).split(SECRET).join('***') : String(s);
}

function redactDeep(v) {
  if (typeof v === 'string') return redact(v);
  if (Array.isArray(v)) return v.map(redactDeep);
  if (v && typeof v === 'object') return Object.fromEntries(Object.entries(v).map(([k, x]) => [k, redactDeep(x)]));
  return v;
}

function parseArgs(argv) {
  const o = { in: path.join(ROOT, 'build', 'knowledge.json'), out: path.join(ROOT, 'build', 'review'), only: null, concurrency: 2, timeoutS: 240, backoffMs: 1000, apiUrl: null, selftest: false };
  const num = { '--concurrency': 'concurrency', '--timeout-s': 'timeoutS', '--backoff-ms': 'backoffMs' };
  const str = { '--in': 'in', '--out': 'out', '--only': 'only', '--api-url': 'apiUrl' };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a === '--selftest') { o.selftest = true; continue; }
    if (!(a in num) && !(a in str)) throw new Error(`unknown flag: ${a}`);
    const v = argv[++i];
    if (v === undefined) throw new Error(`${a} needs a value`);
    if (a in num) {
      const n = Number(v);
      if (!(n > 0)) throw new Error(`${a} must be a positive number`);
      o[num[a]] = n;
    } else if (a === '--in' || a === '--out') {
      o[str[a]] = path.resolve(v);
    } else {
      o[str[a]] = v;
    }
  }
  if (o.only !== null) o.only = o.only.split(',').map((s) => s.trim()).filter(Boolean);
  o.concurrency = Math.max(1, Math.floor(o.concurrency));
  return o;
}

function chatUrl(base) {
  const b = String(base || '').trim().replace(/\/+$/, '').replace(/\/chat\/completions$/, '').replace(/\/+$/, '');
  return b ? b + '/chat/completions' : '';
}

const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

function retryAfterMs(v) {
  const s = Number(v);
  return v && Number.isFinite(s) && s >= 0 ? Math.min(s, MAX_RETRY_AFTER_S) * 1000 : null;
}

function backoffMs(base, attempt) {
  return Math.min(base * 2 ** attempt * (1 + Math.random() * 0.25), MAX_DELAY_MS);
}

// Returns { ok: true, text } or { ok: false, reason } after retries. Never throws.
async function callGateway(cfg, body) {
  let reason = 'network error';
  for (let attempt = 0; attempt < MAX_ATTEMPTS; attempt++) {
    let wait = null;
    try {
      const res = await fetch(cfg.url, {
        method: 'POST',
        headers: { 'content-type': 'application/json', authorization: `Bearer ${cfg.key}` },
        body: JSON.stringify(body),
        signal: AbortSignal.timeout(cfg.timeoutMs),
      });
      if (res.ok) return { ok: true, text: await res.text() };
      if (res.status !== 429 && res.status < 500) return { ok: false, reason: `HTTP ${res.status}` };
      reason = `HTTP ${res.status}`;
      wait = retryAfterMs(res.headers.get('retry-after'));
    } catch (e) {
      reason = e?.name === 'TimeoutError' || e?.name === 'AbortError' ? 'timeout' : 'network error';
    }
    if (attempt < MAX_ATTEMPTS - 1) await sleep(wait ?? backoffMs(cfg.backoffMs, attempt));
  }
  return { ok: false, reason: `${reason} after ${MAX_ATTEMPTS} attempts` };
}

// Gateway body -> assistant text, or null when the body is not the expected shape.
function contentOf(text) {
  try {
    const c = JSON.parse(text)?.choices?.[0]?.message?.content;
    return typeof c === 'string' ? c : null;
  } catch {
    return null;
  }
}

// Assistant text -> findings array, or null when it is not the requested JSON.
function findingsOf(content) {
  const s = content.trim().replace(/^```(?:json)?\s*/i, '').replace(/\s*```$/, '');
  const a = s.indexOf('{');
  const b = s.lastIndexOf('}');
  if (a < 0 || b < a) return null;
  try {
    const obj = JSON.parse(s.slice(a, b + 1));
    return Array.isArray(obj?.findings) ? obj.findings : null;
  } catch {
    return null;
  }
}

function normalise(f, slug) {
  if (!f || typeof f !== 'object') return null;
  const str = (v) => (typeof v === 'string' ? v : '');
  const problem = str(f.problem);
  if (!problem.trim()) return null;
  return {
    lessonSlug: slug,
    severity: ['error', 'warning', 'note'].includes(f.severity) ? f.severity : 'note',
    field: str(f.field),
    claim: str(f.claim),
    problem,
    suggestion: str(f.suggestion),
  };
}

// Text objects {vi,en}: {q:id} becomes the formatted quantity, **x** and [label](lesson:slug) lose their markup.
function isText(v) {
  return v !== null && typeof v === 'object' && !Array.isArray(v) && typeof v.vi === 'string' && typeof v.en === 'string';
}

function plain(s, lang, factById) {
  return s
    .replace(/\{q:([a-z0-9-]+)\}/g, (m, id) => {
      const f = factById.get(id);
      return f && f.quantity ? formatQuantity(f.quantity, lang) : m;
    })
    .replace(/\*\*([^*]+)\*\*/g, '$1')
    .replace(/\[([^\]]+)\]\(lesson:[a-z0-9-]+\)/g, '$1');
}

function prepare(v, factById) {
  if (Array.isArray(v)) return v.map((x) => prepare(x, factById));
  if (isText(v)) return { vi: plain(v.vi, 'vi', factById), en: plain(v.en, 'en', factById) };
  if (v !== null && typeof v === 'object') return Object.fromEntries(Object.entries(v).map(([k, x]) => [k, prepare(x, factById)]));
  return v;
}

function buildPayload(lesson, facts, factById) {
  const sceneFacts = lesson.scene?.facts ?? [];
  const lessonFacts = facts
    .filter((f) => (lesson.concepts ?? []).includes(f.concept) || sceneFacts.includes(f.id))
    .map((f) => ({
      id: f.id,
      statement: prepare(f.statement, factById),
      quantity: f.quantity ? `${formatQuantity(f.quantity, 'vi')} | ${formatQuantity(f.quantity, 'en')}` : null,
    }));
  return {
    slug: lesson.slug,
    title: prepare(lesson.title ?? null, factById),
    lead: prepare(lesson.lead ?? null, factById),
    core: prepare(lesson.core ?? [], factById),
    sections: prepare(lesson.sections ?? [], factById),
    confusions: prepare(lesson.confusions ?? [], factById),
    selfCheck: prepare(lesson.selfCheck ?? [], factById),
    caption: prepare(lesson.scene?.caption ?? null, factById),
    facts: lessonFacts,
  };
}

async function reviewLesson(cfg, lesson, facts, factById, outDir) {
  const slug = String(lesson.slug ?? '');
  const body = {
    model: cfg.model,
    messages: [
      { role: 'system', content: SYSTEM },
      { role: 'user', content: JSON.stringify(buildPayload(lesson, facts, factById)) },
    ],
  };
  const doc = { lessonSlug: slug, model: cfg.model, status: 'ok', findings: [], reviewedAt: '' };
  const got = await callGateway(cfg, body);
  if (!got.ok) {
    doc.status = 'error';
    doc.error = redact(got.reason);
  } else {
    const content = contentOf(got.text);
    const found = content === null ? null : findingsOf(content);
    if (found === null) {
      doc.status = 'error';
      doc.error = 'model answer was not valid JSON';
      doc.raw = redact(content ?? got.text).slice(0, 2000);
    } else {
      doc.findings = found.map((f) => normalise(f, slug)).filter(Boolean);
    }
  }
  doc.reviewedAt = new Date().toISOString();
  fs.writeFileSync(path.join(outDir, `${slug}.json`), JSON.stringify(redactDeep(doc), null, 2) + '\n');
  if (doc.status === 'ok') console.log(`ok  ${slug}: ${doc.findings.length} findings`);
  else console.log(`ERR ${slug}: ${doc.error}`);
  return doc;
}

function countOf(doc, sev) {
  return doc.findings.filter((f) => f.severity === sev).length;
}

function buildReport({ model, total, docs, notRun }) {
  const ok = docs.filter((d) => d.status === 'ok').length;
  const errors = docs.filter((d) => d.status === 'error').length;
  const lines = ['# Lesson review', '', `Model: ${model}; lessons reviewed: ${ok} of ${total}; errors: ${errors}`, ''];
  if (notRun) lines.push(NOT_RUN, '');
  else if (total > 0 && errors === total) lines.push('The gateway was unreachable or rejected every request; no review was done.', '');
  lines.push('| lesson | status | errors | warnings | notes |', '|---|---|---|---|---|');
  for (const d of docs) {
    lines.push(`| ${d.lessonSlug} | ${d.status} | ${countOf(d, 'error')} | ${countOf(d, 'warning')} | ${countOf(d, 'note')} |`);
  }
  lines.push('');
  for (const d of docs.filter((x) => x.findings.length)) {
    lines.push(`## ${d.lessonSlug}`, '');
    const sorted = [...d.findings].sort((a, b) => SEV_ORDER[a.severity] - SEV_ORDER[b.severity]);
    for (const f of sorted) lines.push(`- [${f.severity}] ${f.field}: ${f.claim}, ${f.problem}. Suggestion: ${f.suggestion}`);
    lines.push('');
  }
  return lines.join('\n');
}

async function main() {
  let opts;
  try {
    opts = parseArgs(process.argv.slice(2));
  } catch (e) {
    console.error(e.message);
    console.error(USAGE);
    process.exitCode = 1;
    return;
  }
  if (opts.selftest) return selftest();

  let k;
  try {
    k = JSON.parse(fs.readFileSync(opts.in, 'utf8'));
  } catch {
    console.error(`cannot read input JSON: ${path.relative(ROOT, opts.in)}`);
    process.exitCode = 1;
    return;
  }
  if (!Array.isArray(k?.lessons)) {
    console.error(`input JSON has no lessons array: ${path.relative(ROOT, opts.in)}`);
    process.exitCode = 1;
    return;
  }

  SECRET = process.env.SOLO_ENGINEER_API_KEY || '';
  let lessons = k.lessons;
  if (opts.only) {
    const known = new Set(lessons.map((l) => l.slug));
    for (const s of opts.only) if (!known.has(s)) console.warn(`warning: unknown lesson slug ignored: ${s}`);
    lessons = lessons.filter((l) => opts.only.includes(l.slug));
  }

  const facts = k.facts ?? [];
  const factById = new Map(facts.map((f) => [f.id, f]));
  const url = chatUrl(opts.apiUrl ?? process.env.SOLO_ENGINEER_API_URL);
  const key = process.env.SOLO_ENGINEER_API_KEY || '';
  const model = process.env.REVIEW_MODEL || DEFAULT_MODEL;
  const reportPath = path.join(opts.out, 'REPORT.md');
  fs.mkdirSync(opts.out, { recursive: true });

  if (!url || !key) {
    const docs = lessons.map((l) => ({ lessonSlug: l.slug, status: 'not run', findings: [] }));
    fs.writeFileSync(reportPath, redact(buildReport({ model, total: lessons.length, docs, notRun: true })));
    console.log(NOT_RUN);
    console.log(`review done: 0 findings in 0 lessons (report: ${path.relative(ROOT, reportPath)})`);
    return;
  }

  const cfg = { url, key, model, timeoutMs: opts.timeoutS * 1000, backoffMs: opts.backoffMs };
  const docs = new Array(lessons.length);
  let next = 0;
  const worker = async () => {
    while (next < lessons.length) {
      const i = next++;
      docs[i] = await reviewLesson(cfg, lessons[i], facts, factById, opts.out);
    }
  };
  await Promise.all(Array.from({ length: Math.min(opts.concurrency, lessons.length) }, worker));

  fs.writeFileSync(reportPath, redact(buildReport({ model, total: lessons.length, docs, notRun: false })));
  const withFindings = docs.filter((d) => d.findings.length);
  const totalFindings = withFindings.reduce((n, d) => n + d.findings.length, 0);
  console.log(`review done: ${totalFindings} findings in ${withFindings.length} lessons (report: ${path.relative(ROOT, reportPath)})`);
}

// --- selftest: local mock gateway, no network, no real key ---

function runChild(args, env) {
  return new Promise((resolve, reject) => {
    const p = spawn(process.execPath, [fileURLToPath(import.meta.url), ...args], { env, stdio: ['ignore', 'pipe', 'pipe'] });
    let out = '';
    let err = '';
    p.stdout.on('data', (c) => { out += c; });
    p.stderr.on('data', (c) => { err += c; });
    p.on('error', reject);
    p.on('close', (code) => resolve({ code, out, err }));
  });
}

function filesUnder(dir) {
  return fs.readdirSync(dir, { withFileTypes: true }).flatMap((e) => {
    const p = path.join(dir, e.name);
    return e.isDirectory() ? filesUnder(p) : [p];
  });
}

function sampleLesson(slug) {
  const T = (vi, en) => ({ vi, en });
  return {
    slug,
    title: T('Bài thử ' + slug, 'Test lesson ' + slug),
    lead: T('Mở đầu.', 'Intro.'),
    concepts: ['c-x'],
    core: [T('Điện trở {q:f-x}.', 'Resistance {q:f-x}.')],
    sections: [{ heading: T('Mục', 'Section'), paras: [T('Đoạn **đậm**.', 'Para **bold**.')], bullets: [], table: null }],
    confusions: [T('Dễ nhầm.', 'Mix-up.')],
    selfCheck: [{ q: T('Hỏi?', 'Ask?'), a: T('Đáp.', 'Answer.') }],
    scene: { caption: T('Chú thích.', 'Caption.') },
  };
}

async function selftest() {
  const SELF_KEY = 'SECRET-KEY-123';
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'review-selftest-'));
  const seen = { auth: [], temperature: false, quantityOk: false };
  const calls = {};
  const server = http.createServer((req, res) => {
    let data = '';
    req.on('data', (c) => { data += c; });
    req.on('end', () => {
      seen.auth.push(req.headers.authorization ?? '');
      let body = {};
      try { body = JSON.parse(data); } catch { /* not JSON: leave body empty */ }
      if (Object.prototype.hasOwnProperty.call(body, 'temperature')) seen.temperature = true;
      const user = String(body?.messages?.[1]?.content ?? '');
      let slug = '?';
      try { slug = JSON.parse(user).slug; } catch { /* keep '?' */ }
      if (user.includes('1,5 m/s | 1.5 m/s')) seen.quantityOk = true;
      if (!req.url.endsWith('/chat/completions')) { res.writeHead(404); res.end('{}'); return; }
      calls[slug] = (calls[slug] ?? 0) + 1;
      if (slug === 'lesson-a' && calls[slug] === 1) {
        res.writeHead(429, { 'retry-after': '0' });
        res.end('{"error":"rate limited"}');
        return;
      }
      if (slug === 'lesson-a') {
        const content = '```json\n' + JSON.stringify({ findings: [
          { lessonSlug: 'wrong', severity: 'warning', field: 'core[0].en', claim: 'Resistance 1.5 m/s', problem: 'unit check', suggestion: 'check' },
          { lessonSlug: 'lesson-a', severity: 'bogus', field: 'core[0].vi', claim: 'x', problem: 'y', suggestion: 'z' },
        ] }) + '\n```';
        res.writeHead(200, { 'content-type': 'application/json' });
        res.end(JSON.stringify({ choices: [{ message: { content } }] }));
        return;
      }
      res.writeHead(500);
      res.end('{}');
    });
  });

  const expect = (cond, why) => { if (!cond) throw new Error(why); };
  try {
    await new Promise((r) => server.listen(0, '127.0.0.1', r));
    const base = `http://127.0.0.1:${server.address().port}/v1`;
    const inPath = path.join(tmp, 'knowledge.json');
    const facts = [{ id: 'f-x', concept: 'c-x', statement: { vi: 'Mẫu', en: 'Sample' }, quantity: { mantissa: 15, exp10: -1, unit: 'm/s', value: 1.5 }, sources: [] }];
    fs.writeFileSync(inPath, JSON.stringify({ plan: [], concepts: [], datasets: {}, facts, lessons: [sampleLesson('lesson-a'), sampleLesson('lesson-b')] }));

    const outDir = path.join(tmp, 'out');
    const env = { ...process.env, SOLO_ENGINEER_API_KEY: SELF_KEY, SOLO_ENGINEER_API_URL: base, REVIEW_MODEL: 'selftest-model' };
    const run = await runChild(['--in', inPath, '--out', outDir, '--concurrency', '2', '--backoff-ms', '1', '--timeout-s', '10', '--api-url', base], env);
    expect(run.code === 0, `exit code ${run.code}`);
    expect(!(run.out + run.err).includes(SELF_KEY), 'key appeared in stdout or stderr');

    const a = JSON.parse(fs.readFileSync(path.join(outDir, 'lesson-a.json'), 'utf8'));
    const b = JSON.parse(fs.readFileSync(path.join(outDir, 'lesson-b.json'), 'utf8'));
    expect(a.status === 'ok', `lesson-a status ${a.status}: ${a.error}`);
    expect(calls['lesson-a'] >= 2, 'lesson-a was not retried after 429');
    expect(a.findings.length === 2, `lesson-a findings ${a.findings.length}`);
    expect(a.findings.map((f) => f.severity).join(',') === 'warning,note', 'severity normalisation wrong');
    expect(a.findings.every((f) => f.lessonSlug === 'lesson-a'), 'lessonSlug not forced');
    expect(b.status === 'error', `lesson-b status ${b.status}`);
    expect(seen.auth.length > 0 && seen.auth.every((h) => h === `Bearer ${SELF_KEY}`), 'authorization header wrong');
    expect(!seen.temperature, 'temperature was sent');
    expect(seen.quantityOk, '{q:id} was not replaced by the formatted quantity');
    const report = fs.readFileSync(path.join(outDir, 'REPORT.md'), 'utf8');
    expect(report.includes('| lesson | status | errors | warnings | notes |'), 'REPORT.md table missing');
    expect(!filesUnder(outDir).some((f) => fs.readFileSync(f, 'utf8').includes(SELF_KEY)), 'key written to an output file');

    const outNotRun = path.join(tmp, 'out-not-run');
    const run2 = await runChild(['--in', inPath, '--out', outNotRun], { ...env, SOLO_ENGINEER_API_URL: '' });
    expect(run2.code === 0, `not-run exit code ${run2.code}`);
    expect(fs.readFileSync(path.join(outNotRun, 'REPORT.md'), 'utf8').includes('Not run'), 'REPORT.md lacks Not run');
    expect(!(run2.out + run2.err).includes(SELF_KEY), 'key appeared in not-run output');

    console.log('SELFTEST OK');
  } catch (e) {
    console.log(`SELFTEST FAILED: ${e.message}`);
    process.exitCode = 1;
  } finally {
    server.close();
    fs.rmSync(tmp, { recursive: true, force: true });
  }
}

main().catch((e) => {
  console.error(redact(e?.message ?? e));
  process.exitCode = 1;
});
