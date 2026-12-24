import { graph } from '../js/diagram.js';

export const evaluate = (n) => 162 * n + 18;
export const key = [
  'Mỗi khối cam là một đơn vị glucôzơ. Hạt xanh phía dưới là các phân tử nước đã tách ra, luôn ít hơn số glucôzơ một phân tử.',
  'Each amber block is one glucose unit. The blue beads below are the water molecules released, always one fewer than the glucose units.',
];
const draw = (k, { x, y, u, v }) => {
  for (let i = 0; i < x; i++) {
    const a = i * 0.55, at = (j) => [Math.cos(j * 0.55) * 1.4, -0.9 + j * 0.14, Math.sin(j * 0.55) * 1.4];
    k.ball(at(i), 0.24, k.amber);
    if (i) {
      k.line(at(i - 1), at(i), k.white, 0.06);
      k.dot([-2.4 + i * 0.25, -1.75, 0.6], 0.09, k.cyan);
    }
  }
};
export const mount = (ctx) => graph(ctx, [1, 20, 2, 1], evaluate, { key, draw });
