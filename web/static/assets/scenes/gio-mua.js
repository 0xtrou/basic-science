import { graph } from '../js/diagram.js';

export const evaluate = x => 100/4.1/x;
export function mount(ctx) {
  return graph(ctx, [1,50,10,1], evaluate);
}
