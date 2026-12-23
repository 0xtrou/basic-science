// Course progress kept in localStorage ("kn-progress-v2"); every link works without it.
const KEY = 'kn-progress-v2';
const $ = (s) => document.querySelector(s);
const $$ = (s) => [...document.querySelectorAll(s)];
const rows = $$('a[data-slug]');
const slugs = [...new Set(rows.map((a) => a.dataset.slug))];
const total = slugs.length;
const scopeOf = (el) => el.closest('[data-course]')?.dataset.slugs.split(' ') ?? slugs;

function read() {
  try {
    const p = JSON.parse(localStorage.getItem(KEY));
    const done = Array.isArray(p?.done) ? [...new Set(p.done.filter((s) => typeof s === 'string'))] : [];
    return { done, last: typeof p?.last === 'string' ? p.last : null };
  } catch { return { done: [], last: null }; }
}
const state = read();
const save = () => { try { localStorage.setItem(KEY, JSON.stringify(state)); } catch {} };
const fmt = (tpl, vars) => tpl.replace(/\{(\w+)\}/g, (_, k) => vars[k]);
const scene = $('canvas[data-scene]');
const slug = scene?.dataset.scene;
const toggle = $('#mark-done');
const CHECK_SVG = '<span class="t-success-check" data-state="out" aria-hidden="true"><svg viewBox="0 0 20 20" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M4 10.5l4 4 8-8.5"/></svg></span>';

function triggerCheck(container) {
  const el = container?.querySelector('.t-success-check');
  if (!el) return;
  el.setAttribute('data-state', 'out');
  void el.offsetWidth;
  el.setAttribute('data-state', 'in');
}

// 16-tabs-sliding helper: measures active tab and tweens the shared pill
function initSlidingTabs(bar, isActive) {
  if (!bar) return null;
  const pill = bar.querySelector('.t-tabs-pill');
  const tabs = [...bar.querySelectorAll('.t-tab')];
  if (!pill || !tabs.length) return null;
  const moveTo = (tab, animate) => {
    if (!tab) return;
    if (!animate || matchMedia('(prefers-reduced-motion: reduce)').matches) {
      const prev = pill.style.transition;
      pill.style.transition = 'none';
      pill.style.transform = `translateX(${tab.offsetLeft}px)`;
      pill.style.width = `${tab.offsetWidth}px`;
      void pill.offsetWidth;
      pill.style.transition = prev;
    } else {
      pill.style.transform = `translateX(${tab.offsetLeft}px)`;
      pill.style.width = `${tab.offsetWidth}px`;
    }
  };
  const active = () => tabs.find(isActive) || tabs[0];
  requestAnimationFrame(() => moveTo(active(), false));
  window.addEventListener('resize', () => moveTo(active(), false));
  return { moveTo, active };
}

function render(animateDone = false) {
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
    const lbl = b.querySelector('.course-card__cta-label') || b;
    b.dataset.open ??= lbl.textContent;
    lbl.textContent = started ? b.dataset.continue : b.dataset.open;
  }
  if (toggle) {
    const d = state.done.includes(slug);
    toggle.setAttribute('aria-pressed', String(d));
    toggle.dataset.state = d ? 'on' : 'off';
    if (d) {
      toggle.innerHTML = `${CHECK_SVG}<span>${toggle.dataset.on}</span>`;
      if (animateDone) triggerCheck(toggle);
      else toggle.querySelector('.t-success-check')?.setAttribute('data-state', 'in');
    } else {
      toggle.textContent = toggle.dataset.off;
    }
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

function openDialog(dialog) {
  dialog.classList.remove('is-closing');
  dialog.showModal();
  requestAnimationFrame(() => dialog.classList.add('is-open'));
}
function closeDialog(dialog) {
  if (!dialog.open) return;
  if (matchMedia('(prefers-reduced-motion: reduce)').matches) {
    dialog.classList.remove('is-open', 'is-closing');
    dialog.close();
    return;
  }
  const ms = parseFloat(getComputedStyle(document.documentElement).getPropertyValue('--modal-close-dur')) || 150;
  dialog.classList.remove('is-open');
  dialog.classList.add('is-closing');
  setTimeout(() => {
    dialog.classList.remove('is-closing');
    if (dialog.open) dialog.close();
  }, ms);
}

if (slug) {
  state.last = slug;
  save();
  toggle?.addEventListener('click', () => {
    const adding = !state.done.includes(slug);
    if (adding) state.done.push(slug);
    else state.done = state.done.filter((s) => s !== slug);
    save();
    render(adding);
  });
  $('a[rel=next]')?.addEventListener('click', () => {
    if (!state.done.includes(slug)) state.done.push(slug);
    save();
  });
  const dialog = $('#curriculum-dialog');
  const opener = $('#curriculum-open');
  const closeBtn = dialog?.querySelector('.gz-dialog__close');
  opener?.addEventListener('click', () => { openDialog(dialog); closeBtn.focus(); });
  closeBtn?.addEventListener('click', () => closeDialog(dialog));
  dialog?.addEventListener('cancel', (e) => { e.preventDefault(); closeDialog(dialog); });
  dialog?.addEventListener('click', (e) => {
    if (e.target === dialog || e.target.closest('a')?.getAttribute('href').startsWith('#')) closeDialog(dialog);
  });
  dialog?.addEventListener('close', () => {
    dialog.classList.remove('is-open', 'is-closing');
    opener.focus();
  });
}

// "In this lesson" scroll-spy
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
  $('#completed').textContent = done + ' / ' + library.length + tr(' lessons', ' bài');
  $('.overview progress').value = done;
  $('#study-time').textContent = Math.floor(studyTime() / 60000) + tr(' min in lessons', ' phút trong bài học');
  $('#score').textContent = correct + tr(' correct predictions', ' dự đoán đúng');
  const pending = library.filter(a => !state.done.includes(a.dataset.id));
  const last = library.find(a => a.dataset.id === state.last);
  const next = pending.find(a => a === last) || pending.find(a => a.dataset.courseKey === last?.dataset.courseKey) || pending[0] || library[0];
  const card = $('.next-up');
  card.hidden = false;
  card.append(...next.cloneNode(true).childNodes);
  const start = document.createElement('a');
  start.className = 'gz-button gz-button--primary gz-button--lg';
  start.href = next.pathname;
  start.textContent = !pending.length ? tr('Review', 'Ôn tập') : last ? tr('Continue learning', 'Học tiếp') : tr('Start learning', 'Bắt đầu học');
  $('#hero-cta').before(start);
  const review = library.filter(a => results[a.dataset.id] === false);
  const fresh = library.filter(a => results[a.dataset.id] == null);
  for (const item of review.length ? review : (fresh.length ? fresh : library).slice(0, 3)) {
    const a = item.cloneNode(true);
    a.hash = 'tu-kiem-tra';
    a.querySelector('small').textContent = review.length ? tr('Try again', 'Thử lại') : 'Quiz';
    $('.review').append(a);
  }

  // Playground subject filter with sliding tabs pill
  const pgToolbar = $('.pg-toolbar');
  const pgBar = $('.pg-tabs');
  if (pgToolbar && pgBar) {
    pgToolbar.hidden = false;
    const pgTabs = [...pgBar.querySelectorAll('.t-tab')];
    const pgCount = $('.pg-count');
    const slider = initSlidingTabs(pgBar, (t) => t.getAttribute('aria-selected') === 'true');
    const applyFilter = (key, animate = true) => {
      let visible = 0;
      for (const a of library) {
        const show = key === 'all' || a.dataset.courseKey === key;
        a.hidden = !show;
        if (show) visible++;
      }
      if (pgCount) pgCount.textContent = visible + tr(' simulations', ' mô phỏng');
      for (const t of pgTabs) t.setAttribute('aria-selected', String(t.dataset.filter === key));
      const activeTab = pgTabs.find((t) => t.dataset.filter === key) || pgTabs[0];
      slider?.moveTo(activeTab, animate);
    };
    for (const tab of pgTabs) {
      tab.addEventListener('click', () => applyFilter(tab.dataset.filter, true));
    }
    const preferred = last?.dataset.courseKey || (pgTabs.find((t) => t.dataset.filter === 'ly') ? 'ly' : pgTabs[0].dataset.filter);
    applyFilter(preferred, false);
  }
}

