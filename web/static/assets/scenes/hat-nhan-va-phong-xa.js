import { graph } from '../js/diagram.js';

export const evaluate = (n) => 100 * 0.5 ** n;
export const key = [
  'Mỗi chấm là một hạt nhân trong 256 hạt. Chấm cam chưa phân rã, chấm xanh sẫm đã phân rã. Hạt nào rã trước là ngẫu nhiên, ở đây xếp cố định để dễ xem.',
  'Each dot is one of 256 nuclei. Amber ones have not decayed, dark blue ones have. Which nucleus goes first is random; here the order is fixed for display.',
];
const draw = (k, { x, y, u, v }) => {
  const alive = Math.round(256 * y / 100);
  for (let i = 0; i < 256; i++) k.dot([(i % 16) * 0.3 - 2.25, Math.floor(i / 16) * 0.24 - 1.6, 0], (i * 149) % 256 < alive ? 0.11 : 0.06, (i * 149) % 256 < alive ? k.amber : k.blue);
};
export const mount = (ctx) => graph(ctx, [0, 8, 3, 0.1], evaluate, { key, draw });
