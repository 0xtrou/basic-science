import * as THREE from 'three';
import { reacts, reactionFor } from '../sim/series.js';

// Colours of the series entries that are not in the palette; metals not listed here use palette keys below.
const SYMBOL_COLOR = { K: 0xd1d5db, Na: 0xe5e7eb, Mg: 0xcbd5e1, Zn: 0x9fb3c8, Pb: 0x6b7280, H: 0x38bdf8 };
const PALETTE_KEY = { Al: 'aluminium', Fe: 'iron', Cu: 'copper', Ag: 'silver', Au: 'gold' };
const TINT = { hcl: [0x93c5fd, 0.3], feso4: [0x86efac, 0.35], cuso4: [0x2563eb, 0.45], agno3: [0xcbd5e1, 0.25] };
const BUBBLES = 40, DEPOSITS = 30;
const BEAKER_R = 1.4, BEAKER_H = 2.4, BEAKER_BASE = -2.2; // wire fallback geometry; the glass model is 2.6 high on the same base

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
  let prevReact = null; // the first draw never plays the success sound
  const rand = mulberry32(11);
  const dummy = new THREE.Object3D();
  let dirty = true;
  let mounted = false;
  // Control handlers run once at creation, before the first frame: requestRender is only safe after mount.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  // Activity series: one sphere per entry, strongest on the left. Each sphere has a label above it.
  const top = series.map((e, i) => {
    const mesh = new THREE.Mesh(
      new THREE.SphereGeometry(e.symbol === 'H' ? 0.22 : 0.3, 20, 14),
      ctx.plastic(colourOf(e.symbol)),
    );
    ctx.outline(mesh);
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

  // Beaker: wire outline as the fallback; the glass model replaces it when it arrives.
  const beakerWire = new THREE.CylinderGeometry(BEAKER_R, BEAKER_R, BEAKER_H, 32, 1, true);
  const beaker = new THREE.LineSegments(new THREE.EdgesGeometry(beakerWire), new THREE.LineBasicMaterial({ color: P.ink }));
  beakerWire.dispose();
  beaker.position.y = BEAKER_BASE + BEAKER_H / 2;
  // Liquid and the metal strip that goes into it. Their colour changes per click: private materials.
  const liquidMat = new THREE.MeshStandardMaterial({ color: 0xffffff, transparent: true, opacity: 0.3, roughness: 0.62, metalness: 0.05 });
  const liquid = new THREE.Mesh(new THREE.CylinderGeometry(1.3, 1.3, 1.6, 32), liquidMat);
  liquid.position.y = -1.4;
  const stripMat = ctx.plastic(P.iron, { unique: true });
  const strip = new THREE.Mesh(new THREE.BoxGeometry(0.3, 2.2, 0.1), stripMat);
  strip.position.set(0, -0.6, 0);
  ctx.scene.add(beaker, liquid, strip);
  ctx.contactShadow(new THREE.Vector3(0, BEAKER_BASE, 0), { radius: 1.6, opacity: 0.35, y: BEAKER_BASE });
  ctx.loadModel('beaker').then((group) => {
    if (!group) return;
    group.scale.setScalar(2.6);
    group.position.y = BEAKER_BASE;
    group.traverse((o) => {
      if (!o.isMesh) return;
      for (const m of Array.isArray(o.material) ? o.material : [o.material]) {
        m.transparent = true;
        m.opacity = 0.35;
        m.depthWrite = false;
      }
    });
    ctx.scene.remove(beaker);
    beaker.geometry.dispose();
    beaker.material.dispose();
    ctx.scene.add(group);
    ctx.requestRender();
  });

  // Gas bubbles (acid case): fixed spots in the liquid, rising with time. Unlit.
  const bubbleMat = new THREE.MeshBasicMaterial({ color: 0xe0f2fe });
  const bubbles = new THREE.InstancedMesh(new THREE.SphereGeometry(0.06, 10, 8), bubbleMat, BUBBLES);
  const bx = [], bz = [];
  for (let j = 0; j < BUBBLES; j++) {
    const a = rand() * 6.28, r = Math.sqrt(rand()) * 1.0;
    bx.push(Math.cos(a) * r);
    bz.push(Math.sin(a) * r);
  }
  // Deposited metal (salt case): small spheres on the strip surface, as children so they follow the strip.
  const depMat = ctx.plastic(0xffffff, { unique: true });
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
    // The rule comes from the series order (see sim/series.js); the reaction equation comes from the dataset.
    const ion = series.find((e) => e.symbol === sol.ion);
    const same = metal.symbol === ion.symbol;
    const react = reacts(series, metal.symbol, sol.ion);
    const acid = ion.symbol === 'H';
    if (react && prevReact === false) ctx.sound.success();
    prevReact = react;
    cur = { react, acid };
    const eq = reactionFor(data.reactions, metal.symbol, sol.key);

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
    ro.eq.set(react && eq ? eq : ctx.t('eq-none'));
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
