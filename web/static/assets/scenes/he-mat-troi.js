import { graph } from '../js/diagram.js';

export const evaluate = x => x**1.5;
export function mount(ctx) {
  return graph(ctx, [1,30,4,1], evaluate);
}
