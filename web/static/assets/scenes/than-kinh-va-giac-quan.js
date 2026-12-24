import { graph } from '../js/diagram.js';

export const evaluate = (v) => 1000 / v;
export const key = [
  'Sợi trục dài 1 m, các đốt trắng là bao miêlin. Chấm cam là vị trí xung sau 8 ms.',
  'The axon is 1 m long; white segments are myelin. Amber marks how far the impulse gets in 8 ms.',
];
const draw = (k, { x, y, u, v }) => {
  k.line([-2.5, 0, 0], [2.5, 0, 0], k.cyan, 0.05);
  for (let i = 0; i < 9; i++) k.line([-2.15 + i * 0.52, 0, 0], [-1.8 + i * 0.52, 0, 0], k.white, 0.16);
  k.ball([-2.5, 0, 0], 0.4, k.blue);
  for (let i = 0; i < 7; i++) k.line([-2.5, 0, 0], [-2.5 + 0.8 * Math.cos(1 + i * 0.7), 0.8 * Math.sin(1 + i * 0.7), 0.3 * Math.sin(i * 2)], k.blue, 0.04);
  for (const s of [-1, 0, 1]) {
    k.line([2.5, 0, 0], [2.85, s * 0.4, 0], k.cyan, 0.04);
    k.ball([2.85, s * 0.4, 0], 0.1, k.pink);
  }
  k.ball([-2.5 + 5 * Math.min(1, 0.008 * x), 0, 0], 0.24, k.amber);
};
export const mount = (ctx) => graph(ctx, [1, 120, 100, 1], evaluate, { key, draw });
