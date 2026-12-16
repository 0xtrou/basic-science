import { graph } from '../js/diagram.js';

export const evaluate = x => 1.226/Math.sqrt(x);
export function mount(ctx) {
  return graph(ctx, [1,200,100,1], evaluate);
}
