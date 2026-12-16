import * as THREE from 'three';
import { mix, litmus } from '../sim/acidbase.js';

// Particles: 30 per millimole of substance. Each pool holds at most POOL (the slider range already keeps it below).
const PER_MMOL = 30;
const POOL = 60;
const HOME_R = 1.25;
const AMP = [0.25, 0.2, 0.25];
const PURPLE = 0x7c3aed;
const BOTTOM = -1.5; // beaker base; the wire beaker is 3 units tall, centred on the origin
const MODEL_H = 3.2;

let seed = 7;
const rnd = () => (seed = (seed * 16807) % 2147483647) / 2147483647;

export function mount(ctx) {
  const { palette: P } = ctx;
  const cA = ctx.fact('ab-nong-do-hcl').value;
  const cB = ctx.fact('ab-nong-do-naoh').value;
  const V0 = ctx.fact('ab-the-tich-nuoc').value * 1e-3; // mL to L: a unit conversion
  const Kw = ctx.fact('ab-tich-so-ion-nuoc').value;
  const state = { a: 0, b: 0 }; // added volumes, mL
  let dirty = true;
  let mounted = false;
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  // Beaker: a wire cylinder (replaced by the glass model when it loads) around a translucent liquid.
  const wire = new THREE.LineSegments(
    new THREE.EdgesGeometry(new THREE.CylinderGeometry(1.8, 1.8, 3, 40, 1, true)),
    new THREE.LineBasicMaterial({ color: P.ink }),
  );
  const liquid = new THREE.Mesh(new THREE.CylinderGeometry(1.75, 1.75, 1, 40), ctx.plastic('electron', { opacity: 0.35 }));
  ctx.scene.add(wire, liquid);
  ctx.contactShadow(new THREE.Vector3(0, 0, 0), { radius: 2.4, y: BOTTOM });

  // Particle pools: H+, OH-, water formed, Na+, Cl-. Homes are fixed random points inside the liquid.
  const pools = [['bad', 0.09], ['electron', 0.09], ['silver', 0.07], ['cation', 0.07], ['anion', 0.07]].map(([role, r]) => {
    const mesh = new THREE.InstancedMesh(new THREE.SphereGeometry(r, 12, 8), ctx.plastic(role), POOL);
    mesh.count = 0;
    ctx.scene.add(mesh);
    const homes = Array.from({ length: POOL }, () => {
      const ang = rnd() * Math.PI * 2;
      const rad = HOME_R * Math.sqrt(rnd());
      return {
        c: [rad * Math.cos(ang), -1.2 + rnd() * 1.2, rad * Math.sin(ang)],
        f: [0.6 + rnd() * 0.6, 0.6 + rnd() * 0.6, 0.6 + rnd() * 0.6],
        o: [rnd() * 6, rnd() * 6, rnd() * 6],
      };
    });
    return { mesh, homes };
  });

  // Litmus strip beside the beaker: its own material, because its colour changes with pH.
  const stripMat = ctx.plastic('bad', { unique: true });
  const strip = new THREE.Mesh(new THREE.BoxGeometry(0.7, 1.6, 0.08), stripMat);
  strip.position.set(3.4, 0, 0);
  ctx.scene.add(strip);
  ctx.outline(strip);

  ctx.camera.position.set(0, 1.2, 9);
  ctx.camera.lookAt(0, 0, 0);
  ctx.orbit();

  ctx.ui.slider({
    label: ctx.t('acid-label', { c: ctx.fmt(ctx.fact('ab-nong-do-hcl')) }), min: 0, max: 20, step: 0.1, digits: 1, unit: ' mL', value: state.a,
    onInput(v) { state.a = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('base-label', { c: ctx.fmt(ctx.fact('ab-nong-do-naoh')) }), min: 0, max: 20, step: 0.1, digits: 1, unit: ' mL', value: state.b,
    onInput(v) { state.b = v; touch(); },
  });
  const ro = {
    ph: ctx.ui.readout(ctx.t('ro-ph')),
    h: ctx.ui.readout(ctx.t('ro-h')),
    total: ctx.ui.readout(ctx.t('ro-total')),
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

  // The glass beaker model replaces the wire outline when it arrives; the procedural outline stays until then.
  ctx.loadModel('beaker').then((group) => {
    if (!group || ctx.isDisposed()) return;
    group.scale.setScalar(MODEL_H);
    group.position.y = BOTTOM;
    group.traverse((o) => {
      if (!o.isMesh) return;
      for (const m of [].concat(o.material)) {
        m.transparent = true;
        m.opacity = 0.35;
        m.depthWrite = false;
      }
    });
    ctx.scene.remove(wire);
    wire.geometry.dispose();
    wire.material.dispose();
    ctx.scene.add(group);
    ctx.requestRender();
  });
  mounted = true;

  const tint = new THREE.Color();
  const red = new THREE.Color(P.bad);
  const purple = new THREE.Color(PURPLE);
  const blue = new THREE.Color(P.electron);

  function rebuild() {
    const { a, b } = state;
    const { nH, nOH, V, H, pH } = mix({ cA, VA: a * 1e-3, cB, VB: b * 1e-3, V0, Kw });
    const count = (n) => Math.min(POOL, Math.round(PER_MMOL * n * 1e3));
    const counts = [
      count(Math.max(nH - nOH, 0)),
      count(Math.max(nOH - nH, 0)),
      count(Math.min(nH, nOH)),
      count(nOH),
      count(nH),
    ];
    pools.forEach((p, k) => { p.mesh.count = counts[k]; });

    const level = (2 * V) / V0; // 2 units at the starting 100 mL
    liquid.scale.y = level;
    liquid.position.y = BOTTOM + level / 2;

    ro.ph.set(ctx.num(pH, 2));
    ro.h.set(ctx.t('fmt-molL', { v: ctx.sci(H, 3) }));
    ro.total.set(ctx.t('fmt-ml', { v: ctx.num(V * 1000, 1) }));
    const t = litmus(pH);
    ro.litmus.set(ctx.t(t < 0.33 ? 'litmus-red' : t > 0.67 ? 'litmus-blue' : 'litmus-purple'));
    stripMat.color.copy(t < 0.5 ? tint.copy(red).lerp(purple, t * 2) : tint.copy(purple).lerp(blue, (t - 0.5) * 2));
    ro.note.set(ctx.t(
      pH < 6.95 ? 'note-acid' : pH > 7.05 ? 'note-base' : a > 0 && b > 0 ? 'note-neutral' : 'note-water',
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
