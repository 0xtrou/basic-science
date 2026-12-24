import assert from 'node:assert/strict';
import test from 'node:test';
import * as Three from '../../web/static/vendor/three-0.170.0/three.module.min.js';
import { models, mount as math } from '../../web/static/assets/js/math-models.js';
import { keys } from '../../web/static/assets/js/selene-keys.js';
import { mount as experiment } from '../../web/static/assets/js/experiments.js';
import { K } from './_k.mjs';

// Exercise real Three.js geometry without a GPU. Stub only browser and UI surfaces.
const THREE = {
  ...Three,
  TextureLoader: class {
    load() {
      return new Three.Texture();
    }
  },
};
const noop = () => {};
const surface = {
  remove: noop,
  append: noop,
  prepend: noop,
  replaceChildren: noop,
  childNodes: [],
  setAttribute: noop,
  getContext: () => new Proxy({}, { get: () => noop }),
};
for (const lesson of K.lessons) {
  test('Selene geometry · ' + lesson.slug, async (t) => {
    const previous = globalThis.document;
    globalThis.document = { createElement: () => ({ ...surface }) };
    t.after(() => {
      globalThis.document = previous;
    });
    const scene = new Three.Scene(),
      inputs = [];
    const graph = lesson.scene.labels.some((l) => l.key === 'first');
    const module = graph && !models[lesson.slug]
      ? await import('../../web/static/assets/scenes/' + lesson.slug + '.js') : null;
    if (!models[lesson.slug]) assert.equal((module?.key ?? keys[lesson.slug]).length, 2);
    const mount = models[lesson.slug] ? math : module?.mount ?? experiment;
    const api = mount({
      THREE,
      scene,
      lang: 'en',
      palette: {},
      camera: new Three.PerspectiveCamera(),
      canvas: {
        dataset: { scene: lesson.slug },
        closest: () => ({ querySelector: () => surface }),
        getAttribute: noop,
        setAttribute: noop,
      },
      orbit: () => ({ update: noop, saveState: noop }),
      requestRender: noop,
      t: (k) => lesson.scene.labels.find((l) => l.key === k).text.en,
      ui: {
        buttons: noop,
        readout: () => ({
          set(v) {
            assert.doesNotMatch(v, /NaN|∞/);
          },
        }),
        slider(opts) {
          const input = { valueAsNumber: opts.value };
          inputs.push({ ...opts, input });
          return { input };
        },
      },
    });
    const instances = scene.children.filter((o) => o.isInstancedMesh);
    assert.ok(instances.length);
    for (const { min, max, step, input, onInput } of inputs) {
      for (const x of [min, min + Math.round((max - min) / (2 * step)) * step, max]) {
        input.valueAsNumber = x;
        onInput(x);
        api.update(0.02);
        for (const m of instances) {
          assert.ok(m.count <= m.instanceMatrix.count);
          assert.ok(m.instanceMatrix.array.subarray(0, m.count * 16).every(Number.isFinite));
        }
      }
    }
    api.dispose();
  });
}

test('Moonbase companion models agree with analytic reference points', async () => {
  const { labs } = await import('../../web/static/assets/js/experiments.js');
  const references = [
    ['nguyen-tu-electron', 2, -54.4],
    ['bang-tuan-hoan', 4, 0.25],
    ['lien-ket-hoa-hoc', 3, 0.5],
    ['kim-loai-dan-dien-va-chat-tro', 10, 23.95],
    ['chuyen-dong-va-luc', 2, 12],
    ['nang-luong', 36, 1 + Math.PI ** 2 / 400],
    ['dong-dien-va-dien-tro', 5, 1],
    ['axit-bazo-muoi', 5, 50],
    ['day-hoat-dong-hoa-hoc', 2, 1.04084],
    ['anh-sang-khuc-xa', 30, 0.75],
    ['dien-tu', 90, 0],
    ['te-bao', 6, 60],
    ['adn-di-truyen', 0.7, 0.42],
    ['chat-ban-dan-va-chip', 1, 16],
  ];
  assert.equal(Object.keys(labs).length, references.length);
  for (const [id, x, y] of references) assert.ok(Math.abs(labs[id][3](x) - y) < 1e-9, id);
});
