import { graph } from '../js/diagram.js';

export const evaluate = (s) => (100 * s) / (s + 2);
export const key = [
  'Hai mươi khối xanh là enzim. Khối có hạt cam đang giữ cơ chất; phần enzim bận đúng bằng v / Vmax.',
  'Twenty blue blocks are enzymes. Those holding an amber bead are busy with substrate; the busy share equals v / Vmax.',
];
const draw = (k, { x, y, u, v }) => {
  for (let i = 0; i < 20; i++) {
    const X = (i % 5) * 1.05 - 2.1, Y = Math.floor(i / 5) * 0.95 - 1.5;
    for (const s of [-1, 1]) k.box([X + s * 0.24, Y, 0], [0.2, 0.5, 0.5], k.blue);
    k.box([X, Y - 0.2, 0], [0.4, 0.14, 0.5], k.blue);
    if ((i * 7) % 20 < Math.round(y / 5)) k.ball([X, Y + 0.05, 0], 0.15, k.amber);
  }
  for (let i = 0; i < 6 * x; i++) k.dot([5 * ((i * 71) % 120) / 120 - 2.5, 4 * ((i * 47) % 120) / 120 - 1.9, 0.9 + 0.6 * ((i * 13) % 10) / 10], 0.05, k.amber);
};
export const mount = (ctx) => graph(ctx, [0, 20, 2, 0.1], evaluate, { key, draw });
