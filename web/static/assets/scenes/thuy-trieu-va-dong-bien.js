import { graph } from '../js/diagram.js';

export const evaluate = x => 1.5*Math.cos(2*Math.PI*x/12.42);
export function mount(ctx) {
  return graph(ctx, [0,25,6.21,0.01], evaluate);
}
