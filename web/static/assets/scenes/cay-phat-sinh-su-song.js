import { graph } from '../js/diagram.js';

export const evaluate = (d) => d / 2;
export const key = [
  "Hai nhánh cam và xanh tách ra từ tổ tiên hồng. Chiều cao chỗ tách là thời gian đã trôi qua, hạt trắng là các vị trí ADN khác nhau.",
  "The amber and cyan branches split from the pink ancestor. The height of the fork is time gone by; white beads are differing DNA sites.",
];
const draw = (k, { x, y, u, v }) => {
  const top = 1.7, h = 0.64 * y, Y = top - h;
  k.line([0, -1.85, 0], [0, Y, 0], k.white, 0.06);
  const w = Math.min(1.7, 0.4 + 0.4 * h);
  if (h) { k.line([-w, Y, 0], [w, Y, 0], k.white, 0.05); k.line([-w, Y, 0], [-w, top, 0], k.amber, 0.07); k.line([w, Y, 0], [w, top, 0], k.cyan, 0.07); }
  k.ball([0, Y, 0], 0.15, k.pink);
  k.ball([-w, top, 0], 0.22, k.amber); k.ball([w, top, 0], 0.22, k.cyan);
  const n = Math.round(10 * x);
  for (let i = 0; i < n; i++) k.dot([-2.2 + (i % 10) * 0.12 + (i % 2 ? 3.3 : 0), -0.6 - Math.floor(i / 10) * 0.12, 0.3], 0.04, k.white);
};
export const mount = (ctx) => graph(ctx, [0, 10, 2, 0.1], evaluate, { key, draw });
