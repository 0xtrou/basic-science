import { graph } from '../js/diagram.js';

export const evaluate = x => 1240/(13.6*(0.25-1/x**2));
export function mount(ctx) {
  return graph(ctx, [3,12,3,1], evaluate);
}
