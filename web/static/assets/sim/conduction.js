// Relative drift speed of electrons in a metal wire. Pure module: no three, no DOM.
// Assumes equal U, equal wire and equal electron density in every metal (a stated assumption, not a measurement).
export const relativeDrift = (rho, rhoRef) => rhoRef / rho;
export const driftSpeed = ({ rho, rhoRef, U, k = 1 }) => k * U * relativeDrift(rho, rhoRef); // k = scene time scale
// Keys sorted from the best conductor (lowest resistivity) to the worst.
export function byConductivity(materials) {
  return [...materials].sort((a, b) => a.resistivity.value - b.resistivity.value).map((m) => m.key);
}
