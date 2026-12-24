import { graph } from '../js/diagram.js';

export const evaluate = (t) => 2 ** ((t - 20) / 10);
export const key = [
  'Số hạt cam là số va chạm có hiệu quả, tăng theo tốc độ phản ứng. Vệt dài hơn nghĩa là hạt chạy nhanh hơn; độ dài vệt chỉ minh họa.',
  'Amber particles count effective collisions and grow with the rate. Longer trails mean faster particles; trail length is schematic.',
];
const draw = (k, { x, y, u, v }) => {
  const hot = Math.round(2 * y), len = 0.12 + 0.35 * u;
  for (let i = 0; i < 160; i++) {
    const p = [4.6 * ((i * 71) % 160) / 160 - 2.3, 3.4 * ((i * 47) % 160) / 160 - 1.7, 2 * i / 160 - 1], a = i * 2.4, c = (i * 59) % 160 < hot ? k.amber : k.cyan;
    k.dot(p, 0.07, c);
    k.line(p, [p[0] - len * Math.cos(a), p[1] - len * Math.sin(a), p[2]], c, 0.012);
  }
};
export const mount = (ctx) => graph(ctx, [0, 80, 50, 1], evaluate, { key, draw });
