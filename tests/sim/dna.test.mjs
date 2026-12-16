import test from 'node:test';
import assert from 'node:assert/strict';
import { fact } from './_k.mjs';
import { partner, hBonds, complement, geometry } from '../../web/static/assets/sim/dna.js';

test('pairing is an involution and complement follows the rule', () => {
  for (const b of 'ATGC') assert.equal(partner(partner(b)), b);
  assert.equal(complement('ATGC'), 'TACG');
});

test('hydrogen bonds: A-T 2, G-C 3', () => {
  assert.equal(hBonds('A') + hBonds('T'), 4);
  assert.equal(hBonds('G') + hBonds('C'), 6);
});

test('helix geometry from Lean facts matches B-DNA', () => {
  const g = geometry({
    pairsPerTurn: fact('adn-cap-moi-vong').value,
    pitch: fact('adn-buoc-xoan').value,
    diameter: fact('adn-duong-kinh').value,
    rise: fact('adn-khoang-cach-cap').value,
    step: 0.4,
  });
  assert.ok(Math.abs(g.twist - (2 * Math.PI) / 10) < 1e-12);
  assert.ok(Math.abs(g.turnHeight - 4) < 1e-12);
  assert.ok(Math.abs(g.radius - ((2 / 2) / 0.34) * 0.4) < 1e-9);
  assert.ok(Math.abs(20 * g.twist - 4 * Math.PI) < 1e-12); // 20 pairs = 2 turns
});

test('geometry rejects a pitch that disagrees with pairs per turn and rise', () => {
  assert.throws(() => geometry({ pairsPerTurn: 10, pitch: 3.0, diameter: 2, rise: 0.34, step: 0.4 }));
});
