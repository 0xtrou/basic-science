import { graph } from '../js/diagram.js';

export const evaluate = (b) => 0.07 * b;
export const key = [
  'Hai vòng tuần hoàn gặp nhau ở tim: vòng nhỏ qua phổi phía trên, vòng lớn qua cơ thể phía dưới. Số hạt theo lưu lượng máu. Màu xanh là máu nghèo oxi theo quy ước vẽ.',
  'Two loops meet at the heart: the upper one through the lungs, the lower one through the body. Bead count follows blood flow. Blue marks oxygen-poor blood by drawing convention.',
];
const draw = (k, { x, y, u, v }) => {
  const n = Math.round(4 * y);
  for (const [cy, r, s] of [[0.95, 0.85, 1], [-0.85, 1.05, -1]]) {
    const p = (t) => [1.5 * r * Math.sin(t * 6.2832), cy - s * r * Math.cos(t * 6.2832), 0];
    k.path(p, k.white, 0.02);
    for (let i = 0; i < n; i++) k.dot(p((i + 0.5) / n), 0.08, (i + 0.5) / n < 0.5 ? k.blue : k.pink);
  }
  k.ball([0, 0.12, 0], 0.36, k.pink);
  for (const X of [-0.4, 0.4]) k.ball([X, 1.85, 0], 0.28, k.white);
};
export const mount = (ctx) => graph(ctx, [40, 180, 75, 1], evaluate, { key, draw });
