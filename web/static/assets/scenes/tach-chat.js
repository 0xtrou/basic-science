import { graph } from '../js/diagram.js';

export const evaluate = (n) => 100 / 4 ** n;
export const key = [
  "Phễu xanh là lớp nước, hạt cam là 256 phần chất còn trong nước. Mỗi lần chiết lấy đi ba phần tư số còn lại, hạt hồng là phần đã lấy ra.",
  "The blue funnel is the water, amber beads are the substance left in it out of 256. Each extraction takes three quarters of what remains; pink beads have been removed.",
];
const draw = (k, { x, y, u, v }) => {
  const n = Math.round(256 / 4 ** x);
  for (const r of [[1.1, 1.6], [0.9, 0.4], [0.5, -0.8]]) k.path((t) => [-1.2 + r[0] * Math.cos(t * 2 * Math.PI), r[1], r[0] * Math.sin(t * 2 * Math.PI)], k.blue, 0.025, 40);
  for (let i = 0; i < 256; i++) {
    const left = i < n, a = i * 2.4, h = ((i * 37) % 256) / 256;
    if (left) k.dot([-1.2 + (0.35 + 0.5 * h) * ((i % 7) / 7) * Math.cos(a), -0.7 + 2 * h, (0.35 + 0.5 * h) * ((i % 7) / 7) * Math.sin(a)], 0.06, k.amber);
    else k.dot([0.9 + (i % 12) * 0.14, -1.8 + Math.floor(i / 12) * 0.14, 0], 0.055, k.pink);
  }
};
export const mount = (ctx) => graph(ctx, [0, 6, 2, 1], evaluate, { key, draw });
