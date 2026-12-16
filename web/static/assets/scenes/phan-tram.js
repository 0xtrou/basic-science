import {diagram,grid} from '../js/diagram.js';

export function mount(ctx) {
  return diagram(ctx,[0,100,25],[1,200,80],(g,p,percent,total,fmt)=>{
    grid(g,p,10,10,percent);
    return total+' × '+percent+'% = '+fmt(total*percent/100);
  });
}
