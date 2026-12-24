import { graph } from '../js/diagram.js';

export const evaluate = (m) => (28 * m) / 60;
export const key = [
  "Bên trái là phân tử urê: hai hạt xanh là nitơ. Cột trắng là khối lượng phân, phần xanh trong cột là khối lượng nitơ.",
  "On the left, a urea molecule: the two blue balls are nitrogen. The column is the mass of urea, its blue part the mass of nitrogen.",
];
const draw = (k, { x, y, u, v }) => {
  const C = [-1.3, 0, 0], N = [[-2.1, -0.5, 0], [-0.5, -0.5, 0]];
  k.ball(C, 0.28, k.dark); k.ball([-1.3, 0.95, 0], 0.27, k.pink);
  k.line([-1.38, 0, 0], [-1.38, 0.95, 0], k.white, 0.04); k.line([-1.22, 0, 0], [-1.22, 0.95, 0], k.white, 0.04);
  N.forEach((p, i) => { const s = i ? 1 : -1; k.line(C, p, k.white, 0.05); k.ball(p, 0.28, k.blue); for (const q of [[p[0] + s * 0.42, p[1] + 0.2, 0], [p[0], p[1] - 0.5, 0]]) { k.line(p, q, k.white, 0.04); k.ball(q, 0.15, k.white); } });
  const s = 3.5 / 200;
  if (x) { k.box([1.5, -1.8 + (s * y) / 2, 0], [1, s * y, 1], k.blue); k.box([1.5, -1.8 + s * y + (s * (x - y)) / 2, 0], [1, s * (x - y), 1], k.white); }
};
export const mount = (ctx) => graph(ctx, [0, 200, 100, 5], evaluate, { key, draw });
