import { graph } from '../js/diagram.js';

export const evaluate = (r) => (60 * r) / (60 + r);
export const key = [
  'Hai nhánh song song nối vào cùng hai thanh dẫn. Độ dày và số hạt trên mỗi nhánh theo dòng điện nhánh đó: nhánh cam là R₂.',
  'Two parallel branches share the same two rails. Thickness and bead count follow each branch current; the amber branch is R₂.',
];
const draw = (k, { x, y, u, v }) => {
  const branch = (X, i, c) => {
    k.line([X, -1.5, 0], [X, 1.5, 0], c, 0.03 + 0.05 * i);
    k.box([X, 0, 0], [0.5, 1.1, 0.5], c);
    for (let j = 0; j < 4 + 14 * i; j++) k.dot([X + 0.45, -1.4 + (2.8 * j) / (4 + 14 * i), 0], 0.07, k.white);
  };
  for (const Y of [-1.5, 1.5]) k.line([-2.3, Y, 0], [2, Y, 0], k.white, 0.06);
  k.line([-2.3, -1.5, 0], [-2.3, 1.5, 0], k.white, 0.06);
  k.box([-2.3, 0, 0], [0.6, 0.9, 0.6], k.pink);
  branch(-0.2, 10 / 60, k.cyan);
  branch(1.7, 10 / x, k.amber);
};
export const mount = (ctx) => graph(ctx, [5, 120, 30, 1], evaluate, { key, draw });
