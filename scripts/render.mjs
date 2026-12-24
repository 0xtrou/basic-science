#!/usr/bin/env node
// Renders the static site from build/knowledge.json (Lean export) with web/templates and copies web/static into dist/.
// Usage: node scripts/render.mjs [--in build/knowledge.json] [--out dist] [--selftest]
import { mathModules } from './math-modules.mjs';
import { models } from '../web/static/assets/js/math-models.js';
const moduleOf = l => l.subject === 'toan' ? mathModules[l.stage-1] : undefined;
import { practice } from './practice.mjs';
import katex from 'katex';
import fs from 'node:fs';
import path from 'node:path';
import os from 'node:os';
import crypto from 'node:crypto';
import { fileURLToPath } from 'node:url';
import { formatQuantity } from '../web/static/assets/js/format.js';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
// Checked sources by lesson slug, written by scripts/sources.mjs to archives/<course>/<slug>.json.
const ARCHIVES = path.join(ROOT, 'archives');
const checked = Object.fromEntries(fs.readdirSync(ARCHIVES, { withFileTypes: true })
  .filter((d) => d.isDirectory() && d.name !== 'library')
  .flatMap((d) => fs.readdirSync(path.join(ARCHIVES, d.name)).map((f) => JSON.parse(fs.readFileSync(path.join(ARCHIVES, d.name, f), 'utf8'))))
  .map((x) => [x.lesson, x]));
const STATIC = path.join(ROOT, 'web/static');
const SITE = 'https://learn.solo.engineer';
// The one table of courses (order = display order). A new course is one more row here; nothing else enumerates subjects.
export const COURSES = [
  { key: "toan", name: { vi: "Toán", en: "Mathematics" }, route: { vi: "toan", en: "math" }, badge: "primary",
    desc: { vi: "Từ chứng minh và bất đẳng thức đến hình học, giải tích, xác suất và toán rời rạc.", en: "Explore proofs, inequalities, geometry, calculus, probability and discrete mathematics." } },
  { key: 'ly', name: { vi: 'Vật lý', en: 'Physics' }, route: { vi: 'vat-ly', en: 'physics' }, badge: 'info',
    desc: { vi: 'Chuyển động, năng lượng, dòng điện, ánh sáng, điện từ và chip bán dẫn, có mô hình tương tác.',
      en: 'Motion, energy, electric current, light, electromagnetism and semiconductor chips, with interactive models.' } },
  { key: 'hoa', name: { vi: 'Hóa học', en: 'Chemistry' }, route: { vi: 'hoa-hoc', en: 'chemistry' }, badge: 'reward',
    desc: { vi: 'Nguyên tử, bảng tuần hoàn, liên kết, kim loại, axit bazơ muối và dãy hoạt động hóa học, có hình 3D để xoay và thử.',
      en: 'Atoms, the periodic table, bonding, metals, acids, bases and salts and the reactivity series, with models to rotate and try.' } },
  { key: 'sinh', name: { vi: 'Sinh học', en: 'Biology' }, route: { vi: 'sinh-hoc', en: 'biology' }, badge: 'success',
    desc: { vi: 'Tế bào, ADN và di truyền qua các hình 3D để xoay và quan sát từng phần.',
      en: 'Cells, DNA and heredity through models you can rotate and explore part by part.' } },
  { key: 'dia', name: { vi: 'Địa lý', en: 'Geography' }, route: { vi: 'dia-ly', en: 'geography' }, badge: 'accent',
    desc: { vi: 'Địa lý tự nhiên, động lực học Trái Đất, khí hậu và thủy văn', en: 'Physical geography, Earth dynamics, climate and hydrology' } },
  { key: 'luongtu', name: { vi: 'Lượng tử', en: 'Quantum physics' }, route: { vi: 'luong-tu', en: 'quantum' }, badge: 'primary',
    desc: { vi: 'Từ ánh sáng và nguyên tử đến laze và máy tính lượng tử', en: 'From light and atoms to lasers and quantum computers' } },
];
const SUBJECTS = COURSES.map((c) => c.key);
const byLang = (f) => Object.fromEntries(COURSES.map((c) => [c.key, f(c)]));
const LANGS = ['vi', 'en'];

// Interface strings only (not knowledge). Keys with dots are nested objects.
const UI = {
  vi: {
    practice: 'Luyện tập', siteName: 'Learn Academy', skip: 'Bỏ qua, tới nội dung', home: 'Trang chủ', stage: 'Giai đoạn',
    lesson: 'Bài', core: 'Ý chính', explain: 'Giải thích', mnemonicTitle: 'Câu nhớ', confusions: 'Dễ nhầm',
    check: 'Tự kiểm tra', showAnswer: 'Xem đáp án', navLabel: 'Chuyển bài',
    fallback: 'Thiết bị của bạn không hiển thị được mô hình. Mô tả hình:',
    breadcrumb: 'Đường dẫn', sound: 'Âm thanh',
    footer: 'Kiến thức khoa học cơ bản cho mọi người, số liệu được kiểm tra bằng Lean 4. Mô hình dùng số liệu trong từng bài; hình dạng, kích thước và màu sắc chỉ mang tính minh họa.',
    coauthor: 'Đồng tác giả Claude (Anthropic) và GPT Astra', source: 'Mã nguồn mở (MIT) trên GitHub', langSwitchText: 'English',
    homeTitle: 'Kiến thức khoa học cơ bản',
    homeIntro: 'Thay đổi thông số, quan sát kết quả và tự kiểm tra sau mỗi bài học.',
    subject: byLang((c) => c.name.vi),
    stageTitle: { 1: 'Giai đoạn 1 · Nền tảng', 2: 'Giai đoạn 2 · Mở rộng', 3: 'Giai đoạn 3 · Chuyên đề' },
    curriculum: 'Nội dung khoá học', start: 'Bắt đầu học', continue: 'Học tiếp: Bài {n} · {t}', review: 'Ôn lại từ đầu',
    done: 'Đã học', prev: 'Bài trước', next: 'Bài tiếp theo', finish: 'Hoàn thành khoá học 🎉', view3d: 'Mô hình', labTitle: 'Thử nghiệm', labReset: 'Đặt lại', labHint: 'Đổi các giá trị bên dưới, mô hình và các số đo cập nhật ngay.',
    thisLesson: 'Trong bài này', markDone: 'Đánh dấu đã học', markedDone: 'Đã học ✓', progressText: '{n}/{total} bài đã học',
    courses: 'Khoá học', mainNav: 'Điều hướng chính', continueTag: 'Học tiếp', chooseCourse: 'Chọn khoá học', openCourse: 'Vào khoá học', coursesHeading: 'Các khoá học',
    courseName: byLang((c) => `Khoá học ${c.name.vi}`),
    courseDesc: byLang((c) => c.desc.vi),
    comingSoon: 'Sắp ra mắt', moreComing: 'Sắp có {n} bài', writing: 'Các bài đang được viết. Sắp có {n} bài.',
    progress: 'Tiến độ học', close: 'Đóng', lessons: 'bài', stages: 'giai đoạn', min: 'phút', learn: 'Bạn sẽ học được gì', courseNav: 'Nội dung khoá học',
    allSources: 'Nguồn khoa học của bài này ({n})',
    src: {
      title: 'Nguồn khoa học', desc: 'Các bài báo và tài liệu khoa học đã đối chiếu với bài “{t}”, kèm câu trích nguyên văn cho từng ý chính.',
      intro: 'Mỗi ý chính của bài được đối chiếu với tài liệu bên dưới. Việc đối chiếu do mô hình ngôn ngữ thực hiện sau khi bài được viết, và máy kiểm từng câu trích khớp nguyên văn với tài liệu. Đây không phải bình duyệt của chuyên gia.',
      matched: 'nguồn có câu đối chiếu', checked: 'Đối chiếu ngày', back: 'Về bài học', sources: 'Nguồn đã đối chiếu', point: 'Ý', page: 'trang PDF',
      quoteNote: 'Câu trích giữ nguyên tiếng Anh như trong tài liệu và có thể chỉ xác nhận một phần của ý chính.',
      more: 'Tài liệu cùng chủ đề', moreNote: 'Các bài báo này có thật theo hồ sơ của nhà xuất bản, nhưng không có câu nào được dùng để đối chiếu, nên không tính là bằng chứng cho bài.',
      none: '(chưa có câu đối chiếu)', example: '(kết quả tính từ ví dụ của bài)', open: 'Mở tài liệu', copy: 'Bản lưu',
      read: { 'full text': 'lấy được toàn văn', abstract: 'chỉ đọc được tóm tắt', 'record only': 'chỉ kiểm được thông tin xuất bản' },
    },
  },
  en: {
    practice: 'Practice', siteName: 'Learn Academy', skip: 'Skip to content', home: 'Home', stage: 'Stage',
    lesson: 'Lesson', core: 'Key ideas', explain: 'Explanation', mnemonicTitle: '(vi only, unused in en)',
    confusions: 'Common mix-ups', check: 'Check yourself', showAnswer: 'Show answer', navLabel: 'Lesson navigation',
    fallback: 'Your device cannot show the model. Description:',
    breadcrumb: 'Breadcrumb', sound: 'Sound',
    footer: 'Basic science for everyone, with data checks in Lean 4. The models use the numbers in each lesson; shapes, sizes and colours are illustrative.',
    coauthor: 'Co-authored with Claude (Anthropic) and GPT Astra', source: 'Open source (MIT) on GitHub', langSwitchText: 'Tiếng Việt',
    homeTitle: 'Basic science knowledge',
    homeIntro: 'Adjust the controls, observe what changes and check your understanding after each lesson.',
    subject: byLang((c) => c.name.en),
    stageTitle: { 1: 'Stage 1 · Foundations', 2: 'Stage 2 · Expanding', 3: 'Stage 3 · Special topics' },
    curriculum: 'Course content', start: 'Start the course', continue: 'Continue: Lesson {n} · {t}', review: 'Review from the start',
    done: 'Done', prev: 'Previous', next: 'Next lesson', finish: 'Finish the course 🎉', view3d: 'Interactive model', labTitle: 'Try it', labReset: 'Reset', labHint: 'Adjust the controls to update the model and readings.',
    thisLesson: 'In this lesson', markDone: 'Mark as done', markedDone: 'Done ✓', progressText: '{n}/{total} lessons done',
    courses: 'Courses', mainNav: 'Main navigation', continueTag: 'Continue', chooseCourse: 'Choose a course', openCourse: 'Open course', coursesHeading: 'Courses',
    courseName: byLang((c) => `${c.name.en} course`),
    courseDesc: byLang((c) => c.desc.en),
    comingSoon: 'Coming soon', moreComing: '{n} more lessons coming', writing: 'Lessons are being written. {n} coming soon.',
    progress: 'Course progress', close: 'Close', lessons: 'lessons', stages: 'stages', min: 'min', learn: 'What you will learn', courseNav: 'Course content',
    allSources: 'Scientific sources for this lesson ({n})',
    src: {
      title: 'Scientific sources', desc: 'Papers and reference works checked against the lesson “{t}”, with the exact words that support each key idea.',
      intro: 'Each key idea was checked against the works below. A language model did the matching after the lesson was written, and a program confirmed that every quote appears word for word in its source. This is not expert peer review.',
      matched: 'sources with a matching passage', checked: 'Checked on', back: 'Back to the lesson', sources: 'Checked sources', point: 'Idea', page: 'PDF page',
      quoteNote: 'A quote may confirm only part of a key idea.',
      more: 'Works on the same topic', moreNote: 'The publisher’s record confirms that these papers exist, but no passage from them was matched, so they do not count as evidence for the lesson.',
      none: '(no matching passage yet)', example: '(computed from this lesson’s example)', open: 'Open the source', copy: 'Archived copy',
      read: { 'full text': 'full text accessed', abstract: 'abstract only', 'record only': 'publication record only' },
    },
  },
};

