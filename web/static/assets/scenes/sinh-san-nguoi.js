import { graph } from '../js/diagram.js';

export const evaluate = (n) => 100 * (1 - 0.8 ** n);
export const key = [
  "Một trăm hạt là 100 cặp trong mô hình. Hạt cam là số cặp đã có thai sau n chu kì, làm tròn tới cặp gần nhất.",
  "A hundred beads are 100 couples in the model. Amber marks those who have conceived after n cycles, rounded to the nearest couple.",
];
const draw = (k, { x, y, u, v }) => {
  const n = Math.round(y);
  for (let i = 0; i < 100; i++) k.dot([(i % 10) * 0.46 - 2.07, Math.floor(i / 10) * 0.38 - 1.65, 0], 0.15, i < n ? k.amber : k.blue);
};
export const mount = (ctx) => graph(ctx, [0, 24, 12, 1], evaluate, { key, draw });
