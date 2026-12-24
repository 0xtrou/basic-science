import { graph } from '../js/diagram.js';

export const evaluate = (l) => 299792.458 / l;
export const key = [
  'Dải màu chạy từ tím 380 nm tới đỏ 760 nm. Hai sóng vuông góc là điện trường và từ trường, vẽ dài gấp hàng chục nghìn lần. Màu dải chỉ gần đúng.',
  'The strip runs from violet at 380 nm to red at 760 nm. The two perpendicular waves are the electric and magnetic fields, magnified tens of thousands of times. Strip colours are approximate.',
];
const draw = (k, { x, y, u, v }) => {
  const hue = [0x7b2cff, 0x3b4dff, 0x1f9bff, 0x18d8c8, 0x35d04a, 0xa8e022, 0xffe11f, 0xffa61f, 0xff5a1f, 0xff2a1f, 0xd01a1a, 0x8f1010];
  hue.forEach((c, i) => k.box([-2.5 + (i + 0.5) * 5 / 12, -1.4, 0], [5 / 12, 0.4, 0.4], c));
  k.ball([-2.5 + 5 * u, -1.05, 0], 0.12, k.white);
  const color = hue[Math.min(11, Math.floor(u * 12))], wave = (t) => Math.sin(10 * Math.PI * t * 380 / x);
  k.line([-2.5, 0.7, 0], [2.5, 0.7, 0], k.white, 0.01);
  k.path((t) => [-2.5 + 5 * t, 0.7 + 0.9 * wave(t), 0], color, 0.04, 160);
  k.path((t) => [-2.5 + 5 * t, 0.7, 0.9 * wave(t)], k.blue, 0.02, 160);
};
export const mount = (ctx) => graph(ctx, [380, 760, 500, 5], evaluate, { key, draw });
