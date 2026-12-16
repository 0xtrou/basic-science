# SOW R2-04: scene runner, Goozz look for 3D, facts, helpers

Read `plan-r2.md` sections 3 to 5, `plan.md` section 8, and `web/static/assets/js/scene-runner.js` (about 300 lines) and `format.js`. Depends on SOW-03 (the page embeds `facts`), SOW-05 (`sound.js`, `models.js` exist) and SOW-02. Scenes keep working: every palette key they use today still exists.

## Files you edit or create
- `web/static/assets/js/format.js` (add two exports, keep `formatQuantity` byte-identical)
- `web/static/assets/js/scene-runner.js`
- `tests/sim/_k.mjs`, `tests/sim/format.test.mjs` (new)
- the 14 files in `web/static/assets/scenes/`: only the mechanical light deletion in section 5

## 1. `format.js` additions
```js
export function formatNumber(v, digits = 1, lang = 'en') {
  const x = Math.abs(v) < 0.5 * 10 ** -digits ? 0 : v;           // never "-0.0"
  const s = x.toFixed(digits).replace('-', '−');                  // U+2212 minus, as formatQuantity does
  return lang === 'vi' ? s.replace('.', ',') : s;
}
export function formatSci(v, sig = 3, lang = 'en') {
  if (!Number.isFinite(v) || v === 0) return formatNumber(v || 0, 0, lang);
  const e = Math.floor(Math.log10(Math.abs(v)));
  if (e >= -3 && e <= 2) return formatNumber(v, Math.max(0, sig - 1 - e), lang);
  const [m, ex] = v.toExponential(sig - 1).split('e');
  return formatNumber(Number(m), sig - 1, lang) + ' × 10' + String(Number(ex)).split('').map((c) => SUP[c]).join('');
}
```
(`SUP` already exists in the file.) `tests/sim/format.test.mjs` (node:test, `import test from 'node:test'; import assert from 'node:assert/strict';`) asserts at least: `formatNumber(3.456, 1, 'vi') === '3,5'`; `formatNumber(3.456, 1, 'en') === '3.5'`; `formatNumber(-0.04, 1, 'en') === '0.0'`; `formatNumber(-2.5, 1, 'en') === '−2.5'`; `formatSci(2.26e8, 3, 'vi') === '2,26 × 10⁸'`; `formatSci(2.26e8, 3, 'en') === '2.26 × 10⁸'`; `formatSci(0.0123, 3, 'en') === '0.0123'`; `formatSci(-2.5e-6, 2, 'en') === '−2.5 × 10⁻⁶'`; `formatSci(12.3456, 3, 'vi') === '12,3'`; `formatSci(1234.5, 3, 'en') === '1.23 × 10³'`; and that `formatQuantity({mantissa:244,exp10:-10,unit:'Ω·m'}, 'vi') === '2,44 × 10⁻⁸ Ω·m'`.

## 2. `tests/sim/_k.mjs`
```js
import fs from 'node:fs';
export const K = JSON.parse(fs.readFileSync(new URL('../../build/knowledge.json', import.meta.url), 'utf8'));
export const fact = (id) => { const f = K.facts.find((x) => x.id === id); if (!f?.quantity) throw new Error('no numeric fact ' + id); return f.quantity; };  // {mantissa, exp10, unit, value}
export const dataset = (name) => K.datasets[name];
```
Scene SOW tests import `{ fact, dataset }` from `./_k.mjs` and their module from `../../web/static/assets/sim/<name>.js`. Add a header comment: tests need `lake exe export` first.

