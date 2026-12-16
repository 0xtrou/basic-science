# Plan R3: five courses, 71 lessons (57 new)

Read with `curriculum-r3.md` (what each lesson teaches), `brief-r3.md` (common brief for every lesson SOW), `conviction.md` (fixed decisions). Roles: the architect (Sonnet class) wrote these documents; implementers (Haiku class) execute one SOW each; the coordinator (Opus) runs the waves, the review and the commits. Implementers never commit.

## 1. Overview

Goal: split the site into five courses, each a comprehensive foundational line for adults relearning science: Vật lý 15, Hóa học 15, Sinh học 16, Địa lý 14, Lượng tử 11 lessons. 14 lessons exist (they keep slugs, URLs, text and facts), 57 are new. All data stays in Lean 4 (source of truth, `lake build` enforces the rules); every lesson has a Three.js scene driven by a pure sim module with a node test; each fact cites a `Source` (pre-2016 Vietnamese textbooks, extension citations only where marked).

Order of work (strictly sequential steps are marked S; steps inside a wave run in parallel):

| step | what | SOW | who | parallel |
|---|---|---|---|---|
| S0 | Lean registry: `Subject` dia and luongtu, `Source.ext`, plan of 71, 143 concepts, datasets `places` and `planets`, 57 stub lessons, shared checks | `sow-r3-00-registry.md` | 1 implementer | no |
| S0b | Site for five courses: render, check, templates, CSS, course pages, routes, badges, home grid | `sow-r3-00b-site-courses.md` | 1 implementer, **after** Opus finishes the render, template, CSS, `course.js` and `check.mjs` rewrite | no |
| W1 | SOW 01 to 06 | 12 lessons | 6 implementers | yes |
| W2 | SOW 07 to 12 | 12 lessons | 6 implementers | yes |
| W3 | SOW 13 to 18 | 12 lessons | 6 implementers | yes |
| W4 | SOW 19 to 24 | 12 lessons | 6 implementers | yes |
| W5 | SOW 25 to 29 | 9 lessons | 5 implementers | yes |
| S30 | Cross-link pass and release export | `sow-r3-30-crosslinks.md` | 1 implementer | no |

Totals: 1 registry + 1 site + 5 content waves (29 lesson SOWs, 57 lessons) + 1 cross-link pass. Each wave has at most 6 parallel implementers, each with 1 SOW of 1 or 2 lessons (SOW 27 has one lesson).

## 2. Architecture and shared-file ownership

### 2.1 Who owns what

| Area | Files | Owner |
|---|---|---|
| Lean core | `Knowledge/Basic.lean`, `Check.lean`, `Verify.lean`, `Main.lean`, `All.lean` | SOW 00 only |
| Lean data registry | `Knowledge/Data/Plan.lean`, `Concepts.lean`, `Datasets.lean`, `Media.lean` (if present) | SOW 00 only |
| Stub lessons | all 57 `Knowledge/Data/Lessons/<Module>.lean` created by SOW 00 as valid stubs; the stub list is in section F6 and I7 of SOW 00 | SOW 00 creates; each lesson SOW replaces **its own** two files entirely |
| Site | `scripts/render.mjs`, `scripts/check.mjs`, templates, CSS, `web/static/assets/js/course.js`, home and course pages | Opus rewrites; SOW 00b adapts to five courses; lesson SOWs never touch them |
| Shared sim | `sim/rng.js`, `sim/ode.js` (earlier releases); `sim/astro.js` (built by SOW 11, read-only afterwards) | SOW 11 owns `astro.js` |
| Lesson sim, scene, test | `web/static/assets/sim/<m>.js`, `scenes/<slug>.js`, `tests/sim/<m>.test.mjs` | the lesson SOW that lists them |
| Images | `web/static/assets/img/lessons/<slug>.webp` | generated after each wave by the coordinator (`gen-images.mjs`) |

