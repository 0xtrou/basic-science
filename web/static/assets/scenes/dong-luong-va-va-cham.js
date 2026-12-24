import { graph } from '../js/diagram.js';

export const evaluate = (m) => 20000 / (1000 + m);
export const key = [
  "Phía sau là trước va chạm: xe trắng 1000 kg lao tới xe cam đứng yên. Phía trước là lúc đã dính nhau. Mũi tên là vận tốc.",
  "At the back is the moment before: the white 1000 kg car runs at the resting amber car. In front they are locked together. Arrows show velocity.",
];
const draw = (k, { x, y, u, v }) => {
  const w = 0.35 + 0.35 * Math.cbrt(x / 1000), car = (X, Z, W, c) => k.box([X, -1.6 + W / 2, Z], [W * 1.3, W, W], c);
  const arrow = (X, Y, Z, V) => { const L = V * 0.085; k.line([X, Y, Z], [X + L, Y, Z], k.pink, 0.05); k.ball([X + L, Y, Z], 0.09, k.pink); };
  car(-1.7, -1.1, 0.7, k.white);
  if (x) car(1.3, -1.1, w, k.amber);
  arrow(-1.7, 0.1, -1.1, 20);
  car(-0.6, 1, 0.7, k.white);
  if (x) car(-0.6 + 0.455 + w * 0.65, 1, w, k.amber);
  arrow(-0.6, 0.1, 1, y);
  k.line([-2.6, -1.62, -1.1], [2.6, -1.62, -1.1], k.blue, 0.03);
  k.line([-2.6, -1.62, 1], [2.6, -1.62, 1], k.blue, 0.03);
};
export const mount = (ctx) => graph(ctx, [0, 4000, 1500, 50], evaluate, { key, draw });
