import * as THREE from 'three';

// Each drop adds 6 particles; every pool holds 60 (10 drops of each kind). Positions are pure functions of t.
const PER_DROP = 6;
const POOL = 60;
const HOME_R = 1.25;
const AMP = [0.25, 0.2, 0.25];
const RED = 0xf43f5e;
const PURPLE = 0x7c3aed;
const BLUE = 0x38bdf8;

let seed = 7;
const rnd = () => (seed = (seed * 16807) % 2147483647) / 2147483647;

export function mount(ctx) {
  const { palette: P } = ctx;
  const state = { a: 0, b: 0 };
  let dirty = true;
  let mounted = false;
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  ctx.scene.add(new THREE.AmbientLight(0xffffff, 0.7));
  const sun = new THREE.DirectionalLight(0xffffff, 1.4);
  sun.position.set(3, 4, 5);
  ctx.scene.add(sun);

  // Beaker: open wire cylinder with a translucent liquid inside.
  const beaker = new THREE.LineSegments(
    new THREE.EdgesGeometry(new THREE.CylinderGeometry(1.8, 1.8, 3, 40, 1, true)),
    new THREE.LineBasicMaterial({ color: P.muted }),
  );
  const liquid = new THREE.Mesh(
    new THREE.CylinderGeometry(1.75, 1.75, 2, 40),
    new THREE.MeshStandardMaterial({ color: P.electron, transparent: true, opacity: 0.18, depthWrite: false }),
  );
  liquid.position.y = -0.4;
  ctx.scene.add(beaker, liquid);

  // Particle pools: H+, OH-, water formed, Na+, Cl-. Homes are fixed random points inside the liquid.
  const pools = [[P.bad, 0.09], [P.electron, 0.09], [P.silver, 0.07], [P.cation, 0.07], [P.anion, 0.07]].map(([color, r]) => {
    const mesh = new THREE.InstancedMesh(
      new THREE.SphereGeometry(r, 12, 8),
      new THREE.MeshStandardMaterial({ color, roughness: 0.4 }),
      POOL,
    );
    mesh.count = 0;
    ctx.scene.add(mesh);
    const homes = Array.from({ length: POOL }, () => {
      const ang = rnd() * Math.PI * 2;
      const rad = HOME_R * Math.sqrt(rnd());
      return {
        c: [rad * Math.cos(ang), -1.0 + rnd() * 1.4, rad * Math.sin(ang)],
        f: [0.6 + rnd() * 0.6, 0.6 + rnd() * 0.6, 0.6 + rnd() * 0.6],
        o: [rnd() * 6, rnd() * 6, rnd() * 6],
      };
    });
    return { mesh, homes };
  });

  // Litmus strip beside the beaker: colour runs red (pH 0), purple (pH 7), blue (pH 14).
  const strip = new THREE.Mesh(new THREE.BoxGeometry(0.7, 1.6, 0.08), new THREE.MeshBasicMaterial());
  strip.position.set(3.4, 0, 0);
  ctx.scene.add(strip);

  ctx.camera.position.set(0, 1.2, 9);
  ctx.camera.lookAt(0, 0, 0);
  ctx.orbit();

  ctx.ui.slider({
    label: ctx.t('acid-label'), min: 0, max: 10, step: 1, value: state.a,
    onInput(v) { state.a = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('base-label'), min: 0, max: 10, step: 1, value: state.b,
    onInput(v) { state.b = v; touch(); },
  });
  const ro = {
    ph: ctx.ui.readout(ctx.t('ro-ph')),
    litmus: ctx.ui.readout(ctx.t('ro-litmus')),
    note: ctx.ui.readout(ctx.t('ro-note')),
  };

  // Static legend above the beaker.
  [['lbl-h', -1.6], ['lbl-oh', 0], ['lbl-water', 1.6]].forEach(([key, x]) => {
    const anchor = new THREE.Object3D();
    anchor.position.set(x, 2.3, 0);
    ctx.scene.add(anchor);
    ctx.addLabel(ctx.t(key), anchor);
  });
  mounted = true;

  const tint = new THREE.Color();
  const red = new THREE.Color(RED);
  const purple = new THREE.Color(PURPLE);
  const blue = new THREE.Color(BLUE);

  function rebuild() {
    const { a, b } = state;
    const d = a - b;
    const counts = [PER_DROP * Math.max(d, 0), PER_DROP * Math.max(-d, 0), PER_DROP * Math.min(a, b), PER_DROP * b, PER_DROP * a];
    pools.forEach((p, k) => { p.mesh.count = counts[k]; });

    const ph = 7 - 0.7 * d; // illustrative and linear; real pH is logarithmic
    ro.ph.set(ph.toFixed(1).replace('.', ctx.lang === 'vi' ? ',' : '.'));
    ro.litmus.set(ctx.t(d > 0 ? 'litmus-red' : d < 0 ? 'litmus-blue' : 'litmus-purple'));
    strip.material.color.copy(ph <= 7 ? tint.copy(red).lerp(purple, ph / 7) : tint.copy(purple).lerp(blue, (ph - 7) / 7));
    ro.note.set(ctx.t(
      d > 0 ? 'note-acid' : d < 0 ? 'note-base' : a > 0 ? 'note-neutral' : 'note-water',
    ));
  }

  const dummy = new THREE.Object3D();
  return {
    update(dt, t) {
      if (dirty) {
        dirty = false;
        rebuild();
      }
      for (const p of pools) {
        for (let k = 0; k < p.mesh.count; k++) {
          const h = p.homes[k];
          dummy.position.set(
            h.c[0] + AMP[0] * Math.sin(t * h.f[0] + h.o[0]),
            h.c[1] + AMP[1] * Math.sin(t * h.f[1] + h.o[1]),
            h.c[2] + AMP[2] * Math.cos(t * h.f[2] + h.o[2]),
          );
          dummy.updateMatrix();
          p.mesh.setMatrixAt(k, dummy.matrix);
        }
        p.mesh.instanceMatrix.needsUpdate = true;
      }
    },
  };
}
