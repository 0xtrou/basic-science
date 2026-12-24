import { graph } from '../js/diagram.js';

export const evaluate = (e) => 10000 * (e / 100) ** 3;
export const key = [
  'Bốn tầng từ thực vật lên động vật ăn thịt đầu bảng. Cạnh mỗi tầng theo căn bậc ba năng lượng nên chênh lệch thật còn lớn hơn mắt thấy.',
  'Four levels rise from plants to the top predator. Each edge follows the cube root of energy, so real differences are larger than they look.',
];
const draw = (k, { x, y, u, v }) => {
  for (let i = 0; i < 4; i++) {
    const w = 3.6 * Math.cbrt((x / 100) ** i);
    k.box([0, -1.6 + i * 0.95, 0], [w, 0.8, w * 0.7], [0x2fae57, k.cyan, k.blue, k.amber][i]);
  }
};
export const mount = (ctx) => graph(ctx, [5, 20, 10, 1], evaluate, { key, draw });
