import * as THREE from 'three';
import { circuit, MM2 } from '../sim/wire.js';

// Electrons are drawn at a speed proportional to the current. This is for the picture only: real drift is millimetres per second.
const VIS_SPEED_PER_AMP = 0.15;
const N_E = 90;
const U_MAX = 12; // top of the voltage slider
const LAMP_Y = -1.8;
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
  const L0 = ctx.fact('dt-day-dai').value; // m
  const A0 = ctx.fact('dt-day-tiet-dien').value; // mm²
  const A0si = A0 * MM2;
  // Brightness reference: the largest current the controls can reach (best conductor, shortest, thickest, U_MAX).
  const minRho = Math.min(...materials.map((m) => m.resistivity.value));
  const iRef = circuit({ rho: minRho, L: L0, A: 4 * A0si, U: U_MAX }).I;
  const state = { mat: 'cu', u: 6, len: 1, area: 1 };
  let dirty = true;
  let mounted = false;
  let I = 0;
  let W = 2;
  let h = 1;
  let rad = 0.25;
  let batteryY = 0;
  let lampMat = null;
  let halo = null;
  // Control handlers run once at creation, before mount ends: requestRender is only safe after that.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  const world = new THREE.Group();
  ctx.scene.add(world);
  const unitCyl = new THREE.CylinderGeometry(1, 1, 1, 24);
  const ball = new THREE.SphereGeometry(1, 20, 14);
  // The wire is see-through so the electrons inside it stay visible.
  const wire = new THREE.Mesh(unitCyl, ctx.plastic('copper', { opacity: 0.4 }));
  const link = new THREE.Mesh(unitCyl, ctx.plastic('muted'));
  const batteryBox = new THREE.Mesh(new THREE.BoxGeometry(1.2, 1, 1), ctx.plastic('muted'));
  const back = [0, 1, 2, 3].map(() => new THREE.Mesh(unitCyl, ctx.plastic('muted')));
  const plus = new THREE.Mesh(ball, ctx.plastic('proton'));
  lampMat = ctx.plastic('panel', { unique: true });
  const lamp = new THREE.Mesh(ball, lampMat);
  lamp.scale.setScalar(0.28);
  const electrons = new THREE.InstancedMesh(ball, ctx.plastic('electron'), N_E);
  electrons.frustumCulled = false;
  const convArrow = new THREE.ArrowHelper(UP, new THREE.Vector3(), 1, P.warn, 0.12, 0.08);
  const elecArrow = new THREE.ArrowHelper(UP, new THREE.Vector3(), 1, P.electron, 0.12, 0.08);
  world.add(wire, link, batteryBox, ...back, plus, lamp, electrons, convArrow, elecArrow);
  ctx.outline(batteryBox);
  ctx.outline(lamp, { thickness: 0.02 });
  ctx.outline(plus, { thickness: 0.02 });
  const batteryShadow = ctx.contactShadow(new THREE.Vector3(), { radius: 0.9, opacity: 0.3, y: -0.6 });
  ctx.contactShadow(new THREE.Vector3(0, 0, 0), { radius: 0.4, opacity: 0.3, y: LAMP_Y - 0.4 });
  let batteryNode = batteryBox;
  let lampNode = lamp;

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

  // Swap in the delivered models only once they arrive; the procedural objects stay until then.
  const dropMesh = (obj, ownGeometry) => {
    world.remove(obj);
    obj.traverse((o) => {
      if (o.name.startsWith('outline:')) { o.geometry.dispose(); o.material.dispose(); }
    });
    if (ownGeometry) obj.geometry.dispose();
  };
  ctx.loadModel('battery').then((group) => {
    if (!group || ctx.isDisposed()) return;
    group.scale.setScalar(1.2);
    group.rotation.y = Math.PI / 2; // battery.glb is long along z; the circuit runs along x
    batteryY = -0.6;
    dropMesh(batteryBox, true);
    world.add(group);
    ctx.outline(group);
    batteryNode = group;
    touch();
  });
  ctx.loadModel('bulb').then((group) => {
    if (!group || ctx.isDisposed()) return;
    group.scale.setScalar(0.9);
    group.position.set(0, LAMP_Y - 0.45, 0);
    dropMesh(lamp, false);
    lampMat.dispose();
    lampMat = null;
    halo = new THREE.Mesh(
      new THREE.SphereGeometry(0.6, 24, 16),
      new THREE.MeshBasicMaterial({ color: P.warn, transparent: true, opacity: 0, blending: THREE.AdditiveBlending, depthWrite: false }),
    );
    halo.position.set(0, LAMP_Y, 0);
    world.add(group, halo);
    ctx.outline(group);
    lampNode = group;
    touch();
  });

  ctx.camera.position.set(0, 1.5, 10);
  ctx.orbit();

  ctx.ui.buttons({
    label: ctx.t('mat-label'),
    options: materials.map((m) => ({ value: m.key, text: ctx.tx(m.name) })),
    value: state.mat,
    onChange(v) { state.mat = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('u-label'), min: 0, max: U_MAX, step: 1, value: state.u, unit: ' V',
    onInput(v) { state.u = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('len-label'), min: 1, max: 4, step: 1, value: state.len, unit: ' ×', digits: 0,
    onInput(v) { state.len = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('area-label'), min: 1, max: 4, step: 1, value: state.area, unit: ' ×', digits: 0,
    onInput(v) { state.area = v; touch(); },
  });
  const ro = {
    rho: ctx.ui.readout(ctx.t('ro-rho')),
    len: ctx.ui.readout(ctx.t('ro-len')),
    area: ctx.ui.readout(ctx.t('ro-area')),
    r: ctx.ui.readout(ctx.t('ro-r')),
    i: ctx.ui.readout(ctx.t('ro-i')),
    p: ctx.ui.readout(ctx.t('ro-p')),
  };
  mounted = true;

  // R = rho·L / A, I = U / R, P = U·I, all in SI with the real resistivity from the dataset.
  function recalc() {
    const m = materials.find((x) => x.key === state.mat);
    const { R, I: current, P: power } = circuit({
      rho: m.resistivity.value, L: state.len * L0, A: state.area * A0si, U: state.u,
    });
    I = current;
    const glow = Math.min(1, I / iRef);
    W = 2 * state.len;
    h = W / 2;
    rad = 0.25 * Math.sqrt(state.area);
    wire.material = ctx.plastic(COLOR_OF[state.mat], { opacity: 0.4 });

    const bx = -h - 1.0;
    const hi = h + 0.25;
    place(wire, new THREE.Vector3(-h, 0, 0), new THREE.Vector3(h, 0, 0), rad);
    place(link, new THREE.Vector3(bx + 0.6, 0, 0), new THREE.Vector3(-h, 0, 0), 0.12);
    batteryNode.position.set(bx, batteryY, 0);
    batteryShadow.position.x = bx;
    plus.position.set(hi, 0, 0);
    plus.scale.setScalar(0.14);
    lampNode.position.set(0, LAMP_Y, 0);
    if (halo) {
      halo.material.opacity = 0.6 * glow;
    } else {
      lampMat.color.set(P.panel).lerp(new THREE.Color(P.warn), glow);
      lampMat.emissive.set(P.warn).multiplyScalar(glow);
    }
    place(back[0], new THREE.Vector3(hi, 0, 0), new THREE.Vector3(hi, LAMP_Y, 0), 0.04);
    place(back[1], new THREE.Vector3(hi, LAMP_Y, 0), new THREE.Vector3(0.28, LAMP_Y, 0), 0.04);
    place(back[2], new THREE.Vector3(-0.28, LAMP_Y, 0), new THREE.Vector3(bx, LAMP_Y, 0), 0.04);
    place(back[3], new THREE.Vector3(bx, LAMP_Y, 0), new THREE.Vector3(bx, -0.5, 0), 0.04);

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

    ro.rho.set(ctx.fmt(m.resistivity));
    ro.len.set(`${ctx.num(state.len * L0, 0)} m`);
    ro.area.set(`${ctx.num(state.area * A0, 2)} mm²`);
    ro.r.set(ctx.t('fmt-ohm', { v: ctx.sci(R, 3) }));
    ro.i.set(ctx.t('fmt-amp', { v: ctx.sci(I, 3) }));
    ro.p.set(ctx.t('fmt-watt', { v: ctx.sci(power, 3) }));
  }

  return {
    update(dt, t) {
      if (dirty) {
        dirty = false;
        recalc();
      }
      // Electrons start at spread-out points and drift toward +x, from the minus side to the plus side.
      const drift = VIS_SPEED_PER_AMP * I;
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
