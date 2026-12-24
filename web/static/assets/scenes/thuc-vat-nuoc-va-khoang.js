import { graph } from '../js/diagram.js';

export const evaluate = (d) => 2 * d;
export const key = [
  'Hai khối xanh lá là tế bào hạt đậu quanh một khí khổng. Số hạt nước bay ra theo tốc độ thoát hơi. Mô hình giữ khí khổng mở không đổi.',
  'The two green blocks are guard cells around one stoma. Water beads leaving follow the transpiration rate. The model keeps the stoma opening fixed.',
];
const draw = (k, { x, y, u, v }) => {
  for (const s of [-1, 1]) for (let i = 0; i < 12; i++) {
    const a = -1.3 + 2.6 * i / 11;
    k.ball([s * (0.35 + 0.55 * Math.cos(a)), -0.9, 1.5 * Math.sin(a)], 0.3, 0x2fae57);
  }
  for (let i = 0; i < 30; i++) k.dot([0.25 * Math.sin(i * 2.4), -1.9 + 0.7 * i / 30, 0.5 * Math.cos(i * 2.4)], 0.07, k.cyan);
  for (let i = 0; i < Math.round(10 * y); i++) {
    const h = ((i * 37) % 80) / 80;
    k.dot([(0.3 + 1.4 * h) * Math.sin(i * 2.4), -0.8 + 3 * h, (0.4 + 0.9 * h) * Math.cos(i * 2.4)], 0.065, k.cyan);
  }
};
export const mount = (ctx) => graph(ctx, [0, 4, 1.5, 0.1], evaluate, { key, draw });
