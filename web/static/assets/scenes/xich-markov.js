import { graph } from '../js/diagram.js';

export const evaluate = (n) => 2 / 3 + 0.4 ** n / 3;
export const key = [
  "Mỗi cột là một ngày: phần cam là xác suất nắng, phần xanh là xác suất mưa. Vạch trắng là mức cân bằng 2/3.",
  "Each column is a day: amber is the chance of sun, blue the chance of rain. The white line is the balance level of 2/3.",
];
const draw = (k, { x, y, u, v }) => {
  const H = 3.4;
  for (let i = 0; i <= x; i++) {
    const p = 2 / 3 + 0.4 ** i / 3, X = -2.4 + 0.32 * i;
    k.box([X, -1.8 + (H * p) / 2, 0], [0.24, H * p, 0.5], k.amber);
    if (p < 1) k.box([X, -1.8 + H * p + (H * (1 - p)) / 2, 0], [0.24, H * (1 - p), 0.5], k.blue);
  }
  k.line([-2.6, -1.8 + (H * 2) / 3, 0.32], [2.6, -1.8 + (H * 2) / 3, 0.32], k.white, 0.025);
};
export const mount = (ctx) => graph(ctx, [0, 15, 3, 1], evaluate, { key, draw });
