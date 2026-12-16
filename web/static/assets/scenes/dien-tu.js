import * as THREE from 'three';

// Illustration only: the magnet swings x = 3 sin(omega t) through a coil. The induced strength is |v| * exp(-x^2 / 2),
// so it is large only while the magnet moves near the coil, and zero when the magnet is still.
const AMP = 3;
const OMEGA_PER_SPEED = 1.5;
const UP = new THREE.Vector3(0, 1, 0);
const tmpDir = new THREE.Vector3();

// Stretches the shared unit cylinder (height 1 along Y) so it runs from a to b with the given radius.
function place(mesh, a, b, r) {
  tmpDir.subVectors(b, a);
  const len = tmpDir.length();
  mesh.position.addVectors(a, b).multiplyScalar(0.5);
  mesh.quaternion.setFromUnitVectors(UP, tmpDir.normalize());
  mesh.scale.set(r, len, r);
}

export function mount(ctx) {
  const { palette: P } = ctx;
  const state = { move: 'swing', speed: 1.5 };
  let mounted = false;
  // Control handlers run once at creation, before mount ends: requestRender is only safe after that.
  const touch = () => {
    if (mounted) ctx.requestRender();
  };
  const fmt = (v, d) => v.toFixed(d).replace('.', ctx.lang === 'vi' ? ',' : '.');

  ctx.scene.add(new THREE.AmbientLight(0xffffff, 0.8));
  const sun = new THREE.DirectionalLight(0xffffff, 1.2);
  sun.position.set(3, 5, 6);
  ctx.scene.add(sun);

  // Magnet: 2.4 long along x, left half north (red), right half south (blue).
  const magnet = new THREE.Group();
  ctx.scene.add(magnet);
  const halfGeo = new THREE.BoxGeometry(1.2, 0.6, 0.6);
  const northMat = new THREE.MeshStandardMaterial({ color: P.bad, roughness: 0.4 });
  const southMat = new THREE.MeshStandardMaterial({ color: P.electron, roughness: 0.4 });
  const north = new THREE.Mesh(halfGeo, northMat);
  const south = new THREE.Mesh(halfGeo, southMat);
  north.position.x = -0.6;
  south.position.x = 0.6;
  magnet.add(north, south);
  ctx.addLabel('N', north);
  ctx.addLabel('S', south);

  // Field lines: dipole curves r = 1.8 sin^2(theta), rotated about the x axis in six planes.
  const lineMat = new THREE.LineBasicMaterial({ color: P.muted, transparent: true, opacity: 0.6 });
  for (let k = 0; k < 6; k++) {
    const phi = (k * Math.PI) / 6;
    const pts = [];
    for (let j = 0; j <= 96; j++) {
      const th = (j / 96) * Math.PI * 2;
      const r = 1.8 * Math.sin(th) ** 2;
      const rho = r * Math.sin(th);
      pts.push(new THREE.Vector3(r * Math.cos(th), rho * Math.cos(phi), rho * Math.sin(phi)));
    }
    magnet.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints(pts), lineMat));
  }

  // Coil: seven rings in the plane perpendicular to x, wired to a lamp below.
  const ringGeo = new THREE.TorusGeometry(0.9, 0.05, 10, 48);
  const copperMat = new THREE.MeshStandardMaterial({ color: P.copper, roughness: 0.4, metalness: 0.3 });
  for (let k = 0; k < 7; k++) {
    const ring = new THREE.Mesh(ringGeo, copperMat);
    ring.rotation.y = Math.PI / 2;
    ring.position.x = (k - 3) * 0.25;
    ctx.scene.add(ring);
  }
  const unitCyl = new THREE.CylinderGeometry(1, 1, 1, 12);
  const wireMat = new THREE.MeshStandardMaterial({ color: P.muted, roughness: 0.5 });
  const leads = [0, 1].map(() => new THREE.Mesh(unitCyl, wireMat));
  const lampLead = new THREE.Vector3(0, -2.2, 0);
  place(leads[0], new THREE.Vector3(-0.75, -0.9, 0), lampLead, 0.03);
  place(leads[1], new THREE.Vector3(0.75, -0.9, 0), lampLead, 0.03);
  ctx.scene.add(...leads);

  const lampMat = new THREE.MeshStandardMaterial({ color: P.panel, emissive: P.warn, roughness: 0.3 });
  const lamp = new THREE.Mesh(new THREE.SphereGeometry(0.4, 24, 16), lampMat);
  lamp.position.copy(lampLead);
  ctx.scene.add(lamp);
  const warnColor = new THREE.Color(P.warn);
  const panelColor = new THREE.Color(P.panel);

  ctx.camera.position.set(0, 1.2, 10);
  ctx.orbit();

  ctx.ui.buttons({
    label: ctx.t('move-label'),
    options: [
      { value: 'swing', text: ctx.t('move-swing') },
      { value: 'still', text: ctx.t('move-still') },
    ],
    value: state.move,
    onChange(v) { state.move = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('speed-label'), min: 0, max: 3, step: 0.5, value: state.speed, unit: ' ×',
    onInput(v) { state.speed = v; touch(); },
  });
  const ro = {
    induced: ctx.ui.readout(ctx.t('ro-induced'), { live: false }),
    explain: ctx.ui.readout(ctx.t('ro-explain')),
  };
  mounted = true;

  let lastKey = null;
  return {
    update(dt, t) {
      const omega = OMEGA_PER_SPEED * state.speed;
      const moving = state.move === 'swing';
      const x = moving ? AMP * Math.sin(omega * t) : 0;
      const vx = moving ? AMP * omega * Math.cos(omega * t) : 0;
      magnet.position.x = x;

      const emf = Math.abs(vx) * Math.exp(-(x * x) / 2);
      const b = Math.min(1, Math.max(0, emf / 3));
      lampMat.color.copy(panelColor).lerp(warnColor, b);
      lampMat.emissive.copy(warnColor).multiplyScalar(b);
      ro.induced.set(ctx.t('fmt-emf', { v: fmt(emf, 1) }));

      // The note is a live region: only write it when its meaning changes.
      const key = emf > 0.15 ? 'explain-on' : 'explain-off';
      if (key !== lastKey) {
        lastKey = key;
        ro.explain.set(ctx.t(key));
      }
    },
  };
}
