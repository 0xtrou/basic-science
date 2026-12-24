import { graph } from '../js/diagram.js';

export const evaluate = (V) => {
  const a = (2.5 - 0.1 * V) / (25 + V);
  return -Math.log10((a + Math.sqrt(a * a + 4e-14)) / 2);
};
export const key = [
  "Ống nhỏ giọt chứa NaOH, cốc bên dưới chứa HCl. Hạt hồng là H⁺ còn dư, hạt xanh là OH⁻ dư, mỗi hạt là 0.05 mmol.",
  "The burette holds NaOH and the beaker HCl. Pink beads are leftover H⁺, blue ones excess OH⁻, each standing for 0.05 mmol.",
];
const draw = (k, { x, y, u, v }) => {
  const tube = (X, r, a, b) => { for (const Y of [a, b]) k.path((t) => [X + r * Math.cos(t * 2 * Math.PI), Y, r * Math.sin(t * 2 * Math.PI)], k.cyan, 0.022, 40); for (const c of [0, 1.57, 3.14, 4.71]) k.line([X + r * Math.cos(c), a, r * Math.sin(c)], [X + r * Math.cos(c), b, r * Math.sin(c)], k.cyan, 0.022); };
  tube(0, 0.22, 0.7, 2.1); tube(0, 1.15, -1.8, 0.2);
  const left = 1.3 * (1 - x / 50); if (left > 0) k.box([0, 0.75 + left / 2, 0], [0.26, left, 0.26], k.blue);
  k.line([0, 0.7, 0], [0, 0.42, 0], k.cyan, 0.03);
  const top = -1.75 + 0.024 * (25 + x), n = Math.round(Math.abs(2.5 - 0.1 * x) / 0.05);
  k.path((t) => [1.12 * Math.cos(t * 2 * Math.PI), top, 1.12 * Math.sin(t * 2 * Math.PI)], k.white, 0.03, 48);
  for (let i = 0; i < n; i++) { const r = 0.95 * Math.sqrt((i + 0.5) / n); k.dot([r * Math.cos(i * 2.4), -1.7 + (top + 1.62) * ((i * 0.618034) % 1), r * Math.sin(i * 2.4)], 0.085, x < 25 ? k.pink : k.blue); }
};
export const mount = (ctx) => graph(ctx, [0, 50, 20, 0.5], evaluate, { key, draw });
