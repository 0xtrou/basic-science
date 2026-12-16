# SOW-08: axit-bazơ & quang học (Bài 8 axit, bazơ và muối, Bài 10 ánh sáng và sự khúc xạ)

Read first: `plan.md` sections 3, 6 to 8 and 10, and the reference lesson from SOW-03. Depends on: SOW-01, 02, 03. Parallel-safe: yes.

## Create / edit
- Edit `Knowledge/Data/Lessons/AxitBazoMuoi.lean`, `Knowledge/Data/Lessons/AnhSangKhucXa.lean`.
- Create `web/static/assets/scenes/axit-bazo-muoi.js`, `web/static/assets/scenes/anh-sang-khuc-xa.js`.

## Do not touch
Everything else. Rules: plan.md 3.1 (general public, plain words, explain each term at first use, vi then en, only the facts below, `{q:}` for numbers, no model names). Scenes are illustrations; say so in captions.

---
## Lesson A: `axit-bazo-muoi` (Bài 8)

Concepts `axit-bazo` (Hóa 8, 9), `muoi` (Hóa 8, 9), `thang-ph` (Hóa 9, Hóa 11).

### Facts
| id | concept | sources | vi | en | quantity |
|---|---|---|---|---|---|
| ab-axit | axit-bazo | Hóa 8, 9 | Axit là chất khi tan trong nước phân li ra ion H⁺ (ví dụ HCl, H₂SO₄); dung dịch axit làm quỳ tím hóa đỏ. | An acid releases H⁺ ions when dissolved in water (for example HCl, H₂SO₄); an acid solution turns litmus paper red. | none |
| ab-bazo | axit-bazo | Hóa 8, 9 | Bazơ tan trong nước (kiềm) phân li ra ion OH⁻ (ví dụ NaOH, KOH); dung dịch kiềm làm quỳ tím hóa xanh. | A soluble base (alkali) releases OH⁻ ions in water (for example NaOH, KOH); an alkaline solution turns litmus paper blue. | none |
| ab-trung-hoa | axit-bazo | Hóa 8, 9 | Phản ứng trung hòa: H⁺ + OH⁻ → H₂O. Ví dụ: HCl + NaOH → NaCl + H₂O. | Neutralisation: H⁺ + OH⁻ → H₂O. Example: HCl + NaOH → NaCl + H₂O. | none |
| ab-muoi | muoi | Hóa 8, 9 | Muối gồm ion kim loại (hoặc NH₄⁺) kết hợp với gốc axit, ví dụ NaCl, CuSO₄. | A salt is a metal ion (or NH₄⁺) joined to an acid radical, for example NaCl or CuSO₄. | none |
| ab-nacl-trung-tinh | muoi | Hóa 9 | Dung dịch muối ăn (NaCl) gần trung tính, không làm đổi màu quỳ tím. | A table-salt (NaCl) solution is nearly neutral and does not change the colour of litmus paper. | none |
| ab-ph | thang-ph | Hóa 9, 11 | Thang pH chạy từ 0 đến 14: pH nhỏ hơn 7 là axit, bằng 7 là trung tính, lớn hơn 7 là bazơ. | The pH scale runs from 0 to 14: below 7 is acidic, 7 is neutral, above 7 is basic. | none |
| ab-ph-trung-tinh | thang-ph | Hóa 11 | Nước tinh khiết ở 25 °C có pH bằng 7. | Pure water at 25 °C has a pH of 7. | ⟨7, 0, ""⟩ |
| ab-ph-log | thang-ph | Hóa 11 | Mỗi bậc pH ứng với nồng độ H⁺ chênh nhau 10 lần: dung dịch pH 3 có nhiều H⁺ gấp 10 lần dung dịch pH 4. | Each pH step means a tenfold difference in H⁺ concentration: a pH 3 solution has ten times more H⁺ than pH 4. | none |
| ab-nuoc | thang-ph | Hóa 11 | Trong nước tinh khiết có H⁺ và OH⁻ với lượng bằng nhau, nên nước trung tính. | Pure water contains equal amounts of H⁺ and OH⁻, which is why it is neutral. | none |

