import { graph } from '../js/diagram.js';

export const evaluate = (a) => 2 * 1.51 * Math.cos((a * Math.PI) / 360);
export const key = [
  "Cầu hồng là oxi, hai cầu trắng là hiđro. Mũi tên cam là độ phân cực của cả phân tử, biến mất khi phân tử thẳng.",
  "The pink sphere is oxygen, the two white ones hydrogen. The amber arrow is the whole molecule’s dipole and vanishes when the molecule is straight.",
];
const draw = (k, { x, y, u, v }) => {
  const a = (x * Math.PI) / 360, o = [0, 0.6, 0];
  k.ball(o, 0.55, k.pink);
  for (const s of [-1, 1]) { const H = [s * 1.5 * Math.sin(a), 0.6 - 1.5 * Math.cos(a), 0]; k.line(o, H, k.cyan, 0.08); k.ball(H, 0.34, k.white); }
  if (y > 1e-3) { k.line([0, -1.9, 0.6], [0, -1.9 + 0.95 * y, 0.6], k.amber, 0.06); k.ball([0, -1.9 + 0.95 * y, 0.6], 0.12, k.amber); }
};
export const mount = (ctx) => graph(ctx, [90, 180, 104.5, 0.5], evaluate, { key, draw });
