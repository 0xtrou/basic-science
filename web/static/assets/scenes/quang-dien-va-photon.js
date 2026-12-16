import { graph } from '../js/diagram.js';

export const evaluate = x => 1240/x;
export function mount(ctx) {
  return graph(ctx, [200,800,400,5], evaluate);
}
