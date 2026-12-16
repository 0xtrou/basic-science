import * as THREE from 'three';

// Illustration only: a cart on a track, pushed by a force. G is the free-fall constant used for friction.
const G = 9.8;
const TRACK = 10; // track runs from x = -5 to x = 5
const CYCLE = 4; // seconds before the cart wraps back to the start
const MU = 0.2;
const TRACK_TOP = -0.56;

export function mount(ctx) {
  const { palette: P } = ctx;
  const state = { F: 10, m: 2, mode: 'none' };
  let dirty = true;
  let mounted = false;
  // Control handlers run once at creation, before the first frame: requestRender is only safe after mount.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  ctx.scene.add(new THREE.AmbientLight(0xffffff, 0.7));
  const sun = new THREE.DirectionalLight(0xffffff, 1.5);
  sun.position.set(3, 5, 6);
  ctx.scene.add(sun);

  // Track and tick marks.
  const trackMat = new THREE.MeshStandardMaterial({ color: P.muted, roughness: 0.6 });
  const track = new THREE.Mesh(new THREE.BoxGeometry(TRACK, 0.08, 0.6), trackMat);
  track.position.set(0, TRACK_TOP - 0.04, 0);
  ctx.scene.add(track);
  const tickMat = new THREE.MeshBasicMaterial({ color: P.text });
  const tickGeo = new THREE.BoxGeometry(0.04, 0.14, 0.7);
  for (let x = -5; x <= 5; x++) {
    const tick = new THREE.Mesh(tickGeo, tickMat);
    tick.position.set(x, TRACK_TOP + 0.04, 0);
    ctx.scene.add(tick);
  }

  // Cart: built at unit size, then scaled by mass. Origin sits on the track.
  const cart = new THREE.Group();
  const body = new THREE.Mesh(new THREE.BoxGeometry(1.2, 0.6, 0.8), new THREE.MeshStandardMaterial({ color: P.accent, roughness: 0.4 }));
  body.position.y = 0.42;
  cart.add(body);
  const wheelGeo = new THREE.CylinderGeometry(0.12, 0.12, 0.1, 16);
  const wheelMat = new THREE.MeshStandardMaterial({ color: P.text, roughness: 0.8 });
  for (const x of [-0.4, 0.4]) {
    const wheel = new THREE.Mesh(wheelGeo, wheelMat);
    wheel.rotation.x = Math.PI / 2;
    wheel.position.set(x, 0.12, 0.45);
    cart.add(wheel);
  }
  ctx.scene.add(cart);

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

  const num = (v, d) => {
    const s = v.toFixed(d);
    return ctx.lang === 'vi' ? s.replace('.', ',') : s;
  };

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
    v: ctx.ui.readout(ctx.t('ro-v'), { live: false }),
    x: ctx.ui.readout(ctx.t('ro-x'), { live: false }),
  };
  mounted = true;

  // Forces and acceleration depend only on the controls, so they are set here, not per frame.
  let fr = 0;
  let F = 0;
  let m = 0;
  function rebuild() {
    F = state.F;
    m = state.m;
    fr = state.mode === 'some' ? MU * m * G : 0;
    const net = Math.max(F - fr, 0);
    const a = net / m;
    const scale = 0.8 + 0.06 * m;
    cart.scale.setScalar(scale);
    ro.net.set(F > 0 && F <= fr ? ctx.t('fmt-static') : ctx.t('fmt-n', { v: num(net, 1) }));
    ro.acc.set(ctx.t('fmt-ms2', { v: num(a, 1) }));
    forceArrow.visible = F > 0;
    frictionArrow.visible = fr > 0;
    lblFriction.el.style.display = fr > 0 ? '' : 'none';
    lblForce.el.style.display = F > 0 ? '' : 'none';
  }

  return {
    update(dt, t) {
      if (dirty) {
        dirty = false;
        rebuild();
      }
      const net = Math.max(F - fr, 0);
      const a = net / m;
      const tau = t % CYCLE;
      const v = a * tau;
      const x = 0.5 * a * tau * tau;
      const xw = ((x % TRACK) + TRACK) % TRACK - TRACK / 2;
      const s = 0.8 + 0.06 * m;
      const top = TRACK_TOP + 0.72 * s + 0.25;

      cart.position.set(xw, TRACK_TOP, 0);

      forceArrow.position.set(xw, top, 0);
      forceArrow.setLength(Math.max(0.001, 0.12 * F), 0.25, 0.12);
      forceTip.position.set(xw + 0.12 * F, top, 0);

      frictionArrow.position.set(xw, top + 0.3, 0);
      frictionArrow.setLength(Math.max(0.001, 0.12 * fr), 0.25, 0.12);
      frictionTip.position.set(xw - 0.12 * fr, top + 0.3, 0);

      const vLen = Math.min(0.25 * v, 4);
      velArrow.visible = v > 0.01;
      velArrow.position.set(xw, top + 0.6, 0);
      velArrow.setLength(Math.max(0.001, vLen), 0.25, 0.12);
      velTip.position.set(xw + vLen, top + 0.6, 0);
      lblVelocity.el.style.display = v > 0.01 ? '' : 'none';

      ro.v.set(ctx.t('fmt-ms', { v: num(v, 1) }));
      ro.x.set(ctx.t('fmt-m', { v: num(x, 1) }));
    },
  };
}
