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