## 3. `scene-runner.js` changes (keep the structure; the guard/dispose/loop/ResizeObserver logic is unchanged)
1. Imports: `RoomEnvironment` from `three/addons/environments/RoomEnvironment.js`, `mergeVertices` from `three/addons/utils/BufferGeometryUtils.js`, `{ sound }` from `./sound.js`, `{ createModelLoader }` from `./models.js`, and `formatNumber, formatSci` from `./format.js`.
2. **Palette** (replace the `PALETTE` constant by a function run once at mount). Token colours: for each pair below create a throwaway `<span style="color:var(--gz-…)">` appended to `document.body`, read `getComputedStyle(span).color` (`rgb(r, g, b)`), convert to a hex number, remove the span:
   `bg --gz-page, panel --gz-surface, text --gz-text, muted --gz-text-muted, ink --gz-outline, primary --gz-primary, secondary --gz-secondary, success --gz-success, reward --gz-reward, danger --gz-danger, info --gz-info`. If a token is empty (vendor CSS missing) use these fallbacks: `bg 0xF3E7C9, panel 0xFBF4E2, text 0x3B2618, muted 0x6B4E36, ink 0x5A3A28, primary 0xB04A2C, secondary 0xE9C77E, success 0x4F7330, reward 0xE2A93A, danger 0x9E3A2C, info 0x5D7486`. Fixed keys exactly as plan-r2 section 4 (`proton … bad`). `ctx.palette` is the merged object.
3. **Scene setup**: `scene.background = new THREE.Color(palette.bg)`; rig of plan-r2 section 4 (hemisphere + key + fill; add all to the scene); `const pmrem = new THREE.PMREMGenerator(renderer); const envTex = pmrem.fromScene(new RoomEnvironment(), 0.04).texture; scene.environment = envTex; scene.environmentIntensity = 0.35; pmrem.dispose();` and dispose `envTex` in `dispose()`. Wrap the environment creation in try/catch (failure: `console.warn`, continue without).
4. **`ctx.plastic(role, opts)`**: color = `typeof role === 'number' ? role : palette[role]` (throw `unknown palette role` otherwise). `kind` `'plastic'` → `MeshStandardMaterial({ color, roughness: 0.62, metalness: 0.05 })`; `'wall'` → roughness .38, metalness .04; `'glass'` → `MeshPhysicalMaterial({ color, roughness: 0.15, metalness: 0, clearcoat: 1, clearcoatRoughness: 0.1, transparent: true, opacity: opts.opacity ?? 0.35, depthWrite: false })`. `opts.opacity` (non-glass: sets `transparent` and `depthWrite:false`), `opts.emissive` + `opts.emissiveIntensity` applied. `opts.unique: true` skips the cache and returns a new material every call. Otherwise cache in a `Map` keyed by `JSON.stringify([color, kind, opts])` (never mutate a cached material); the dispose traversal already disposes materials that are in the graph.
5. **`ctx.outline(object, { thickness = 0.03, color = palette.ink })`**: traverse `object`; for every `isMesh` that is not `isInstancedMesh` and whose `name` does not start with `outline:`: build a hull `Mesh` — geometry: `const g = mesh.geometry.clone(); g.deleteAttribute('uv'); g.deleteAttribute('normal'); const h = mergeVertices(g); h.computeVertexNormals();` material: `new THREE.MeshBasicMaterial({ color, side: THREE.BackSide })` with `material.onBeforeCompile = (s) => { s.uniforms.uThick = { value: t }; s.vertexShader = 'uniform float uThick;\n' + s.vertexShader.replace('#include <begin_vertex>', 'vec3 transformed = position + normal * uThick;'); }` where `t = thickness / mesh.getWorldScale(new THREE.Vector3()).x` (document in a comment: correct only for uniform scale). Add the hull as a child of the mesh (`hull.name = 'outline:' + (mesh.name || 'mesh')`, `renderOrder = -1`, `raycast = () => {}`). Returns `object`.
6. **`ctx.edges(mesh, { color = palette.ink, opacity = 0.9 })`**: add `new THREE.LineSegments(new THREE.EdgesGeometry(mesh.geometry, 30), new THREE.LineBasicMaterial({ color, transparent: true, opacity }))` as a child of `mesh`; return it.
7. **`ctx.contactShadow(target, { radius = 1, opacity = 0.35, y = 0 })`**: one shared `CanvasTexture` (128×128 radial gradient, black alpha 1 at the centre to 0 at the edge, created on first use). Mesh = `PlaneGeometry(2 * radius, 2 * radius)` rotated `-Math.PI / 2` about x, `MeshBasicMaterial({ map, transparent: true, opacity, depthWrite: false, color: 0x000000 })`, `renderOrder = -2`, placed at the target's world x and z (target `Object3D` via `getWorldPosition`, or a `Vector3`), height `y + 0.004`. Added to the scene; returned.
8. **`ctx.loadModel(name, opts)`**: one loader per runner: `createModelLoader(THREE, { baseUrl: new URL('../models/', import.meta.url).href, isDisposed: () => disposed, onState: (s) => { canvas.dataset.models = s; } })`. `canvas.dataset.models = 'none'` is set at the start next to `sceneState`. `ctx.loadModel = (name, opts) => loader.load(name, opts)`. `ctx.isDisposed = () => disposed`.
9. **`ctx.fact(id)`**: `page.facts` object; `if (!Object.hasOwn(page.facts ?? {}, id)) throw new Error('fact not declared in scene.facts: ' + id)`; returns the quantity object. `ctx.num = (v, d = 1) => formatNumber(v, d, page.lang)`, `ctx.sci = (v, sig = 3) => formatSci(v, sig, page.lang)`.
10. **`ctx.sound`** = `{ tick: sound.tick, press: sound.press, success: sound.success }`.
11. **UI helpers** (new markup of plan-r2 section 3; behaviour as release 1: callbacks fire once at creation, `slider`/`buttons` return `set`):
    - `slider`: wrapper `div.ctl.ctl--slider`; `input.kn-range` (not `className = ''`); value text via `ctx.num(v, digits ?? decimalsOf(step))` where `decimalsOf(0.5) === 1`, `decimalsOf(1) === 0`, `decimalsOf(0.1) === 1`; `unit` appended after a space unless the unit string already starts with a space. After every value change (user input and `set`) set `input.style.setProperty('--fill', ((v - min) / (max - min)) * 100 + '%')`. `aria-valuetext` on the input = the displayed text.
    - `buttons`: `fieldset.ctl.ctl--buttons` > `legend` + `div.gz-toggle-group` > `button.gz-toggle[type=button]`; `mark(v)` sets both `aria-pressed` and `data-state="on|off"`.
    - `readout`: unchanged DOM (class `readout`, label and value spans).
    - `.stage__label` stays a `span.stage__label`.