Rules:
1. **Registry first.** All registry, concept, plan and dataset edits are done once in SOW 00, with generated stubs, so every lesson SOW edits only its own files and the build stays green at every step (stubs are valid lessons; `lake build` passes with stubs; only `lake exe export --release` fails until the last lesson is real).
2. A lesson SOW states "Files you own". Touching any other file is a stop-and-report event. If a SOW needs a new shared fact, dataset, concept or plan change, the implementer reports it; the coordinator forwards it to a registry amendment, never edits it inline.
3. Lesson `concepts` lists equal the binding map in SOW 00 section I10; every concept has at least one fact; `lake build` reports a mismatch.
4. Lessons may use only: own facts, the 14 original lessons' facts, registry datasets and generated facts, and facts and sim modules from **earlier waves** (stated in each SOW). Siblings in the same wave never depend on each other (except the two lessons of one SOW).
5. **Link rule.** `render.mjs` throws on a `lesson:slug` link to a lesson that is still a stub. A lesson SOW may link only to the 14 originals, earlier waves and its own pair. Forward links and the replacement of "Bài N" labels are done only in SOW 30.
6. Renderer behaviour for stubs: only lessons with written content appear in course pages, navigation and the sitemap (SOW 00b); stub pages are not generated.
7. Opus is rewriting `render.mjs`, templates, CSS, `course.js` and `check.mjs` at the same time as the lesson waves start; the lesson SOWs are written so that they do not need those files. SOW 00b must run after that rewrite lands.

### 2.2 Dependency map (data and code reused across waves)

- Wave 1 facts reused later: `ck-r` (SOW 02, used by SOW 10), Boltzmann constant fact (SOW 02, used by SOW 26), `c-nuoc` and `hc-kk-mol`-style facts (SOW 03/04/10), `as-*` and `luc-g` (SOW 01, used by Địa SOWs), `dl-*` (SOW 01; `dl-khoi-luong-electron` used by SOWs 23 and 24).
- `sim/astro.js` (SOW 11, wave 2) is used by SOW 17 (wave 3), SOW 28 and SOW 29 (wave 5). `tq-*`, `ts-*` facts from SOW 11 are used by SOWs 17 and 29.
- `sim/spectrum.js` with `wavelengthColor` (SOW 12, wave 2) is used by SOWs 18, 23, 24, 26.
- Wave 3 Lượng tử (SOW 18: `qd-h`, `qd-e`, `qd-ev`, `gt-*`, `interference.js`) feeds SOWs 23 to 27.
- SOW 17 (`kh-*`, `kq-*`) feeds SOWs 28 and 29; SOW 20 (`he-sinh-thai`) and SOW 07 (`quang-hop`) are linkable from SOW 28/29.
- The wave order above is therefore a hard order: do not start a wave before the previous one is accepted.

### 2.3 Registry acceptance (S0)
`lake build` passes with 57 stubs; `lake exe export` shows `plan` 71, concepts 143, datasets `places` (14) and `planets` (8); three negative tests from SOW 00 section H and I9 fail as expected; `lake exe export --release` fails (stubs) and says which lessons; `node scripts/render.mjs` still works (stubs skipped); `npm test` still passes.

## 3. Naming, module and scene rules

