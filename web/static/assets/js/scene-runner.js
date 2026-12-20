import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { RoomEnvironment } from 'three/addons/environments/RoomEnvironment.js';
import { mergeVertices } from 'three/addons/utils/BufferGeometryUtils.js';
import { formatQuantity, formatNumber, formatSci } from './format.js';
import { sound } from './sound.js';
import { createModelLoader } from './models.js';

const STATIC_T = 2;
// Scene colours that are not Goozz tokens; the same keys release 1 scenes use.
const FIXED = { proton: 0xB04A2C, neutron: 0xA89880, electron: 0x3E88B5, cation: 0xD9772B, anion: 0x7E63A8, gold: 0xE2A93A, silver: 0xB8C0C8, copper: 0xB8672E, aluminium: 0xA9B4BE, iron: 0x7A7F87, accent: 0x6FB7CF, warn: 0xE2A93A, good: 0x5E9A3A, bad: 0xC0452F };
const TOKENS = { bg: '--gz-page', panel: '--gz-surface', text: '--gz-text', muted: '--gz-text-muted', ink: '--gz-outline', primary: '--gz-primary', secondary: '--gz-secondary', success: '--gz-success', reward: '--gz-reward', danger: '--gz-danger', info: '--gz-info' };
const FALLBACK = { bg: 0xF3E7C9, panel: 0xFBF4E2, text: 0x3B2618, muted: 0x6B4E36, ink: 0x5A3A28, primary: 0xB04A2C, secondary: 0xE9C77E, success: 0x4F7330, reward: 0xE2A93A, danger: 0x9E3A2C, info: 0x5D7486 };
const PLASTIC = { plastic: [0.46, 0.07], wall: [0.38, 0.04] };
const MAP_KEYS = ['map', 'alphaMap', 'emissiveMap', 'normalMap', 'roughnessMap', 'metalnessMap', 'aoMap', 'lightMap', 'bumpMap', 'displacementMap', 'envMap'];
let uid = 0;

// Token colours come from the page CSS at mount; a missing token falls back to a fixed colour.
function readPalette() {
  const palette = { ...FIXED };
  const root = getComputedStyle(document.documentElement);
  for (const [key, token] of Object.entries(TOKENS)) {
    if (!root.getPropertyValue(token).trim()) {
      palette[key] = FALLBACK[key];
      continue;
    }
    const span = document.createElement('span');
    span.style.color = `var(${token})`;
    document.body.append(span);
    const [r, g, b] = getComputedStyle(span).color.match(/[\d.]+/g).map(Number);
    span.remove();
    palette[key] = (r << 16) | (g << 8) | b;
  }
  return palette;
}

// Decimals shown for a slider step: 0.5 gives 1, 1 gives 0, 0.25 gives 2.
const decimalsOf = (step) => (String(step).split('.')[1] ?? '').length;

