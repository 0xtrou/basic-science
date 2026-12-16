import './course.js';
import { sound } from './sound.js';

const toggle = document.getElementById('sound-toggle');
if (toggle) {
  toggle.setAttribute('aria-pressed', String(sound.enabled));
  toggle.addEventListener('click', () => {
    if (sound.toggle()) sound.press();
  });
  sound.onChange((on) => toggle.setAttribute('aria-pressed', String(on)));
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

const playground = document.querySelector('#stage');
if (playground) {
  const vi = document.documentElement.lang === 'vi';
  const toggle = document.createElement('button');
  toggle.className = 'expand-lab gz-button gz-button--outline';
  const modal = document.createElement('dialog');
  modal.className = 'play-dialog';
  modal.setAttribute('aria-label', document.querySelector('h1').textContent);
  document.body.append(modal);
  const anchor = document.createComment('playground');
  playground.before(anchor);
  playground.prepend(toggle);
  const label = () => toggle.textContent = modal.open
    ? (vi ? 'Đóng' : 'Close')
    : (vi ? '⛶  Mở rộng mô phỏng' : '⛶  Expand simulation');
  label();
  toggle.onclick = () => {
    if (modal.open) return modal.close();
    modal.append(playground);
    modal.showModal();
    label();
    toggle.focus();
  };
  modal.onclose = () => {
    anchor.after(playground);
    label();
    toggle.focus();
  };
}

const scope = document.querySelector('.scope');
if (scope) {
  const slider = scope.querySelector('input');
  const draw = () => {
    const hz = slider.valueAsNumber;
    slider.style.setProperty("--fill", (hz - slider.min) / (slider.max - slider.min) * 100 + "%");
    scope.querySelector('output').value = hz + ' Hz';
    scope.querySelector('polyline').setAttribute('points', Array.from({ length: 401 },
      (_, x) => [x, (90 - 65 * Math.sin(2 * Math.PI * hz * x / 400)).toFixed(2)].join(',')).join(' '));
  };
  slider.addEventListener('input', draw);
  draw();
  scope.hidden = false;
}
