import { keys } from './selene-keys.js';
import { bench } from './selene.js';
// Render on input only. Integer quantum numbers and partition counts are discrete.
// view (optional): { key: [vi, en], draw(kit, { x, y, u, v }) } keeps a lesson's 3D model in its own scene file.
export function graph(ctx, [min, max, value, step], evaluate, view) {
  const canvas = document.createElement('canvas');
  canvas.width = 800;
  canvas.height = 600;
  const g = canvas.getContext('2d');
  canvas.className = 'selene-chart';
  canvas.setAttribute('role', 'img');
  canvas.setAttribute('aria-label', ctx.t('result') + ' / ' + ctx.t('first'));
  ctx.canvas.closest('.stage').querySelector('.lab').append(canvas);
  const id = ctx.canvas.dataset.scene,
    vi = ctx.lang === 'vi';
  const caption = ctx.canvas.closest('.stage').querySelector('figcaption');
  const original = [...caption.childNodes];
  const key = document.createElement('p');
  key.textContent =
    (view?.key ?? keys[id] ?? ['Màu cam đánh dấu lựa chọn hiện tại.', 'Amber marks the current selection.'])[vi ? 0 : 1] + (vi ? ' Hình minh họa không theo tỉ lệ.' : ' Schematic, not to scale.');
  if (ctx.alternate) caption.replaceChildren(key);
  else caption.prepend(key);
  const alt = ctx.canvas.getAttribute('aria-label');
  ctx.canvas.setAttribute('aria-label', key.textContent);
  let phase = 0,
    sample,
    secondary = 0;
  const tide =
    id === 'thuy-trieu-va-dong-bien' ? ctx.ui.readout(vi ? 'Tổng triều (m)' : 'Combined tide (m)') : null;

  const moving = ['he-mat-troi', 'nang-luong', 'quang-dien-va-photon', 'dong-dien-va-dien-tro'].includes(
    ctx.canvas.dataset.scene,
  );
  const output = ctx.ui.readout(ctx.t('result'));
  const fmt = new Intl.NumberFormat(ctx.lang, { maximumSignificantDigits: 5 }).format;
  const discrete = ['n', 'ℓ', 'Z', 'e⁻', 'm'].includes(ctx.t('first'));
  const count = discrete ? max - min : 400;
  const values = Array.from({ length: count + 1 }, (_, i) => evaluate(min + ((max - min) * i) / count));
  const low = Math.min(...values),
    high = Math.max(...values);
  const draw = bench(ctx, {values, low, high, discrete, draw: view?.draw});
  const X = (x) => 115 + (625 * (x - min)) / (max - min);
  const Y = (y) => (high === low ? 265 : 445 - (360 * (y - low)) / (high - low));
  function dot(x, y, r) {
    g.beginPath();
    g.arc(x, y, r, 0, 2 * Math.PI);
    g.fill();
  }
  let control;
  function refresh() {
    if (!control) return;
    const x = control.input.valueAsNumber;
    const y = evaluate(x);
    const color = (key) => '#' + new ctx.THREE.Color(ctx.palette[key]).getHexString();
    g.fillStyle = color('panel');
    g.fillRect(0, 0, 800, 600);
    g.fillStyle = color('text');
    g.font = 'bold 26px sans-serif';
    g.textAlign = 'center';
    g.fillText(ctx.t('result') + ' ↑     ·     ' + ctx.t('first') + ' →', 400, 48);
    g.font = '21px sans-serif';
    g.strokeStyle = color('muted');
    g.lineWidth = 1;
    for (let i = 0; i <= 4; i++) {
      const a = 115 + (625 * i) / 4,
        b = 445 - 90 * i;
      g.beginPath();
      g.moveTo(a, 85);
      g.lineTo(a, 445);
      g.moveTo(115, b);
      g.lineTo(740, b);
      g.stroke();
      g.textAlign = 'right';
      g.fillText(fmt(low + ((high - low) * i) / 4), 103, b + 7, 98);
      const tick = min + ((max - min) * i) / 4;
      g.textAlign = 'center';
      if (!discrete || Number.isInteger(tick)) g.fillText(fmt(tick), a, 480);
    }
    g.fillStyle = g.strokeStyle = color('primary');
    g.lineWidth = 6;
    g.beginPath();
    values.forEach((v, i) => {
      const a = 115 + (625 * i) / count;
      if (discrete) dot(a, Y(v), 7);
      else g.lineTo(a, Y(v));
    });
    if (!discrete) g.stroke();
    dot(X(x), Y(y), 15);
    g.fillStyle = color('text');
    dot(X(x), Y(y), 9);
    const shownY = id === 'chat-ban-dan-va-chip' && secondary
      ? (secondary === 1 ? 16 * x : 8 * (1 - x))
      : y;
    const answer = fmt(Math.abs(shownY) < 1e-12 ? 0 : shownY);
    g.font = 'bold 40px sans-serif';
    g.fillText(answer, 400, 552, 730);
    output.set(answer);
    tide?.set(fmt(y + secondary * Math.cos((Math.PI * x) / 6)));
    sample = [x, y, (x - min) / (max - min), high === low ? 0 : (y - low) / (high - low)];
    draw(...sample, phase, secondary);
    ctx.requestRender();
  }
  control = ctx.ui.slider({ label: ctx.t('first'), min, max, value, step, onInput: refresh });
  const extras = {
    'may-tinh-luong-tu': ['φ (°)', 360, 1],
    'thuy-trieu-va-dong-bien': [vi ? 'Biên độ S₂ (m)' : 'S₂ amplitude (m)', 0.4, 0.01],
    'quang-dien-va-photon': [vi ? 'Thế hãm (V)' : 'Retarding voltage (V)', 2.5, 0.01],
    'bat-dinh-do': [vi ? 'Độ lệch chung (m)' : 'Common offset (m)', 3, 0.1],
  };
  if (id === 'chat-ban-dan-va-chip')
    ctx.ui.buttons({
      label: vi ? 'Hạt tải' : 'Carriers',
      value: 0,
      options: [
        { value: 0, text: vi ? 'Cả hai' : 'Both' },
        { value: 1, text: 'e⁻' },
        { value: 2, text: 'h⁺' },
      ],
      onChange(n) {
        secondary = n;
        refresh();
      },
    });
  if (extras[id]) {
    const [label, max, step] = extras[id];
    ctx.ui.slider({
      label,
      min: 0,
      max,
      value: 0,
      step,
      onInput(n) {
        secondary = n;
        refresh();
      },
    });
  }
  refresh();
  return {
    static: !moving,
    refresh,
    reset() {
      phase = 0;
      refresh();
    },
    update(dt) {
      if (!dt || !moving) return;
      phase += dt * (ctx.canvas.dataset.scene === 'he-mat-troi' ? 2 / sample[1] : 1);
      draw(...sample, phase, secondary);
    },
    dispose() {
      canvas.remove();
      caption.replaceChildren(...original);
      ctx.canvas.setAttribute('aria-label', alt);
    },
  };
}
