import './course.js';
import { sound } from './sound.js';

// Enable :active button press states on iOS Safari (transitions-dev/39-button-press-and-hover).
document.addEventListener('touchstart', () => {}, { passive: true });

const toggle = document.getElementById('sound-toggle');
if (toggle) {
  const syncSound = (on) => {
    toggle.setAttribute('aria-pressed', String(on));
    const swap = toggle.querySelector('.t-icon-swap');
    if (swap) swap.dataset.state = on ? 'a' : 'b';
  };
  syncSound(sound.enabled);
  toggle.addEventListener('click', () => {
    if (sound.toggle()) sound.press();
  });
  sound.onChange(syncSound);
}

const PRESS_SELECTOR = '.gz-button, .gz-toggle, .gz-accordion__trigger, a.gz-card--interactive';

function pressTarget(target) {
  if (!(target instanceof Element)) return null;
  const el = target.closest(PRESS_SELECTOR);
  return el && el.id !== 'sound-toggle' && !el.disabled ? el : null;
}

document.addEventListener('pointerdown', (e) => {
  if (e.button === 0 && pressTarget(e.target)) sound.press();
});

document.addEventListener('keydown', (e) => {
  if ((e.key === 'Enter' || e.key === ' ') && pressTarget(e.target)) sound.press();
});

let lastTick = 0;
document.addEventListener('input', (e) => {
  const t = e.target;
  if (!(t instanceof HTMLInputElement) || !t.classList.contains('kn-range')) return;
  const now = performance.now();
  if (now - lastTick >= 45) {
    lastTick = now;
    sound.tick();
  }
});

const finder = document.querySelector('.finder');
if (finder) {
  const normalize = value => value.toLowerCase().normalize('NFD').replace(/\p{M}/gu, '').replaceAll('đ', 'd').trim();
  const input = finder.querySelector('input');
  const results = finder.querySelector('div');
  const items = Array.from(results.children, link => [link, normalize(link.textContent)]);
  input.addEventListener('input', () => {
    const query = normalize(input.value);
    let count = 0;
    for (const [link, title] of items) {
      link.hidden = !title.includes(query);
      if (!link.hidden) count++;
    }
    results.hidden = !query;
    finder.querySelector('p').textContent = query ? count + (document.documentElement.lang === 'vi' ? ' bài học' : ' lessons') : '';
  });
  finder.hidden = false;
}

// 06-modal open/close helper for native <dialog>
function animateModalOpen(dialog) {
  dialog.classList.remove('is-closing');
  dialog.showModal();
  requestAnimationFrame(() => dialog.classList.add('is-open'));
}
function animateModalClose(dialog) {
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

const EXPAND_SVG = '<svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M15 3h6v6M9 21H3v-6M21 3l-7 7M3 21l7-7"/></svg>';
const CLOSE_SVG = '<svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M18 6 6 18M6 6l12 12"/></svg>';

const playground = document.querySelector('#stage');
if (playground) {
  const vi = document.documentElement.lang === 'vi';
  const expandBtn = document.createElement('button');
  expandBtn.type = 'button';
  expandBtn.className = 'expand-lab gz-button gz-button--outline gz-button--sm';
  const modal = document.createElement('dialog');
  modal.className = 'play-dialog t-modal';
  modal.setAttribute('aria-label', document.querySelector('h1').textContent);
  document.body.append(modal);
  const anchor = document.createComment('playground');
  playground.before(anchor);
  playground.prepend(expandBtn);
  const label = () => {
    expandBtn.innerHTML = modal.open
      ? `${CLOSE_SVG}<span>${vi ? 'Đóng' : 'Close'}</span>`
      : `${EXPAND_SVG}<span>${vi ? 'Mở rộng mô phỏng' : 'Expand simulation'}</span>`;
  };
  label();
  expandBtn.onclick = () => {
    if (modal.open) return animateModalClose(modal);
    modal.append(playground);
    animateModalOpen(modal);
    label();
    expandBtn.focus();
  };
  modal.addEventListener('cancel', (e) => {
    e.preventDefault();
    animateModalClose(modal);
  });
  modal.addEventListener('click', (e) => {
    if (e.target === modal) animateModalClose(modal);
  });
  modal.onclose = () => {
    modal.classList.remove('is-open', 'is-closing');
    anchor.after(playground);
    label();
    expandBtn.focus();
  };
}

const scope = document.querySelector('.scope');
if (scope) {
  const slider = scope.querySelector('input');
  const draw = () => {
    const hz = slider.valueAsNumber;
    slider.style.setProperty('--fill', (hz - slider.min) / (slider.max - slider.min) * 100 + '%');
    scope.querySelector('output').value = hz + ' Hz';
    scope.querySelector('polyline').setAttribute('points', Array.from({ length: 401 },
      (_, x) => [x, (90 - 65 * Math.sin(2 * Math.PI * hz * x / 400)).toFixed(2)].join(',')).join(' '));
  };
  slider.addEventListener('input', draw);
  draw();
  scope.hidden = false;
}