12. Existing `ctx` members unchanged; `ctx.orbit`, `ctx.addLabel`, `requestRender` as before. `STATIC_T`, `guard`, `dispose` unchanged except for disposing the env texture and the shadow texture, and `canvas.dataset.models` untouched on dispose.
13. `page.facts` is optional (older pages): `ctx.fact` throws only when called.

## 4. Sizes
`scene-runner.js` will grow to roughly 450 lines. That is accepted; do not split it.

## 5. Mechanical: remove scene lights (the runner owns the rig now)
Run once from the repo root and then read the diff of one file to confirm it removed only light lines:
```
cd web/static/assets/scenes
perl -ni -e 'print unless /AmbientLight|const sun = new THREE\.DirectionalLight|sun\.position\.set|ctx\.scene\.add\(sun\)/' *.js
grep -n 'Light' *.js    # expect no output
```
Do not make any other change to the scene files.

## Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"
cd /home/user/knowledge-solo-engineer
lake build && lake exe export && node scripts/render.mjs
node --test tests/sim/format.test.mjs            # # fail 0
node scripts/check.mjs                           # CHECK PASSED (30 pages)
```
Then a throwaway Playwright script in the scratchpad (not in the repo) on `/bai/nang-luong/`: assert `canvas.dataset.models === 'none'`; in `page.evaluate` there is no way to reach `ctx`, so instead take a screenshot at 1280×800 and report whether the stage background is the page cream (not navy), the bob and bars look like matte plastic, and the controls are Goozz toggles/slider. Also load `/bai/nang-luong/` with `colorScheme: 'dark'` and report that the stage background follows the Lantern page colour. Report the two screenshot paths.

## Do not touch
Templates, `render.mjs`, `style.css`, vendor files, `sound.js`, `models.js`, `site.js`, `check.mjs`, Lean. Scene files only per section 5. Do not commit.
