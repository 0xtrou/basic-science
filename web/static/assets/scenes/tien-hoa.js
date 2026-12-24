import { graph } from '../js/diagram.js';

export const evaluate = (n) => 0.5 / (1 + 0.5 * n);
export const key = [
  'Một trăm hạt là 100 bản sao của gen trong quần thể. Hạt cam là alen lặn q, hạt xanh là alen trội p.',
  'The hundred beads are 100 copies of the gene in the population. Amber marks the recessive allele q, blue the dominant allele p.',
];
const draw = (k, { x, y, u, v }) => {
  const n = Math.round(100 * y);
  for (let i = 0; i < 100; i++) k.dot([(i % 10) * 0.46 - 2.07, Math.floor(i / 10) * 0.38 - 1.65, 0], 0.15, (i * 37) % 100 < n ? k.amber : k.blue);
};
export const mount = (ctx) => graph(ctx, [0, 20, 2, 1], evaluate, { key, draw });
