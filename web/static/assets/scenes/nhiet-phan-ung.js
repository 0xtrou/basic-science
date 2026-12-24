import { graph } from '../js/diagram.js';

export const evaluate = (m) => (890 * m) / 16;
export const key = [
  "Mỗi hạt trắng là 1 g metan. Cột cam là nhiệt tỏa ra, mỗi vạch ứng với 890 kJ.",
  "Each white bead is 1 g of methane. The amber column is the heat released, one mark for every 890 kJ.",
];
const draw = (k, { x, y, u, v }) => {
  for (let i = 0; i < x; i++) k.dot([-2.4 + (i % 8) * 0.26, -1.8 + Math.floor(i / 8) * 0.3, 0], 0.11, k.white);
  const h = 3.6 * v;
  if (h) k.box([1.4, -1.9 + h / 2, 0], [0.9, h, 0.9], k.amber);
  for (let i = 0; i <= 4; i++) k.line([0.75, -1.9 + 0.9 * i, 0.5], [2.05, -1.9 + 0.9 * i, 0.5], k.cyan, 0.02);
};
export const mount = (ctx) => graph(ctx, [0, 64, 16, 1], evaluate, { key, draw });
