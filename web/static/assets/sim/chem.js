// Chemical formulas and equations. Pure functions, no DOM.
// Formulas are ASCII: element symbol = capital letter + optional lowercase letter, then optional digits.
// No parentheses, no charges.

/** 'Al2O3' -> { Al: 2, O: 3 }; throws on '', parentheses or any unknown pattern. */
export function parseFormula(f) {
  if (typeof f !== 'string' || f === '') throw new Error('empty formula');
  const out = {};
  const re = /([A-Z][a-z]?)(\d*)/y;
  let pos = 0;
  while (pos < f.length) {
    re.lastIndex = pos;
    const m = re.exec(f);
    if (!m) throw new Error(`bad formula "${f}" at ${pos}`);
    out[m[1]] = (out[m[1]] ?? 0) + (m[2] === '' ? 1 : Number(m[2]));
    pos = re.lastIndex;
  }
  return out;
}

/** side = [[coef, formula], ...] -> { symbol: totalAtoms } */
export function atomCounts(side) {
  const out = {};
  for (const [n, f] of side) for (const [s, c] of Object.entries(parseFormula(f))) out[s] = (out[s] ?? 0) + n * c;
  return out;
}

const sameCounts = (a, b) => {
  const ks = new Set([...Object.keys(a), ...Object.keys(b)]);
  return [...ks].every((k) => (a[k] ?? 0) === (b[k] ?? 0));
};

/** eq = { lhs: [[n, f]], rhs: [[n, f]] } -> boolean */
export function isBalanced(eq) {
  return sameCounts(atomCounts(eq.lhs), atomCounts(eq.rhs));
}

/** elements = the `elements` dataset -> (symbol) => massNumber; throws on an unknown symbol. */
export function massOfFrom(elements) {
  const m = new Map(elements.map((e) => [e.symbol, e.massNumber]));
  return (symbol) => {
    if (!m.has(symbol)) throw new Error(`unknown element ${symbol}`);
    return m.get(symbol);
  };
}

/** Sum of massOf(symbol) * count (g/mol). */
export function molarMass(formula, massOf) {
  return Object.entries(parseFormula(formula)).reduce((t, [s, c]) => t + massOf(s) * c, 0);
}

/**
 * Smallest-total integer coefficients that balance, as { lhs: [n..], rhs: [n..] }, or null.
 * shortcut: brute force over 1..maxCoef per species, fine for at most 5 species; raise maxCoef for large equations.
 */
export function balance(lhsFormulas, rhsFormulas, maxCoef = 12) {
  const fs = [...lhsFormulas, ...rhsFormulas];
  const nl = lhsFormulas.length;
  const counts = fs.map(parseFormula);
  const syms = [...new Set(counts.flatMap((c) => Object.keys(c)))];
  const coef = new Array(fs.length).fill(1);
  let best = null, bestSum = Infinity;
  const net = (cs) => syms.every((s) => cs.reduce((t, n, i) => t + (i < nl ? n : -n) * (counts[i][s] ?? 0), 0) === 0);
  const rec = (i, sum) => {
    if (sum >= bestSum) return;
    if (i === fs.length) { if (net(coef)) { best = coef.slice(); bestSum = sum; } return; }
    for (let n = 1; n <= maxCoef; n++) { coef[i] = n; rec(i + 1, sum + n); }
  };
  rec(0, 0);
  return best && { lhs: best.slice(0, nl), rhs: best.slice(nl) };
}

const SUB = '₀₁₂₃₄₅₆₇₈₉';
/** 'H2O' -> 'H₂O' */
export function sub(formula) {
  return formula.replace(/\d/g, (d) => SUB[+d]);
}

/** 2H₂ + O₂ → 2H₂O (coefficient 1 omitted) */
export function formatEquation(eq) {
  const side = (s) => s.map(([n, f]) => (n === 1 ? '' : String(n)) + sub(f)).join(' + ');
  return `${side(eq.lhs)} → ${side(eq.rhs)}`;
}

/** { lhs: grams, rhs: grams } using molarMass * coef. */
export function massBalance(eq, massOf) {
  const g = (s) => s.reduce((t, [n, f]) => t + n * molarMass(f, massOf), 0);
  return { lhs: g(eq.lhs), rhs: g(eq.rhs) };
}
