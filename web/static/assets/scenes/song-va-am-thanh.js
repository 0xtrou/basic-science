import { graph } from '../js/diagram.js';

export const evaluate = (f) => 340 / f;
export const key = [
  'Hạt không khí dồn lại rồi giãn ra dọc phương truyền. Khoảng cách giữa hai chỗ dồn là một bước sóng; khung hình dài 5 m.',
  'Air particles bunch and spread along the direction of travel. Two neighbouring bunches are one wavelength apart; the frame is 5 m long.',
];
const draw = (k, { x, y, u, v }) => {
  const n = 100, q = 2 * Math.PI / y;
  for (let i = 0; i < n; i++) {
    const X = (5 * i) / (n - 1), s = X - Math.min(0.12, 0.7 / q) * Math.sin(q * X);
    for (let j = 0; j < 7; j++) k.dot([s - 2.5, j * 0.3 - 0.6, ((i * 7 + j * 13) % 5) * 0.12 - 0.24], 0.032, k.cyan);
  }
  k.box([-2.75, 0.3, 0], [0.16, 2.2, 1.2], k.pink);
  if (y <= 5) {
    k.line([-2.5, -1.3, 0], [y - 2.5, -1.3, 0], k.amber, 0.045);
    for (const X of [-2.5, y - 2.5]) k.line([X, -1.5, 0], [X, -1.1, 0], k.amber, 0.03);
  }
};
export const mount = (ctx) => graph(ctx, [50, 1000, 340, 10], evaluate, { key, draw });
