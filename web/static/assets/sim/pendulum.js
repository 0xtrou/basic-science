// Pendulum with drag proportional to speed. State y = [theta, omega, Q]; Q is the heat (work dissipated by drag).
// Integrated with fixed-step RK4. No DOM, no three.js.

// theta'' = -(g/L) sin(theta) - gamma*omega ; Q' = gamma*m*L^2*omega^2 ; theta0 in radians, released at rest.
export function simulate({ g, L, m, theta0, gamma, duration, h = 1 / 240 }) {
  const n = Math.ceil(duration / h) + 1;
  const theta = new Float64Array(n);
  const omega = new Float64Array(n);
  const Q = new Float64Array(n);
  const deriv = (th, w) => [w, -(g / L) * Math.sin(th) - gamma * w, gamma * m * L * L * w * w];
  let th = theta0;
  let w = 0;
  let q = 0;
  theta[0] = th;
  for (let i = 1; i < n; i++) {
    const a = deriv(th, w);
    const b = deriv(th + 0.5 * h * a[0], w + 0.5 * h * a[1]);
    const c = deriv(th + 0.5 * h * b[0], w + 0.5 * h * b[1]);
    const d = deriv(th + h * c[0], w + h * c[1]);
    th += (h / 6) * (a[0] + 2 * b[0] + 2 * c[0] + d[0]);
    w += (h / 6) * (a[1] + 2 * b[1] + 2 * c[1] + d[1]);
    q += (h / 6) * (a[2] + 2 * b[2] + 2 * c[2] + d[2]);
    theta[i] = th;
    omega[i] = w;
    Q[i] = q;
  }
  return { h, n, theta, omega, Q, E0: m * g * L * (1 - Math.cos(theta0)), g, L, m };
}

// Linear interpolation at time t (clamped to the simulated span).
export function sample(sim, t) {
  const { h, n, theta, omega, Q, g, L, m, E0 } = sim;
  const x = Math.min(Math.max(t, 0), (n - 1) * h) / h;
  const i = Math.min(Math.floor(x), n - 2);
  const f = x - i;
  const at = (arr) => arr[i] + (arr[i + 1] - arr[i]) * f;
  const th = at(theta);
  const w = at(omega);
  return {
    theta: th,
    omega: w,
    Q: at(Q),
    Ep: m * g * L * (1 - Math.cos(th)),
    Ek: 0.5 * m * L * L * w * w,
    E0,
  };
}

// Measured period: twice the time omega first turns from negative to non-negative (the far turning point), by linear interpolation.
export function period(sim) {
  const { h, n, omega } = sim;
  for (let i = 1; i < n; i++) {
    if (omega[i - 1] < 0 && omega[i] >= 0) {
      const f = -omega[i - 1] / (omega[i] - omega[i - 1]);
      return 2 * (i - 1 + f) * h;
    }
  }
  return null;
}
