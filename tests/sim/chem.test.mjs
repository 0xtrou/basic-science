import test from 'node:test';
import assert from 'node:assert/strict';
import { dataset } from './_k.mjs';
import { parseFormula, atomCounts, isBalanced, massOfFrom, molarMass, balance, sub, formatEquation, massBalance } from '../../web/static/assets/sim/chem.js';

const equations = dataset('equations');
const massOf = massOfFrom(dataset('elements'));
const eqOf = (key) => equations.find((e) => e.key === key);

test('every equation of the dataset is balanced', () => {
  assert.ok(equations.length >= 13);
  for (const e of equations) assert.ok(isBalanced(e), e.key);
});

test('balance() finds the dataset coefficients from the formulas alone', () => {
  const maxCoef = Math.max(...equations.flatMap((e) => [...e.lhs, ...e.rhs].map(([n]) => n)));
  for (const e of equations) {
    const got = balance(e.lhs.map(([, f]) => f), e.rhs.map(([, f]) => f), maxCoef);
    assert.deepEqual(got, { lhs: e.lhs.map(([n]) => n), rhs: e.rhs.map(([n]) => n) }, e.key);
  }
  assert.deepEqual(balance(['CO2', 'H2O'], ['C6H12O6', 'O2']), { lhs: [6, 6], rhs: [1, 6] });
  assert.equal(balance(['H2'], ['O2']), null);
});

test('mass is conserved in every equation', () => {
  for (const e of equations) {
    const m = massBalance(e, massOf);
    assert.equal(m.lhs, m.rhs, e.key);
  }
});

test('formula parsing', () => {
  assert.deepEqual(parseFormula('Al2O3'), { Al: 2, O: 3 });
  assert.deepEqual(parseFormula('C6H12O6'), { C: 6, H: 12, O: 6 });
  assert.deepEqual(atomCounts([[2, 'H2'], [1, 'O2']]), { H: 4, O: 2 });
  for (const bad of ['Ca(OH)2', '', 'h2o', 'H2)']) assert.throws(() => parseFormula(bad), bad);
  assert.throws(() => massOf('Xx'));
});

test('molar mass is derived from the element masses', () => {
  const H = massOf('H'), C = massOf('C'), O = massOf('O');
  assert.equal(molarMass('H2O', massOf), 2 * H + O);
  assert.equal(molarMass('CO2', massOf), C + 2 * O);
  assert.equal(molarMass('C6H12O6', massOf), 6 * C + 12 * H + 6 * O);
});

test('formatting', () => {
  assert.equal(sub('Al2O3'), 'Al₂O₃');
  assert.equal(formatEquation(eqOf('h2-o2')), '2H₂ + O₂ → 2H₂O');
});
