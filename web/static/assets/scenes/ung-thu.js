import { graph } from '../js/diagram.js';

export const evaluate = (t) => (t / 40) ** 6;
export const key = [
  "Bảy chiếc khóa là bảy bước hỏng phải xảy ra trong cùng một dòng tế bào. Cột hồng là tỉ lệ mắc so với cột trắng ở tuổi 40.",
  "The seven locks are seven faults that must strike the same line of cells. The pink column is the rate compared with the white one at age 40.",
];
const draw = (k, { x, y, u, v }) => {
  for (let i = 0; i < 7; i++) { k.box([-2.2 + 0.6 * i, 1.3, 0], [0.4, 0.4, 0.3], k.amber); }
  const s = 3.4 / 129.75;
  k.box([0.2, -1.8 + s / 2, 0], [0.7, s, 0.7], k.white);
  k.box([1.7, -1.8 + (s * y) / 2, 0], [0.7, s * y, 0.7], k.pink);
  k.line([-0.4, -1.8 + s, 0.4], [2.2, -1.8 + s, 0.4], k.white, 0.015);
};
export const mount = (ctx) => graph(ctx, [20, 90, 80, 1], evaluate, { key, draw });
