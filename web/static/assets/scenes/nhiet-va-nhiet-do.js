import { graph } from '../js/diagram.js';

export const evaluate = (q) => q <= 21 ? -10 + q / 2.1 : q <= 355 ? 0 : q <= 775 ? (q - 355) / 4.2 : 100;
export const key = [
  'Cột hồng là nhiệt kế. Hạt xanh đứng thành lưới khi còn là đá, chảy lỏng rồi bay lên khi hóa hơi. Dao động của hạt chỉ minh họa.',
  'The pink column is the thermometer. Blue particles sit in a lattice as ice, loosen as water and rise as steam. Particle motion is schematic.',
];
const draw = (k, { x, y, u, v }) => {
  const melted = Math.min(1, Math.max(0, (x - 21) / 334)), steam = Math.max(0, (x - 775) / 2260);
  k.line([-2.2, -1.6, 0], [-2.2, 2, 0], k.white, 0.11);
  k.line([-2.2, -1.6, 0.08], [-2.2, -1.55 + 3.4 * v, 0.08], k.pink, 0.09);
  k.ball([-2.2, -1.7, 0], 0.22, k.pink);
  for (let i = 0; i < 180; i++) {
    const a = i % 6, b = Math.floor(i / 36), c = Math.floor(i / 6) % 6, w = Math.sin(i * 12.9898) * 0.3 * melted;
    const gone = (i * 37) % 180 < steam * 180;
    k.dot([a * 0.42 - 0.6 + w, gone ? 0.9 + ((i * 53) % 100) / 80 : b * 0.42 - 1.6 + w * 0.4, c * 0.42 - 1 + w], 0.1, gone ? k.white : i < melted * 180 ? k.cyan : k.blue);
  }
  k.box([0.45, -1.95, 0], [2.8, 0.14, 2.6], k.amber);
};
export const mount = (ctx) => graph(ctx, [0, 3000, 565, 5], evaluate, { key, draw });
