import { graph } from '../js/diagram.js';

export const evaluate = (T) => 100 * (1 - 300 / T);
export const key = [
  "Khối hồng là nguồn nóng, khối xanh là nguồn lạnh. Dòng nhiệt chia đôi: phần cam thành công, phần xanh buộc phải thải ra.",
  "The pink block is the hot side, the blue block the cold side. Heat splits in two: amber becomes work, the blue part must be thrown away.",
];
const draw = (k, { x, y, u, v }) => {
  const e = y / 100, W = 1.5;
  k.box([-0.6, 1.6, 0], [2.4, 0.5, 0.8], k.pink);
  k.box([-0.6, -1.65, 0], [2.4, 0.5, 0.8], k.blue);
  k.path((t) => [-0.6 + 0.95 * Math.cos(t * 2 * Math.PI), 0.1 + 0.42 * Math.sin(t * 2 * Math.PI), 0], k.white, 0.04, 60);
  k.box([-0.6, 0.94, 0], [W, 0.7, 0.25], k.pink);
  k.box([-0.6, -0.87, 0], [W * (1 - e), 0.9, 0.25], k.blue);
  if (e > 0) { k.box([1.2, 0.1, 0], [1.5, W * e, 0.25], k.amber); k.ball([2.15, 0.1, 0], 0.18, k.amber); }
};
export const mount = (ctx) => graph(ctx, [300, 1500, 600, 10], evaluate, { key, draw });
