import { graph } from '../js/diagram.js';

export const evaluate = (x) => (90 + x) / 10;
export const key = [
  "Mười cột là thu nhập mười người, cột cam là người thứ mười. Vạch hồng là trung bình, vạch xanh là trung vị.",
  "Ten columns are ten incomes, amber is the tenth person. The pink line is the mean, the cyan line the median.",
];
const draw = (k, { x, y, u, v }) => {
  const h = (m) => m / 58;
  for (let i = 0; i < 10; i++) { const m = i === 9 ? x : 10; k.box([-2.2 + 0.48 * i, -1.9 + h(m) / 2, 0], [0.32, h(m), 0.5], i === 9 ? k.amber : k.white); }
  k.line([-2.5, -1.9 + h(y), 0.32], [2.5, -1.9 + h(y), 0.32], k.pink, 0.035);
  k.line([-2.5, -1.9 + h(10), 0.42], [2.5, -1.9 + h(10), 0.42], k.cyan, 0.03);
};
export const mount = (ctx) => graph(ctx, [10, 210, 110, 10], evaluate, { key, draw });
