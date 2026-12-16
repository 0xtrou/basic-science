# Plan: knowledge.solo.engineer (release 1)

Binding input: `conviction.md` (same folder). Owner decisions applied here: (1) knowledge is modelled in **Lean 4** as the single source of truth; (2) accuracy reference = **pre-2016 Vietnamese textbooks (chương trình 2006)**; (3) the whole site is **bilingual, Vietnamese and English**; (4) audience = **general public** (adults relearning science), not exam prep, and the Vietnamese mnemonic is shown on the Vietnamese page only; (5) every page footer carries the co-author line "Đồng tác giả: Claude (Anthropic)" / "Co-authored with Claude (Anthropic)" and **no model version string appears in any file**.

Implementers (Haiku) read this file plus their own `sow-NN-*.md`. If a SOW and this file disagree, this file wins and the implementer reports the conflict at the end of the reply.

Verified in this sandbox: the Lean files under `ref/lean/` build with `lake build` (Lean 4.37.0, no Mathlib), export JSON, and fail the build on bad data (tested: wrong resistivity order, empty English side, mismatched `{q:}` placeholders, unknown fact reference). `ref/SAMPLE-lesson-NguyenTuElectron.lean.txt` is a compiled example of a filled lesson file (its `import Knowledge.Data.Datasets` is only needed when a lesson uses `Knowledge.Data.activityMnemonic`).

## 1. Pipeline and architecture

```
Knowledge/*.lean  --lake build-->  consistency checks (build fails on any inconsistency)
                  --lake exe export-->  build/knowledge.json
scripts/render.mjs (node, no deps): build/knowledge.json + web/templates + web/static  -->  dist/
scripts/check.mjs  (Playwright): serves dist/, tests every page in vi and en
wrangler pages deploy dist   (Opus; not part of any SOW)
```

- **Lean is the only place lesson facts and prose live.** HTML, CSS, JS and scenes contain no lesson prose. Scenes contain formulas and geometry; names and numbers that are *data* (elements, activity series, resistivities, refractive indices, reactions) come from Lean datasets via `ctx.data`.
- No framework, no JS build step. `render.mjs` is plain Node (`node:fs`, `node:path` only).
- Three.js **0.170.0** pinned via import map (jsDelivr). Home pages have no 3D and no import map.
- Output folder `dist/` (gitignored; the Cloudflare Pages build output; deployed prepared, no remote build command).
- `package.json` has scripts only: `build` = `lake build && lake exe export && node scripts/render.mjs`; `check` = `node scripts/check.mjs`; `release` = `lake build && lake exe export --release && node scripts/render.mjs && node scripts/check.mjs`. Lean lives in `~/.elan/bin`: `export PATH="$HOME/.elan/bin:$PATH"`.
- No analytics, cookies, external fonts or secrets.

## 2. Repo tree

```
knowledge-solo-engineer/
  lakefile.toml, lean-toolchain, Main.lean, Knowledge.lean        SOW-01 (copy of ref/lean)
  Knowledge/Basic.lean            types (Text, Quantity, Source, Concept, Fact, Lesson, datasets...)
  Knowledge/Check.lean            every consistency check
  Knowledge/Verify.lean           runs the checks at build time
  Knowledge/All.lean              registry: imports every data module (complete, with stubs)
  Knowledge/Data/Concepts.lean    29 concepts, prerequisite graph, sources          (SOW-01)
  Knowledge/Data/Plan.lean        the 14 lessons: order, slug, title, subject, stage (SOW-01)
  Knowledge/Data/Datasets.lean    elements, activity series, resistivity, media, solutions, reactions (SOW-01)
  Knowledge/Data/Lessons/<Module>.lean   one per lesson: `facts` and `lesson`        (lesson SOWs)
  web/templates/lesson.html, home.html                              SOW-02
  web/static/assets/css/style.css                                   SOW-02
  web/static/assets/js/scene-runner.js, lesson.js, format.js        SOW-02
  web/static/assets/scenes/<slug>.js                                lesson SOWs
  web/static/favicon.svg, web/static/_headers                       SOW-02
  scripts/render.mjs                                                SOW-02
  scripts/check.mjs                                                 SOW-03
  package.json, README.md, .gitignore                               SOW-02 (.gitignore: dist, build, .lake, node_modules, .wrangler)
  build/knowledge.json, dist/   (generated, ignored)
```

Parallel safety: the registry, concept graph, plan and datasets are written once by SOW-01 and the registry already imports every lesson module. A lesson SOW edits only its own `Knowledge/Data/Lessons/<Module>.lean` and creates its own `web/static/assets/scenes/<slug>.js`.

