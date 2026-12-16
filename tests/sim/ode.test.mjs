import test from 'node:test';
import assert from 'node:assert/strict';
import { rk4Step, integrate } from '../../web/static/assets/sim/ode.js';

test("y' = -y matches exp(-t)", () => {
  const { t, y } = integrate((_, [v]) => [-v], [1], 0, 1, 0.01);
  assert.ok(Math.abs(y.at(-1)[0] - Math.exp(-1)) < 1e-9);
  assert.equal(t[0], 0);
  assert.equal(y[0][0], 1);
});

test('harmonic oscillator keeps its energy', () => {
  const { y } = integrate((_, [x, v]) => [v, -x], [1, 0], 0, 10, 0.01);
  const E = ([x, v]) => 0.5 * (x * x + v * v);
  const drift = Math.max(...y.map((s) => Math.abs(E(s) - E(y[0]))));
  assert.ok(drift < 1e-8, `drift ${drift}`);
});

test('the last sample lands exactly on t1, even when h does not divide the span', () => {
  const { t } = integrate((_, [v]) => [-v], [1], 0, 1, 0.3);
  assert.equal(t.at(-1), 1);
  assert.equal(t.length, 5);
  const one = rk4Step(() => [0], 0, [3], 0.5);
  assert.deepEqual(one, [3]);
});
