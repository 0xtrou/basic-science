import { graph } from '../js/diagram.js';

export const evaluate = (f) => 4.3 * 50 + 4.1 * 20 + 9.3 * f;
export const key = [
  'Chiều cao mỗi tầng là năng lượng: xanh từ 50 g gluxit, trắng từ 20 g prôtêin, cam từ chất béo bạn chọn.',
  'Each layer\'s height is energy: cyan from 50 g of carbohydrate, white from 20 g of protein, amber from the fat you choose.',
];
const draw = (k, { x, y, u, v }) => {
  let base = -1.9;
  for (const [e, c] of [[215, k.cyan], [82, k.white], [9.3 * x, k.amber]]) {
    const h = e / 190;
    if (h) k.box([0, base + h / 2, 0], [1.6, h, 1.6], c);
    base += h;
  }
  for (let i = 0; i <= 4; i++) k.line([-1.6, -1.9 + (i * 200) / 190, -0.9], [1.6, -1.9 + (i * 200) / 190, -0.9], k.blue, 0.015);
};
export const mount = (ctx) => graph(ctx, [0, 50, 10, 1], evaluate, { key, draw });