Slug to Lean module: `nguyen-tu-electron` NguyenTuElectron; `bang-tuan-hoan` BangTuanHoan; `lien-ket-hoa-hoc` LienKetHoaHoc; `kim-loai-dan-dien-va-chat-tro` KimLoaiDanDienVaChatTro; `chuyen-dong-va-luc` ChuyenDongVaLuc; `nang-luong` NangLuong; `dong-dien-va-dien-tro` DongDienVaDienTro; `axit-bazo-muoi` AxitBazoMuoi; `day-hoat-dong-hoa-hoc` DayHoatDongHoaHoc; `anh-sang-khuc-xa` AnhSangKhucXa; `dien-tu` DienTu; `te-bao` TeBao; `adn-di-truyen` AdnDiTruyen; `chat-ban-dan-va-chip` ChatBanDanVaChip.

## 3. The Lean model (as built in `ref/lean/`)

Read `ref/lean/Knowledge/Basic.lean` for exact fields. Design choices:

- **`Id := String`** (kebab-case) with build-time checks, not enums. Reason: parallel data files add ids without editing a shared inductive type, yet a typo is still caught because every reference is verified at build time. Fixed vocabularies that rarely change are real enums: `Subject`, `Stage`, `Kind`.
- **`Text {vi, en}`** for every human-readable field; `Text.both "H₂O"` for language-neutral strings. Check: no empty side anywhere (names, summaries, facts, every lesson string, labels, alt texts, dataset names, plan titles).
- **`Quantity {mantissa, exp10, unit}`**: exact decimals, no floats. 2,44 × 10⁻⁸ Ω·m is `⟨244, -10, "Ω·m"⟩`; 9,8 m/s² is `⟨98, -1, "m/s²"⟩`; 801 °C is `⟨801, 0, "°C"⟩`. Compared with exact integer arithmetic.
- **`Source {subject, lop, bai?, baiTitle?}`**: place in the pre-2016 Vietnamese textbooks. `bai` and `baiTitle` only when certain, otherwise omit. **Never invent a bài number or title.** Allowed lớp: Lý 6–12, Hóa 8–12, Sinh 6–12 (checked). Every concept needs at least one source (checked).
- **`Concept`** (id, name, subject, stage, summary, prereqs, sources): the knowledge graph, fixed in `Concepts.lean`. Checks: unique ids, prereqs resolve, graph acyclic, prereq stage ≤ stage, sources valid.
- **`Fact`** (id, concept, statement, optional quantity, sources): atomic statements. Numeric facts carry a `Quantity`; prose cites them with `{q:fact-id}`.
- **`Lesson`** (slug, description, lead, concepts, core, sections, confusions, selfCheck, scene, optional vi-only `mnemonic`). Order, title, môn, giai đoạn and card summary come from `Plan.lean`, so a lesson cannot drift from the plan.
- **Datasets** (`Datasets.lean`, owned by SOW-01, do not edit): `elements` (first 18), `activitySeries` (with the câu nhớ words), `resistivity`, `media` (refractive indices), `solutions`, `reactions`. Checks encode domain logic: shells sum to Z, capacities 2/8/8, nhóm = outer electrons, series order K Na Mg Al Zn Fe Pb H Cu Ag Au, the câu nhớ equals the words in order, every metal before H has `displacesH`, only K and Na react with cold water, resistivity strictly ascending with gold 3rd, refractive index ascending, every reaction is allowed by the series, and **completeness: every testable (metal, solution) pair that the series says reacts has an equation**. Facts `rho-ag, rho-cu, rho-au, rho-al, rho-fe, n-khong-khi, n-nuoc, n-thuy-tinh, n-kim-cuong` are generated from the datasets (one place for the numbers) and can be cited as `{q:rho-au}`.
- **Mnemonic**: `Knowledge.Data.activityMnemonic` (phrase + (word, symbol) pairs) is generated from the series. Only the activity-series lesson sets `mnemonic := some Knowledge.Data.activityMnemonic`. It is **Vietnamese only**: the renderer shows it on the vi page and omits it on the en page; English prose never mentions it. The bilingual check does not apply to it.
- **Enforcement**: `Verify.lean` runs `#eval` over `errors`; a non-empty list throws and `lake build` fails with the list. `lake exe export` re-checks and exits 1. `lake exe export --release` adds `releaseErrors` (all 14 lessons exist; every concept is taught and has at least one fact). Why `#eval`, not `decide` or `native_decide`: the data holds strings and long lists, where `decide` hits kernel reduction limits and `native_decide` adds trust in the compiler; an interpreted check with readable error messages is the pragmatic choice. The checks are ordinary total functions, so they can later be proved.
- **Learning-order check**: for each concept in a lesson, any prerequisite taught in some lesson must be taught in the same or an earlier lesson.

### 3.1 Writing rules for Lean lesson data (every lesson SOW)

