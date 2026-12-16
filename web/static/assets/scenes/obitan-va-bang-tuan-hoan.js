import { graph } from '../js/diagram.js';

export const evaluate = x => 2*(2*x+1);
export function mount(ctx) {
  return graph(ctx, [0,5,2,1], evaluate);
}
