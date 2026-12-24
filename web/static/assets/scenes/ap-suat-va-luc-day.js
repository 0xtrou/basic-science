import { graph } from '../js/diagram.js';

export const evaluate = (h) => 101.325 + 9.8 * h;
export const key = [
  'Đầu dò cam lặn từ 0 tới 40 m. Các mũi tên hồng dài theo áp suất và ép đều từ mọi phía.',
  'The amber probe dives from 0 to 40 m. Pink arrows lengthen with pressure and push equally from every side.',
];
const draw = (k, { x, y, u, v }) => {
  const top = 1.8, depth = top - 3.4 * u, len = 0.3 + 0.9 * v;
  for (const X of [-2, 2]) for (const Z of [-1, 1]) k.line([X, -1.8, Z], [X, 2.1, Z], k.white);
  for (let i = 0; i <= 8; i++) k.line([-2, top - i * 0.425, -1], [2, top - i * 0.425, -1], i ? k.blue : k.cyan, i ? 0.012 : 0.04);
  k.ball([0, depth, 0], 0.2, k.amber);
  for (const [a, b, c] of [[1, 0, 0], [-1, 0, 0], [0, 1, 0], [0, -1, 0], [0, 0, 1]]) {
    const at = (r) => [a * r, depth + b * r, c * r];
    k.line(at(0.24 + len), at(0.24), k.pink, 0.035);
    k.ball(at(0.26), 0.07, k.pink);
  }
};
export const mount = (ctx) => graph(ctx, [0, 40, 10, 0.5], evaluate, { key, draw });
