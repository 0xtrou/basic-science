import { graph } from '../js/diagram.js';

export const evaluate = (d) => (10 * d) / (d - 10);
export const key = [
  'Mũi tên xanh là vật, mũi tên cam là ảnh thật ngược chiều. Khoảng cách và chiều cao ảnh đã nén lại để vừa khung hình.',
  'The cyan arrow is the object, the amber one its inverted real image. Distances and image height are compressed to fit the frame.',
];
const draw = (k, { x, y, u, v }) => {
  const s = (d) => 2.6 * d / (d + 25), a = -s(x), b = s(y), m = Math.min(1.7, 0.75 * (y / x) ** 0.5);
  k.line([-2.6, 0, 0], [2.6, 0, 0], k.blue);
  for (let i = 0; i < 9; i++) k.path((t) => [0.22 * Math.cos((i - 4) / 4 * 1.57) * Math.sin(t * 6.284), 1.5 * Math.sin((i - 4) / 4 * 1.57), 0.6 * Math.cos((i - 4) / 4 * 1.57) * Math.cos(t * 6.284)], k.white, 0.012, 24);
  for (const f of [-s(10), s(10)]) k.ball([f, 0, 0], 0.08, k.pink);
  k.line([a, 0, 0], [a, 0.75, 0], k.cyan, 0.05);
  k.ball([a, 0.78, 0], 0.1, k.cyan);
  k.line([b, 0, 0], [b, -m, 0], k.amber, 0.05);
  k.ball([b, -m, 0], 0.1, k.amber);
  for (const h of [0.75, 0, -m]) {
    k.line([a, 0.75, 0], [0, h, 0], k.pink, 0.014);
    k.line([0, h, 0], [b, -m, 0], k.pink, 0.014);
  }
};
export const mount = (ctx) => graph(ctx, [12, 60, 30, 0.5], evaluate, { key, draw });
