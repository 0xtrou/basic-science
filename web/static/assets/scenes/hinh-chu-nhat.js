import {diagram,grid} from '../js/diagram.js';

export function mount(ctx) {
  return diagram(ctx,[1,10,5],[1,10,2],(g,p,w,h)=>{
    grid(g,p,w,h,w*h);
    return w+' × '+h+' = '+w*h+' m²     2 × ('+w+' + '+h+') = '+2*(w+h)+' m';
  });
}