### Scene concept
No dataset. A beaker of water; the user adds HCl (acid) and NaOH (base) "drops".
- Beaker: open wire cylinder (r 1.8, height 3) with a translucent liquid cylinder. Particles (all `InstancedMesh`, r 0.09, Lissajous wandering around fixed random homes inside the liquid; positions pure functions of t): H⁺ (`palette.bad`), OH⁻ (`palette.electron`), water molecules formed (r 0.07, `palette.silver`), Na⁺ (`palette.cation`, r 0.07) and Cl⁻ (`palette.anion`, r 0.07).
- Controls: `ui.slider` `acid-label` (0 to 10, value 0), `ui.slider` `base-label` (0 to 10, value 0); readouts (live) `ro-ph`, `ro-litmus`, `ro-note`.
- State `a` (HCl drops), `b` (NaOH drops); each drop = 6 particles. Counts: `Hfree = 6 * max(a - b, 0)`, `OHfree = 6 * max(b - a, 0)`, `water = 6 * min(a, b)`, `Na = 6 * b`, `Cl = 6 * a` (visible instances are the first N of each pool of 60).
- pH shown (illustrative, linear): `pH = 7 - 7 * (a - b) / 10` clamped to [0, 14]; the caption and the note say that real pH is logarithmic (fact `ab-ph-log`).
- Litmus strip: a small box next to the beaker, colour lerp red (`palette.bad`) at pH 0, purple (`0x7c3aed`) at 7, blue (`palette.electron`) at 14; `ro-litmus` text `litmus-red`, `litmus-purple` or `litmus-blue`.
- `ro-note` text: `a > b` `note-acid`; `a < b` `note-base`; `a == b && a > 0` `note-neutral`; both 0 `note-water`.
- Camera (0, 1.2, 9); `ctx.orbit()`. Three static legend labels above the beaker (`lbl-h`, `lbl-oh`, `lbl-water`).

### Scene labels
`acid-label` Giọt axit HCl cho vào / Drops of HCl (acid) added; `base-label` Giọt bazơ NaOH cho vào / Drops of NaOH (base) added; `ro-ph` pH (minh họa) / pH (illustrative); `ro-litmus` Giấy quỳ tím / Litmus paper; `ro-note` Nhận xét / Note; `litmus-red` đỏ / red; `litmus-purple` tím / purple; `litmus-blue` xanh / blue;
`note-water` Nước tinh khiết: H⁺ và OH⁻ bằng nhau, trung tính. / Pure water: equal H⁺ and OH⁻, neutral.;
`note-acid` Dư H⁺ nên dung dịch có tính axit. / Extra H⁺ makes the solution acidic.;
`note-base` Dư OH⁻ nên dung dịch có tính bazơ. / Extra OH⁻ makes the solution basic.;
`note-neutral` H⁺ và OH⁻ kết hợp hết thành nước: trung hòa. Còn lại Na⁺ và Cl⁻ (nước muối). / All H⁺ and OH⁻ have joined into water: neutralised. Na⁺ and Cl⁻ (salt water) remain.;
`lbl-h` H⁺ / H⁺; `lbl-oh` OH⁻ / OH⁻; `lbl-water` nước H₂O tạo thành / water H₂O formed.

### Prose outline
- `lead`: "Chanh chua, xà phòng nhờn, nước muối mặn: đằng sau là ba nhóm chất quen thuộc: axit, bazơ và muối."
- `core` (4): axit cho H⁺, bazơ (kiềm) cho OH⁻; H⁺ + OH⁻ → H₂O là trung hòa; muối = ion kim loại + gốc axit; thang pH từ 0 đến 14, 7 là trung tính.
- `sections`: "Axit và quỳ tím"; "Bazơ (kiềm)"; "Trung hòa: khi axit gặp bazơ" (`ab-trung-hoa`); "Muối là gì?" (`ab-muoi`, `ab-nacl-trung-tinh`; link `[Bài 3](lesson:lien-ket-hoa-hoc)`); "Thang pH" (`ab-ph`, cite `{q:ab-ph-trung-tinh}`, `ab-ph-log`, `ab-nuoc`).
- `confusions` (3): pH 7 không có nghĩa là "không có ion" (nước tinh khiết có H⁺ và OH⁻ bằng nhau); axit không phải lúc nào cũng nguy hiểm (chanh, giấm là axit yếu), nhưng axit đậm đặc thì cần cẩn thận; trung hòa không làm các chất "biến mất": chúng tạo nước và muối.
- `selfCheck` (3): HCl + NaOH cho ra gì? (NaCl + H₂O); dung dịch pH 3 chua hơn pH 4 bao nhiêu lần về lượng H⁺? (10 lần); quỳ tím nhúng vào nước muối ăn đổi màu không? (không, gần trung tính).

---
## Lesson B: `anh-sang-khuc-xa` (Bài 10)

Concepts `khuc-xa` (Lý 9, Lý 11), `phan-xa-toan-phan` (Lý 11). The refractive-index facts `n-khong-khi`, `n-nuoc`, `n-thuy-tinh`, `n-kim-cuong` already exist (generated): cite them as `{q:n-nuoc}` etc.

