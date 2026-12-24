import { graph } from '../js/diagram.js';

export const evaluate = (b) => 1 / Math.sqrt(1 - b * b);
export const key = [
  "Bên trái là đồng hồ ánh sáng đứng yên, bên phải là đồng hồ đang bay. Tia cam đi chéo nên đường dài hơn. Hai cột là thời gian giữa hai nhịp.",
  "Left is a light clock at rest, right one flying past. The amber ray goes diagonally, so its path is longer. The bars are the time between ticks.",
];
const draw = (k, { x, y, u, v }) => {
  const h = 0.75, g = Math.min(y, 7.1), d = h * x * g, s = Math.min(1, 1.2 / Math.max(d, 1e-9)), X = d * s;
  for (const [c, w] of [[-1.9, 0.35], [0.95, X + 0.3]]) for (const Y of [0.3, 0.3 + 1.6]) k.box([c, Y, 0], [2 * w, 0.08, 0.6], k.white);
  k.line([-1.9, 0.34, 0], [-1.9, 1.86, 0], k.cyan, 0.05);
  k.line([0.95 - X, 0.34, 0], [0.95, 1.86, 0], k.amber, 0.05);
  k.line([0.95, 1.86, 0], [0.95 + X, 0.34, 0], k.amber, 0.05);
  k.box([-2.4 + 0.325, -0.7, 0], [0.65, 0.35, 0.4], k.cyan);
  k.box([-2.4 + 0.325 * g, -1.4, 0], [0.65 * g, 0.35, 0.4], k.amber);
};
export const mount = (ctx) => graph(ctx, [0, 0.99, 0.6, 0.01], evaluate, { key, draw });
