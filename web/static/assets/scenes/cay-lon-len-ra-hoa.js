import { graph } from '../js/diagram.js';

export const evaluate = (T) => 1000 / (T - 10);
export const key = [
  "Ba cây cùng loại sau 50 ngày ở cùng nhiệt độ bạn chọn: ấm hơn thì cao hơn và gần chín hơn. Hoa cam hiện khi đã đủ tích nhiệt.",
  "Three plants of the same kind after 50 days at your chosen temperature: warmer means taller and closer to ripe. Amber flowers appear once enough heat has built up.",
];
const draw = (k, { x, y, u, v }) => {
  const g = Math.min(1, (50 * (x - 10)) / 1000), h = 0.4 + 3 * g;
  for (const X of [-1.6, 0, 1.6]) {
    k.path((t) => [X + 0.35 * t * t, -1.9 + h * t, 0], 0x2fae57, 0.05, 20);
    for (let i = 1; i <= Math.floor(2 + 6 * g); i++) { const t = i / (3 + 6 * g), s = i % 2 ? 1 : -1; k.line([X + 0.35 * t * t, -1.9 + h * t, 0], [X + 0.35 * t * t + s * 0.4, -1.9 + h * t + 0.18, 0.1], 0x2fae57, 0.05); }
    k.ball([X + 0.35, -1.9 + h, 0], g >= 1 ? 0.24 : 0.1, g >= 1 ? k.amber : 0x2fae57);
  }
};
export const mount = (ctx) => graph(ctx, [15, 30, 20, 0.5], evaluate, { key, draw });
