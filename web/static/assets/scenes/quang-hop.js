import { graph } from '../js/diagram.js';

export const evaluate = (i) => (30 * i) / (i + 200) - 2;
export const key = [
  'Số tia vàng cam theo cường độ sáng. Hạt trắng rời lá là oxi thải ra; khi quá tối, lá hô hấp nhiều hơn quang hợp và hạt hồng CO₂ thoát ra.',
  'Amber rays follow light intensity. White beads leaving the leaf are oxygen released; when it is too dark, respiration wins and pink CO₂ beads leave instead.',
];
const draw = (k, { x, y, u, v }) => {
  for (let i = -8; i <= 8; i++) {
    const w = 0.9 * Math.sqrt(1 - (i / 8.5) ** 2);
    k.box([i * 0.26, -0.8, 0], [0.25, 0.1, 2 * w], 0x2fae57);
  }
  k.line([-2.6, -0.8, 0], [2.3, -0.72, 0], k.white, 0.03);
  const rays = Math.round(16 * u);
  for (let i = 0; i < rays; i++) k.line([-2.2 + (i % 8) * 0.55 + 0.5, 2.2, i < 8 ? -0.3 : 0.3], [-2.2 + (i % 8) * 0.55, -0.7, i < 8 ? -0.3 : 0.3], k.amber, 0.02);
  for (let i = 0; i < Math.round(Math.abs(y) * 1.5); i++) k.dot([3.6 * ((i * 17) % 40) / 40 - 1.8, 1.8 * ((i * 23) % 40) / 40 - 0.4, 0.9 + (i % 3) * 0.2], 0.08, y > 0 ? k.white : k.pink);
};
export const mount = (ctx) => graph(ctx, [0, 2000, 200, 10], evaluate, { key, draw });
