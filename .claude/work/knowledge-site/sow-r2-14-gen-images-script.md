# SOW R2-14: `scripts/gen-images.mjs` (one soft-plastic illustration per lesson)

Read `plan-r2.md` section 1 and 10 (questions 1, 3, 11) and the `plan` array of `build/knowledge.json` (fields `slug`, `title.en`, `summary.en`). Independent of every other release-2 SOW. The renderer (SOW-03) already shows `web/static/assets/img/lessons/<slug>.webp` when the file exists; this script produces those files. Node 22, no npm dependencies. Image conversion uses an installed tool: Python Pillow (`python3 -I -c "import PIL"` works here, WebP supported) first, ImageMagick `convert` second, otherwise keep PNG (then the file is `<slug>.png` and the renderer ignores it: print a warning that no WebP converter was found).

## Interface
```
node scripts/gen-images.mjs [--in build/knowledge.json] [--out web/static/assets/img/lessons] [--only slug1,slug2]
                            [--force] [--size 1024x1024] [--quality medium] [--api-url URL]
                            [--src-dir build/images-src] [--backoff-ms 1000] [--selftest]
```
Environment: `SOLO_ENGINEER_API_URL` (`https://llm.solo.engineer/v1`; a full `…/images/generations` URL is also accepted: strip it and trailing slashes, then use `base + '/images/generations'`), `SOLO_ENGINEER_API_KEY` (Bearer; never printed or written: pass every string that can reach stdout, stderr or a file through `redact()`), `IMAGE_MODEL` (default `"codex/gpt-image-2"`). `--api-url` overrides the env URL (selftest).

## Behaviour
1. Read `plan` from the JSON (all lessons, not only the built ones). `--only` filters. A lesson is skipped when `<out>/<slug>.webp` exists, unless `--force`. Print `skip <slug> (exists)`.
2. Prompt (English, built from Lean data): `Soft plastic toy illustration of "${title.en}": ${summary.en} ${STYLE}` where the fixed constant
```js
const STYLE = 'Moulded soft-plastic toy style, chunky rounded shapes, thick warm brown outline, matte satin finish, gentle highlights, warm cream background, one centred subject with a few simple supporting objects, no text, no letters, no numbers, no logos, no watermark, soft studio lighting.';
```
3. Request: `POST base + '/images/generations'`, JSON body `{ model, prompt, size, n: 1, quality }` (no `response_format`: the model returns base64 by default). Response: `data[0].b64_json` (base64 PNG) or, if absent, `data[0].url` (download with `fetch`). Timeout 300 s.
4. Retry: up to 3 attempts on network errors, timeouts, 5xx and on 429 that is NOT a usage limit; delay `1000 × 2^attempt` ms (selftest passes a tiny `--backoff-ms 1`: add that flag), honour `Retry-After` (cap 60 s).
5. Usage limit: HTTP 429 whose body text (case-insensitive) contains `usage limit` or `quota` or `exceeded your current` → stop the whole run cleanly: print `usage limit reached; stopped after N generated, M left (rerun later)`, exit code 0. Other 4xx (400, 401, 403, 404): print `ERR <slug>: HTTP <code> <first 200 chars of body, redacted>` and continue with the next lesson; after the loop exit 0.
6. Save the original PNG bytes to `build/images-src/<slug>.png` (create dirs; gitignored by `build/`), then convert to `<out>/<slug>.webp`: 640×640, quality 82, via
```js
spawnSync('python3', ['-I', '-c', "import sys,io\nfrom PIL import Image\nim=Image.open(io.BytesIO(sys.stdin.buffer.read())).convert('RGB').resize((640,640),Image.LANCZOS)\nim.save(sys.argv[1],'WEBP',quality=82,method=6)", outPath], { input: pngBuffer })
```
   (non-zero status: try `convert png:- -resize 640x640 -quality 82 webp:<out>`; both failing: keep `<out>/<slug>.png`, warn). Write to a temp name and rename so a crash never leaves a half file.
7. Console per lesson: `gen  <slug> (12.3 s)`, `skip`, `ERR`. Final line `images: G generated, S skipped, E errors`. Missing env vars: print `SOLO_ENGINEER_API_URL / SOLO_ENGINEER_API_KEY are not set; nothing generated` and exit 0.
8. Never delete or overwrite an existing `.webp` unless `--force`.

## `--selftest` (no network, no key needed)
Mock `node:http` server on an ephemeral port serving `POST /v1/images/generations` with scripted outcomes; sample `knowledge.json` with three plan entries written to a temp dir; `--out` and `build/images-src` redirected to the temp dir (add an `--src-dir` flag for the original PNGs); key `SECRET-KEY-123` in the child env; a 1×1 PNG constant (`iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==`) returned as `b64_json`. Script: lesson 1: first request 500 then 200 → file created; lesson 2: 429 with body `{"error":{"message":"You exceeded your usage limit"}}` → run stops, lesson 3 not requested; then a second run with `--only` lesson 1 (file exists) → `skip`, zero requests; third run with `--force --only lesson1` → one request. Assert: the mock saw `Authorization: Bearer SECRET-KEY-123`; the request body has `model`, `prompt` containing the English title and the exact `STYLE` text, `size`, `n: 1`; the key is absent from captured output and files; exit codes 0; the output file starts with the bytes `RIFF....WEBP` when Pillow or `convert` exists (otherwise assert the warning). Print `SELFTEST OK` / `SELFTEST FAILED: <reason>`.

## Acceptance
```
cd /home/user/knowledge-solo-engineer
node scripts/gen-images.mjs --selftest          # SELFTEST OK
node scripts/gen-images.mjs --only nang-luong   # real gateway: generates web/static/assets/img/lessons/nang-luong.webp, or stops cleanly with "usage limit reached" (exit 0); report which
file web/static/assets/img/lessons/nang-luong.webp 2>/dev/null   # if generated: "Web/P image"
```
If an image was produced, also run `node scripts/render.mjs && grep -c 'card__art' dist/index.html` (expect 1) and `node scripts/check.mjs --only nang-luong` (expect `CHECK PASSED (4 pages)`), then delete the test image again (`rm web/static/assets/img/lessons/nang-luong.webp`) unless Opus asked to keep it.

## Do not touch
Any file other than `scripts/gen-images.mjs` (and generated images). No dependency, no `package.json` change. Never print or store the key. Do not commit.
