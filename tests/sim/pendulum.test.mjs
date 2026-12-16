import test from 'node:test';
import assert from 'node:assert/strict';
import { fact } from './_k.mjs';
import { simulate, sample, period } from '../../web/static/assets/sim/pendulum.js';

const g = fact('luc-g').value;
const L = fact('nl-con-lac-dai').value;
const m = fact('nl-con-lac-khoi-luong').value;
const gamma = fact('nl-con-lac-can').value;
const RAD = Math.PI / 180;
const DUR = 12;

test('without drag, energy is conserved at every 0.05 s and heat stays zero', () => {
  const sim = simulate({ g, L, m, theta0: 60 * RAD, gamma: 0, duration: DUR });
  for (let t = 0; t <= DUR + 1e-9; t += 0.05) {
    const s = sample(sim, t);
    assert.ok(Math.abs(s.Ep + s.Ek + s.Q - s.E0) / s.E0 < 1e-6, `energy at t=${t}`);
    assert.ok(Math.abs(s.Q) < 1e-9, `heat at t=${t}`);
  }
});

test('with drag, energy is conserved, heat never falls and grows past half the start energy', () => {
  const sim = simulate({ g, L, m, theta0: 60 * RAD, gamma, duration: DUR });
  let prevQ = -Infinity;
  for (let t = 0; t <= DUR + 1e-9; t += 0.05) {
    const s = sample(sim, t);
    assert.ok(Math.abs(s.Ep + s.Ek + s.Q - s.E0) / s.E0 < 1e-6, `energy at t=${t}`);
    assert.ok(s.Q >= prevQ, `heat fell at t=${t}`);
    prevQ = s.Q;
  }
  assert.ok(sample(sim, DUR).Q > 0.5 * sim.E0);
});

test('small swing: measured period matches 2π√(L/g) within 0.3 %', () => {
  const sim = simulate({ g, L, m, theta0: 5 * RAD, gamma: 0, duration: DUR });
  const T0 = 2 * Math.PI * Math.sqrt(L / g);
  assert.ok(Math.abs(period(sim) - T0) / T0 < 0.003);
});

test('large swing (60°): measured period matches the amplitude series within 0.3 %', () => {
  const th = 60 * RAD;
  const sim = simulate({ g, L, m, theta0: th, gamma: 0, duration: DUR });
  const T = 2 * Math.PI * Math.sqrt(L / g) * (1 + th ** 2 / 16 + (11 * th ** 4) / 3072);
  assert.ok(Math.abs(period(sim) - T) / T < 0.003);
});

test('at t = 0 the bob is at the release angle, at rest, with no kinetic energy', () => {
  const th = 60 * RAD;
  const s = sample(simulate({ g, L, m, theta0: th, gamma: 0, duration: DUR }), 0);
  assert.strictEqual(s.theta, th);
  assert.strictEqual(s.omega, 0);
  assert.strictEqual(s.Ek, 0);
});