1. **Audience: the general public**, adults relearning science. Plain everyday language, short sentences, warm tone, explain each term the first time it appears (a few words in brackets are fine). No exam-style drills, no "ghi nhớ để thi". Textbooks are the accuracy reference, not the tone. "Tự kiểm tra / Check yourself" = 2 or 3 friendly questions with a hidden answer, in the spirit of "can you explain it to a friend?".
2. Write **Vietnamese first** with pre-2016 textbook terminology (table in 3.2), then the English side with standard English science terms. Same meaning, not a loose paraphrase. No fact on one side only.
3. Use only the facts listed in the SOW. Do not invent numbers, names, dates or bài numbers. Never write a model name or version anywhere.
4. A number that exists as a fact: write `{q:fact-id}` in **both** `vi` and `en` strings (renderer formats it: vi `2,44 × 10⁻⁸ Ω·m`, en `2.44 × 10⁻⁸ Ω·m`). Both sides must cite the same ids.
5. Inline markup allowed in any string: `**bold**` and `[label](lesson:<slug>)` (link to another lesson, slug must exist). No HTML.
6. Plain text with Unicode sub/superscripts (H₂O, Na⁺, 10⁻⁸). Escape `"` as `\"` in Lean strings. A long string may span lines with `++`.
7. Lesson shape: `core` 3 to 5 items; `sections` each an h3 with `paras`, `bullets`, optional `table`; `confusions` at least 1; `selfCheck` 2 or 3 Q&A; `description` 40 to 155 characters on each side; `scene.alt` at most 140 characters each side.
8. Scene UI texts go in `scene.labels` (key + Text) and are read in the scene with `ctx.t(key, vars)`. Nothing a scene shows (buttons, sliders, readouts, 3D labels) is hard-coded.
9. After writing run `lake build` and fix every reported problem.

### 3.2 Terminology (Vietnamese textbook term = English)

hiđro = hydrogen; oxi = oxygen; nơtron = neutron; nguyên tử khối = atomic mass; số hiệu nguyên tử (Z) = atomic number; lớp electron = electron shell; lớp ngoài cùng = outer shell; ion dương/âm = cation/anion; liên kết ion = ionic bond; liên kết cộng hóa trị = covalent bond; quy tắc bát tử = octet rule; chu kì = period; nhóm = group; kim loại kiềm = alkali metal; halogen = halogen; khí hiếm = noble gas; chất trơ = inert (unreactive) substance; chất dẫn điện / chất cách điện = conductor / insulator; điện trở suất = resistivity; điện trở = resistance; hiệu điện thế = voltage; cường độ dòng điện = current; dãy hoạt động hóa học của kim loại = reactivity series of metals; phản ứng thế = displacement reaction; axit / bazơ / muối = acid / base / salt; trung hòa = neutralisation; quỳ tím = litmus paper; khúc xạ = refraction; tia tới / tia khúc xạ / pháp tuyến = incident ray / refracted ray / normal; phản xạ toàn phần = total internal reflection; chiết suất = refractive index; từ trường = magnetic field; cảm ứng điện từ = electromagnetic induction; động năng / thế năng / cơ năng = kinetic / potential / mechanical energy; tế bào = cell; màng sinh chất = cell membrane; chất tế bào = cytoplasm; nhân = nucleus; ti thể = mitochondrion; lục lạp = chloroplast; ribôxôm = ribosome; ADN = DNA; nuclêôtit = nucleotide; gen = gene; nhiễm sắc thể = chromosome; gen trội / gen lặn = dominant / recessive gene; kiểu gen / kiểu hình = genotype / phenotype; chất bán dẫn = semiconductor; pha tạp = doping; lỗ trống = hole; điốt, tranzito = diode, transistor.

## 4. JSON contract (`build/knowledge.json`, produced by `Main.lean`)

```
{ "plan":     [ { order, slug, title:{vi,en}, subject:"ly|hoa|sinh", stage:1|2|3, summary:{vi,en} } x14 ],
  "concepts": [ { id, name:{vi,en}, subject, stage, summary:{vi,en}, prereqs:[id], sources:[Source] } ],
  "facts":    [ { id, concept, statement:{vi,en}, quantity:null | {mantissa, exp10, unit, value}, sources:[Source] } ],
  "lessons":  [ { ...plan fields, description:{vi,en}, lead:{vi,en}, concepts:[id], core:[Text],
                  sections:[{heading:Text, paras:[Text], bullets:[Text], table:null|{caption:Text,header:[Text],rows:[[Text]]}}],
                  confusions:[Text], selfCheck:[{q:Text,a:Text}],
                  scene:{alt:Text, altLong:Text, caption:Text, labels:[{key, text:Text}], data:[datasetName]},
                  mnemonic: null | { phrase:"Khi Nào ...", pairs:[[word, symbol], ...] } } ],
  "datasets": { elements, activitySeries, resistivity, media, solutions, reactions }   // field names as in Basic.lean
}
Source = { subject, lop, bai: n|null, baiTitle: Text|null }       Text = { "vi": "...", "en": "..." }
```
`lessons` holds only lessons already written (partial builds work).

## 5. Site structure, URLs, i18n

| Page | Vietnamese | English |
|---|---|---|
| Home | `/` | `/en/` |
| Lesson | `/bai/<slug>/` | `/en/lesson/<slug>/` |

