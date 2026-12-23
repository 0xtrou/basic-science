import * as THREE from 'three';

// Two bond models driven by one progress value (0 to 100). Every pose is a function of p, so update(0, t) is the true state.
const ease = (p) => p * p * (3 - 2 * p);
const clamp01 = (x) => Math.min(1, Math.max(0, x));
const lerp = (a, b, s) => a + (b - a) * s;

export function mount(ctx) {
  const { palette: P } = ctx;
  // Half of the H-O-H angle, from the lesson fact (104.5 degrees).
  const HALF_ANGLE = (ctx.fact('lk-nuoc-goc').value / 2) * Math.PI / 180;
  const state = { mode: 'ion', value: 0 };
  let mounted = false;
  let built = null;
  let current = null;
  let lastPhase = null;
  const touch = () => {
    if (mounted) ctx.requestRender();
  };


  const sphereGeo = new THREE.SphereGeometry(1, 32, 24);
  const ringGeo = (r) => new THREE.TorusGeometry(r, 0.012, 8, 128);
  const electronGeo = new THREE.SphereGeometry(0.1, 16, 12);
  const smallGeo = new THREE.SphereGeometry(0.09, 12, 10);

  ctx.ui.buttons({
    label: ctx.t('mode-label'),
    options: [
      { value: 'ion', text: ctx.t('mode-ion') },
      { value: 'cov', text: ctx.t('mode-cov') },
    ],
    value: state.mode,
    onChange(v) { state.mode = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('progress-label'), min: 0, max: 100, step: 1, value: state.value, unit: '%',
    onInput(v) { state.value = v; touch(); },
  });
  const ro = ctx.ui.readout(ctx.t('ro-phase'));
  mounted = true;

  function disposeMode(m) {
    m.labels.forEach((l) => l.remove());
    ctx.scene.remove(m.group);
    m.group.traverse((o) => {
      o.geometry?.dispose();
      [].concat(o.material ?? []).forEach((mt) => mt.dispose());
    });
  }

  function ionic() {
    const group = new THREE.Group();
    const na = new THREE.Mesh(sphereGeo, ctx.plastic('cation'));
    const cl = new THREE.Mesh(sphereGeo, ctx.plastic('anion'));
    ctx.outline(na);
    ctx.outline(cl);
    // ringMat fades in pose(), so it is unique.
    const ringMat = ctx.plastic('muted', { opacity: 0.5, unique: true });
    const naRing = new THREE.Mesh(ringGeo(1.4), ringMat);
    const clRing = new THREE.Mesh(ringGeo(1.6), ringMat);
    const eMat = ctx.plastic('electron');
    // Electron 0 belongs to Na; electrons 1 to 7 are Cl's. Cl slots are 8 positions at 45 degree steps.
    const electrons = Array.from({ length: 8 }, () => new THREE.Mesh(electronGeo, eMat));
    const clSlots = [0, 1, 3, 4, 5, 6, 7];
    const line = new THREE.Mesh(
      new THREE.CylinderGeometry(0.012, 0.012, 1, 8),
      ctx.plastic('text'),
    );
    line.rotation.z = Math.PI / 2;
    line.visible = false;
    const mid = new THREE.Object3D();
    group.add(na, cl, naRing, clRing, line, mid, ...electrons);
    const labels = [
      ctx.addLabel('Na', na),
      ctx.addLabel('Cl', cl),
      ctx.addLabel(ctx.t('lbl-attract'), mid),
    ];
    const attract = labels[2];
    let ionised = false; // Na⁺ and Cl⁻ labels switch once at p = 0.6
    return {
      group,
      labels,
      pose(p) {
        const e = ease(p);
        const s2 = clamp01((p - 0.6) / 0.3);
        const naX = -3.2 + 2.2 * e;
        const clX = 3.2 - 2.2 * e;
        const rE = lerp(1.6, 1.3, s2);
        na.position.set(naX, 0, 0);
        naRing.position.set(naX, 0, 0);
        cl.position.set(clX, 0, 0);
        clRing.position.set(clX, 0, 0);
        na.scale.setScalar(lerp(0.9, 0.7, s2));
        cl.scale.setScalar(lerp(1.1, 1.25, s2));
        ringMat.opacity = 0.5 * (1 - clamp01((p - 0.5) / 0.2));
        // Electron 0: leaves Na's ring for p 0.3 to 0.6, then sits on Cl's ring at the top.
        const s1 = ease(clamp01((p - 0.3) / 0.3));
        electrons[0].position.set(lerp(naX + 1.4, clX, s1), lerp(0, rE, s1), 0);
        clSlots.forEach((k, i) => {
          const a = (k * Math.PI) / 4;
          electrons[i + 1].position.set(clX + rE * Math.cos(a), rE * Math.sin(a), 0);
        });
        if (p >= 0.6 && !ionised) {
          ionised = true;
          labels[0].setText('Na⁺');
          labels[1].setText('Cl⁻');
        } else if (p < 0.6 && ionised) {
          ionised = false;
          labels[0].setText('Na');
          labels[1].setText('Cl');
        }
        line.position.set(0, 0, 0);
        line.scale.set(1, clX - naX, 1);
        line.rotation.z = Math.PI / 2;
        line.visible = p >= 0.9;
        mid.position.set(0, -1.5, 0);
        attract.el.style.display = p >= 0.9 ? '' : 'none';
      },
    };
  }

  function covalent() {
    const group = new THREE.Group();
    const O = new THREE.Mesh(sphereGeo, ctx.plastic('bad'));
    O.scale.setScalar(0.85);
    ctx.outline(O);
    const hMat = ctx.plastic('silver');
    const dirs = [-1, 1].map((s) => new THREE.Vector3(s * Math.sin(HALF_ANGLE), -Math.cos(HALF_ANGLE), 0));
    const H = dirs.map(() => {
      const m = new THREE.Mesh(sphereGeo, hMat);
      m.scale.setScalar(0.5);
      return m;
    });
    // These three fade in pose(), so each is unique.
    const ringMat = ctx.plastic('muted', { opacity: 0.5, unique: true });
    const preMat = ctx.plastic('electron', { opacity: 1, unique: true });
    const sharedMat = ctx.plastic('electron', { opacity: 0, unique: true });
    const oRing = new THREE.Mesh(ringGeo(1.3), ringMat);
    const hRings = H.map(() => new THREE.Mesh(ringGeo(0.8), ringMat));
    const oBondElectrons = Array.from({ length: 2 }, () => new THREE.Mesh(smallGeo, preMat));
    const oLoneElectrons = Array.from({ length: 4 }, () => new THREE.Mesh(smallGeo, ctx.plastic('electron')));
    const hElectrons = H.map(() => new THREE.Mesh(smallGeo, preMat));
    const shared = Array.from({ length: 4 }, () => new THREE.Mesh(smallGeo, sharedMat));
    group.add(O, ...H, oRing, ...hRings, ...oBondElectrons, ...oLoneElectrons, ...hElectrons, ...shared);
    const labels = [ctx.addLabel('O', O), ctx.addLabel('H', H[0]), ctx.addLabel('H', H[1])];
    return {
      group,
      labels,
      pose(p, t) {
        const e = ease(p);
        const f = clamp01((p - 0.5) / 0.3); // 0 before the bond forms, 1 once shared pairs are shown
        const dist = lerp(2.8, 1.7, e);
        H.forEach((m, i) => {
          m.position.copy(dirs[i]).multiplyScalar(dist);
          hRings[i].position.copy(m.position);
          const a = t * 1.5 + i * Math.PI;
          hElectrons[i].position.set(
            m.position.x + 0.8 * Math.cos(a), m.position.y + 0.8 * Math.sin(a), 0,
          );
          const mid = m.position.clone().multiplyScalar(0.5);
          for (let j = 0; j < 2; j++) {
            const b = t * 2 + i * Math.PI + j * Math.PI;
            shared[2 * i + j].position.set(mid.x + 0.18 * Math.cos(b), mid.y + 0.18 * Math.sin(b), 0);
          }
        });
        oBondElectrons.forEach((m, k) => {
          const a = ((k + 4) * Math.PI) / 3 + t * 0.6;
          m.position.set(1.3 * Math.cos(a), 1.3 * Math.sin(a), 0);
        });
        const loneAngles = [0.65, 0.95, Math.PI - 0.95, Math.PI - 0.65];
        oLoneElectrons.forEach((m, k) => {
          const orbitA = (k * Math.PI) / 3 + t * 0.6;
          const ox = 1.3 * Math.cos(orbitA), oy = 1.3 * Math.sin(orbitA);
          const la = loneAngles[k];
          const lx = 1.15 * Math.cos(la), ly = 1.15 * Math.sin(la);
          m.position.set(lerp(ox, lx, f), lerp(oy, ly, f), 0);
        });
        ringMat.opacity = 0.5 * (1 - f);
        preMat.opacity = 1 - f;
        sharedMat.opacity = f;
        shared.forEach((m) => { m.visible = f > 0; });
      },
    };
  }

  function build(mode) {
    if (current) disposeMode(current);
    current = mode === 'cov' ? covalent() : ionic();
    ctx.scene.add(current.group);
    if (mode === 'cov') {
      ctx.camera.position.set(0, 0, 8);
    } else {
      ctx.camera.position.set(0, 1, 9);
    }
    ctx.camera.lookAt(0, 0, 0);
    built = mode;
  }

  function phaseKey(mode, p) {
    if (mode === 'cov') return p < 0.5 ? 'cov-p1' : p < 0.8 ? 'cov-p2' : 'cov-p3';
    return p < 0.3 ? 'ion-p1' : p < 0.6 ? 'ion-p2' : 'ion-p3';
  }

  return {
    update(dt, t) {
      if (built !== state.mode) build(state.mode);
      const p = state.value / 100;
      current.pose(p, t);
      const key = phaseKey(state.mode, p);
      if (key !== lastPhase) {
        lastPhase = key;
        ro.set(ctx.t(key));
      }
    },
    dispose() {
      sphereGeo.dispose();
      electronGeo.dispose();
      smallGeo.dispose();
    },
  };
}
