import test from 'node:test';
import assert from 'node:assert/strict';
import { dataset } from './_k.mjs';
import { relativeDrift, driftSpeed, byConductivity } from '../../web/static/assets/sim/conduction.js';

const metals = dataset('resistivity');
const rho = (key) => metals.find((m) => m.key === key).resistivity.value;

test('relative drift of copper is exactly 1', () => {
  assert.equal(relativeDrift(rho('cu'), rho('cu')), 1);
});

test('byConductivity gives dataset order and matches descending relative drift', () => {
  const order = byConductivity(metals);
  assert.deepEqual(order, ['ag', 'cu', 'au', 'al', 'fe']);
  const cu = rho('cu');
  const byDrift = [...metals].sort((a, b) => relativeDrift(rho(b.key), cu) - relativeDrift(rho(a.key), cu)).map((m) => m.key);
  assert.deepEqual(order, byDrift);
});

test('iron relative drift is rhoCu / rhoFe and below 0.2', () => {
  const d = relativeDrift(rho('fe'), rho('cu'));
  assert.ok(Math.abs(d - rho('cu') / rho('fe')) < 1e-12);
  assert.ok(d < 0.2);
});

test('driftSpeed is linear in U and zero at U = 0', () => {
  const args = { rho: rho('al'), rhoRef: rho('cu'), k: 0.12 };
  const one = driftSpeed({ ...args, U: 3 });
  assert.ok(Math.abs(driftSpeed({ ...args, U: 6 }) - 2 * one) < 1e-12);
  assert.equal(driftSpeed({ ...args, U: 0 }), 0);
});

test('every metal other than copper has a relative drift different from 1', () => {
  for (const m of metals) {
    if (m.key === 'cu') continue;
    assert.notEqual(relativeDrift(m.resistivity.value, rho('cu')), 1, m.key);
  }
});