Slugs are identical. Assets are shared (`/assets/...`, `/favicon.svg`). Every page has `<html lang>`, a self `rel="canonical"`, `<link rel="alternate" hreflang="vi">`, `hreflang="en"`, `hreflang="x-default"` (the vi URL), and a visible switch inside `.site-header`: `<a class="lang-switch" lang="en" hreflang="en" href="…same page in the other language">English</a>` (on the en page: `lang="vi"`, text `Tiếng Việt`). Canonical host `https://knowledge.solo.engineer`.

UI strings live in **one table in `scripts/render.mjs`** (`UI = { vi: {…}, en: {…} }`; interface, not knowledge). Complete in both languages:

| key | vi | en |
|---|---|---|
| siteName | Kiến thức cơ bản | Basic Science |
| skip | Bỏ qua, tới nội dung | Skip to content |
| home | Trang chủ | Home |
| stage | Giai đoạn | Stage |
| lesson | Bài | Lesson |
| core | Ý chính | Key ideas |
| explain | Giải thích | Explanation |
| mnemonicTitle | Câu nhớ | (vi only, unused in en) |
| confusions | Dễ nhầm | Common mix-ups |
| check | Tự kiểm tra | Check yourself |
| showAnswer | Xem đáp án | Show answer |
| navLabel | Chuyển bài | Lesson navigation |
| fallback | Thiết bị của bạn không hiển thị được hình 3D. Mô tả hình: | Your device cannot show the 3D view. Description: |
| sources | Theo SGK (chương trình trước 2016) | Vietnamese textbooks (pre-2016 curriculum) |
| footer | Nội dung học tập cơ bản, đối chiếu với sách giáo khoa Việt Nam trước 2016. Hình 3D chỉ để minh họa, không phải mô phỏng chính xác. | Basic study notes, checked against pre-2016 Vietnamese textbooks. The 3D views are illustrations, not exact simulations. |
| coauthor | Đồng tác giả: Claude (Anthropic) | Co-authored with Claude (Anthropic) |
| langSwitchText | English | Tiếng Việt |
| homeTitle | Kiến thức khoa học cơ bản | Basic science knowledge |
| homeIntro | Các bài ngắn về Vật lý, Hóa học, Sinh học. Mỗi bài có hình 3D để xoay và thử. Đọc theo thứ tự từ Bài 1 đến Bài 14 sẽ dễ hiểu nhất. | Short lessons in Physics, Chemistry and Biology. Each has a 3D view you can rotate and try. Reading Lesson 1 to 14 in order works best. |
| subject.ly, .hoa, .sinh | Vật lý, Hóa học, Sinh học | Physics, Chemistry, Biology |
| stageTitle.1, .2, .3 | Giai đoạn 1 · Nền tảng; Giai đoạn 2 · Mở rộng; Giai đoạn 3 · Chuyên đề | Stage 1 · Foundations; Stage 2 · Expanding; Stage 3 · Special topics |

Source label (lesson tag and home card): collect `sources` of the lesson's concepts, group by subject in order ly, hoa, sinh, unique lớp ascending: vi `Hóa học 9, 10 · Vật lý 7`; en `Chemistry 9, 10 · Physics 7`.

## 6. Renderer contract (`scripts/render.mjs`)

`node scripts/render.mjs [--in build/knowledge.json] [--out dist] [--selftest]`.

1. Validate input exists; wipe `--out`; copy `web/static/**` recursively into it; copy the JSON to `dist/knowledge.json`.
2. For `vi` and `en`: render the home page and one page per lesson in `lessons` (ordered by `order`). Prev/next = neighbouring `plan` entries that exist in `lessons`.
3. Templates `web/templates/home.html`, `lesson.html` with slots `{{NAME}}` (computed fragments) and `{{ui.KEY}}` (from `UI`). Every Lean string is HTML-escaped first, then `{q:id}` is replaced by the formatted quantity (unknown id or null quantity throws), then inline markup (`**x**` to `<strong>`, `[x](lesson:slug)` to `<a href="<lesson URL in this language>">`; unknown slug throws).
4. `formatQuantity(q, lang)` lives in the shared ES module `web/static/assets/js/format.js` (exports `formatQuantity`; no imports), which `render.mjs` imports by path and the browser runner imports as `./format.js`. Rule: if `-4 ≤ exp10 ≤ 0` plain decimal with `-exp10` decimals (`⟨98,-1⟩` `9,8`/`9.8`; `⟨10003,-4⟩` `1,0003`/`1.0003`; `⟨15,-1⟩` `1,5`/`1.5`). If `0 < exp10 ≤ 3` the integer `mantissa × 10^exp10`; `exp10 = 0` the integer. Otherwise scientific: `n` = digit count of `|mantissa|`; mantissa part = digits with a separator after the first digit (keep trailing zeros); exponent `exp10 + n - 1`; printed ` × 10` + superscript digits (`⁻⁰¹²³⁴⁵⁶⁷⁸⁹`). Separator `,` for vi, `.` for en. Append a space and the unit when the unit is non-empty. Negative mantissa gets a leading `−`. Examples: `⟨244,-10,"Ω·m"⟩` vi `2,44 × 10⁻⁸ Ω·m`, en `2.44 × 10⁻⁸ Ω·m`; `⟨97,-9,"Ω·m"⟩` `9,7 × 10⁻⁸ Ω·m`; `⟨159,-10,"Ω·m"⟩` `1,59 × 10⁻⁸ Ω·m`; `⟨801,0,"°C"⟩` `801 °C`; `⟨1,-10,"m"⟩` `1 × 10⁻¹⁰ m`.
5. Mnemonic: if `lesson.mnemonic` exists and lang is `vi`, emit after the lesson sections (inside `#giai-thich`): `<aside class="mnemonic"><h3>Câu nhớ</h3><p><strong>phrase</strong></p><table>…</table></aside>` (table `<caption>` = the phrase; rows = word, symbol; header cells proper). In `en` emit nothing.
6. `--selftest`: builds an in-memory sample knowledge object (one lesson with a table, a `{q:}`, a `lesson:` link, a mnemonic), renders to a temp dir and asserts: files exist at the URLs in section 5 for both languages; `html lang`; hreflang links; formatted numbers above; escaping of `<`; the source label; the vi page contains `class="mnemonic"` and the en page does not; both languages' footers contain the co-author line from `UI`; unknown `{q:}` throws. Prints `SELFTEST OK`.
7. `DATA_JSON` slot: `{"lang":"vi","labels":{key: textInThisLang},"data":{name: dataset}}` (only datasets named in `scene.data`; datasets keep `{vi,en}` Text), with `<` escaped as `<`.

