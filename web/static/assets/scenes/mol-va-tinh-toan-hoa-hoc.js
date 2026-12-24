import { graph } from '../js/diagram.js';

export const evaluate = (n) => Math.min(n, 2);
export const key = [
  'Cột trắng là H₂ đưa vào, cột hồng là 1 mol O₂ có sẵn, cột xanh là H₂O tạo thành. Phần cam là H₂ còn dư khi O₂ đã hết.',
  'The white bar is the H₂ supplied, pink the fixed 1 mol of O₂, cyan the H₂O made. Amber shows H₂ left over once the O₂ is gone.',
];
const draw = (k, { x, y, u, v }) => {
  const bar = (X, from, to, c) => to > from && k.box([X, -1.7 + 0.85 * (from + to) / 2, 0], [0.8, 0.85 * (to - from), 0.8], c);
  bar(-1.8, 0, Math.min(x, 2), k.white);
  bar(-1.8, 2, x, k.amber);
  bar(0, 0, 1, k.pink);
  bar(1.8, 0, y, k.cyan);
  for (let i = 0; i <= 4; i++) k.line([-2.5, -1.7 + 0.85 * i, -0.5], [2.5, -1.7 + 0.85 * i, -0.5], k.blue, 0.012);
};
export const mount = (ctx) => graph(ctx, [0, 4, 3, 0.1], evaluate, { key, draw });
