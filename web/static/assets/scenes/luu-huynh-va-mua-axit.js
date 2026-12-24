import { graph } from '../js/diagram.js';

export const evaluate = (p) => -Math.log10(Math.sqrt(0.034 * 4.3e-7 * p * 1e-6));
export const key = [
  "Giọt mưa rơi qua không khí có hạt trắng là CO₂, mỗi hạt ứng với 5 ppm. Hạt hồng trong giọt là H⁺, nhiều hơn khi CO₂ tăng.",
  "Raindrops fall through air where each white bead stands for 5 ppm of CO₂. Pink beads in the drops are H⁺, more of them as CO₂ rises.",
];
const draw = (k, { x, y, u, v }) => {
  const n = Math.round(x / 5), h = Math.round((10 ** -y) * 4e6);
  for (let i = 0; i < n; i++) k.dot([-2.4 + 4.8 * ((i * 0.618034) % 1), -0.1 + 2 * ((i * 0.754878) % 1), -0.9 + 1.8 * ((i * 0.56984) % 1)], 0.045, k.white);
  for (const [X, Y] of [[-1.5, -1], [0, -1.2], [1.5, -0.9]]) {
    for (let j = 0; j < 9; j++) { const b = (j / 9) * Math.PI; k.path((t) => { const w = t * 2 * Math.PI, r = 0.46 * Math.sin(w / 2) * Math.sin(w / 2) ; return [X + r * Math.sin(w) * Math.cos(b) * 1.6, Y + 0.55 * Math.cos(w / 1), r * Math.sin(w) * Math.sin(b) * 1.6]; }, k.blue, 0.018, 28); }
    for (let i = 0; i < h; i++) k.dot([X + 0.3 * Math.cos(i * 2.4) * Math.sqrt((i + 0.5) / h), Y - 0.22 + 0.2 * Math.sin(i * 2.4) * Math.sqrt((i + 0.5) / h), 0.1], 0.06, k.pink);
  }
};
export const mount = (ctx) => graph(ctx, [180, 1000, 420, 10], evaluate, { key, draw });
