import { graph } from '../js/diagram.js';

export const evaluate = (p) => 100 / (1 + 10 ** (p - 7.5));
export const key = [
  "Trong nước hồ, hạt cam là HOCl diệt khuẩn mạnh, hạt xanh là ion ClO⁻ yếu hơn nhiều. Tổng luôn là 200 hạt.",
  "In the pool water, amber beads are the strong disinfectant HOCl and blue beads the much weaker ion ClO⁻. There are always 200.",
];
const draw = (k, { x, y, u, v }) => {
  const n = Math.round(2 * y), c = [[-2.3, -1], [2.3, -1], [2.3, 1], [-2.3, 1]];
  c.forEach((p, i) => { const q = c[(i + 1) % 4]; for (const Y of [-1.8, 1.4]) k.line([p[0], Y, p[1]], [q[0], Y, q[1]], k.cyan, 0.025); k.line([p[0], -1.8, p[1]], [p[0], 1.4, p[1]], k.cyan, 0.025); });
  for (let i = 0; i < 200; i++) k.dot([-2.1 + 4.2 * ((i * 0.618034) % 1), -1.6 + 2.8 * ((i * 0.754878) % 1), -0.8 + 1.6 * ((i * 0.569840) % 1)], 0.085, (i * 83) % 200 < n ? k.amber : k.blue);
};
export const mount = (ctx) => graph(ctx, [5, 10, 7.5, 0.1], evaluate, { key, draw });
