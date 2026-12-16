// Formats an exact Lean quantity {mantissa, exp10, unit} for display. Pure: shared by render.mjs and the browser.
const SUP = { '-': '⁻', '0': '⁰', '1': '¹', '2': '²', '3': '³', '4': '⁴', '5': '⁵', '6': '⁶', '7': '⁷', '8': '⁸', '9': '⁹' };

export function formatQuantity(q, lang) {
  const sep = lang === 'vi' ? ',' : '.';
  const neg = q.mantissa < 0 ? '−' : '';
  const digits = String(Math.abs(q.mantissa));
  const e = q.exp10;
  let num;
  if (e >= -4 && e <= 0) {
    const d = digits.padStart(-e + 1, '0');
    num = e === 0 ? d : d.slice(0, d.length + e) + sep + d.slice(d.length + e);
  } else if (e > 0 && e <= 3) {
    num = digits + '0'.repeat(e);
  } else {
    const n = digits.length;
    const mant = n > 1 ? digits[0] + sep + digits.slice(1) : digits;
    const exp = String(e + n - 1).split('').map((c) => SUP[c]).join('');
    num = mant + ' × 10' + exp;
  }
  return neg + num + (q.unit ? ' ' + q.unit : '');
}
