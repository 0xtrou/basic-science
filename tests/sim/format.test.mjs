import test from 'node:test';
import assert from 'node:assert/strict';
import { formatNumber, formatSci, formatQuantity } from '../../web/static/assets/js/format.js';

test('formatNumber localises decimals and never prints -0.0', () => {
  assert.equal(formatNumber(3.456, 1, 'vi'), '3,5');
  assert.equal(formatNumber(3.456, 1, 'en'), '3.5');
  assert.equal(formatNumber(-0.04, 1, 'en'), '0.0');
  assert.equal(formatNumber(-2.5, 1, 'en'), '−2.5');
});

test('formatSci uses powers of ten outside 10^-3..10^3', () => {
  assert.equal(formatSci(2.26e8, 3, 'vi'), '2,26 × 10⁸');
  assert.equal(formatSci(2.26e8, 3, 'en'), '2.26 × 10⁸');
  assert.equal(formatSci(0.0123, 3, 'en'), '0.0123');
  assert.equal(formatSci(-2.5e-6, 2, 'en'), '−2.5 × 10⁻⁶');
  assert.equal(formatSci(12.3456, 3, 'vi'), '12,3');
  assert.equal(formatSci(1234.5, 3, 'en'), '1.23 × 10³');
});

test('formatQuantity is unchanged', () => {
  assert.equal(formatQuantity({ mantissa: 244, exp10: -10, unit: 'Ω·m' }, 'vi'), '2,44 × 10⁻⁸ Ω·m');
});
