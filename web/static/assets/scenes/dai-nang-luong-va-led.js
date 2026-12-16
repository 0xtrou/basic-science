import { graph } from '../js/diagram.js';

export const evaluate = x => 1240/x;
export function mount(ctx) {
  return graph(ctx, [1,4,2,0.05], evaluate);
}
