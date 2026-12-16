import { runScene } from './scene-runner.js';
const c = document.querySelector('canvas[data-scene]');
if (c) {
  const page = JSON.parse(document.getElementById('lesson-data').textContent);
  runScene(c, new URL('../scenes/' + c.dataset.scene + '.js', import.meta.url).href, page);
}
