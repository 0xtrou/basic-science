import { graph } from '../js/diagram.js';

export const evaluate = (r) => (8.98755e9 * 1e-12) / (r / 100) ** 2;
export const key = [
  "Hai quả cầu là hai điện tích cùng dấu. Mũi tên hồng là lực đẩy, dài theo căn bậc hai của lực cho dễ nhìn.",
  "The two spheres are like charges. Pink arrows show the repulsion, drawn with the square root of the force so they stay visible.",
];
const draw = (k, { x, y, u, v }) => {
  const X = 0.12 + x * 0.026, L = 0.6 * Math.sqrt(y);
  for (const s of [-1, 1]) {
    k.ball([s * X, 0, 0], 0.13, k.amber);
    k.line([s * X, 0, 0], [s * (X + L), 0, 0], k.pink, 0.045);
    k.ball([s * (X + L), 0, 0], 0.08, k.pink);
    for (let i = 0; i < 8; i++) { const a = (i * Math.PI) / 4; k.line([s * X + 0.2 * Math.cos(a), 0.2 * Math.sin(a), 0], [s * X + 0.45 * Math.cos(a), 0.45 * Math.sin(a), 0], k.cyan, 0.012); }
  }
  k.line([-X, -0.9, 0], [X, -0.9, 0], k.white, 0.025);
};
export const mount = (ctx) => graph(ctx, [5, 50, 10, 1], evaluate, { key, draw });