## 7. Templates

`web/templates/lesson.html` (exactly):

```html
<!doctype html>
<html lang="{{LANG}}">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>{{TITLE}} · {{ui.siteName}}</title>
  <meta name="description" content="{{DESCRIPTION}}">
  <link rel="canonical" href="{{CANONICAL}}">
  {{ALT_LINKS}}
  <link rel="icon" href="/favicon.svg" type="image/svg+xml">
  <link rel="stylesheet" href="/assets/css/style.css">
  <script type="importmap">
  { "imports": {
      "three": "https://cdn.jsdelivr.net/npm/three@0.170.0/build/three.module.js",
      "three/addons/": "https://cdn.jsdelivr.net/npm/three@0.170.0/examples/jsm/" } }
  </script>
  <link rel="modulepreload" href="https://cdn.jsdelivr.net/npm/three@0.170.0/build/three.module.js">
</head>
<body>
  <a class="skip-link" href="#main">{{ui.skip}}</a>
  <header class="site-header">
    <a class="site-header__brand" href="{{HOME_HREF}}">{{ui.siteName}}</a>
    {{LANG_SWITCH}}
  </header>
  <main id="main">
    <article class="lesson">
      <header class="lesson__head">
        <p class="crumbs"><a href="{{HOME_HREF}}">{{ui.home}}</a> › {{MON}} › {{ui.stage}} {{GD}}</p>
        <h1>{{TITLE}}</h1>
        <p class="lead">{{LEAD}}</p>
        <p class="tags">
          <span class="tag tag--{{MON_KEY}}">{{MON}}</span>
          <span class="tag">{{ui.stage}} {{GD}}</span>
          <span class="tag">{{ui.lesson}} {{ORDER}}</span>
          <span class="tag" title="{{ui.sources}}">{{SOURCES}}</span>
        </p>
      </header>
      <figure class="stage" id="stage">
        <div class="stage__frame">
          <canvas data-scene="{{SLUG}}" role="img" aria-label="{{ALT_SHORT}}" aria-describedby="cap"></canvas>
          <div class="stage__labels" aria-hidden="true"></div>
        </div>
        <p class="stage__fallback" hidden>{{ui.fallback}} {{ALT_LONG}}</p>
        <div class="stage__controls"></div>
        <figcaption id="cap">{{CAPTION}}</figcaption>
      </figure>
      <section id="y-chinh" aria-labelledby="h-y-chinh"><h2 id="h-y-chinh">{{ui.core}}</h2><ul>{{CORE}}</ul></section>
      <section id="giai-thich" aria-labelledby="h-giai-thich"><h2 id="h-giai-thich">{{ui.explain}}</h2>{{SECTIONS}}</section>
      <section id="de-nham" class="callout" aria-labelledby="h-de-nham"><h2 id="h-de-nham">{{ui.confusions}}</h2><ul>{{CONFUSIONS}}</ul></section>
      <section id="tu-kiem-tra" aria-labelledby="h-tu-kiem-tra"><h2 id="h-tu-kiem-tra">{{ui.check}}</h2><ol class="qa">{{SELFCHECK}}</ol></section>
      <nav class="lesson-nav" aria-label="{{ui.navLabel}}">{{NAV}}</nav>
    </article>
  </main>
  <footer class="site-footer"><p>{{ui.footer}}</p><p class="site-footer__credit">{{ui.coauthor}}</p></footer>
  <script type="application/json" id="lesson-data">{{DATA_JSON}}</script>
  <script type="module" src="/assets/js/lesson.js"></script>
</body>
</html>
```
`{{SECTIONS}}` already includes the mnemonic aside when applicable (inside `#giai-thich`).

