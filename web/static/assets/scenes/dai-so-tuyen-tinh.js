import { graph } from '../js/diagram.js';

export const evaluate = x => 2*x-2;
export function mount(ctx) {
  return graph(ctx, [-5,5,3,1], evaluate);
}
