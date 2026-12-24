import { graph } from '../js/diagram.js';

export const evaluate = (n) => Math.floor(n / 3) - 1;
export const key = [
  'Mỗi vạch là một bazơ, cứ ba vạch cùng màu là một bộ ba. Hạt cam phía trên là axit amin. Bộ ba đủ cuối cùng màu hồng là tín hiệu dừng, không mã hóa axit amin.',
  'Each bar is one base; three bars of one colour make a codon. Amber beads above are amino acids. The last complete codon, pink, is the stop signal and codes for none.',
];
const draw = (k, { x, y, u, v }) => {
  const codons = Math.floor(x / 3), X = (i) => -2.5 + 5 * (i + 0.5) / 60;
  for (let i = 0; i < x; i++) {
    const c = Math.floor(i / 3);
    k.box([X(i), -0.9, 0], [0.055, 0.7, 0.3], c === codons - 1 ? k.pink : c >= codons ? k.white : c % 2 ? k.blue : k.cyan);
  }
  k.line([-2.5, -1.28, 0], [X(x - 1), -1.28, 0], k.white, 0.03);
  for (let c = 0; c < y; c++) {
    const p = (j) => [X(3 * j + 1), 0.6 + 0.35 * Math.sin(j * 0.9), 0.3 * Math.cos(j * 0.9)];
    k.ball(p(c), 0.13, k.amber);
    if (c) k.line(p(c - 1), p(c), k.white, 0.03);
  }
};
export const mount = (ctx) => graph(ctx, [6, 60, 30, 1], evaluate, { key, draw });
