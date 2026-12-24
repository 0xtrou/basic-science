import { graph } from '../js/diagram.js';

export const evaluate = (d) => (d / 20) ** 2;
export const key = [
  "Đĩa trắng là bánh 20 cm, đĩa cam là bánh bạn chọn, vẽ cùng tỉ lệ với nhau. Hàng chấm đếm diện tích, mỗi chấm ứng với 0.05 bánh 20 cm.",
  "The white disc is a 20 cm pizza and the amber disc yours, drawn to the same scale. The dots count area, each worth 0.05 of a 20 cm pizza.",
];
const draw = (k, { x, y, u, v }) => {
  const disc = (X, d, c) => { for (let i = 1; i <= 12; i++) k.path((t) => [X + (d / 30) * (i / 12) * Math.cos(t * 2 * Math.PI), 0.7 + (d / 30) * (i / 12) * Math.sin(t * 2 * Math.PI), 0], c, 0.05, 48); };
  disc(-1.9, 20, k.white);
  disc(1, x, k.amber);
  for (let i = 0; i < Math.round(20 * y); i++) k.dot([-2.4 + (i % 20) * 0.25, -1 - Math.floor(i / 20) * 0.25, 0.6], 0.08, k.cyan);
};
export const mount = (ctx) => graph(ctx, [10, 40, 30, 1], evaluate, { key, draw });
