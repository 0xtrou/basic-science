import { graph } from '../js/diagram.js';

export const evaluate = x => (x+1)*(2*x+1)/(6*x*x);
export function mount(ctx) {
  return graph(ctx, [1,60,4,1], evaluate);
}
