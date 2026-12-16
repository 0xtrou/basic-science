// Render on input only. Integer quantum numbers and partition counts are discrete.
export function graph(ctx, [min,max,value,step], evaluate) {
  const canvas = document.createElement('canvas');
  canvas.width = 800;
  canvas.height = 600;
  const g = canvas.getContext('2d');
  const texture = new ctx.THREE.CanvasTexture(canvas);
  texture.colorSpace = ctx.THREE.SRGBColorSpace;
  ctx.scene.background = texture;
  const output = ctx.ui.readout(ctx.t('result'));
  const fmt = new Intl.NumberFormat(ctx.lang,{maximumSignificantDigits:5}).format;
  const discrete = ['n','ℓ'].includes(ctx.t('first'));
  const count = discrete ? max-min : 400;
  const values = Array.from({length:count+1},(_,i)=>evaluate(min+(max-min)*i/count));
  const low = Math.min(...values), high = Math.max(...values);
  const X = x => 115+625*(x-min)/(max-min);
  const Y = y => high === low ? 265 : 445-360*(y-low)/(high-low);
  function dot(x,y,r) {
    g.beginPath();
    g.arc(x,y,r,0,2*Math.PI);
    g.fill();
  }
  let control;
  function refresh() {
    if (!control) return;
    const x = control.input.valueAsNumber;
    const y = evaluate(x);
    const color = key => '#' + new ctx.THREE.Color(ctx.palette[key]).getHexString();
    g.fillStyle = color('panel');
    g.fillRect(0,0,800,600);
    g.fillStyle = color('text');
    g.font = 'bold 26px sans-serif';
    g.textAlign = 'center';
    g.fillText(ctx.t('result')+' ↑     ·     '+ctx.t('first')+' →',400,48);
    g.font = '21px sans-serif';
    g.strokeStyle = color('muted');
    g.lineWidth = 1;
    for(let i=0;i<=4;i++) {
      const a=115+625*i/4, b=445-90*i;
      g.beginPath();
      g.moveTo(a,85); g.lineTo(a,445);
      g.moveTo(115,b); g.lineTo(740,b);
      g.stroke();
      g.textAlign='right';
      g.fillText(fmt(low+(high-low)*i/4),103,b+7,98);
      const tick = min+(max-min)*i/4;
      g.textAlign='center';
      if (!discrete || Number.isInteger(tick)) g.fillText(fmt(tick),a,480);
    }
    g.fillStyle = g.strokeStyle = color('primary');
    g.lineWidth = 6;
    g.beginPath();
    values.forEach((v,i)=>{
      const a=115+625*i/count;
      if(discrete) dot(a,Y(v),7);
      else g.lineTo(a,Y(v));
    });
    if(!discrete) g.stroke();
    dot(X(x),Y(y),15);
    g.fillStyle = color('text');
    dot(X(x),Y(y),9);
    const answer = fmt(Math.abs(y) < 1e-12 ? 0 : y);
    g.font = 'bold 40px sans-serif';
    g.fillText(answer,400,552,730);
    output.set(answer);
    texture.needsUpdate = true;
    ctx.requestRender();
  }
  control = ctx.ui.slider({label:ctx.t('first'),min,max,value,step,onInput:refresh});
  refresh();
  return {static:true,refresh,dispose(){ texture.dispose(); }};
}
