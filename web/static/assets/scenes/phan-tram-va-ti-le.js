import { graph } from '../js/diagram.js';

export const evaluate = (x) => 100 - (x * x) / 100;
export const key = [
  "Cột trắng là giá gốc, cột hồng là giá sau khi giảm, cột cam là giá sau khi tăng lại cùng số phần trăm.",
  "The white column is the original price, pink the price after the cut, amber the price after raising it by the same percentage.",
];
const draw = (k, { x, y, u, v }) => {
  [[100, k.white], [100 - x, k.pink], [y, k.amber]].forEach(([p, c], i) => {
    if (p > 0) k.box([(i - 1) * 1.6, -1.9 + p / 60, 0], [1, p / 30, 1], c);
  });
  k.line([-2.4, -1.9 + 100 / 30, 0.55], [2.4, -1.9 + 100 / 30, 0.55], k.cyan, 0.02);
};
export const mount = (ctx) => graph(ctx, [0, 100, 20, 1], evaluate, { key, draw });
