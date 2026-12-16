# SOW R2-06: extend `scripts/check.mjs`

Read `plan-r2.md` sections 1, 3 to 5 and the current `scripts/check.mjs` (326 lines). Depends on SOW-01, 03, 04, 05 being done (it tests their output). `check.mjs` stays the gate: every new rule fails the run with a clear `FAIL …` line. Keep the existing structure (server, `visit`, profiles, `main`); add, do not rewrite. Final size about 520 lines.

## 1. Server
`TYPES` add: `.glb` `model/gltf-binary`, `.webp` `image/webp`, `.woff2` `font/woff2`, `.png` `image/png`, `.jpg` `image/jpeg`, `.txt` already present.

## 2. New options
`--require-models`: fail unless all six models exist in `dist/assets/models/` (`chip battery bulb magnet beaker gold-bar`) and every scene in `SCENE_MODELS` reports `data-models="loaded"`. Add `requireModels: false` to `parseArgs`.

```js
const SCENE_MODELS = {
  'chat-ban-dan-va-chip': ['chip'], 'dong-dien-va-dien-tro': ['battery', 'bulb'], 'dien-tu': ['magnet'],
  'axit-bazo-muoi': ['beaker'], 'day-hoat-dong-hoa-hoc': ['beaker'], 'kim-loai-dan-dien-va-chat-tro': ['gold-bar'],
};
```
Expected `canvas.dataset.models` for a lesson page: scenes not in the table: `none`. Scenes in the table: `loaded` when every listed model file exists in `root/assets/models/`, else `fallback`. This is checked in the lesson branch of `visit` right after the scene is `ready` (wait up to 8 s for the value to leave `loading`). Until the scene SOWs (07 to 12) land, scenes do not call `loadModel` yet and report `none`: therefore enforce the table only for scenes whose source file contains the text `loadModel(` (read `root/assets/scenes/<slug>.js`); for the others expect `none`.

## 3. New checks in `visit` (every page, every profile unless noted)
1. **Vendor CSS and fonts**: `link[href="/vendor/goozz/goozz.css"]` and `link[href="/vendor/goozz/fonts.css"]` exist; `getComputedStyle(document.documentElement).getPropertyValue('--gz-page').trim()` is not empty (CSS actually loaded and parsed); after `await document.fonts.ready`, `document.fonts.check('16px "Goozz Sans Text"')` is true and `getComputedStyle(document.body).fontFamily` starts with `"Goozz Sans Text"`.
2. **Controls are Goozz**: every `button` in the document has a class matching `/\bgz-(button|toggle)\b/`; every `input[type=range]` has class `kn-range`; every `.stage__controls .gz-toggle` is inside a `.gz-toggle-group` and has `data-state` of `on` or `off` equal to its `aria-pressed`; `#tu-kiem-tra details` all have a `summary.gz-accordion__trigger`; `table` elements are inside `.gz-table-wrap`.
3. **Home pages make no external request** (any host other than `127.0.0.1`): collect with `page.on('request')`; lesson pages may request only `cdn.jsdelivr.net` besides localhost.
4. **Sound toggle** (desktop profile, `/` only): `#sound-toggle` exists and is a `button`; its `aria-pressed` is `true` (desktop profile has no reduced motion); click → `false` and `localStorage.getItem('kn-sound') === 'off'`; reload → still `false`; click again → `true`. In the `mobile-reduced` profile on `/`: initial `aria-pressed === 'false'` in a context where `localStorage` is empty (each profile has its own context, so this holds). Presence of `#sound-toggle` is also checked on every page.
5. **Images**: for every `img` in `main`: after load `naturalWidth > 0` (an `<img>` whose file is missing is already caught by the HTTP check, this catches corrupt files); `alt` attribute present (empty is fine).
6. The existing checks stay. `info.tags` stays `.tags .tag` (render keeps class `tag`). Update nothing about hreflang etc.

## 4. Dark profile (Lantern) and contrast
Add a third profile `{ name: 'dark', opts: { viewport: { width: 1280, height: 800 }, colorScheme: 'dark' }, dark: true, limit: 4 }`; `limit` means only the first 4 pages of the page list (vi home, en home, first lesson vi, first lesson en). In every profile (light and dark) on each visited page run:
```js
const contrast = await page.evaluate(() => {
  const rgb = (s) => s.match(/[\d.]+/g).slice(0, 3).map(Number);
  const lin = (c) => { c /= 255; return c <= 0.03928 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4; };
  const L = ([r, g, b]) => 0.2126 * lin(r) + 0.7152 * lin(g) + 0.0722 * lin(b);
  const ratio = (a, b) => { const [x, y] = [L(a), L(b)].sort((m, n) => n - m); return (x + 0.05) / (y + 0.05); };
  const bodyBg = rgb(getComputedStyle(document.body).backgroundColor);
  const out = [];
  const test = (sel, bgOf) => { const el = document.querySelector(sel); if (!el) return; const cs = getComputedStyle(el);
    out.push([sel, ratio(rgb(cs.color), bgOf ? rgb(getComputedStyle(bgOf(el)).backgroundColor) : bodyBg)]); };
  test('body'); test('.lead'); test('.site-footer p'); test('.crumbs, .gz-breadcrumb__link'); test('a');
  for (const sel of ['.gz-badge', '.gz-button']) test(sel, (el) => el);
  return out;
});
```
A ratio below 4.5 is `FAIL contrast <selector> = <ratio> (need 4.5)`. If a selector's background-color is transparent (`rgba(0, 0, 0, 0)`), skip that selector (do not fail). Also in the dark profile assert `getComputedStyle(document.documentElement).colorScheme` contains `dark`, and on lesson pages that the canvas passes the existing non-blank test.

