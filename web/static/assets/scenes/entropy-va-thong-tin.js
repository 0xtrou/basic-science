import { graph } from '../js/diagram.js';

export const evaluate = (p) => {
  const h = (q) => (q > 0 ? -q * Math.log2(q) : 0);
  return h(p) + h(1 - p);
};
export const key = [
  "Trên là 100 lần tung theo tỉ lệ p: cam là ngửa, xanh là sấp. Thanh hồng là số bit mỗi lần tung, vạch trắng đánh dấu 1 bit.",
  "Above, 100 tosses in the ratio p: amber heads, blue tails. The pink bar is the bits per toss, with a white mark at 1 bit.",
];
const draw = (k, { x, y, u, v }) => {
  const n = Math.round(100 * x);
  for (let i = 0; i < 100; i++) k.dot([-2.28 + (i % 20) * 0.24, 1.7 - Math.floor(i / 20) * 0.34, 0], 0.09, (i * 37) % 100 < n ? k.amber : k.blue);
  if (y > 0) k.box([-2.4 + 2.4 * y, -1, 0], [4.8 * y, 0.6, 0.6], k.pink);
  k.line([2.4, -1.5, 0.35], [2.4, -0.5, 0.35], k.white, 0.04);
};
export const mount = (ctx) => graph(ctx, [0, 1, 0.5, 0.01], evaluate, { key, draw });
