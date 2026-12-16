import { graph } from '../js/diagram.js';

export const evaluate = x => 1000/(1+9*Math.exp(-0.06*x));
export function mount(ctx) {
  return graph(ctx, [0,100,50,1], evaluate);
}
