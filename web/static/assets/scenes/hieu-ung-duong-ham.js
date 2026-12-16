import { graph } from '../js/diagram.js';

export const evaluate = x => Math.exp(-2*x);
export function mount(ctx) {
  return graph(ctx, [0,4,1,0.1], evaluate);
}
