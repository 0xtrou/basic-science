import { graph } from './diagram.js';

// Range, quantity, response, model. Numeric values use the units in the labels.
export const labs = {
  'nguyen-tu-electron': [[1, 10, 2, 1], 'Z', 'E₁ (eV)', (x) => -13.6 * x * x],
  'bang-tuan-hoan': [[1, 10, 3, 0.1], 'Zeff', 'rₘₐₓ (a₀)', (x) => 1 / x],
  'lien-ket-hoa-hoc': [[0, 4, 2, 1], 'e⁻', 'BO', (x) => Math.min(x, 4 - x) / 2],
  'kim-loai-dan-dien-va-chat-tro': [[1, 30, 10, 1], 'τ (fs)', 'σ (MS/m)', (x) => 2.395 * x],
  'chuyen-dong-va-luc': [[0, 2, 1, 0.01], 't (s)', 'F (N)', (x) => 6 * x],
  'nang-luong': [[1, 40, 20, 1], 'θ₀ (°)', 'T / T₀', (x) => 1 + ((x * Math.PI) / 180) ** 2 / 16],
  'dong-dien-va-dien-tro': [[0, 10, 5, 0.1], 'I (A)', 'P (W)', (x) => 0.04 * x * x],
  'axit-bazo-muoi': [[1, 9, 5, 0.1], 'pH', 'A⁻ (%)', (x) => 100 / (1 + 10 ** (5 - x))],
  'day-hoat-dong-hoa-hoc': [[-6, 6, 2, 0.1], 'log₁₀ Q', 'E (V)', (x) => 1.1 - (0.05916 * x) / 2],
  'anh-sang-khuc-xa': [[0, 89, 30, 1], 'θ₁ (°)', 'n₁ sin θ₁', (x) => 1.5 * Math.sin((x * Math.PI) / 180)],
  'dien-tu': [[0, 360, 45, 1], 'θ (°)', 'Φ / BA', (x) => Math.cos((x * Math.PI) / 180)],
  'te-bao': [[0, 10, 4, 0.1], 't (s)', 'RMS (μm)', (x) => Math.sqrt(600 * x)],
  'adn-di-truyen': [[0, 1, 0.7, 0.05], 'p', 'Aa', (x) => 2 * x * (1 - x)],
  'chat-ban-dan-va-chip': [[0, 1, 0.5, 0.02], 'n / (n+p)', 'σ (S/m)', (x) => 160 * (0.05 + 0.05 * x)],
};
export function mount(ctx) {
  const [range, first, result, fn] = labs[ctx.canvas.dataset.scene];
  return graph({ ...ctx, t: (key) => (key === 'first' ? first : result) }, range, fn);
}
