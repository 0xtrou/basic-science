import * as THREE from 'three';
import { geometry, partner, complement, hBonds } from '../sim/dna.js';

// Illustrative sequence, 20 base pairs, read from the top. Strand 1 shows SEQ, strand 2 its partners.
const SEQ = 'ATGCCGATTAGCTAGGCATC';
const N = SEQ.length;
const COMP = complement(SEQ);
const COLOUR = { A: 'bad', T: 'warn', G: 'good', C: 'electron' };
const STEP = 0.4;                                          // layout constant: world height of one base pair
const HB_OFF = { 2: [-0.04, 0.04], 3: [-0.07, 0, 0.07] }; // hydrogen bonds stacked along the axis

export function mount(ctx) {
  const { palette: P } = ctx;
  const state = { p: 0, view: 'all' };
  const geo = geometry({
    pairsPerTurn: ctx.fact('adn-cap-moi-vong').value,
    pitch: ctx.fact('adn-buoc-xoan').value,
    diameter: ctx.fact('adn-duong-kinh').value,
    rise: ctx.fact('adn-khoang-cach-cap').value,
    step: STEP,
  });
  const twist = geo.twist;
  const rk0 = geo.radius;   // backbone radius at zero separation
  const rb0 = rk0 - 0.6;    // bases sit inside the backbone
  let dirty = true;
  let mounted = false;
  // Control handlers run once at creation, before the first frame: requestRender is only safe after mount.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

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
  const ro = {
    pairs: ctx.ui.readout(ctx.t('ro-pairs'), { live: false }),
    hb: ctx.ui.readout(ctx.t('ro-hbonds'), { live: false }),
    turn: ctx.ui.readout(ctx.t('ro-turn'), { live: false }),
    rule: ctx.ui.readout(ctx.t('ro-rule')),
  };
  ro.rule.set(ctx.t('rule-text'));
  ro.turn.set(ctx.t('fmt-turn', { n: ctx.fact('adn-cap-moi-vong').value, l: ctx.num(ctx.fact('adn-buoc-xoan').value, 1) }));
  mounted = true;

  const helix = new THREE.Group();
  ctx.scene.add(helix);
  const baseGeo = new THREE.SphereGeometry(0.17, 20, 14);
  const bbGeo = new THREE.SphereGeometry(0.08, 12, 8);
  const silver = ctx.plastic('silver');

  // bases[s][i]: base of strand s at pair i. Strand 0 reads SEQ, strand 1 its partners.
  const bases = [[], []];
  const ghosts = [[], []];
  const bbs = [[], []];
  for (let s = 0; s < 2; s++) {
    for (let i = 0; i < N; i++) {
      const letter = s === 0 ? SEQ[i] : COMP[i];
      bases[s][i] = ctx.outline(new THREE.Mesh(baseGeo, ctx.plastic(COLOUR[letter])), { thickness: 0.02 });
      ghosts[s][i] = new THREE.Mesh(baseGeo, ctx.plastic(COLOUR[partner(letter)], { opacity: 0.55 }));
      ghosts[s][i].visible = false;
      bbs[s][i] = new THREE.Mesh(bbGeo, silver);
      helix.add(bases[s][i], ghosts[s][i], bbs[s][i]);
    }
  }

  // Backbone lines (one per strand), rungs (backbone to base, plus the pair bond between the two bases)
  // and hydrogen bonds (short segments between the bases of a pair, only while the pair is joined).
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
  const hbPos = new Float32Array(N * 3 * 6); // up to three bonds per pair, two points each
  const hbonds = new THREE.LineSegments(
    new THREE.BufferGeometry().setAttribute('position', new THREE.BufferAttribute(hbPos, 3)),
    new THREE.LineBasicMaterial({ color: P.muted }),
  );
  helix.add(hbonds);

  ctx.addLabel(ctx.t('lbl-strand'), bbs[0][12]);
  ctx.addLabel(ctx.t('lbl-pair'), bases[0][0]);
  ctx.addLabel(ctx.t('base-c'), bases[0][3]);
  ctx.addLabel(ctx.t('lbl-hbond'), bases[0][10]);

  // Pure function of state.p: separation and copies are recomputed from the slider only.
  function layout() {
    let separated = 0;
    let bonds = 0;
    let seg = 0;
    for (let i = 0; i < N; i++) {
      const sep = Math.min(1, Math.max(0, state.p * 1.5 * N - i)); // unzipping front moves down
      if (sep > 0.5) separated++;
      const ang = twist * i;
      const y = 3.8 - STEP * i;
      const rb = rb0 + 0.7 * sep;      // base distance from the axis
      const rk = rb + 0.6;             // backbone distance from the axis
      for (let s = 0; s < 2; s++) {
        const a = ang + s * Math.PI;
        const ux = Math.cos(a);
        const uz = Math.sin(a);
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
      const pairEnd = sep < 0.5 ? b1 : b0;
      [k0, b0, k1, b1, b0, pairEnd].forEach((q, j) => {
        r[o + j * 3] = q.x;
        r[o + j * 3 + 1] = q.y;
        r[o + j * 3 + 2] = q.z;
      });

      if (sep < 0.5) {
        const letter = SEQ[i];
        const n = hBonds(letter);
        for (let k = 0; k < n; k++) {
          const dy = HB_OFF[n][k];
          hbPos.set([b0.x, y + dy, b0.z, b1.x, y + dy, b1.z], seg * 6);
          seg++;
        }
        bonds += n;
      }
    }
    bbLines.forEach((l) => {
      l.geometry.attributes.position.needsUpdate = true;
      l.visible = state.view === 'all';
    });
    rungs.geometry.attributes.position.needsUpdate = true;
    rungs.visible = state.view === 'all';
    hbonds.geometry.attributes.position.needsUpdate = true;
    hbonds.geometry.setDrawRange(0, seg * 2);
    hbonds.visible = state.view === 'all';
    ro.pairs.set(ctx.t('fmt-pairs', { n: separated }));
    ro.hb.set(ctx.t('fmt-hb', { n: bonds }));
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
