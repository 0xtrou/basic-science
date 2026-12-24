import { graph } from '../js/diagram.js';

export const evaluate = (g) => 1.44 * g;
export const key = [
  "Mỗi khối là 1 lít dịch lọc trong một ngày. Khối cam là phần thành nước tiểu, khoảng 1.5 lít, các khối xanh được lấy lại vào máu.",
  "Each block is 1 litre of filtrate in a day. Amber is what becomes urine, about 1.5 litres; the blue blocks go back into the blood.",
];
const draw = (k, { x, y, u, v }) => {
  const n = Math.round(y);
  for (let i = 0; i < n; i++) k.box([-2.2 + (i % 10) * 0.32, -1.75 + Math.floor(i / 60) * 0.32, -0.8 + (Math.floor(i / 10) % 6) * 0.32], [0.27, 0.27, 0.27], k.blue);
  if (n) k.box([1.9, -1.6, 0], [0.4, 0.4, 0.4], k.amber);
};
export const mount = (ctx) => graph(ctx, [0, 150, 125, 5], evaluate, { key, draw });
