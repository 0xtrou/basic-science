import { graph } from '../js/diagram.js';

export const evaluate = (n) => 28 * n;
export const key = [
  'Mỗi hạt ứng với 250 mắt xích –CH₂–CH₂–. Mạch dài hơn thì cuộn rối hơn; đường cuộn chỉ minh họa.',
  'Each bead stands for 250 –CH₂–CH₂– units. Longer chains tangle more; the coil shape is schematic.',
];
const draw = (k, { x, y, u, v }) => {
  const p = (i) => [1.9 * Math.sin(i * 0.31) * Math.cos(i * 0.047), 1.5 * Math.sin(i * 0.23 + 1), 1.4 * Math.cos(i * 0.19) * Math.cos(i * 0.031)];
  for (let i = 0; i < 4 * x; i++) {
    k.dot(p(i), 0.085, i % 2 ? k.cyan : k.amber);
    if (i) k.line(p(i - 1), p(i), k.white, 0.022);
  }
};
export const mount = (ctx) => graph(ctx, [1, 50, 10, 1], evaluate, { key, draw });
