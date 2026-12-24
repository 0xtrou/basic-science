import { graph } from '../js/diagram.js';

export const evaluate = (x) => (100 * x * x) / (1 + x * x);
export const key = [
  "Bốn mươi tế bào có cùng một gen. Đèn cam là tế bào đang bật gen, đèn xanh là tế bào tắt gen. Hạt hồng là chất điều hòa.",
  "Forty cells share the same gene. Amber lamps are cells with the gene on, blue ones off. Pink beads are the activator.",
];
const draw = (k, { x, y, u, v }) => {
  const n = Math.round(0.4 * y);
  for (let i = 0; i < 40; i++) { const X = -2.1 + (i % 8) * 0.6, Y = 1.75 - Math.floor(i / 8) * 0.62; k.dot([X, Y, 0], 0.19, (i * 17) % 40 < n ? k.amber : k.blue); }
  for (const s of [0, Math.PI]) k.path((t) => [-2.4 + 4.8 * t, -1.45 + 0.2 * Math.cos(t * 26 + s), 0.2 * Math.sin(t * 26 + s)], s ? k.cyan : k.white, 0.03, 120);
  const m = Math.round(12 * x);
  for (let i = 0; i < m; i++) k.dot([-2.3 + 4.6 * ((i * 0.618034) % 1), -1.45 + 0.42 * Math.sin(i * 2.4), 0.45 * Math.cos(i * 2.4)], 0.06, k.pink);
};
export const mount = (ctx) => graph(ctx, [0, 5, 2, 0.1], evaluate, { key, draw });
