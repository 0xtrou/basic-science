import { graph } from '../js/diagram.js';

export const evaluate = (d) => (0.04 * 20) / (d / 100);
export const key = [
  "Khối giữa là tấm xốp, dày theo thanh trượt. Bên hồng ấm, bên xanh lạnh. Số hạt cam đi qua tỉ lệ với công suất nhiệt.",
  "The middle slab is the foam, as thick as the slider says. Pink is the warm side, blue the cold. Amber beads crossing match the heat flow.",
];
const draw = (k, { x, y, u, v }) => {
  const w = x * 0.12, n = Math.round(y);
  k.box([0, -0.2, 0], [w, 3.2, 1.6], k.white);
  k.box([-w / 2 - 0.05, -0.2, 0], [0.08, 3.2, 1.6], k.pink);
  k.box([w / 2 + 0.05, -0.2, 0], [0.08, 3.2, 1.6], k.blue);
  for (let i = 0; i < n; i++) k.dot([w / 2 + 0.25 + ((i * 7) % 10) * 0.11, -1.6 + ((i * 13) % 29) * 0.1, ((i * 5) % 7) * 0.2 - 0.6], 0.07, k.amber);
};
export const mount = (ctx) => graph(ctx, [1, 20, 5, 0.5], evaluate, { key, draw });
