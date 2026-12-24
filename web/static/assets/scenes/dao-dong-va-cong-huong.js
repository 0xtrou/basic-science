import { graph } from '../js/diagram.js';

export const evaluate = (r) => 1 / Math.sqrt((1 - r * r) ** 2 + (0.2 * r) ** 2);
export const key = [
  "Ba vị trí của chiếc đu: hai mép là biên độ, ở giữa là vị trí nghỉ. Các hạt xanh trên trục là nhịp đẩy, càng nhanh càng dày.",
  "Three positions of a swing: the two ends show its amplitude, the middle is at rest. Cyan beads mark the pushes, denser when faster.",
];
const draw = (k, { x, y, u, v }) => {
  const a = 0.2 * y, L = 2.9, top = [0, 1.9, 0], at = (t) => [L * Math.sin(t), 1.9 - L * Math.cos(t), 0];
  k.line([-1, 1.9, 0], [1, 1.9, 0], k.white, 0.05);
  k.line(top, at(0), k.dark, 0.02);
  for (const s of [-1, 1]) { k.line(top, at(s * a), k.white, 0.03); k.ball(at(s * a), 0.2, k.amber); }
  k.path((t) => at(-a + 2 * a * t), k.pink, 0.03, 48);
  const n = Math.round(8 * x);
  for (let i = 0; i < n; i++) k.dot([-2.4 + (4.8 * (i + 0.5)) / n, -1.7, 0.5], 0.07, k.cyan);
};
export const mount = (ctx) => graph(ctx, [0, 3, 1, 0.02], evaluate, { key, draw });
