// Course progress kept in localStorage ("kn-progress"); every link works without it.
const KEY = 'kn-progress';
const $ = (s) => document.querySelector(s);
const $$ = (s) => [...document.querySelectorAll(s)];
const rows = $$('a[data-slug]');
const slugs = [...new Set(rows.map((a) => a.dataset.slug))]; // the course this page shows (lesson and course pages)
const total = slugs.length;
// slugs a progress element counts: its own course card on the academy home, else this page's course
const scopeOf = (el) => el.closest('[data-course]')?.dataset.slugs.split(' ') ?? slugs;

function read() {
  try {
    const p = JSON.parse(localStorage.getItem(KEY));
    const done = Array.isArray(p?.done) ? [...new Set(p.done.filter((s) => typeof s === 'string'))] : [];
    return { done, last: typeof p?.last === 'string' ? p.last : null };
  } catch { return { done: [], last: null }; }
}
const state = read(); // keeps slugs of other courses, so saving here never drops their progress
const save = () => { try { localStorage.setItem(KEY, JSON.stringify(state)); } catch { /* private mode: progress lasts for this page only */ } };
const fmt = (tpl, vars) => tpl.replace(/\{(\w+)\}/g, (_, k) => vars[k]);
const scene = $('canvas[data-scene]');
const slug = scene?.dataset.scene;
const toggle = $('#mark-done');

function render() {
  for (const a of rows) {
    const d = state.done.includes(a.dataset.slug);
    a.classList.toggle('is-done', d);
    a.querySelector('.curriculum__done').hidden = !d;
  }
  const count = (el) => { const sc = scopeOf(el); return { sc, n: sc.filter((s) => state.done.includes(s)).length }; };
  for (const bar of $$('[role=progressbar]')) {
    const { sc, n } = count(bar);
    bar.setAttribute('aria-valuemax', sc.length);
    bar.setAttribute('aria-valuenow', n);
    bar.dataset.complete = String(n === sc.length);
    bar.querySelector('.gz-progress__fill').style.width = `${(n / sc.length) * 100}%`;
  }
  for (const el of $$('[data-progress-text]')) { const { sc, n } = count(el); el.textContent = fmt(el.dataset.tpl, { n, total: sc.length }); }
  for (const card of $$('[data-course]')) {
    const started = card.dataset.slugs.split(' ').some((s) => state.done.includes(s) || s === state.last);
    const b = card.querySelector('.course-card__cta');
    b.dataset.open ??= b.textContent;
    b.textContent = started ? b.dataset.continue : b.dataset.open;
  }
  if (toggle) {
    const d = state.done.includes(slug);
    toggle.setAttribute('aria-pressed', String(d));
    toggle.dataset.state = d ? 'on' : 'off';
    toggle.textContent = d ? toggle.dataset.on : toggle.dataset.off;
  }
}

const cta = $('#course-cta');
if (cta && total) {
  const mine = state.done.filter((s) => slugs.includes(s));
  const last = slugs.includes(state.last) ? state.last : null;
  if (mine.length || last) $('#course-progress').hidden = false;
  const target = last && !mine.includes(last) ? last : slugs.find((s) => !mine.includes(s));
  if (mine.length === total) {
    cta.textContent = cta.dataset.review;
  } else if (mine.length || last) {
    const row = rows.find((a) => a.dataset.slug === target);
    row.classList.add('is-next');
    row.querySelector('.curriculum__continue').hidden = false;
    cta.href = row.getAttribute('href');
    cta.textContent = fmt(cta.dataset.continue, { n: row.dataset.order, t: row.dataset.title });
  }
}

if (slug) {
  state.last = slug;
  save();
  toggle?.addEventListener('click', () => {
    if (state.done.includes(slug)) state.done = state.done.filter((s) => s !== slug);
    else state.done.push(slug);
    save();
    render();
  });
  $('a[rel=next]')?.addEventListener('click', () => {
    if (!state.done.includes(slug)) state.done.push(slug);
    save();
  });
  const dialog = $('#curriculum-dialog');
  const opener = $('#curriculum-open');
  const closeBtn = dialog?.querySelector('.gz-dialog__close');
  opener?.addEventListener('click', () => { dialog.showModal(); closeBtn.focus(); });
  closeBtn?.addEventListener('click', () => dialog.close());
  dialog?.addEventListener('click', (e) => { if (e.target === dialog || e.target.closest('a')?.getAttribute('href').startsWith('#')) dialog.close(); });
  dialog?.addEventListener('close', () => opener.focus());
}

// "In this lesson" scroll-spy: the section nearest the top of the viewport gets aria-current on its TOC links.
const tocLinks = $$('.lesson-toc a, .curriculum__toc a');
if (tocLinks.length && 'IntersectionObserver' in window) {
  const spy = new IntersectionObserver((entries) => {
    const hit = entries.find((e) => e.isIntersecting);
    if (!hit) return;
    for (const a of tocLinks) a.toggleAttribute('aria-current', a.getAttribute('href') === `#${hit.target.id}`);
    for (const a of tocLinks) if (a.hasAttribute('aria-current')) a.setAttribute('aria-current', 'location');
  }, { rootMargin: '-80px 0px -65% 0px' });
  for (const id of new Set(tocLinks.map((a) => a.getAttribute('href').slice(1)))) { const el = document.getElementById(id); if (el) spy.observe(el); }
}
render();

// Resolve saved slugs against this language's lesson links.
if (state.last && !state.done.includes(state.last)) {
  const last = $$('.finder a').find(link => link.pathname.split('/').at(-2) === state.last);
  if (last) {
    const resume = document.createElement('a');
    resume.className = 'gz-button gz-button--outline gz-button--lg';
    resume.href = last.pathname;
    resume.textContent = (document.documentElement.lang === 'vi' ? 'Học tiếp · ' : 'Resume · ') + last.textContent;
    $('#hero-cta').after(resume);
  }
}
