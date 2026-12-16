import { graph } from '../js/diagram.js';

export const evaluate = x => Math.cos(x*Math.PI/360)**2;
export function mount(ctx) {
  return graph(ctx, [0,360,90,1], evaluate);
}
