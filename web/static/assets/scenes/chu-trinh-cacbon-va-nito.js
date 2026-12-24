import { graph } from '../js/diagram.js';

export const evaluate = (m) => m / 2.124;
export const key = [
  "Cây hút hạt trắng CO₂ từ không khí và giữ cacbon trong thân. 280 hạt trắng là mức trước thời công nghiệp, hạt hồng là phần tăng thêm, mỗi hạt 1 ppm.",
  "The tree takes white CO₂ beads from the air and keeps their carbon in its wood. The 280 white beads are the pre-industrial level and pink ones the rise, 1 ppm each.",
];
const draw = (k, { x, y, u, v }) => {
  k.line([-1.2, -1.8, 0], [-1.2, -0.2, 0], 0x9b6a3c, 0.12);
  for (let i = 0; i < 160; i++) { const h = 1 - (2 * (i + 0.5)) / 160, r = Math.sqrt(1 - h * h), a = i * 2.4; k.dot([-1.2 + 0.85 * r * Math.cos(a), 0.3 + 0.75 * h, 0.85 * r * Math.sin(a)], 0.08, 0x2fae57); }
  k.box([0, -1.88, 0], [5, 0.1, 1.6], 0x9b6a3c);
  const P = (i) => [-2.4 + 4.8 * ((i * 0.618034) % 1), 1.2 + 0.9 * ((i * 0.754878) % 1), -0.8 + 1.6 * ((i * 0.56984) % 1)];
  for (let i = 0; i < 280; i++) k.dot(P(i), 0.035, k.white);
  for (let i = 0; i < Math.round(y); i++) k.dot(P(i + 300), 0.055, k.pink);
  k.box([1.6, -1.8 + (3 * u) / 2 + 0.03, 0], [0.5, 3 * u + 0.01, 0.5], k.amber);
};
export const mount = (ctx) => graph(ctx, [0, 400, 212.4, 0.4], evaluate, { key, draw });
