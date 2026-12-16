import test from 'node:test';
import assert from 'node:assert/strict';
import { mulberry32 } from '../../web/static/assets/sim/rng.js';

test('same seed, same sequence; different seed, different sequence', () => {
  const a = mulberry32(42), b = mulberry32(42), c = mulberry32(43);
  const xs = Array.from({ length: 5 }, a), ys = Array.from({ length: 5 }, b), zs = Array.from({ length: 5 }, c);
  assert.deepEqual(xs, ys);
  assert.notDeepEqual(xs, zs);
});

test('values lie in [0, 1) and average 0.5', () => {
  const r = mulberry32(2024);
  let sum = 0;
  for (let i = 0; i < 10000; i++) { const v = r(); assert.ok(v >= 0 && v < 1); sum += v; }
  assert.ok(Math.abs(sum / 10000 - 0.5) < 0.02);
});
