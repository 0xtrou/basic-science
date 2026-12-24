import { graph } from '../js/diagram.js';

export const evaluate = (p) => 2 + (29 * p) / 100;
export const key = [
  'Mỗi khối là một ATP thu được từ một glucôzơ. Hai khối cam có được mà không cần oxi, các khối xanh cần oxi.',
  'Each block is one ATP gained per glucose. The two amber blocks need no oxygen; the cyan ones do.',
];
const draw = (k, { x, y, u, v }) => {
  for (let i = 0; i < 31; i++) {
    const p = [(i % 8) * 0.6 - 2.1, Math.floor(i / 8) * 0.8 - 1.5, 0], h = Math.min(1, Math.max(0, y - i));
    k.box([p[0], p[1] - 0.3, 0], [0.48, 0.03, 0.48], k.blue);
    if (h) k.box([p[0], p[1] - 0.28 + 0.25 * h, 0], [0.42, 0.5 * h, 0.42], i < 2 ? k.amber : k.cyan);
  }
};
export const mount = (ctx) => graph(ctx, [0, 100, 50, 1], evaluate, { key, draw });
