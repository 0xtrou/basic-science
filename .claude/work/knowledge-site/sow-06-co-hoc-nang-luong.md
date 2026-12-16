# SOW-06: cơ học & năng lượng (Bài 5 chuyển động và lực, Bài 6 năng lượng và sự chuyển hóa)

Read first: `plan.md` sections 3, 6 to 8 and 10, and the reference lesson from SOW-03. Depends on: SOW-01, 02, 03. Parallel-safe: yes.

## Create / edit
- Edit `Knowledge/Data/Lessons/ChuyenDongVaLuc.lean`, `Knowledge/Data/Lessons/NangLuong.lean`.
- Create `web/static/assets/scenes/chuyen-dong-va-luc.js`, `web/static/assets/scenes/nang-luong.js`.

## Do not touch
Everything else. Rules: plan.md 3.1 (general public, plain words, explain each term at first use, vi then en, only the facts below, `{q:}` for numbers, no model names). Physics scenes may use the formulas below as code constants (`G = 9.8`); say in the caption that the picture is an illustration.

---
## Lesson A: `chuyen-dong-va-luc` (Bài 5)

Concepts `chuyen-dong` (sources Lý 8), `luc` (Lý 8, Lý 10).

### Facts
| id | concept | sources | vi | en | quantity |
|---|---|---|---|---|---|
| cd-van-toc | chuyen-dong | Lý 8 | Vận tốc cho biết vật chuyển động nhanh hay chậm: v = s / t (quãng đường chia cho thời gian). | Speed tells how fast something moves: v = s / t (distance divided by time). | none |
| cd-doi-don-vi | chuyen-dong | Lý 8 | Đổi đơn vị: 1 m/s bằng 3,6 km/h. | Unit conversion: 1 m/s equals 3.6 km/h. | ⟨36, -1, "km/h"⟩ |
| luc-tac-dung | luc | Lý 8 | Lực có thể làm vật biến dạng hoặc làm thay đổi vận tốc (nhanh lên, chậm lại, đổi hướng). | A force can deform an object or change its velocity (speed up, slow down, turn). | none |
| luc-quan-tinh | luc | Lý 8 | Khi không có lực tác dụng (hoặc các lực cân bằng), vật đứng yên vẫn đứng yên, vật đang chuyển động cứ chuyển động thẳng đều: đó là quán tính. | With no force (or balanced forces) a resting object stays at rest and a moving one keeps moving in a straight line at constant speed: this is inertia. | none |
| luc-newton2 | luc | Lý 10 | Gia tốc của vật tỉ lệ thuận với lực tác dụng và tỉ lệ nghịch với khối lượng: a = F / m. | An object's acceleration is proportional to the force and inversely proportional to its mass: a = F / m. | none |
| luc-niuton | luc | Lý 10 | 1 niutơn (N) là lực làm một vật khối lượng 1 kg thu gia tốc 1 m/s². | One newton (N) is the force that gives a 1 kg object an acceleration of 1 m/s². | none |
| luc-g | luc | Lý 10 | Gia tốc rơi tự do ở gần mặt đất là g ≈ 9,8 m/s² (ở THCS hay làm tròn 10). | Near the ground, free-fall acceleration is g ≈ 9.8 m/s² (often rounded to 10 in school). | ⟨98, -1, "m/s²"⟩ |
| luc-roi-tu-do | luc | Lý 10 | Khi bỏ qua sức cản của không khí, mọi vật rơi tự do với cùng gia tốc g, nặng hay nhẹ đều như nhau. | Ignoring air resistance, every freely falling object has the same acceleration g, heavy or light. | none |
| luc-trong-luong | luc | Lý 8 | Khối lượng đo bằng kg; trọng lượng là lực hút của Trái Đất, đo bằng N, và P = m·g. | Mass is measured in kg; weight is the pull of the Earth, measured in N, and P = m·g. | none |
| luc-ma-sat | luc | Lý 10 | Lực ma sát cản chuyển động giữa hai bề mặt tiếp xúc; trên mặt phẳng ngang ma sát trượt có độ lớn F = μ·m·g (μ là hệ số ma sát). | Friction resists motion between touching surfaces; on a horizontal surface sliding friction is F = μ·m·g (μ is the friction coefficient). | none |

