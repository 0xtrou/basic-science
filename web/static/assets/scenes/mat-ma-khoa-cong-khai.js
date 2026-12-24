import { graph } from '../js/diagram.js';

export const evaluate = (m) => m ** 3 % 33;
export const key = [
  "Vòng trong là 33 tin có thể gửi, vòng ngoài là 33 mã. Tia hồng nối tin m với mã của nó, tia mờ là các tin khác.",
  "The inner ring holds the 33 possible messages, the outer ring the 33 codes. The pink ray joins m to its code; faint rays are the others.",
];
const draw = (k, { x, y, u, v }) => {
  const P = (i, r, z) => [r * Math.sin((2 * Math.PI * i) / 33), 0.1 + r * Math.cos((2 * Math.PI * i) / 33), z];
  for (let i = 0; i < 33; i++) {
    k.dot(P(i, 1, 0.3), i === x ? 0.13 : 0.06, i === x ? k.amber : k.white);
    k.dot(P(i, 1.9, 0), i === y ? 0.15 : 0.07, i === y ? k.pink : k.cyan);
    if (i !== x) k.line(P(i, 1, 0.3), P(i ** 3 % 33, 1.9, 0), k.dark, 0.012);
  }
  k.line(P(x, 1, 0.3), P(y, 1.9, 0), k.pink, 0.045);
};
export const mount = (ctx) => graph(ctx, [0, 32, 7, 1], evaluate, { key, draw });
