import { graph } from '../js/diagram.js';

export const evaluate = x => Math.exp(x);
export function mount(ctx) {
  return graph(ctx, [0,3,1,0.1], evaluate);
}
