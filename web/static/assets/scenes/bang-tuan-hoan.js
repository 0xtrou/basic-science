import * as THREE from 'three';

// Palette key per element kind; every other rule (position, highlight, text) comes from ctx.data.elements.
const KIND_COLOUR = {
  hydro: 'muted', kiemKim: 'cation', kiemTho: 'warn', aKim: 'accent',
  phiKim: 'electron', kimLoai: 'aluminium', halogen: 'good', khiHiem: 'anion',
};
const VIEW = {
  none: () => false,
  p2: (e) => e.period === 2,
  p3: (e) => e.period === 3,
  g1: (e) => e.groupA === 1,
  g2: (e) => e.groupA === 2,
  g7: (e) => e.groupA === 7,
  g8: (e) => e.groupA === 8,
};
const NOTE = { none: 'note-none', p2: 'note-p2', p3: 'note-p3', g1: 'note-g1', g2: 'note-g2', g7: 'note-g7', g8: 'note-g8' };
// Group numbers are the same Roman numerals in both languages.
const GROUP_NAME = { 1: 'IA', 2: 'IIA', 7: 'VIIA', 8: 'VIIIA' };
const DIM = 0.35;
const LIT_Z = 0.9;

function hex(n) {
  return `#${n.toString(16).padStart(6, '0')}`;
}

// Front face: symbol centred, atomic number top-left, on a panel-coloured square framed in the kind colour.
// Ink is the theme text colour, so the label reads on both light and dark pages.
function faceCanvas(e, c) {
  const cv = document.createElement('canvas');
  cv.width = 128;
  cv.height = 128;
  const g = cv.getContext('2d');
  g.fillStyle = c.panel;
  g.fillRect(0, 0, 128, 128);
  g.strokeStyle = c.kind;
  g.lineWidth = 12;
  g.strokeRect(6, 6, 116, 116);
  g.fillStyle = c.ink;
  g.font = 'bold 56px sans-serif';
  g.textAlign = 'center';
  g.textBaseline = 'middle';
  g.fillText(e.symbol, 64, 72);
  g.font = '22px sans-serif';
  g.textAlign = 'left';
  g.textBaseline = 'top';
  g.fillText(String(e.z), 14, 14);
  return cv;
}

const paint = (c) => {
  for (const m of c.mats) m.color.copy(m.userData.base).multiplyScalar(c.bright);
  c.painted = c.bright;
};

export function mount(ctx) {
  const { palette: P } = ctx;
  const elements = ctx.data.elements;
  const state = { view: 'none' };
  let dirty = true;
  let mounted = false;
  // Control handlers may run before the first frame: requestRender is only safe after mount.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  ctx.camera.position.set(0, 1.2, 15);
  ctx.camera.lookAt(0, 0, 0);
  ctx.orbit({ minAzimuthAngle: -0.8, maxAzimuthAngle: 0.8 });

  const geo = new THREE.BoxGeometry(0.8, 0.8, 0.3);
  const cubes = elements.map((e) => {
    const role = KIND_COLOUR[e.kind];
    const base = P[role];
    const tex = new THREE.CanvasTexture(faceCanvas(e, { panel: hex(P.panel), ink: hex(P.text), kind: hex(base) }));
    tex.colorSpace = THREE.SRGBColorSpace;
    // Tile materials change colour when highlighted, so each one is unique (never mutate a cached plastic).
    // BoxGeometry face order: +x, -x, +y, -y, +z (front), -z.
    const sides = [0, 1, 2, 3, 5].map(() => {
      const m = ctx.plastic(role, { unique: true });
      m.userData.base = new THREE.Color(base);
      return m;
    });
    const front = ctx.plastic(0xffffff, { unique: true });
    front.map = tex;
    front.userData.base = new THREE.Color(0xffffff);
    const mats = [...sides.slice(0, 4), front, sides[4]];
    const mesh = new THREE.Mesh(geo, mats);
    mesh.position.set((e.column - 9.5) * 0.9, (2 - e.period) * 0.9 + 0.3, 0);
    ctx.scene.add(mesh);
    return { e, mesh, mats, tex, lit: false, bright: 1, painted: -1 };
  });

  ctx.ui.buttons({
    label: ctx.t('hl-label'),
    options: [
      { value: 'none', text: ctx.t('hl-none') },
      { value: 'p2', text: ctx.t('hl-p2') },
      { value: 'p3', text: ctx.t('hl-p3') },
      { value: 'g1', text: ctx.t('hl-g1') },
      { value: 'g2', text: ctx.t('hl-g2') },
      { value: 'g7', text: ctx.t('hl-g7') },
      { value: 'g8', text: ctx.t('hl-g8') },
    ],
    value: state.view,
    onChange(v) { state.view = v; touch(); },
  });
  const ro = {
    view: ctx.ui.readout(ctx.t('ro-view')),
    note: ctx.ui.readout(ctx.t('ro-note')),
  };
  mounted = true;

  function rebuild() {
    const pred = VIEW[state.view];
    cubes.forEach((c) => { c.lit = pred(c.e); });
    const list = elements.filter(pred).map((e) => e.symbol).join(', ');
    if (state.view === 'none') {
      ro.view.set(ctx.t('view-none'));
    } else if (state.view[0] === 'p') {
      ro.view.set(ctx.t('view-p', { n: state.view.slice(1), list }));
    } else {
      ro.view.set(ctx.t('view-g', { g: GROUP_NAME[state.view.slice(1)], list }));
    }
    ro.note.set(ctx.t(NOTE[state.view]));
  }

  return {
    update(dt) {
      if (dirty) {
        dirty = false;
        rebuild();
      }
      // dt = 0 (reduced motion) snaps straight to the target pose.
      const k = dt > 0 ? Math.min(1, dt * 8) : 1;
      const dimmed = state.view !== 'none';
      for (const c of cubes) {
        const z = c.lit ? LIT_Z : 0;
        c.mesh.position.z += (z - c.mesh.position.z) * k;
        const target = dimmed && !c.lit ? DIM : 1;
        c.bright += (target - c.bright) * k;
        if (Math.abs(c.bright - c.painted) > 1e-3) paint(c);
      }
    },
    dispose() {
      geo.dispose();
      for (const c of cubes) {
        c.tex.dispose();
        for (const m of c.mats) m.dispose();
      }
    },
  };
}