Fragments: `CORE`, `CONFUSIONS` = `<li>…</li>`; `SELFCHECK` = `<li><p>Q</p><details><summary>{{ui.showAnswer}}</summary><p>A</p></details></li>`; `SECTIONS` per section = `<h3>` + `<p>` per para + `<ul>` for bullets + table (`<table><caption>`, header cells `<th scope="col">`, first body cell of each row `<th scope="row">`); `NAV` = `<a rel="prev" href="…">← Title</a>` and `<a rel="next" href="…">Title →</a>`; `ALT_LINKS` = three alternate links.

`web/templates/home.html`: same `<head>` minus import map and modulepreload; `<body>`: skip link, header (brand + `{{LANG_SWITCH}}`), `<main id="main">` with `.home-hero` (`<h1>{{ui.homeTitle}}</h1><p>{{ui.homeIntro}}</p>`) then `{{MON_SECTIONS}}`, and the same footer (footer + coauthor paragraphs). Grouping: môn order ly, hoa, sinh; inside each, stage 1 to 3; empty groups omitted:

```html
<section class="mon" aria-labelledby="mon-ly"><h2 class="mon__title" id="mon-ly">Vật lý</h2>
  <div class="gd"><h3 class="gd__title">Giai đoạn 1 · Nền tảng</h3>
    <ul class="cards"><li class="card"><a href="/bai/chuyen-dong-va-luc/">
      <span class="card__no">Bài 5</span><span class="card__title">…</span>
      <span class="card__desc">…</span><span class="card__src">Vật lý 8, 10</span></a></li></ul></div></section>
```
Cards sorted by order; only lessons present in `lessons`.

`lesson.js` (exact):
```js
import { runScene } from './scene-runner.js';
const c = document.querySelector('canvas[data-scene]');
if (c) {
  const page = JSON.parse(document.getElementById('lesson-data').textContent);
  runScene(c, new URL('../scenes/' + c.dataset.scene + '.js', import.meta.url).href, page);
}
```

### 7.1 CSS contract
Classes: `.skip-link .site-header .site-header__brand .lang-switch .site-footer .site-footer__credit .lesson .lesson__head .crumbs .lead .tags .tag .tag--ly .tag--hoa .tag--sinh .stage .stage.is-fallback .stage__frame .stage__labels .stage__label .stage__fallback .stage__controls .callout .mnemonic .qa .lesson-nav .ctl .ctl--slider .ctl--buttons .readout .home-hero .mon .mon__title .gd .gd__title .cards .card .card__no .card__title .card__desc .card__src`.
Tokens: background `#fbfaf7`, text `#1b1f24`, muted `#4b5563`, accent `#0b5cad`, stage background `#0f172a`, focus ring `3px solid #f59e0b` offset 2px. System fonts, 18px base, line-height 1.65, content max-width 46rem, mobile-first (`.cards` two columns from 40rem), `.stage__frame` aspect-ratio 4/3 (16/10 from 40rem), radius 12px, canvas `touch-action: pan-y`, controls minimum 44px, `prefers-reduced-motion` disables transitions, AA contrast, no dark theme in release 1.

## 8. Scene interface (exact)

### 8.1 Scene module `web/static/assets/scenes/<slug>.js`
```js
import * as THREE from 'three';
export function mount(ctx) { return { update(dt, t) {}, dispose() {} }; }  // dispose optional
```
1. `mount` is synchronous; throwing puts the page into fallback.
2. `update(dt, t)` is a pure function of state and dt/t. `update(0, t)` must show the correct pose for current controls (reduced motion relies on it). Animate from `t`, not by accumulating.
3. Control handlers mutate a state object then call `ctx.requestRender()`.
4. Never call `renderer.render/setSize/dispose` or `requestAnimationFrame`. Objects you remove from the scene graph yourself you dispose yourself; the runner disposes what is still in the graph at unload.
5. At most about 250 lines; `InstancedMesh` for more than about 60 identical meshes; no external assets (textures may be drawn on a 2D canvas).
6. **No hard-coded language.** Every visible string comes from `ctx.t(key, vars)` (Lean `scene.labels`) or `ctx.tx(textObject)` (Text objects from `ctx.data`). Formula text identical in both languages (`Na⁺`, `H₂O`) may be a literal. Scenes never show the Vietnamese mnemonic.
7. Colours from `ctx.palette`.

