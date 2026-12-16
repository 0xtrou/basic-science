import * as THREE from 'three';

// Illustrative sequence, 20 base pairs, read from the top. Strand 1 shows SEQ, strand 2 its partners.
const SEQ = 'ATGCCGATTAGCTAGGCATC';
const N = SEQ.length;
const PAIR = { A: 'T', T: 'A', G: 'C', C: 'G' };
const COLOUR = { A: 'bad', T: 'warn', G: 'good', C: 'electron' };
const STEP = 0.4;                       // height of one base pair
const TWIST = (2 * Math.PI * 2.5) / N;  // 2.5 turns over the helix

export function mount(ctx) {
  const { palette: P } = ctx;
  const state = { p: 0, view: 'all' };
  let dirty = true;
  let mounted = false;
  // Control handlers run once at creation, before the first frame: requestRender is only safe after mount.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  ctx.scene.add(new THREE.AmbientLight(0xffffff, 0.7));
  const sun = new THREE.DirectionalLight(0xffffff, 1.5);
  sun.position.set(3, 4, 5);
  ctx.scene.add(sun);
  ctx.camera.position.set(0, 0.5, 11);
  ctx.camera.lookAt(0, 0, 0);
  ctx.orbit({ minPolarAngle: 0.6, maxPolarAngle: 2.5 });

  ctx.ui.slider({
    label: ctx.t('unzip-label'), min: 0, max: 100, step: 1, value: 0, unit: '%',
    onInput(v) { state.p = v / 100; touch(); },
  });
  ctx.ui.buttons({
    label: ctx.t('view-label'),
    options: [{ value: 'all', text: ctx.t('view-all') }, { value: 'pairs', text: ctx.t('view-pairs') }],
    value: state.view,
    onChange(v) { state.view = v; touch(); },
  });
  const ro = { pairs: ctx.ui.readout(ctx.t('ro-pairs'), { live: false }), rule: ctx.ui.readout(ctx.t('ro-rule')) };
  ro.rule.set(ctx.t('rule-text'));
  mounted = true;

  const helix = new THREE.Group();
  ctx.scene.add(helix);
  const baseGeo = new THREE.SphereGeometry(0.17, 20, 14);
  const bbGeo = new THREE.SphereGeometry(0.08, 12, 8);
  const silver = new THREE.MeshStandardMaterial({ color: P.silver, roughness: 0.4 });
  const baseMat = {};
  const ghostMat = {};
  for (const k of Object.keys(COLOUR)) {
    baseMat[k] = new THREE.MeshStandardMaterial({ color: P[COLOUR[k]], roughness: 0.4 });
    ghostMat[k] = new THREE.MeshStandardMaterial({ color: P[COLOUR[k]], roughness: 0.4, transparent: true, opacity: 0.55 });
  }

  // bases[s][i]: base of strand s at pair i. Strand 0 reads SEQ, strand 1 its partners.
  const bases = [[], []];
  const ghosts = [[], []];
  const bbs = [[], []];
  for (let s = 0; s < 2; s++) {
    for (let i = 0; i < N; i++) {
      const letter = s === 0 ? SEQ[i] : PAIR[SEQ[i]];
      bases[s][i] = new THREE.Mesh(baseGeo, baseMat[letter]);
      ghosts[s][i] = new THREE.Mesh(baseGeo, ghostMat[PAIR[letter]]);
      ghosts[s][i].visible = false;
      bbs[s][i] = new THREE.Mesh(bbGeo, silver);
      helix.add(bases[s][i], ghosts[s][i], bbs[s][i]);
    }
  }

  // Backbone lines (one per strand) and rungs (backbone to base, plus the pair bond between the two bases).
  const bbPos = [new Float32Array(N * 3), new Float32Array(N * 3)];
  const bbLines = bbPos.map((arr) => {
    const g = new THREE.BufferGeometry();
    g.setAttribute('position', new THREE.BufferAttribute(arr, 3));
    const line = new THREE.Line(g, new THREE.LineBasicMaterial({ color: P.silver }));
    helix.add(line);
    return line;
  });
  const rungPos = new Float32Array(N * 6 * 3);
  const rungs = new THREE.LineSegments(
    new THREE.BufferGeometry().setAttribute('position', new THREE.BufferAttribute(rungPos, 3)),
    new THREE.LineBasicMaterial({ color: P.muted }),
  );
  helix.add(rungs);

  ctx.addLabel(ctx.t('lbl-strand'), bbs[0][12]);
  ctx.addLabel(ctx.t('lbl-pair'), bases[0][0]);
  ctx.addLabel(ctx.t('base-c'), bases[0][3]);

  // Pure function of state.p: separation and copies are recomputed from the slider only.
  function layout() {
    let separated = 0;
    for (let i = 0; i < N; i++) {
      const sep = Math.min(1, Math.max(0, state.p * 1.5 * N - i)); // unzipping front moves down
      if (sep > 0.5) separated++;
      const ang = TWIST * i;
      const y = 3.8 - STEP * i;
      for (let s = 0; s < 2; s++) {
        const a = ang + s * Math.PI;
        const ux = Math.cos(a);
        const uz = Math.sin(a);
        const rb = 0.6 + 0.7 * sep;      // base distance from the axis
        const rk = rb + 0.6;             // backbone distance from the axis
        bases[s][i].position.set(ux * rb, y, uz * rb);
        bases[s][i].visible = true;
        ghosts[s][i].position.set(ux * rb - uz * 0.36, y, uz * rb + ux * 0.36);
        ghosts[s][i].visible = sep > 0.5;
        bbs[s][i].position.set(ux * rk, y, uz * rk);
        bbs[s][i].visible = state.view === 'all';
        bbPos[s].set([ux * rk, y, uz * rk], i * 3);
      }
      const r = rungPos;
      const o = i * 18;
      const b0 = bases[0][i].position;
      const b1 = bases[1][i].position;
      const k0 = bbs[0][i].position;
      const k1 = bbs[1][i].position;
      [k0, b0, k1, b1, b0, b1].forEach((q, j) => {
        r[o + j * 3] = q.x;
        r[o + j * 3 + 1] = q.y;
        r[o + j * 3 + 2] = q.z;
      });
    }
    bbLines.forEach((l) => {
      l.geometry.attributes.position.needsUpdate = true;
      l.visible = state.view === 'all';
    });
    rungs.geometry.attributes.position.needsUpdate = true;
    rungs.visible = state.view === 'all';
    ro.pairs.set(ctx.t('fmt-pairs', { n: separated }));
  }

  return {
    update(dt, t) {
      if (dirty) {
        dirty = false;
        layout();
      }
      helix.rotation.y = 0.4 * t;
    },
  };
}
