import * as THREE from 'three';

// Illustration only: the wire runs from -len to +len (length 2 * len), its radius is 0.25 * sqrt(area),
// and electrons drift at 0.15 * I units per second, far faster than real drift speeds.
const N_E = 90;
const DRIFT_PER_AMP = 0.15;
const COLOR_OF = { ag: 'silver', cu: 'copper', au: 'gold', al: 'aluminium', fe: 'iron' };
const UP = new THREE.Vector3(0, 1, 0);
const tmpDir = new THREE.Vector3();
const dummy = new THREE.Object3D();

// Stretches the shared unit cylinder (height 1 along Y) so it runs from a to b with the given radius.
function place(mesh, a, b, r) {
  tmpDir.subVectors(b, a);
  const len = tmpDir.length();
  mesh.position.addVectors(a, b).multiplyScalar(0.5);
  mesh.quaternion.setFromUnitVectors(UP, tmpDir.normalize());
  mesh.scale.set(r, len, r);
}

export function mount(ctx) {
  const { palette: P } = ctx;
  const materials = ctx.data.resistivity;
  const cu = materials.find((m) => m.key === 'cu');
  const state = { mat: 'cu', u: 6, len: 1, area: 1 };
  let dirty = true;
  let mounted = false;
  let R = 2;
  let I = 3;
  let W = 2;
  let h = 1;
  let rad = 0.25;
  // Control handlers run once at creation, before mount ends: requestRender is only safe after that.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };
  const fmt = (v, d) => v.toFixed(d).replace('.', ctx.lang === 'vi' ? ',' : '.');

  ctx.scene.add(new THREE.AmbientLight(0xffffff, 0.8));
  const sun = new THREE.DirectionalLight(0xffffff, 1.2);
  sun.position.set(3, 5, 6);
  ctx.scene.add(sun);

  const world = new THREE.Group();
  ctx.scene.add(world);
  const unitCyl = new THREE.CylinderGeometry(1, 1, 1, 24);
  const unitBox = new THREE.BoxGeometry(1, 1, 1);
  const ball = new THREE.SphereGeometry(1, 20, 14);
  // The wire is see-through so the electrons inside it stay visible.
  const wireMat = new THREE.MeshStandardMaterial({
    color: P.copper, roughness: 0.35, metalness: 0.3, transparent: true, opacity: 0.4, depthWrite: false,
  });
  const plainMat = new THREE.MeshStandardMaterial({ color: P.muted, roughness: 0.5 });
  const plusMat = new THREE.MeshStandardMaterial({ color: P.proton, roughness: 0.4 });
  const lampMat = new THREE.MeshStandardMaterial({ color: P.panel, emissive: P.warn, roughness: 0.3 });
  const electronMat = new THREE.MeshStandardMaterial({ color: P.electron, roughness: 0.3 });
  const warnColor = new THREE.Color(P.warn);
  const panelColor = new THREE.Color(P.panel);

  const wire = new THREE.Mesh(unitCyl, wireMat);
  const link = new THREE.Mesh(unitCyl, plainMat);
  const battery = new THREE.Mesh(unitBox, plainMat);
  const back = [0, 1, 2, 3].map(() => new THREE.Mesh(unitCyl, plainMat));
  const plus = new THREE.Mesh(ball, plusMat);
  const lamp = new THREE.Mesh(ball, lampMat);
  const electrons = new THREE.InstancedMesh(ball, electronMat, N_E);
  electrons.frustumCulled = false;
  const convArrow = new THREE.ArrowHelper(UP, new THREE.Vector3(), 1, P.warn, 0.12, 0.08);
  const elecArrow = new THREE.ArrowHelper(UP, new THREE.Vector3(), 1, P.electron, 0.12, 0.08);
  world.add(wire, link, battery, ...back, plus, lamp, electrons, convArrow, elecArrow);

  const anchors = {
    minus: new THREE.Object3D(),
    plus: new THREE.Object3D(),
    conv: new THREE.Object3D(),
    elec: new THREE.Object3D(),
  };
  world.add(anchors.minus, anchors.plus, anchors.conv, anchors.elec);
  ctx.addLabel('−', anchors.minus);
  ctx.addLabel('+', anchors.plus);
  ctx.addLabel(ctx.t('lbl-conv'), anchors.conv);
  ctx.addLabel(ctx.t('lbl-elec'), anchors.elec);

  ctx.camera.position.set(0, 1.5, 10);
  ctx.orbit();

  ctx.ui.buttons({
    label: ctx.t('mat-label'),
    options: materials.map((m) => ({ value: m.key, text: ctx.tx(m.name) })),
    value: state.mat,
    onChange(v) { state.mat = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('u-label'), min: 0, max: 12, step: 1, value: state.u, unit: ' V',
    onInput(v) { state.u = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('len-label'), min: 1, max: 4, step: 1, value: state.len, unit: ' ×',
    onInput(v) { state.len = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('area-label'), min: 1, max: 4, step: 1, value: state.area, unit: ' ×',
    onInput(v) { state.area = v; touch(); },
  });
  const ro = {
    r: ctx.ui.readout(ctx.t('ro-r')),
    i: ctx.ui.readout(ctx.t('ro-i')),
    p: ctx.ui.readout(ctx.t('ro-p')),
  };
  mounted = true;

  // Resistance R = 2 * rho_rel * l / S (ohm), with rho_rel = rho / rho_copper from the dataset.
  function recalc() {
    const m = materials.find((x) => x.key === state.mat);
    const rhoRel = (m.resistivity.mantissa / cu.resistivity.mantissa)
      * 10 ** (m.resistivity.exp10 - cu.resistivity.exp10);
    R = (2 * rhoRel * state.len) / state.area;
    I = state.u / R;
    const power = state.u * I;
    W = 2 * state.len;
    h = W / 2;
    rad = 0.25 * Math.sqrt(state.area);
    wireMat.color.setHex(P[COLOR_OF[state.mat]]);

    const bx = -h - 1.0;
    const hi = h + 0.25;
    place(wire, new THREE.Vector3(-h, 0, 0), new THREE.Vector3(h, 0, 0), rad);
    place(link, new THREE.Vector3(bx + 0.6, 0, 0), new THREE.Vector3(-h, 0, 0), 0.12);
    battery.position.set(bx, 0, 0);
    battery.scale.set(1.2, 1, 1);
    plus.position.set(hi, 0, 0);
    plus.scale.setScalar(0.14);
    lamp.position.set(0, -1.8, 0);
    lamp.scale.setScalar(0.28);
    place(back[0], new THREE.Vector3(hi, 0, 0), new THREE.Vector3(hi, -1.8, 0), 0.04);
    place(back[1], new THREE.Vector3(hi, -1.8, 0), new THREE.Vector3(0.28, -1.8, 0), 0.04);
    place(back[2], new THREE.Vector3(-0.28, -1.8, 0), new THREE.Vector3(bx, -1.8, 0), 0.04);
    place(back[3], new THREE.Vector3(bx, -1.8, 0), new THREE.Vector3(bx, -0.5, 0), 0.04);

    anchors.minus.position.set(bx - 0.8, 0.1, 0);
    anchors.plus.position.set(hi, 0.4, 0);
    convArrow.position.set(W * 0.25, 0.85, 0);
    convArrow.setDirection(new THREE.Vector3(-1, 0, 0));
    convArrow.setLength(W * 0.4, 0.12, 0.08);
    elecArrow.position.set(-W * 0.25, 1.3, 0);
    elecArrow.setDirection(new THREE.Vector3(1, 0, 0));
    elecArrow.setLength(W * 0.4, 0.12, 0.08);
    anchors.conv.position.set(W * 0.25, 1.05, 0);
    anchors.elec.position.set(-W * 0.25, 1.5, 0);

    const b = Math.min(1, Math.max(0, I / 6));
    lampMat.color.copy(panelColor).lerp(warnColor, b);
    lampMat.emissive.copy(warnColor).multiplyScalar(b);

    ro.r.set(ctx.t('fmt-ohm', { v: fmt(R, 2) }));
    ro.i.set(ctx.t('fmt-amp', { v: fmt(I, 2) }));
    ro.p.set(ctx.t('fmt-watt', { v: fmt(power, 2) }));
  }

  return {
    update(dt, t) {
      if (dirty) {
        dirty = false;
        recalc();
      }
      // Electrons start at spread-out points and drift toward +x, from the minus side to the plus side.
      const drift = DRIFT_PER_AMP * I;
      for (let i = 0; i < N_E; i++) {
        const x0 = ((i * 0.618034) % 1) * W;
        const s = (((x0 + drift * t) % W) + W) % W;
        dummy.position.set(-h + s, Math.sin(i * 12.9898) * rad * 0.5, Math.cos(i * 78.233) * rad * 0.5);
        dummy.scale.setScalar(0.07);
        dummy.updateMatrix();
        electrons.setMatrixAt(i, dummy.matrix);
      }
      electrons.instanceMatrix.needsUpdate = true;
    },
  };
}
