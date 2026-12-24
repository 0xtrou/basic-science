import { graph } from '../js/diagram.js';

export const evaluate = (t) => (63.5 * 2 * t * 60) / (2 * 96500);
export const key = [
  'Điện cực trắng dày lên vì đồng bám vào, lớp đồng màu cam. Cực kia mòn đi đúng bằng lượng đó. Độ dày lớp đồng đã phóng to.',
  'The white electrode thickens as copper, shown amber, plates onto it. The other electrode loses the same amount. Plating thickness is exaggerated.',
];
const draw = (k, { x, y, u, v }) => {
  const d = 0.5 * v;
  for (const X of [-2.2, 2.2]) for (const Z of [-0.9, 0.9]) k.line([X, -1.8, Z], [X, 1, Z], k.blue, 0.025);
  for (const Z of [-0.9, 0.9]) k.line([-2.2, 0.7, Z], [2.2, 0.7, Z], k.cyan, 0.03);
  k.box([-1.3, -0.2, 0], [0.16, 2.8, 1], k.white);
  if (d) for (const s of [-1, 1]) k.box([-1.3 + s * (0.08 + d / 2), -0.6, 0], [d, 2, 1], k.amber);
  k.box([1.3, -0.2, 0], [0.85 - d, 2.8, 1], k.amber);
  for (let i = 0; i < 24; i++) k.dot([-0.7 + 1.4 * ((i * 7) % 24) / 24, -1.6 + 2.1 * i / 24, 0.4 * Math.sin(i)], 0.07, k.cyan);
  k.line([-1.3, 1.2, 0], [-1.3, 1.9, 0], k.pink, 0.04);
  k.line([1.3, 1.2, 0], [1.3, 1.9, 0], k.pink, 0.04);
  k.line([-1.3, 1.9, 0], [1.3, 1.9, 0], k.pink, 0.04);
  k.box([0, 1.9, 0], [0.7, 0.4, 0.4], k.pink);
};
export const mount = (ctx) => graph(ctx, [0, 120, 96.5, 0.5], evaluate, { key, draw });
