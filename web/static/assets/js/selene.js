// Coordinates are diagram units. Pool geometry and instance buffers across slider updates.
export function bench(ctx, plot) {
  const { THREE: T, scene, camera, canvas } = ctx;
  const cyan = 0x49e8ff,
    amber = 0xffad51,
    pink = 0xff648f,
    white = 0xe3f4ff,
    blue = 0x397ff5,
    dark = 0x263955;
  const pi = Math.PI,
    tau = 2 * pi,
    sin = Math.sin,
    cos = Math.cos;
  camera.position.set(3, 3, 8.6);
  const control = ctx.orbit({
    enableDamping: false,
    enableZoom: true,
    minDistance: 5,
    maxDistance: 14,
    maxPolarAngle: 1.73,
  });
  control.update();
  control.saveState();
  const V = (...args) => new T.Vector3(...args);
  const obj = new T.Object3D(),
    up = V(0, 1, 0);
  const metal = new T.MeshStandardMaterial({ roughness: 0.33, metalness: 0.38 });
  const lit = new T.MeshBasicMaterial();
  const batches = [];
  const tint = new T.Color(),
    rotation = new T.Quaternion();
  function batch(geometry, material, limit) {
    const m = new T.InstancedMesh(geometry, material, limit);
    m.frustumCulled = false;
    m.count = 0;
    scene.add(m);
    batches.push(m);
    return (p, size, color, q) => {
      obj.position.set(...p);
      obj.scale.set(...size);
      if (q) obj.quaternion.copy(q);
      else obj.rotation.set(0, 0, 0);
      obj.updateMatrix();
      m.setMatrixAt(m.count, obj.matrix);
      m.setColorAt(m.count++, tint.set(color));
    };
  }
  const box = batch(new T.BoxGeometry(), metal, 420);
  const sphere = batch(new T.SphereGeometry(1, 32, 22), metal, 40);
  const particle = batch(new T.SphereGeometry(1, 8, 6), lit, 1800);
  const rod = batch(new T.CylinderGeometry(1, 1, 1, 8), lit, 1850);
  function ball(p, r, c) {
    sphere(p, [r, r, r], c);
  }
  function dot(p, r, c) {
    particle(p, [r, r, r], c);
  }
  function line(a, b, c = cyan, r = 0.018) {
    const d = V(...b).sub(V(...a)),
      len = d.length();
    if (len < 1e-7) return;
    rod(
      V(...a)
        .lerp(V(...b), 0.5)
        .toArray(),
      [r, len, r],
      c,
      rotation.setFromUnitVectors(up, d.normalize()),
    );
  }
  function path(fn, c, r, n = 64) {
    let a = fn(0);
    for (let i = 1; i <= n; i++) {
      const b = fn(i / n);
      line(a, b, c, r);
      a = b;
    }
  }
  const ring = (r, y, c, w = 0.015) => path((t) => [r * cos(t * tau), y, r * sin(t * tau)], c, w);
  function fixed(geo, material, y) {
    const m = new T.Mesh(geo, material);
    m.position.y = y;
    scene.add(m);
    return m;
  }
  scene.background = new T.Color(0x050e20);
  const alloy = new T.MeshStandardMaterial({ color: 0x344763, metalness: 0.68, roughness: 0.34 });
  fixed(new T.CylinderGeometry(3.4, 3.55, 0.28, 96), alloy, -2.26);
  fixed(new T.CylinderGeometry(3.46, 3.48, 0.046, 96), new T.MeshBasicMaterial({ color: cyan }), -2.24);
  const glass = new T.MeshBasicMaterial({
    color: 0x527ca1,
    transparent: true,
    opacity: 0.11,
    wireframe: true,
    side: T.DoubleSide,
  });
  fixed(new T.SphereGeometry(19, 20, 10), glass, -2);
  const dust = new T.TextureLoader().load('/assets/img/regolith.webp', () => {
    if (!ctx.isDisposed()) ctx.requestRender();
  });
  dust.colorSpace = T.SRGBColorSpace;
  dust.wrapS = dust.wrapT = T.RepeatWrapping;
  dust.repeat.set(8, 2);
  fixed(
    new T.CircleGeometry(18, 80),
    new T.MeshStandardMaterial({ map: dust, color: 0x657997 }),
    -3.35,
  ).rotation.x = -pi / 2;
  for (const y of [-2.9, -2.69, 4.9]) {
    const band = fixed(new T.TorusGeometry(12, 0.065, 6, 72), alloy, y);
    band.rotation.x = pi / 2;
  }
  for (let i = 0; i < 10; i++) {
    const a = (i * tau) / 10;
    const post = fixed(new T.BoxGeometry(0.21, 10, 0.22), alloy, 1);
    post.position.set(12 * cos(a), 1, 12 * sin(a));
    const strip = fixed(new T.BoxGeometry(0.055, 1.6, 0.055), new T.MeshBasicMaterial({ color: cyan }), 1);
    strip.position.set(11.84 * cos(a), 1, 11.84 * sin(a));
  }
  const terrain = new T.CylinderGeometry(17, 17, 5, 160, 8, true);
  const pos = terrain.attributes.position;
  for (let i = 0; i < pos.count; i++) {
    const a = Math.atan2(pos.getZ(i), pos.getX(i));
    pos.setY(i, pos.getY(i) + 1.7 * sin(7 * a) + 0.6 * cos(23 * a) + 0.36 * sin(57 * a));
  }
  terrain.computeVertexNormals();
  fixed(
    terrain,
    new T.MeshStandardMaterial({ side: T.BackSide, map: dust, color: 0x617595, flatShading: true }),
    -4.3,
  );
  const stars = [];
  for (let i = 0; i < 1100; i++) stars.push(30 * cos(i * 7), 26 * sin(i * 1.674), 30 * sin(i * 7));
  const sky = new T.Points(
    new T.BufferGeometry().setAttribute('position', new T.Float32BufferAttribute(stars, 3)),
    new T.PointsMaterial({ size: 0.055, color: 0xd3efff }),
  );
  scene.add(sky);
  const grid = new T.GridHelper(4.6, 16, 0x67cee6, 0x436580);
  grid.position.y = -2.11;
  scene.add(grid);
  const id = canvas.dataset.scene;
  const lat = (a, b, r = 1.65) => [r * cos(a) * sin(b), r * sin(a), r * cos(a) * cos(b)];
  function globe(r = 1.65) {
    ball([0, 0, 0], r - 0.02, 0x194d85);
    for (let i = -3; i <= 3; i++) ring(r * cos((i * pi) / 8), r * sin((i * pi) / 8), 0x58a7cc, 0.009);
    for (let i = 0; i < 6; i++) path((t) => lat(t * tau, (i * pi) / 6, r), 0x58a7cc, 0.009);
  }
  function bars(n, fn, c, z = 0) {
    for (let i = 0; i < n; i++) {
      const h = fn(i / n, i);
      box([-2.5 + (5 * (i + 0.5)) / n, -1.6 + h / 2, z], [4.6 / n, Math.max(0.015, h), 0.44], c);
    }
  }
  const noise = (i) => (Math.sin(i * 788.81) * 43758.54) % 1;
  function draw(x, y, u, v, phase = 0, extra = 0) {
    batches.forEach((m) => (m.count = 0));
    ring(3.22, -2.1, cyan);
    ring(2.96, -2.1, 0x548ab1);
    for (let i = 0; i < 72; i++) {
      const a = (i * tau) / 72;
      line(
        [3 * cos(a), -2.09, 3 * sin(a)],
        [3.13 * cos(a), -2.09, 3.13 * sin(a)],
        i % 6 ? blue : white,
        0.012,
      );
    }
    const a = (x * pi) / 180;
    const axis = (h, c) => line([-2.6, h, 0], [2.6, h, 0], c);
    const pole = (s, h, c) => box([s, h / 2 - 1.7, 0], [0.72, h, 0.72], c);
    switch (id) {
      case 'dao-ham': {
        for (let i = 0; i < 48; i++) {
          const t = i / 47;
          line(
            [5 * t - 2.5, -1.65, 0],
            [5 * t - 2.5, -1.6 + 0.35 * (1 + 2 * t) ** 2, 0],
            new T.Color(blue).lerp(new T.Color(0x7042c7), t),
            0.012,
          );
        }
        const p = (t) => [-2.5 + 5 * t, -1.6 + 0.35 * (1 + 2 * t) ** 2, 0];
        path(p, cyan, 0.04);
        const m = p(0.5),
          n = p(0.5 + x / 2);
        line([-1.6, -0.2 - 0.224 * y, 0], n, amber, 0.027);
        dot(m, 0.11, white);
        dot(n, 0.11, amber);
        break;
      }
      case 'tich-phan':
        bars(x, (_, i) => 3 * ((i + 1) / x) ** 2, blue);
        path((t) => [-2.5 + 5 * t, -1.6 + 3 * t * t, 0.28], amber, 0.035);
        break;
      case 'dai-so-tuyen-tinh': {
        const p = (s, t) => [0.72 * ((s - 0.5) * x + 2 * (t - 0.5)), 0, 1.4 * (s - 0.5 + 2 * (t - 0.5))];
        for (let i = 0; i <= 10; i++) {
          line(p(i / 10, 0), p(i / 10, 1));
          line(p(0, i / 10), p(1, i / 10), blue);
        }
        const tip = [0, -Math.sign(y) * 1.6, 0];
        line([0, 0, 0], tip, amber, 0.04);
        dot(tip, 0.1, amber);
        break;
      }
      case 'bat-dinh-do':
        for (const s of [-1, 1]) {
          box([s * 1.3, 1, 0], [0.55, 1.3, 0.65], white);
          line([s * 1.3, 0.35, 0], [s * 1.3, -0.9, 0], cyan);
          for (let i = 1; i <= 120; i++)
            dot(
              [
                s * 1.3 + 0.3 * noise(i),
                -1 + 0.18 * extra + 0.08 * (s < 0 ? x : 3) * noise(i + (s > 0 ? 337 : 0)),
                noise(i + 1),
              ],
              0.04,
              s < 0 ? amber : cyan,
            );
        }
        break;
      case 'he-mat-troi': {
        const r = 0.85 + 1.65 * u,
          p = (t) => [r * cos(t), 0, 0.9165 * r * sin(t)];
        path((t) => p(t * tau), cyan);
        ball([-0.4 * r, 0, 0], 0.32, amber);
        let E = phase;
        for (let j = 0; j < 6; j++) E -= (E - 0.4 * sin(E) - phase) / (1 - 0.4 * cos(E));
        ball(p(E), 0.16, blue);
        path(
          (t) => {
            const ang = t * tau;
            const mean = (ang - 0.4 * sin(ang)) / tau;
            return [5 * mean - 2.5, 1.25 + (0.55 * cos(ang)) / ((1 - 0.4 * cos(ang)) * Math.sqrt(x)), 0];
          },
          amber,
        );
        const curM = (((phase % tau) + tau) % tau) / tau;
        dot(
          [5 * curM - 2.5, 1.25 + (0.55 * cos(E)) / ((1 - 0.4 * cos(E)) * Math.sqrt(x)), 0],
          0.08,
          white,
        );
        break;
      }
      case 'ban-do-va-toa-do': {
        globe();
        path((t) => lat(a, 2 * t - 1, 1.69), amber, 0.035);
        const p = V(...lat(a, -1)),
          q = V(...lat(a, 1));
        path((t) => p.clone().lerp(q, t).setLength(1.72).toArray(), cyan, 0.025);
        break;
      }
      case 'trai-dat-tu-quay':
        globe();
        line(lat(0, a), lat(0, a, 1.82), amber, 0.045);
        for (const s of [-1, 1]) {
          path((t) => [s * 2.5 + 0.46 * cos(t * tau), 0.46 * sin(t * tau), 0], white);
          const b = s < 0 ? 0 : a;
          line([s * 2.5, 0, 0], [s * 2.5 + 0.39 * sin(b), 0.39 * cos(b), 0], amber, 0.04);
        }
        break;
      case 'trai-dat-quay-mat-troi-mua':
        globe();
        line([0, -2, 0], [0, 2, 0], amber, 0.03);
        for (let i = 0; i < 900; i++) {
          const p = lat(Math.asin(noise(i)), i * 2.4, 1.68);
          if (p[0] * cos(a) + p[1] * sin(a) > 0) dot(p, 0.047, amber);
        }
        line([0, 0, 0], [2.8 * cos(a), 2.8 * sin(a), 0], white);
        break;
      case 'kien-tao-mang':
        for (let i = -10; i <= 10; i++) line([i * 0.26, 0, 1.52], [i * 0.26, 0, i % 5 ? 1.65 : 1.8], white);
        {
          const shift = u * 20;
          const frac = shift - Math.floor(shift);
          const phaseIdx = Math.floor(shift);
          for (const s of [-1, 1]) {
            box([s * (0.065 * frac), -0.4, 0], [Math.max(0.004, 0.13 * frac), 0.55, 3], (phaseIdx % 5 < 2) ? blue : dark);
            for (let k = 0; k < 20; k++) {
              const cx = (k + 0.5 + frac) * 0.13;
              if (cx > 2.66) continue;
              const ageIdx = k + 1 + phaseIdx;
              box([s * cx, -0.4, 0], [0.129, 0.55, 3], ((ageIdx % 5) + 5) % 5 < 2 ? blue : dark);
            }
            line([s * 2.6 * u, 0, -1.5], [s * 2.6 * u, 0, 1.5], amber, 0.055);
          }
        }
        line([0, 0, -1.5], [0, 0, 1.5], pink, 0.035);
        break;
      case 'dong-dat-va-nui-lua':
        for (const [r, c] of [
          [1.93, dark],
          [1.35, amber],
          [0.63, pink],
        ])
          path((t) => [r * cos(t * tau), r * sin(t * tau), -0.65], c, 0.12);
        {
          const epi = [0, 1.88, 0];
          const maxR = 1.65 * (x / 60);
          for (const [ratio, c] of [
            [1, cyan],
            [3.5 / 6, amber],
          ]) {
            const rad = Math.max(0.08, maxR * ratio);
            path((t) => {
              const ang = pi + t * pi;
              return [rad * cos(ang), 1.88 + rad * sin(ang), 0];
            }, c, 0.035);
          }
          dot(epi, 0.11, white);
        }
        break;
      case 'khi-quyen':
        for (let i = 0; i < 22; i++)
          ring(1.8 * Math.exp((-30 * i) / (21 * 8)), (i * 3.4) / 21 - 1.7, blue, 0.018);
        line([0, -1.8, 0], [0, 1.85, 0], white);
        ball([0, 3.4 * u - 1.7, 0], 0.18, amber);
        break;
      case 'khi-hau-va-dai-khi-hau':
        box([0, 0, 0], [3.6, 0.14, 2.5], blue, new T.Quaternion().setFromAxisAngle(V(0, 0, 1), a));
        {
          const halfW = 1.8 * cos(a);
          const slope = Math.tan(a);
          for (let i = -4; i <= 4; i++) {
            const rx = i * 0.42;
            const hit = Math.abs(rx) <= halfW + 0.01 && cos(a) > 0.02;
            for (let j = -2; j <= 2; j++)
              line(
                [rx, 2, j * 0.45],
                [rx, hit ? rx * slope : -1.5, j * 0.45],
                hit ? amber : 0x3b4d63,
                hit ? 0.022 : 0.011,
              );
          }
        }
        break;
      case 'vong-tuan-hoan-nuoc':
        for (let i = -9; i <= 9; i++)
          box([i * 0.28, -1.9 + i * i * 0.011, 0], [0.28, 0.6 + i * i * 0.022, 2.6], dark);
        box([0, -1.29 + u * 0.72, 0], [3.5, 0.18 + 1.44 * u, 2.62], blue);
        axis(-0.516, white);
        break;
      case 'thuy-trieu-va-dong-bien':
        for (let i = -2; i <= 2; i++) box([i, -0.3, -0.9], [0.18, 3.3, 0.18], white);
        box([0, 1.31, -0.9], [5, 0.2, 1], dark);
        v += (extra * cos((tau * x) / 12)) / 3;
        box([0, -1.19 + v, 0], [5, 0.42 + 2 * v, 2.4], blue);
        path((t) => [5 * t - 2.5, 2 * v - 0.98 + 0.08 * cos(t * 19), 1.24], cyan, 0.034);
        break;
      case 'dat-va-sinh-quyen':
        for (let i = 0; i < 8; i++)
          box([0, i * 0.4 - 1.55, 0], [2.6, 0.37, 1.4], i % 2 ? 0x906345 : 0x6f4935);
        for (let i = 0; i < 170; i++)
          dot([1.24 * noise(i), 1.5 * noise(i + 9), 0.72], 0.065, i < 170 * u ? cyan : dark);
        break;
      case 'dan-so-va-do-thi':
        for (let i = 0; i < Math.round(y); i++)
          dot([2 * noise(i), noise(i + 5) - 0.5, noise(i + 13)], 0.04, cyan);
        path((t) => [5 * t - 2.5, 0.8 + 4 * t * (1 - t), 0], amber);
        dot([y / 200 - 2.5, 0.8 + ((4 * y) / 1000) * (1 - y / 1000), 0], 0.09, white);
        break;
      case 'bien-doi-khi-hau':
        globe(1.2);
        path((t) => [-2, 1.18 * sin(t * tau), 1.18 * cos(t * tau)], amber, 0.04);
        for (let i = 0; i < 32; i++) {
          const p = lat(Math.asin(noise(i)), i * 2.4, 1);
          line(
            p.map((z) => z * 1.25),
            p.map((z) => z * (1.35 + 0.65 * (1 - x))),
            pink,
            0.026,
          );
        }
        break;
      case 'gio-mua':
        pole(-1, 3, amber);
        pole(1, 0.35 + 2.65 * v, blue);
        ring(0.9, -1.7, cyan);
        break;
      case 'giao-thoa-anh-sang':
        for (const s of [-1, 1]) {
          dot([-2, s * 0.78, 0], 0.13, white);
          path(
            (t) => [-2 + 4 * t, s * 0.78, 0.3 * sin(24 * t + (s > 0 ? a : 0))],
            s > 0 ? cyan : amber,
            0.035,
          );
        }
        for (let i = -24; i <= 24; i++)
          box([2.25, i * 0.075, 0], [0.22, 0.071, 0.14 + 1.2 * cos((a + i * 0.43) / 2) ** 2], cyan);
        break;
      case 'quang-dien-va-photon':
        for (const s of [-1, 1]) box([s * 2, 0, 0], [0.16, 2.7, 1.6], white);
        path((t) => [-1.9 + 2 * t, 0.3 + 1.4 * t, 0.25 * sin((12000 * t) / x)], amber, 0.033);
        if (y > 4 + extra)
          for (let i = 0; i < 22; i++)
            dot([-1.85 + 3.7 * ((phase / tau + i / 22) % 1), noise(i), noise(i + 2) * 0.6], 0.07, cyan);
        break;
      case 'nguyen-tu-bo-quang-pho':
        for (let i = 2; i <= 12; i++)
          line([-2.4, 1.7 - 12 / i ** 2, 0], [0, 1.7 - 12 / i ** 2, 0], i === x ? amber : blue, 0.022);
        line([-1, -1.3, 0], [-1, 1.7 - 12 / x ** 2, 0], amber, 0.04);
        for (let i = 3; i <= 12; i++)
          line(
            [1, -1.5 + (3 * (evaluateLine(i) - 375)) / 282, 0],
            [2.5, -1.5 + (3 * (evaluateLine(i) - 375)) / 282, 0],
            i === x ? white : i === 3 ? pink : blue,
            0.02,
          );
        break;
      case 'luong-tinh-song-hat':
        for (let i = -3; i <= 3; i++) for (let j = -2; j <= 2; j++) ball([0, 0.48 * i, 0.48 * j], 0.13, blue);
        for (let i = -4; i <= 4; i++)
          if (Math.abs(i * y) <= sin(1)) line([0, 0, 0], [2.5 * cos(Math.asin(i * y)), 2.5 * i * y, 0], cyan);
        path((t) => [2.55 * cos(2 * t - 1), 2.55 * sin(2 * t - 1), 0], amber);
        break;
      case 'nguyen-ly-bat-dinh':
        for (const s of [-1, 1])
          path(
            (t) => [
              5 * t - 2.5,
              -1 + 2.6 * Math.exp(-((5 * t - 2.5) ** 2) / (s === 1 ? 2 * x * x : 2 * y * y)),
              s,
            ],
            s === 1 ? cyan : amber,
            0.04,
          );
        break;
      case 'hat-trong-hop':
        for (const s of [-1, 1]) box([s * 2.55, 0, 0], [0.1, 3, 2], dark);
        path((t) => [5 * t - 2.5, sin(pi * x * t), -0.6], cyan, 0.03, 160);
        path((t) => [5 * t - 2.5, 2 * sin(pi * x * t) ** 2 - 1, 0.6], amber, 0.027, 240);
        break;
      case 'obitan-va-bang-tuan-hoan':
        for (let i = 1; i < 1600; i++) {
          const h = noise(i);
          if (Math.abs(noise(i + 17)) > (1 - h * h) ** x) continue;
          const r = 1.6 * Math.cbrt(Math.abs(noise(i + 7)));
          dot(lat(Math.asin(h), i * 2.4, r), 0.038, cyan);
        }
        for (let i = 0; i < y; i++)
          line(
            [2 + (i % 2) * 0.3, -1.5 + Math.floor(i / 2) * 0.29, 0],
            [2 + (i % 2) * 0.3, -1.33 + Math.floor(i / 2) * 0.29, 0],
            i % 2 ? pink : amber,
            0.065,
          );
        break;
      case 'hieu-ung-duong-ham':
        for (let i = -3; i <= 3; i++)
          for (let j = -2; j <= 2; j++) dot([0.58 * i, -1.5, 0.58 * j], 0.25, blue);
        box([0, -0.7 + 2 * u, 0], [0.33, 1, 0.33], white);
        path((t) => [1.4 * Math.exp(-2 * x * t), -1.2 + 2 * u * t, 0], amber, 0.04);
        break;
      case 'dai-nang-luong-va-led':
        // Spectrum ruler spans the full vacuum wavelength range, including UV and IR.
        line([-2.5, -1.82, 0], [2.5, -1.82, 0], white);
        dot([5 * v - 2.5, -1.82, 0], 0.095, amber);
        for (const s of [-1, 1]) box([0, s * (0.35 + 0.92 * u), 0], [3.3, 0.32, 2], s > 0 ? blue : dark);
        path(
          (t) => [2.7 * t, 1.6 * t, 0.22 * sin(12 * x * t)],
          y > 750 ? 0x8c2f39 : y > 620 ? pink : y > 570 ? amber : y > 490 ? 0x56ffa5 : y >= 380 ? cyan : 0x9d7bff,
          0.045,
          128,
        );
        break;
      case 'laze':
        for (const s of [-1, 1]) box([s * 2.5, 0, 0], [0.16, 2.7, 2], white);
        for (const s of [-1, 1])
          path((t) => [4.8 * t - 2.4, s * 0.22 * Math.exp((x * t) / 2), 0], pink, 0.04);
        line([-2.4, 0, 0], [2.4, 0, 0], amber, 0.04);
        break;
      case 'may-tinh-luong-tu':
        for (let i = -3; i <= 3; i++) ring(1.6 * cos((i * pi) / 8), 1.6 * sin((i * pi) / 8), blue);
        for (let i = 0; i < 4; i++) path((t) => lat(t * tau, (i * pi) / 4, 1.6), blue);
        {
          const tip = lat(pi / 2 - a, (extra * pi) / 180, 1.6);
          line([0, 0, 0], tip, amber, 0.045);
          dot(tip, 0.13, white);
        }
        for (const s of [-1, 1]) {
          const h = 2.6 * (s > 0 ? y : 1 - y);
          box([2.25 + s * 0.29, -1.3 + h / 2, 0], [0.46, 0.01 + h, 0.5], s > 0 ? amber : cyan);
        }
        break;
      case 'nguyen-tu-electron':
      case 'bang-tuan-hoan':
        ball([0, 0, 0], 0.14, amber);
        for (let i = 1; i <= 850; i++) {
          const r =
            (-0.17 * Math.log(Math.max(1e-7, Math.abs(noise(i) * noise(i + 1) * noise(i + 2)))) * 4) / x;
          if (r < 2) dot(lat(Math.asin(noise(i + 3)), i * 2.4, r), 0.035, cyan);
        }
        if (id === 'bang-tuan-hoan')
          path((t) => [4 * t - 2, -1.6 + 1.6 * (x * t) ** 2 * Math.exp(2 - 2 * x * t), 1.65], amber);
        else
          for (let i = 1; i <= 6; i++)
            line([1.6, 1 - 2.6 / i ** 2, 0], [2.6, 1 - 2.6 / i ** 2, 0], i === 1 ? amber : cyan);
        break;
      case 'lien-ket-hoa-hoc':
        for (const s of [-1, 1]) {
          sphere([s, 0, 0], [0.96, 1.35, 0.96], s < 0 ? blue : pink);
          dot([s, 0, 1], 0.11, white);
          line([s * 0.5, -1.6, 0], [s * 1.6, -1.6, 0], cyan);
        }
        for (let i = 0; i < x; i++)
          dot([(i % 2 ? 1 : -1) * 0.55, i < 2 ? -0.5 : 0.6, 1.15], 0.12, i < 2 ? cyan : amber);
        break;
      case 'kim-loai-dan-dien-va-chat-tro':
        for (let i = 0; i < 60; i++)
          dot([(i % 5) - 2, (Math.floor(i / 5) % 4) - 1.5, Math.floor(i / 20) - 1], 0.13, blue);
        path(
          (t) => [
            5 * t - 2.5,
            noise(Math.round((t * 30) / Math.sqrt(x))),
            noise(5 + Math.round((t * 30) / Math.sqrt(x))),
          ],
          amber,
          0.025,
          30,
        );
        break;
      case 'chuyen-dong-va-luc':
        for (const s of [-1, 1]) line([-2.6, -1, s * 0.48], [2.6, -1, s * 0.48], white, 0.04);
        box([x ** 3 * 0.55 - 2.2, -0.65, 0], [0.9, 0.62, 1.2], blue);
        line([-2.5, 0.15, 0], [2.5, 1.9, 0], cyan);
        dot([5 * u - 2.5, 0.15 + 1.75 * u, 0], 0.14, amber);
        break;
      case 'nang-luong':
        for (const s of [-1, 1]) {
          const b = (x * pi) / 180,
            rate = s > 0 ? 1 + (b * b) / 16 : 1,
            theta = b * cos(phase / rate);
          path(
            (t) => {
              const angle = b * cos((phase - 0.9 * t) / rate);
              return [s * 1.27 + 2.6 * sin(angle), 1.32 - 2.6 * cos(angle), s * 0.6];
            },
            s > 0 ? amber : cyan,
            0.022,
            20,
          );
          const p = [s * 1.27 + 2.6 * sin(theta), 1.32 - 2.6 * cos(theta), s * 0.6];
          line([s * 1.27, 1.32, s * 0.6], p, white, 0.025);
          ball(p, 0.25, s > 0 ? amber : blue);
        }
        break;
      case 'dong-dien-va-dien-tro':
        for (let i = 0; i < 18; i++)
          path(
            (t) => [i * 0.27 - 2.3, cos(t * 4.8), sin(t * 4.8)],
            new T.Color(blue).lerp(new T.Color(pink), v),
            0.12,
            26,
          );
        for (let i = 0; i < 80; i++)
          dot(
            [5 * ((i / 80 + (phase * x) / 60) % 1) - 2.5, 0.65 * noise(i), 0.65 * noise(i + 1)],
            0.055,
            amber,
          );
        break;
      case 'axit-bazo-muoi':
        for (let i = 0; i < 180; i++)
          dot([1.2 * noise(i), 1.5 * noise(i + 3), noise(i + 7)], 0.09, i / 180 < y / 100 ? amber : cyan);
        for (const s of [-1, 1]) line([s * 1.4, -1.7, 0], [s * 1.4, 1.7, 0], white, 0.05);
        break;
      case 'day-hoat-dong-hoa-hoc':
        for (const s of [-1, 1]) {
          box([1.4 * s, -0.8, 0], [1.6, 1.5, 1.5], s < 0 ? blue : 0x337e94);
          box([1.4 * s, 0.45, 0], [0.36, 2, 1], s < 0 ? white : 0xeb9150);
          line([s * 0.65, s * v, 0.9], [s * 2.2, s * v, 0.9], amber, 0.035);
        }
        line([-1.4, 1.45, 0], [1.4, 1.45, 0], cyan);
        break;
      case 'anh-sang-khuc-xa':
        axis(0, white);
        line([-2 * sin(a), 2 * cos(a), 0], [0, 0, 0], amber, 0.04);
        if (1.5 * sin(a) <= 1) {
          const b = Math.asin(1.5 * sin(a));
          line([0, 0, 0], [2 * sin(b), -2 * cos(b), 0], cyan, 0.04);
          for (let i = 1; i < 6; i++)
            line(
              [0.36 * i * sin(b) - 0.5 * cos(b), -0.36 * i * cos(b) - 0.5 * sin(b), 0],
              [0.36 * i * sin(b) + 0.5 * cos(b), -0.36 * i * cos(b) + 0.5 * sin(b), 0],
              blue,
            );
        } else {
          line([0, 0, 0], [2 * sin(a), 2 * cos(a), 0], amber, 0.04);
          for (let i = 1; i < 26; i++)
            line([-2, -i * 0.05, 0], [2, -i * 0.05, 0], cyan, 0.035 * Math.exp(-i * 0.15));
        }
        break;
      case 'dien-tu':
        path(
          (t) => [1.55 * cos(t * tau), 1.55 * sin(t * tau) * cos(a), 1.55 * sin(t * tau) * sin(a)],
          amber,
          0.07,
        );
        for (let i = -7; i <= 7; i++) {
          const d = Math.sqrt(2.4 - (i * 0.2) ** 2);
          line([i * 0.2, -d * cos(a), -d * sin(a)], [i * 0.2, d * cos(a), d * sin(a)], blue);
          line([i * 0.2, 0, -2], [i * 0.2, 0, 2], cyan);
        }
        break;
      case 'te-bao':
        for (let i = 1; i < 500; i++) {
          const g = (j) => Math.sqrt(-2 * Math.log(Math.max(0.0001, Math.abs(noise(j))))) * cos(j * 3.49);
          dot(
            [g(i), g(i + 761), g(i + 1351)].map((n) => n * Math.sqrt(x) * 0.25),
            0.039,
            cyan,
          );
        }
        for (let i = 0; i < 6; i++) path((t) => lat(t * tau, (i * pi) / 6, Math.sqrt(3 * x) * 0.25), amber);
        break;
      case 'adn-di-truyen':
        for (let i = 0; i < 20; i++)
          for (let j = 0; j < 20; j++) {
            const n = Number(i < 20 * x) + Number(j < 20 * x);
            box(
              [(i - 9.5) * 0.18, n * 0.22 - 0.7, (j - 9.5) * 0.18],
              [0.17, 0.3 + n * 0.44, 0.17],
              [blue, cyan, amber][n],
            );
          }
        break;
      case 'chat-ban-dan-va-chip':
        for (let i = 0; i < 75; i++) {
          const p = [(i % 5) - 2, (Math.floor(i / 5) % 3) - 1, Math.floor(i / 15) - 2];
          dot(p, 0.13, white);
          if (i % 5) line(p, [p[0] - 1, p[1], p[2]], blue);
          if (i % 3 === 0 && (extra === 0 || (extra === 1) === i / 75 < x))
            dot([p[0] + 0.28, p[1] + 0.29, p[2]], 0.11, i / 75 < x ? cyan : pink);
        }
        break;
      case 'cay-khung-nho-nhat':
      case 'duong-di-ngan-nhat-voi-trong-so-khong-am': {
        const tree = id === 'cay-khung-nho-nhat';
        const via = tree ? x <= 7 : x + 2 <= 7;
        const left = [-2,-1,0], top = [0,1.6,0], right = [2,-1,0];
        line(left,top,tree || via ? amber : blue,.06);
        line(top,right,via ? amber : blue,.06);
        line(left,right,via ? blue : amber,.06);
        for (const p of [left,top,right]) ball(p,.18,cyan);
        break;
      }
      case 'bac-dinh-va-dinh-ly-bat-tay':
      case 'lien-thong-va-duong-di-euler': {
        const points = Array.from({length:x}, (_,i) => [2*cos(tau*i/x), 0, 2*sin(tau*i/x)]);
        points.forEach((p,i) => {
          ball(p,.15,i ? cyan : amber);
          for(let j=0;j<i;j++) if(id.startsWith('bac-') || j===i-1) line(p,points[j]);
        });
        break;
      }
      case 'dong-du-va-so-hoc-dong-ho':
        ring(2,0,cyan);
        for(let i=0;i<24;i++) ball([2*sin(i*tau/24),0,-2*cos(i*tau/24)],.08,i===y ? amber : cyan);
        line([0,0,0],[2*sin(y*tau/24),0,-2*cos(y*tau/24)],amber,.06);
        break;
      case 'ellipse-va-tieu-diem': {
        path(t=>[2.5*cos(t*tau),1.5*sin(t*tau),0],cyan);
        const p=[x/2,y/2,0];
        for(const f of [-2,2]) {
          ball([f,0,0],.1,white);
          line([f,0,0],p,pink);
        }
        ball(p,.14,amber);
        break;
      }
      case 'khoang-cach-giua-hai-duong-cheo-nhau':
        line([-2,0,0],[2,0,0],cyan,.14);
        line([0,x*.45,-2],[0,x*.45,2],pink,.14);
        line([0,0,0],[0,x*.45,0],amber,.05);
        ball([0,x*.45,0],.16,amber);
        break;
      case 'giai-phuong-trinh-bang-bat-dang-thuc': {
        const h=Math.sqrt(x+1), k=Math.sqrt(5-x);
        box([-.95,h/2-1.6,0],[1.5,h,1.5],cyan);
        box([.95,k/2-1.6,0],[1.5,k,1.5],amber);
        axis(Math.sqrt(3)-1.6,white);
        break;
      }
      default: {
        if (!plot) throw Error('Unknown experiment ' + id);
        if (plot.draw) {
          plot.draw({ box, ball, dot, line, path, ring, bars, cyan, amber, pink, white, blue, dark }, { x, y, u, v });
          break;
        }
        const {values,low,high,discrete}=plot;
        const n=values.length-1;
        const height=z=>3*(z-low)/(high-low || 1);
        axis(-1.5,blue);
        values.forEach((z,i)=>{
          const h=height(z), left=5*i/n-2.5;
          if(discrete) box([left,h/2-1.5,0],[3/n,h+.02,.32],Math.round(u*n)===i ? amber : cyan);
          else if(i) line([left-5/n,height(values[i-1])-1.5,0],[left,h-1.5,0],cyan,.028);
        });
        line([5*u-2.5,-1.5,0],[5*u-2.5,3*v-1.5,0],amber);
        ball([5*u-2.5,3*v-1.5,0],.13,amber);
      }
    }
    for (const mesh of batches) {
      if (mesh.count > mesh.instanceMatrix.count) throw Error('Instance capacity exceeded');
      for (const attr of [mesh.instanceMatrix, mesh.instanceColor]) {
        if (!attr) continue;
        attr.clearUpdateRanges();
        if (mesh.count) attr.addUpdateRange(0, mesh.count * attr.itemSize);
      }
      mesh.instanceMatrix.needsUpdate = true;
      if (mesh.instanceColor) mesh.instanceColor.needsUpdate = true;
    }
  }
  return draw;
}
function evaluateLine(n) {
  return 1240 / (13.6 * (0.25 - 1 / n ** 2));
}
