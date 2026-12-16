import { graph } from '../js/diagram.js';

export const evaluate = x => 4+x;
export function mount(ctx) {
  return graph(ctx, [0.01,1,0.5,0.01], evaluate);
}
