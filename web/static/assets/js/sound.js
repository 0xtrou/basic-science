// Web Audio blips, no files. The AudioContext is created on the first play after a user gesture.
const KEY = 'kn-sound';
const listeners = new Set();
let override = null; // in-memory choice, used when localStorage is unavailable

function stored() {
  try {
    return localStorage.getItem(KEY);
  } catch {
    return null;
  }
}

function reducedMotion() {
  try {
    return !!window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  } catch {
    return false;
  }
}

let ctx = null;
function audioContext() {
  const Ctor = window.AudioContext || window.webkitAudioContext;
  if (!Ctor) return null;
  if (!ctx) ctx = new Ctor();
  if (ctx.state === 'suspended') ctx.resume().catch(() => {});
  return ctx;
}

function canPlay() {
  if (!sound.enabled) return false;
  if (navigator.userActivation && !navigator.userActivation.hasBeenActive) return false;
  return true;
}

function blip(type, f0, f1, dur, peak, startOffset = 0) {
  if (!canPlay()) return;
  const c = audioContext();
  if (!c) return;
  const t0 = c.currentTime + startOffset;
  const osc = c.createOscillator();
  const gain = c.createGain();
  osc.type = type;
  osc.frequency.setValueAtTime(f0, t0);
  osc.frequency.exponentialRampToValueAtTime(f1, t0 + dur);
  gain.gain.setValueAtTime(0.0001, t0);
  gain.gain.linearRampToValueAtTime(peak, t0 + 0.005);
  gain.gain.exponentialRampToValueAtTime(0.0001, t0 + dur);
  osc.connect(gain);
  gain.connect(c.destination);
  osc.start(t0);
  osc.stop(t0 + dur + 0.02);
}

function safe(fn) {
  return () => {
    try {
      fn();
    } catch {
      // sound must never break a page
    }
  };
}

export const sound = {
  get enabled() {
    if (override !== null) return override;
    const s = stored();
    if (s === 'on') return true;
    if (s === 'off') return false;
    return !reducedMotion();
  },
  setEnabled(on) {
    override = !!on;
    try {
      localStorage.setItem(KEY, on ? 'on' : 'off');
    } catch {
      // private mode: the choice stays in memory
    }
    for (const cb of listeners) cb(override);
  },
  toggle() {
    const next = !sound.enabled;
    sound.setEnabled(next);
    return next;
  },
  onChange(cb) {
    listeners.add(cb);
    return () => listeners.delete(cb);
  },
  press: safe(() => blip('sine', 240, 120, 0.07, 0.16)),
  tick: safe(() => blip('triangle', 1800, 1800, 0.028, 0.05)),
  success: safe(() => {
    blip('sine', 523, 523, 0.12, 0.12);
    blip('sine', 784, 784, 0.16, 0.12, 0.09);
  }),
};
