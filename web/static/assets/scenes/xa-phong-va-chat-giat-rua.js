import { graph } from '../js/diagram.js';

export const evaluate = (m) => (1000 * m * 120) / 890;
export const key = [
  "Giọt dầu cam được các phân tử xà phòng bao quanh: đầu xanh ưa nước quay ra ngoài, đuôi trắng cắm vào dầu. Cột hồng là lượng NaOH cần dùng.",
  "Soap molecules surround the amber oil drop: cyan water-loving heads face out, white tails point into the oil. The pink column is the NaOH needed.",
];
const draw = (k, { x, y, u, v }) => {
  k.ball([-0.7, 0, 0], 0.75, k.amber);
  for (let i = 0; i < 70; i++) {
    const h = 1 - (2 * (i + 0.5)) / 70, r = Math.sqrt(1 - h * h), a = i * 2.39996, d = [r * Math.cos(a), h, r * Math.sin(a)];
    const at = (R) => [-0.7 + R * d[0], R * d[1], R * d[2]];
    k.line(at(0.7), at(1.35), k.white, 0.02);
    k.dot(at(1.42), 0.09, k.cyan);
  }
  if (v) k.box([2.1, -1.9 + 1.7 * v, 0], [0.5, 3.4 * v, 0.5], k.pink);
};
export const mount = (ctx) => graph(ctx, [0, 5, 1, 0.1], evaluate, { key, draw });
