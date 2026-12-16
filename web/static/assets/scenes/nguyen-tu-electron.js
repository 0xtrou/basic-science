import * as THREE from 'three';

// Electron capacity of shells 1 to 3 (first 18 elements); radii, speeds (rad/s) and tilts (rad about X) per shell.
const CAP = [2, 8, 8];
const RADIUS = [1.4, 2.3, 3.2];
const SPEED = [1.2, 0.8, 0.5];
const TILT = [0, 0.5, -0.5];
const GOLDEN = Math.PI * (3 - Math.sqrt(5));

export function mount(ctx) {
  const { palette: P } = ctx;
  const elements = ctx.data.elements;
  const state = { z: 11, mode: 'neutral' };
  let dirty = true;
  let mounted = false;
  // Control handlers run once at creation, before the first frame: requestRender is only safe after mount.
  const touch = () => {
    dirty = true;
    if (mounted) ctx.requestRender();
  };

  // One geometry and one material per kind, shared by every mesh of that kind.
  const particleGeo = new THREE.SphereGeometry(0.12, 16, 12);
  const protonMat = new THREE.MeshStandardMaterial({ color: P.proton, roughness: 0.4 });
  const neutronMat = new THREE.MeshStandardMaterial({ color: P.neutron, roughness: 0.4 });
  const electronGeo = new THREE.SphereGeometry(0.1, 16, 12);
  const electronMat = new THREE.MeshStandardMaterial({ color: P.electron, roughness: 0.3 });
  const ringGeo = RADIUS.map((r) => new THREE.TorusGeometry(r, 0.012, 8, 128));
  const ringMat = new THREE.MeshBasicMaterial({ color: P.muted, transparent: true, opacity: 0.5 });

  ctx.scene.add(new THREE.AmbientLight(0xffffff, 0.7));
  const sun = new THREE.DirectionalLight(0xffffff, 1.5);
  sun.position.set(3, 4, 5);
  ctx.scene.add(sun);

  const nucleus = new THREE.Group();
  const nucleusAnchor = new THREE.Object3D();
  const electronAnchor = new THREE.Object3D();
  ctx.scene.add(nucleus, nucleusAnchor, electronAnchor);
  const shells = RADIUS.map((radius, i) => {
    const group = new THREE.Group();
    group.rotation.x = TILT[i];
    group.add(new THREE.Mesh(ringGeo[i], ringMat));
    ctx.scene.add(group);
    return { group, radius, speed: SPEED[i], electrons: [] };
  });

  ctx.camera.position.set(0, 1.5, 8.5);
  ctx.camera.lookAt(0, 0, 0);
  ctx.orbit();

  ctx.ui.slider({
    label: ctx.t('slider-z'), min: 1, max: 18, step: 1, value: state.z,
    onInput(v) { state.z = v; touch(); },
  });
  ctx.ui.buttons({
    label: ctx.t('mode-label'),
    options: [
      { value: 'neutral', text: ctx.t('mode-neutral') },
      { value: 'lose', text: ctx.t('mode-lose') },
      { value: 'gain', text: ctx.t('mode-gain') },
    ],
    value: state.mode,
    onChange(v) { state.mode = v; touch(); },
  });
  const ro = {
    element: ctx.ui.readout(ctx.t('ro-element')),
    particles: ctx.ui.readout(ctx.t('ro-particles')),
    shells: ctx.ui.readout(ctx.t('ro-shells')),
    charge: ctx.ui.readout(ctx.t('ro-charge')),
  };

  ctx.addLabel(ctx.t('lbl-nucleus'), nucleusAnchor);
  let eLabel = null;
  mounted = true;

  function rebuild() {
    const Z = state.z;
    const el = elements[Z - 1];
    const A = el.massNumber;
    const N = A - Z;
    const delta = state.mode === 'lose' ? -1 : state.mode === 'gain' ? 1 : 0;
    const ne = Math.min(18, Math.max(0, Z + delta));
    const R = 0.18 * Math.cbrt(A);

    // Nucleus: A points on a Fibonacci sphere; point i is a proton when the running count of Z protons steps up.
    nucleus.clear();
    for (let i = 0; i < A; i++) {
      const y = 1 - (2 * (i + 0.5)) / A;
      const r = Math.sqrt(1 - y * y);
      const a = i * GOLDEN;
      const isProton = Math.floor(((i + 1) * Z) / A) > Math.floor((i * Z) / A);
      const m = new THREE.Mesh(particleGeo, isProton ? protonMat : neutronMat);
      m.position.set(Math.cos(a) * r * R, y * R, Math.sin(a) * r * R);
      nucleus.add(m);
    }
    nucleusAnchor.position.set(0, -R - 0.4, 0);

    // Electrons fill shells 1, 2, 3 in order.
    let left = ne;
    const fill = CAP.map((cap) => {
      const k = Math.min(cap, left);
      left -= k;
      return k;
    });
    shells.forEach((s, i) => {
      for (const m of s.electrons) s.group.remove(m);
      s.electrons = [];
      for (let k = 0; k < fill[i]; k++) {
        const m = new THREE.Mesh(electronGeo, electronMat);
        s.group.add(m);
        s.electrons.push(m);
      }
    });

    if (ne > 0 && !eLabel) eLabel = ctx.addLabel(ctx.t('lbl-electron'), electronAnchor);
    if (ne === 0 && eLabel) {
      eLabel.remove();
      eLabel = null;
    }

    const counts = fill.filter((n) => n > 0);
    ro.element.set(ctx.t('fmt-element', { symbol: el.symbol, name: ctx.tx(el.name), z: Z }));
    ro.particles.set(ctx.t('fmt-particles', { p: Z, n: N, e: ne }));
    ro.shells.set(counts.length ? counts.join(', ') : ctx.t('fmt-no-electrons'));
    const charge = Z - ne;
    ro.charge.set(
      charge === 0 ? ctx.t('fmt-neutral')
        : charge > 0 ? ctx.t('fmt-cation', { c: charge })
          : ctx.t('fmt-anion', { c: -charge }),
    );
  }

  const worldPos = new THREE.Vector3();
  return {
    update(dt, t) {
      if (dirty) {
        dirty = false;
        rebuild();
      }
      shells.forEach((s) => {
        const n = s.electrons.length;
        s.electrons.forEach((m, k) => {
          const a = (2 * Math.PI * k) / n + s.speed * t;
          m.position.set(Math.cos(a) * s.radius, Math.sin(a) * s.radius, 0);
        });
      });
      // The electron label follows the first electron of the outermost non-empty shell.
      const outer = shells.filter((s) => s.electrons.length).pop();
      if (outer && eLabel) electronAnchor.position.copy(outer.electrons[0].getWorldPosition(worldPos));
    },
    dispose() {
      for (const g of [particleGeo, electronGeo, ...ringGeo]) g.dispose();
      for (const m of [protonMat, neutronMat, electronMat, ringMat]) m.dispose();
    },
  };
}
