import { graph } from '../js/diagram.js';

export const evaluate = (m) => 0.44 * m;
export const key = [
  "Bên trái là đá vôi đưa vào lò. Bên phải, khối cam là vôi sống còn lại, khối hồng là khí CO₂ bay đi, cùng thang khối lượng.",
  "On the left, limestone going into the kiln. On the right, amber is the quicklime left and pink the CO₂ that escapes, on the same mass scale.",
];
const draw = (k, { x, y, u, v }) => {
  const s = 3.3 / 2000;
  if (x) { k.box([-1.5, -1.8 + (s * x) / 2, 0], [1.1, s * x, 1], k.white);
    k.box([1.1, -1.8 + (s * (x - y)) / 2, 0], [1.1, s * (x - y), 1], k.amber);
    k.box([1.1, -1.7 + s * (x - y) + (s * y) / 2, 0], [1.1, s * y, 1], k.pink); }
  k.line([-0.65, -0.4, 0], [0.2, -0.4, 0], k.cyan, 0.05); k.ball([0.2, -0.4, 0], 0.11, k.cyan);
};
export const mount = (ctx) => graph(ctx, [0, 2000, 1000, 50], evaluate, { key, draw });
