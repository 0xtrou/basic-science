// Strong acid and strong base mixed in water. Volumes in litres, concentrations in mol/L.

// Net strong-acid excess x = (nH - nOH) / V; [H+] solves [H+]^2 - x[H+] - Kw = 0 (water included).
export function mix({ cA, VA, cB, VB, V0, Kw }) {
  const nH = cA * VA;
  const nOH = cB * VB;
  const V = V0 + VA + VB;
  const x = (nH - nOH) / V;
  // Same value as (x + sqrt(x^2 + 4Kw)) / 2; the second form avoids cancellation when x < 0 (base excess).
  const root = Math.sqrt(x * x + 4 * Kw);
  const H = x >= 0 ? (x + root) / 2 : (2 * Kw) / (root - x);
  const pH = -Math.log10(H);
  const OH = Kw / H;
  return { nH, nOH, V, x, H, OH, pH };
}

// Litmus colour position: 0 = red (pH 4.5 and below), 0.5 = purple, 1 = blue (8.3 and above).
export function litmus(pH) {
  return Math.min(1, Math.max(0, (pH - 4.5) / (8.3 - 4.5)));
}
