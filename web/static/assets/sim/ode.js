// Fixed-step Runge-Kutta 4 for y' = f(t, y), y an array.
export function rk4Step(f, t, y, h) {
  const add = (a, b, k) => a.map((v, i) => v + k * b[i]);
  const k1 = f(t, y);
  const k2 = f(t + h / 2, add(y, k1, h / 2));
  const k3 = f(t + h / 2, add(y, k2, h / 2));
  const k4 = f(t + h, add(y, k3, h));
  return y.map((v, i) => v + (h / 6) * (k1[i] + 2 * k2[i] + 2 * k3[i] + k4[i]));
}

/** Samples at t0 and after every step; the last step is shortened to land exactly on t1. */
export function integrate(f, y0, t0, t1, h) {
  const ts = [t0], ys = [y0.slice()];
  let t = t0, y = y0.slice();
  while (t < t1) {
    const hh = Math.min(h, t1 - t);
    y = rk4Step(f, t, y, hh);
    t = t1 - (t + hh) < h * 1e-9 ? t1 : t + hh; // absorb rounding so the last sample is exactly t1
    ts.push(t); ys.push(y);
  }
  return { t: ts, y: ys };
}
