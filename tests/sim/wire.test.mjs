import test from 'node:test';
import assert from 'node:assert/strict';
import { circuit, MM2 } from '../../web/static/assets/sim/wire.js';
import { dataset, fact } from './_k.mjs';

const near = (a, b, rel) => Math.abs(a - b) <= rel * Math.abs(b);
const materials = dataset('resistivity');
const copper = materials.find((m) => m.key === 'cu');
const L0 = fact('dt-day-dai').value;
const A0 = fact('dt-day-tiet-dien').value * MM2;
const rhoCu = copper.resistivity.value;

test('circuit is consistent: R·I = U and P = U²/R', () => {
  const { R, I, P } = circuit({ rho: rhoCu, L: L0, A: A0, U: 6 });
  assert.ok(near(R * I, 6, 1e-12));
  assert.ok(near(P, (6 * 6) / R, 1e-12));
});

test('doubling the length doubles R; doubling the cross-section halves R', () => {
  const r = circuit({ rho: rhoCu, L: L0, A: A0, U: 1 }).R;
  assert.ok(near(circuit({ rho: rhoCu, L: 2 * L0, A: A0, U: 1 }).R, 2 * r, 1e-12));
  assert.ok(near(circuit({ rho: rhoCu, L: L0, A: 2 * A0, U: 1 }).R, r / 2, 1e-12));
});

test('zero voltage gives zero current and zero power', () => {
  const { I, P } = circuit({ rho: rhoCu, L: L0, A: A0, U: 0 });
  assert.equal(I, 0);
  assert.equal(P, 0);
});

test('resistance order of the five materials equals the dataset order (Ag < Cu < Au < Al < Fe)', () => {
  const R = materials.map((m) => circuit({ rho: m.resistivity.value, L: L0, A: A0, U: 1 }).R);
  for (let i = 1; i < R.length; i++) assert.ok(R[i - 1] < R[i], `${materials[i - 1].key} < ${materials[i].key}`);
  assert.deepEqual(materials.map((m) => m.key), ['ag', 'cu', 'au', 'al', 'fe']);
});

test('copper resistance matches rho·L / A from the dataset', () => {
  const { R } = circuit({ rho: rhoCu, L: L0, A: A0, U: 1 });
  assert.ok(near(R, (rhoCu * L0) / A0, 1e-9));
});
