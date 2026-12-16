import { graph } from '../js/diagram.js';

export const evaluate = x => 6371*Math.PI/180*Math.cos(x*Math.PI/180);
export function mount(ctx) {
  return graph(ctx, [0,90,60,1], evaluate);
}
