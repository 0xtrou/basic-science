import { graph } from '../js/diagram.js';

export const evaluate = (p) => (1000 * p * 112) / (100 * 160);
export const key = [
  "Một trăm khối là 1 tấn quặng: hồng là Fe₂O₃, xanh là đá tạp. Thỏi trắng là sắt lấy ra được.",
  "A hundred blocks make 1 tonne of ore: pink is Fe₂O₃, blue is waste rock. The white bar is the iron recovered.",
];
const draw = (k, { x, y, u, v }) => {
  for (let i = 0; i < 100; i++) k.box([-2.4 + (i % 5) * 0.36, -1.75 + Math.floor(i / 25) * 0.36, -0.7 + (Math.floor(i / 5) % 5) * 0.36], [0.32, 0.32, 0.32], i < Math.round(x) ? k.pink : k.blue);
  const h = 3 * (y / 700);
  if (h) k.box([1.4, -1.9 + h / 2, 0], [1, h, 1], k.white);
  k.line([0.7, 1.1, 0.5], [2.1, 1.1, 0.5], k.cyan, 0.02);
};
export const mount = (ctx) => graph(ctx, [0, 100, 60, 1], evaluate, { key, draw });
