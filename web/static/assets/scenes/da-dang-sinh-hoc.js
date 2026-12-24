import { graph } from '../js/diagram.js';

export const evaluate = (A) => 100 * (A / 100) ** 0.25;
export const key = [
  "Ô xanh là phần rừng còn lại trên 100 ô. Hạt cam là loài còn giữ được trong mô hình, hạt mờ là loài mất đi về lâu dài.",
  "Green tiles are the forest left out of 100. Amber beads are species kept in the model, dim ones are lost in the long run.",
];
const draw = (k, { x, y, u, v }) => {
  const n = Math.round(x), m = Math.round(y);
  for (let i = 0; i < 100; i++) k.box([-2.4 + (i % 10) * 0.24, -1.2 + Math.floor(i / 10) * 0.26, 0], [0.2, 0.22, i < n ? 0.4 : 0.05], i < n ? 0x2fae57 : k.dark);
  for (let i = 0; i < 100; i++) k.dot([0.4 + (i % 10) * 0.22, -1.2 + Math.floor(i / 10) * 0.26, 0], i < m ? 0.085 : 0.04, i < m ? k.amber : k.dark);
};
export const mount = (ctx) => graph(ctx, [0, 100, 10, 1], evaluate, { key, draw });
