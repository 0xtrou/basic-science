import * as THREE from 'three';
import { emfCoil, fluxCoil, peakEmf } from '../sim/induction.js';

// Layout constants only: the magnet swings x = AMP sin(omega t) past the coil. The physics is in sim/induction.js.
const AMP = 3;
const OMEGA_PER_SPEED = 1.5;
const SPEED_MAX = 3;
const RING_A = 0.9; // drawn ring radius
const SPACING = 0.25;
const N_PLOT = 120;
const PLOT = { x0: 2.4, x1: 5.2, y: -2.8, h: 1.3 };
const TWO_PI = 2 * Math.PI;

export function mount(ctx) {
  const { palette: P } = ctx;
  const N = ctx.fact('dtu-so-vong').value;
  const ringX = Array.from({ length: N }, (_, k) => (k - (N - 1) / 2) * SPACING);
  const coil = { ringX, a: RING_A };
  // Reference strengths: the peak at speed 1 (readout scale) and at the fastest speed (plot scale). Peak is linear in speed.
  const peak1 = peakEmf({ ...coil, amp: AMP, omega: OMEGA_PER_SPEED });
  const peakMax = peakEmf({ ...coil, amp: AMP, omega: OMEGA_PER_SPEED * SPEED_MAX });
  const flux0 = fluxCoil({ ...coil, x: 0 });
  const state = { move: 'swing', speed: 1.5 };
  let mounted = false;
  let plotDirty = true;
  let dirKey = null;
  let explainKey = null;
  // Control handlers run once at creation, before mount ends: requestRender is only safe after that.
  const touch = () => {
    plotDirty = true;
    if (mounted) ctx.requestRender();
  };

  // Magnet: 2.4 long along x, left half north (red), right half south (blue).
  // Labels hang on anchors so they stay put when the delivered model replaces the two boxes.
  const magnet = new THREE.Group();
  ctx.scene.add(magnet);
  const halfGeo = new THREE.BoxGeometry(1.2, 0.6, 0.6);
  const north = new THREE.Mesh(halfGeo, ctx.plastic('bad'));
  const south = new THREE.Mesh(halfGeo, ctx.plastic('electron'));
  north.position.x = -0.6;
  south.position.x = 0.6;
  const northAnchor = new THREE.Object3D();
  const southAnchor = new THREE.Object3D();
  northAnchor.position.x = -0.6;
  southAnchor.position.x = 0.6;
  magnet.add(north, south, northAnchor, southAnchor);
  ctx.addLabel('N', northAnchor);
  ctx.addLabel('S', southAnchor);
  ctx.loadModel('magnet').then((group) => {
    if (!group || ctx.isDisposed()) return;
    group.scale.setScalar(0.7);
    north.visible = false;
    south.visible = false;
    magnet.add(group);
  });

  // Field lines: dipole curves r = 1.8 sin^2(theta), rotated about the x axis in six planes.
  const lineMat = new THREE.LineBasicMaterial({ color: P.muted, transparent: true, opacity: 0.6 });
  for (let k = 0; k < 6; k++) {
    const phi = (k * Math.PI) / 6;
    const pts = [];
    for (let j = 0; j <= 96; j++) {
      const th = (j / 96) * Math.PI * 2;
      const r = 1.8 * Math.sin(th) ** 2;
      const rho = r * Math.sin(th);
      pts.push(new THREE.Vector3(r * Math.cos(th), rho * Math.cos(phi), rho * Math.sin(phi)));
    }
    magnet.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints(pts), lineMat));
  }

  // Coil: one ring per turn in the plane perpendicular to x, wired to a lamp below.
  const ringGeo = new THREE.TorusGeometry(RING_A, 0.05, 10, 48);
  for (const x of ringX) {
    const ring = new THREE.Mesh(ringGeo, ctx.plastic('copper'));
    ring.rotation.y = Math.PI / 2;
    ring.position.x = x;
    ctx.scene.add(ring);
  }
  const unitCyl = new THREE.CylinderGeometry(1, 1, 1, 12);
  const leads = [0, 1].map(() => new THREE.Mesh(unitCyl, ctx.plastic('muted')));
  const lampLead = new THREE.Vector3(0, -2.2, 0);
  place(leads[0], new THREE.Vector3(-0.75, -0.9, 0), lampLead, 0.03);
  place(leads[1], new THREE.Vector3(0.75, -0.9, 0), lampLead, 0.03);
  ctx.scene.add(...leads);
  const lampMat = ctx.plastic('panel', { unique: true });
  const lamp = new THREE.Mesh(new THREE.SphereGeometry(0.4, 24, 16), lampMat);
  lamp.position.copy(lampLead);
  ctx.scene.add(lamp);
  ctx.outline(lamp, { thickness: 0.02 });
  const warnColor = new THREE.Color(P.warn);
  const panelColor = new THREE.Color(P.panel);

  // EMF over one period (phase 0 to 2 pi), drawn lower right. Redrawn only when the speed or mode changes.
  const plotGeo = new THREE.BufferGeometry();
  plotGeo.setAttribute('position', new THREE.Float32BufferAttribute(N_PLOT * 3, 3));
  const plot = new THREE.Line(plotGeo, new THREE.LineBasicMaterial({ color: P.ink }));
  const baseline = new THREE.Line(
    new THREE.BufferGeometry().setFromPoints([new THREE.Vector3(PLOT.x0, PLOT.y, 0), new THREE.Vector3(PLOT.x1, PLOT.y, 0)]),
    new THREE.LineBasicMaterial({ color: P.muted }),
  );
  const marker = new THREE.Mesh(new THREE.SphereGeometry(0.08, 14, 10), ctx.plastic('warn'));
  ctx.scene.add(plot, baseline, marker);
  ctx.addLabel(ctx.t('lbl-plot'), new THREE.Vector3(PLOT.x0, PLOT.y + PLOT.h / 2 + 0.25, 0));
  const plotX = (u) => PLOT.x0 + ((PLOT.x1 - PLOT.x0) * u) / TWO_PI;
  const plotY = (emf) => PLOT.y + (PLOT.h / 2) * (emf / peakMax);
  const emfAt = (phase, omega) => emfCoil({ ...coil, x: AMP * Math.sin(phase), vx: AMP * omega * Math.cos(phase) });
  function drawPlot(omega) {
    const pos = plotGeo.attributes.position;
    for (let i = 0; i < N_PLOT; i++) {
      const u = (TWO_PI * i) / (N_PLOT - 1);
      pos.setXYZ(i, plotX(u), plotY(emfAt(u, omega)), 0);
    }
    pos.needsUpdate = true;
  }

  ctx.camera.position.set(0, 1.2, 10);
  ctx.orbit();

  ctx.ui.buttons({
    label: ctx.t('move-label'),
    options: [
      { value: 'swing', text: ctx.t('move-swing') },
      { value: 'still', text: ctx.t('move-still') },
    ],
    value: state.move,
    onChange(v) { state.move = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('speed-label'), min: 0, max: SPEED_MAX, step: 0.5, value: state.speed, unit: ' ×',
    onInput(v) { state.speed = v; touch(); },
  });
  const ro = {
    induced: ctx.ui.readout(ctx.t('ro-induced'), { live: false }),
    flux: ctx.ui.readout(ctx.t('ro-flux')),
    dir: ctx.ui.readout(ctx.t('ro-dir')),
    explain: ctx.ui.readout(ctx.t('ro-explain')),
  };
  mounted = true;

  return {
    update(dt, t) {
      const omega = OMEGA_PER_SPEED * state.speed;
      const moving = state.move === 'swing';
      if (plotDirty) {
        plotDirty = false;
        drawPlot(moving ? omega : 0);
      }
      const phase = omega * t;
      const x = moving ? AMP * Math.sin(phase) : 0;
      const vx = moving ? AMP * omega * Math.cos(phase) : 0;
      magnet.position.x = x;

      const emf = emfCoil({ ...coil, x, vx });
      const glow = Math.min(1, Math.abs(emf) / (peak1 * 2));
      lampMat.color.copy(panelColor).lerp(warnColor, glow);
      lampMat.emissive.copy(warnColor).multiplyScalar(glow);
      ro.induced.set(ctx.t('fmt-emf', { v: ctx.num(emf / peak1, 2) }));
      ro.flux.set(ctx.num(fluxCoil({ ...coil, x }) / flux0, 2));

      marker.visible = moving;
      marker.position.set(plotX(((phase % TWO_PI) + TWO_PI) % TWO_PI), plotY(emf), 0);

      // Live regions: only write when the meaning changes.
      const dir = Math.abs(emf) > 0.02 * peak1 ? (emf > 0 ? 'dir-pos' : 'dir-neg') : 'dir-none';
      if (dir !== dirKey) {
        dirKey = dir;
        ro.dir.set(ctx.t(dir));
      }
      const explain = dir === 'dir-none' ? 'explain-off' : 'explain-on';
      if (explain !== explainKey) {
        explainKey = explain;
        ro.explain.set(ctx.t(explain));
      }
    },
  };
}

// Stretches the shared unit cylinder (height 1 along Y) so it runs from a to b with the given radius.
const UP = new THREE.Vector3(0, 1, 0);
const tmpDir = new THREE.Vector3();
function place(mesh, a, b, r) {
  tmpDir.subVectors(b, a);
  const len = tmpDir.length();
  mesh.position.addVectors(a, b).multiplyScalar(0.5);
  mesh.quaternion.setFromUnitVectors(UP, tmpDir.normalize());
  mesh.scale.set(r, len, r);
}
