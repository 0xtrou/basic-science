// Course progress kept in localStorage ("kn-progress-v2"); every link works without it.
const KEY = 'kn-progress-v2';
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
  }, { rootMargin: '-16px 0px -65% 0px' });
  for (const id of new Set(tocLinks.map((a) => a.getAttribute('href').slice(1)))) { const el = document.getElementById(id); if (el) spy.observe(el); }
}
render();

const vi = document.documentElement.lang === 'vi';
const tr = (en, vn) => vi ? vn : en;
function studyTime() {
  try { return Number(localStorage.getItem('kn-study-ms-v2')) || 0; } catch { return 0; }
}
if (slug) {
  let since = document.hidden ? null : performance.now();
  function record() {
    const now = performance.now();
    if (since !== null) {
      try { localStorage.setItem('kn-study-ms-v2', studyTime() + now - since); } catch {}
    }
    since = document.hidden ? null : now;
  }
  document.addEventListener('visibilitychange', record);
  window.addEventListener('pagehide', () => { record(); since = null; });
  window.addEventListener('pageshow', () => { if (!document.hidden) since = performance.now(); });
}
const results = {};
try { Object.assign(results, JSON.parse(localStorage.getItem('kn-quiz-v2'))); } catch {}
const library = $$('.experiments a');
if (library.length) {
  const done = library.filter(a => state.done.includes(a.dataset.id)).length;
  const correct = library.filter(a => results[a.dataset.id] === true).length;
  $('#completed').textContent = done + ' / ' + library.length + tr(' lessons',' bài');
  $('.overview progress').value = done;
  $('#study-time').textContent = Math.floor(studyTime()/60000) + tr(' min in lessons',' phút trong bài học');
  $('#score').textContent = correct + tr(' correct predictions',' dự đoán đúng');
  const pending = library.filter(a => !state.done.includes(a.dataset.id));
  const last = library.find(a => a.dataset.id === state.last);
  const next = pending.find(a => a === last) || pending.find(a => a.dataset.courseKey === last?.dataset.courseKey) || pending[0] || library[0];
  const card = $('.next-up');
  card.hidden = false;
  card.append(...next.cloneNode(true).childNodes);
  const start = document.createElement('a');
  start.className = 'gz-button gz-button--primary gz-button--lg';
  start.href = next.pathname;
  start.textContent = !pending.length ? tr('Review','Ôn tập') : last ? tr('Continue learning','Học tiếp') : tr('Start learning','Bắt đầu học');
  $('#hero-cta').before(start);
  const review = library.filter(a => results[a.dataset.id] === false);
  const fresh = library.filter(a => results[a.dataset.id] == null);
  for (const item of review.length ? review : (fresh.length ? fresh : library).slice(0,3)) {
    const a = item.cloneNode(true);
    a.hash = 'tu-kiem-tra';
    a.querySelector('small').textContent = review.length ? tr('Try again','Thử lại') : 'Quiz';
    $('.review').append(a);
  }
}
for (const prediction of $$('.prediction')) {
  const chapter = prediction.closest('.stage-quiz');
  if (chapter) chapter.hidden = false;
  prediction.hidden = false;
  for (const button of prediction.querySelectorAll('button')) button.onclick = () => {
    const right = button.value === prediction.dataset.answer;
    results[prediction.dataset.quiz] = right;
    prediction.dataset.correct = right;
    if (chapter) chapter.querySelector('summary span').textContent = chapter.querySelectorAll('[data-correct=true]').length + ' / ' + chapter.querySelectorAll('.prediction').length;
    try { localStorage.setItem('kn-quiz-v2', JSON.stringify(results)); } catch {}
    prediction.querySelector('output').textContent = right ? tr('Correct · 1/1','Đúng · 1/1') :
      tr('0/1 · Review the key ideas and try again.','0/1 · Xem lại ý chính rồi thử lại.');
    for (const b of prediction.querySelectorAll('button')) b.setAttribute('aria-pressed',String(b === button));
  };
}
const modes = $('.modes');
if (modes) {
  const lesson = $('.lesson');
  const focus = $('.focus-mode');
  modes.hidden = false;
  focus.onclick = () => {
    const active = $('.course-layout').classList.toggle('focused');
    focus.textContent = active ? tr('Contents','Mục lục') : tr('Focus','Ẩn mục lục');
    focus.setAttribute('aria-pressed', String(active));
  };
  function select(mode) {
    lesson.dataset.mode = mode;
    for (const b of $$('.modes [data-mode]')) b.setAttribute('aria-pressed',String(b.dataset.mode === mode));
  }
  for (const b of $$('.modes [data-mode]')) b.onclick = () => {
    select(b.dataset.mode);
    const hash = { learn: '#y-chinh', experiment: '#stage', quiz: '#tu-kiem-tra' }[b.dataset.mode];
    history.replaceState(null, '', hash);
    const target = $(hash);
    target.scrollIntoView({block:'start'});
  };
  function followHash() {
    const hash = location.hash;
    select(hash === '#stage' ? 'experiment' : hash === '#tu-kiem-tra' ? 'quiz' : 'learn');
    if (hash) document.getElementById(hash.slice(1))?.scrollIntoView();
  }
  window.addEventListener('hashchange',followHash);
  for (const a of tocLinks) a.addEventListener('click', () => {
    if (a.hash === location.hash) followHash();
  });
  followHash();
}
