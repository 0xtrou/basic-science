import { graph } from '../js/diagram.js';

export const evaluate = (p) => 0.789 * p;
export const key = [
  '100 hạt là 100 mL rượu: hạt cam là etanol, hạt xanh là nước. Khi pha thật, thể tích chung co lại một chút, hình này bỏ qua.',
  'The 100 beads are 100 mL of drink: amber is ethanol, blue is water. Real mixtures shrink slightly in volume, which the picture ignores.',
];
const draw = (k, { x, y, u, v }) => {
  for (let i = 0; i < 100; i++) k.dot([(i % 5) * 0.4 - 0.8, Math.floor(i / 20) * 0.7 - 1.6, (Math.floor(i / 5) % 4) * 0.4 - 0.6], 0.16, (i * 37) % 100 < x ? k.amber : k.blue);
  for (const X of [-1.1, 1.1]) for (const Z of [-0.9, 0.9]) k.line([X, -1.9, Z], [X, 1.8, Z], k.white, 0.02);
  k.box([2.2, -1.8 + 1.7 * v, 0], [0.4, 0.02 + 3.4 * v, 0.4], k.pink);
};
export const mount = (ctx) => graph(ctx, [0, 100, 40, 1], evaluate, { key, draw });
