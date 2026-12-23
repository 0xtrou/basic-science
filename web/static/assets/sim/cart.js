// Cart pulled by a constant force against sliding friction (mu * m * g). Pure: no three.js, no DOM.

// The cart runs until it reaches the end of the track or tMax, then holds for `pause` seconds and restarts.
export function cart({ F, m, mu, g, trackLen, tMax = 6, pause = 0.6 }) {
  const frMax = mu * m * g;
  const moving = F > frMax;
  const fr = moving ? frMax : Math.max(0, F);
  const fNet = moving ? F - fr : 0;
  const a = fNet / m;
  const tRun = a > 0 ? Math.min(tMax, Math.sqrt((2 * trackLen) / a)) : tMax;
  return {
    fr,
    fNet,
    a,
    moving,
    tRun,
    at(t) {
      const tau = Math.min(t % (tRun + pause), tRun);
      return { x: 0.5 * a * tau * tau, v: a * tau, tau };
    },
  };
}
