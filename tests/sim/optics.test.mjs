import test from 'node:test';
import assert from 'node:assert/strict';
import { fact, dataset } from './_k.mjs';
import { refract, criticalAngle, fresnelR, speedInMedium } from '../../web/static/assets/sim/optics.js';

const media = dataset('media');
const n = (key) => media.find((m) => m.key === key).n.value;
const air = n('khong-khi');
const water = n('nuoc');
const glass = n('thuy-tinh');
const diamond = n('kim-cuong');
const rad = (deg) => (deg * Math.PI) / 180;

test('air to water at 30 degrees matches Snell and the lesson example', () => {
  const { tir, th2 } = refract(air, water, rad(30));
  assert.equal(tir, false);
  assert.ok(Math.abs(th2 - Math.asin((air * Math.sin(rad(30))) / water)) < 1e-12);
  assert.equal(Math.round((th2 * 180) / Math.PI), fact('kx-vi-du').value);
});

test('critical angle water to air matches the lesson value', () => {
  assert.equal(Math.round((criticalAngle(water, air) * 180) / Math.PI), fact('pxtp-goc-gioi-han').value);
  assert.equal(criticalAngle(air, water), null);
});

test('critical angles are ordered diamond < glass < water', () => {
  const c = (n1) => criticalAngle(n1, air);
  assert.ok(c(diamond) < c(glass) && c(glass) < c(water));
});

test('total internal reflection at 60 degrees, none at 40 degrees (water to air)', () => {
  assert.equal(refract(water, air, rad(60)).tir, true);
  assert.equal(refract(water, air, rad(40)).tir, false);
});

test('Snell holds for random angles in all three media', () => {
  let seed = 11;
  const rnd = () => (seed = (seed * 16807) % 2147483647) / 2147483647;
  for (const nb of [water, glass, diamond]) {
    for (let k = 0; k < 200; k++) {
      const th1 = rnd() * rad(85);
      const { tir, th2 } = refract(air, nb, th1);
      if (!tir) assert.ok(Math.abs(air * Math.sin(th1) - nb * Math.sin(th2)) < 1e-12);
    }
  }
});

test('normal incidence reflectance is ((n2 - n1) / (n2 + n1))^2', () => {
  const expect = ((glass - air) / (glass + air)) ** 2;
  assert.ok(Math.abs(fresnelR(air, glass, 0) - expect) < 1e-12);
});

test('fresnelR is 1 at and beyond the critical angle', () => {
  const thc = criticalAngle(water, air);
  assert.ok(Math.abs(fresnelR(water, air, thc) - 1) < 1e-9);
  assert.equal(fresnelR(water, air, rad(80)), 1);
});

test('fresnelR at the Brewster angle atan(n2/n1) equals Rs / 2', () => {
  const n1 = air;
  const n2 = glass;
  const th1 = Math.atan(n2 / n1);
  const th2 = Math.asin((n1 * Math.sin(th1)) / n2);
  const rs = ((n1 * Math.cos(th1) - n2 * Math.cos(th2)) / (n1 * Math.cos(th1) + n2 * Math.cos(th2))) ** 2;
  assert.ok(Math.abs(fresnelR(n1, n2, th1) - rs / 2) < 1e-9);
});

test('speed of light in water is within 0.1 % of 2.256e8 m/s', () => {
  const v = speedInMedium(fact('kx-van-toc-as').value, water);
  assert.ok(Math.abs(v / 2.256e8 - 1) < 1e-3);
});
