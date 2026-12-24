import { graph } from '../js/diagram.js';

export const evaluate = (h) => Math.sqrt(398600 / (6371 + h));
export const key = [
  "Quả cầu xanh là Trái Đất, vòng trắng là quỹ đạo vẽ đúng tỉ lệ. Mũi tên hồng là vận tốc, mũi tên cam là lực hấp dẫn.",
  "The blue ball is the Earth and the white ring the orbit, drawn to scale. The pink arrow is velocity, the amber arrow gravity.",
];
const draw = (k, { x, y, u, v }) => {
  const m = 2.1 / 42371, R = m * (6371 + x), a = 0.7;
  k.ball([0, 0, 0], m * 6371, k.blue);
  k.path((t) => [R * Math.cos(t * 2 * Math.PI), R * Math.sin(t * 2 * Math.PI), 0], k.white, 0.015, 120);
  const p = [R * Math.cos(a), R * Math.sin(a), 0], w = 0.14 * y, g = Math.max(0.12, 0.9 * (6371 / (6371 + x)) ** 2) * Math.min(1, R);
  const tip = [p[0] - w * Math.sin(a), p[1] + w * Math.cos(a), 0], down = [p[0] - g * Math.cos(a), p[1] - g * Math.sin(a), 0.35];
  k.ball(p, 0.07, k.white);
  k.line(p, tip, k.pink, 0.03); k.ball(tip, 0.055, k.pink);
  k.line([p[0], p[1], 0.35], down, k.amber, 0.03); k.ball(down, 0.055, k.amber);
};
export const mount = (ctx) => graph(ctx, [200, 36000, 400, 100], evaluate, { key, draw });
