import { graph } from '../js/diagram.js';

export const evaluate = (l) => 1.5046 + 4200 / (l * l);
export const key = [
  "Tia trắng vào lăng kính rồi tách màu. Tia đậm là bước sóng bạn chọn. Độ xòe được phóng đại để dễ nhìn.",
  "The white ray enters the prism and splits into colours. The thick ray is your wavelength. The spread is exaggerated to be visible.",
];
const draw = (k, { x, y, u, v }) => {
  const V = [[0, 1.3, 0], [-1.3, -1, 0], [1.3, -1, 0]], In = [-0.65, 0.15, 0];
  V.forEach((p, i) => { for (const z of [-0.35, 0.35]) k.line([p[0], p[1], z], [V[(i + 1) % 3][0], V[(i + 1) % 3][1], z], k.white, 0.025); k.line([p[0], p[1], -0.35], [p[0], p[1], 0.35], k.white, 0.025); });
  k.line([-2.6, -0.45, 0], In, k.white, 0.04);
  const ray = (l, c, r) => { const d = (1.5046 + 4200 / (l * l) - 1.5131) / 0.0178, Y = 0.12 - 0.12 * d; const o = [1.3 - (Y + 1) * (1.3 / 2.3), Y, 0]; k.line(In, o, c, r); k.line(o, [2.6, Y - 0.55 - 0.95 * d, 0], c, r); };
  const hue = (l) => (l < 440 ? 0x8b3dff : l < 490 ? 0x3366ff : l < 565 ? 0x2fae57 : l < 590 ? 0xffe23d : l < 625 ? 0xff9a2e : 0xff3b30);
  for (const l of [410, 460, 530, 578, 605, 690]) ray(l, hue(l), 0.014);
  ray(x, hue(x), 0.05);
};
export const mount = (ctx) => graph(ctx, [400, 700, 589, 1], evaluate, { key, draw });
