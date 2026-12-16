import * as THREE from 'three';

// Fixed positions, so the picture is the same on every load. One cell is about 3 units across.
const MITO = [[-1.2, 1.0, 0.6], [1.4, -1.0, -0.5], [-1.5, -0.9, -0.8], [1.0, 1.2, 1.0]];
const CHLORO = [[-1.9, 0.9, 1.2], [1.9, -0.6, 0.9], [0.4, -1.7, 1.3], [-0.3, 1.6, -1.2], [1.6, 1.4, -1.2], [-1.6, -1.5, -0.4]];
const RIBO_N = 40;
const PARTS = ['none', 'membrane', 'nucleus', 'mito', 'chloro', 'ribo', 'wall'];
const hash = (k) => { const x = Math.sin(k * 12.9898 + 78.233) * 43758.5453; return x - Math.floor(x); };

export function mount(ctx) {
  const { palette: P } = ctx;
  const state = { kind: 'animal', part: 'none', built: null };
  let dirty = true;
  let mounted = false;
  // Control handlers run once at creation, before the first frame: requestRender is only safe after mount.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  ctx.camera.position.set(3.5, 2.5, 8.5);
  ctx.camera.lookAt(0, 0, 0);
  ctx.orbit();

  ctx.ui.buttons({
    label: ctx.t('kind-label'),
    options: [{ value: 'animal', text: ctx.t('kind-animal') }, { value: 'plant', text: ctx.t('kind-plant') }],
    value: state.kind,
    onChange(v) { state.kind = v; touch(); },
  });
  ctx.ui.buttons({
    label: ctx.t('part-label'),
    options: PARTS.map((p) => ({ value: p, text: ctx.t('part-' + p) })),
    value: state.part,
    onChange(v) { state.part = v; touch(); },
  });
  const ro = { part: ctx.ui.readout(ctx.t('ro-part')), desc: ctx.ui.readout(ctx.t('ro-desc')) };
  mounted = true;

  // Every part is recoloured or faded by refresh(), so each one gets its own material (unique: true).
  const solid = (color) => ctx.plastic(color, { unique: true });
  const glass = (color, opacity) => {
    const m = ctx.plastic(color, { opacity, unique: true });
    m.side = THREE.DoubleSide;
    return m;
  };

  let cell = null;
  let parts = [];
  let organelles = [];
  let labels = [];

  function build() {
    if (cell) {
      for (const l of labels) l.remove();
      labels = [];
      ctx.scene.remove(cell);
      cell.traverse((o) => {
        o.geometry?.dispose();
        o.material?.dispose();
      });
    }
    cell = new THREE.Group();
    ctx.scene.add(cell);
    parts = [];
    organelles = [];
    const add = (obj, part) => {
      cell.add(obj);
      parts.push({ mesh: obj, part, base: obj.material.color.clone(), op: obj.material.opacity });
      return obj;
    };
    const plant = state.kind === 'plant';

    if (!plant) {
      // Animal cell: a sphere with one quarter cut away.
      add(new THREE.Mesh(new THREE.SphereGeometry(3, 48, 32, 0, Math.PI * 1.5), glass(P.accent, 0.25)), 'membrane');
    } else {
      // Plant cell: two boxes made of four faces each; the front and right faces are left off (cut-away).
      const box = (hx, hy, hz, part, m) => {
        const faces = [
          [new THREE.PlaneGeometry(2 * hx, 2 * hy), [0, 0, -hz], [0, 0, 0]],
          [new THREE.PlaneGeometry(2 * hz, 2 * hy), [-hx, 0, 0], [0, Math.PI / 2, 0]],
          [new THREE.PlaneGeometry(2 * hx, 2 * hz), [0, hy, 0], [Math.PI / 2, 0, 0]],
          [new THREE.PlaneGeometry(2 * hx, 2 * hz), [0, -hy, 0], [-Math.PI / 2, 0, 0]],
        ];
        for (const [geo, pos, rot] of faces) {
          const f = add(new THREE.Mesh(geo, m), part);
          f.position.set(...pos);
          f.rotation.set(...rot);
        }
      };
      box(2.8, 2.2, 2.2, 'wall', glass(P.good, 0.2));
      box(2.6, 2.0, 2.0, 'membrane', glass(P.accent, 0.2));
      const vac = new THREE.Mesh(new THREE.SphereGeometry(1.1, 32, 24), glass(0x93c5fd, 0.3));
      vac.position.set(-1.6, 0.3, 0.3);
      cell.add(vac);
      CHLORO.forEach((p, i) => {
        const geo = new THREE.SphereGeometry(0.3, 16, 12);
        geo.scale(1.3, 0.8, 0.5);
        const c = add(new THREE.Mesh(geo, solid(P.good)), 'chloro');
        c.position.set(...p);
        organelles.push({ obj: c, p0: c.position.clone(), phase: i + 4 });
      });
    }

    const nucleus = add(new THREE.Mesh(new THREE.SphereGeometry(0.9, 32, 24), glass(P.anion, 0.75)), 'nucleus');
    nucleus.position.set(0.3, 0, 0);
    ctx.outline(nucleus);
    const nucleolus = add(new THREE.Mesh(new THREE.SphereGeometry(0.4, 24, 16), solid(0x6d28d9)), 'nucleus');
    nucleolus.position.set(0.3, 0.1, 0);

    let firstMito = null;
    MITO.forEach((p, i) => {
      const m = add(new THREE.Mesh(new THREE.CapsuleGeometry(0.2, 0.3, 6, 12), solid(P.bad)), 'mito');
      m.position.set(...p);
      m.rotation.z = 0.6 * i;
      organelles.push({ obj: m, p0: m.position.clone(), phase: i });
      if (i === 0) firstMito = m;
    });
    ctx.outline(firstMito); // one mitochondrion is outlined; the others stay plain

    const ribo = new THREE.InstancedMesh(new THREE.SphereGeometry(0.05, 8, 6), solid(P.warn), RIBO_N);
    const m4 = new THREE.Matrix4();
    for (let k = 0; k < RIBO_N; k++) {
      const z = 2 * hash(k) - 1;
      const a = 2 * Math.PI * hash(k + 100);
      const r = 1.3 + 0.7 * hash(k + 200);
      const s = Math.sqrt(1 - z * z);
      ribo.setMatrixAt(k, m4.makeTranslation(r * s * Math.cos(a), r * z, r * s * Math.sin(a)));
    }
    add(ribo, 'ribo');

    labels.push(ctx.addLabel(ctx.t('part-nucleus'), nucleus));
    labels.push(ctx.addLabel(ctx.t('part-mito'), firstMito));
    state.built = state.kind;
  }

  function refresh() {
    // The selected part is brighter and larger; the others dim. A part missing in this kind dims nothing.
    const active = parts.some((p) => p.part === state.part);
    for (const p of parts) {
      const sel = state.part === p.part;
      const dim = active && !sel;
      p.mesh.material.color.copy(p.base).multiplyScalar(sel ? 1.6 : dim ? 0.4 : 1);
      p.mesh.material.opacity = p.op * (dim ? 0.4 : 1);
      p.mesh.scale.setScalar(sel ? 1.15 : 1);
    }
    const exists = state.part === 'none' || state.kind === 'plant' || !['wall', 'chloro'].includes(state.part);
    ro.part.set(ctx.t('part-' + state.part));
    ro.desc.set(ctx.t(exists ? 'desc-' + state.part : 'desc-missing'));
  }

  return {
    update(dt, t) {
      if (dirty) {
        dirty = false;
        if (state.built !== state.kind) build();
        refresh();
      }
      for (const o of organelles) o.obj.position.y = o.p0.y + 0.06 * Math.sin(t + o.phase);
    },
  };
}
