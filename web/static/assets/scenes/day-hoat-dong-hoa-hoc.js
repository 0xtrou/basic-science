import * as THREE from 'three';

// Colours of the series entries that are not in the palette; metals not listed here use palette keys below.
const SYMBOL_COLOR = { K: 0xd1d5db, Na: 0xe5e7eb, Mg: 0xcbd5e1, Zn: 0x9fb3c8, Pb: 0x6b7280, H: 0x38bdf8 };
const PALETTE_KEY = { Al: 'aluminium', Fe: 'iron', Cu: 'copper', Ag: 'silver', Au: 'gold' };
const TINT = { hcl: [0x93c5fd, 0.3], feso4: [0x86efac, 0.35], cuso4: [0x2563eb, 0.45], agno3: [0xcbd5e1, 0.25] };
const BUBBLES = 40, DEPOSITS = 30;

function mulberry32(seed) {
  return () => {
    seed = (seed + 0x6d2b79f5) | 0;
    let t = Math.imul(seed ^ (seed >>> 15), 1 | seed);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

export function mount(ctx) {
  const { palette: P, data } = ctx;
  const series = data.activitySeries;
  const colourOf = (sym) => SYMBOL_COLOR[sym] ?? P[PALETTE_KEY[sym]];
  const state = { metal: 'Zn', sol: 'hcl', time: 60 };
  let cur = { react: false, acid: false };
  const rand = mulberry32(11);
  const dummy = new THREE.Object3D();
  let dirty = true;
  let mounted = false;
  // Control handlers run once at creation, before the first frame: requestRender is only safe after mount.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  ctx.scene.add(new THREE.AmbientLight(0xffffff, 0.8));
  const sun = new THREE.DirectionalLight(0xffffff, 1.2);
  sun.position.set(3, 5, 6);
  ctx.scene.add(sun);

  // Activity series: one sphere per entry, strongest on the left. Each sphere has a label above it.
  const top = series.map((e, i) => {
    const mesh = new THREE.Mesh(
      new THREE.SphereGeometry(e.symbol === 'H' ? 0.22 : 0.3, 20, 14),
      new THREE.MeshStandardMaterial({ color: colourOf(e.symbol), roughness: 0.4 }),
    );
    mesh.position.set((i - 5) * 0.85, 2.9, 0);
    const anchor = new THREE.Object3D();
    anchor.position.set(mesh.position.x, 3.35, 0);
    ctx.scene.add(mesh, anchor);
    ctx.addLabel(e.symbol === 'H' ? '(H)' : e.symbol, anchor);
    return mesh;
  });
  const endAnchor = (x) => {
    const a = new THREE.Object3D();
    a.position.set(x, 2.2, 0);
    ctx.scene.add(a);
    return a;
  };
  ctx.addLabel(ctx.t('lbl-strong'), endAnchor(-4.6));
  ctx.addLabel(ctx.t('lbl-weak'), endAnchor(4.6));

  // Beaker, liquid and the metal strip that goes into it.
  const beaker = new THREE.Mesh(
    new THREE.CylinderGeometry(1.4, 1.4, 2.4, 32, 1, true),
    new THREE.MeshBasicMaterial({ color: P.muted, wireframe: true }),
  );
  beaker.position.y = -1;
  const liquidMat = new THREE.MeshStandardMaterial({ color: 0xffffff, transparent: true, opacity: 0.3, roughness: 0.2 });
  const liquid = new THREE.Mesh(new THREE.CylinderGeometry(1.3, 1.3, 1.6, 32), liquidMat);
  liquid.position.y = -1.4;
  const stripMat = new THREE.MeshStandardMaterial({ color: P.iron, roughness: 0.5 });
  const strip = new THREE.Mesh(new THREE.BoxGeometry(0.3, 2.2, 0.1), stripMat);
  strip.position.set(0, -0.6, 0);
  ctx.scene.add(beaker, liquid, strip);

  // Gas bubbles (acid case): fixed spots in the liquid, rising with time.
  const bubbleMat = new THREE.MeshBasicMaterial({ color: 0xe0f2fe });
  const bubbles = new THREE.InstancedMesh(new THREE.SphereGeometry(0.06, 10, 8), bubbleMat, BUBBLES);
  const bx = [], bz = [];
  for (let j = 0; j < BUBBLES; j++) {
    const a = rand() * 6.28, r = Math.sqrt(rand()) * 1.0;
    bx.push(Math.cos(a) * r);
    bz.push(Math.sin(a) * r);
  }
  // Deposited metal (salt case): small spheres on the strip surface, as children so they follow the strip.
  const depMat = new THREE.MeshStandardMaterial({ color: 0xffffff, roughness: 0.5 });
  const deposits = new THREE.InstancedMesh(new THREE.SphereGeometry(0.07, 10, 8), depMat, DEPOSITS);
  const dep = [];
  for (let j = 0; j < DEPOSITS; j++) dep.push([(rand() - 0.5) * 0.24, (rand() - 0.5) * 2.1]);
  strip.add(deposits);
  ctx.scene.add(bubbles);

  const place = (mesh, j, x, y, z, s) => {
    dummy.position.set(x, y, z);
    dummy.scale.setScalar(s);
    dummy.updateMatrix();
    mesh.setMatrixAt(j, dummy.matrix);
  };

  ctx.camera.position.set(0, 0.8, 11);
  ctx.camera.lookAt(0, 0.4, 0);
  ctx.orbit({ minAzimuthAngle: -0.6, maxAzimuthAngle: 0.6 });

  ctx.ui.buttons({
    label: ctx.t('metal-label'),
    options: series.filter((e) => e.testable).map((e) => ({ value: e.symbol, text: `${ctx.tx(e.name)} (${e.symbol})` })),
    value: state.metal,
    onChange(v) { state.metal = v; touch(); },
  });
  ctx.ui.buttons({
    label: ctx.t('sol-label'),
    options: data.solutions.map((s) => ({ value: s.key, text: ctx.tx(s.label) })),
    value: state.sol,
    onChange(v) { state.sol = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('time-label'), min: 0, max: 100, step: 1, value: state.time, unit: '%',
    onInput(v) { state.time = v; touch(); },
  });
  const ro = {
    react: ctx.ui.readout(ctx.t('ro-react')),
    eq: ctx.ui.readout(ctx.t('ro-eq')),
  };
  mounted = true;

  function rebuild() {
    const metal = series.find((e) => e.symbol === state.metal);
    const sol = data.solutions.find((s) => s.key === state.sol);
    // The rule comes from the series order: a metal reacts when it is higher than the element it displaces (or H).
    const ion = series.find((e) => e.symbol === sol.ion);
    const same = metal.symbol === ion.symbol;
    const react = !same && series.indexOf(metal) < series.indexOf(ion);
    const acid = ion.symbol === 'H';
    cur = { react, acid };
    const eq = data.reactions.find((r) => r.metal === metal.symbol && r.solution === sol.key);

    top.forEach((mesh, i) => {
      const s = series[i].symbol;
      mesh.scale.setScalar(s === metal.symbol || s === sol.ion ? 1.4 : 1);
    });
    stripMat.color.set(colourOf(metal.symbol));
    liquidMat.color.set(TINT[sol.key][0]);
    liquidMat.opacity = TINT[sol.key][1];
    depMat.color.set(colourOf(sol.ion));

    const m = ctx.tx(metal.name).toLowerCase();
    const x = ctx.tx(ion.name).toLowerCase();
    let text;
    if (same) text = ctx.t('same');
    else if (acid) text = ctx.t(react ? 'yes-acid' : 'no-acid', { m });
    else text = ctx.t(react ? 'yes-salt' : 'no-salt', { m, x });
    ro.react.set(text);
    ro.eq.set(react && eq ? eq.equation : ctx.t('eq-none'));
  }

  return {
    update(dt, t) {
      if (dirty) {
        dirty = false;
        rebuild();
      }
      const p = state.time / 100;
      const { react, acid } = cur;
      strip.scale.x = react ? 1 - 0.3 * p : 1;
      const bubbleCount = react && acid ? Math.floor(BUBBLES * p) : 0;
      for (let j = 0; j < BUBBLES; j++) {
        const phase = (t * 0.7 + j * 0.37) % 1;
        place(bubbles, j, bx[j], -2 + phase * 2.2, bz[j], j < bubbleCount ? 1 : 0);
      }
      bubbles.instanceMatrix.needsUpdate = true;
      const depCount = react && !acid ? Math.floor(DEPOSITS * p) : 0;
      for (let j = 0; j < DEPOSITS; j++) {
        place(deposits, j, dep[j][0], dep[j][1], 0.06, j < depCount ? 1 : 0);
      }
      deposits.instanceMatrix.needsUpdate = true;
    },
  };
}
