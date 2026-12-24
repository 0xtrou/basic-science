import { graph } from '../js/diagram.js';

export const evaluate = (U) => 2 * (100 / U) ** 2;
export const key = [
  "Hai cột điện cao dần theo điện áp. Dây hồng càng dày thì dòng càng lớn; số hạt cam là phần nhiệt hao phí trên dây.",
  "The two pylons grow with voltage. A thicker pink wire carries more current; amber beads are the heat lost along it.",
];
const draw = (k, { x, y, u, v }) => {
  const h = 1 + 2.4 * u, n = Math.min(120, Math.round(y / 40));
  for (const X of [-2.2, 2.2]) {
    for (const s of [-1, 1]) k.line([X + s * 0.35, -1.9, 0], [X, -1.9 + h, 0], k.white, 0.04);
    k.line([X, -1.9 + h, -0.5], [X, -1.9 + h, 0.5], k.white, 0.05);
  }
  const sag = (t, Z) => [-2.2 + 4.4 * t, -1.9 + h - 1.2 * t * (1 - t), Z];
  for (const Z of [-0.45, 0.45]) k.path((t) => sag(t, Z), k.pink, 0.012 + 0.12 / x, 32);
  for (let i = 0; i < n; i++) { const p = sag(((i * 37) % 120) / 120, i % 2 ? 0.45 : -0.45); k.dot([p[0], p[1] + 0.12 + (i % 5) * 0.07, p[2]], 0.045, k.amber); }
};
export const mount = (ctx) => graph(ctx, [2, 40, 10, 1], evaluate, { key, draw });
