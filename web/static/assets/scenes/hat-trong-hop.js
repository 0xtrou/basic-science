import { graph } from '../js/diagram.js';

export const evaluate = x => x*x;
export function mount(ctx) {
  return graph(ctx, [1,10,3,1], evaluate);
}