### Scene concept
No dataset (`data := []`). A cart on a horizontal track, pushed by a force.
- Track: long thin box (length 10, x from -5 to 5) with tick marks every 1 unit (thin boxes). Cart: box 1.2 x 0.6 x 0.8 whose size grows slightly with mass (`scale = 0.8 + 0.06 * m`), colour `palette.accent`; two small wheels (cylinders).
- Controls: `ui.slider` `force-label` (0 to 20, step 1, value 10, unit ` N`); `ui.slider` `mass-label` (1 to 10, step 1, value 2, unit ` kg`); `ui.buttons` `fric-label` options `none` (`fric-none`), `some` (`fric-some`, μ = 0.2), default `none`; readouts (live: true) `ro-net`, `ro-acc`; readouts (live: false) `ro-v`, `ro-x`.
- Physics (pure function of t): `fr = (mode === 'some') ? 0.2 * m * 9.8 : 0`; `net = max(F - fr, 0)` (if `F <= fr` the cart stays still: static friction); `a = net / m`. The animation repeats every 4 s: `tau = t % 4`; `v = a * tau`; `x = 0.5 * a * tau²`, drawn wrapped into the 10-unit track (`((x % 10) + 10) % 10 - 5`).
- Arrows (`ArrowHelper`) above the cart: force arrow in `palette.good` (length `0.12 * F`, to +x), friction arrow in `palette.bad` (length `0.12 * fr`, to -x, drawn only if `fr > 0`), velocity arrow in `palette.warn` (length `0.25 * v`, clamp to 4). Labels `lbl-force`, `lbl-friction`, `lbl-velocity` follow the arrows' tips (invisible Object3Ds moved in `update`).
- Readout texts: `ro-net` = `fmt-n` with `{v}` = net force (1 decimal, use `toFixed(1)` then replace `.` by `,` when `ctx.lang === 'vi'`); `ro-acc` = `fmt-ms2` `{v}`; `ro-v` = `fmt-ms` `{v}`; `ro-x` = `fmt-m` `{v}`. When `F <= fr` and `F > 0`, `ro-net` shows `fmt-static` instead.
- Camera (0, 2.5, 9) looking at (0, 0.3, 0); `ctx.orbit({ minPolarAngle: 0.6, maxPolarAngle: 1.5 })`.

### Scene labels
`force-label` Lực kéo F / Pulling force F; `mass-label` Khối lượng m / Mass m; `fric-label` Ma sát / Friction; `fric-none` Không có / None; `fric-some` Có (μ = 0,2) / Yes (μ = 0.2); `ro-net` Lực ròng / Net force; `ro-acc` Gia tốc a / Acceleration a; `ro-v` Vận tốc v (đang chạy) / Speed v (live); `ro-x` Vị trí / Position; `fmt-n` {v} N / {v} N; `fmt-ms2` {v} m/s² / {v} m/s²; `fmt-ms` {v} m/s / {v} m/s; `fmt-m` {v} m / {v} m; `fmt-static` Lực kéo chưa thắng ma sát: xe đứng yên / The pull does not beat friction: the cart stays still; `lbl-force` lực kéo / pull; `lbl-friction` ma sát / friction; `lbl-velocity` vận tốc / velocity.

