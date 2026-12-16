import { graph } from '../js/diagram.js';

export const evaluate = x => Math.hypot(x,3);
export function mount(ctx) {
  return graph(ctx, [0,10,4,1], evaluate);
}