- **Slug** = `kebab-case`, ASCII, as in `curriculum-r3.md`; never changes once published. The Lean module is the PascalCase of the slug words (`mol-va-tinh-toan-hoa-hoc` becomes `MolVaTinhToanHoaHoc`); file `Knowledge/Data/Lessons/<Module>.lean`; stubs and imports are fixed by SOW 00.
- **Fact id** = `<prefix>-<name>`, 2 to 3 lowercase letters prefix unique per lesson as given in each SOW (examples: `dl-`, `as-`, `nh-`, `ck-`, `bt-` for uncertainty, `bd-` for maps); fact ids are globally unique (build-enforced). Never reuse a prefix; a collision is reported to the coordinator.
- **Quantities**: `mantissa`, `exp10`, `unit` in SI; the unit string is exactly as the SOW says; a `none` row has no quantity.
- **Sources**: textbook helpers `ly`, `hoa`, `sinh`, `dia` (and the `...B` helpers with `bai` only where verified); extension helper `ext` with the exact citation string from the SOW or registry (`lop := 0`). Never invent a bài number.
- **Sim module** `web/static/assets/sim/<name>.js`: pure ES module, no DOM, no Three.js, no `Math.random` (use `sim/rng.js`), no hard-coded physical constants that exist as facts (tests read them via `fact()` and `dataset()` from `tests/sim/_k.mjs`). Exports are the functions listed in the SOW with those exact names and argument order.
- **Test** `tests/sim/<name>.test.mjs`: `node:test`, reads numbers from Lean through `_k.mjs`; includes the checks listed in the SOW (facts versus formula within the stated tolerance, monotonicity, conservation, determinism with a fixed seed).
- **Scene** `web/static/assets/scenes/<slug>.js`: `export function mount(ctx) { ...; return { update(dt, t) {}, dispose() {} }; }` (synchronous, at most about 300 lines) using the runner API in `plan-r2.md` section 4 and `brief-scene.md`; no lights, no `scene.background`; `ctx.plastic` for solids, `ctx.palette` roles for colours, `ctx.outline` and `ctx.contactShadow` for one to three main objects; numbers through `ctx.num` / `ctx.sci` / `ctx.fmt`; all text from labels declared in Lean (`scene.labels`), both languages; facts read with `ctx.fact(id)`; datasets declared in `scene.data` and read with `ctx.data`; at least two user controls; the scene computes what it shows from the sim module and the facts (no invented numbers); an honest caption says which choices are scene choices (ranges, geometry, seeds).
- **Lean text**: Vietnamese first; English is a faithful translation written by the implementer; mnemonics Vietnamese only; description 40 to 155 chars; `scene.alt` at most 140; core 3 to 5; selfCheck 2 to 3; at least 1 confusion; `{q:id}` markers identical in both languages. No emoji. No names of tools or models in any repo file.
- **Concept ids and prerequisites** are fixed by SOW 00; a lesson SOW never edits them.

## 4. Waves

Each implementer reads `brief-r3.md`, its SOW and nothing else is required. Implementers run in the same checkout; each uses its own stub files so builds do not conflict (see `brief-r3.md` rule 5 for concurrent `lake build`).

| Wave | SOW | Lessons (slugs) | Gate: sibling SOW limits |
|---|---|---|---|
| W1 | 01 | do-luong-va-don-vi, ap-suat-va-luc-day | links only to originals |
| W1 | 02 | nhiet-va-nhiet-do, chat-khi-va-nhiet-dong-luc | |
| W1 | 03 | phan-ung-hoa-hoc, mol-va-tinh-toan-hoa-hoc | |
| W1 | 04 | oxi-khong-khi-su-chay, nuoc-va-dung-dich | |
| W1 | 05 | phan-tu-cua-su-song, van-chuyen-qua-mang | |
| W1 | 06 | he-mat-troi, ban-do-va-toa-do | |
| W2 | 07 | enzim-va-atp, quang-hop | may link to W1 |
| W2 | 08 | ho-hap-te-bao, phan-bao | |
| W2 | 09 | mach-dien-noi-tiep-song-song, thau-kinh-va-mat | |
| W2 | 10 | hidrocacbon-va-nhien-lieu, toc-do-phan-ung-va-can-bang | uses `ck-r` (SOW 02) |
| W2 | 11 | trai-dat-tu-quay, trai-dat-quay-mat-troi-mua | builds `sim/astro.js` |
| W2 | 12 | song-va-am-thanh, song-dien-tu-va-quang-pho | builds `sim/spectrum.js` |
| W3 | 13 | gen-protein-va-dot-bien, tien-hoa | |
| W3 | 14 | tieu-hoa-va-dinh-duong, tuan-hoan-va-ho-hap | |
| W3 | 15 | hat-nhan-va-phong-xa, oxi-hoa-khu-va-pin-dien | |
| W3 | 16 | kien-tao-mang, dong-dat-va-nui-lua | uses SOW 12 wave facts |
| W3 | 17 | khi-quyen, khi-hau-va-dai-khi-hau | imports `astro.js` |
| W3 | 18 | giao-thoa-anh-sang, quang-dien-va-photon | defines `qd-*` for Lượng tử |
| W4 | 19 | than-kinh-va-giac-quan, thuc-vat-nuoc-va-khoang | |
| W4 | 20 | vi-sinh-vat-va-mien-dich, he-sinh-thai | |
| W4 | 21 | ancol-axit-este, polime-va-vat-lieu | uses SOW 10 facts |
| W4 | 22 | vong-tuan-hoan-nuoc, thuy-trieu-va-dong-bien | |
| W4 | 23 | nguyen-tu-bo-quang-pho, luong-tinh-song-hat | uses SOW 12, 18; must not use SOW 24 |
| W4 | 24 | nguyen-ly-bat-dinh, hat-trong-hop | must not use SOW 23 |
| W5 | 25 | obitan-va-bang-tuan-hoan, hieu-ung-duong-ham | uses SOW 23, 24 |
| W5 | 26 | dai-nang-luong-va-led, laze | uses SOW 02, 12, 23, 24 |
| W5 | 27 | may-tinh-luong-tu (one lesson) | uses SOW 23, 24 |
| W5 | 28 | dat-va-sinh-quyen, dan-so-va-do-thi | uses SOW 17, 20; must not use SOW 29 |
| W5 | 29 | bien-doi-khi-hau, thien-nhien-viet-nam | uses SOW 11, 17; must not use SOW 28 |
| S30 | 30 | cross-links and release export | all |

