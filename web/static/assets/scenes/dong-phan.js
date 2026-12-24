import { graph } from '../js/diagram.js';

export const evaluate = (n) => [1, 1, 1, 2, 3, 5, 9, 18, 35, 75][n - 1];
export const key = [
  "Trên là mạch cacbon thẳng, dưới là một mạch nhánh khi có thể. Mỗi hạt hồng ở dưới cùng là một đồng phân.",
  "Above is the straight carbon chain, below a branched one when possible. Each pink bead at the bottom is one isomer.",
];
const draw = (k, { x, y, u, v }) => {
  const chain = (m, Y, c) => { for (let i = 0; i < m; i++) { const p = [(i - (m - 1) / 2) * 0.5, Y + (i % 2 ? 0.14 : -0.14), 0]; if (i) k.line([(i - 1 - (m - 1) / 2) * 0.5, Y + ((i - 1) % 2 ? 0.14 : -0.14), 0], p, k.white, 0.05); k.ball(p, 0.16, c); } };
  chain(x, 1.55, k.amber);
  if (x > 3) { chain(x - 1, 0.2, k.cyan); const p = [(1 - (x - 2) / 2) * 0.5, 0.34, 0]; k.line(p, [p[0], 0.82, 0], k.white, 0.05); k.ball([p[0], 0.82, 0], 0.16, k.cyan); }
  for (let i = 0; i < y; i++) k.dot([(i % 25) * 0.19 - 2.28, -0.9 - Math.floor(i / 25) * 0.32, 0], 0.075, k.pink);
};
export const mount = (ctx) => graph(ctx, [1, 10, 5, 1], evaluate, { key, draw });
