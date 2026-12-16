// Course progress kept in localStorage ("kn-progress"); every link works without it.
const KEY = 'kn-progress';
const $ = (s) => document.querySelector(s);
const $$ = (s) => [...document.querySelectorAll(s)];
const rows = $$('a.curriculum__row[data-slug]');
const slugs = [...new Set(rows.map((a) => a.dataset.slug))];
const total = slugs.length;

function read() {
  try {
    const p = JSON.parse(localStorage.getItem(KEY));
    const done = Array.isArray(p?.done) ? [...new Set(p.done.filter((s) => slugs.includes(s)))] : [];
    return { done, last: slugs.includes(p?.last) ? p.last : null };
  } catch { return { done: [], last: null }; }
}
const state = read();
const save = () => { try { localStorage.setItem(KEY, JSON.stringify(state)); } catch { /* private mode: progress lasts for this page only */ } };
const fmt = (tpl, vars) => tpl.replace(/\{(\w+)\}/g, (_, k) => vars[k]);
const scene = $('canvas[data-scene]');
const slug = scene?.dataset.scene;
const toggle = $('#mark-done');

function render() {
  const n = state.done.length;
  for (const a of rows) {
    const d = state.done.includes(a.dataset.slug);
    a.classList.toggle('is-done', d);
    a.querySelector('.curriculum__done').hidden = !d;
  }
  for (const bar of $$('[role=progressbar]')) {
    bar.setAttribute('aria-valuemax', total);
    bar.setAttribute('aria-valuenow', n);
    bar.dataset.complete = String(n === total);
    bar.querySelector('.gz-progress__fill').style.width = `${(n / total) * 100}%`;
  }
  for (const el of $$('[data-progress-text]')) el.textContent = fmt(el.dataset.tpl, { n, total });
  if (toggle) {
    const d = state.done.includes(slug);
    toggle.setAttribute('aria-pressed', String(d));
    toggle.dataset.state = d ? 'on' : 'off';
    toggle.textContent = d ? toggle.dataset.on : toggle.dataset.off;
  }
}

const cta = $('#course-cta');
if (cta && total) {
  if (state.done.length || state.last) $('#course-progress').hidden = false;
  const target = state.last && !state.done.includes(state.last) ? state.last : slugs.find((s) => !state.done.includes(s));
  if (state.done.length === total) {
    cta.textContent = cta.dataset.review;
  } else if (state.done.length || state.last) {
    const row = rows.find((a) => a.dataset.slug === target);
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
render();
