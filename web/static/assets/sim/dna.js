// Pure DNA helpers: base pairing, hydrogen-bond counts and helix geometry. No three, no DOM.
export const PAIR = { A: 'T', T: 'A', G: 'C', C: 'G' };
export const partner = (b) => PAIR[b];
export const hBonds = (b) => (b === 'A' || b === 'T' ? 2 : 3);       // A–T 2, G–C 3
export const complement = (seq) => [...seq].map(partner).join('');

// step = drawn height of one base pair (world units). pitch, rise and diameter are in nm.
export function geometry({ pairsPerTurn, pitch, diameter, rise, step }) {
  if (Math.abs(pitch - pairsPerTurn * rise) >= 1e-9) throw new Error('pitch must equal pairsPerTurn * rise');
  return {
    twist: (2 * Math.PI) / pairsPerTurn,
    radius: (diameter / 2) / rise * step,
    turnHeight: step * pairsPerTurn,
  };
}