Slug lists for the commands (copy exactly):
- W1: `do-luong-va-don-vi,ap-suat-va-luc-day,nhiet-va-nhiet-do,chat-khi-va-nhiet-dong-luc,phan-ung-hoa-hoc,mol-va-tinh-toan-hoa-hoc,oxi-khong-khi-su-chay,nuoc-va-dung-dich,phan-tu-cua-su-song,van-chuyen-qua-mang,he-mat-troi,ban-do-va-toa-do`
- W2: `enzim-va-atp,quang-hop,ho-hap-te-bao,phan-bao,mach-dien-noi-tiep-song-song,thau-kinh-va-mat,hidrocacbon-va-nhien-lieu,toc-do-phan-ung-va-can-bang,trai-dat-tu-quay,trai-dat-quay-mat-troi-mua,song-va-am-thanh,song-dien-tu-va-quang-pho`
- W3: `gen-protein-va-dot-bien,tien-hoa,tieu-hoa-va-dinh-duong,tuan-hoan-va-ho-hap,hat-nhan-va-phong-xa,oxi-hoa-khu-va-pin-dien,kien-tao-mang,dong-dat-va-nui-lua,khi-quyen,khi-hau-va-dai-khi-hau,giao-thoa-anh-sang,quang-dien-va-photon`
- W4: `than-kinh-va-giac-quan,thuc-vat-nuoc-va-khoang,vi-sinh-vat-va-mien-dich,he-sinh-thai,ancol-axit-este,polime-va-vat-lieu,vong-tuan-hoan-nuoc,thuy-trieu-va-dong-bien,nguyen-tu-bo-quang-pho,luong-tinh-song-hat,nguyen-ly-bat-dinh,hat-trong-hop`
- W5: `obitan-va-bang-tuan-hoan,hieu-ung-duong-ham,dai-nang-luong-va-led,laze,may-tinh-luong-tu,dat-va-sinh-quyen,dan-so-va-do-thi,bien-doi-khi-hau,thien-nhien-viet-nam`

## 5. After every wave (coordinator, in this order)

