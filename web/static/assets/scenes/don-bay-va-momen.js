import { graph } from '../js/diagram.js';

export const evaluate = (L) => 300 / L;
export const key = [
  "Khối cam là tải 600 N cách trục 0.5 m. Mũi tên hồng là lực cần ở đầu kia, càng xa trục càng ngắn.",
  "The amber block is the 600 N load 0.5 m from the pivot. The pink arrow is the force needed at the other end, shorter the farther out it acts.",
];
const draw = (k, { x, y, u, v }) => {
  const m = 1.15, p = -1.5, L = y / 330;
  k.line([p - 0.5 * m - 0.3, -0.6, 0], [p + 3 * m + 0.2, -0.6, 0], k.white, 0.06);
  k.line([p, -0.65, 0], [p - 0.4, -1.8, 0], k.cyan, 0.06);
  k.line([p, -0.65, 0], [p + 0.4, -1.8, 0], k.cyan, 0.06);
  k.box([p - 0.5 * m, -0.22, 0], [0.65, 0.65, 0.65], k.amber);
  k.line([p + x * m, -0.5 + L, 0], [p + x * m, -0.5, 0], k.pink, 0.06);
  k.ball([p + x * m, -0.52, 0], 0.11, k.pink);
  for (let i = 1; i <= 6; i++) k.dot([p + 0.5 * i * m, -0.6, 0.1], 0.06, k.blue);
};
export const mount = (ctx) => graph(ctx, [0.5, 3, 1.5, 0.1], evaluate, { key, draw });