### Prose outline
- `lead`: "Vì sao xe đẩy nhẹ thì chạy nhanh dần, còn xe đầy hàng thì ì ạch? Câu trả lời nằm trong một công thức rất gọn: a = F / m."
- `core` (4): vận tốc = quãng đường / thời gian; lực làm thay đổi vận tốc (không phải giữ cho vật chuyển động); a = F / m; ma sát là lực cản làm vật chậm lại.
- `sections`: "Vận tốc" (cite `{q:cd-doi-don-vi}`); "Lực làm gì?" (`luc-tac-dung`, `luc-quan-tinh`); "a = F / m" (`luc-newton2`, `luc-niuton`); "Ma sát và rơi tự do" (`luc-ma-sat`, cite `{q:luc-g}`, `luc-roi-tu-do`, `luc-trong-luong`).
- `confusions` (3): cần lực để duy trì chuyển động (sai: lực làm *thay đổi* vận tốc; ma sát mới làm vật dừng); vật nặng rơi nhanh hơn vật nhẹ (bỏ qua không khí thì như nhau); khối lượng (kg) khác trọng lượng (N).
- `selfCheck` (3): lực 10 N tác dụng lên xe 2 kg, bỏ qua ma sát: gia tốc? (5 m/s²), sau 3 s kể từ lúc đứng yên vận tốc? (15 m/s); nếu ngừng đẩy mà không có ma sát thì xe làm gì? (chuyển động thẳng đều); 36 km/h bằng bao nhiêu m/s? (10 m/s).

---
## Lesson B: `nang-luong` (Bài 6)

Concepts `nang-luong` (Lý 8, Lý 10), `bao-toan-nang-luong` (Lý 8, Lý 10).

### Facts
| id | concept | sources | vi | en | quantity |
|---|---|---|---|---|---|
| nl-dong-nang | nang-luong | Lý 8, Lý 10 | Vật đang chuyển động có động năng: Wđ = ½·m·v². | A moving object has kinetic energy: K = ½·m·v². | none |
| nl-the-nang | nang-luong | Lý 8, Lý 10 | Vật ở trên cao có thế năng trọng trường: Wt = m·g·h (h là độ cao so với mốc chọn). | An object up high has gravitational potential energy: U = m·g·h (h is the height above a chosen level). | none |
| nl-co-nang | nang-luong | Lý 8 | Cơ năng là tổng của động năng và thế năng. | Mechanical energy is kinetic plus potential energy. | none |
| nl-don-vi | nang-luong | Lý 8 | Năng lượng được đo bằng jun (J). | Energy is measured in joules (J). | none |
| nl-bao-toan | bao-toan-nang-luong | Lý 8 | Năng lượng không tự sinh ra và không tự mất đi; nó chỉ chuyển từ dạng này sang dạng khác hoặc từ vật này sang vật khác. | Energy is neither created nor destroyed; it only changes form or moves from one object to another. | none |
| nl-ma-sat | bao-toan-nang-luong | Lý 8 | Khi có ma sát hay sức cản, một phần cơ năng biến thành nhiệt: cơ năng giảm nhưng tổng năng lượng không đổi. | With friction or drag, part of the mechanical energy turns into heat: it falls, but the total energy stays the same. | none |
| nl-vi-du | nang-luong | Lý 10 | Vật 2 kg ở độ cao 5 m (lấy g = 10 m/s²) có thế năng 100 J; rơi xuống chạm đất không ma sát thì có động năng 100 J và vận tốc 10 m/s. | A 2 kg object 5 m up (taking g = 10 m/s²) has 100 J of potential energy; falling to the ground without friction it has 100 J of kinetic energy and a speed of 10 m/s. | ⟨100, 0, "J"⟩ |
| nl-dien-nang | bao-toan-nang-luong | Lý 9 | Điện năng dùng = công suất × thời gian; 1 kWh là điện năng của thiết bị công suất 1 kW chạy trong 1 giờ. | Electrical energy used = power × time; 1 kWh is what a 1 kW device uses in one hour. | none |
| nl-kwh-jun | bao-toan-nang-luong | Lý 9 | 1 kWh bằng 3,6 triệu jun. | 1 kWh equals 3.6 million joules. | ⟨36, 5, "J"⟩ |

