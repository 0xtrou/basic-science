import * as THREE from 'three';

// Metal ion lattice (9 x 4 x 3), 110 free electrons, 40 argon atoms in the gas mode. Illustrative only.
const NX = 9, NY = 4, NZ = 3, SP = 0.85;
const NE = 110, NA = 40;
const HALF = 4.2; // electrons wrap inside [-HALF, HALF] along x
const COLOR_KEY = { ag: 'silver', cu: 'copper', au: 'gold', al: 'aluminium', fe: 'iron' };

function mulberry32(seed) {
  return () => {
    seed = (seed + 0x6d2b79f5) | 0;
    let t = Math.imul(seed ^ (seed >>> 15), 1 | seed);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}
const wrap = (v) => ((((v + HALF) % (2 * HALF)) + 2 * HALF) % (2 * HALF)) - HALF;
const clamp01 = (v) => Math.min(1, Math.max(0, v));

export function mount(ctx) {
  const { palette: P, data } = ctx;
  const materials = data.resistivity;
  const state = { mat: 'au', volt: 5, drift: 0 };
  const rand = mulberry32(7);
  let dirty = true;
  let mounted = false;
  // Control handlers run once at creation, before the first frame: requestRender is only safe after mount.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };
  const dummy = new THREE.Object3D();
  const color = new THREE.Color();
  const pos = new THREE.Vector3();

  ctx.scene.add(new THREE.AmbientLight(0xffffff, 0.8));
  const sun = new THREE.DirectionalLight(0xffffff, 1.2);
  sun.position.set(3, 5, 6);
  ctx.scene.add(sun);

  // Fixed metal ions in a lattice; colour set per material in rebuild().
  const lattice = new THREE.InstancedMesh(
    new THREE.SphereGeometry(0.28, 16, 12),
    new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.4 }),
    NX * NY * NZ,
  );
  let idx = 0;
  for (let i = 0; i < NX; i++) {
    for (let j = 0; j < NY; j++) {
      for (let k = 0; k < NZ; k++) {
        dummy.position.set((i - (NX - 1) / 2) * SP, (j - (NY - 1) / 2) * SP, (k - (NZ - 1) / 2) * SP);
        dummy.updateMatrix();
        lattice.setMatrixAt(idx++, dummy.matrix);
      }
    }
  }

  // Free electrons: home point, drift frequency and phase per electron (seeded, so the same every visit).
  const homes = (n, sx, sy, sz) => Array.from({ length: n }, () => [
    (rand() * 2 - 1) * sx, (rand() * 2 - 1) * sy, (rand() * 2 - 1) * sz,
  ]);
  const eHome = homes(NE, 3.8, 1.3, 1.0);
  const eFreq = Array.from({ length: NE }, () => [1.5 + 2 * rand(), 1.5 + 2 * rand(), 1.5 + 2 * rand()]);
  const ePhase = Array.from({ length: NE }, () => [rand() * 6.28, rand() * 6.28, rand() * 6.28]);
  const electrons = new THREE.InstancedMesh(
    new THREE.SphereGeometry(0.08, 12, 8),
    new THREE.MeshStandardMaterial({ color: P.electron, roughness: 0.3 }),
    NE,
  );
  // Position of electron i at time t: a pure function of t and the current drift.
  const electronPos = (i, t) => {
    const h = eHome[i], f = eFreq[i], p = ePhase[i];
    return pos.set(
      wrap(h[0] + state.drift * t) + 0.12 * Math.sin(f[0] * t + p[0]),
      h[1] + 0.12 * Math.sin(f[1] * t + p[1]),
      h[2] + 0.12 * Math.sin(f[2] * t + p[2]),
    );
  };

  // Argon mode: atoms wander on Lissajous paths around fixed homes.
  const aHome = homes(NA, 3.8, 1.3, 1.0);
  const aPhase = Array.from({ length: NA }, () => [rand() * 6.28, rand() * 6.28, rand() * 6.28]);
  const atoms = new THREE.InstancedMesh(
    new THREE.SphereGeometry(0.22, 14, 10),
    new THREE.MeshStandardMaterial({ color: P.anion, roughness: 0.4 }),
    NA,
  );

  // Markers for the + and - ends of the wire, and the indicator lamp.
  const markerGeo = new THREE.BoxGeometry(0.6, 0.6, 0.6);
  const plus = new THREE.Mesh(markerGeo, new THREE.MeshStandardMaterial({ color: P.bad }));
  plus.position.set(5, 0, 0);
  const minus = new THREE.Mesh(markerGeo, new THREE.MeshStandardMaterial({ color: P.muted }));
  minus.position.set(-5, 0, 0);
  const lampMat = new THREE.MeshBasicMaterial({ color: P.panel });
  const lamp = new THREE.Mesh(new THREE.SphereGeometry(0.45, 24, 16), lampMat);
  lamp.position.set(6.2, 0, 0);
  ctx.scene.add(lattice, electrons, atoms, plus, minus, lamp);

  // Anchors for the 3D labels: the electron anchor follows electron 0.
  const ionAnchor = new THREE.Object3D();
  ionAnchor.position.set(-3.4, 1.7, 1.1);
  const electronAnchor = new THREE.Object3D();
  const atomAnchor = new THREE.Object3D();
  atomAnchor.position.set(0, 1.6, 0);
  ctx.scene.add(ionAnchor, electronAnchor, atomAnchor);
  const lblIon = ctx.addLabel(ctx.t('lbl-ion'), ionAnchor);
  const lblElectron = ctx.addLabel(ctx.t('lbl-electron'), electronAnchor);
  const lblAtom = ctx.addLabel(ctx.t('lbl-atom'), atomAnchor);
  ctx.addLabel('+', plus);
  ctx.addLabel('−', minus);

  ctx.camera.position.set(0, 1.5, 11);
  ctx.camera.lookAt(0, 0, 0);
  ctx.orbit();

  ctx.ui.buttons({
    label: ctx.t('mat-label'),
    options: [
      ...materials.map((m) => ({ value: m.key, text: `${ctx.tx(m.name)} (${m.symbol})` })),
      { value: 'ar', text: ctx.t('mat-ar') },
    ],
    value: state.mat,
    onChange(v) { state.mat = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('volt-label'), min: 0, max: 10, step: 1, value: state.volt, unit: ' V',
    onInput(v) { state.volt = v; touch(); },
  });
  const ro = {
    rho: ctx.ui.readout(ctx.t('ro-rho')),
    free: ctx.ui.readout(ctx.t('ro-free')),
    note: ctx.ui.readout(ctx.t('ro-note')),
  };
  mounted = true;

  const show = (label, on) => { label.el.style.display = on ? '' : 'none'; };

  function rebuild() {
    const ar = state.mat === 'ar';
    const m = materials.find((x) => x.key === state.mat);
    // Drift per unit time: proportional to voltage, inversely proportional to resistivity (in units of 1e-8 Ω·m).
    state.drift = ar ? 0 : (0.12 * state.volt) / (m.resistivity.value / 1e-8);
    lattice.visible = !ar;
    electrons.visible = !ar;
    atoms.visible = ar;
    if (!ar) {
      for (let i = 0; i < NX * NY * NZ; i++) lattice.setColorAt(i, color.set(P[COLOR_KEY[state.mat]]));
      lattice.instanceColor.needsUpdate = true;
    }
    lampMat.color.set(P.panel).lerp(new THREE.Color(P.warn), clamp01(state.drift / 0.8));
    show(lblIon, !ar);
    show(lblElectron, !ar);
    show(lblAtom, ar);
    ro.rho.set(ar ? ctx.t('rho-huge') : ctx.fmt(m.resistivity));
    ro.free.set(ctx.t(ar ? 'free-no' : 'free-yes'));
    ro.note.set(ctx.t(`note-${state.mat}`));
  }

  return {
    update(dt, t) {
      if (dirty) {
        dirty = false;
        rebuild();
      }
      if (state.mat === 'ar') {
        for (let i = 0; i < NA; i++) {
          const h = aHome[i], p = aPhase[i];
          dummy.position.set(
            h[0] + 0.6 * Math.sin(1.1 * t + p[0]),
            h[1] + 0.6 * Math.sin(0.9 * t + p[1]),
            h[2] + 0.6 * Math.sin(1.3 * t + p[2]),
          );
          dummy.updateMatrix();
          atoms.setMatrixAt(i, dummy.matrix);
        }
        atoms.instanceMatrix.needsUpdate = true;
        return;
      }
      for (let i = 0; i < NE; i++) {
        dummy.position.copy(electronPos(i, t));
        dummy.updateMatrix();
        electrons.setMatrixAt(i, dummy.matrix);
      }
      electrons.instanceMatrix.needsUpdate = true;
      electronAnchor.position.copy(electronPos(0, t));
    },
  };
}
