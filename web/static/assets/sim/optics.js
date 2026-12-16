// Refraction and reflection at a flat boundary. Angles in radians; n values are plain numbers.

// Snell's law: n1 sin th1 = n2 sin th2. tir is true when no refracted ray exists.
export function refract(n1, n2, th1) {
  const s = (n1 * Math.sin(th1)) / n2;
  if (s >= 1) return { tir: true, th2: null };
  return { tir: false, th2: Math.asin(s) };
}

// Critical angle: only when light goes from the denser medium (n1 > n2).
export function criticalAngle(n1, n2) {
  return n1 > n2 ? Math.asin(n2 / n1) : null;
}

// Unpolarised Fresnel reflectance: the mean of the s and p parts; 1 under total internal reflection.
export function fresnelR(n1, n2, th1) {
  const { tir, th2 } = refract(n1, n2, th1);
  if (tir) return 1;
  const c1 = Math.cos(th1);
  const c2 = Math.cos(th2);
  const rs = ((n1 * c1 - n2 * c2) / (n1 * c1 + n2 * c2)) ** 2;
  const rp = ((n1 * c2 - n2 * c1) / (n1 * c2 + n2 * c1)) ** 2;
  return (rs + rp) / 2;
}

export const speedInMedium = (c, n) => c / n;
