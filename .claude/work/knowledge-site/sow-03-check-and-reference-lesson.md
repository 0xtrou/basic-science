# SOW-03: check script + reference lesson (Bài 1, `nguyen-tu-electron`)

Read first: `plan.md` (all), `ref/lean/Knowledge/Basic.lean`, `ref/SAMPLE-lesson-NguyenTuElectron.lean.txt`.
Depends on: SOW-01 and SOW-02 done. Parallel-safe: no. Every other lesson copies this lesson's pattern, so quality matters more than speed.

## Create / edit

- Create `/home/user/knowledge-solo-engineer/scripts/check.mjs` (about 220 lines)
- Edit (replace the stub) `/home/user/knowledge-solo-engineer/Knowledge/Data/Lessons/NguyenTuElectron.lean`
- Create `/home/user/knowledge-solo-engineer/web/static/assets/scenes/nguyen-tu-electron.js`

## Do not touch

Everything else. If a shell file has a bug that blocks you, make the smallest fix and list it under "SHELL FIXES" in your reply. Never write a model name or version string anywhere.

## Part A: `scripts/check.mjs`

Plain Node 22 ESM; only dependency Playwright, loaded with `import { createRequire } from 'node:module'; const { chromium } = createRequire(import.meta.url)('playwright');` (ESM `import` ignores `NODE_PATH`; `require` honours it).

