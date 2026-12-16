# SOW R2-05: sound, model loader and site script

Read `plan-r2.md` sections 4 and 5. Three new browser ES modules, vanilla, no dependencies. `scene-runner.js` (SOW-04) imports the first two; you do not edit it.

## 1. `web/static/assets/js/sound.js`
```js
export const sound = { tick, press, success, get enabled, setEnabled(on), toggle(), onChange(cb) };
```
- State: `localStorage.getItem('kn-sound')` is `'on'`, `'off'` or null. `enabled` = stored value if present; otherwise `!matchMedia('(prefers-reduced-motion: reduce)').matches` (default on, default off for reduced motion). Wrap every `localStorage` access in try/catch (private mode); then the choice lives in memory only.
- `setEnabled(on)` stores `'on'`/`'off'`, calls every `onChange` callback with the boolean. `toggle()` flips and returns the new value. `onChange(cb)` returns an unsubscribe function.
- Web Audio only. One lazily created `AudioContext` (`window.AudioContext || window.webkitAudioContext`); never created at import time. A play function does nothing when `!enabled`, when there is no `AudioContext` constructor, or when `navigator.userActivation && !navigator.userActivation.hasBeenActive`. When the context is `suspended`, call `resume()` and play anyway.
- Sounds (the helper `blip(type, f0, f1, dur, peak, startOffset = 0)`: one oscillator, frequency from `f0` to `f1` exponential, gain from 0.0001 to `peak` in 5 ms (linear) then exponential decay to 0.0001 at `dur`, connected to `ctx.destination`, stopped at `dur + 0.02`):
  - `press()`: `blip('sine', 240, 120, 0.07, 0.16)`
  - `tick()`: `blip('triangle', 1800, 1800, 0.028, 0.05)`
  - `success()`: `blip('sine', 523, 523, 0.12, 0.12)` and `blip('sine', 784, 784, 0.16, 0.12, 0.09)`
- Every function swallows exceptions (`try/catch`, no `console.error`): sound must never break a page.

## 2. `web/static/assets/js/models.js`
```js
export function createModelLoader(THREE, { baseUrl, isDisposed, onState })
// baseUrl: absolute URL string ending in "/" (runner passes new URL('../models/', import.meta.url).href)
// isDisposed(): () => boolean ; onState(state): called with 'loading' | 'loaded' | 'fallback' whenever the aggregate changes
// returns { load(name, { keepMaterials = false } = {}) -> Promise<THREE.Group|null> }
```
Behaviour:
1. Manifest: `fetch(baseUrl + 'index.json')` once (cache the promise); `{"models":[...]}`. Any failure or malformed JSON means an empty list (`console.debug` only).
2. `load(name)`: if `name` is not in the list, or `isDisposed()`: resolve `null` and mark the aggregate `fallback` (a model that was asked for but is absent). Otherwise lazily `import('three/addons/loaders/GLTFLoader.js')` and `import('three/addons/libs/meshopt_decoder.module.js')` (bare specifiers resolve through the page import map, pinned three@0.170.0), `const loader = new GLTFLoader(); loader.setMeshoptDecoder(MeshoptDecoder);` and `await loader.loadAsync(baseUrl + name + '.glb')`. Any error (network, parse, import): `console.warn('[model] <name> failed: …')`, resolve `null`, aggregate `fallback`. Never reject, never `console.error`.
3. Normalise the loaded `gltf.scene` and return it wrapped:
```js
const root = gltf.scene;
const box = new THREE.Box3().setFromObject(root);
const size = box.getSize(new THREE.Vector3());
if (size.y > 0) root.scale.multiplyScalar(1 / size.y);
box.setFromObject(root);
const c = box.getCenter(new THREE.Vector3());
root.position.x -= c.x; root.position.z -= c.z; root.position.y -= box.min.y;   // bottom centre at the origin
const group = new THREE.Group(); group.add(root); group.name = 'model:' + name;
```
   Unless `keepMaterials`: traverse meshes; for each material set `roughness = 0.62`, `metalness = 0.05` (leave maps, colours and everything else alone), `envMapIntensity = 1`. If `isDisposed()` after the await, dispose nothing extra and resolve `null`.
4. Aggregate state: `none` is the runner's initial value, not yours. First `load` call: `onState('loading')`. When no load is pending: `onState(anyNull ? 'fallback' : 'loaded')`. Calls are counted, so two parallel loads end in one final state.

## 3. `web/static/assets/js/site.js`
Loaded by every page as `<script type="module" src="/assets/js/site.js">`. It imports `sound` from `./sound.js`.
- `#sound-toggle`: if present, set `aria-pressed` to `String(sound.enabled)` at load; on click `sound.toggle()` (this click also plays `press()` when the new state is on; use `sound.press()` after toggling); subscribe with `sound.onChange` to keep `aria-pressed` in sync (other tabs are out of scope).
- Delegated sounds on `document`: `pointerdown` (primary button only) and `keydown` for Enter or Space, when `event.target.closest('.gz-button, .gz-toggle, .gz-accordion__trigger, a.gz-card--interactive')` matches and the element is not disabled → `sound.press()`; skip `#sound-toggle` (handled above). `input` events from `input.kn-range` → `sound.tick()`, at most one per 45 ms.
- Nothing else. No analytics, no network.

## Acceptance
These modules have no DOM tests here; verify by a throwaway Playwright script in `/tmp/claude-0/s/849508895067/scratchpad/` (not in the repo) after `lake exe export && node scripts/render.mjs` (SOW-03 supplies `#sound-toggle` and the script tag; if SOW-03 is not merged yet, serve a tiny HTML page of your own that loads `site.js` and has the button):
1. Fresh context, `reducedMotion: 'no-preference'`: after load `#sound-toggle` has `aria-pressed="true"`; click it → `"false"` and `localStorage['kn-sound'] === 'off'`; reload → still `"false"`.
2. Fresh context with `reducedMotion: 'reduce'`: `aria-pressed="false"` at first load (stored value absent).
3. In page `evaluate` before any click: `performance.getEntriesByType('resource')` shows no audio files and `typeof AudioContext` instances count: patch `window.AudioContext` with a counting wrapper via `page.addInitScript` and assert the count is `0` right after load and `1` after the first click on a `.gz-button` while sound is on.
4. `node --check web/static/assets/js/sound.js web/static/assets/js/models.js web/static/assets/js/site.js` prints nothing. (`node --check` needs `.mjs` or `"type":"module"`; package.json has `"type":"module"`, fine.)
5. Loader smoke test (browser): in a page with the import map of `lesson.html` and a stub `baseUrl` served by your own server containing `index.json` `{"models":["x"]}` but no `x.glb`: `load('x')` resolves `null`, state ends `fallback`, console shows only a warn (no error); `load('absent')` resolves `null` without any request for `absent.glb` (check the server log).
Report what you ran and the outputs.

## Do not touch
`scene-runner.js`, templates, `render.mjs`, CSS, scenes, `check.mjs`. Do not commit.
