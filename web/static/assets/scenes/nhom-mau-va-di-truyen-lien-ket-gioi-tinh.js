import { graph } from '../js/diagram.js';

export const evaluate = (p) => (p * p) / 100;
export const key = [
  "Bảng trái là 400 nam, bảng phải là 400 nữ. Hạt hồng là người mù màu theo mô hình, làm tròn tới người gần nhất.",
  "The left board is 400 men, the right one 400 women. Pink beads are colour-blind people in the model, rounded to the nearest person.",
];
const draw = (k, { x, y, u, v }) => {
  [[-2.5, x], [0.35, y]].forEach(([X, p], s) => {
    const n = Math.round(4 * p);
    for (let i = 0; i < 400; i++) k.dot([X + (i % 20) * 0.115, -1.6 + Math.floor(i / 20) * 0.16, 0], 0.045, (i * 171) % 400 < n ? k.pink : s ? k.cyan : k.white);
  });
};
export const mount = (ctx) => graph(ctx, [0, 20, 8, 0.5], evaluate, { key, draw });
