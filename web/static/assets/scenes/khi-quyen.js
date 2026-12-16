import { graph } from '../js/diagram.js';

export const evaluate = x => 1013*Math.exp(-x/8);
export function mount(ctx) {
  return graph(ctx, [0,30,8,1], evaluate);
}
