import { graph } from '../js/diagram.js';

export const evaluate = (V) => (8.314 * 300) / V;
export const key = [
  'Cùng 120 hạt khí trong xi lanh. Pit tông cam hạ xuống thì khí bị dồn và cột áp suất hồng cao lên.',
  'The same 120 gas particles stay in the cylinder. As the amber piston drops, the gas is squeezed and the pink pressure bar rises.',
];
const draw = (k, { x, y, u, v }) => {
  const h = 3.4 * x / 60, r = 1.2;
  k.ring(r, -1.6, k.white);
  k.ring(r, 1.9, k.white);
  for (let i = 0; i < 12; i++) k.line([r * Math.cos(i * 0.5236), -1.6, r * Math.sin(i * 0.5236)], [r * Math.cos(i * 0.5236), 1.9, r * Math.sin(i * 0.5236)], k.blue, 0.012);
  for (let i = 0; i < 120; i++) {
    const a = i * 2.4, R = 1.05 * Math.sqrt((i + 0.5) / 120);
    k.dot([R * Math.cos(a), -1.52 + (h - 0.16) * ((i * 47) % 120) / 120, R * Math.sin(a)], 0.055, k.cyan);
  }
  k.box([0, -1.6 + h + 0.06, 0], [1.65, 0.12, 1.65], k.amber);
  k.line([0, -1.5 + h, 0], [0, 2.3, 0], k.amber, 0.06);
  k.box([2.2, -1.6 + 1.7 * v, 0], [0.4, 0.05 + 3.4 * v, 0.4], k.pink);
};
export const mount = (ctx) => graph(ctx, [10, 60, 25, 0.5], evaluate, { key, draw });
