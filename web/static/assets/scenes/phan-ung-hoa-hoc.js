import { graph } from '../js/diagram.js';

export const evaluate = (m) => (m * 40) / 24;
export const key = [
  'Hạt trắng là magie, hạt hồng là oxi lấy vào, bên phải là magie oxit gồm đủ cả hai loại hạt. Mỗi cặp hạt ứng với 2 g magie.',
  'White spheres are magnesium, pink ones the oxygen taken in; on the right, magnesium oxide holds both kinds. Each pair stands for 2 g of magnesium.',
];
const draw = (k, { x, y, u, v }) => {
  const n = Math.round(x / 2);
  k.line([-0.6, 0, 0], [0.5, 0, 0], k.amber, 0.05);
  k.ball([0.55, 0, 0], 0.12, k.amber);
  for (let i = 0; i < n; i++) {
    const a = i % 4, b = Math.floor(i / 4);
    k.dot([-2.5 + a * 0.38, -1.7 + b * 0.28, 0], 0.14, k.white);
    k.dot([-2.5 + a * 0.38, 0.5 + b * 0.28, 0], 0.1, k.pink);
    k.dot([1 + a * 0.45, -1.4 + b * 0.5, 0], 0.14, k.white);
    k.dot([1.2 + a * 0.45, -1.4 + b * 0.5, 0], 0.1, k.pink);
  }
};
export const mount = (ctx) => graph(ctx, [0, 48, 24, 1], evaluate, { key, draw });
