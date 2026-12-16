import { graph } from '../js/diagram.js';

export const evaluate = x => x-95;
export function mount(ctx) {
  return graph(ctx, [0,200,120,5], evaluate);
}
