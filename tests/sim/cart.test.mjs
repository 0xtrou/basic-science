import test from 'node:test';
import assert from 'node:assert/strict';
import { fact } from './_k.mjs';
import { cart } from '../../web/static/assets/sim/cart.js';

const g = fact('luc-g').value;
const mu = fact('cd-hsms').value;
const trackLen = fact('cd-duong-ray').value;
const close = (a, b, eps = 1e-9) => assert.ok(Math.abs(a - b) <= eps, `${a} != ${b}`);

test('friction force and acceleration with 10 N on 2 kg', () => {
  const c = cart({ F: 10, m: 2, mu, g, trackLen });
  close(c.fr, 3.92);
  close(c.a, 3.04);
  assert.equal(c.moving, true);
  const s = c.at(1);
  close(s.x, 1.52);
  close(s.v, 3.04);
});

test('a pull below static friction keeps the cart still', () => {
  const c = cart({ F: 3, m: 2, mu, g, trackLen });
  assert.equal(c.moving, false);
  close(c.fr, 3);
  assert.equal(c.a, 0);
  assert.equal(c.at(5).x, 0);
  const c0 = cart({ F: 0, m: 2, mu, g, trackLen });
  assert.equal(c0.moving, false);
  close(c0.fr, 0);
});

test('no friction: run ends at the track end, pauses, then restarts', () => {
  const c = cart({ F: 20, m: 1, mu: 0, g, trackLen });
  close(c.a, 20);
  close(c.tRun, 1);
  close(c.at(1).x, 10);
  close(c.at(1.3).x, 10); // pause hold
  close(c.at(1.6 + 0.2).x, 0.5 * 20 * 0.2 * 0.2); // restart
});
