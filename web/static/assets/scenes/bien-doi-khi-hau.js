import { graph } from '../js/diagram.js';

export const evaluate = x => (1361*(1-x)/(4*5.670374419e-8))**0.25;
export function mount(ctx) {
  return graph(ctx, [0,0.9,0.3,0.01], evaluate);
}
