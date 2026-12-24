import { graph } from '../js/diagram.js';

export const evaluate = (v) => (0.5 * 1.225 * v * v * 120 * 1.5) / 1000;
export const key = [
  "Khối trắng là mặt cắt cánh, các đường xanh là luồng khí bị bẻ xuống sau cánh. Mũi tên cam là lực nâng, mũi tên hồng là khí bị đẩy xuống.",
  "The white shape is the wing section and the cyan lines are air turned downward behind it. Amber is lift, pink the air pushed down.",
];
const draw = (k, { x, y, u, v }) => {
  const c = Math.cos(0.2), s = Math.sin(0.2), at = (t, q) => { const X = -1.1 + 2.2 * t, T = 0.62 * (0.3 * Math.sqrt(t) - 0.13 * t - 0.17 * t * t) * 1.5, Y = 0.14 * Math.sin(Math.PI * t) + q * T; return [X * c + Y * s, -X * s + Y * c]; };
  for (let j = 0; j <= 16; j++) { const q = -1 + j / 8; k.path((t) => [...at(t, q), 0], k.white, 0.03, 24); }
  for (const b of [-1.3, -0.85, -0.45, 0.45, 0.85, 1.3]) k.path((t) => { const X = -2.6 + 5.2 * t, e = Math.exp(-Math.abs(b) / 1.2), bump = 0.35 * e * Math.exp(-(((X + 0.3) / 1.1) ** 2)), down = (0.5 * e) / (1 + Math.exp(-2.2 * (X - 0.4))); return [X, b + bump - down, 0]; }, k.cyan, 0.02, 48);
  if (y > 0) { const L = (1.7 * y) / 1102.5; k.line([-0.4, 0.25, 0.3], [-0.4, 0.25 + L, 0.3], k.amber, 0.06); k.ball([-0.4, 0.25 + L, 0.3], 0.12, k.amber);
    k.line([1.8, -0.4, 0.3], [1.95, -0.4 - 0.8 * L, 0.3], k.pink, 0.05); k.ball([1.95, -0.4 - 0.8 * L, 0.3], 0.1, k.pink); }
};
export const mount = (ctx) => graph(ctx, [0, 100, 70, 1], evaluate, { key, draw });
