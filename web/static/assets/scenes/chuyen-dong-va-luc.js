import * as THREE from 'three';
import { cart } from '../sim/cart.js';

// Presentation only: the run (force, friction, a, v, x) comes from the pure module and the facts; this file draws it.
const TRACK_TOP = -0.56;

export function mount(ctx) {
  const { palette: P } = ctx;
  const G = ctx.fact('luc-g').value;
  const MU = ctx.fact('cd-hsms').value;
  const TRACK = ctx.fact('cd-duong-ray').value; // 1 world unit = 1 m; the track runs from -TRACK/2 to TRACK/2
  const state = { F: 10, m: 2, mode: 'none' };
  let dirty = true;
  let mounted = false;
  // Control handlers run once at creation, before the first frame: requestRender is only safe after mount.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  // Track and tick marks, one per metre.
  const track = new THREE.Mesh(new THREE.BoxGeometry(TRACK, 0.08, 0.6), ctx.plastic('muted'));
  track.position.set(0, TRACK_TOP - 0.04, 0);
  ctx.scene.add(track);
  const tickGeo = new THREE.BoxGeometry(0.04, 0.14, 0.7);
  const tickMat = ctx.plastic('text');
  for (let i = 0; i <= TRACK; i++) {
    const tick = new THREE.Mesh(tickGeo, tickMat);
    tick.position.set(-TRACK / 2 + i, TRACK_TOP + 0.04, 0);
    ctx.scene.add(tick);
  }

  // Cart: built at unit size, then scaled by mass (visual only). Origin sits on the track.
  const car = new THREE.Group();
  const body = new THREE.Mesh(new THREE.BoxGeometry(1.2, 0.6, 0.8), ctx.plastic('accent'));
  body.position.y = 0.42;
  ctx.outline(body);
  car.add(body);
  const wheelGeo = new THREE.CylinderGeometry(0.12, 0.12, 0.1, 16);
  const wheelMat = ctx.plastic('text');
  for (const x of [-0.4, 0.4]) {
    const wheel = new THREE.Mesh(wheelGeo, wheelMat);
    wheel.rotation.x = Math.PI / 2;
    wheel.position.set(x, 0.12, 0.45);
    car.add(wheel);
  }
  ctx.scene.add(car);
  const shadow = ctx.contactShadow(car, { radius: 1.1, opacity: 0.35, y: TRACK_TOP });

  // Arrows: force (right, green), friction (left, red), velocity (right, yellow). Tips carry the labels.
  const forceArrow = new THREE.ArrowHelper(new THREE.Vector3(1, 0, 0), new THREE.Vector3(), 1, P.good);
  const frictionArrow = new THREE.ArrowHelper(new THREE.Vector3(-1, 0, 0), new THREE.Vector3(), 1, P.bad);
  const velArrow = new THREE.ArrowHelper(new THREE.Vector3(1, 0, 0), new THREE.Vector3(), 1, P.warn);
  ctx.scene.add(forceArrow, frictionArrow, velArrow);
  const forceTip = new THREE.Object3D();
  const frictionTip = new THREE.Object3D();
  const velTip = new THREE.Object3D();
  ctx.scene.add(forceTip, frictionTip, velTip);
  const lblForce = ctx.addLabel(ctx.t('lbl-force'), forceTip);
  const lblFriction = ctx.addLabel(ctx.t('lbl-friction'), frictionTip);
  const lblVelocity = ctx.addLabel(ctx.t('lbl-velocity'), velTip);

  ctx.camera.position.set(0, 2.5, 9);
  ctx.camera.lookAt(0, 0.3, 0);
  ctx.orbit({ minPolarAngle: 0.6, maxPolarAngle: 1.5 });

  ctx.ui.slider({
    label: ctx.t('force-label'), min: 0, max: 20, step: 1, value: state.F, unit: ' N',
    onInput(v) { state.F = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('mass-label'), min: 1, max: 10, step: 1, value: state.m, unit: ' kg',
    onInput(v) { state.m = v; touch(); },
  });
  ctx.ui.buttons({
    label: ctx.t('fric-label'),
    options: [
      { value: 'none', text: ctx.t('fric-none') },
      { value: 'some', text: ctx.t('fric-some') },
    ],
    value: state.mode,
    onChange(v) { state.mode = v; touch(); },
  });
  const ro = {
    net: ctx.ui.readout(ctx.t('ro-net')),
    acc: ctx.ui.readout(ctx.t('ro-acc')),
    t: ctx.ui.readout(ctx.t('ro-t'), { live: false }),
    v: ctx.ui.readout(ctx.t('ro-v'), { live: false }),
    x: ctx.ui.readout(ctx.t('ro-x'), { live: false }),
  };
  mounted = true;

  // Forces and acceleration depend only on the controls, so the run is built here, not per frame.
  let run = null;
  let F = 0;
  let m = 0;
  function rebuild() {
    F = state.F;
    m = state.m;
    run = cart({ F, m, mu: state.mode === 'some' ? MU : 0, g: G, trackLen: TRACK });
    car.scale.setScalar(0.8 + 0.06 * m);
    ro.net.set(F > 0 && !run.moving ? ctx.t('fmt-static') : ctx.t('fmt-n', { v: ctx.num(run.fNet, 1) }));
    ro.acc.set(ctx.t('fmt-ms2', { v: ctx.num(run.a, 1) }));
    forceArrow.visible = F > 0;
    frictionArrow.visible = run.fr > 0;
    lblFriction.el.style.display = run.fr > 0 ? '' : 'none';
    lblForce.el.style.display = F > 0 ? '' : 'none';
  }

  return {
    update(dt, t) {
      if (dirty) {
        dirty = false;
        rebuild();
      }
      const r = run.at(t);
      const xw = -TRACK / 2 + r.x;
      const s = car.scale.x;
      const top = TRACK_TOP + 0.72 * s + 0.25;

      car.position.set(xw, TRACK_TOP, 0);
      shadow.position.x = xw;

      forceArrow.position.set(xw, top, 0);
      forceArrow.setLength(Math.max(0.001, 0.12 * F), 0.25, 0.12);
      forceTip.position.set(xw + 0.12 * F, top, 0);

      frictionArrow.position.set(xw, top + 0.3, 0);
      frictionArrow.setLength(Math.max(0.001, 0.12 * run.fr), 0.25, 0.12);
      frictionTip.position.set(xw - 0.12 * run.fr, top + 0.3, 0);

      const vLen = Math.min(0.25 * r.v, 4);
      velArrow.visible = r.v > 0.01;
      velArrow.position.set(xw, top + 0.6, 0);
      velArrow.setLength(Math.max(0.001, vLen), 0.25, 0.12);
      velTip.position.set(xw + vLen, top + 0.6, 0);
      lblVelocity.el.style.display = r.v > 0.01 ? '' : 'none';

      ro.t.set(ctx.t('fmt-s', { v: ctx.num(r.tau, 1) }));
      ro.v.set(ctx.t('fmt-ms', { v: ctx.num(r.v, 1) }));
      ro.x.set(ctx.t('fmt-m', { v: ctx.num(r.x, 1) }));
    },
  };
}
