import { graph } from '../js/diagram.js';

export const evaluate = (a) => Math.sqrt(a * a + 16);
export const key = [
  "Tam giác vuông có cạnh đứng cố định bằng 4, cạnh đáy hồng là a, cạnh huyền cam là c.",
  "The right triangle has a fixed upright leg of 4, the pink base is a and the amber hypotenuse is c.",
];
const draw = (k, { x, y, u, v }) => {
  const s = 0.55, A = [-2.2, -1.7, 0], B = [-2.2 + s * x, -1.7, 0], C = [-2.2, -1.7 + s * 4, 0];
  k.line(A, C, k.cyan, 0.06);
  if (x) k.line(A, B, k.pink, 0.06);
  k.line(B, C, k.amber, 0.08);
  k.line([-2.2, -1.45, 0], [-1.95, -1.45, 0], k.white);
  k.line([-1.95, -1.45, 0], [-1.95, -1.7, 0], k.white);
  for (let i = 0; i <= 4; i++) k.dot([-2.2, -1.7 + s * i, 0.08], 0.06, k.white);
  for (let i = 1; i <= x; i++) k.dot([-2.2 + s * i, -1.7, 0.08], 0.06, k.white);
};
export const mount = (ctx) => graph(ctx, [0, 8, 3, 0.1], evaluate, { key, draw });
