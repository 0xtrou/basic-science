import test from 'node:test';
import assert from 'node:assert/strict';
import { dataset } from './_k.mjs';

const elements = dataset('elements');
const CAP = [2, 8, 8];
// Electrons left after the ion charge: charge = z - electrons.
const ionCharge = (z, electrons) => z - electrons;

test('every element: shells add up to Z, and mass number is at least Z', () => {
  for (const el of elements) {
    assert.equal(el.shells.reduce((a, b) => a + b, 0), el.z, el.symbol);
    assert.ok(el.massNumber - el.z >= 0, el.symbol);
  }
});

test('every element: shell capacities respect 2, 8, 8', () => {
  for (const el of elements) {
    el.shells.forEach((n, i) => assert.ok(n <= CAP[i], `${el.symbol} shell ${i + 1}`));
  }
});

test('ion charge: Na with 10 electrons is +1, Cl with 18 is -1', () => {
  const na = elements.find((e) => e.symbol === 'Na');
  const cl = elements.find((e) => e.symbol === 'Cl');
  assert.equal(ionCharge(na.z, 10), 1);
  assert.equal(ionCharge(cl.z, 18), -1);
});

test('neutron count: Na has 12, H has 0', () => {
  const na = elements.find((e) => e.symbol === 'Na');
  const h = elements.find((e) => e.symbol === 'H');
  assert.equal(na.massNumber - na.z, 12);
  assert.equal(h.massNumber - h.z, 0);
});
