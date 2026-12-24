import { graph } from '../js/diagram.js';

export const evaluate = (a) => 20 * Math.tan((a * Math.PI) / 180);
export const key = [
  "Cọc xanh là chiều cao cây tính từ tầm mắt, tia cam là hướng nhìn lên ngọn. Người đứng cách cây 20 m.",
  "The green column is the tree height above eye level, the amber ray the line of sight to its top. The observer stands 20 m away.",
];
const draw = (k, { x, y, u, v }) => {
  const h = y / 20, eye = [-0.6, -1.7, 0];
  k.line(eye, [0.4, -1.7, 0], k.white, 0.03);
  k.line(eye, [0.4, -1.7 + h, 0], k.amber, 0.045);
  if (h) k.box([0.56, -1.7 + h / 2, 0], [0.32, h, 0.32], 0x2fae57);
  k.ball(eye, 0.15, k.pink);
  if (x) k.path((t) => [-0.6 + 0.5 * Math.cos((t * x * Math.PI) / 180), -1.7 + 0.5 * Math.sin((t * x * Math.PI) / 180), 0], k.cyan, 0.03, 24);
};
export const mount = (ctx) => graph(ctx, [0, 75, 45, 1], evaluate, { key, draw });
