// Loads optional GLB models listed in index.json. Any failure resolves null so scenes keep their procedural objects.
export function createModelLoader(THREE, { baseUrl, isDisposed, onState }) {
  let manifest = null;
  let pending = 0;
  let anyNull = false;

  function getManifest() {
    if (!manifest) {
      manifest = fetch(baseUrl + 'index.json')
        .then((r) => {
          if (!r.ok) throw new Error('HTTP ' + r.status);
          return r.json();
        })
        .then((j) => (Array.isArray(j?.models) ? j.models.filter((m) => typeof m === 'string') : []))
        .catch((err) => {
          console.debug('[model] manifest unavailable: ' + err);
          return [];
        });
    }
    return manifest;
  }

  function normalise(gltf, name, keepMaterials) {
    const root = gltf.scene;
    const box = new THREE.Box3().setFromObject(root);
    const size = box.getSize(new THREE.Vector3());
    if (size.y > 0) root.scale.multiplyScalar(1 / size.y);
    box.setFromObject(root);
    const c = box.getCenter(new THREE.Vector3());
    root.position.x -= c.x;
    root.position.z -= c.z;
    root.position.y -= box.min.y; // bottom centre at the origin
    const group = new THREE.Group();
    group.add(root);
    group.name = 'model:' + name;
    if (!keepMaterials) {
      root.traverse((o) => {
        if (!o.isMesh) return;
        for (const m of Array.isArray(o.material) ? o.material : [o.material]) {
          m.roughness = 0.62;
          m.metalness = 0.05;
          m.envMapIntensity = 1;
        }
      });
    }
    return group;
  }

  async function run(name, keepMaterials) {
    try {
      const list = await getManifest();
      if (isDisposed() || !list.includes(name)) return null;
      const { GLTFLoader } = await import('three/addons/loaders/GLTFLoader.js');
      const { MeshoptDecoder } = await import('three/addons/libs/meshopt_decoder.module.js');
      const loader = new GLTFLoader();
      loader.setMeshoptDecoder(MeshoptDecoder);
      const gltf = await loader.loadAsync(baseUrl + name + '.glb');
      if (isDisposed()) return null;
      return normalise(gltf, name, keepMaterials);
    } catch (err) {
      console.warn('[model] ' + name + ' failed: ' + (err?.message ?? err));
      return null;
    }
  }

  return {
    async load(name, { keepMaterials = false } = {}) {
      if (pending === 0) onState('loading');
      pending++;
      const result = await run(name, keepMaterials);
      if (!result) anyNull = true;
      pending--;
      if (pending === 0) onState(anyNull ? 'fallback' : 'loaded');
      return result;
    },
  };
}
