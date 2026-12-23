import { graph } from '../js/diagram.js';

export const evaluate = x => Math.sin(x*Math.PI/360)**2;
export function mount(ctx) {
  return graph(ctx, [0,180,90,1], evaluate);
}
