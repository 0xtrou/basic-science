import { graph } from '../js/diagram.js';

export const evaluate = (x) => 12 + 15 * x;
export const key = [
  "Khối trắng là giá mở cửa không đổi, chồng khối cam là tiền theo quãng đường. Đường xanh là đồ thị của cước xe.",
  "The white block is the fixed starting fee, the amber stack the cost of distance. The cyan line is the fare graph.",
];
const draw = (k, { x, y, u, v }) => {
  const h = (n) => n / 85;
  k.line([-2.4, -1.9 + h(12), 0], [2.4, -1.9 + h(312), 0], k.cyan, 0.04);
  const X = -2.4 + 4.8 * u;
  k.box([X, -1.9 + h(12) / 2, 0], [0.45, h(12), 0.45], k.white);
  if (x) k.box([X, -1.9 + h(12) + h(15 * x) / 2, 0], [0.4, h(15 * x), 0.4], k.amber);
  for (let i = 0; i <= 20; i += 2) k.line([-2.4 + 0.24 * i, -1.95, 0.3], [-2.4 + 0.24 * i, -1.95, 0.6], k.blue);
};
export const mount = (ctx) => graph(ctx, [0, 20, 10, 0.5], evaluate, { key, draw });
