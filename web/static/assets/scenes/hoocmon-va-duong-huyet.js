import { graph } from '../js/diagram.js';

export const evaluate = (c) => 0.9 * c;
export const key = [
  "Mạch máu hồng chứa hạt đường trắng, mỗi hạt là 0.1 g. Hai mũi tên nhắc rằng insulin kéo xuống, glucagon đẩy lên.",
  "The pink vessel holds white sugar beads of 0.1 g each. The two arrows recall that insulin pulls the level down and glucagon pushes it up.",
];
const draw = (k, { x, y, u, v }) => {
  const n = Math.round(10 * y);
  for (const X of [-2.3, -1.15, 0, 1.15, 2.3]) k.path((t) => [X, 0.2 + 0.95 * Math.cos(t * 2 * Math.PI), 0.95 * Math.sin(t * 2 * Math.PI)], k.pink, 0.03, 40);
  for (let i = 0; i < n; i++) { const r = 0.75 * Math.sqrt(((i * 47) % 180) / 180), a = i * 2.4; k.dot([-2.2 + (4.4 * ((i * 97) % 180)) / 180, 0.2 + r * Math.cos(a), r * Math.sin(a)], 0.065, k.white); }
  k.line([-1, -1, 0], [-1, -1.8, 0], k.cyan, 0.05); k.ball([-1, -1.8, 0], 0.11, k.cyan);
  k.line([1, -1.8, 0], [1, -1, 0], k.amber, 0.05); k.ball([1, -1, 0], 0.11, k.amber);
};
export const mount = (ctx) => graph(ctx, [2, 20, 5, 0.5], evaluate, { key, draw });