1. **Per-SOW acceptance** (each implementer ran it; the coordinator re-runs the whole wave):
```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
lake build && lake exe export && node scripts/render.mjs && npm test \
  && node scripts/check.mjs --only <wave slugs, comma separated>
```
Expected: no Lean error, `# fail 0`, `CHECK PASSED (N pages)` with N = 2 + 2 x (number of slugs) for `--only` runs (check.mjs needs network for the three.js CDN).
2. **Images**: `node scripts/gen-images.mjs --only <wave slugs>` (needs the image gateway env vars; never print them). It uses the plan entry `title.en` and `summary.en`. Review the images for wrong proportions and text artefacts; a broken image is removed (per the owner: broken images are dropped, not shipped).
3. **LLM fact review**: `node scripts/review.mjs --only <wave slugs>` (needs the API env vars; writes `build/review/`). Read every `error` and `warning`; compare with the textbook and the citation in the SOW; the flagged risky facts are listed in `curriculum-r3.md` section 6.
4. **Content-fix pass**: one Haiku implementer per reported lesson fixes Lean text and facts only (never ids, concepts or shared files), re-runs the acceptance command for that lesson, and reports. Facts that cannot be confirmed are rewritten more cautiously or removed (the build then tells which scene or section used them).
5. **Coordinator commit** with the attribution lines from the session, one commit per wave: `R3 wave N: <slugs>`.
6. Only then start the next wave.

## 6. Steps S0, S0b and S30 in detail

- **S0** (`sow-r3-00-registry.md`): run before anything else; acceptance in section 2.3. The coordinator commits.
- **S0b** (`sow-r3-00b-site-courses.md`): after Opus's rewrite of the site files and S0. Acceptance: `node scripts/render.mjs` produces five course pages in both languages (the three existing courses keep their routes; new: `/dia-ly/`, `/luong-tu/`, `/en/geography/`, `/en/quantum/`); badges (dia accent, luongtu primary); five-card responsive grid on home; extension sources displayed with their citation; only written lessons listed; `check.mjs` knows the five courses. Existing 14 lesson URLs unchanged.
- **S30** (`sow-r3-30-crosslinks.md`): after W5 is accepted. Then the final gate (below).

## 7. Final acceptance (release)

```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
npm run release
```
(= `lake build && lake exe export --release && node scripts/render.mjs && npm test && node scripts/check.mjs`). Expected: export shows 71 plan entries (Lý 15, Hóa 15, Sinh 16, Địa 14, Lượng tử 11) and 71 lessons; `CHECK PASSED` for all pages of both languages; all sim tests green. Then: `node scripts/review.mjs` (all lessons), `node scripts/gen-images.mjs` (missing images only), `grep -rn "Claude\|Anthropic" Knowledge web scripts tests` returns nothing in new files, no emoji in new files, `git status` shows only the intended files. The coordinator updates the site credit and the README counts and commits.

## 8. Risks and open questions

1. **Facts from memory** (list in `curriculum-r3.md` section 6): Hóa 8 solubility values, Sinh 8 enzyme and nerve values, food energy 4.3/4.1/9.3 kcal per gram, Vietnam census, station climate, Vietnam geometry numbers, Địa and Sinh chapter titles. The review pass in step 5.3 is the control; unconfirmed items are softened or dropped.
2. **Textbook versus modern values**: respiration 38 ATP (textbook) versus about 30 to 32 (modern), both stated; atmospheric pressure 103 360 Pa in some books versus 101 325 Pa; CO2 0.03 percent versus 0.04 percent.
3. **Check.lean limits**: Lean cannot verify prose or Vietnamese diacritics; `quantity` plausibility is checked by tests, not by Lean. Sources with `ext` pass `srcOk` only if the citation is non-empty and `lop = 0`; correctness of citations is a human and review task. Prefix collisions and unit strings are build-checked (unique fact ids) but unit spelling is not.
4. **Naming conflicts**: prefixes `bd-` (maps) and `bt-` (uncertainty) were deliberately kept apart; implementers must report any `id` collision at once. The 90-base HBB sequence in SOW 13 is self-checked by its test; if translation does not match, stop and report.
5. **Wave dependencies**: waves 3 to 5 use facts and modules from earlier waves (section 2.2). If an implementer cannot find a fact id it was told to reuse (for example the Boltzmann constant fact id in SOW 02, or `kq-giam-nhiet`), it reports instead of inventing.
6. **Renderer coupling**: stubs must not appear on the site, and a link to a stub breaks the build; S0b must implement "written lessons only" before W1 pages are checked. The release export fails until all 57 stubs are replaced by design.
7. **CDN**: `check.mjs` needs network for three.js; offline runs only get the Lean, test and render gates.
8. **Scale of the work**: 57 scenes is large; if a wave runs late, the plan allows shipping courses incrementally because stubs are hidden, but `--release` export (and so the deploy) requires all lessons.
9. **Owner decision pending**: drop of the decorative hero collage was already decided; no plan item depends on it.


