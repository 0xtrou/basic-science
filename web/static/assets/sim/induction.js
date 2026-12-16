// Point magnet on the axis of a coil, in units where mu0·m/2 = 1 (so the flux is relative).
// A ring of radius a at axial distance z from the magnet sees flux a² / (a² + z²)^(3/2).

export const flux = (z, a) => (a * a) / (a * a + z * z) ** 1.5;

// dPhi/dz = -3 a² z (a²+z²)^(-5/2); one ring's EMF = -dPhi/dt = 3 a² z vz (a²+z²)^(-5/2).
export function emfRing(z, vz, a) {
  return (3 * a * a * z * vz) / (a * a + z * z) ** 2.5;
}

// Magnet at position x (moving at vx), rings at ringX.
export function emfCoil({ ringX, a, x, vx }) {
  return ringX.reduce((s, rx) => s + emfRing(x - rx, vx, a), 0);
}

export function fluxCoil({ ringX, a, x }) {
  return ringX.reduce((s, rx) => s + flux(x - rx, a), 0);
}

// Largest |EMF| over one period of x = amp·sin(omega·t), found by sampling the period.
export function peakEmf({ ringX, a, amp, omega, samples = 2000 }) {
  let peak = 0;
  for (let i = 0; i < samples; i++) {
    const phase = (2 * Math.PI * i) / samples;
    const x = amp * Math.sin(phase);
    const vx = amp * omega * Math.cos(phase);
    peak = Math.max(peak, Math.abs(emfCoil({ ringX, a, x, vx })));
  }
  return peak;
}
