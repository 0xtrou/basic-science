#!/usr/bin/env node
// Renders the static site from build/knowledge.json (Lean export) with web/templates and copies web/static into dist/.
// Usage: node scripts/render.mjs [--in build/knowledge.json] [--out dist] [--selftest]
import fs from 'node:fs';
import path from 'node:path';
import os from 'node:os';
import { fileURLToPath } from 'node:url';
import { formatQuantity } from '../web/static/assets/js/format.js';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const STATIC = path.join(ROOT, 'web/static');
const SITE = 'https://knowledge.solo.engineer';
const SUBJECTS = ['ly', 'hoa', 'sinh'];
const LANGS = ['vi', 'en'];

// Interface strings only (not knowledge). Keys with dots are nested objects.
const UI = {
  vi: {
    siteName: 'Kiến thức cơ bản', skip: 'Bỏ qua, tới nội dung', home: 'Trang chủ', stage: 'Giai đoạn',
    lesson: 'Bài', core: 'Ý chính', explain: 'Giải thích', mnemonicTitle: 'Câu nhớ', confusions: 'Dễ nhầm',
    check: 'Tự kiểm tra', showAnswer: 'Xem đáp án', navLabel: 'Chuyển bài',
    fallback: 'Thiết bị của bạn không hiển thị được hình 3D. Mô tả hình:',
    sources: 'Theo SGK (chương trình trước 2016)',
    breadcrumb: 'Đường dẫn', sound: 'Âm thanh',
    footer: 'Nội dung học tập cơ bản, đối chiếu với sách giáo khoa Việt Nam trước 2016. Hình 3D dùng số liệu trong từng bài; hình dạng, kích thước và màu sắc chỉ mang tính minh họa.',
    coauthor: 'Đồng tác giả: Claude (Anthropic)', langSwitchText: 'English',
    homeTitle: 'Kiến thức khoa học cơ bản',
    homeIntro: 'Các bài ngắn về Vật lý, Hóa học, Sinh học. Mỗi bài có hình 3D để xoay và thử. Đọc theo thứ tự từ Bài 1 đến Bài 14 sẽ dễ hiểu nhất.',
    subject: { ly: 'Vật lý', hoa: 'Hóa học', sinh: 'Sinh học' },
    stageTitle: { 1: 'Giai đoạn 1 · Nền tảng', 2: 'Giai đoạn 2 · Mở rộng', 3: 'Giai đoạn 3 · Chuyên đề' },
    curriculum: 'Nội dung khoá học', start: 'Bắt đầu học', continue: 'Học tiếp: Bài {n} · {t}', review: 'Ôn lại từ đầu',
    done: 'Đã học', prev: 'Bài trước', next: 'Bài tiếp theo', finish: 'Hoàn thành khoá học 🎉', view3d: 'Hình 3D',
    thisLesson: 'Trong bài này', markDone: 'Đánh dấu đã học', markedDone: 'Đã học ✓', progressText: '{n}/{total} bài đã học',
    progress: 'Tiến độ học', close: 'Đóng', lessons: 'bài', stages: 'giai đoạn', min: 'phút', learn: 'Bạn sẽ học được gì', courseNav: 'Nội dung khoá học',
  },
  en: {
    siteName: 'Basic Science', skip: 'Skip to content', home: 'Home', stage: 'Stage',
    lesson: 'Lesson', core: 'Key ideas', explain: 'Explanation', mnemonicTitle: '(vi only, unused in en)',
    confusions: 'Common mix-ups', check: 'Check yourself', showAnswer: 'Show answer', navLabel: 'Lesson navigation',
    fallback: 'Your device cannot show the 3D view. Description:',
    sources: 'Vietnamese textbooks (pre-2016 curriculum)',
    breadcrumb: 'Breadcrumb', sound: 'Sound',
    footer: 'Basic study notes, checked against pre-2016 Vietnamese textbooks. The 3D views use the numbers in each lesson; shapes, sizes and colours are illustrative.',
    coauthor: 'Co-authored with Claude (Anthropic)', langSwitchText: 'Tiếng Việt',
    homeTitle: 'Basic science knowledge',
    homeIntro: 'Short lessons in Physics, Chemistry and Biology. Each has a 3D view you can rotate and try. Reading Lesson 1 to 14 in order works best.',
    subject: { ly: 'Physics', hoa: 'Chemistry', sinh: 'Biology' },
    stageTitle: { 1: 'Stage 1 · Foundations', 2: 'Stage 2 · Expanding', 3: 'Stage 3 · Special topics' },
    curriculum: 'Course content', start: 'Start the course', continue: 'Continue: Lesson {n} · {t}', review: 'Review from the start',
    done: 'Done', prev: 'Previous', next: 'Next lesson', finish: 'Finish the course 🎉', view3d: '3D view',
    thisLesson: 'In this lesson', markDone: 'Mark as done', markedDone: 'Done ✓', progressText: '{n}/{total} lessons done',
    progress: 'Course progress', close: 'Close', lessons: 'lessons', stages: 'stages', min: 'min', learn: 'What you will learn', courseNav: 'Course content',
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
const homeUrl = (lang) => (lang === 'vi' ? '/' : '/en/');
const otherLang = (lang) => (lang === 'vi' ? 'en' : 'vi');
const sortedLessons = (k) => [...k.lessons].sort((a, b) => a.order - b.order);

function quantityText(k, id, lang) {
  const fact = k.facts.find((f) => f.id === id);
  if (!fact) throw new Error(`unknown fact in {q:${id}}`);
  if (!fact.quantity) throw new Error(`fact ${id} has no quantity, cannot use in {q:${id}}`);
  return esc(formatQuantity(fact.quantity, lang));
}

// Escape first, then {q:id}, then markup. Input is a raw Lean string for one language.
function inline(s, lang, k) {
  const out = esc(s)
    .replace(/\{q:([a-z0-9-]+)\}/g, (_, id) => quantityText(k, id, lang))
    .replace(/\[([^\]]+)\]\(lesson:([a-z0-9-]+)\)/g, (_, label, slug) => {
      if (!k.lessons.some((l) => l.slug === slug)) throw new Error(`unknown lesson link: ${slug}`);
      return `<a href="${lessonUrl(slug, lang)}">${label}</a>`;
    });
  return out.replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>');
}

function sourceLabel(k, lesson, lang) {
  const sources = lesson.concepts.flatMap((id) => {
    const c = k.concepts.find((x) => x.id === id);
    if (!c) throw new Error(`lesson ${lesson.slug} uses unknown concept ${id}`);
    return c.sources;
  });
  return SUBJECTS.map((s) => {
    const lops = [...new Set(sources.filter((x) => x.subject === s).map((x) => x.lop))].sort((a, b) => a - b);
    return lops.length ? `${UI[lang].subject[s]} ${lops.join(', ')}` : '';
  }).filter(Boolean).join(' · ');
}

function altLinks(viPath, enPath) {
  return [['vi', viPath], ['en', enPath], ['x-default', viPath]]
    .map(([l, p]) => `<link rel="alternate" hreflang="${l}" href="${SITE}${p}">`).join('\n  ');
}

function langSwitch(lang, href) {
  const target = otherLang(lang);
  return `<a class="lang-switch gz-button gz-button--outline gz-button--sm" lang="${target}" hreflang="${target}" href="${href}">${esc(UI[lang].langSwitchText)}</a>`;
}

const CHEVRON = '<svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m9 6 6 6-6 6"/></svg>';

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
  `<svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">` +
  `<path d="M4 9v6h4l5 4V5L8 9H4z"/><path class="snd-on" d="M16.5 8.5a5 5 0 0 1 0 7M19 6a8.5 8.5 0 0 1 0 12"/><path class="snd-off" d="M16 9l5 6M21 9l-5 6"/></svg></button>`;

// Lesson image, optional: empty string when the file is absent, so a page is valid without it.
const imageFile = (slug, staticDir) => path.join(staticDir, 'assets/img/lessons', slug + '.webp');
const artImg = (slug, staticDir, cls) => fs.existsSync(imageFile(slug, staticDir))
  ? `<img class="${cls}" src="/assets/img/lessons/${slug}.webp" alt="" width="640" height="640" decoding="async">` : '';

const BADGE_CLASS = { ly: 'info', hoa: 'reward', sinh: 'success' };

// Reading time: words in the lead, key ideas, section paragraphs and mix-ups, plus 2 minutes with the 3D view.
function minutes(lesson, lang) {
  const parts = [lesson.lead, ...lesson.core, ...lesson.sections.flatMap((s) => s.paras ?? []), ...lesson.confusions];
  const words = parts.reduce((n, p) => n + txt(p, lang).trim().split(/\s+/).length, 0);
  return Math.max(3, Math.round(words / 180) + 2);
}

const CHECK = '<svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="3.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m5 12 5 5 9-10"/></svg>';

// Stage accordions of lesson rows. Without `current` the rows are full (home); with it they are compact (sidebar, dialog).
function curriculumHtml(k, lang, current, staticDir = STATIC) {
  const U = UI[lang];
  const lessons = sortedLessons(k);
  const tocLinks = [['stage', U.view3d], ['y-chinh', U.core], ['giai-thich', U.explain], ['de-nham', U.confusions], ['tu-kiem-tra', U.check]];
  const row = (l) => {
    const title = txt(l.title, lang);
    const isCur = l.slug === current;
    const doneMark = `<span class="curriculum__done" role="img" aria-label="${esc(U.done)}" hidden>${CHECK}</span>`;
    const body = current === undefined
      ? `<span class="curriculum__no">${l.order}</span>${artImg(l.slug, staticDir, 'curriculum__thumb')}` +
        `<span class="curriculum__text"><span class="curriculum__title">${esc(title)}</span><span class="curriculum__sum">${esc(txt(l.summary, lang))}</span></span>` +
        `<span class="gz-badge gz-badge--${BADGE_CLASS[l.subject]}">${esc(U.subject[l.subject])}</span>` +
        `<span class="curriculum__min">${minutes(l, lang)} ${esc(U.min)}</span>${doneMark}`
      : `<span class="curriculum__no">${l.order}</span><span class="curriculum__text"><span class="curriculum__title">${esc(title)}</span></span>${doneMark}`;
    const toc = isCur ? `<ul class="curriculum__toc" aria-label="${esc(U.thisLesson)}">${tocLinks.map(([id, label]) => `<li><a href="#${id}">${esc(label)}</a></li>`).join('')}</ul>` : '';
    return `<li><a class="curriculum__row" href="${lessonUrl(l.slug, lang)}" data-slug="${esc(l.slug)}" data-order="${l.order}" data-title="${esc(title)}"${isCur ? ' aria-current="page"' : ''}>${body}</a>${toc}</li>`;
  };
  const curStage = lessons.find((l) => l.slug === current)?.stage;
  return [1, 2, 3].map((g) => {
    const items = lessons.filter((l) => l.stage === g);
    if (!items.length) return '';
    const open = current === undefined || g === curStage ? ' open' : '';
    const mins = items.reduce((n, l) => n + minutes(l, lang), 0);
    return `<details class="gz-accordion__item"${open}><summary class="gz-accordion__trigger"><span class="curriculum__stage">${esc(U.stageTitle[g])}</span>` +
      `<span class="curriculum__meta">${items.length} ${esc(U.lessons)} · ${mins} ${esc(U.min)}</span>${CHEVRON}</summary>` +
      `<div class="gz-accordion__inner"><ol class="curriculum">${items.map(row).join('')}</ol></div></details>`;
  }).join('');
}

const progressBar = (U, total, cls = '') => `<div class="gz-progress gz-progress--success${cls}" role="progressbar" aria-label="${esc(U.progress)}" aria-valuemin="0" aria-valuemax="${total}" aria-valuenow="0"><div class="gz-progress__fill" style="width:0%"></div></div>`;
const progressText = (U, total) => `<span data-progress-text data-tpl="${esc(U.progressText)}">${esc(U.progressText.replace('{n}', '0').replace('{total}', total))}</span>`;

function sectionsHtml(k, lesson, lang) {
  const t = (x) => inline(txt(x, lang), lang, k);
  let out = lesson.sections.map((s) => {
    let h = `<h3>${t(s.heading)}</h3>`;
    h += (s.paras ?? []).map((p) => `<p>${t(p)}</p>`).join('');
    if (s.bullets?.length) h += `<ul>${s.bullets.map((b) => `<li>${t(b)}</li>`).join('')}</ul>`;
    if (s.table) h += tableHtml(s.table, lang, k);
    return h;
  }).join('');
  if (lesson.mnemonic && lang === 'vi') out += mnemonicHtml(lesson.mnemonic);
  return out;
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
  return JSON.stringify({ lang, labels, data, facts })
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

function renderLesson(k, lesson, lang, staticDir = STATIC) {
  const U = UI[lang];
  const t = (x) => txt(x, lang);
  const sub = U.subject[lesson.subject];
  if (!sub) throw new Error(`unknown subject "${lesson.subject}" in ${lesson.slug}`);
  const { scene } = lesson;
  const list = sortedLessons(k);
  const i = list.findIndex((l) => l.slug === lesson.slug);
  const prev = list[i - 1];
  const next = list[i + 1];
  const navCard = (l, rel, cls, label) => `<a class="gz-button gz-button--${cls}" rel="${rel}" href="${lessonUrl(l.slug, lang)}"><small>${esc(label)}</small><span>${esc(t(l.title))}</span></a>`;
  let nav = '';
  if (prev) nav += navCard(prev, 'prev', 'outline', U.prev);
  if (next) nav += navCard(next, 'next', 'primary', U.next);
  else nav += `<a class="gz-button gz-button--primary" rel="next" href="${homeUrl(lang)}"><span>${esc(U.finish)}</span></a>`;
  const crumbItem = (html) => `<li class="gz-breadcrumb__item">${html}</li>`;
  const sep = '<li class="gz-breadcrumb__sep" aria-hidden="true">›</li>';
  const breadcrumb = `<ol class="gz-breadcrumb">${crumbItem(`<a class="gz-breadcrumb__link" href="${homeUrl(lang)}">${esc(U.home)}</a>`)}${sep}` +
    `${crumbItem(`<span>${esc(U.stage)} ${lesson.stage}</span>`)}${sep}` +
    `${crumbItem(`<span class="gz-breadcrumb__page" aria-current="page">${esc(t(lesson.title))}</span>`)}</ol>`;
  const badge = (cls, text, extra = '') => `<span class="tag gz-badge gz-badge--${cls}"${extra}>${text}</span>`;
  const tags = [
    badge(BADGE_CLASS[lesson.subject], esc(sub)),
    badge('secondary', `${esc(U.stage)} ${lesson.stage}`),
    badge('outline', `${esc(U.lesson)} ${lesson.order}`),
    badge('outline', esc(sourceLabel(k, lesson, lang)), ` title="${esc(U.sources)}"`),
  ].join('');
  const slots = {
    LANG: lang,
    TITLE: esc(t(lesson.title)),
    DESCRIPTION: esc(t(lesson.description)),
    CANONICAL: SITE + lessonUrl(lesson.slug, lang),
    ALT_LINKS: altLinks(lessonUrl(lesson.slug, 'vi'), lessonUrl(lesson.slug, 'en')),
    HOME_HREF: homeUrl(lang),
    LANG_SWITCH: langSwitch(lang, lessonUrl(lesson.slug, otherLang(lang))),
    SOUND_TOGGLE: soundToggle(lang),
    ART: artImg(lesson.slug, staticDir, 'lesson__art'),
    BREADCRUMB: breadcrumb,
    TAGS: tags,
    MON: esc(sub),
    MON_KEY: lesson.subject,
    GD: String(lesson.stage),
    ORDER: String(lesson.order),
    SOURCES: esc(sourceLabel(k, lesson, lang)),
    SLUG: esc(lesson.slug),
    ALT_SHORT: esc(t(scene.alt)),
    ALT_LONG: esc(t(scene.altLong)),
    CAPTION: inline(t(scene.caption), lang, k),
    LEAD: inline(t(lesson.lead), lang, k),
    CORE: lesson.core.map((x) => `<li>${inline(t(x), lang, k)}</li>`).join(''),
    SECTIONS: sectionsHtml(k, lesson, lang),
    CONFUSIONS: lesson.confusions.map((x) => `<li>${inline(t(x), lang, k)}</li>`).join(''),
    SELFCHECK: lesson.selfCheck.map((qa) => `<li><p>${inline(t(qa.q), lang, k)}</p><details class="gz-accordion__item"><summary class="gz-accordion__trigger">${esc(U.showAnswer)}${CHEVRON}</summary><div class="gz-accordion__inner"><p>${inline(t(qa.a), lang, k)}</p></div></details></li>`).join(''),
    NAV: nav,
    CURRICULUM: curriculumHtml(k, lang, lesson.slug, staticDir),
    ORDER_TOTAL: `${esc(U.lesson)} ${lesson.order}/${list.length}`,
    PROGRESS_BAR: progressBar(U, list.length),
    PROGRESS_BAR_SM: progressBar(U, list.length, ' gz-progress--sm'),
    PROGRESS_TEXT: progressText(U, list.length),
    DATA_JSON: dataJson(k, lesson, lang),
  };
  return fill(readTemplate('lesson.html'), slots, lang);
}

function renderHome(k, lang, staticDir = STATIC) {
  const U = UI[lang];
  const lessons = sortedLessons(k);
  const total = lessons.length;
  const mins = lessons.reduce((n, l) => n + minutes(l, lang), 0);
  const stages = new Set(lessons.map((l) => l.stage)).size;
  const first = lessons[0];
  const eyebrow = SUBJECTS.filter((s) => lessons.some((l) => l.subject === s))
    .map((s) => `<span class="gz-badge gz-badge--${BADGE_CLASS[s]}">${esc(U.subject[s])}</span>`).join('');
  const art = lessons.slice(0, 4).map((l) => artImg(l.slug, staticDir, 'hero__art')).join('');
  const learn = [1, 2, 5, 7, 12, 14].map((o) => lessons.find((l) => l.order === o)).filter(Boolean)
    .map((l) => `<li>${CHECK}<span>${inline(txt(l.core[0], lang), lang, k).replace(/<[^>]+>/g, '')}</span></li>`).join('');
  const slots = {
    LANG: lang,
    CANONICAL: SITE + homeUrl(lang),
    ALT_LINKS: altLinks('/', '/en/'),
    HOME_HREF: homeUrl(lang),
    LANG_SWITCH: langSwitch(lang, homeUrl(otherLang(lang))),
    SOUND_TOGGLE: soundToggle(lang),
    EYEBROW: eyebrow,
    STATS: `<li>${total} ${esc(U.lessons)}</li><li>${stages} ${esc(U.stages)}</li><li>≈ ${mins} ${esc(U.min)}</li>`,
    CTA_HREF: lessonUrl(first.slug, lang),
    CTA_REVIEW: esc(U.review),
    HERO_ART: art ? `<div class="course-hero__art" aria-hidden="true">${art}</div>` : '',
    PROGRESS_BAR: progressBar(U, total),
    PROGRESS_TEXT: progressText(U, total),
    LEARN: learn,
    SUMMARY: `${total} ${esc(U.lessons)} · ${stages} ${esc(U.stages)} · ≈ ${mins} ${esc(U.min)}`,
    CURRICULUM: curriculumHtml(k, lang, undefined, staticDir),
  };
  return fill(readTemplate('home.html'), slots, lang);
}

// Returns [relativePath, html] for every page; nothing is written here.
function renderPages(k, staticDir = STATIC) {
  const pages = [];
  for (const lang of LANGS) {
    pages.push([lang === 'vi' ? 'index.html' : 'en/index.html', renderHome(k, lang, staticDir)]);
    for (const l of sortedLessons(k)) {
      pages.push([lang === 'vi' ? `bai/${l.slug}/index.html` : `en/lesson/${l.slug}/index.html`, renderLesson(k, l, lang, staticDir)]);
    }
  }
  return pages;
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

function writePages(k, out, staticDir = STATIC) {
  const pages = renderPages(k, staticDir);
  for (const [rel, html] of pages) {
    const file = path.join(out, rel);
    fs.mkdirSync(path.dirname(file), { recursive: true });
    fs.writeFileSync(file, html);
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
  const k = sampleKnowledge();
  const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'knowledge-render-'));
  try {
    const n = writePages(k, tmp);
    const need = (cond, msg) => { if (!cond) throw new Error('assertion failed: ' + msg); };
    const read = (rel) => fs.readFileSync(path.join(tmp, rel), 'utf8');
    const files = ['index.html', 'en/index.html', 'bai/bai-a/index.html', 'en/lesson/bai-a/index.html',
      'bai/bai-b/index.html', 'en/lesson/bai-b/index.html'];
    for (const f of files) need(fs.existsSync(path.join(tmp, f)), `file exists ${f}`);
    need(n === 6, `page count 6, got ${n}`);
    const vi = read('bai/bai-a/index.html');
    const en = read('en/lesson/bai-a/index.html');
    need(vi.includes('<html lang="vi">') && en.includes('<html lang="en">'), 'html lang');
    for (const [html, lang] of [[vi, 'vi'], [en, 'en']]) {
      need(html.includes(`<link rel="canonical" href="${SITE}${lessonUrl('bai-a', lang)}">`), `canonical ${lang}`);
      need(html.includes(`hreflang="vi" href="${SITE}/bai/bai-a/"`), `hreflang vi ${lang}`);
      need(html.includes(`hreflang="en" href="${SITE}/en/lesson/bai-a/"`), `hreflang en ${lang}`);
      need(html.includes(`hreflang="x-default" href="${SITE}/bai/bai-a/"`), `hreflang x-default ${lang}`);
      need(!/\{\{/.test(html), `no unreplaced placeholder ${lang}`);
      need(html.includes(esc(UI[lang].coauthor)), `co-author line in footer ${lang}`);
      need(html.includes(`>${esc(UI[lang].footer)}</p>`), `footer text ${lang}`);
    }
    need(vi.includes('&lt;script&gt;x&lt;/script&gt;') && !vi.includes('<script>x</script>'), 'escaping of <');
    need(vi.includes('2,44 × 10⁻⁸ Ω·m') && vi.includes('1 × 10⁻¹⁰ m'), 'vi formatted quantities');
    need(en.includes('2.44 × 10⁻⁸ Ω·m') && en.includes('1 × 10⁻¹⁰ m'), 'en formatted quantities');
    need(vi.includes('Vật lý 7, 9 · Hóa học 10'), 'vi source label');
    need(en.includes('Physics 7, 9 · Chemistry 10'), 'en source label');
    need(vi.includes('class="mnemonic gz-card"') && !en.includes('class="mnemonic'), 'mnemonic only in vi');
    need(!en.includes('Khi Nào'), 'mnemonic phrase absent in en');
    need(vi.includes('href="/bai/bai-b/"') && !vi.includes('href="/en/lesson/bai-b/"'), 'vi lesson link');
    need(en.includes('href="/en/lesson/bai-b/"'), 'en lesson link');
    need(vi.includes('rel="next"') && !vi.includes('rel="prev"'), 'prev/next on first lesson');
    need(vi.includes('id="mark-done"') && vi.includes('id="curriculum-dialog"') && vi.includes('aria-current="page"') && vi.includes('Bài 1/2'), 'player markup');
    need(vi.includes('href="#tu-kiem-tra"') && en.includes('>3D view<'), 'in-this-lesson links');
    need(vi.includes('Giai đoạn 1</span>') && !vi.includes('<span>Vật lý</span></li>'), 'short breadcrumb');
    need(minutes(k.lessons[0], 'vi') === 3, 'minutes floor');
    const words = (n) => ({ vi: Array(n).fill('từ').join(' '), en: Array(n).fill('word').join(' ') });
    need(minutes({ ...k.lessons[0], lead: words(1800) }, 'en') === 12, 'minutes: 1800 words is 10 + 2');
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
    need(pageB.includes('rel="prev"') && pageB.includes('rel="next" href="/"') && pageB.includes('Hoàn thành khoá học'), 'prev and finish link on last lesson');
    const home = read('index.html');
    need(home.includes('href="/bai/bai-a/"') && home.includes('href="/bai/bai-b/"'), 'home links both lessons');
    need(home.includes('id="course-cta"') && home.includes('href="/bai/bai-a/"') && home.includes('2 bài · 1 giai đoạn · ≈ 6 phút'), 'home cta and summary');
    need(home.includes('id="noi-dung"') && home.includes('data-slug="bai-b"') && home.includes('Ý một.') && home.includes('Ý B.'), 'home curriculum and learn list');
    need(home.includes('aria-valuemax="2"'), 'home progress bar');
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
      const home2 = r2('index.html');
      need(home2.split('class="curriculum__thumb"').length - 1 === 1 && home2.split('class="hero__art"').length - 1 === 1, 'home thumb and hero image once');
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
  fs.copyFileSync(args.in, path.join(args.out, 'knowledge.json'));
  writeModelsIndex(args.out);
  const n = writePages(k, args.out);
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