### 8.2 `ctx`
```js
ctx = {
  THREE, canvas, renderer, scene, camera,   // scene.background = palette.bg; camera = Perspective(45, aspect, .1, 100) at (0,0,8)
  size: { width, height }, reducedMotion, palette, lang: 'vi' | 'en',
  data,                      // { [datasetName]: dataset } as in the JSON contract (Text fields are {vi,en})
  t(key, vars = {}),         // label text in current language; "{name}" replaced from vars; unknown key throws
  tx(text),                  // text.vi or text.en
  fmt(quantity),             // formatQuantity(quantity, lang): e.g. '2,44 × 10⁻⁸ Ω·m'
  requestRender(),           // reduced motion: update(0, 2) + render once; normal mode: no-op
  onResize(cb),              // cb(width, height)
  orbit(opts = {}),          // OrbitControls on camera+canvas; defaults enableZoom=false, enablePan=false, enableDamping=true; Object.assign(opts)
  addLabel(text, target),    // text string; target Object3D or Vector3; returns { el, setText, remove }
  ui: {
    slider({ label, min, max, step = 1, value, unit = '', onInput }) -> { input, set(v) },
    buttons({ label, options: [{ value, text }], value, onChange }) -> { set(v) },
    readout(label, { live = true } = {}) -> { set(text) },
  },
}
```
Labels and texts passed to `ui.*` are already translated strings. `slider` and `buttons` call their callback once at creation. `live: true` is `aria-live="polite"`: call `set` only on user-driven changes; use `live: false` for per-frame values. `ui.*` elements are appended in call order to `.stage__controls`.

Palette: `{ bg:0x0f172a, panel:0x1e293b, text:0xe2e8f0, muted:0x94a3b8, proton:0xef4444, neutron:0x94a3b8, electron:0x38bdf8, cation:0xfb923c, anion:0xa78bfa, gold:0xf5c542, silver:0xcbd5e1, copper:0xc9772f, aluminium:0xa8b4c4, iron:0x8b8f98, accent:0x2dd4bf, warn:0xfacc15, good:0x22c55e, bad:0xf43f5e }`.