const ESC = { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' };
const esc = (s) => String(s).replace(/[&<>"']/g, (c) => ESC[c]);

function txt(text, lang) {
  const s = text?.[lang];
  if (typeof s !== 'string' || s === '') throw new Error(`missing "${lang}" text: ${JSON.stringify(text)}`);
  return s;
}

const lessonUrl = (slug, lang) => (lang === 'vi' ? `/bai/${slug}/` : `/en/lesson/${slug}/`);
const sourcesUrl = (slug, lang) => lessonUrl(slug, lang) + (lang === 'vi' ? 'nguon/' : 'sources/');
export const homeUrl = (lang) => (lang === 'vi' ? '/vi' : '/');
const otherLang = (lang) => (lang === 'vi' ? 'en' : 'vi');
const sortedLessons = (k) => [...k.lessons].sort((a, b) => a.order - b.order);
const COURSE = Object.fromEntries(COURSES.map((c) => [c.key, c]));
const BADGE_CLASS = Object.fromEntries(COURSES.map((c) => [c.key, c.badge]));
const courseUrl = (subject, lang) => `${lang === 'vi' ? '/' : '/en/'}${COURSE[subject].route[lang]}/`;
// Plan rows per subject from Lean (`planTotals`); falls back to the written count when the export has none.
const planTotal = (k, s) => Math.max(k.planTotals?.[s] ?? 0, k.lessons.filter((l) => l.subject === s).length);
const courseList = (k, subject) => sortedLessons(k).filter((l) => l.subject === subject);
// Lesson numbers count inside each course (subject), following the Lean order.
function numberByCourse(k) {
  const n = {};
  return { ...k, lessons: sortedLessons(k).map((l) => {
    const order = n[l.subject] = (n[l.subject] ?? 0) + 1;
    const stage = l.subject === 'toan' ? mathModules.findIndex(m => order <= m.end) + 1 : l.stage;
    return { ...l, order, stage };
  }) };
}

function quantityText(k, id, lang) {
  const fact = k.facts.find((f) => f.id === id);
  if (!fact) throw new Error(`unknown fact in {q:${id}}`);
  if (!fact.quantity) throw new Error(`fact ${id} has no quantity, cannot use in {q:${id}}`);
  return esc(formatQuantity(fact.quantity, lang));
}

// Keep TeX out of the prose formatter. KaTeX escapes its own input and emits accessible MathML.
function inline(s, lang, k) {
  const parts = s.split('$');
  if (parts.length % 2 === 0) throw new Error('Unclosed LaTeX in ' + s);
  return parts.map((part, i) => {
    if (i % 2 === 0) return prose(part, lang, k);
    if (!part.trim()) throw new Error('Empty LaTeX in ' + s);
    return katex.renderToString(part, { displayMode: parts.length === 3 && !parts[0] && !parts[2], strict: 'error' });
  }).join('');
}

function prose(s, lang, k) {
  const out = esc(s)
    .replace(/\{q:([a-z0-9-]+)\}/g, (_, id) => quantityText(k, id, lang))
    .replace(/\[([^\]]+)\]\(lesson:([a-z0-9-]+)\)/g, (_, label, slug) => {
      if (!k.lessons.some((l) => l.slug === slug)) throw new Error(`unknown lesson link: ${slug}`);
      return `<a href="${lessonUrl(slug, lang)}">${label}</a>`;
    });
  return out.replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>');
}

function altLinks(viPath, enPath) {
  return [['vi', viPath], ['en', enPath], ['x-default', enPath]]
    .map(([l, p]) => `<link rel="alternate" hreflang="${l}" href="${SITE}${p}">`).join('\n  ');
}

function langSwitch(lang, href) {
  const target = otherLang(lang);
  return `<a class="lang-switch gz-button gz-button--outline gz-button--sm" lang="${target}" hreflang="${target}" href="${href}">${esc(UI[lang].langSwitchText)}</a>`;
}

const CHEVRON = '<svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m6 9 6 6 6-6"/></svg>';
const LEARN_CHEVRON = '<span class="t-learn-chevron" aria-hidden="true"><svg viewBox="0 0 16 16" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path class="t-learn-arm t-learn-arm-top" d="M6 4L10 8"/><path class="t-learn-arm t-learn-arm-bot" d="M10 8L6 12"/></svg></span>';

// Goozz table markup. heads: html strings; rows: arrays of html cells, first cell is the row header.
function gzTable(capHtml, heads, rows) {
  const head = `<thead class="gz-table__header"><tr>${heads.map((h) => `<th class="gz-table__head" scope="col">${h}</th>`).join('')}</tr></thead>`;
  const body = rows.map((r) => `<tr class="gz-table__row">${r.map((c, i) => (i === 0 ? `<th class="gz-table__head" scope="row">${c}</th>` : `<td class="gz-table__cell">${c}</td>`)).join('')}</tr>`).join('');
  return `<div class="gz-table-wrap"><table class="gz-table"><caption class="gz-table__caption">${capHtml}</caption>${head}<tbody class="gz-table__body">${body}</tbody></table></div>`;
}

function tableHtml(tb, lang, k) {
  const cell = (x) => inline(txt(x, lang), lang, k);
  return gzTable(cell(tb.caption), tb.header.map(cell), tb.rows.map((r) => r.map(cell)));
}

// Vietnamese-only aside. Its header cells are interface text kept here on purpose (the UI table has no entry for them).
function mnemonicHtml(m) {
  return `<aside class="mnemonic gz-card"><h3>${esc(UI.vi.mnemonicTitle)}</h3><p><strong>${esc(m.phrase)}</strong></p>` +
    gzTable(esc(m.phrase), ['Từ', 'Ký hiệu'].map(esc), m.pairs.map(([w, s]) => [esc(w), esc(s)])) + '</aside>';
}

const soundToggle = (lang) => `<button type="button" id="sound-toggle" class="gz-button gz-button--ghost gz-button--icon gz-button--sm" aria-pressed="false" aria-label="${esc(UI[lang].sound)}" title="${esc(UI[lang].sound)}">` +
  `<span class="t-icon-swap" data-state="b" aria-hidden="true">` +
  `<span class="t-icon" data-icon="a"><svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 9v6h4l5 4V5L8 9H4z"/><path d="M16.5 8.5a5 5 0 0 1 0 7M19 6a8.5 8.5 0 0 1 0 12"/></svg></span>` +
  `<span class="t-icon" data-icon="b"><svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 9v6h4l5 4V5L8 9H4z"/><path d="M16 9l5 6M21 9l-5 6"/></svg></span>` +
  `</span></button>`;

// Lesson image, optional: empty string when the file is absent, so a page is valid without it.
const imageFile = (slug, staticDir) => path.join(staticDir, 'assets/img/lessons', slug + (models[slug] ? '.svg' : '.webp'));
const artImg = (slug, staticDir, cls, lazy = false) => fs.existsSync(imageFile(slug, staticDir))
  ? `<img class="${cls}" src="/assets/img/lessons/${slug}.${models[slug] ? "svg" : "webp"}" alt="" width="640" height="640" decoding="async"${lazy ? ' loading="lazy"' : ''}>` : '';


// Reading time: words in the lead, key ideas, section paragraphs and mix-ups, plus 2 minutes with the model.
function minutes(lesson, lang) {
  const parts = [lesson.lead, ...lesson.core, ...lesson.sections.flatMap((s) => s.paras ?? []), ...lesson.confusions];
  const words = parts.reduce((n, p) => n + txt(p, lang).trim().split(/\s+/).length, 0);
  return Math.max(3, Math.round(words / 180) + 2);
}

const CHECK = '<svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="3.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m5 12 5 5 9-10"/></svg>';

const tocHtml = (U, cls) => `<ul class="${cls}" aria-label="${esc(U.thisLesson)}">${[['stage', U.view3d], ['y-chinh', U.core], ['giai-thich', U.explain], ['de-nham', U.confusions], ['tu-kiem-tra', U.check]]
  .map(([id, label]) => `<li><a href="#${id}">${esc(label)}</a></li>`).join('')}</ul>`;

// `lessons` is one course. Without `current` (course page): each stage is a heading plus a grid of lesson cards.
// With it (sidebar, dialog): stage accordions of compact rows.
function curriculumHtml(k, lang, current, staticDir, lessons) {
  const U = UI[lang];
  const home = current === undefined;
  const attrs = (l, title) => `href="${lessonUrl(l.slug, lang)}" data-slug="${esc(l.slug)}" data-order="${l.order}" data-title="${esc(title)}"`;
  const doneMark = `<span class="curriculum__done" role="img" aria-label="${esc(U.done)}" hidden>${CHECK}</span>`;
  const card = (l) => {
    const title = txt(l.title, lang);
    return `<li><a class="curriculum__card gz-card gz-card--interactive" ${attrs(l, title)}>${artImg(l.slug, staticDir, 'curriculum__img', true)}` +
      `<span class="curriculum__body"><span class="curriculum__order">${esc(U.lesson)} ${l.order}</span><span class="curriculum__title">${esc(title)}</span>` +
      `<span class="curriculum__sum">${esc(txt(l.summary, lang))}</span>` +
      `<span class="curriculum__foot"><span class="gz-badge gz-badge--${BADGE_CLASS[l.subject]}">${esc(U.subject[l.subject])}</span><span class="curriculum__min">${minutes(l, lang)} ${esc(U.min)}</span></span></span>` +
      `${doneMark}<span class="curriculum__continue gz-badge gz-badge--primary" hidden>${esc(U.continueTag)}</span></a></li>`;
  };
  const row = (l) => {
    const title = txt(l.title, lang);
    const isCur = l.slug === current;
    return `<li><a class="curriculum__row" ${attrs(l, title)}${isCur ? ' aria-current="page"' : ''}><span class="curriculum__no">${l.order}</span>` +
      `<span class="curriculum__text"><span class="curriculum__title">${esc(title)}</span></span>${doneMark}</a>${isCur ? tocHtml(U, 'curriculum__toc') : ''}</li>`;
  };
  const curStage = lessons.find((l) => l.slug === current)?.stage;
  return [...new Set(lessons.map(l => l.stage))].map((g) => {
    const items = lessons.filter((l) => l.stage === g);
    if (!items.length) return '';
    if (home) {
      const mins = items.reduce((n, l) => n + minutes(l, lang), 0);
      return `<section class="stage-block" aria-labelledby="h-stage-${g}"><header class="stage-block__head"><h3 id="h-stage-${g}" class="stage-block__title">${esc(moduleOf(items[0])?.[lang] ?? U.stageTitle[g])}</h3>` +
        `<span class="stage-block__meta">${items.length} ${esc(U.lessons)} · ${mins} ${esc(U.min)}</span></header><ol class="curriculum curriculum--grid">${items.map(card).join('')}</ol>
        <details class="stage-quiz"><summary>${lang==='vi'?'Kiểm tra cuối chương':'Stage quiz'} · <span aria-live="polite">0 / ${items.length}</span></summary>
        ${items.map(item=>quiz(item,lang,txt(item.title,lang))).join('')}</details></section>`;
    }
    return `<details class="gz-accordion__item"${g === curStage ? ' open' : ''}><summary class="gz-accordion__trigger"><span class="curriculum__stage">${esc(moduleOf(items[0])?.[lang] ?? U.stageTitle[g])}</span>${CHEVRON}</summary>` +
      `<div class="gz-accordion__inner"><ol class="curriculum">${items.map(row).join('')}</ol></div></details>`;
  }).join('');
}

const progressBar = (U, total, cls = '') => `<div class="gz-progress gz-progress--success${cls}" role="progressbar" aria-label="${esc(U.progress)}" aria-valuemin="0" aria-valuemax="${total}" aria-valuenow="0"><div class="gz-progress__fill" style="width:0%"></div></div>`;
const progressText = (U, total) => `<span data-progress-text data-tpl="${esc(U.progressText)}">${esc(U.progressText.replace('{n}', '0').replace('{total}', total))}</span>`;

function sectionsHtml(k, lesson, lang, sections = lesson.sections) {
  const t = (x) => inline(txt(x, lang), lang, k);
  let out = sections.map((s) => {
    let h = `<h3>${t(s.heading)}</h3>`;
    h += (s.paras ?? []).map((p) => `<p>${t(p)}</p>`).join('');
    if (s.bullets?.length) h += `<ul>${s.bullets.map((b) => `<li>${t(b)}</li>`).join('')}</ul>`;
    if (s.table) h += tableHtml(s.table, lang, k);
    return h;
  }).join('');
  if (lesson.mnemonic && lang === 'vi') out += mnemonicHtml(lesson.mnemonic);
  const sources = checked[lesson.slug]?.sources ?? [];
  // owner rule: lesson pages name no textbook, so such a paper title shows on the sources page only
  const paper = sources.find((x) => x.type === 'paper' && !/textbook|sách giáo khoa/i.test(x.title));
  if (paper) {
    out += `<article class="paper gz-card"><cite>${esc(paper.title)}</cite>
      <p>${esc([byline(paper), paper.year].filter(Boolean).join(' · '))}</p>
      <a class="t-learn" href="${esc(paper.url)}">DOI ${esc(paper.url.replace('https://doi.org/', ''))}${LEARN_CHEVRON}</a></article>`;
  }
  if (checked[lesson.slug]) out += `<p class="reading-source"><a href="${sourcesUrl(lesson.slug, lang)}">${esc(UI[lang].allSources.replace('{n}', sources.length))}</a></p>`;
  return out;
}

const byline = ({ authors }) => (authors.length > 6 ? authors.slice(0, 3).join(', ') + ' et al.' : authors.join(', '));

// One footnote page per lesson: each key point with its reference numbers, then every source and the words that were matched.
function renderSources(k, lesson, lang) {
  const U = UI[lang];
  const S = U.src;
  const rec = checked[lesson.slug];
  const title = txt(lesson.title, lang);
  const ref = (n) => `<a href="#nguon-${n}">[${n}]</a>`;
  const points = lesson.core.map((text, i) => {
    // A point rewritten after the check has lost its evidence until the check runs again; a prerequisite is not a claim.
    const p = rec.points.find((x) => x.en === text.en && x.vi === text.vi);
    if (!p && text.en.startsWith('Prerequisites')) return '';
    const nums = p ? rec.sources.flatMap((x, j) => (x.evidence.some((e) => e.point === p.n) ? [j + 1] : [])) : [];
    const note = nums.length ? `<sup class="refs">${nums.map(ref).join(' ')}</sup>` : `<small class="refs-none">${esc(p?.kind === 'example' ? S.example : S.none)}</small>`;
    return `<li value="${i + 1}">${inline(txt(text, lang), lang, k)} ${note}</li>`;
  }).join('');
  const item = (x, j) => {
    const place = [x.container, [x.volume, x.issue && `(${x.issue})`].filter(Boolean).join(''), x.pages].filter(Boolean).join(', ');
    const meta = x.authors ? `${esc(byline(x))} (${x.year}). ${esc(place)}` : esc(new URL(x.url).hostname.replace(/^www\./, ''));
    const copy = x.copy ? ` · <a href="https://github.com/0xtrou/basic-science/blob/main/archives/${esc(x.copy)}">${esc(S.copy)}</a>` : '';
    return `<li id="nguon-${j + 1}" value="${j + 1}"><cite lang="en">${esc(x.title)}</cite><p>${meta}</p>
      <p><a href="${esc(x.url)}">${esc(x.type === 'paper' ? 'DOI ' + x.url.replace('https://doi.org/', '') : S.open)}</a>${copy} · ${esc(S.read[x.read])}</p>` +
      x.evidence.map((e) => `<blockquote lang="en"><p>${esc(e.quote)}</p><footer>${esc(S.point)} ${e.point}${e.page ? ` · ${esc(S.page)} ${e.page}` : ''}</footer></blockquote>`).join('') + '</li>';
  };
  const list = (id, heading, note, items) => (items ? `<section class="course-curriculum" aria-labelledby="${id}"><h2 class="mon__title" id="${id}">${esc(heading)}</h2>${note ? `<p>${esc(note)}</p>` : ''}<ol class="sources gz-card">${items}</ol></section>` : '');
  const matched = rec.sources.filter((x) => x.evidence.length).length; // the matched ones come first
  return landing(k, lang, {
    TITLE: esc(S.title + ': ' + title), H1: esc(title), DESCRIPTION: esc(S.desc.replace('{t}', title).slice(0, 160)), INTRO: esc(S.intro),
    CANONICAL: SITE + sourcesUrl(lesson.slug, lang), ALT_LINKS: altLinks(sourcesUrl(lesson.slug, 'vi'), sourcesUrl(lesson.slug, 'en')),
    LANG_SWITCH: langSwitch(lang, sourcesUrl(lesson.slug, otherLang(lang))), NAV_COURSE: navCourse(lesson.subject, lang), EYEBROW: esc(S.title),
    STATS: `<li>${matched} ${esc(S.matched)}</li><li>${esc(S.checked)} <time datetime="${rec.checkedOn}">${new Date(rec.checkedOn).toLocaleDateString(lang === 'vi' ? 'vi-VN' : 'en-GB', { timeZone: 'UTC' })}</time></li>`,
    HERO_CTA: `<a class="gz-button gz-button--primary" href="${lessonUrl(lesson.slug, lang)}">${esc(S.back)}</a>`,
    BODY: list('h-y', U.core, '', points) + list('h-nguon', S.sources, S.quoteNote, rec.sources.slice(0, matched).map(item).join('')) +
      list('h-them', S.more, S.moreNote, rec.sources.slice(matched).map((x, j) => item(x, matched + j)).join('')),
  });
}

function dataJson(k, lesson, lang) {
  const labels = {};
  for (const l of lesson.scene.labels) labels[l.key] = txt(l.text, lang);
  const data = {};
  for (const name of lesson.scene.data) {
    if (!Object.hasOwn(k.datasets, name)) throw new Error(`unknown dataset "${name}" in ${lesson.slug}`);
    data[name] = k.datasets[name];
  }
  const facts = {};
  for (const id of lesson.scene.facts ?? []) {
    const f = k.facts.find((x) => x.id === id);
    if (!f?.quantity) throw new Error(`scene.facts: unknown or non-numeric fact "${id}" in ${lesson.slug}`);
    facts[id] = f.quantity;
  }
  return JSON.stringify({ lang, labels, data, facts, math: !!models[lesson.slug] })
    .replace(/[<>&\u2028\u2029]/g, (c) => '\\u' + c.charCodeAt(0).toString(16).padStart(4, '0'));
}

// Replaces {{NAME}} from slots and {{ui.KEY}} from UI (escaped). Single pass, so inserted text is never rescanned.
function fill(tpl, slots, lang) {
  if (/\{\{/.test(tpl.replace(/\{\{[A-Za-z0-9_.]+\}\}/g, ''))) throw new Error('malformed {{...}} placeholder in template');
  return tpl.replace(/\{\{([A-Za-z0-9_.]+)\}\}/g, (_, name) => {
    if (name.startsWith('ui.')) {
      const v = name.slice(3).split('.').reduce((o, key) => o?.[key], UI[lang]);
      if (typeof v !== 'string') throw new Error(`unknown UI key ${name}`);
      return esc(v);
    }
    if (!Object.hasOwn(slots, name)) throw new Error(`unfilled slot {{${name}}}`);
    return slots[name];
  });
}

const readTemplate = (name) => fs.readFileSync(path.join(ROOT, 'web/templates', name), 'utf8');

function quiz(lesson, lang, title) {
  const slug = lesson.slug;
  const vi = lang === 'vi';
  let question = practice[slug];
  if (models[slug]) {
    const [[min, max, start, step], evaluate] = models[slug];
    const value = Number((start === max ? start - step : Math.min(max, start + step)).toFixed(6));
    const result = evaluate(value);
    // Deterministic balanced hash of slug (avoids gameable periodic order % 3 pattern).
    const h = [...slug].reduce((acc, c) => ((acc * 31 + c.charCodeAt(0)) >>> 0), 7);
    const truth = (h & 1) === 0;
    const delta = Math.max(1, Math.abs(result) >= 2 ? Math.round(Math.abs(result) * 0.5) : 1);
    const dir = (h & 2) === 0 ? 1 : -1;
    let proposed = truth ? result : result + dir * delta;
    if (!truth && Math.abs(proposed - result) < 1e-6) proposed = result + 1;
    const fmtN = (n) => {
      const clean = Math.abs(n) < 1e-12 ? 0 : Number(n.toFixed(4));
      return vi ? String(clean).replace('.', '{,}') : String(clean);
    };
    const isExact = Math.abs(proposed - Number(proposed.toFixed(2))) < 1e-9;
    const rel = isExact ? '=' : '\\approx ';
    const symbol = lesson.scene.labels.find((l) => l.key === 'first').text[lang];
    const eq = lesson.scene.caption[lang];
    const prompt = vi
      ? `Với mô hình ${eq}, khi $${symbol}=${fmtN(value)}$ thì $y${rel}${fmtN(proposed)}$.`
      : `In the model ${eq}, when $${symbol}=${fmtN(value)}$ we get $y${rel}${fmtN(proposed)}$.`;
    question = [truth, prompt];
  }
  if (!question) return '';
  const text = typeof question[1] === 'string' ? question[1] : txt(question[1], lang);
  return `<div class="prediction gz-card t-shake" data-quiz="${slug}" data-answer="${question[0]}">${title ? `<a href="${lessonUrl(slug, lang)}">${esc(title)}</a>` : ''}<strong>${inline(text, lang)}</strong>
      <div class="hero-actions" hidden><button type="button" class="gz-button gz-button--outline" value="true">${vi ? 'Đúng' : 'True'}</button><button type="button" class="gz-button gz-button--outline" value="false">${vi ? 'Sai' : 'False'}</button></div><output aria-live="polite"></output></div>`;
}

function renderLesson(k, lesson, lang, staticDir = STATIC) {
  const U = UI[lang];
  const t = (x) => txt(x, lang);
  const sub = U.subject[lesson.subject];
  if (!sub) throw new Error(`unknown subject "${lesson.subject}" in ${lesson.slug}`);
  const { scene } = lesson;
  const list = courseList(k, lesson.subject);
  const i = list.findIndex((l) => l.slug === lesson.slug);
  const prev = list[i - 1];
  const next = list[i + 1];
  const navCard = (l, rel, cls, label) => `<a class="gz-button gz-button--${cls}" rel="${rel}" href="${lessonUrl(l.slug, lang)}"><small>${esc(label)}</small><span>${esc(t(l.title))}</span></a>`;
  let nav = '';
  if (prev) nav += navCard(prev, 'prev', 'outline', U.prev);
  if (next) nav += navCard(next, 'next', 'primary', U.next);
  else nav += `<a class="gz-button gz-button--primary" rel="next" href="${courseUrl(lesson.subject, lang)}"><span>${esc(U.finish)}</span></a>`;
  const crumbItem = (html) => `<li class="gz-breadcrumb__item">${html}</li>`;
  const sep = '<li class="gz-breadcrumb__sep" aria-hidden="true">›</li>';
  const breadcrumb = `<ol class="gz-breadcrumb">${crumbItem(`<a class="gz-breadcrumb__link" href="${homeUrl(lang)}">${esc(U.home)}</a>`)}${sep}` +
    `${crumbItem(`<a class="gz-breadcrumb__link" href="${courseUrl(lesson.subject, lang)}">${esc(sub)}</a>`)}${sep}` +
    `${crumbItem(`<span class="gz-breadcrumb__page" aria-current="page">${esc(t(lesson.title))}</span>`)}</ol>`;
  const badge = (cls, text, extra = '') => `<span class="tag gz-badge gz-badge--${cls}"${extra}>${text}</span>`;
  const tags = [
    badge(BADGE_CLASS[lesson.subject], esc(sub)),
    badge('secondary', `${esc(U.stage)} ${lesson.stage}`),
    badge('outline', `${esc(U.lesson)} ${lesson.order}`),
  ].join('');
  const vi = lang === 'vi';
  const slots = {
    MODES: `<nav class="modes" aria-label="${vi ? 'Chế độ học' : 'Study mode'}" hidden><div class="t-tabs modes__tabs" role="tablist"><span class="t-tabs-pill" aria-hidden="true"></span><button type="button" class="t-tab gz-button gz-button--ghost" role="tab" data-mode="learn">${vi?'Học':'Learn'}</button><button type="button" class="t-tab gz-button gz-button--ghost" role="tab" data-mode="experiment">${vi?'Thực hành':'Experiment'}</button><button type="button" class="t-tab gz-button gz-button--ghost" role="tab" data-mode="quiz">Quiz</button></div><button type="button" class="focus-mode gz-button gz-button--ghost gz-button--sm">${vi?'Ẩn mục lục':'Focus'}</button></nav>`,
    PRACTICE: quiz(lesson, lang),
    LANG: lang,
    TITLE: esc(t(lesson.title)),
    DESCRIPTION: esc(t(lesson.description)),
    CANONICAL: SITE + lessonUrl(lesson.slug, lang),
    ALT_LINKS: altLinks(lessonUrl(lesson.slug, 'vi'), lessonUrl(lesson.slug, 'en')),
    HOME_HREF: homeUrl(lang),
    NAV_COURSE: navCourse(lesson.subject, lang),
    LANG_SWITCH: langSwitch(lang, lessonUrl(lesson.slug, otherLang(lang))),
    SOUND_TOGGLE: soundToggle(lang),
    ART: artImg(lesson.slug, staticDir, 'lesson__art'),
    BREADCRUMB: breadcrumb,
    TAGS: tags,
    MON: esc(sub),
    MON_KEY: lesson.subject,
    GD: String(lesson.stage),
    ORDER: String(lesson.order),
    SLUG: esc(lesson.slug),
    ALT_SHORT: esc(t(scene.alt)),
    ALT_LONG: inline(t(scene.altLong),lang,k),
    CAPTION: inline(t(scene.caption), lang, k),
    LEAD: inline(t(lesson.lead), lang, k),
    CORE: lesson.core.map((x) => `<li>${inline(t(x), lang, k)}</li>`).join(''),
    CONTEXT: lesson.sections[0]?.heading.en === 'Context'
      ? lesson.sections[0].paras.map(p => `<p>${inline(t(p), lang, k)}</p>`).join('') : '',
    SECTIONS: sectionsHtml(k, lesson, lang, lesson.sections.filter(s => s.heading.en !== 'Context')),
    CONFUSIONS: lesson.confusions.map((x) => `<li>${inline(t(x), lang, k)}</li>`).join(''),
    SELFCHECK: lesson.selfCheck.map((qa) => `<li><p>${inline(t(qa.q), lang, k)}</p><details class="gz-accordion__item"><summary class="gz-accordion__trigger">${esc(U.showAnswer)}${CHEVRON}</summary><div class="gz-accordion__inner"><p>${inline(t(qa.a), lang, k)}</p></div></details></li>`).join(''),
    NAV: nav,
    CURRICULUM: curriculumHtml(k, lang, lesson.slug, staticDir, list),
    COURSE_NAME: esc(U.courseName[lesson.subject]),
    COURSE_HREF: courseUrl(lesson.subject, lang),
    TOC: tocHtml(U, 'lesson-toc__list'),
    PILL: `<span class="progress-pill" data-progress-text data-tpl="{n}/{total}" title="${esc(U.progress)}">0/${list.length}</span>`,
    ORDER_TOTAL: `${esc(U.lesson)} ${lesson.order}/${list.length}`,
    PROGRESS_BAR: progressBar(U, list.length),
    PROGRESS_BAR_SM: progressBar(U, list.length, ' gz-progress--sm'),
    PROGRESS_TEXT: progressText(U, list.length),
    DATA_JSON: dataJson(k, lesson, lang),
  };
  return fill(readTemplate('lesson.html'), slots, lang);
}

const navCourse = (subject, lang) => `<a class="gz-button gz-button--ghost gz-button--sm" href="${courseUrl(subject, lang)}#noi-dung">${esc(UI[lang].subject[subject])}</a>`;
const statsHtml = (U, total, stages, mins) => `<li>${total} ${esc(U.lessons)}</li><li>${stages} ${esc(U.stages)}</li><li>≈ ${mins} ${esc(U.min)}</li>`;
const badge = (U, s) => `<span class="gz-badge gz-badge--${BADGE_CLASS[s]}">${esc(U.subject[s])}</span>`;

function landing(k, lang, slots) {
  const U = UI[lang];
  return fill(readTemplate('home.html'), {
    LANG: lang, HOME_HREF: homeUrl(lang), SOUND_TOGGLE: soundToggle(lang), NAV_COURSE: '', HERO_PROGRESS: '', PREVIEW: '', HOME_STYLE: '', ...slots,
  }, lang);
}

// Academy home: intro and one card per course.
function renderHome(k, lang, staticDir = STATIC) {
  const U = UI[lang];
  const subjects = SUBJECTS;
  const cards = subjects.map((s) => {
    const list = courseList(k, s);
    if (!list.length) {
      return `<li><article class="course-card course-card--${s} gz-card">` +
        `<h3 class="course-card__title">${esc(U.subject[s])}</h3>` +
        `<p class="course-card__desc">${esc(U.courseDesc[s])}</p><p class="course-card__stats">${esc(U.comingSoon)}</p>` +
        `<div class="course-card__art course-card__art--soon" aria-hidden="true">${'<span class="course-card__tile"></span>'.repeat(3)}</div>` +
        `<a class="course-card__cta gz-button gz-button--outline" href="${courseUrl(s, lang)}">${esc(U.openCourse)}</a></article></li>`;
    }
    const mins = list.reduce((n, l) => n + minutes(l, lang), 0);
    const stages = new Set(list.map((l) => l.stage)).size;
    const cover = list.find(l => fs.existsSync(imageFile(l.slug, staticDir)));
    return `<li><article class="course-card course-card--${s} gz-card" data-course data-slugs="${list.map((l) => esc(l.slug)).join(' ')}">` +
      `<h3 class="course-card__title">${esc(U.subject[s])}</h3>` +
      `<p class="course-card__desc">${esc(U.courseDesc[s])}</p>` +
      `<p class="course-card__stats">${list.length} ${esc(U.lessons)} · ${stages} ${esc(U.stages)} · ≈ ${mins} ${esc(U.min)}</p>` +
      (cover ? artImg(cover.slug, staticDir, 'course-card__img', true) : '') +
      `<div class="course-card__progress">${progressBar(U, list.length, ' gz-progress--sm')}${progressText(U, list.length)}</div>` +
      `<a class="course-card__cta t-learn gz-button gz-button--ghost" href="${courseUrl(s, lang)}" data-continue="${esc(U.continueTag)}"><span class="course-card__cta-label">${esc(U.openCourse)}</span>${LEARN_CHEVRON}</a></article></li>`;
  }).join('');
  const vi = lang === 'vi';
  const activeSubjects = subjects.filter((s) => courseList(k, s).length > 0);
  const pgTabs = activeSubjects.length > 1
    ? `<div class="pg-toolbar" hidden><div class="t-tabs pg-tabs" role="tablist" aria-label="${vi ? 'Lọc theo môn học' : 'Filter by subject'}"><span class="t-tabs-pill" aria-hidden="true"></span>` +
      activeSubjects.map((s, idx) => `<button type="button" class="t-tab gz-button gz-button--ghost gz-button--sm" role="tab" aria-selected="${idx === 0 ? 'true' : 'false'}" data-filter="${s}">${esc(U.subject[s])}</button>`).join('') +
      `<button type="button" class="t-tab gz-button gz-button--ghost gz-button--sm" role="tab" aria-selected="false" data-filter="all">${vi ? 'Tất cả' : 'All'}</button></div><span class="pg-count" aria-live="polite"></span></div>`
    : '';
  const library = subjects.flatMap(s => courseList(k,s)).map(l =>
    `<a data-id="${l.slug}" data-course-key="${l.subject}" href="${lessonUrl(l.slug,lang)}#stage">${artImg(l.slug,staticDir,'thumb',true)}<span><small>${esc(U.subject[l.subject])} · ${minutes(l,lang)} ${esc(U.min)}</small>${esc(txt(l.title,lang))}</span></a>`).join('');
  const wave = `<section class="scope" hidden>
      <header>${lang === 'vi' ? 'Mô phỏng sóng hình sin' : 'Sine wave bench'}<span>f = 1–8 Hz</span></header>
      <svg viewBox="0 0 400 180" role="img" aria-label="${lang === 'vi' ? 'Sóng hình sin trong một giây' : 'One second of a sine wave'}">
        <path d="M0 90H400" stroke="var(--gz-outline-soft)"/><polyline pathLength="1" fill="none" stroke="var(--gz-primary)" stroke-width="3.5" stroke-linecap="round"/>
      </svg>
      <div><label for="frequency">${lang === 'vi' ? 'Tần số' : 'Frequency'}</label><output for="frequency"></output>
      <input id="frequency" class="kn-range" type="range" min="1" max="8" value="3">
      <small>${lang === 'vi' ? 'Kéo để đổi số chu kỳ trong một giây.' : 'Drag to change the number of cycles in one second.'}</small></div>
    </section>`;
  return landing(k, lang, {
    HOME_STYLE: '<link rel="stylesheet" href="/assets/css/landing.css">',
    TITLE: esc(U.homeTitle), DESCRIPTION: esc(U.homeIntro), H1: esc(U.homeTitle), INTRO: esc(U.homeIntro),
    CANONICAL: SITE + homeUrl(lang), ALT_LINKS: altLinks(homeUrl('vi'), homeUrl('en')),
    LANG_SWITCH: langSwitch(lang, homeUrl(otherLang(lang))),
    EYEBROW: `${activeSubjects.length} ${vi ? 'môn học' : 'subjects'} · ${k.lessons.length} ${esc(U.lessons)}`,
    PREVIEW: `<img class="panorama" src="/assets/img/observatory.webp" width="1440" height="480" alt="" fetchpriority="high">
      <div class="resume"><div class="next-up" hidden></div><div class="hero-actions"><a id="hero-cta" class="gz-button gz-button--outline gz-button--lg" href="#khoa-hoc">${esc(U.chooseCourse)}</a></div></div>
      <aside class="overview gz-card"><strong>${vi?'Tiến độ':'Your progress'}</strong><b id="completed">0 / ${k.lessons.length}</b><progress max="${k.lessons.length}" value="0"></progress><span id="score"></span><span id="study-time"></span><a class="t-learn" href="#practice">${vi?'Ôn tập':'Review'}${LEARN_CHEVRON}</a></aside>`,
    STATS: '',
    HERO_CTA: `<div class="finder" hidden>
      <input class="gz-input" type="search" aria-label="${lang === 'vi' ? 'Tìm bài học' : 'Find a lesson'}" placeholder="${lang === 'vi' ? 'Tìm bài học, ví dụ ánh sáng…' : 'Find a lesson, e.g. light…'}">
      <p role="status"></p><div hidden>${k.lessons.map(l => `<a href="${lessonUrl(l.slug, lang)}#stage">${esc(txt(l.title, lang))}</a>`).join('')}</div>
    </div>`,
    BODY: `<section id="khoa-hoc" class="course-curriculum" aria-labelledby="h-khoa-hoc"><div class="section-head"><div><h2 class="mon__title" id="h-khoa-hoc">${esc(U.coursesHeading)}</h2></div></div><ul class="course-cards">${cards}</ul></section>
    <section id="practice"><div class="section-head"><div><h2>${vi?'Luyện tập & ôn bài':'Practice & review'}</h2></div></div><div class="library review"></div></section>
    <section id="playground"><div class="section-head"><div><h2>${vi?'Phòng thực hành':'Playground'}</h2><p class="section-head__sub">${vi ? 'Chỉnh thông số trực tiếp và mở nhanh mô phỏng 3D theo từng môn học.' : 'Adjust parameters live and jump directly into interactive 3D models by subject.'}</p></div></div>${wave}${pgTabs}<div class="library experiments">${library}</div></section>`,
  });
}

// One course landing page (a subject).
function renderCourse(k, subject, lang, staticDir = STATIC) {
  const U = UI[lang];
  const list = courseList(k, subject);
  const total = list.length;
  const more = planTotal(k, subject) - total;
  const fillN = (t) => esc(t.replace('{n}', more));
  if (!total) {
    return landing(k, lang, {
      TITLE: esc(U.courseName[subject]), DESCRIPTION: esc(U.courseDesc[subject]), H1: esc(U.courseName[subject]), INTRO: esc(U.courseDesc[subject]),
      CANONICAL: SITE + courseUrl(subject, lang), ALT_LINKS: altLinks(courseUrl(subject, 'vi'), courseUrl(subject, 'en')),
      LANG_SWITCH: langSwitch(lang, courseUrl(subject, otherLang(lang))),
      NAV_COURSE: navCourse(subject, lang), EYEBROW: badge(U, subject), STATS: `<li>${esc(U.comingSoon)}</li>`, HERO_CTA: '',
      BODY: `<section id="noi-dung" class="course-curriculum" aria-labelledby="h-noi-dung"><h2 class="mon__title" id="h-noi-dung">${esc(U.curriculum)}</h2>` +
        `<p class="course-empty">${more > 0 ? fillN(U.writing) : esc(U.comingSoon)}</p></section>`,
    });
  }
  const mins = list.reduce((n, l) => n + minutes(l, lang), 0);
  const stages = new Set(list.map((l) => l.stage)).size;
  const learn = subject === 'toan' ? mathModules.map((m,i) =>
    `<li>${CHECK}<a href="#h-stage-${i+1}">${esc(m[lang])}</a></li>`).join('') : list.slice(0, 6)
    .map((l) => `<li>${CHECK}<span>${inline(txt(l.core[0], lang), lang, k)}</span></li>`).join('');
  const coverLesson = list.find((l) => fs.existsSync(imageFile(l.slug, staticDir)));
  return landing(k, lang, {
    TITLE: esc(U.courseName[subject]), DESCRIPTION: esc(U.courseDesc[subject]), H1: esc(U.courseName[subject]), INTRO: esc(U.courseDesc[subject]),
    CANONICAL: SITE + courseUrl(subject, lang), ALT_LINKS: altLinks(courseUrl(subject, 'vi'), courseUrl(subject, 'en')),
    LANG_SWITCH: langSwitch(lang, courseUrl(subject, otherLang(lang))),
    NAV_COURSE: navCourse(subject, lang),
    EYEBROW: badge(U, subject),
    PREVIEW: coverLesson ? artImg(coverLesson.slug, staticDir, 'course-cover') : '',
    STATS: statsHtml(U, total, stages, mins),
    HERO_CTA: `<a id="course-cta" class="gz-button gz-button--primary gz-button--lg" href="${lessonUrl(list[0].slug, lang)}" data-continue="${esc(U.continue)}" data-review="${esc(U.review)}">${esc(U.start)}</a>`,
    HERO_PROGRESS: `<div id="course-progress" class="course-progress" hidden>${progressBar(U, total)}${progressText(U, total)}</div>`,
    BODY: `<section class="course-learn" aria-labelledby="h-learn"><h2 id="h-learn">${esc(U.learn)}</h2><ul class="course-learn__list">${learn}</ul></section>` +
      `<section id="noi-dung" class="course-curriculum" aria-labelledby="h-noi-dung"><h2 class="mon__title" id="h-noi-dung">${esc(U.curriculum)}</h2>` +
      `<p class="course-curriculum__sum">${total} ${esc(U.lessons)} · ${stages} ${esc(U.stages)} · ≈ ${mins} ${esc(U.min)}</p>${curriculumHtml(k, lang, undefined, staticDir, list)}` +
      `${more > 0 ? `<p class="course-empty">${fillN(U.moreComing)}</p>` : ''}</section>`,
  });
}

// Returns [relativePath, html] for every page; nothing is written here.
function renderPages(k0, staticDir = STATIC) {
  const k = numberByCourse(k0);
  const pages = [];
  const subjects = SUBJECTS;
  for (const lang of LANGS) {
    pages.push([lang === 'vi' ? 'vi.html' : 'index.html', renderHome(k, lang, staticDir)]);
    for (const s of subjects) pages.push([`${courseUrl(s, lang).slice(1)}index.html`, renderCourse(k, s, lang, staticDir)]);
    for (const l of sortedLessons(k)) {
      pages.push([lang === 'vi' ? `bai/${l.slug}/index.html` : `en/lesson/${l.slug}/index.html`, renderLesson(k, l, lang, staticDir)]);
      if (checked[l.slug]) pages.push([sourcesUrl(l.slug, lang).slice(1) + 'index.html', renderSources(k, l, lang)]);
    }
  }
  return pages;
}

const sha8 = (buf) => crypto.createHash('sha1').update(buf).digest('hex').slice(0, 8);
const walk = (dir) => (fs.existsSync(dir) ? fs.readdirSync(dir, { withFileTypes: true }).flatMap((e) => (e.isDirectory() ? walk(path.join(dir, e.name)) : [path.join(dir, e.name)])) : []);

// Cache busting: every local static URL gets ?v=<content hash>, so a deploy is seen at once even though the zone caches non-HTML files.
// ES module imports (relative and dynamic) resolve to bare URLs, so each page's import map sends every local .js URL to its versioned one.
// shortcut: fetch() calls (models/index.json, .glb) are not versioned; upgrade by passing the hash through lesson-data if models change often.
export function versionAssets(out) {
  const files = [...walk(path.join(out, 'assets')), ...walk(path.join(out, 'vendor')),
    ...fs.readdirSync(out).filter((f) => /^(favicon|apple-touch-icon)/.test(f)).map((f) => path.join(out, f))];
  const urlOf = (f) => '/' + path.relative(out, f).split(path.sep).join('/');
  const hashes = new Map();
  for (const f of files.filter((x) => !x.endsWith('.css'))) hashes.set(urlOf(f), sha8(fs.readFileSync(f)));
  for (const f of files.filter((x) => x.endsWith('.css'))) { // fonts and images are hashed above, so the CSS hash covers its rewritten text
    const text = fs.readFileSync(f, 'utf8').replace(/url\((["']?)([^)"']+)\1\)/g, (m, q, u) => {
      if (/^(data:|https?:|#)/.test(u)) return m;
      const h = hashes.get(u.startsWith('/') ? u : path.posix.join(path.posix.dirname(urlOf(f)), u));
      return h ? `url(${q}${u}?v=${h}${q})` : m;
    });
    fs.writeFileSync(f, text);
    hashes.set(urlOf(f), sha8(text));
  }
  // Invalidate early edge entries that served the SPA fallback during rollout.
  const threeDir = '/vendor/three-0.170.0/';
  for (const [url, hash] of hashes) {
    if (url.startsWith(threeDir)) hashes.set(url, sha8('esm:' + hash));
  }
  const ver = (u) => {
    if (!/^\/(assets\/|vendor\/|favicon|apple-touch-icon)/.test(u)) return u;
    const h = hashes.get(u.split('?')[0]);
    return h ? `${u.split('?')[0]}?v=${h}` : u;
  };
  const jsMap = Object.fromEntries([...hashes].filter(([u]) => u.endsWith('.js')).map(([u, h]) => [u, `${u}?v=${h}`]));
  for (const f of walk(out).filter((x) => x.endsWith('.html'))) {
    let n = 0;
    const html = fs.readFileSync(f, 'utf8')
      .replace(/\b(href|src)="([^"]*)"/g, (m, a, u) => `${a}="${ver(u)}"`)
      .replace(/\bsrcset="([^"]*)"/g, (m, v) => `srcset="${v.split(',').map((x) => { const [u, ...r] = x.trim().split(/\s+/); return [ver(u), ...r].join(' '); }).join(', ')}"`)
      .replace(/<script type="importmap">([\s\S]*?)<\/script>/g, (m, json) => {
        n++;
        const imports = JSON.parse(json).imports;
        if (imports.three) {
          imports.three = ver(imports.three);
          // Prefix mappings alone bypass the versioned URL of each addon.
          for (const [url, versioned] of Object.entries(jsMap)) {
            if (url.startsWith(threeDir) && url.slice(threeDir.length).includes('/')) {
              imports['three/addons/' + url.slice(threeDir.length)] = versioned;
            }
          }
          Object.assign(imports, jsMap);
        } else {
          for (const name of ['site', 'course', 'sound']) {
            const url = '/assets/js/' + name + '.js';
            imports[url] = ver(url);
          }
        }
        return `<script type="importmap">${JSON.stringify({ imports })}</script>`;
      });
    if (f !== path.join(out, '404.html') && n !== 1) throw new Error(`${path.relative(out, f)} has ${n} import maps, expected 1`);
    fs.writeFileSync(f, html);
  }
}

// Lists the GLB models that exist, so the runner never requests a missing one.
export function writeModelsIndex(out, staticDir = STATIC) {
  const dir = path.join(staticDir, 'assets/models');
  const models = fs.existsSync(dir)
    ? fs.readdirSync(dir).filter((f) => f.endsWith('.glb')).map((f) => f.slice(0, -4)).sort()
    : [];
  fs.mkdirSync(path.join(out, 'assets/models'), { recursive: true });
  fs.writeFileSync(path.join(out, 'assets/models/index.json'), JSON.stringify({ models }));
}

// Build discovery metadata from the same bilingual records as the visible pages.
function discovery(k, staticDir) {
  const records = [];
  for (const lang of ['en', 'vi']) {
    const U = UI[lang];
    const ref = (l) => ({ '@type': 'LearningResource', name: txt(l.title, lang), url: SITE + lessonUrl(l.slug, lang) });
    const courses = SUBJECTS.filter(s => courseList(k, s).length);
    const course = s => ({ '@type': 'Course', name: U.courseName[s], url: SITE + courseUrl(s, lang) });
    const add = (item, description, slug, extra = {}) => {
      const image = slug && fs.existsSync(imageFile(slug, staticDir)) ? SITE + '/assets/img/lessons/' + slug + (models[slug] ? '.svg' : '.webp') : undefined;
      records.push({ '@context': 'https://schema.org', ...item, description, inLanguage: lang,
        isAccessibleForFree: true, image, ...extra });
    };
    add({ '@type': 'CollectionPage', name: U.homeTitle, url: SITE + homeUrl(lang) },
      U.homeIntro, k.lessons[0]?.slug, { hasPart: courses.map(course) });
    for (const s of courses) {
      const lessons = courseList(k, s);
      add(course(s), U.courseDesc[s], lessons[0].slug, {
        provider: { '@type': 'Organization', name: 'Solo Engineer', url: 'https://solo.engineer/' },
        hasPart: lessons.map(ref),
      });
      for (const l of lessons) add(ref(l), txt(l.description, lang), l.slug, {
        citation: checked[l.slug]?.sources.map((x) => x.url),
        isPartOf: course(s), learningResourceType: 'Interactive lesson', timeRequired: 'PT' + minutes(l, lang) + 'M',
      });
    }
  }
  return records;
}

function socialMeta(record) {
  if (!record) return '<meta name="robots" content="noindex,follow">';
  const { name, description, url, image, inLanguage } = record;
  const graph = JSON.stringify(record).replaceAll('<', '\\u003c');
  return [
    '<meta property="og:type" content="' + (record['@type'] === 'LearningResource' ? 'article' : 'website') + '">',
    '<meta property="og:site_name" content="Solo Engineer">',
    '<meta property="og:locale" content="' + (inLanguage === 'vi' ? 'vi_VN' : 'en_US') + '">',
    '<meta property="og:title" content="' + esc(name) + '">',
    '<meta property="og:description" content="' + esc(description) + '">',
    '<meta property="og:url" content="' + esc(url) + '">',
    image && '<meta property="og:image" content="' + esc(image) + '">',
    '<meta name="twitter:card" content="summary">',
    '<script type="application/ld+json">' + graph + '</script>',
  ].filter(Boolean).join('\n  ');
}

function writePages(k, out, staticDir = STATIC) {
  const records = discovery(numberByCourse(k), staticDir);
  const byUrl = new Map(records.map(r => [r.url, r]));
  const urls = records.map(r => `  <url><loc>${esc(r.url)}</loc></url>`).join('\n');
  fs.writeFileSync(path.join(out, 'sitemap.xml'), `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${urls}
</urlset>\n`);
  fs.writeFileSync(path.join(out, 'robots.txt'), `User-agent: *\nAllow: /\nSitemap: ${SITE}/sitemap.xml\n`);
  const index = ['# Solo Engineer — Basic Science', '', '> Free interactive science lessons in English and Vietnamese.'];
  for (const r of records) {
    if (r['@type'] === 'CollectionPage') index.push('', '## ' + (r.inLanguage === 'vi' ? 'Tiếng Việt' : 'English'), '');
    index.push(`- [${r.name}](${r.url}): ${r.description}`);
  }
  fs.writeFileSync(path.join(out, 'llms.txt'), index.join('\n') + '\n');
  const pages = renderPages(k, staticDir);
  for (const [rel, html] of pages) {
    const file = path.join(out, rel);
    fs.mkdirSync(path.dirname(file), { recursive: true });
    const canonical = html.match(/<link rel="canonical" href="([^"]+)"/)[1];
    const styled = html.includes('class="katex"')
      ? html.replace('<link rel="stylesheet" href="/assets/css/style.css">', '<link rel="stylesheet" href="/vendor/katex/katex.min.css">\n  $&')
      : html;
    fs.writeFileSync(file, styled.replace('</head>', () => '  ' + socialMeta(byUrl.get(canonical)) + '\n</head>'));
  }
  return pages.length;
}

// ---- self-test: in-memory sample, rendered to a temp dir ----
function sampleKnowledge() {
  const T = (vi, en) => ({ vi, en });
  const src = (subject, lop) => ({ subject, lop, bai: null, baiTitle: null });
  const block = { caption: T('Ba hạt', 'Three particles'), header: [T('Hạt', 'Particle'), T('Điện tích', 'Charge')],
    rows: [[T('Proton', 'Proton'), T('+', '+')], [T('Electron', 'Electron'), T('−', '−')]] };
  const lessonA = {
    slug: 'bai-a', order: 1, subject: 'ly', stage: 1, title: T('Bài A', 'Lesson A'), summary: T('Tóm tắt A', 'Summary A'),
    description: T('Mô tả bài A với "dấu nháy".', 'Description of lesson A.'),
    lead: T('Mở đầu <script>x</script> với **đậm**.', 'Intro <script>x</script> with **bold**.'),
    concepts: ['dien-tro-suat', 'dan-dien'],
    core: [T('Ý một.', 'Point one.'), T('Điện trở {q:rho-test}.', 'Resistivity {q:rho-test}.')],
    sections: [{ heading: T('Mục 1', 'Section 1'), paras: [T('Kích thước {q:dk-test}. Xem [bài B](lesson:bai-b).', 'Size {q:dk-test}. See [lesson B](lesson:bai-b).')],
      bullets: [T('Gạch đầu dòng.', 'A bullet.')], table: block }],
    confusions: [T('Nhầm lẫn một.', 'Mix-up one.')],
    selfCheck: [{ q: T('Hỏi?', 'Question?'), a: T('Đáp.', 'Answer.') }],
    scene: { alt: T('Mô tả ngắn.', 'Short alt.'), altLong: T('Mô tả dài.', 'Long alt.'), caption: T('Kéo để xoay.', 'Drag to rotate.'),
      labels: [{ key: 'slider-z', text: T('Số proton', 'Number of protons') }], data: ['elements'], facts: ['rho-test'] },
    mnemonic: { phrase: 'Khi Nào May Áo Giáp Sắt', pairs: [['Khi', 'K'], ['Nào', 'Na']] },
  };
  const lessonB = {
    slug: 'bai-b', order: 2, subject: 'hoa', stage: 1, title: T('Bài B', 'Lesson B'), summary: T('Tóm tắt B', 'Summary B'),
    description: T('Mô tả bài B.', 'Description of lesson B.'), lead: T('Mở đầu B.', 'Intro B.'),
    concepts: ['hoa-b'], core: [T('Ý B.', 'Point B.')],
    sections: [{ heading: T('Mục B', 'Section B'), paras: [T('Đoạn B.', 'Paragraph B.')], bullets: [], table: null }],
    confusions: [T('Nhầm B.', 'Mix-up B.')], selfCheck: [{ q: T('Hỏi B?', 'Question B?'), a: T('Đáp B.', 'Answer B.') }],
    scene: { alt: T('Alt B.', 'Alt B.'), altLong: T('Alt dài B.', 'Long alt B.'), caption: T('Chú thích B.', 'Caption B.'), labels: [], data: [] },
    mnemonic: null,
  };
  return {
    plan: [],
    planTotals: { ly: 1, hoa: 1, dia: 3 },
    concepts: [
      { id: 'dien-tro-suat', name: T('Điện trở suất', 'Resistivity'), subject: 'ly', stage: 1, summary: T('a', 'a'), prereqs: [], sources: [src('ly', 9), src('hoa', 10)] },
      { id: 'dan-dien', name: T('Dẫn điện', 'Conduction'), subject: 'ly', stage: 1, summary: T('b', 'b'), prereqs: [], sources: [src('ly', 7), src('ly', 9)] },
      { id: 'hoa-b', name: T('Hóa B', 'Chem B'), subject: 'hoa', stage: 1, summary: T('c', 'c'), prereqs: [], sources: [src('hoa', 10)] },
    ],
    facts: [
      { id: 'rho-test', concept: 'dien-tro-suat', statement: T('Điện trở suất.', 'Resistivity.'), quantity: { mantissa: 244, exp10: -10, unit: 'Ω·m', value: 2.44e-8 }, sources: [src('ly', 9)] },
      { id: 'dk-test', concept: 'dien-tro-suat', statement: T('Kích thước.', 'Size.'), quantity: { mantissa: 1, exp10: -10, unit: 'm', value: 1e-10 }, sources: [src('ly', 9)] },
      { id: 'khong-so', concept: 'dien-tro-suat', statement: T('Không có số.', 'No number.'), quantity: null, sources: [src('ly', 9)] },
    ],
    lessons: [lessonA, lessonB],
    datasets: { elements: [{ symbol: T('H', 'H'), name: T('Hiđro', 'Hydrogen') }] },
  };
}

function selftest() {
  const need = (cond, msg) => { if (!cond) throw new Error("assertion failed: " + msg); };
  need(inline(String.raw`$\frac{1}{2}$`, 'en').includes('<mfrac>'), 'LaTeX fractions emit MathML');
  expectThrow(() => inline('$x', 'en'), 'unclosed math');
  expectThrow(() => inline(String.raw`$\invalidCommand$`, 'en'), 'invalid TeX');
  const k = sampleKnowledge();
  const source = (type, title, evidence) => ({ type, title, authors: ['A. Author'], year: 2000, container: 'J', url: 'https://doi.org/10.1/' + title, read: 'full text', evidence });
  checked['bai-a'] = { lesson: 'bai-a', checkedOn: '2026-01-02', points: [{ n: 1, ...k.lessons[0].core[0], kind: 'general' }, { n: 2, vi: 'Bản cũ', en: 'Old text', kind: 'general' }],
    sources: [source('paper', 'Alpha', [{ point: 1, quote: 'words <b>', page: 7 }, { point: 2, quote: 'old' }]), source('paper', 'Beta', [])] };
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'knowledge-render-'));
  try {
    fs.cpSync(STATIC, tmp, { recursive: true });
    const n = writePages(k, tmp);
    versionAssets(tmp);
    const read = (rel) => fs.readFileSync(path.join(tmp, rel), 'utf8');
    const files = ['index.html', 'vi.html', 'bai/bai-a/index.html', 'en/lesson/bai-a/index.html',
      'bai/bai-b/index.html', 'en/lesson/bai-b/index.html', 'vat-ly/index.html', 'hoa-hoc/index.html', 'en/physics/index.html', 'en/chemistry/index.html', 'dia-ly/index.html', 'en/quantum/index.html'];
    for (const f of files) need(fs.existsSync(path.join(tmp, f)), `file exists ${f}`);
    need(n === 20, `page count 20, got ${n}`);
    const vi = read('bai/bai-a/index.html');
    const en = read('en/lesson/bai-a/index.html');
    need(vi.includes('<html lang="vi" data-theme="dark">') && en.includes('<html lang="en" data-theme="dark">'), 'html lang');
    for (const [html, lang] of [[vi, 'vi'], [en, 'en']]) {
      need(html.includes(`<link rel="canonical" href="${SITE}${lessonUrl('bai-a', lang)}">`), `canonical ${lang}`);
      need(html.includes(`hreflang="vi" href="${SITE}/bai/bai-a/"`), `hreflang vi ${lang}`);
      need(html.includes(`hreflang="en" href="${SITE}/en/lesson/bai-a/"`), `hreflang en ${lang}`);
      need(html.includes(`hreflang="x-default" href="${SITE}/en/lesson/bai-a/"`), `hreflang x-default ${lang}`);
      need(!/\{\{/.test(html), `no unreplaced placeholder ${lang}`);
      need(html.includes(esc(UI[lang].coauthor)), `co-author line in footer ${lang}`);
      need(html.includes(`>${esc(UI[lang].footer)}</p>`), `footer text ${lang}`);
    }
    need(vi.includes('&lt;script&gt;x&lt;/script&gt;') && !vi.includes('<script>x</script>'), 'escaping of <');
    need(vi.includes('2,44 × 10⁻⁸ Ω·m') && vi.includes('1 × 10⁻¹⁰ m'), 'vi formatted quantities');
    need(en.includes('2.44 × 10⁻⁸ Ω·m') && en.includes('1 × 10⁻¹⁰ m'), 'en formatted quantities');
    need(!/Vật lý 7, 9|sách giáo khoa|textbook/i.test(vi + en), 'no grade or textbook label');
    need(vi.includes('class="mnemonic gz-card"') && !en.includes('class="mnemonic'), 'mnemonic only in vi');
    need(!en.includes('Khi Nào'), 'mnemonic phrase absent in en');
    need(vi.includes('href="/bai/bai-b/"') && !vi.includes('href="/en/lesson/bai-b/"'), 'vi lesson link');
    need(en.includes('href="/en/lesson/bai-b/"'), 'en lesson link');
    need(vi.includes('rel="next"') && !vi.includes('rel="prev"'), 'prev/next on first lesson');
    need(vi.includes('id="mark-done"') && vi.includes('id="curriculum-dialog"') && vi.includes('aria-current="page"') && vi.includes('Bài 1/1'), 'player markup');
    need(vi.includes('href="#tu-kiem-tra"') && en.includes('>Interactive model<'), 'in-this-lesson links');
    need(vi.includes('href="/vat-ly/">Vật lý</a></li>') && !vi.includes('href="/hoa-hoc/">Hóa học</a></li>'), 'breadcrumb links to the own course only');
    need(minutes(k.lessons[0], 'vi') === 3, 'minutes floor');
    const words = (n) => ({ vi: Array(n).fill('từ').join(' '), en: Array(n).fill('word').join(' ') });
    need(minutes({ ...k.lessons[0], lead: words(1800) }, 'en') === 12, 'minutes: 1800 words is 10 + 2');
    const srcPage = read('bai/bai-a/nguon/index.html');
    need(srcPage.split('href="#nguon-1"').length === 2 && !srcPage.includes('href="#nguon-2"'), 'only an unchanged point keeps its reference');
    need(srcPage.includes('words &lt;b&gt;') && srcPage.includes('trang PDF 7') && srcPage.includes('id="nguon-2"'), 'quote escaped, page shown, background source listed');
    need(vi.includes('href="/bai/bai-a/nguon/"') && en.includes('href="/en/lesson/bai-a/sources/"'), 'lesson links its sources page');
    const json = JSON.parse(vi.match(/<script type="application\/json" id="lesson-data">([\s\S]*?)<\/script>/)[1]);
    need(json.lang === 'vi' && json.labels['slider-z'] === 'Số proton' && json.data.elements, 'DATA_JSON');
    need(json.facts['rho-test'].value === 2.44e-8, 'DATA_JSON facts');
    need(vi.includes('gz-breadcrumb') && vi.includes('gz-badge--info') && en.includes('gz-badge--info'), 'lesson badges and breadcrumb');
    need(vi.includes('gz-accordion__trigger') && vi.includes('gz-table__row') && vi.includes('gz-table-wrap'), 'goozz table and answer markup');
    need(vi.includes('id="sound-toggle"') && vi.includes('class="lang-switch gz-button'), 'header controls');
    need(vi.includes('Đường dẫn') && vi.includes('Âm thanh') && en.includes('Breadcrumb') && en.includes('Sound'), 'breadcrumb and sound labels');
    need(vi.includes(esc(UI.vi.footer)) && en.includes(esc(UI.en.footer)), 'new footer sentence');
    need(!vi.includes('class="lesson__art"'), 'no lesson image when file absent');
    const bLesson = read('bai/bai-b/index.html');
    need(bLesson.includes('gz-badge--reward'), 'hoa badge colour');
    const pageB = read('bai/bai-b/index.html');
    need(!pageB.includes('rel="prev"') && pageB.includes('rel="next" href="/hoa-hoc/"') && pageB.includes('Hoàn thành khoá học'), 'no prev across courses, finish link to the course page');
    need(read('index.html').includes('<html lang="en" data-theme="dark">'), 'default homepage is English');
    const home = read('vi.html');
    const sitemap = read('sitemap.xml');
    need(sitemap.includes('<loc>' + SITE + '/vi</loc>') && !sitemap.includes('/en/quantum/'), 'sitemap excludes empty courses');
    need(read('robots.txt').includes(SITE + '/sitemap.xml') && read('llms.txt').includes(SITE + '/en/lesson/bai-a/'), 'discovery links');
    const resource = JSON.parse(en.match(/<script type="application\/ld\+json">(.+?)<\/script>/)[1]);
    need(resource.inLanguage === 'en' && resource.isPartOf.url === SITE + '/en/physics/', 'lesson schema references its course');
    need(home.includes('href="/vat-ly/"') && home.includes('href="/hoa-hoc/"') && home.includes('href="/dia-ly/"') && home.includes('class="finder" hidden') && home.includes('href="/bai/' + k.lessons[0].slug + '/#stage"'), 'academy home lists courses and links search results to simulations');
    need(home.includes('Sắp ra mắt') && read('dia-ly/index.html').includes('Sắp có 3 bài.') && read('en/quantum/index.html').includes('Coming soon') && !/sách giáo khoa|textbook|lớp \d/i.test(home), 'empty courses: soon label and count from planTotals');
    need(home.includes('data-slugs="bai-a"') && home.includes('id="khoa-hoc"') && home.includes('aria-valuemax="1"'), 'course cards with slugs and progress');
    const course = read('vat-ly/index.html');
    need(course.includes('href="/bai/bai-a/"') && !course.includes('bai-b') && course.includes('id="course-cta"') && course.includes('id="noi-dung"'), 'course page lists only its lessons');
    need(course.includes('1 bài · 1 giai đoạn · ≈ 3 phút') && course.includes('Ý một.') && course.includes('hreflang="en" href="https://learn.solo.engineer/en/physics/"'), 'course summary, learn list and hreflang');
    need(read('en/chemistry/index.html').includes('href="/vat-ly/"') === false && read('en/physics/index.html').includes('href="/en/physics/#noi-dung"'), 'en course pages');
    need(/<script type="importmap">/.test(home) && home.split('type="importmap"').length === 2 && vi.split('type="importmap"').length === 2, 'one import map per page');
    for (const html of [vi, home]) {
      need(html.includes('/assets/css/style.css?v=') && html.includes('/assets/js/site.js?v='), 'versioned style and site urls');
      need(/"\/assets\/js\/sound\.js":"\/assets\/js\/sound\.js\?v=[0-9a-f]{8}"/.test(html), 'import map holds sound.js');
    }
    need(vi.includes('"three":"/vendor/three-0.170.0/') && /fonts\/GoozzSansText-Regular\.woff2\?v=[0-9a-f]{8}/.test(read('vendor/goozz/fonts.css')), 'three kept in the map, font urls versioned');
    const B = k.lessons[1];
    expectThrow(() => renderLesson(k, { ...B, core: [T('Hỏng {q:khong-co}.', 'Bad {q:khong-co}.')] }, 'vi'), 'unknown {q:} throws');
    expectThrow(() => renderLesson(k, { ...B, sections: [{ heading: T('h', 'h'), paras: [T('[x](lesson:khong-co)', 'x')], bullets: [], table: null }] }, 'vi'), 'unknown lesson slug throws');
    const A = k.lessons[0];
    expectThrow(() => dataJson(k, { ...A, scene: { ...A.scene, facts: ['khong-co'] } }, 'vi'), 'unknown scene fact throws');
    expectThrow(() => dataJson(k, { ...A, scene: { ...A.scene, facts: ['khong-so'] } }, 'vi'), 'non-numeric scene fact throws');

    // Lesson image and models index: a static dir that has one image and one model.
    const img = fs.mkdtempSync(path.join(os.tmpdir(), 'knowledge-static-'));
    const out2 = fs.mkdtempSync(path.join(os.tmpdir(), 'knowledge-img-'));
    try {
      fs.mkdirSync(path.join(img, 'assets/img/lessons'), { recursive: true });
      fs.mkdirSync(path.join(img, 'assets/models'), { recursive: true });
      fs.writeFileSync(path.join(img, 'assets/img/lessons/bai-a.webp'), 'x');
      fs.writeFileSync(path.join(img, 'assets/models/chip.glb'), 'x');
      writePages(k, out2, img);
      writeModelsIndex(out2, img);
      const r2 = (rel) => fs.readFileSync(path.join(out2, rel), 'utf8');
      need(r2('bai/bai-a/index.html').includes('class="lesson__art"'), 'lesson image on bai-a');
      need(!r2('bai/bai-b/index.html').includes('class="lesson__art"'), 'no lesson image on bai-b');
      const home2 = r2('vat-ly/index.html');
      need(home2.split('class="curriculum__img"').length - 1 === 1 && !home2.includes('hero__art'), 'course thumb once, no hero collage');
      need(r2('assets/models/index.json') === '{"models":["chip"]}', 'models index');
      writeModelsIndex(out2, path.join(img, 'missing'));
      need(r2('assets/models/index.json') === '{"models":[]}', 'models index empty when folder absent');
    } finally {
      fs.rmSync(img, { recursive: true, force: true });
      fs.rmSync(out2, { recursive: true, force: true });
    }
    console.log('SELFTEST OK');
  } finally {
    fs.rmSync(tmp, { recursive: true, force: true });
  }
}

function expectThrow(fn, msg) {
  let threw = false;
  try { fn(); } catch { threw = true; }
  if (!threw) throw new Error('assertion failed: ' + msg);
}

// ---- entry point ----
function parseArgs(argv) {
  const o = { in: path.join(ROOT, 'build/knowledge.json'), out: path.join(ROOT, 'dist'), selftest: false };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a === '--selftest') o.selftest = true;
    else if (a === '--in' || a === '--out') {
      const v = argv[++i];
      if (!v) throw new Error(`${a} needs a value`);
      o[a.slice(2)] = path.resolve(v);
    } else throw new Error(`unknown argument ${a}`);
  }
  return o;
}

function main() {
  const args = parseArgs(process.argv.slice(2));
  if (args.selftest) {
    try { selftest(); } catch (err) { console.error(`SELFTEST FAILED: ${err.message}`); process.exitCode = 1; }
    return;
  }
  if (!fs.existsSync(args.in)) throw new Error(`input not found: ${args.in} (run lake exe export first)`);
  const k = JSON.parse(fs.readFileSync(args.in, 'utf8'));
  for (const key of ['plan', 'concepts', 'facts', 'lessons', 'datasets']) {
    if (!k[key]) throw new Error(`input is missing "${key}"`);
  }
  fs.rmSync(args.out, { recursive: true, force: true });
  fs.mkdirSync(args.out, { recursive: true });
  fs.cpSync(path.join(ROOT, 'web/static'), args.out, { recursive: true });
  for (const [slug, [[a,b,x,step],evaluate]] of Object.entries(models)) {
    const count = step === 1 ? b-a : 80;
    const samples = Array.from({length:count+1}, (_,i)=>evaluate(a+(b-a)*i/count));
    const lo = Math.min(...samples), range = Math.max(...samples)-lo || 1;
    const points = samples.map((z,i)=>[Math.round(12+104*i/count),Math.round(105-82*(z-lo)/range)]);
    const plot = step === 1
      ? points.map(([u,v])=>`<path d="M${u} 110V${v}"/>`).join('')
      : `<polyline points="${points.join(' ')}"/>`;
    const svg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" width="640" height="640">
      <rect width="128" height="128" fill="#0d1931"/>
      <path d="M12 26H116M12 54H116M12 82H116M12 110H116M38 12V110M64 12V110M90 12V110" stroke="#284165"/>
      <g stroke="#55e8ff" fill="none" stroke-width="2.5" stroke-linecap="round">${plot}</g>
      <circle cx="${12+104*(x-a)/(b-a)}" cy="${105-82*(evaluate(x)-lo)/range}" r="5" fill="#ffae56"/></svg>`;
    fs.writeFileSync(imageFile(slug, args.out),svg);
  }
  const mathDir = path.join(ROOT, 'node_modules/katex');
  const target = path.join(args.out, 'vendor/katex');
  fs.mkdirSync(target, {recursive:true});
  fs.copyFileSync(path.join(mathDir, 'LICENSE'), path.join(target, 'LICENSE'));
  for (const file of ['katex.min.css', 'fonts']) {
    fs.cpSync(path.join(mathDir, 'dist', file), path.join(target, file), {recursive:true});
  }
  fs.copyFileSync(args.in, path.join(args.out, 'knowledge.json'));
  writeModelsIndex(args.out);
  const missing = k.lessons.filter((l) => !checked[l.slug]).map((l) => l.slug);
  if (missing.length) console.warn(`no checked sources (run scripts/sources.mjs): ${missing.join(', ')}`);
  const n = writePages(k, args.out, args.out);
  versionAssets(args.out);
  console.log(`rendered ${n} pages into ${args.out}`);
}

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  try {
    main();
  } catch (err) {
    console.error(`RENDER FAILED: ${err.message}`);
    process.exitCode = 1;
  }
}
