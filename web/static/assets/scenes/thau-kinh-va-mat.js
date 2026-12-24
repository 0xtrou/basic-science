import { graph } from '../js/diagram.js';

export const evaluate = (d) => (10 * d) / (d - 10);
export const key = [
  'Mũi tên xanh là vật, mũi tên cam là ảnh thật ngược chiều. Khoảng cách theo cùng một tỉ lệ, chiều cao được phóng to cho dễ nhìn.',
  'The cyan arrow is the object, the amber one its inverted real image. Distances share one scale; heights are enlarged for viewing.',
];
const draw = (k, { x, y, u, v }) => {
  const a = -x / 25, b = y / 25, h0 = 0.3, m = h0 * y / x;
  k.line([-2.6, 0, 0], [2.6, 0, 0], k.blue);
  for (let i = 0; i < 9; i++) k.path((t) => [0.22 * Math.cos((i - 4) / 4 * 1.57) * Math.sin(t * 6.284), 1.5 * Math.sin((i - 4) / 4 * 1.57), 0.6 * Math.cos((i - 4) / 4 * 1.57) * Math.cos(t * 6.284)], k.white, 0.012, 24);
  for (const f of [-0.4, 0.4]) k.ball([f, 0, 0], 0.08, k.pink);
  k.line([a, 0, 0], [a, h0, 0], k.cyan, 0.05);
  k.ball([a, h0, 0], 0.06, k.cyan);
  k.line([b, 0, 0], [b, -m, 0], k.amber, 0.05);
  k.ball([b, -m, 0], 0.06, k.amber);
  for (const h of [h0, 0, -m]) {
    k.line([a, h0, 0], [0, h, 0], k.pink, 0.014);
    k.line([0, h, 0], [b, -m, 0], k.pink, 0.014);
  }
};
export const mount = (ctx) => graph(ctx, [12, 60, 30, 0.5], evaluate, { key, draw });
