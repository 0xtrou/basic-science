import { graph } from '../js/diagram.js';

export const evaluate = (V) => 0.2 * V;
export const key = [
  "Ấm nước xanh bên trái, lớp cặn trắng dưới đáy dày theo khối lượng cặn. Bên phải, măng đá và nhũ đá mọc từ cùng chất ấy.",
  "The kettle outline is on the left with white scale thickening at its base. On the right, stalagmite and stalactite are built from the same substance.",
];
const draw = (k, { x, y, u, v }) => {
  for (const h of [-1.8, -0.6, 0.6]) k.path((t) => [-1.3 + Math.cos(t * 2 * Math.PI), h, Math.sin(t * 2 * Math.PI)], k.blue, 0.03, 48);
  for (let i = 0; i < 6; i++) { const a = (i * Math.PI) / 3; k.line([-1.3 + Math.cos(a), -1.8, Math.sin(a)], [-1.3 + Math.cos(a), 0.6, Math.sin(a)], k.blue, 0.015); }
  if (y) k.box([-1.3, -1.8 + 0.4 * v, 0], [1.35, 0.8 * v, 1.35], k.white);
  const L = 0.2 + 1.4 * v;
  for (let i = 0; i < 10; i++) { const t = i / 10, r = 0.34 * (1 - t); k.line([1.5, 1.8 - L * t, 0], [1.5, 1.8 - L * (t + 0.1), 0], k.amber, r); k.line([1.5, -1.9 + L * t, 0], [1.5, -1.9 + L * (t + 0.1), 0], k.amber, r); }
};
export const mount = (ctx) => graph(ctx, [0, 500, 100, 10], evaluate, { key, draw });
