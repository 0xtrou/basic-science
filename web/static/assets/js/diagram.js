// Draw the flat diagram only when an input changes.
export function diagram(ctx, first, second, draw) {
  const canvas = document.createElement('canvas');
  canvas.width = 800;
  canvas.height = 600;
  const g = canvas.getContext('2d');
  const texture = new ctx.THREE.CanvasTexture(canvas);
  texture.colorSpace = ctx.THREE.SRGBColorSpace;
  ctx.scene.background = texture;
  const p = Object.fromEntries(Object.entries(ctx.palette).map(([k,v]) => [k, '#' + new ctx.THREE.Color(v).getHexString()]));
  const output = ctx.ui.readout(ctx.t('result'));
  const fmt = n => n.toLocaleString(ctx.lang);
  function paint(a,b) {
    g.fillStyle = p.panel;
    g.fillRect(0,0,800,600);
    g.textAlign = 'center';
    g.font = 'bold 30px sans-serif';
    const answer = draw(g,p,a,b,fmt);
    g.fillStyle = p.text;
    g.font = 'bold 40px sans-serif';
    g.fillText(answer,400,552,730);
    output.set(answer);
    texture.needsUpdate = true;
    ctx.requestRender();
  }
  function control(key,[min,max,value]) {
    return ctx.ui.slider({label:ctx.t(key),min,max,value,onInput:refresh});
  }
  let x,y;
  function refresh() {
    if (!y) return;
    const a = x.input.valueAsNumber;
    if (second[1] === null) {
      y.input.max = a;
      y.set(y.input.valueAsNumber);
    }
    paint(a,y.input.valueAsNumber);
  }
  x = control('first',first);
  y = control('second',[second[0],second[1] ?? first[2],second[2]]);
  refresh();
  return {static: true, dispose() { texture.dispose(); }};
}

export function grid(g,p,columns,rows,count) {
  const side = Math.min(660/columns,400/rows);
  for(let i=0;i<columns*rows;i++) {
    g.fillStyle = i<count ? p.primary : p.muted;
    g.globalAlpha = i<count ? 1 : 0.23;
    g.fillRect(400+(i%columns-columns/2)*side+2,255+(Math.floor(i/columns)-rows/2)*side+2,side-4,side-4);
  }
  g.globalAlpha = 1;
}
