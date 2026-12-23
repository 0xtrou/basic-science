import * as THREE from 'three';
import { refract, criticalAngle, fresnelR, speedInMedium } from '../sim/optics.js';

// Boundary at y = 0: air above, the chosen medium below. Rays are cylinders of length RAY from the origin O.
const RAY = 3;
const LABEL_AT = 3.3;
const Y_AXIS = new THREE.Vector3(0, 1, 0);
const TINT = { nuoc: 0x2563eb, 'thuy-tinh': 0x93c5fd, 'kim-cuong': 0xa9bfd6 };
const toRad = (deg) => (deg * Math.PI) / 180;
const toDeg = (rad) => (rad * 180) / Math.PI;
// Visual floors only: a ray that is almost fully reflected (or refracted) still stays visible.
const MIN_REFL_OPACITY = 0.45;
const MIN_REFR_OPACITY = 0.25;

export function mount(ctx) {
  const { palette: P } = ctx;
  const media = ctx.data.media;
  const air = media.find((m) => m.key === 'khong-khi');
  const c = ctx.fact('kx-van-toc-as').value;
  const state = { med: 'nuoc', dir: 'in', angle: 30 };
  let dirty = true;
  let mounted = false;
  let lastTir = null;
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  ctx.camera.position.set(0, 0, 9);
  ctx.camera.lookAt(0, 0, 0);

  // The boundary is a thick lit plastic slab, so its top and front catch the light.
  const boundary = new THREE.Mesh(new THREE.BoxGeometry(10, 0.14, 0.5), ctx.plastic("ink"));
  // Behind the rays (z < 0), so the translucent block never dims them.
  const medium = new THREE.Mesh(new THREE.BoxGeometry(10, 4, 0.5), ctx.plastic(TINT.nuoc, { kind: 'glass', opacity: 0.5 }));
  medium.position.set(0, -2, -0.4);
  ctx.edges(medium, { opacity: 0.6 }); // thin ink edges keep a near-colourless medium readable on the page
  const normal = new THREE.Mesh(new THREE.BoxGeometry(0.04, 7.2, 0.04), ctx.plastic('muted'));
  ctx.scene.add(boundary, medium, normal);

  const rayGeo = new THREE.CylinderGeometry(0.1, 0.1, 1, 12);
  const incident = new THREE.Mesh(rayGeo, new THREE.MeshBasicMaterial({ color: P.good }));
  const reflected = new THREE.Mesh(rayGeo, new THREE.MeshBasicMaterial({ color: P.warn, transparent: true, opacity: 0.6 }));
  const refracted = new THREE.Mesh(rayGeo, new THREE.MeshBasicMaterial({ color: P.bad, transparent: true, opacity: 1 }));
  ctx.scene.add(incident, reflected, refracted);

  // Points where labels sit: far end of each ray, and the top of the normal.
  const anchors = {
    incident: new THREE.Object3D(),
    reflected: new THREE.Object3D(),
    refracted: new THREE.Object3D(),
    normal: new THREE.Object3D(),
  };
  Object.values(anchors).forEach((a) => ctx.scene.add(a));
  anchors.normal.position.set(0, 3.6, 0);
  ctx.addLabel(ctx.t('lbl-normal'), anchors.normal);
  const labels = {
    incident: ctx.addLabel(ctx.t('lbl-incident'), anchors.incident),
    reflected: ctx.addLabel(ctx.t('lbl-reflected'), anchors.reflected),
    refracted: null,
  };

  ctx.ui.buttons({
    label: ctx.t('med-label'),
    options: media.filter((m) => m.key !== 'khong-khi').map((m) => ({ value: m.key, text: ctx.tx(m.name) })),
    value: state.med,
    onChange(v) { state.med = v; touch(); },
  });
  ctx.ui.buttons({
    label: ctx.t('dir-label'),
    options: [{ value: 'in', text: ctx.t('dir-in') }, { value: 'out', text: ctx.t('dir-out') }],
    value: state.dir,
    onChange(v) { state.dir = v; touch(); },
  });
  ctx.ui.slider({
    label: ctx.t('angle-label'), min: 0, max: 85, step: 1, value: state.angle, unit: '°',
    onInput(v) { state.angle = v; touch(); },
  });
  const ro = {
    i: ctx.ui.readout(ctx.t('ro-i')),
    r: ctx.ui.readout(ctx.t('ro-r')),
    crit: ctx.ui.readout(ctx.t('ro-crit')),
    refl: ctx.ui.readout(ctx.t('ro-refl')),
    v: ctx.ui.readout(ctx.t('ro-v')),
    note: ctx.ui.readout(ctx.t('ro-note')),
  };
  mounted = true;

  // Puts a ray from O along (dx, dy) with length RAY.
  function setRay(mesh, dx, dy) {
    const len = Math.hypot(dx, dy);
    mesh.position.set((dx * RAY) / 2, (dy * RAY) / 2, 0);
    mesh.quaternion.setFromUnitVectors(Y_AXIS, new THREE.Vector3(dx / len, dy / len, 0));
    mesh.scale.set(1, RAY, 1);
  }

  function rebuild() {
    const m = media.find((x) => x.key === state.med);
    const into = state.dir === 'in';
    const n1 = into ? air.n.value : m.n.value;
    const n2 = into ? m.n.value : air.n.value;
    const s1 = into ? 1 : -1; // +1: light comes from above (air side); -1: from below (medium side)
    const i = toRad(state.angle);
    const { tir, th2: r } = refract(n1, n2, i);
    const R = fresnelR(n1, n2, i);

    setRay(incident, -Math.sin(i), s1 * Math.cos(i));
    setRay(reflected, Math.sin(i), s1 * Math.cos(i));
    reflected.material.opacity = Math.max(MIN_REFL_OPACITY, R);
    refracted.visible = !tir;
    if (!tir) {
      setRay(refracted, Math.sin(r), -s1 * Math.cos(r));
      refracted.material.opacity = Math.max(MIN_REFR_OPACITY, 1 - R);
    }
    anchors.incident.position.set(-LABEL_AT * Math.sin(i), s1 * LABEL_AT * Math.cos(i), 0);
    anchors.reflected.position.set(LABEL_AT * Math.sin(i), s1 * LABEL_AT * Math.cos(i), 0);
    if (!tir) anchors.refracted.position.set(LABEL_AT * Math.sin(r), -s1 * LABEL_AT * Math.cos(r), 0);

    if (tir && labels.refracted) { labels.refracted.remove(); labels.refracted = null; }
    if (!tir && !labels.refracted) labels.refracted = ctx.addLabel(ctx.t('lbl-refracted'), anchors.refracted);
    if (tir && lastTir === false) ctx.sound.tick();
    lastTir = tir;

    medium.material = ctx.plastic(TINT[m.key], { kind: 'glass', opacity: 0.5 });
    ro.i.set(ctx.t('fmt-deg', { v: state.angle }));
    ro.r.set(tir ? ctx.t('tir-text') : ctx.t('fmt-deg', { v: Math.round(toDeg(r)) }));
    ro.crit.set(n1 > n2 ? ctx.t('fmt-deg', { v: Math.round(toDeg(criticalAngle(n1, n2))) }) : ctx.t('ro-nocrit'));
    ro.refl.set(ctx.t('fmt-pct', { v: ctx.num(R * 100, 1) }));
    ro.v.set(ctx.t('fmt-ms', { v: ctx.sci(speedInMedium(c, m.n.value), 3) }));
    const normalNote = ctx.lang === 'vi'
      ? 'Tia tới vuông góc mặt phân cách (0°) nên đi thẳng, không đổi hướng.'
      : 'At 0° the ray hits straight on and passes through without bending.';
    ro.note.set(state.angle === 0 ? normalNote : ctx.t(tir ? 'note-tir' : into ? 'note-in-lean' : 'note-out-lean'));
  }

  return {
    update() {
      if (dirty) {
        dirty = false;
        rebuild();
      }
    },
  };
}