### Facts
| id | concept | sources | vi | en | quantity |
|---|---|---|---|---|---|
| kx-thang | khuc-xa | Lý 7 | Trong một môi trường trong suốt và đồng tính, ánh sáng truyền theo đường thẳng. | In a transparent, uniform medium light travels in straight lines. | none |
| kx-phan-xa | khuc-xa | Lý 7 | Định luật phản xạ: góc phản xạ bằng góc tới; tia tới, tia phản xạ và pháp tuyến nằm trong cùng một mặt phẳng. | Law of reflection: the angle of reflection equals the angle of incidence; the incident ray, reflected ray and normal lie in one plane. | none |
| kx-khuc-xa | khuc-xa | Lý 9 | Khúc xạ: tia sáng bị gãy khúc tại mặt phân cách giữa hai môi trường trong suốt khác nhau. Các góc được đo từ pháp tuyến, tức đường vuông góc với mặt phân cách. | Refraction: a light ray bends at the boundary between two different transparent media. Angles are measured from the normal, the line perpendicular to the boundary. | none |
| kx-lai-gan | khuc-xa | Lý 9 | Khi đi từ không khí sang nước hay thủy tinh, tia khúc xạ lệch lại gần pháp tuyến: góc khúc xạ nhỏ hơn góc tới. | Going from air into water or glass, the refracted ray bends toward the normal: the refraction angle is smaller than the incidence angle. | none |
| kx-chiet-suat | khuc-xa | Lý 11 | Chiết suất n cho biết ánh sáng truyền trong môi trường đó chậm hơn trong chân không bao nhiêu lần; chiết suất càng lớn thì tia sáng càng bị bẻ nhiều. | The refractive index n says how many times slower light travels in that medium than in a vacuum; the larger n is, the more a ray is bent. | none |
| kx-snell | khuc-xa | Lý 11 | Định luật khúc xạ: n₁·sin i = n₂·sin r. | Law of refraction: n₁·sin i = n₂·sin r. | none |
| kx-vi-du | khuc-xa | Lý 11 | Tia sáng từ không khí tới mặt nước với góc tới 30° có góc khúc xạ khoảng 22°. | A ray from air hitting water at 30° is refracted at about 22°. | ⟨22, 0, "°"⟩ |
| kx-dua-gay | khuc-xa | Lý 9 | Chiếc đũa nhúng trong nước trông như bị gãy vì ánh sáng từ phần đũa trong nước bị khúc xạ khi ra không khí. | A chopstick dipped in water looks broken because light from its underwater part is refracted as it leaves the water. | none |
| pxtp-dieu-kien | phan-xa-toan-phan | Lý 11 | Phản xạ toàn phần xảy ra khi ánh sáng đi từ môi trường chiết quang hơn sang môi trường chiết quang kém hơn và góc tới lớn hơn góc giới hạn; khi đó toàn bộ ánh sáng bị phản xạ. | Total internal reflection happens when light goes from a denser to a rarer medium at an angle larger than the critical angle; then all the light is reflected. | none |
| pxtp-goc-gioi-han | phan-xa-toan-phan | Lý 11 | Từ nước ra không khí, góc giới hạn khoảng 49°. | From water into air the critical angle is about 49°. | ⟨49, 0, "°"⟩ |
| pxtp-ung-dung | phan-xa-toan-phan | Lý 11 | Cáp quang truyền tín hiệu ánh sáng nhờ phản xạ toàn phần nhiều lần bên trong sợi thủy tinh. | Optical fibres carry light signals by total internal reflection again and again inside a glass strand. | none |

### Scene concept
`scene.data := ["media"]`. A boundary line with a laser ray.
- Boundary plane y = 0 (thin box, width 10). Upper half-space is always air (`media` entry `khong-khi`). Lower half-space is the chosen medium (water, glass or diamond from `ctx.data.media`, with a translucent box: water `0x2563eb` opacity .35, glass `0x93c5fd` .35, diamond `0xe5e7eb` .35). Normal = dashed vertical line through O = origin.
- Controls: `ui.buttons` `med-label` options = the `media` entries except air (`ctx.tx(name)`), default `nuoc`; `ui.buttons` `dir-label` options `in` (`dir-in`: light goes from air into the medium) and `out` (`dir-out`: from the medium into air), default `in`; `ui.slider` `angle-label` (0 to 85, step 1, value 30, unit `°`); readouts `ro-i`, `ro-r`, `ro-note` (live).
- Physics: `n1, n2` = (air, medium) for `in`, (medium, air) for `out`, taken from `media[i].n.value`; `s = n1 * sin(i) / n2`; if `s > 1` total internal reflection (no refracted ray), else `r = asin(s)`. Side sign `s1 = +1` for `in`, `-1` for `out`. Incident ray points: `O + 4 * (-sin i, s1 * cos i)` to `O` (colour `palette.good`); reflected ray `O` to `O + 4 * (sin i, s1 * cos i)` (`palette.warn`, opacity .6, full opacity in TIR); refracted ray `O` to `O + 4 * (sin r, -s1 * cos r)` (`palette.bad`). Use thin cylinders or `Line` with `linewidth` irrelevant (use cylinders r 0.03).
- Labels at ray ends: `lbl-incident`, `lbl-reflected`, `lbl-refracted` (hide the last in TIR: call `remove()` and re-add when it returns), `lbl-normal`.
- Readouts: `ro-i` `fmt-deg` `{v}` (incident angle); `ro-r` = refraction angle `fmt-deg` or `tir-text`; `ro-note` = `note-in-lean` (in), `note-out-lean` (out, no TIR) or `note-tir`.
- Camera (0, 0, 9).

