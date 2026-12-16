import { graph } from '../js/diagram.js';

export const evaluate = x => x/15;
export function mount(ctx) {
  return graph(ctx, [-180,180,45,5], evaluate);
}
