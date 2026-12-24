import { graph } from '../js/diagram.js';

export const evaluate = (t) => 2 ** (t / 20);
export const key = [
  'Mỗi que là một vi khuẩn, bắt đầu từ một. Cứ 20 phút số que gấp đôi; giữa hai lần chia, hình làm tròn xuống.',
  'Each rod is one bacterium, starting from one. The count doubles every 20 minutes; between divisions the picture rounds down.',
];
const draw = (k, { x, y, u, v }) => {
  const n = Math.floor(y + 1e-9), w = Math.ceil(Math.sqrt(n));
  k.ring(2.3, -1.2, k.white, 0.03);
  for (let i = 0; i < n; i++) {
    const X = ((i % w) - (w - 1) / 2) * 0.42, Z = (Math.floor(i / w) - (w - 1) / 2) * 0.42, a = i * 1.3;
    k.line([X - 0.13 * Math.cos(a), -1.05, Z - 0.13 * Math.sin(a)], [X + 0.13 * Math.cos(a), -1.05, Z + 0.13 * Math.sin(a)], i % 2 ? k.cyan : k.amber, 0.075);
  }
};
export const mount = (ctx) => graph(ctx, [0, 120, 60, 5], evaluate, { key, draw });