### Scene labels
`med-label` Môi trường / Medium; `dir-label` Hướng đi của tia sáng / Light direction; `dir-in` Từ không khí vào môi trường / From air into the medium; `dir-out` Từ môi trường ra không khí / From the medium into air; `angle-label` Góc tới / Angle of incidence; `ro-i` Góc tới / Angle of incidence; `ro-r` Góc khúc xạ / Angle of refraction; `ro-note` Nhận xét / Note; `fmt-deg` {v}° / {v}°; `tir-text` không có tia khúc xạ: phản xạ toàn phần / no refracted ray: total internal reflection;
`note-in-lean` Tia khúc xạ lệch lại gần pháp tuyến vì môi trường chiết quang hơn không khí. / The refracted ray bends toward the normal because the medium is denser than air.;
`note-out-lean` Tia khúc xạ lệch xa pháp tuyến: ra không khí ánh sáng bị bẻ ra xa hơn. / The refracted ray bends away from the normal when leaving into air.;
`note-tir` Góc tới lớn hơn góc giới hạn nên toàn bộ ánh sáng bị phản xạ. / The angle is above the critical angle, so all the light is reflected.;
`lbl-incident` tia tới / incident ray; `lbl-reflected` tia phản xạ / reflected ray; `lbl-refracted` tia khúc xạ / refracted ray; `lbl-normal` pháp tuyến / normal.

### Prose outline
- `lead`: "Nhúng chiếc đũa vào cốc nước, nó như gãy ở mặt nước. Không phải đũa gãy: ánh sáng đã đổi hướng."
- `core` (4): ánh sáng truyền thẳng trong môi trường đồng tính; phản xạ: góc phản xạ = góc tới; khúc xạ: tia gãy khúc khi đổi môi trường, góc đo từ pháp tuyến; phản xạ toàn phần khi đi từ môi trường chiết quang hơn ra môi trường kém hơn.
- `sections`: "Truyền thẳng và phản xạ"; "Khúc xạ" (`kx-khuc-xa`, `kx-lai-gan`, `kx-dua-gay`); "Chiết suất" (table of `n`: air, water, glass, diamond with `{q:n-khong-khi}`, `{q:n-nuoc}`, `{q:n-thuy-tinh}`, `{q:n-kim-cuong}`, plus `kx-chiet-suat`, `kx-snell`, cite `{q:kx-vi-du}`); "Phản xạ toàn phần" (`pxtp-dieu-kien`, cite `{q:pxtp-goc-gioi-han}`, `pxtp-ung-dung`).
- `confusions` (3): các góc đo từ pháp tuyến, không phải từ mặt phân cách; khúc xạ không làm ánh sáng "yếu đi" mà làm nó đổi hướng (một phần vẫn phản xạ); phản xạ toàn phần chỉ xảy ra khi đi từ môi trường chiết quang hơn ra kém hơn, không xảy ra từ không khí vào nước.
- `selfCheck` (3): tia từ không khí vào nước với góc tới 30°, góc khúc xạ lớn hay nhỏ hơn 30°? (nhỏ hơn, khoảng 22°); vì sao đũa trong nước trông bị gãy? (khúc xạ); ánh sáng từ nước ra không khí với góc tới 60° thì sao? (lớn hơn 49° nên phản xạ toàn phần).

## Acceptance
```
cd /home/user/knowledge-solo-engineer && export PATH="$HOME/.elan/bin:$PATH"
lake build 2>&1 | tail -1 && lake exe export && node scripts/render.mjs && node scripts/check.mjs --only axit-bazo-muoi,anh-sang-khuc-xa
# expect last line: CHECK PASSED (6 pages)
grep -c "1,33" dist/bai/anh-sang-khuc-xa/index.html; grep -c "1.33" dist/en/lesson/anh-sang-khuc-xa/index.html
# expect: at least 1 each (from {q:n-nuoc})
grep -c "<details>" dist/bai/axit-bazo-muoi/index.html
# expect: 3
```
