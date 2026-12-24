import { graph } from '../js/diagram.js';

export const evaluate = (c) => 40 + (60 * 0.9) / c;
export const key = [
  'Hình cầu hồng là hồng cầu, thể tích theo số đọc; vòng trắng là cỡ ban đầu. Hạt trắng quanh tế bào là muối. Hồng cầu thật hình đĩa lõm.',
  'The pink sphere is a red cell whose volume follows the reading; the white rings mark its starting size. White dots are salt. Real red cells are biconcave discs.',
];
const draw = (k, { x, y, u, v }) => {
  const r = 1.15 * Math.cbrt(y / 100);
  k.ball([0, 0, 0], r, k.pink);
  k.path((t) => [1.15 * Math.cos(t * 6.2832), 1.15 * Math.sin(t * 6.2832), 0], k.white, 0.02);
  k.ring(1.15, 0, k.white, 0.02);
  for (let i = 0; i < 60 * x; i++) {
    const a = i * 2.4, h = ((i * 53) % 180) / 90 - 1, R = 1.7 + 0.8 * ((i * 29) % 60) / 60;
    k.dot([R * Math.cos(a) * Math.sqrt(1 - h * h), 1.7 * h, R * Math.sin(a) * Math.sqrt(1 - h * h)], 0.045, k.white);
  }
};
export const mount = (ctx) => graph(ctx, [0.6, 3, 0.9, 0.05], evaluate, { key, draw });
