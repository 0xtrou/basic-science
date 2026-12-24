import { graph } from '../js/diagram.js';

export const evaluate = (n) => n * Math.sin(Math.PI / n);
export const key = [
  "Vòng trắng là đường tròn, đa giác cam nội tiếp bên trong. Càng nhiều cạnh, khe hở càng nhỏ.",
  "The white ring is the circle and the amber polygon sits inside it. More sides leave a smaller gap.",
];
const draw = (k, { x, y, u, v }) => {
  const P = (t) => [1.9 * Math.sin(2 * Math.PI * t), 0.1 + 1.9 * Math.cos(2 * Math.PI * t), 0];
  k.path(P, k.white, 0.025, 120);
  k.line([-1.9, 0.1, 0], [1.9, 0.1, 0], k.pink, 0.025);
  k.path(P, k.amber, 0.045, x);
  for (let i = 0; i < x; i++) k.dot(P(i / x), 0.08, k.cyan);
};
export const mount = (ctx) => graph(ctx, [3, 60, 6, 1], evaluate, { key, draw });
