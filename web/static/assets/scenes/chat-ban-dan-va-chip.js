import * as THREE from 'three';

// Silicon slab of 5 x 5 atoms (spacing 1.2) with bonds between neighbours; illustrative, not to scale.
const N = 5, SP = 1.2, MID = 2;
const MODES = ['pure', 'n', 'p', 'chip'];
// Bond midpoints (grid units) next to the boron atom at (2, 2): the hole hops along them.
const HOLE_PATH = [[2.5, 2], [2, 2.5], [2.5, 3], [3, 2.5], [2.5, 2], [2, 1.5]];

// Bonds as midpoints in grid units; horizontal when x is fractional.
const BONDS = [];
for (let i = 0; i < N; i++) {
  for (let j = 0; j < N; j++) {
    if (i < N - 1) BONDS.push([i + 0.5, j]);
    if (j < N - 1) BONDS.push([i, j + 0.5]);
  }
}
const HOLE_IDX = HOLE_PATH.map(([x, y]) => BONDS.findIndex(([bx, by]) => bx === x && by === y));
const toWorld = (g) => (g - MID) * SP;

export function mount(ctx) {
  const { palette: P } = ctx;
  const state = { mode: 'pure' };
  let dirty = true;
  let mounted = false;
  let built = null;
  // Control handlers run once at creation, before the first frame: requestRender is only safe after mount.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  ctx.scene.add(new THREE.AmbientLight(0xffffff, 0.8));
  const sun = new THREE.DirectionalLight(0xffffff, 1.2);
  sun.position.set(3, 5, 6);
  ctx.scene.add(sun);
  ctx.orbit();

  ctx.ui.buttons({
    label: ctx.t('mode-label'),
    options: MODES.map((m) => ({ value: m, text: ctx.t(`mode-${m}`) })),
    value: state.mode,
    onChange(v) { state.mode = v; touch(); },
  });
  const ro = ctx.ui.readout(ctx.t('ro-what'), { live: false });
  mounted = true;

  // Per-build state: geometry and materials are owned here and disposed on every mode switch.
  let root = null;
  let owned = [];
  let labels = [];
  let electrons = [];
  let free = null;
  let hole = null;
  let holeAnchor = null;

  const own = (o) => { owned.push(o); return o; };

  function teardown() {
    if (root) ctx.scene.remove(root);
    for (const o of owned) o.dispose();
    for (const l of labels) l.remove();
    owned = [];
    labels = [];
    electrons = [];
    free = null;
    hole = null;
    holeAnchor = null;
    root = null;
  }

  function build(mode) {
    root = new THREE.Group();
    ctx.scene.add(root);
    const std = (color, extra = {}) => own(new THREE.MeshStandardMaterial({ color, roughness: 0.4, ...extra }));
    const addLabel = (key, target) => labels.push(ctx.addLabel(ctx.t(key), target));
    ro.set(ctx.t(`what-${mode}`));

    ctx.camera.position.set(...(mode === 'chip' ? [5, 5, 7] : [0, 0, 9]));
    ctx.camera.lookAt(0, 0, 0);

    if (mode === 'chip') {
      const die = new THREE.Mesh(own(new THREE.BoxGeometry(5, 0.2, 5)), std(P.accent));
      const base = new THREE.Mesh(own(new THREE.BoxGeometry(7, 0.3, 7)), std(P.panel));
      base.position.y = -0.25;
      root.add(die, base);
      const pinGeo = own(new THREE.BoxGeometry(0.2, 0.25, 0.2));
      const pinMat = std(P.silver, { metalness: 0.6 });
      for (let k = 0; k < 6; k++) {
        const z = (k - 2.5) * 0.8;
        for (const s of [-1, 1]) {
          const pin = new THREE.Mesh(pinGeo, pinMat);
          pin.position.set(s * 3.6, -0.4, z);
          root.add(pin);
        }
      }
      // Fine lines on the die hint at circuits.
      const pts = [];
      for (let v = -2; v <= 2; v += 0.5) pts.push(-2.5, 0.11, v, 2.5, 0.11, v, v, 0.11, -2.5, v, 0.11, 2.5);
      const lineGeo = own(new THREE.BufferGeometry());
      lineGeo.setAttribute('position', new THREE.Float32BufferAttribute(pts, 3));
      root.add(new THREE.LineSegments(lineGeo, own(new THREE.LineBasicMaterial({ color: P.text, transparent: true, opacity: 0.35 }))));
      // Twelve gold wires: die pad up in an arc to a pin on the left and right sides.
      const goldMat = std(P.gold, { metalness: 0.8, roughness: 0.3 });
      const tubes = [];
      for (const s of [-1, 1]) {
        for (let k = 0; k < 6; k++) {
          const z = (k - 2.5) * 0.8;
          const a = new THREE.Vector3(s * 2.4, 0.12, z);
          const b = new THREE.Vector3(s * 3.6, -0.3, z);
          const c = a.clone().add(b).multiplyScalar(0.5).add(new THREE.Vector3(0, 0.6, 0));
          const curve = new THREE.QuadraticBezierCurve3(a, c, b);
          root.add(new THREE.Mesh(own(new THREE.TubeGeometry(curve, 16, 0.035, 6)), goldMat));
          if (s === 1 && k === 0) tubes.push(c);
        }
      }
      const goldAnchor = new THREE.Object3D();
      goldAnchor.position.copy(tubes[0]);
      root.add(goldAnchor);
      addLabel('lbl-gold', goldAnchor);
      return;
    }

    const atomGeo = own(new THREE.SphereGeometry(0.35, 20, 14));
    const dopGeo = own(new THREE.SphereGeometry(0.4, 20, 14));
    const eGeo = own(new THREE.SphereGeometry(0.07, 12, 8));
    const bondGeo = own(new THREE.CylinderGeometry(0.03, 0.03, SP, 8));
    const siMat = std(P.silver);
    const bondMat = std(P.muted);
    const eMat = std(P.electron, { roughness: 0.3 });
    const centre = [MID, MID];
    for (let i = 0; i < N; i++) {
      for (let j = 0; j < N; j++) {
        const doped = i === centre[0] && j === centre[1] && mode !== 'pure';
        const atom = new THREE.Mesh(doped ? dopGeo : atomGeo, doped ? std(mode === 'n' ? P.warn : P.bad) : siMat);
        atom.position.set(toWorld(i), toWorld(j), 0);
        root.add(atom);
      }
    }
    BONDS.forEach(([gx, gy], bi) => {
      const h = !Number.isInteger(gx);
      const bond = new THREE.Mesh(bondGeo, bondMat);
      bond.rotation.z = h ? Math.PI / 2 : 0;
      bond.position.set(toWorld(gx), toWorld(gy), 0);
      root.add(bond);
      // Two bond electrons per bond, at +/-0.3 along the bond axis.
      for (const s of [-1, 1]) {
        const mesh = new THREE.Mesh(eGeo, eMat);
        root.add(mesh);
        electrons.push({ mesh, bi, s, h, bx: toWorld(gx), by: toWorld(gy), i: electrons.length, k: s < 0 ? 0 : 1 });
      }
    });

    if (mode === 'n') {
      free = new THREE.Mesh(own(new THREE.SphereGeometry(0.12, 16, 12)), std(P.text, { emissive: P.text, emissiveIntensity: 0.6 }));
      root.add(free);
      addLabel('lbl-p', new THREE.Vector3(0, 0, 0));
    }
    if (mode === 'p') {
      hole = new THREE.Mesh(own(new THREE.TorusGeometry(0.12, 0.025, 8, 24)), std(P.bad, { emissive: P.bad, emissiveIntensity: 0.5 }));
      holeAnchor = new THREE.Object3D();
      root.add(hole, holeAnchor);
      addLabel('lbl-b', new THREE.Vector3(0, 0, 0));
      addLabel('lbl-hole', holeAnchor);
    }
  }

  // Pure function of mode and t: update(0, t) shows the right pose in every mode.
  function place(mode, t) {
    root.rotation.y = mode === 'chip' ? 0.2 * t : 0;
    if (mode === 'chip') return;
    const holeBi = mode === 'p' ? HOLE_IDX[Math.floor(t / 2) % HOLE_IDX.length] : -1;
    for (const e of electrons) {
      const along = 0.3 * e.s + 0.03 * Math.sin(3 * t + e.i);
      e.mesh.position.set(e.bx + (e.h ? along : 0), e.by + (e.h ? 0 : along), 0);
      e.mesh.visible = !(e.bi === holeBi && e.k === 0);
    }
    if (free) free.position.set(3 * Math.sin(0.7 * t), 2.4 * Math.sin(1.1 * t + 1), 0);
    if (hole) {
      const [gx, gy] = BONDS[holeBi];
      hole.position.set(toWorld(gx), toWorld(gy), 0);
      holeAnchor.position.set(toWorld(gx), toWorld(gy) + 0.35, 0);
    }
  }

  return {
    update(dt, t) {
      if (dirty) {
        dirty = false;
        teardown();
        built = state.mode;
        build(built);
      }
      place(built, t);
    },
    dispose() {
      teardown();
    },
  };
}