for (const prediction of $$('.prediction')) {
  const chapter = prediction.closest('.stage-quiz');
  prediction.querySelector('.hero-actions').hidden = false;
  for (const button of prediction.querySelectorAll('button')) button.onclick = () => {
    const right = button.value === prediction.dataset.answer;
    results[prediction.dataset.quiz] = right;
    prediction.dataset.correct = right;
    if (chapter) chapter.querySelector('summary span').textContent = chapter.querySelectorAll('[data-correct=true]').length + ' / ' + chapter.querySelectorAll('.prediction').length;
    try { localStorage.setItem('kn-quiz-v2', JSON.stringify(results)); } catch {}
    const out = prediction.querySelector('output');
    if (right) {
      out.innerHTML = `${CHECK_SVG}<span>${tr('Correct · 1/1', 'Đúng · 1/1')}</span>`;
      triggerCheck(out);
    } else {
      out.textContent = tr('0/1 · Review the key ideas and try again.', '0/1 · Xem lại ý chính rồi thử lại.');
      // 12-error-state-shake replay
      prediction.classList.remove('is-shaking');
      void prediction.offsetWidth;
      prediction.classList.add('is-shaking');
      setTimeout(() => prediction.classList.remove('is-shaking'), 300);
    }
    for (const b of prediction.querySelectorAll('button')) b.setAttribute('aria-pressed', String(b === button));
  };
}

const modes = $('.modes');
if (modes) {
  const lesson = $('.lesson');
  const focus = $('.focus-mode');
  const modesBar = modes.querySelector('.modes__tabs');
  modes.hidden = false;
  const slider = initSlidingTabs(modesBar, (t) => t.getAttribute('aria-pressed') === 'true');
  focus.onclick = () => {
    const active = $('.course-layout').classList.toggle('focused');
    focus.textContent = active ? tr('Contents', 'Mục lục') : tr('Focus', 'Ẩn mục lục');
    focus.setAttribute('aria-pressed', String(active));
  };
  function select(mode, animate = true) {
    lesson.dataset.mode = mode;
    for (const b of $$('.modes [data-mode]')) {
      const on = b.dataset.mode === mode;
      b.setAttribute('aria-pressed', String(on));
      b.setAttribute('aria-selected', String(on));
      if (on) slider?.moveTo(b, animate);
    }
  }
  for (const b of $$('.modes [data-mode]')) b.onclick = () => {
    select(b.dataset.mode, true);
    const hash = { learn: '#y-chinh', experiment: '#stage', quiz: '#tu-kiem-tra' }[b.dataset.mode];
    history.replaceState(null, '', hash);
    const target = $(hash);
    target.scrollIntoView({ block: 'start' });
  };
  function followHash() {
    const hash = location.hash;
    select(hash === '#stage' ? 'experiment' : hash === '#tu-kiem-tra' ? 'quiz' : 'learn', false);
    if (hash) document.getElementById(hash.slice(1))?.scrollIntoView();
  }
  window.addEventListener('hashchange', followHash);
  for (const a of tocLinks) a.addEventListener('click', () => {
    if (a.hash === location.hash) followHash();
  });
  followHash();
}
