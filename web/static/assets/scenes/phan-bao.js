import { graph } from '../js/diagram.js';

export const evaluate = (n) => 2 ** n;
export const key = [
  'Mỗi hạt là một tế bào. Cứ một lần nguyên phân, số hạt tăng gấp đôi. Tế bào thật lớn lên giữa hai lần chia.',
  'Each bead is one cell. Every round of mitosis doubles the count. Real cells grow between divisions.',
];
const draw = (k, { x, y, u, v }) => {
  const R = 0.16 * Math.cbrt(y), r = 0.13;
  for (let i = 0; i < y; i++) {
    const h = 1 - (2 * i + 1) / y, a = i * 2.39996, s = R * Math.cbrt(((i * 631) % y + 0.5) / y) * (y > 1 ? 1.15 : 0), w = Math.sqrt(1 - h * h);
    k.dot([s * w * Math.cos(a), s * h, s * w * Math.sin(a)], r, i % 2 ? k.cyan : k.amber);
  }
};
export const mount = (ctx) => graph(ctx, [0, 10, 5, 1], evaluate, { key, draw });
