import test from 'node:test';
import assert from 'node:assert/strict';
import { fact } from './_k.mjs';
import { mix, litmus } from '../../web/static/assets/sim/acidbase.js';

const cA = fact('ab-nong-do-hcl').value;
const cB = fact('ab-nong-do-naoh').value;
const V0 = fact('ab-the-tich-nuoc').value * 1e-3;
const Kw = fact('ab-tich-so-ion-nuoc').value;
const run = (VA_mL, VB_mL) => mix({ cA, VA: VA_mL * 1e-3, cB, VB: VB_mL * 1e-3, V0, Kw });

test('pure water (no additions) is neutral, pH 7 from the lesson fact', () => {
  const { pH } = run(0, 0);
  assert.ok(Math.abs(pH - 7) < 1e-9);
  assert.equal(Math.round(pH), fact('ab-ph-trung-tinh').value);
});

test('acid only: pH matches -log10 of the diluted excess', () => {
  const { pH } = run(10, 0);
  assert.ok(Math.abs(pH - -Math.log10((cA * 0.01) / (V0 + 0.01))) < 1e-3);
});

test('equal acid and base volumes are neutral for 0 to 20 mL', () => {
  for (let v = 0; v <= 20; v += 0.5) {
    assert.ok(Math.abs(run(v, v).pH - 7) < 1e-9, `at ${v} mL`);
  }
});

test('swapping acid and base volumes mirrors pH about 7 (pH sums to 14)', () => {
  for (const [a, b] of [[3, 8], [12, 5], [20, 1], [0.5, 19]]) {
    assert.ok(Math.abs(run(a, b).pH + run(b, a).pH - 14) < 1e-9, `${a}, ${b}`);
  }
});

test('pH strictly increases as base volume grows, acid fixed at 10 mL', () => {
  let prev = -Infinity;
  for (let vb = 0; vb <= 20 + 1e-9; vb += 0.1) {
    const { pH } = run(10, vb);
    assert.ok(pH > prev, `not increasing at ${vb.toFixed(1)} mL`);
    prev = pH;
  }
});

test('H+ times OH- equals Kw', () => {
  for (const [a, b] of [[0, 0], [10, 0], [4, 17], [20, 20]]) {
    const { H, OH } = run(a, b);
    assert.ok(Math.abs((H * OH) / Kw - 1) < 1e-12, `${a}, ${b}`);
  }
});

test('litmus colour position: red below 4.5, purple at 6.4, blue above 8.3', () => {
  assert.equal(litmus(3), 0);
  assert.equal(litmus(12), 1);
  assert.ok(Math.abs(litmus(6.4) - 0.5) < 1e-9);
});
