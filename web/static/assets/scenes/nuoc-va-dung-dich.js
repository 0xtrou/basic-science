import { graph } from '../js/diagram.js';

export const evaluate = (m) => (100 * m) / (m + 100);
export const key = [
  'Mỗi hạt trắng là 0,5 g muối tan đều trong 100 g nước. Vạch cam là giới hạn bão hòa 36 g ở 20 °C.',
  'Each white grain is 0.5 g of salt spread through 100 g of water. The amber mark is the 36 g saturation limit at 20 °C.',
];
const draw = (k, { x, y, u, v }) => {
  for (let i = 0; i < 9; i++) k.ring(1.4, -1.8 + i * 0.3, i === 8 ? k.cyan : k.blue, i === 8 ? 0.03 : 0.01);
  for (let i = 0; i < 2 * x; i++) {
    const a = i * 2.4, r = 1.25 * Math.sqrt(((i * 31) % 72 + 0.5) / 72);
    k.dot([r * Math.cos(a), -1.7 + 2.2 * ((i * 43) % 72) / 72, r * Math.sin(a)], 0.06, k.white);
  }
  k.line([2.3, -1.8, 0], [2.3, 1.6, 0], k.blue, 0.02);
  k.box([2.3, -1.8 + 1.7 * u, 0], [0.3, 0.02 + 3.4 * u, 0.3], k.cyan);
  k.line([2, 1.6, 0], [2.6, 1.6, 0], k.amber, 0.05);
};
export const mount = (ctx) => graph(ctx, [0, 36, 25, 1], evaluate, { key, draw });
