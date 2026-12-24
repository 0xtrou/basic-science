import { graph } from '../js/diagram.js';

export const evaluate = (v) => (2 * v) / 0.21;
export const key = [
  'Trong 100 hạt không khí có 21 hạt oxi màu hồng. Khối cam là metan, khối lưới xanh là không khí cần để đốt hết; cạnh khối tính theo căn bậc ba thể tích.',
  'Of 100 air particles, 21 are oxygen, shown pink. The amber cube is methane, the outlined cube the air needed to burn it; edges follow the cube root of volume.',
];
const draw = (k, { x, y, u, v }) => {
  const a = 0.62 * Math.cbrt(x), b = 0.62 * Math.cbrt(y);
  k.box([-1.8, -1.9 + a / 2, 0], [a, a, a], k.amber);
  const p = (i) => [1 + b * ((i & 1) - 0.5), -1.9 + b * ((i >> 1) & 1), b * (((i >> 2) & 1) - 0.5)];
  for (let i = 0; i < 8; i++) for (const e of [1, 2, 4]) if (!(i & e)) k.line(p(i), p(i | e), k.cyan, 0.025);
  for (let i = 0; i < 100; i++) k.dot([1 + b * 0.9 * (((i * 37) % 100) / 100 - 0.5), -1.9 + b * (0.05 + 0.9 * ((i * 61) % 100) / 100), b * 0.9 * (i / 100 - 0.5)], 0.05, (i * 29) % 100 < 21 ? k.pink : k.blue);
};
export const mount = (ctx) => graph(ctx, [0.1, 10, 2.1, 0.1], evaluate, { key, draw });