### 8.3 Runner (`scene-runner.js`: `export async function runScene(canvas, sceneUrl, page)`)
- `canvas.dataset.sceneState`: `loading`, then `ready` after the first rendered frame, or `fallback` (no WebGL: `console.warn`; mount threw or import failed: `console.error`). Fallback: `.stage` gets `is-fallback`, canvas hidden, `.stage__fallback` un-hidden.
- `WebGLRenderer({ canvas, antialias: true, preserveDrawingBuffer: true })` (needed by the check's pixel test), pixel ratio `min(devicePixelRatio, 2)`.
- Size from `.stage__frame` via `ResizeObserver`; loop via `requestAnimationFrame`, `dt = min(Δ, 0.05)`; paused when offscreen (`IntersectionObserver`) or `document.hidden`; reset `last` on resume.
- Reduced motion: no loop; one frame via `update(0, 2)`; `requestRender` and orbit `change` re-render.
- `pagehide`: stop loop, `dispose?.()`, traverse `scene` disposing geometries, materials and material textures, dispose orbit, remove labels, `renderer.dispose()`, disconnect observers.
- `ctx.lang`, `ctx.data` and the label dictionary come from `page` = `{lang, labels, data}`.

## 9. Lesson table (14 lessons; fixed in `Plan.lean`)

| Bài | slug | Title vi / en | Môn | GĐ | Concepts covered | SOW |
|---|---|---|---|---|---|---|
| 1 | `nguyen-tu-electron` | Nguyên tử và electron / Atoms and electrons | Hóa | 1 | nguyen-tu, electron-lop, ion | 03 |
| 2 | `bang-tuan-hoan` | Bảng tuần hoàn các nguyên tố / The periodic table | Hóa | 1 | bang-tuan-hoan | 04 |
| 3 | `lien-ket-hoa-hoc` | Liên kết hóa học / Chemical bonds | Hóa | 1 | lien-ket-ion, lien-ket-cong-hoa-tri | 04 |
| 4 | `kim-loai-dan-dien-va-chat-tro` | Kim loại dẫn điện & chất trơ / Conductive metals & inert substances | Hóa | 1 | lien-ket-kim-loai, kim-loai-dan-dien, chat-tro | 05 |
| 5 | `chuyen-dong-va-luc` | Chuyển động và lực / Motion and force | Lý | 1 | chuyen-dong, luc | 06 |
| 6 | `nang-luong` | Năng lượng và sự chuyển hóa / Energy and its transformations | Lý | 1 | nang-luong, bao-toan-nang-luong | 06 |
| 7 | `dong-dien-va-dien-tro` | Dòng điện và điện trở / Electric current and resistance | Lý | 1 | dong-dien, dien-tro | 07 |
| 8 | `axit-bazo-muoi` | Axit, bazơ và muối / Acids, bases and salts | Hóa | 2 | axit-bazo, muoi, thang-ph | 08 |
| 9 | `day-hoat-dong-hoa-hoc` | Dãy hoạt động hóa học / The reactivity series | Hóa | 2 | day-hoat-dong | 05 |
| 10 | `anh-sang-khuc-xa` | Ánh sáng và sự khúc xạ / Light and refraction | Lý | 2 | khuc-xa, phan-xa-toan-phan | 08 |
| 11 | `dien-tu` | Điện và từ / Electricity and magnetism | Lý | 2 | tu-truong, cam-ung-dien-tu | 07 |
| 12 | `te-bao` | Tế bào / The cell | Sinh | 2 | te-bao, bao-quan | 09 |
| 13 | `adn-di-truyen` | ADN và di truyền / DNA and heredity | Sinh | 2 | adn, di-truyen-mendel | 09 |
| 14 | `chat-ban-dan-va-chip` | Chất bán dẫn và chip / Semiconductors and chips | Lý | 3 | chat-ban-dan, chip | 10 |

Stage to lớp guideline (informational, not enforced): giai đoạn 1 mostly lớp 6–8 basics (Hóa 10 bonding is pulled forward because it is needed early), giai đoạn 2 lớp 9–10, giai đoạn 3 uses lớp 11–12.

## 10. Standard procedure for every lesson SOW

1. Read sections 3, 6 to 8 of this plan, `ref/lean/Knowledge/Basic.lean`, `ref/SAMPLE-lesson-NguyenTuElectron.lean.txt` and (after SOW-03) the reference lesson `Knowledge/Data/Lessons/NguyenTuElectron.lean` and `web/static/assets/scenes/nguyen-tu-electron.js`.
2. Fill your lesson's Lean module(s): `facts` (every fact in the SOW, ids as given, with sources) and `lesson`. Keep `namespace` and `def` names unchanged (the registry imports `Knowledge.Data.<Module>.facts` and `.lesson`).
3. Write the scene module per section 8; texts via `ctx.t` with labels defined in `scene.labels`.
4. Run `export PATH="$HOME/.elan/bin:$PATH"; lake build && lake exe export && node scripts/render.mjs && node scripts/check.mjs --only <slug>[,<slug2>]`. All must pass (`CHECK PASSED`).
5. Touch nothing outside the SOW's list. Never edit `Concepts.lean`, `Plan.lean`, `Datasets.lean`, `All.lean`, `Check.lean`, `Basic.lean`, templates, CSS, runner, scripts. If you think one is wrong, say so at the end of your reply.
6. Do not commit; Opus commits.

## 11. SOW index

| SOW | Name | Creates | Depends on | Parallel-safe |
|---|---|---|---|---|
| 01 | Lean core | copy `ref/lean` into the repo; verify build and negative tests | none | yes, with 02 |
| 02 | Web shell | `render.mjs`, templates, CSS, runner, lesson.js, favicon, headers, package.json, README, .gitignore | none (selftest uses an in-memory sample) | yes, with 01 |
| 03 | Check script + reference lesson 1 | `scripts/check.mjs`, `NguyenTuElectron.lean`, `nguyen-tu-electron.js` | 01, 02 | no (sets the pattern) |
| 04 | Hóa nền tảng | lessons 2, 3 | 01, 02, 03 | yes |
| 05 | Kim loại & dãy hoạt động | lessons 4, 9 | 01, 02, 03 | yes |
| 06 | Cơ học & năng lượng | lessons 5, 6 | 01, 02, 03 | yes |
| 07 | Điện & từ | lessons 7, 11 | 01, 02, 03 | yes |
| 08 | Axit-bazơ & quang học | lessons 8, 10 | 01, 02, 03 | yes |
| 09 | Sinh học | lessons 12, 13 | 01, 02, 03 | yes |
| 10 | Bán dẫn & chip | lesson 14 | 01, 02, 03 | yes |

SOW 04 to 10 touch disjoint files. When run in parallel, one implementer's `lake build` may see another's half-written module; if the error points to a file outside your SOW, wait and rebuild. Final acceptance (Opus): `npm run release` ends with `CHECK PASSED (30 pages)` (2 homes + 14 lessons × 2 languages).

## 12. Questions for Opus

1. Concept to lớp mapping in `Concepts.lean` is from memory of the pre-2016 syllabus (Hóa 10 bonding; Lý 11 semiconductors and total internal reflection; Sinh 9 ADN and Menđen). No bài numbers are recorded. Worth an owner skim.
2. URL scheme: `/bai/<slug>/` and `/en/lesson/<slug>/`. Change if you prefer `/en/bai/<slug>/`.
3. Lesson 14 (semiconductors) is môn Lý. Lesson 9 is giai đoạn 2, lesson 4 giai đoạn 1.
4. Stage 1 includes Hóa 10 bonding (pulled forward from the owner's original roadmap).
5. Playwright needs jsDelivr (reachable here). Offline CI would fail; vendoring Three.js is out of scope.
6. Cloudflare Pages custom domain and DNS are not covered by any SOW.
7. `check.mjs` reads canvas pixels with `drawImage` (needs `preserveDrawingBuffer: true`), not PNG screenshots, to avoid a PNG decoder dependency.
8. English is written by the same Haiku implementer by hand (no machine translation); a native-English review pass after release is advisable.
9. The `ref/lean` files are production code I wrote and compiled (not just snippets) because Lean is hard to get right blind; SOW-01 only copies and verifies them.
