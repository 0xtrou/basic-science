import { graph } from '../js/diagram.js';

export const evaluate = (E) => 30 * Math.log10(1 + E / 100);
export const key = [
  "Mỗi cột là số bản sao sau một chu kì PCR trên thang logarit. Vạch trắng là mức nhân đôi hoàn hảo sau 30 chu kì.",
  "Each column is the number of copies after one PCR cycle on a logarithmic scale. The white line is perfect doubling after 30 cycles.",
];
const draw = (k, { x, y, u, v }) => {
  const s = 3.2 / (30 * Math.log10(2));
  for (let i = 1; i <= 30; i++) { const h = Math.max(0.04, s * (i / 30) * y); k.box([-2.45 + 0.158 * i, -1.8 + h / 2, 0], [0.11, h, 0.5], i === 30 ? k.pink : k.amber); }
  k.line([-2.5, 1.4, 0.3], [2.5, 1.4, 0.3], k.white, 0.025);
  for (const q of [0, Math.PI]) k.path((t) => [-2.3 + 2.2 * t, 1 + 0.17 * Math.cos(t * 18 + q), -0.4 + 0.17 * Math.sin(t * 18 + q)], q ? k.cyan : k.blue, 0.028, 80);
};
export const mount = (ctx) => graph(ctx, [0, 100, 90, 1], evaluate, { key, draw });
