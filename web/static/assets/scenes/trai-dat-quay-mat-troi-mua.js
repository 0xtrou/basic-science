import { graph } from '../js/diagram.js';

export const evaluate = x => 90-Math.abs(40-x);
export function mount(ctx) {
  return graph(ctx, [-23,23,10,1], evaluate);
}
