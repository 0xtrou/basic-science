import test from 'node:test';
import assert from 'node:assert/strict';
import { flux, emfRing, emfCoil, fluxCoil, peakEmf } from '../../web/static/assets/sim/induction.js';
import { fact } from './_k.mjs';

const N = fact('dtu-so-vong').value; // turns in the coil
const A = 0.9; // drawn ring radius
const SPACING = 0.25;
const ringX = Array.from({ length: N }, (_, k) => (k - (N - 1) / 2) * SPACING);
const near = (a, b, tol) => Math.abs(a - b) <= tol * Math.max(1, Math.abs(b));

test('flux is even in z', () => {
  for (const z of [0.1, 0.5, 1.3, 2.7]) assert.equal(flux(z, A), flux(-z, A));
});

test('one ring has zero EMF when the magnet is at its centre', () => {
  assert.ok(emfRing(0, 1, A) === 0);
  assert.ok(emfRing(0, -3.5, A) === 0); // may be -0, which === 0 accepts
});

test('single-ring EMF changes sign with z and is linear in speed', () => {
  const e = emfRing(0.4, 1, A);
  assert.ok(e > 0);
  assert.ok(emfRing(-0.4, 1, A) < 0);
  assert.ok(near(emfRing(0.4, 2, A), 2 * e, 1e-12));
  assert.ok(near(emfRing(-0.4, 2, A), 2 * emfRing(-0.4, 1, A), 1e-12));
});

test('single-ring |EMF| peaks at z = a/2 (fine scan, 1e-4 step)', () => {
  let bestZ = 0;
  let best = -1;
  for (let z = 1e-4; z < 2 * A; z += 1e-4) {
    const m = Math.abs(emfRing(z, 1, A));
    if (m > best) { best = m; bestZ = z; }
  }
  assert.ok(Math.abs(bestZ - A / 2) <= 0.01 * A, `peak at ${bestZ}`);
});

test('coil EMF is zero at x = 0 and antisymmetric in x for a coil symmetric about 0', () => {
  const vx = 1.7;
  assert.ok(Math.abs(emfCoil({ ringX, a: A, x: 0, vx })) < 1e-12);
  for (const x of [0.2, 0.6, 1.1, 2.4]) {
    assert.ok(near(emfCoil({ ringX, a: A, x, vx }), -emfCoil({ ringX, a: A, x: -x, vx }), 1e-12));
  }
});

test('coil flux is even in x for a coil symmetric about 0', () => {
  for (const x of [0.3, 1.2]) assert.ok(near(fluxCoil({ ringX, a: A, x }), fluxCoil({ ringX, a: A, x: -x }), 1e-12));
});

test('peak EMF scales linearly with omega', () => {
  const p1 = peakEmf({ ringX, a: A, amp: 3, omega: 1.5 });
  const p2 = peakEmf({ ringX, a: A, amp: 3, omega: 3 });
  assert.ok(p1 > 0);
  assert.ok(near(p2, 2 * p1, 1e-9));
});

test('with zero speed the EMF is exactly zero', () => {
  for (const x of [-2, 0, 0.9, 2.5]) assert.ok(emfCoil({ ringX, a: A, x, vx: 0 }) === 0);
});
