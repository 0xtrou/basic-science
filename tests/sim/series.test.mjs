import test from 'node:test';
import assert from 'node:assert/strict';
import { dataset } from './_k.mjs';
import { reacts, reactionFor } from '../../web/static/assets/sim/series.js';

const series = dataset('activitySeries');
const solutions = dataset('solutions');
const reactions = dataset('reactions');

test('reacts agrees with the reaction table for every testable metal and solution', () => {
  for (const metal of series.filter((e) => e.testable)) {
    for (const solution of solutions) {
      assert.equal(
        reacts(series, metal.symbol, solution.ion),
        reactionFor(reactions, metal.symbol, solution.key) !== null,
        `${metal.symbol} + ${solution.key}`,
      );
    }
  }
});

test('reacts gives the expected answers for the edge cases', () => {
  assert.equal(reacts(series, 'Cu', 'H'), false);
  assert.equal(reacts(series, 'Fe', 'Fe'), false);
  assert.equal(reacts(series, 'Au', 'Ag'), false);
  assert.equal(reacts(series, 'Zn', 'Cu'), true);
  assert.equal(reacts(series, 'Xx', 'Cu'), false);
});

test('reactionFor returns the equation or null', () => {
  assert.equal(reactionFor(reactions, 'Zn', 'hcl'), 'Zn + 2HCl → ZnCl₂ + H₂↑');
  assert.equal(reactionFor(reactions, 'Cu', 'hcl'), null);
});