CLI: `node scripts/check.mjs [--root dist] [--only slug1,slug2] [--home-only]`. Default root `dist/` (resolve from the script's parent). If the root has no `index.html`, exit 1 with `run: npm run build`.

### A1. Static server
`http.createServer` on port 0, bound to 127.0.0.1. Map the URL path to a file under root (strip query, decode, reject `..` with 400); a directory serves its `index.html`; unknown = 404; content types for `.html .css .js .svg .json .txt` (`text/javascript; charset=utf-8` for js). Close at the end.

### A2. Page list
Pages = for `lang` in `vi`, `en`: the home (`/`, `/en/`) and every lesson. Lessons = unique links `main a[href]` on the vi home matching `^/bai/[a-z0-9-]+/$` (the en URL is `/en/lesson/<slug>/`). `--only` restricts to those slugs (error if a slug is not on the home); `--home-only` visits only the two homes. Full run (no flags): require at least 12 lessons, and that every card's target exists on disk in both languages, and that vi home and en home list the same slugs.

### A3. Profiles and global failure collectors
Two Playwright contexts: **desktop** (`1280x800`) and **mobile-reduced** (`390x844`, `isMobile: true`, `hasTouch: true`, `reducedMotion: 'reduce'`). `chromium.launch()` with no options. Visit every page in each profile with `waitUntil: 'load'`. Fail on: `console` messages of type `error`; `pageerror`; `requestfailed` (ignore `/favicon.ico`); responses with status >= 400 (ignore `/favicon.ico`). Failure string format `"<profile> <path>: <message>"`.

### A4. Assertions on every page (both languages)
- `html[lang]` equals the page language; exactly one `h1`; `title` non-empty; `meta[name=description]` content length 40 to 160.
- `link[rel=alternate][hreflang=vi]`, `[hreflang=en]`, `[hreflang=x-default]` exist and their path part resolves to a file on disk; `link[rel=canonical]` exists; `a.lang-switch` exists, its `hreflang` is the other language and its target exists on disk.
- Footer `.site-footer__credit` text equals `Đồng tác giả: Claude (Anthropic)` (vi) or `Co-authored with Claude (Anthropic)` (en).
- Mobile profile: `document.documentElement.scrollWidth <= window.innerWidth + 1`.
- Home: at least 2 `h2.mon__title`; no `canvas`; every `.card` has a non-empty `.card__src`.

### A5. Assertions on every lesson page
- Exactly one `canvas[data-scene]` with a non-empty `aria-label`; section ids `y-chinh`, `giai-thich`, `de-nham`, `tu-kiem-tra` exist; `#tu-kiem-tra details` count 2 to 3; `#y-chinh li` count 3 to 5; `.tags .tag` has the source tag (4 tags).
- The vi and en versions of a lesson have different `h1` text (catches a missing translation) and the same section ids. `.mnemonic` may exist only on vi pages (never on en pages).
- Wait for the scene: `waitForFunction(() => { const c = document.querySelector('canvas[data-scene]'); return c && c.dataset.sceneState && c.dataset.sceneState !== 'loading'; }, null, { timeout: 25000 })`, then `waitForTimeout(600)`. Require `sceneState === 'ready'` (`fallback` fails with "scene fell back").
- Non-blank canvas, inside `page.evaluate`: copy the WebGL canvas to a 64x64 2D canvas with `drawImage`, `getImageData`, luminance `0.2126R+0.7152G+0.0722B`; fail if the standard deviation is below 4 OR there are fewer than 6 distinct quantised colours (each channel `>> 4`). Put `std` and `colours` in the message.
- Desktop profile only, controls smoke test: for each `.stage__controls input[type=range]` set `max`, then `min` (assign `value`, dispatch `new Event('input', {bubbles:true})`); click every `.stage__controls button`; wait 300 ms; repeat the non-blank test. Console/page errors during this are caught by A3.
- Full run only: every `a[href^="/"]` on the page points to a file that exists under root.

### A6. Output
One line per page and profile: `ok   desktop /bai/x/` or `FAIL desktop /bai/x/: reason`. Finally `CHECK PASSED (<N> pages)` and exit 0, where N is the number of distinct URLs visited (both languages, homes included), or `CHECK FAILED (<k> problems)` and exit 1. Crashes exit non-zero. Always close browser and server in `finally`.

## Part B: reference lesson

Slug `nguyen-tu-electron`, Lean module `Knowledge.Data.NguyenTuElectron`, concepts `nguyen-tu`, `electron-lop`, `ion`. Fill `facts` and `lesson` (keep the namespace and def names). Follow plan.md 3.1 (tone: general public, plain language, explain each term when first used; bilingual, vi first). Prev: none. Next: `bang-tuan-hoan`.

### Facts (all with `sources := [{ subject := .hoa, lop := 8 }]` unless noted)

| id | concept | vi statement | en statement | quantity |
|---|---|---|---|---|
| nt-cau-tao | nguyen-tu | Nguyên tử gồm hạt nhân (proton mang điện dương, nơtron không mang điện) và các electron mang điện âm ở lớp vỏ. | An atom has a nucleus (protons are positive, neutrons have no charge) and negatively charged electrons around it. | none |
| nt-trung-hoa | nguyen-tu | Nguyên tử trung hòa về điện: số proton bằng số electron. | An atom is electrically neutral: it has as many protons as electrons. | none |
| nt-so-hieu | nguyen-tu | Số proton chính là số hiệu nguyên tử Z và quyết định nguyên tố: Z = 11 là natri, Z = 17 là clo. | The number of protons is the atomic number Z and decides the element: Z = 11 is sodium, Z = 17 is chlorine. | none |
| nt-ti-so-khoi-luong | nguyen-tu | Một proton hay một nơtron nặng hơn một electron khoảng 1836 lần, nên khối lượng nguyên tử gần như nằm hết ở hạt nhân. | A proton or neutron is about 1836 times heavier than an electron, so almost all of an atom's mass sits in the nucleus. | ⟨1836, 0, ""⟩ |
| nt-duong-kinh | nguyen-tu | Đường kính nguyên tử cỡ 10⁻¹⁰ m; hạt nhân nhỏ hơn nguyên tử từ chục nghìn đến trăm nghìn lần, nên phần lớn nguyên tử là khoảng trống. | An atom is about 10⁻¹⁰ m across; the nucleus is tens of thousands of times smaller, so most of an atom is empty space. | ⟨1, -10, "m"⟩ |
| el-xep-lop | electron-lop | Electron xếp thành từng lớp. Với 18 nguyên tố đầu: lớp 1 chứa tối đa 2 electron, lớp 2 tối đa 8, lớp 3 tối đa 8. | Electrons sit in shells. For the first 18 elements: shell 1 holds at most 2, shell 2 at most 8, shell 3 at most 8. | none |
| el-ngoai-cung | electron-lop | Số electron ở lớp ngoài cùng quyết định tính chất hóa học của nguyên tử. | The electrons in the outer shell decide an atom's chemical behaviour. | none |
| el-vi-du | electron-lop | Na có 11 electron xếp 2, 8, 1; Cl có 17 electron xếp 2, 8, 7; Ar có 18 electron xếp 2, 8, 8. | Na has 11 electrons arranged 2, 8, 1; Cl has 17 arranged 2, 8, 7; Ar has 18 arranged 2, 8, 8. | none |
| ion-dinh-nghia | ion | Nguyên tử mất electron thành ion dương, nhận electron thành ion âm; số proton không đổi. | An atom that loses electrons becomes a positive ion, one that gains electrons becomes a negative ion; the proton count never changes. | none |

### Scene concept (`web/static/assets/scenes/nguyen-tu-electron.js`)
Dataset: `scene.data := ["elements"]`; use `ctx.data.elements` (fields `z, symbol, name{vi,en}, massNumber, shells`) for the element list: never hard-code names or masses.
- Nucleus at the origin: `Z` red spheres (protons) and `N = massNumber - Z` grey spheres (nơtron), radius 0.12 each, on a Fibonacci sphere shell of radius `0.18 * cbrt(A)`. Reuse one geometry and one material per particle type.
- Three thin torus rings (radius 1.4, 2.3, 3.2; tube 0.012; colour `palette.muted`; transparent opacity .5) are the shells; electrons are blue spheres (radius 0.1) circling in the plane of their ring. Each ring + its electrons form a `Group`; ring 1 tilt 0, ring 2 tilt 0.5 rad about X, ring 3 tilt -0.5 rad about X. Speeds: 1.2, 0.8, 0.5 rad/s. Electron angle = `phase + speed * t` with `phase = 2π i / n`.
- Camera (0, 1.5, 8.5); `ctx.orbit()`.
- State `{ z: 11, mode: 'neutral' }`. Electron count `ne = clamp(z + (lose ? -1 : gain ? 1 : 0), 0, 18)`. Fill shells with capacities `[2, 8, 8]`. Rebuild nucleus and electrons when state changes; dispose geometries/materials you remove from the graph yourself.
- Controls in order: `ui.slider` (label `slider-z`, min 1, max 18, value 11); `ui.buttons` (label `mode-label`, options `neutral` `mode-neutral`, `lose` `mode-lose`, `gain` `mode-gain`); readouts `ro-element`, `ro-particles`, `ro-shells`, `ro-charge` (all `live: true`).
- Readout values: element `ctx.t('fmt-element', {symbol, name: ctx.tx(el.name), z})`; particles `ctx.t('fmt-particles', {p, n, e})`; shells = counts of non-empty shells joined by `, `, or `ctx.t('fmt-no-electrons')`; charge by `z - ne`: 0 `fmt-neutral`, positive `fmt-cation` with `{c}`, negative `fmt-anion` with `{c}` = absolute value.
- Labels: `ctx.addLabel(ctx.t('lbl-nucleus'), …)` below the nucleus; one `lbl-electron` label following the first electron of the outermost non-empty shell (move an invisible `Object3D` each `update`); remove it when `ne = 0`.
- Caption, alt, labels in Lean `scene` (below).

### Scene labels (key = vi / en)
`slider-z` = Số proton Z / Number of protons Z; `mode-label` = Trạng thái / State; `mode-neutral` = Trung hòa / Neutral; `mode-lose` = Mất 1 electron / Lose 1 electron; `mode-gain` = Nhận 1 electron / Gain 1 electron; `ro-element` = Nguyên tố / Element; `ro-particles` = Hạt / Particles; `ro-shells` = Lớp electron / Electron shells; `ro-charge` = Điện tích / Charge; `fmt-element` = `{symbol} ({name}), Z = {z}` (both); `fmt-particles` = `{p} proton, {n} nơtron, {e} electron` / `{p} protons, {n} neutrons, {e} electrons`; `fmt-no-electrons` = không có electron / no electrons; `fmt-neutral` = trung hòa (0) / neutral (0); `fmt-cation` = ion dương (+{c}) / positive ion (+{c}); `fmt-anion` = ion âm (−{c}) / negative ion (−{c}); `lbl-nucleus` = Hạt nhân (proton + nơtron) / Nucleus (protons + neutrons); `lbl-electron` = electron / electron.

### Prose (Lean `lesson` fields)
- `description` vi: "Nguyên tử gồm hạt nhân và các electron xếp thành lớp. Xoay mô hình 3D, đổi số proton và xem ion hình thành." en: "An atom is a nucleus plus electrons in shells. Rotate the 3D model, change the proton count and watch ions form."
- `lead`: vi "Mọi thứ quanh ta đều làm từ nguyên tử. Mỗi nguyên tử có một hạt nhân rất nhỏ ở giữa, và các electron chuyển động xung quanh." en: "Everything around us is made of atoms. Each atom has a tiny nucleus in the middle with electrons moving around it."
- `core` (4): nguyên tử = hạt nhân + electron; trung hòa vì số proton = số electron; số proton Z quyết định nguyên tố; electron xếp lớp 2, 8, 8 và lớp ngoài cùng quyết định tính chất hóa học.
- `sections`: (1) "Ba loại hạt" with a table (hạt / điện tích / vị trí) for proton +1 hạt nhân, nơtron 0 hạt nhân, electron −1 lớp vỏ, and a paragraph citing `{q:nt-ti-so-khoi-luong}` and `{q:nt-duong-kinh}`; (2) "Electron xếp thành lớp" (Na, Cl, Ar example; plain explanation that "lớp" means a ring-shaped region around the nucleus; mention that more shells appear for bigger atoms); (3) "Ion: khi nguyên tử mất hoặc nhận electron" (Na becomes Na⁺, Cl becomes Cl⁻, only electrons change).
- `confusions` (3): electrons do not run on circles like planets (the picture is a simple model; later courses describe electrons as a cloud); the nucleus is drawn far larger than real; changing electrons makes an ion of the same element, only changing protons makes another element.
- `selfCheck` (3): (1) Na has Z = 11: how many electrons and how arranged? Answer 11, arranged 2, 8, 1. (2) Why is an atom neutral? Answer: protons (+) equal electrons (−). (3) Cl (Z = 17) gains one electron: which ion, how many electrons? Answer: chloride ion Cl⁻ (negative), 18 electrons arranged 2, 8, 8 like argon.
- `scene.alt` vi "Mô hình nguyên tử: hạt nhân ở giữa, các electron chạy trên ba lớp vòng quanh." en "Atom model: a nucleus in the middle with electrons moving on three shells around it."; `altLong`: 3 sentences describing nucleus colours, rings, and what the slider and buttons do (both languages); `caption` vi "Kéo để xoay. Hạt nhân được vẽ to hơn thật rất nhiều để dễ nhìn. Thử đổi Z từ 1 đến 18 và xem các lớp electron đầy dần: 2, rồi 8, rồi 8." en equivalent.

## Acceptance

```
cd /home/user/knowledge-solo-engineer && export PATH="$HOME/.elan/bin:$PATH"
lake build 2>&1 | tail -1 && lake exe export && node scripts/render.mjs
# expect: Build completed successfully ... / wrote build/knowledge.json (1 lessons) / rendered 4 pages into dist
node scripts/check.mjs --home-only
# expect last line: CHECK PASSED (2 pages)
node scripts/check.mjs --only nguyen-tu-electron
# expect last line: CHECK PASSED (4 pages); lines "ok   desktop /bai/nguyen-tu-electron/", "ok   mobile-reduced /en/lesson/nguyen-tu-electron/" etc.
# Negative 1: wrong scene name must fail
rm -rf /tmp/neg && cp -r dist /tmp/neg && sed -i 's/data-scene="nguyen-tu-electron"/data-scene="khong-ton-tai"/' /tmp/neg/bai/nguyen-tu-electron/index.html
node scripts/check.mjs --root /tmp/neg --only nguyen-tu-electron; echo "exit=$?"
# expect: FAIL line(s) (404 / scene), CHECK FAILED, exit=1
# Negative 2: a scene that draws nothing must fail the non-blank test
rm -rf /tmp/neg2 && cp -r dist /tmp/neg2 && printf "export function mount(ctx){return{update(){}}}\n" > /tmp/neg2/assets/scenes/nguyen-tu-electron.js
node scripts/check.mjs --root /tmp/neg2 --only nguyen-tu-electron; echo "exit=$?"
# expect: FAIL ... non-blank (std=0 ...), exit=1
# Negative 3: Lean build fails on a missing English side
# (optional) blank one English string in the lesson Lean file, run lake build, expect "thiếu bản dịch", then restore it
rm -rf /tmp/neg /tmp/neg2
grep -c "<details>" dist/bai/nguyen-tu-electron/index.html dist/en/lesson/nguyen-tu-electron/index.html
# expect: 3 for each file
```
Report any visual issue you could not verify (you cannot see the screen) and any SHELL FIXES.
