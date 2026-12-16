// Ohm's law for a straight wire. SI units throughout: rho in ohm·m, L in m, A in m², U in V.
export const MM2 = 1e-6; // m² per mm²

// R = rho·L / A, I = U / R, P = U·I. U = 0 gives I = 0 and P = 0.
export function circuit({ rho, L, A, U }) {
  const R = (rho * L) / A;
  const I = U / R;
  return { R, I, P: U * I };
}
