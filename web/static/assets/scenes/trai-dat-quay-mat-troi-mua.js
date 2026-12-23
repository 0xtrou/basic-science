import { graph } from '../js/diagram.js';

export const evaluate = x => 90-Math.abs(40-x);
export function mount(ctx) {
  return graph(ctx, [-23.5,23.5,10,0.5], evaluate);
}