// Runs one lesson scene. Any failure puts the page into its text fallback instead of breaking the lesson.
export async function runScene(canvas, sceneUrl, page, alternate=false) {
  canvas.dataset.sceneState = 'loading';
  canvas.dataset.models = 'none';
  const stage = canvas.closest('.stage');
  const frame = canvas.closest('.stage__frame');
  const controlsHost = stage.querySelector('.stage__controls');
  const labelsHost = stage.querySelector('.stage__labels');
  const labBox = stage.querySelector('.lab');
  const resets = []; // restore each control to its starting value
  let renderer = null;
  const fail = (msg, isError) => {
    (isError ? console.error : console.warn)('[scene] ' + msg);
    renderer?.dispose();
    controlsHost.replaceChildren();
    labelsHost.replaceChildren();
    if (labBox) labBox.hidden = true;
    stage.classList.add('is-fallback');
    stage.querySelector('.stage__fallback').hidden = false;
    canvas.dataset.sceneState = 'fallback';
  };

  try {
    renderer = new THREE.WebGLRenderer({ canvas, antialias: true, preserveDrawingBuffer: true });
  } catch (err) {
    fail('WebGL unavailable', false);
    return;
  }
  renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, 1.5));

  const palette = readPalette();
  const scene = new THREE.Scene();
  scene.background = new THREE.Color(palette.bg);
  const camera = new THREE.PerspectiveCamera(45, 1, 0.1, 100);
  camera.position.set(0, 0, 8);
  // Runner-owned rig: scenes add no lights of their own.
  scene.add(new THREE.HemisphereLight(0xfff4e0, 0xcdb48a, 0.9));
  const key = new THREE.DirectionalLight(0xfff1d6, 1.6);
  key.position.set(3, 5, 6);
  const fill = new THREE.DirectionalLight(0xcfe3ff, 0.5);
  fill.position.set(-5, 2, 3);
  const rim = new THREE.DirectionalLight(0x91dfff, 1.05);
  rim.position.set(-3, 4, -5);
  scene.add(key, fill, rim);
  let envTarget = null;
  try {
    const pmrem = new THREE.PMREMGenerator(renderer);
    envTarget = pmrem.fromScene(new RoomEnvironment(), 0.04);
    pmrem.dispose();
    scene.environment = envTarget.texture;
    scene.environmentIntensity = 0.46;
  } catch (err) {
    console.warn('[scene] environment unavailable: ' + err);
  }
  const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  const size = { width: 1, height: 1 };
  const resizeCallbacks = [];
  const labels = [];
  const scratch = new THREE.Vector3();
  const materialCache = new Map();
  let shadowTex = null;
  let api = null;
  let orbit = null;
  let raf = 0;
  let last = null;
  let elapsed = 0;
  let onscreen = true;
  let ready = false;
  let disposed = false, paused=false;
  const reset=()=>{resets.forEach(r=>r()); api?.reset?.(); orbit?.reset();};
  const tools=document.createElement('div');
  tools.className='selene-tools';

  const renderFrame = () => {
    renderer.render(scene, camera);
    projectLabels();
    if (!ready) {
      ready = true;
      canvas.dataset.sceneState = 'ready';
      labBox?.querySelector('.lab__reset')?.addEventListener('click', reset);
    }
  };
  const staticFrame = () => {
    if (!api) return; // requestRender during mount: the post-mount staticFrame draws it
    api.update?.(0, STATIC_T);
    renderFrame();
  };
  const projectLabels = () => {
    for (const l of labels) {
      if (l.target.isObject3D) l.target.getWorldPosition(scratch);
      else scratch.copy(l.target);
      scratch.project(camera);
      if (l.el.hidden !== (scratch.z > 1)) l.el.hidden = scratch.z > 1;
      const x = Math.round((scratch.x + 1) * size.width / 2);
      const y = Math.round((1 - scratch.y) * size.height / 2);
      if (x !== l.x || y !== l.y) {
        l.x = x;
        l.y = y;
        l.el.style.translate = x + 'px ' + y + 'px';
      }
    }
  };

  // Matte plastic (or glass) material. Cached by role and options: never mutate a cached one; pass unique: true instead.
  function plastic(role, opts = {}) {
    const color = typeof role === 'number' ? role : palette[role];
    if (color === undefined) throw new Error('unknown palette role ' + role);
    const kind = opts.kind ?? 'plastic';
    const make = () => {
      let m;
      if (kind === 'glass') {
        m = new THREE.MeshPhysicalMaterial({ color, roughness: 0.15, metalness: 0, clearcoat: 1, clearcoatRoughness: 0.1, transparent: true, opacity: opts.opacity ?? 0.35, depthWrite: false });
      } else if (PLASTIC[kind]) {
        const [roughness, metalness] = PLASTIC[kind];
        m = new THREE.MeshStandardMaterial({ color, roughness, metalness });
        if (opts.opacity !== undefined) {
          m.transparent = true;
          m.opacity = opts.opacity;
          m.depthWrite = false;
        }
      } else {
        throw new Error('unknown material kind ' + kind);
      }
      if (opts.emissive !== undefined) m.emissive = new THREE.Color(opts.emissive);
      if (opts.emissiveIntensity !== undefined) m.emissiveIntensity = opts.emissiveIntensity;
      return m;
    };
    if (opts.unique) return make();
    const id = JSON.stringify([color, kind, opts]);
    if (!materialCache.has(id)) materialCache.set(id, make());
    return materialCache.get(id);
  }

  // Ink outline: an inverted hull child per mesh. The hull is baked at the given thickness, so it is correct only for uniform scale.
  function outline(object, { thickness = 0.03, color = palette.ink } = {}) {
    object.traverse((mesh) => {
      if (!mesh.isMesh || mesh.isInstancedMesh || mesh.name.startsWith('outline:')) return;
      const g = mesh.geometry.clone();
      g.deleteAttribute('uv');
      g.deleteAttribute('normal');
      const hullGeo = mergeVertices(g);
      hullGeo.computeVertexNormals();
      const t = thickness / mesh.getWorldScale(new THREE.Vector3()).x;
      const pos = hullGeo.attributes.position;
      const nrm = hullGeo.attributes.normal;
      for (let i = 0; i < pos.count; i++) {
        pos.setXYZ(i, pos.getX(i) + nrm.getX(i) * t, pos.getY(i) + nrm.getY(i) * t, pos.getZ(i) + nrm.getZ(i) * t);
      }
      pos.needsUpdate = true;
      const hull = new THREE.Mesh(hullGeo, new THREE.MeshBasicMaterial({ color, side: THREE.BackSide }));
      hull.name = 'outline:' + (mesh.name || 'mesh');
      hull.renderOrder = -1;
      hull.raycast = () => {};
      mesh.add(hull);
    });
    return object;
  }

  // Thin ink edge lines (EdgesGeometry at 30 degrees). Safe with any scale.
  function edges(mesh, { color = palette.ink, opacity = 0.9 } = {}) {
    const line = new THREE.LineSegments(new THREE.EdgesGeometry(mesh.geometry, 30), new THREE.LineBasicMaterial({ color, transparent: true, opacity }));
    mesh.add(line);
    return line;
  }

  // Soft blob on the floor under a target (an Object3D, or a Vector3 position).
  function contactShadow(target, { radius = 1, opacity = 0.35, y = 0 } = {}) {
    if (!shadowTex) {
      const c = document.createElement('canvas');
      c.width = c.height = 128;
      const g = c.getContext('2d');
      const grad = g.createRadialGradient(64, 64, 0, 64, 64, 64);
      grad.addColorStop(0, 'rgba(0,0,0,1)');
      grad.addColorStop(1, 'rgba(0,0,0,0)');
      g.fillStyle = grad;
      g.fillRect(0, 0, 128, 128);
      shadowTex = new THREE.CanvasTexture(c);
    }
    const mesh = new THREE.Mesh(new THREE.PlaneGeometry(2 * radius, 2 * radius), new THREE.MeshBasicMaterial({ map: shadowTex, transparent: true, opacity, depthWrite: false, color: 0x000000 }));
    mesh.rotation.x = -Math.PI / 2;
    mesh.renderOrder = -2;
    const p = target.isObject3D ? target.getWorldPosition(scratch) : target;
    mesh.position.set(p.x, y + 0.004, p.z);
    scene.add(mesh);
    return mesh;
  }

  const modelLoader = createModelLoader(THREE, {
    baseUrl: new URL('../models/', import.meta.url).href,
    isDisposed: () => disposed,
    onState: (s) => { canvas.dataset.models = s; },
  });

  const ctx = {
    THREE, alternate, canvas, renderer, scene, camera, size, reducedMotion, palette, lang: page.lang, data: page.data,
    plastic,
    outline,
    edges,
    contactShadow,
    loadModel: (name, opts) => modelLoader.load(name, opts),
    isDisposed: () => disposed,
    fact(id) {
      if (!Object.hasOwn(page.facts ?? {}, id)) throw new Error('fact not declared in scene.facts: ' + id);
      return page.facts[id];
    },
    num: (v, d = 1) => formatNumber(v, d, page.lang),
    sci: (v, sig = 3) => formatSci(v, sig, page.lang),
    sound: { tick: sound.tick, press: sound.press, success: sound.success },
    t(key, vars = {}) {
      if (!Object.hasOwn(page.labels, key)) throw new Error('missing label ' + key);
      return page.labels[key].replace(/\{(\w+)\}/g, (m, name) => (Object.hasOwn(vars, name) ? String(vars[name]) : m));
    },
    tx: (x) => x[page.lang],
    fmt: (q) => formatQuantity(q, page.lang),
    requestRender() {
      if (!disposed && (paused || reducedMotion || api?.static)) guard(staticFrame);
    },
    onResize(cb) {
      resizeCallbacks.push(cb);
    },
    orbit(opts = {}) {
      const c = new OrbitControls(camera, canvas);
      c.enableZoom = false;
      c.enablePan = false;
      c.enableDamping = true;
      Object.assign(c, opts);
      c.addEventListener('change', () => {if(reducedMotion||api?.static||paused)guard(renderFrame)});
      orbit = c;
      return c;
    },
    addLabel(text, target) {
      const el = document.createElement('span');
      el.className = 'stage__label';
      el.textContent = text;
      labelsHost.append(el);
      const entry = { el, target };
      labels.push(entry);
      return {
        el,
        setText: (s) => { el.textContent = s; },
        remove: () => {
          el.remove();
          const i = labels.indexOf(entry);
          if (i >= 0) labels.splice(i, 1);
        },
      };
    },
    ui: {
      slider({ label, min, max, step = 1, value, unit = '', digits, onInput }) {
        const id = 'ctl-' + ++uid;
        const shown = digits ?? decimalsOf(step);
        const suffix = unit ? (unit.startsWith(' ') || unit === '°' ? unit : ' ' + unit) : '';
        const wrap = document.createElement('div');
        wrap.className = 'ctl ctl--slider';
        const lab = document.createElement('label');
        lab.htmlFor = id;
        const out = document.createElement('output');
        out.className = 'ctl__value';
        const name = document.createElement('span');
        name.textContent = label;
        lab.append(name, out);
        const input = document.createElement('input');
        input.id = id;
        input.type = 'range';
        input.className = 'kn-range';
        input.min = min;
        input.max = max;
        input.step = step;
        input.value = value;
        const show = (v) => {
          const text = formatNumber(v, shown, page.lang) + suffix;
          out.textContent = text;
          input.setAttribute('aria-valuetext', text);
          input.style.setProperty('--fill', ((v - min) / (max - min)) * 100 + '%');
        };
        input.addEventListener('input', () => {
          const v = Number(input.value);
          show(v);
          onInput?.(v);
        });
        wrap.append(lab, input);
        controlsHost.append(wrap);
        if (labBox) labBox.hidden = false;
        resets.push(() => { input.value = value; input.dispatchEvent(new Event('input')); });
        show(Number(input.value));
        onInput?.(Number(input.value));
        return { input, set(v) { input.value = v; show(Number(input.value)); } };
      },
      buttons({ label, options, value, onChange }) {
        const fs = document.createElement('fieldset');
        fs.className = 'ctl ctl--buttons';
        const legend = document.createElement('legend');
        legend.textContent = label;
        const group = document.createElement('div');
        group.className = 'gz-toggle-group';
        fs.append(legend, group);
        const btns = options.map((o) => {
          const b = document.createElement('button');
          b.type = 'button';
          b.className = 'gz-toggle';
          b.textContent = o.text;
          group.append(b);
          return b;
        });
        const mark = (v) => btns.forEach((b, i) => {
          const on = String(options[i].value) === String(v);
          b.setAttribute('aria-pressed', String(on));
          b.dataset.state = on ? 'on' : 'off';
        });
        btns.forEach((b, i) => b.addEventListener('click', () => {
          mark(options[i].value);
          onChange(options[i].value);
        }));
        controlsHost.append(fs);
        if (labBox) labBox.hidden = false;
        resets.push(() => btns[options.findIndex((o) => String(o.value) === String(value))]?.click());
        mark(value);
        onChange(value);
        return { set: mark };
      },
      readout(label, { live = true } = {}) {
        const p = document.createElement('p');
        p.className = 'readout';
        p.setAttribute('aria-live', live ? 'polite' : 'off');
        const name = document.createElement('span');
        name.className = 'readout__label';
        name.textContent = label;
        const val = document.createElement('span');
        val.className = 'readout__value';
        p.append(name, val);
        controlsHost.append(p);
        if (labBox) labBox.hidden = false;
        let cur = null;
        return {
          set(text) {
            const s = String(text);
            if (s !== cur) {
              cur = s;
              val.textContent = s;
            }
          },
        };
      },
    },
  };

  let mod;
  try {
    const thermal = new URL(sceneUrl, location.href).pathname.endsWith('/nang-luong.js')
      && new URLSearchParams(location.search).get('lab') === 'thermal';
    mod = thermal ? await import('../scenes/thermal-pair.js')
      : alternate ? await import('./experiments.js') : await import(sceneUrl);
    if (!canvas.isConnected) { renderer.dispose(); return; }
  } catch (err) {
    fail(err, true);
    return;
  }
  try {
    api = mod.mount(ctx) ?? {};
  } catch (err) {
    fail(err, true);
    return;
  }

  const vi=page.lang==='vi';
  function button(text,action){
    const b=document.createElement('button');
    b.className='gz-button gz-button--sm gz-button--outline';
    b.textContent=text;
    b.onclick=action;
    b.type="button";
    tools.append(b);
    return b;
  }
  if(!api.thermal && (alternate || !labBox.querySelector('.selene-chart'))){
    const swap=button(alternate?(vi?'Mô hình gốc':'Original model'):'Moonbase 3D',()=>{
      dispose();
      controlsHost.replaceChildren();
      labelsHost.replaceChildren();
      runScene(canvas,sceneUrl,page,!alternate);
    });
    swap.dataset.switchLab=alternate?'original':'moonbase';
  }
  if(labBox.querySelector('.selene-chart')){
    canvas.dataset.selene='true';
    for(const [label,angle] of [['↶',-.3],['↷',.3],['+',0],['−',0]]){
      button(label,()=>{
        const p=camera.position;
        if(angle)p.applyAxisAngle(new THREE.Vector3(0,1,0),angle);
        else p.multiplyScalar(label==='+'?.87:1.15);
        orbit.update();
      }).setAttribute('aria-label',angle?(vi?'Xoay ':'Rotate ')+label:'Zoom '+label);
    }
    button(vi?'Góc chuẩn':'Home view',()=>orbit.reset());
    if(!api.static&&!reducedMotion){
      const b=button(vi?'Dừng':'Pause',()=>{
        paused=!paused;
        b.textContent=paused?(vi?'Tiếp tục':'Resume'):(vi?'Dừng':'Pause');
        if(paused)stopLoop();else startLoop();
      });
    }
  }else delete canvas.dataset.selene;
  if (api.thermal && !reducedMotion) {
    const toggle = button(vi ? 'Dừng' : 'Pause', () => {
      paused = !paused;
      toggle.textContent = paused ? (vi ? 'Tiếp tục' : 'Resume') : (vi ? 'Dừng' : 'Pause');
      if (paused) stopLoop(); else startLoop();
    });
  }
  frame.after(tools);

  function resize() {
    const w = frame.clientWidth;
    const h = frame.clientHeight;
    if (!w || !h) return;
    size.width = w;
    size.height = h;
    renderer.setSize(w, h, false);
    camera.aspect = w / h;
    camera.updateProjectionMatrix();
    for (const cb of resizeCallbacks) cb(w, h);
    if (paused || reducedMotion || api?.static) staticFrame();
  }

  // Any error after mount (update, render, a callback) switches the page to the fallback.
  function guard(fn) {
    try {
      fn();
    } catch (err) {
      stopLoop();
      fail(err, true);
      dispose();
    }
  }

  const frameLoop = (now) => {
    raf = 0;
    // Avoid redundant renders on high refresh displays.
    if (last !== null && now - last < 1000 / 60 - 1) {
      raf = requestAnimationFrame(frameLoop);
      return;
    }
    const dt = last === null ? 0 : Math.min((now - last) / 1000, 0.05);
    last = now;
    elapsed += dt;
    guard(() => {
      api.update?.(dt, elapsed);
      orbit?.update();
      renderFrame();
    });
    if (!disposed) raf = requestAnimationFrame(frameLoop);
  };
  function startLoop() {
    if (paused || reducedMotion || api?.static || raf || disposed || !onscreen || document.hidden) return;
    last = null;
    raf = requestAnimationFrame(frameLoop);
  }
  function stopLoop() {
    if (raf) cancelAnimationFrame(raf);
    raf = 0;
  }

  const ro = new ResizeObserver(() => guard(resize));
  ro.observe(frame);
  const io = new IntersectionObserver(([entry]) => {
    onscreen = entry.isIntersecting;
    if (onscreen) startLoop();
    else stopLoop();
  });
  io.observe(canvas);
  const onVisibility = () => {
    if (document.hidden) stopLoop();
    else startLoop();
  };
  document.addEventListener('visibilitychange', onVisibility);
  window.addEventListener('pagehide', dispose, { once: true });

  function themeChanged() {
    Object.assign(palette, readPalette());
    if (!canvas.dataset.selene && scene.background?.isColor) scene.background.set(palette.bg);
    api?.refresh?.();
    if (reducedMotion) guard(staticFrame);
  }
  window.addEventListener('academy-theme', themeChanged);
  function dispose() {
    window.removeEventListener('academy-theme', themeChanged);
    if (disposed) return;
    disposed = true;
    tools.remove();
    window.removeEventListener('pagehide',dispose);
    labBox?.querySelector('.lab__reset')?.removeEventListener('click',reset);
    stopLoop();
    ro.disconnect();
    io.disconnect();
    document.removeEventListener('visibilitychange', onVisibility);
    try {
      api?.dispose?.();
    } catch (err) {
      console.error('[scene] dispose failed: ' + err);
    }
    scene.traverse((o) => {
      if (!(o.isMesh || o.isLine || o.isPoints || o.isInstancedMesh || o.isSprite)) return;
      o.geometry?.dispose();
      for (const m of [].concat(o.material)) {
        for (const key of MAP_KEYS) m[key]?.dispose();
        m.dispose();
      }
    });
    for (const m of materialCache.values()) m.dispose();
    envTarget?.dispose();
    shadowTex?.dispose();
    orbit?.dispose();
    for (const l of labels) l.el.remove();
    labels.length = 0;
    renderer.dispose();
  }

  guard(() => {
    resize();
  });
  startLoop();
}
