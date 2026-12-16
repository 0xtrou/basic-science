import {diagram} from '../js/diagram.js';

export function mount(ctx) {
  return diagram(ctx,[0,10,2],[0,10,8],(g,p,a,b,fmt)=>{
    g.fillStyle = p.text;
    g.fillRect(60,296,680,3);
    for(let i=0;i<=100;i++) {
      const x = 60+6.8*i;
      g.fillRect(x,298,2,i%10 ? 15 : 42);
      if(i%10===0) g.fillText(i/10,x,385);
    }
    g.fillText('cm',400,437);
    g.fillStyle = p.primary;
    g.fillRect(60+68*a,250,68*(b-a),36);
    g.fillText(a===b?'A = B':'A',60+68*a,220);
    if(a!==b) g.fillText('B',60+68*b,220);
    const cm = Math.abs(b-a);
    return cm*10+' mm = '+cm+' cm = '+fmt(cm/100)+' m';
  });
}
