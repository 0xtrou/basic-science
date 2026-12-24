import { graph } from '../js/diagram.js';

export const evaluate = (n) => {
  let s = 0;
  for (let k = 0; k < n; k++) s += (k % 2 ? -1 : 1) / (2 * k + 1);
  return (4 / Math.PI) * s;
};
export const key = [
  "Khung trắng là sóng vuông, đường cam là tổng của n sóng sin. Hạt hồng là giá trị ở chính giữa đỉnh phẳng.",
  "The white frame is the square wave, the amber curve the sum of n sines. The pink bead is the value in the middle of the flat top.",
];
const draw = (k, { x, y, u, v }) => {
  const s = (t) => { let a = 0; for (let j = 1; j <= x; j++) a += Math.sin((2 * j - 1) * t) / (2 * j - 1); return (4 / Math.PI) * a; };
  const X = (t) => -2.4 + (4.8 * t) / (2 * Math.PI), h = 1.25;
  [[0, h], [Math.PI, -h]].forEach(([a, Y]) => k.line([X(a), Y, 0], [X(a + Math.PI), Y, 0], k.white, 0.025));
  for (const a of [0, Math.PI, 2 * Math.PI]) k.line([X(a), -h, 0], [X(a), h, 0], k.white, 0.025);
  k.path((t) => [X(t * 2 * Math.PI), h * s(t * 2 * Math.PI), 0.05], k.amber, 0.035, 400);
  k.ball([X(Math.PI / 2), h * y, 0.08], 0.12, k.pink);
};
export const mount = (ctx) => graph(ctx, [1, 40, 5, 1], evaluate, { key, draw });
