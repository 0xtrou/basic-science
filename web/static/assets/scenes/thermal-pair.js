// This scene alone loads the offline SDK. The runner awaits import before mount.
import { initialize } from '../../vendor/physz/runtime.js';
const sdk = await initialize();

export function mount({ THREE, scene, canvas, lang, reducedMotion }) {
  const vi = lang === 'vi';
  const world = sdk.create(JSON.stringify({
    schemaVersion: 1, hz: 60, upAxis: 'Y',
    modules: [{ type: 'thermal', bodies: [350, 250].map((temperatureK, i) =>
      ({ id: String(i), temperatureK, heatCapacityJPerK: 100 })),
      links: [{ id: 'ab', from: '0', to: '1', conductanceWPerK: 10 }] }]
  }), 6);
  const boxes = [-.65, .65].map(x => {
    const box = new THREE.Mesh(new THREE.BoxGeometry(1.3, 1.3, 1.3), new THREE.MeshStandardMaterial());
    box.position.x = x;
    scene.add(box);
    return box;
  });
  const panel = document.createElement('figure');
  const chart = document.createElement('canvas');
  chart.width = 560;
  chart.height = 160;
  chart.style.width = '100%';
  const label = document.createElement('figcaption');
  panel.append(chart, label);
  canvas.closest('.stage').querySelector('.stage__frame').after(panel);
  const ctx = chart.getContext('2d');
  const theory = t => 50 * Math.exp(-.2 * t);
  let last = -1;
  function update(dt, t) {
    if (reducedMotion && last < 0) {
      for (let i = 0; i < Math.round(t * 60); i++) world.advance(1 / 60);
    } else if (dt > 0) world.advance(dt);
    const { tick, temperaturesK: values } = world.readState();
    if (tick === last) return;
    if (last < 0) {
      ctx.clearRect(0, 0, 560, 160);
      for (const sign of [-1, 1]) {
        ctx.beginPath();
        for (let x = 0; x < 560; x++) ctx.lineTo(x, 80 - sign * theory(x / 56) * 1.4);
        ctx.strokeStyle = '#888';
        ctx.lineWidth = 4;
        ctx.stroke();
      }
    }
    last = tick;
    const seconds = tick / 60;
    values.forEach((v, i) => {
      boxes[i].material.color.setHSL((350 - v) / 160, .8, .5);
      ctx.fillStyle = i ? '#008acf' : '#e85822';
      if (seconds < 10) ctx.fillRect(seconds * 56, 79 - (v - 300) * 1.4, 2, 2);
    });
    const pair = (a,b) => a.toFixed(2) + ' / ' + b.toFixed(2) + ' K';
    label.textContent = (vi ? 'Đồ thị 0–10 giây' : 'Chart 0–10 s') + ' · ' + seconds.toFixed(2) +
      ' s · PhysZ ' + pair(...values) + (vi ? ' · Lý thuyết ' : ' · Theory ') +
      pair(300 + theory(seconds), 300 - theory(seconds));
  }
  return { thermal: true, update,
    reset() { world.reset(); last = -1; update(0, 2); },
    dispose() { world.dispose(); panel.remove(); } };
}
