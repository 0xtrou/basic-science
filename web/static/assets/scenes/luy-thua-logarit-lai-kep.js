import { graph } from '../js/diagram.js';

export const evaluate = (n) => 100 * 1.06 ** n;
export const key = [
  "Mỗi cột là số dư cuối một năm: phần trắng là 100 triệu ban đầu, phần cam là lãi.",
  "Each column is the balance at the end of a year: white is the original 100 million, amber the interest.",
];
const draw = (k, { x, y, u, v }) => {
  for (let i = 0; i <= x; i++) {
    const X = -2.4 + 0.16 * i, g = 100 * 1.06 ** i - 100;
    k.box([X, -1.9 + 0.3, 0], [0.12, 0.6, 0.5], k.white);
    if (g) k.box([X, -1.3 + (g * 0.006) / 2, 0], [0.12, g * 0.006, 0.5], k.amber);
  }
  k.line([-2.5, -0.7, 0.3], [2.5, -0.7, 0.3], k.cyan, 0.02);
};
export const mount = (ctx) => graph(ctx, [0, 30, 12, 1], evaluate, { key, draw });