## 9. Math course (Toán học): waves M1 and M2 (added)

Owner rules for math: adults and curious readers of every age; no textbook, grade or lesson number on any page; every lesson has a Three.js scene and one to three Lean-checked claims (registry design in `sow-r3-00f-math-registry.md`). Lesson list and facts: `curriculum-math.md`.

**Order:** S0, S0b, S0c, S0d, S0e, then **S0f** (`sow-r3-00f-math-registry.md`, run last of the registry steps because it makes additive edits to `Basic.lean`, `Check.lean`, `render.mjs`, `check.mjs`, `style.css`), then W1, M1, W2, M2, S30, S37. Math needs only `do-luong-va-don-vi` from W1 (lessons 11 and 14 name it as a prerequisite), so M1 may start right after W1 and M2 right after M1 if the coordinator wants to run math in parallel with W2 (different files, disjoint ownership).

| Wave | SOW | Lessons (slugs) | Notes |
|---|---|---|---|
| M1 | 31 | so-nguyen-va-so-nguyen-to, phan-so-va-phan-tram, bieu-thuc-va-phuong-trinh | builds `math-numtheory`, `math-fraction`, `math-equation` |
| M1 | 32 | ham-so-bac-nhat-va-do-thi, goc-tam-giac-va-dien-tich, dinh-ly-pytago | builds `math-linear`, `math-polygon`, `math-pythagoras` |
| M1 | 33 | tam-giac-dong-dang, duong-tron-va-so-pi, luong-giac | builds `math-similar`, `math-circle`, `math-trig` |
| M2 | 34 | phuong-trinh-bac-hai, luy-thua-va-logarit, day-so-va-cap-so | builds `math-quadratic`, `math-exponent`, `math-sequence` |
| M2 | 35 | to-hop-va-xac-suat, thong-ke-va-phan-phoi | `math-statistics` imports `math-probability` |
| M2 | 36 | dao-ham, tich-phan | one shared `math-calculus` |
| M2 | 37 | (no new lessons) | cross-links, theorem coverage, final math gate |

Wave slug lists for `--only`:
- M1: `so-nguyen-va-so-nguyen-to,phan-so-va-phan-tram,bieu-thuc-va-phuong-trinh,ham-so-bac-nhat-va-do-thi,goc-tam-giac-va-dien-tich,dinh-ly-pytago,tam-giac-dong-dang,duong-tron-va-so-pi,luong-giac`
- M2: `phuong-trinh-bac-hai,luy-thua-va-logarit,day-so-va-cap-so,to-hop-va-xac-suat,thong-ke-va-phan-phoi,dao-ham,tich-phan`

Rules that differ from sections 3 to 5: sibling SOWs of the same group do not link each other (SOW 37 adds all cross-links); math sims are named `math-*.js`; the per-wave gate additionally greps for textbook words and `Lớp N`. A SOW carries two or three lessons (brief-r3 says one or two per implementer: for math the coordinator may split a SOW by lesson).

**Final acceptance after math** replaces section 7 counts: 87 plan entries (Lý 15, Hóa 15, Sinh 16, Địa 14, Lượng tử 11, Toán 16), 184 concepts, `--complete` covers 87 lessons, six course cards on the home page.