### Scene concept
No dataset. A pendulum with three energy bars.
- Pivot at (0, 2.6, 0); string length L = 3; bob sphere r 0.3 (`palette.warn`); string as a thin line/cylinder; a faint arc (Line) showing the swing path. `m = 1 kg`, `G = 9.8`.
- Controls: `ui.slider` `amp-label` (15 to 80, step 5, value 60, unit `°`); `ui.buttons` `fric-label` options `none` (`fric-none`), `some` (`fric-some`), default `none`; live: false readouts `ro-wt`, `ro-wd`, `ro-heat`.
- Pure function of t with a 12 s cycle: `tau = t % 12`; `gamma = (mode === 'some') ? 0.25 : 0`; amplitude `A(tau) = amp * exp(-gamma * tau)` (radians); `theta = A(tau) * cos(omega * tau)` with `omega = sqrt(G / L)` (illustrative small-angle motion, say so in the caption); height above the lowest point `h = L * (1 - cos(theta))`; `E0 = m*G*L*(1 - cos(amp))`; `E = m*G*L*(1 - cos(A(tau)))` (mechanical energy remaining); `Wt = m*G*h`; `Wd = max(E - Wt, 0)`; `heat = E0 - E`.
- Bars: three vertical boxes at x = 4, 4.8, 5.6 on the right: Wt `palette.electron`, Wd `palette.good`, heat `palette.bad`; height `3.2 * value / E0` (min 0.02); labels `lbl-wt`, `lbl-wd`, `lbl-heat` under them. Camera (1.2, 1.2, 11).
- Readouts: value in J with one decimal (`fmt-j`).

### Scene labels
`amp-label` Góc lệch ban đầu / Starting angle; `fric-label` Ma sát và sức cản / Friction and drag; `fric-none` Không có / None; `fric-some` Có / Yes; `ro-wt` Thế năng / Potential energy; `ro-wd` Động năng / Kinetic energy; `ro-heat` Nhiệt (năng lượng "thất thoát") / Heat (energy "lost" as warmth); `fmt-j` {v} J / {v} J; `lbl-wt` thế năng / potential; `lbl-wd` động năng / kinetic; `lbl-heat` nhiệt / heat.

### Prose outline
- `lead`: "Quả bóng rơi, con lắc đung đưa, bóng đèn sáng: ở đâu cũng có năng lượng đổi từ dạng này sang dạng khác. Điều kỳ diệu là tổng của chúng không đổi."
- `core` (4): động năng và thế năng; cơ năng = động năng + thế năng; năng lượng không mất đi, chỉ đổi dạng; ma sát biến một phần cơ năng thành nhiệt.
- `sections`: "Động năng và thế năng" (`nl-dong-nang`, `nl-the-nang`, `nl-don-vi`); "Ví dụ: vật rơi" (cite `{q:nl-vi-du}`); "Bảo toàn năng lượng" (`nl-bao-toan`, `nl-ma-sat`); "Năng lượng trong hóa đơn tiền điện" (`nl-dien-nang`, cite `{q:nl-kwh-jun}`).
- `confusions` (3): năng lượng "mất đi" thật ra biến thành nhiệt; năng lượng khác lực (link `[Bài 5](lesson:chuyen-dong-va-luc)`); kWh là đơn vị năng lượng, không phải công suất.
- `selfCheck` (3): vật 2 kg ở độ cao 5 m (g = 10) có thế năng bao nhiêu? (100 J); khi nó chạm đất không ma sát, vận tốc? (10 m/s, vì ½·2·v² = 100); bóng đèn 100 W bật 10 giờ dùng bao nhiêu kWh? (1 kWh).

## Acceptance
```
cd /home/user/knowledge-solo-engineer && export PATH="$HOME/.elan/bin:$PATH"
lake build 2>&1 | tail -1 && lake exe export && node scripts/render.mjs && node scripts/check.mjs --only chuyen-dong-va-luc,nang-luong
# expect last line: CHECK PASSED (6 pages)
grep -c "9,8" dist/bai/chuyen-dong-va-luc/index.html; grep -c "9.8" dist/en/lesson/chuyen-dong-va-luc/index.html
# expect: at least 1 each
grep -c "3,6 × 10⁶" dist/bai/nang-luong/index.html
# expect: at least 1
```
