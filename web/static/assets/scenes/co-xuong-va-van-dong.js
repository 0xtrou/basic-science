import { graph } from '../js/diagram.js';

export const evaluate = (m) => (m * 9.8 * 35) / 4;
export const key = [
  "Cẳng tay trắng nằm ngang, quả tạ cam ở bàn tay. Bắp tay hồng bám sát khuỷu, càng nặng càng căng phồng.",
  "The white forearm is level with the amber weight in the hand. The pink biceps attaches next to the elbow and bulges as the load grows.",
];
const draw = (k, { x, y, u, v }) => {
  const e = [-1.7, -0.9, 0], hand = [1.8, -0.9, 0];
  k.line(e, hand, k.white, 0.11);
  k.line(e, [-1.7, 2, 0], k.white, 0.12);
  k.ball(e, 0.2, k.cyan);
  for (let i = 0; i < 12; i++) { const t = i / 12, q = (i + 1) / 12, X = (s) => [-1.3 - 0.2 * s, -0.8 + 2.5 * s, 0.1]; k.line(X(t), X(q), k.pink, 0.05 + (0.1 + 0.18 * v) * Math.sin(Math.PI * (t + 1 / 24))); }
  if (x) k.ball([1.8, -0.9 - 0.12 * Math.cbrt(x), 0], 0.21 * Math.cbrt(x), k.amber);
};
export const mount = (ctx) => graph(ctx, [0, 20, 5, 0.5], evaluate, { key, draw });
