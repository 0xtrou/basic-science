import { graph } from '../js/diagram.js';

export const evaluate = x => 3*x;
export function mount(ctx) {
  return graph(ctx, [0,100,20,1], evaluate);
}
