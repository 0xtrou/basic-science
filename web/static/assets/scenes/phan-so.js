import {diagram} from '../js/diagram.js';

export function mount(ctx) {
  return diagram(ctx,[1,12,4],[0,null,2],(g,p,n,k,fmt)=>{
    const w = 672/n;
    for(let i=0;i<n;i++) {
      g.fillStyle = i<k ? p.primary : p.muted;
      g.globalAlpha = i<k ? 1 : 0.23;
      g.fillRect(66+i*w,180,w-4,140);
      g.globalAlpha = 1;
      g.fillStyle = p.text;
      g.fillText(i+1,64+(i+0.5)*w,363);
    }
    const value = k/n;
    const sign = Number.isInteger(value*1000) ? ' = ' : ' ≈ ';
    return k+'/'+n+sign+fmt(value);
  });
}
