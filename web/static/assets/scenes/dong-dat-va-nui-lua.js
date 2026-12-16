import { graph } from '../js/diagram.js';

export const evaluate = x => x/(1/3.5-1/6);
export function mount(ctx) {
  return graph(ctx, [1,60,10,1], evaluate);
}
