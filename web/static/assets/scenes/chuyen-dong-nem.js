import { graph } from '../js/diagram.js';

export const evaluate = (a) => (100 * Math.sin((2 * a * Math.PI) / 180)) / 9.8;
export const key = [
  "Đường cam là quỹ đạo quả bóng, mũi tên hồng là hướng ném. Các hạt cách nhau những khoảng thời gian bằng nhau.",
  "The amber curve is the ball’s path and the pink arrow the launch direction. Beads are equally spaced in time.",
];
const draw = (k, { x, y, u, v }) => {
  const a = (x * Math.PI) / 180, c = Math.cos(a), s = Math.sin(a), T = (20 * s) / 9.8, m = 0.46;
  const at = (t) => [-2.35 + m * 10 * c * t, -1.8 + m * (10 * s * t - 4.9 * t * t), 0];
  k.line([-2.5, -1.88, 0], [2.6, -1.88, 0], k.white, 0.03);
  if (T > 1e-6) { k.path((t) => at(t * T), k.amber, 0.035, 48); for (let i = 0; i <= 8; i++) k.dot(at((T * i) / 8), 0.09, k.cyan); }
  k.line([-2.35, -1.8, 0], [-2.35 + 0.9 * c, -1.8 + 0.9 * s, 0], k.pink, 0.05);
};
export const mount = (ctx) => graph(ctx, [0, 90, 45, 1], evaluate, { key, draw });
