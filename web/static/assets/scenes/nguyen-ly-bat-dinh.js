import { graph } from '../js/diagram.js';

export const evaluate = x => 0.5/x;
export function mount(ctx) {
  return graph(ctx, [0.1,5,1,0.1], evaluate);
}
