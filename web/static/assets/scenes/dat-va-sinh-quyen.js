import { graph } from '../js/diagram.js';

export const evaluate = x => 500*x;
export function mount(ctx) {
  return graph(ctx, [0,0.5,0.3,0.01], evaluate);
}
