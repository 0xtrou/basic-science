import * as THREE from 'three';

// Illustration only: a pendulum with three energy bars (potential, kinetic, heat). Small-angle motion, friction as decay.
const G = 9.8;
const L = 3; // string length
const M = 1; // bob mass, kg
const CYCLE = 12; // seconds before the swing restarts
const PIVOT = new THREE.Vector3(0, 2.6, 0);
const BAR_X = [3.8, 5.0, 6.2];
const BAR_BASE = -0.8;
const BAR_MAX = 3.2;

export function mount(ctx) {
  const { palette: P } = ctx;
  const state = { amp: 60, mode: 'none' };
  let dirty = true;
  let mounted = false;
  // Control handlers run once at creation, before the first frame: requestRender is only safe after mount.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  ctx.scene.add(new THREE.AmbientLight(0xffffff, 0.7));
  const sun = new THREE.DirectionalLight(0xffffff, 1.5);
  sun.position.set(3, 4, 6);
  ctx.scene.add(sun);

  // Pendulum: rod, bob and the faint arc the bob sweeps through.
  const rod = new THREE.Mesh(new THREE.BoxGeometry(0.04, L, 0.04), new THREE.MeshBasicMaterial({ color: P.muted }));
  const bob = new THREE.Mesh(new THREE.SphereGeometry(0.3, 24, 16), new THREE.MeshStandardMaterial({ color: P.warn, roughness: 0.3 }));
  const pivot = new THREE.Mesh(new THREE.SphereGeometry(0.08, 12, 8), new THREE.MeshBasicMaterial({ color: P.text }));
  pivot.position.copy(PIVOT);
  ctx.scene.add(rod, bob, pivot);
  const arc = new THREE.Line(
    new THREE.BufferGeometry(),
    new THREE.LineBasicMaterial({ color: P.muted, transparent: true, opacity: 0.5 }),
  );
  ctx.scene.add(arc);

  // Energy bars: boxes scaled from the bottom edge at BAR_BASE.
  const barGeo = new THREE.BoxGeometry(0.5, 1, 0.5);
  const barColours = [P.electron, P.good, P.bad];
  const bars = BAR_X.map((x, i) => {
    const bar = new THREE.Mesh(barGeo, new THREE.MeshStandardMaterial({ color: barColours[i], roughness: 0.5 }));
    bar.position.x = x;
    ctx.scene.add(bar);
    return bar;
  });
  const anchors = BAR_X.map((x) => {
    const a = new THREE.Object3D();
    a.position.set(x, BAR_BASE - 0.35, 0);
    ctx.scene.add(a);
    return a;
  });
  ctx.addLabel(ctx.t('lbl-wt'), anchors[0]);
  ctx.addLabel(ctx.t('lbl-wd'), anchors[1]);
  ctx.addLabel(ctx.t('lbl-heat'), anchors[2]);

  ctx.camera.position.set(1.2, 1.2, 11);
  ctx.camera.lookAt(1.6, 0.9, 0);
  ctx.orbit({ minPolarAngle: 0.6, maxPolarAngle: 1.5 });

  const num = (v, d) => {
    const s = v.toFixed(d);
    return ctx.lang === 'vi' ? s.replace('.', ',') : s;
  };

  ctx.ui.slider({
    label: ctx.t('amp-label'), min: 15, max: 80, step: 5, value: state.amp, unit: '°',
    onInput(v) { state.amp = v; touch(); },
  });
  ctx.ui.buttons({
    label: ctx.t('fric-label'),
    options: [
      { value: 'none', text: ctx.t('fric-none') },
      { value: 'some', text: ctx.t('fric-some') },
    ],
    value: state.mode,
    onChange(v) { state.mode = v; touch(); },
  });
  const ro = {
    wt: ctx.ui.readout(ctx.t('ro-wt'), { live: false }),
    wd: ctx.ui.readout(ctx.t('ro-wd'), { live: false }),
    heat: ctx.ui.readout(ctx.t('ro-heat'), { live: false }),
  };
  mounted = true;

  // Starting angle (radians) and the energy at the start, set per control change.
  let amp = 0;
  let gamma = 0;
  let E0 = 1;
  function rebuild() {
    amp = (state.amp * Math.PI) / 180;
    gamma = state.mode === 'some' ? 0.25 : 0;
    E0 = M * G * L * (1 - Math.cos(amp));
    const pts = [];
    for (let i = 0; i <= 40; i++) {
      const th = -amp + (2 * amp * i) / 40;
      pts.push(new THREE.Vector3(PIVOT.x + L * Math.sin(th), PIVOT.y - L * Math.cos(th), 0));
    }
    arc.geometry.dispose();
    arc.geometry = new THREE.BufferGeometry().setFromPoints(pts);
  }

  const omega = Math.sqrt(G / L);
  return {
    update(dt, t) {
      if (dirty) {
        dirty = false;
        rebuild();
      }
      const tau = t % CYCLE;
      const A = amp * Math.exp(-gamma * tau);
      const theta = A * Math.cos(omega * tau);

      rod.position.set(PIVOT.x + (L / 2) * Math.sin(theta), PIVOT.y - (L / 2) * Math.cos(theta), 0);
      rod.rotation.set(0, 0, theta);
      bob.position.set(PIVOT.x + L * Math.sin(theta), PIVOT.y - L * Math.cos(theta), 0);

      const h = L * (1 - Math.cos(theta));
      const E = M * G * L * (1 - Math.cos(A));
      const Wt = M * G * h;
      const Wd = Math.max(E - Wt, 0);
      const heat = Math.max(E0 - E, 0);
      const values = [Wt, Wd, heat];
      bars.forEach((bar, i) => {
        const hgt = Math.max(0.02, (BAR_MAX * values[i]) / E0);
        bar.scale.y = hgt;
        bar.position.y = BAR_BASE + hgt / 2;
      });

      ro.wt.set(ctx.t('fmt-j', { v: num(Wt, 1) }));
      ro.wd.set(ctx.t('fmt-j', { v: num(Wd, 1) }));
      ro.heat.set(ctx.t('fmt-j', { v: num(heat, 1) }));
    },
  };
}