## 5. Model tests (new function `modelTests(browser, base, root)`, run once after the main loop, desktop context, vi page of `chat-ban-dan-va-chip` only, skipped with `--only` unless that slug is included; skipped if the scene source has no `loadModel(`)
Fixture: `tests/fixtures/triangle.glb` (section 6). Two cases, each in a fresh page with its own console listeners (`console` type `error` and `pageerror` fail the case):
- **A. loads**: `page.route('**/assets/models/index.json', r => r.fulfill({ contentType: 'application/json', body: '{"models":["chip"]}' }))` and `page.route('**/assets/models/chip.glb', r => r.fulfill({ contentType: 'model/gltf-binary', body: fs.readFileSync(fixture) }))`. Expect scene `ready`, `canvas.dataset.models === 'loaded'`, non-blank canvas.
- **B. fallback**: index.json lists `["chip"]` but `page.route('**/chip.glb', r => r.abort())` (ignore `requestfailed` for `.glb` in this case only). Expect scene `ready`, `data-models === 'fallback'`, non-blank, no console errors.
Print `ok   models loaded (fixture)` / `ok   models fallback (aborted)` or `FAIL models …`.

## 6. Fixture `tests/fixtures/triangle.glb`
Create it once with this throwaway script (scratchpad), commit the resulting 400-byte file:
```js
import fs from 'node:fs';
const pos = new Float32Array([0,0,0, 1,0,0, 0.5,1,0]);
const bin = Buffer.from(pos.buffer);
const json = JSON.stringify({ asset: { version: '2.0' }, scene: 0, scenes: [{ nodes: [0] }], nodes: [{ mesh: 0 }],
  meshes: [{ primitives: [{ attributes: { POSITION: 0 } }] }],
  accessors: [{ bufferView: 0, componentType: 5126, count: 3, type: 'VEC3', min: [0,0,0], max: [1,1,0] }],
  bufferViews: [{ buffer: 0, byteLength: 36 }], buffers: [{ byteLength: 36 }] });
const pad = (b, ch) => Buffer.concat([b, Buffer.alloc((4 - (b.length % 4)) % 4, ch)]);
const j = pad(Buffer.from(json), 0x20), b = pad(bin, 0);
const head = Buffer.alloc(12); head.writeUInt32LE(0x46546c67, 0); head.writeUInt32LE(2, 4); head.writeUInt32LE(12 + 8 + j.length + 8 + b.length, 8);
const ch = (len, type) => { const h = Buffer.alloc(8); h.writeUInt32LE(len, 0); h.writeUInt32LE(type, 4); return h; };
fs.writeFileSync('tests/fixtures/triangle.glb', Buffer.concat([head, ch(j.length, 0x4e4f534a), j, ch(b.length, 0x004e4942), b]));
```
The triangle has no normals; Three renders it with the plastic material fine (flat shading not required).

## Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"
cd /home/user/knowledge-solo-engineer
lake build && lake exe export && node scripts/render.mjs
node scripts/check.mjs                      # CHECK PASSED (30 pages), prints "ok   models …" lines only if a scene already calls loadModel
node scripts/check.mjs --only nang-luong    # CHECK PASSED (4 pages)
node scripts/check.mjs --require-models     # expected to FAIL now with "models missing: chip, battery, …" (no .glb delivered yet) and exit code 1
```
Negative tests (do and undo, report each): (a) temporarily rename `dist/vendor/goozz/goozz.css` → the run fails with a vendor/404 message; (b) temporarily add `<button>x</button>` to `dist/bai/nang-luong/index.html` → fails with the "button without gz class" message; (c) edit `dist/assets/css/style.css` to set `body{color:var(--gz-page)}` → contrast failure in both light and dark; re-run `node scripts/render.mjs` afterwards to restore `dist`.

## Do not touch
Anything except `scripts/check.mjs` and `tests/fixtures/triangle.glb`. Do not commit.
