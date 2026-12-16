import * as THREE from 'three';
import { simulate, sample, period } from '../sim/pendulum.js';

// Presentation only: the swing is precomputed by the pure module from the facts; the scene draws it and the three energy bars.
const CYCLE = 12; // seconds before the swing restarts (a presentation window, not a fact)
const BOB_R = 0.3;
const PIVOT = new THREE.Vector3(0, 2.6, 0);
const BAR_X = [2.8, 4.5, 6.2];
const BAR_W = 0.7;
const BAR_BASE = -0.8;
const BAR_MAX = 3.2;
const CAM_X = 1.7; // the content (swing and bars) is centred around this x
const CAM_Y = 0.9;
const HALF_NEED = 5.6; // half-width in world units that must stay inside the frame

export function mount(ctx) {
  const { palette: P } = ctx;
  const G = ctx.fact('luc-g').value;
  const L = ctx.fact('nl-con-lac-dai').value; // 1 world unit = 1 m
  const M = ctx.fact('nl-con-lac-khoi-luong').value;
  const DRAG = ctx.fact('nl-con-lac-can').value;
  const state = { amp: 60, mode: 'none' };
  let dirty = true;
  let mounted = false;
  // Control handlers run once at creation, before the first frame: requestRender is only safe after mount.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  // Pendulum: rod, bob (with ink outline and a contact shadow under its lowest point) and the faint arc it sweeps.
  const rod = new THREE.Mesh(new THREE.BoxGeometry(0.04, L, 0.04), ctx.plastic('muted'));
  const bob = new THREE.Mesh(new THREE.SphereGeometry(BOB_R, 24, 16), ctx.plastic('warn'));
  const pivot = new THREE.Mesh(new THREE.SphereGeometry(0.08, 12, 8), ctx.plastic('text'));
  pivot.position.copy(PIVOT);
  ctx.outline(bob);
  ctx.scene.add(rod, bob, pivot);
  const shadow = ctx.contactShadow(bob, { radius: 0.5, opacity: 0.35, y: PIVOT.y - L - BOB_R });
  const arc = new THREE.Line(
    new THREE.BufferGeometry(),
    new THREE.LineBasicMaterial({ color: P.muted, transparent: true, opacity: 0.5 }),
  );
  ctx.scene.add(arc);

  // Energy bars: solid boxes scaled from the bottom edge at BAR_BASE, inside a faint outline of the full height.
  // Scaled non-uniformly, so they get edge lines rather than the hull outline.
  const barGeo = new THREE.BoxGeometry(BAR_W, 1, BAR_W);
  const barRoles = ['electron', 'good', 'bad'];
  const outlineGeo = new THREE.EdgesGeometry(new THREE.BoxGeometry(BAR_W, BAR_MAX, BAR_W));
  const outlineMat = new THREE.LineBasicMaterial({ color: P.muted, transparent: true, opacity: 0.45 });
  const bars = BAR_X.map((x, i) => {
    const frame = new THREE.LineSegments(outlineGeo, outlineMat);
    frame.position.set(x, BAR_BASE + BAR_MAX / 2, 0);
    ctx.scene.add(frame);
    const bar = new THREE.Mesh(barGeo, ctx.plastic(barRoles[i]));
    ctx.edges(bar);
    bar.position.x = x;
    ctx.scene.add(bar);
    return bar;
  });
  // Labels sit under each bar; the middle label drops one row so neighbouring labels never touch.
  const anchors = BAR_X.map((x, i) => {
    const a = new THREE.Object3D();
    a.position.set(x, BAR_BASE - 0.35 - (i === 1 ? 0.5 : 0), 0);
    ctx.scene.add(a);
    return a;
  });
  ctx.addLabel(ctx.t('lbl-wt'), anchors[0]);
  ctx.addLabel(ctx.t('lbl-wd'), anchors[1]);
  ctx.addLabel(ctx.t('lbl-heat'), anchors[2]);

  // Keeps the swing and the bars inside the frame at any stage size (desktop and 390px mobile).
  function fit(w, h) {
    const aspect = w / h;
    const d = Math.max(9, HALF_NEED / (Math.tan(THREE.MathUtils.degToRad(ctx.camera.fov / 2)) * aspect));
    ctx.camera.position.set(CAM_X, 1.2, d);
    ctx.camera.lookAt(CAM_X, CAM_Y, 0);
  }
  fit(ctx.size.width, ctx.size.height);
  ctx.onResize((w, h) => {
    fit(w, h);
    if (mounted) ctx.requestRender();
  });
  ctx.orbit({ minPolarAngle: 0.6, maxPolarAngle: 1.5, target: new THREE.Vector3(CAM_X, CAM_Y, 0) });

  ctx.ui.slider({
    label: ctx.t('amp-label'), min: 15, max: 80, step: 5, value: state.amp, unit: '°',
    onInput(v) { state.amp = v; touch(); },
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
    wt: ctx.ui.readout(ctx.t('ro-wt'), { live: false }),
    wd: ctx.ui.readout(ctx.t('ro-wd'), { live: false }),
    heat: ctx.ui.readout(ctx.t('ro-heat'), { live: false }),
    sum: ctx.ui.readout(ctx.t('ro-sum'), { live: false }),
    period: ctx.ui.readout(ctx.t('ro-period'), { live: false }),
  };
  mounted = true;

  // The whole 12 s swing is precomputed per control change; each frame reads one sample of it.
  let sim = null;
  function rebuild() {
    const theta0 = (state.amp * Math.PI) / 180;
    sim = simulate({ g: G, L, m: M, theta0, gamma: state.mode === 'some' ? DRAG : 0, duration: CYCLE });
    const per = period(sim);
    ro.period.set(per === null ? '–' : ctx.t('fmt-s', { v: ctx.num(per, 2) }));
    const pts = [];
    for (let i = 0; i <= 40; i++) {
      const th = -theta0 + (2 * theta0 * i) / 40;
      pts.push(new THREE.Vector3(PIVOT.x + L * Math.sin(th), PIVOT.y - L * Math.cos(th), 0));
    }
    arc.geometry.dispose();
    arc.geometry = new THREE.BufferGeometry().setFromPoints(pts);
  }

  return {
    update(dt, t) {
      if (dirty) {
        dirty = false;
        rebuild();
      }
      const s = sample(sim, t % CYCLE);
      const th = s.theta;

      rod.position.set(PIVOT.x + (L / 2) * Math.sin(th), PIVOT.y - (L / 2) * Math.cos(th), 0);
      rod.rotation.set(0, 0, th);
      bob.position.set(PIVOT.x + L * Math.sin(th), PIVOT.y - L * Math.cos(th), 0);
      shadow.position.x = bob.position.x;

      const values = [s.Ep, s.Ek, s.Q];
      bars.forEach((bar, i) => {
        const hgt = Math.max(0.02, (BAR_MAX * values[i]) / s.E0);
        bar.scale.y = hgt;
        bar.position.y = BAR_BASE + hgt / 2;
      });

      ro.wt.set(ctx.t('fmt-j', { v: ctx.num(s.Ep, 1) }));
      ro.wd.set(ctx.t('fmt-j', { v: ctx.num(s.Ek, 1) }));
      ro.heat.set(ctx.t('fmt-j', { v: ctx.num(s.Q, 1) }));
      ro.sum.set(ctx.t('fmt-j', { v: ctx.num(s.Ep + s.Ek + s.Q, 1) }));
    },
  };
}
