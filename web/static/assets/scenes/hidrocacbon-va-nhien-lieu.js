import { graph } from '../js/diagram.js';

export const evaluate = (n) => (44 * n) / (14 * n + 2);
export const key = [
  'Hạt xám là cacbon, hạt trắng là hiđro của ankan CₙH₂ₙ₊₂. Mạch được vẽ phẳng; phân tử thật gấp khúc trong không gian.',
  'Grey spheres are carbon, white ones the hydrogen of the alkane CₙH₂ₙ₊₂. The chain is drawn flat; a real molecule zigzags in space.',
];
const draw = (k, { x, y, u, v }) => {
  const c = (i) => [(i - (x - 1) / 2) * 0.5, i % 2 ? 0.15 : -0.15, 0];
  for (let i = 0; i < x; i++) {
    const [X, Y] = c(i), s = i % 2 ? 1 : -1;
    k.ball([X, Y, 0], 0.2, 0x8a94a6);
    if (i) k.line(c(i - 1), c(i), k.cyan, 0.05);
    const h = [[X, Y + s * 0.4, 0.3], [X, Y + s * 0.4, -0.3]];
    if (!i) h.push([X - 0.45, Y - s * 0.15, 0]);
    if (i === x - 1) h.push([X + 0.45, Y - s * 0.15, 0]);
    for (const p of h) {
      k.line([X, Y, 0], p, k.white, 0.03);
      k.dot(p, 0.12, k.white);
    }
  }
};
export const mount = (ctx) => graph(ctx, [1, 10, 1, 1], evaluate, { key, draw });
