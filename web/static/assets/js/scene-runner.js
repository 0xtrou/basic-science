import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { formatQuantity } from './format.js';

const STATIC_T = 2;
const PALETTE = { bg: 0x0f172a, panel: 0x1e293b, text: 0xe2e8f0, muted: 0x94a3b8, proton: 0xef4444, neutron: 0x94a3b8, electron: 0x38bdf8, cation: 0xfb923c, anion: 0xa78bfa, gold: 0xf5c542, silver: 0xcbd5e1, copper: 0xc9772f, aluminium: 0xa8b4c4, iron: 0x8b8f98, accent: 0x2dd4bf, warn: 0xfacc15, good: 0x22c55e, bad: 0xf43f5e };
const MAP_KEYS = ['map', 'alphaMap', 'emissiveMap', 'normalMap', 'roughnessMap', 'metalnessMap', 'aoMap', 'lightMap', 'bumpMap', 'displacementMap', 'envMap'];
let uid = 0;

// Runs one lesson scene. Any failure puts the page into its text fallback instead of breaking the lesson.
export async function runScene(canvas, sceneUrl, page) {
  canvas.dataset.sceneState = 'loading';
  const stage = canvas.closest('.stage');
  const frame = canvas.closest('.stage__frame');
  const controlsHost = stage.querySelector('.stage__controls');
  const labelsHost = stage.querySelector('.stage__labels');
  let renderer = null;
  const fail = (msg, isError) => {
    (isError ? console.error : console.warn)('[scene] ' + msg);
    renderer?.dispose();
    controlsHost.replaceChildren();
    labelsHost.replaceChildren();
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
  renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, 2));

  const scene = new THREE.Scene();
  scene.background = new THREE.Color(PALETTE.bg);
  const camera = new THREE.PerspectiveCamera(45, 1, 0.1, 100);
  camera.position.set(0, 0, 8);
  const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  const size = { width: 1, height: 1 };
  const resizeCallbacks = [];
  const labels = [];
  const scratch = new THREE.Vector3();
  let api = null;
  let orbit = null;
  let raf = 0;
  let last = null;
  let elapsed = 0;
  let onscreen = true;
  let ready = false;
  let disposed = false;

  const renderFrame = () => {
    renderer.render(scene, camera);
    projectLabels();
    if (!ready) {
      ready = true;
      canvas.dataset.sceneState = 'ready';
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
      l.el.hidden = scratch.z > 1;
      l.el.style.left = ((scratch.x + 1) / 2 * size.width) + 'px';
      l.el.style.top = ((1 - scratch.y) / 2 * size.height) + 'px';
    }
  };

  const ctx = {
    THREE, canvas, renderer, scene, camera, size, reducedMotion, palette: PALETTE, lang: page.lang, data: page.data,
    t(key, vars = {}) {
      if (!Object.hasOwn(page.labels, key)) throw new Error('missing label ' + key);
      return page.labels[key].replace(/\{(\w+)\}/g, (m, name) => (Object.hasOwn(vars, name) ? String(vars[name]) : m));
    },
    tx: (x) => x[page.lang],
    fmt: (q) => formatQuantity(q, page.lang),
    requestRender() {
      if (reducedMotion) guard(staticFrame);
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
      if (reducedMotion) c.addEventListener('change', () => guard(renderFrame));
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
      slider({ label, min, max, step = 1, value, unit = '', onInput }) {
        const id = 'ctl-' + ++uid;
        const wrap = document.createElement('div');
        wrap.className = 'ctl ctl--slider';
        const lab = document.createElement('label');
        lab.htmlFor = id;
        const out = document.createElement('output');
        lab.append(label + ': ', out);
        const input = document.createElement('input');
        input.id = id;
        input.type = 'range';
        input.min = min;
        input.max = max;
        input.step = step;
        input.value = value;
        const show = (v) => { out.textContent = unit ? `${v} ${unit}` : String(v); };
        input.addEventListener('input', () => {
          const v = Number(input.value);
          show(v);
          onInput?.(v);
        });
        wrap.append(lab, input);
        controlsHost.append(wrap);
        show(Number(input.value));
        onInput?.(Number(input.value));
        return { input, set(v) { input.value = v; show(Number(input.value)); } };
      },
      buttons({ label, options, value, onChange }) {
        const fs = document.createElement('fieldset');
        fs.className = 'ctl ctl--buttons';
        const legend = document.createElement('legend');
        legend.textContent = label;
        fs.append(legend);
        const btns = options.map((o) => {
          const b = document.createElement('button');
          b.type = 'button';
          b.textContent = o.text;
          b.setAttribute('aria-pressed', 'false');
          fs.append(b);
          return b;
        });
        const mark = (v) => btns.forEach((b, i) => b.setAttribute('aria-pressed', String(String(options[i].value) === String(v))));
        btns.forEach((b, i) => b.addEventListener('click', () => {
          mark(options[i].value);
          onChange(options[i].value);
        }));
        controlsHost.append(fs);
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
        name.textContent = label + ': ';
        const val = document.createElement('span');
        val.className = 'readout__value';
        p.append(name, val);
        controlsHost.append(p);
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
    mod = await import(sceneUrl);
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
    if (reducedMotion) staticFrame();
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
    if (reducedMotion || raf || disposed || !onscreen || document.hidden) return;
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

  function dispose() {
    if (disposed) return;
    disposed = true;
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
    orbit?.dispose();
    for (const l of labels) l.el.remove();
    labels.length = 0;
    renderer.dispose();
  }

  guard(() => {
    resize();
    if (reducedMotion) staticFrame();
  });
  startLoop();
}
