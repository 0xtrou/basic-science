# SOW-04: Hóa nền tảng (Bài 2 bảng tuần hoàn, Bài 3 liên kết hóa học)

Read first: `plan.md` sections 3, 6 to 8 and 10 (the standard procedure), the reference lesson from SOW-03.
Depends on: SOW-01, SOW-02, SOW-03. Parallel-safe: yes.

## Create / edit
- Edit `Knowledge/Data/Lessons/BangTuanHoan.lean` and `Knowledge/Data/Lessons/LienKetHoaHoc.lean` (replace the stubs; keep namespace and `facts`/`lesson` names).
- Create `web/static/assets/scenes/bang-tuan-hoan.js` and `web/static/assets/scenes/lien-ket-hoa-hoc.js`.

## Do not touch
Everything else (plan.md 10 item 5). Tone and rules: plan.md 3.1 (general public, plain words, explain each term at first use, Vietnamese first then English, only the facts below, `{q:}` for numbers, no model names).

---
## Lesson A: `bang-tuan-hoan` (Bài 2)

Concept `bang-tuan-hoan`. Sources for facts: `[{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 10 }]`. Prev `nguyen-tu-electron`, next `lien-ket-hoa-hoc` (the renderer builds nav; you only need `lesson:` links in prose).

### Facts
| id | vi | en | quantity |
|---|---|---|---|
| bth-xep-theo-z | Bảng tuần hoàn xếp các nguyên tố theo điện tích hạt nhân (số hiệu nguyên tử Z) tăng dần. | The periodic table arranges the elements by increasing nuclear charge (atomic number Z). | none |
| bth-so-nguyen-to | Hiện nay đã biết 118 nguyên tố. | 118 elements are known today. | ⟨118, 0, ""⟩ |
| bth-mendeleev | Năm 1869, Menđêlêép xếp các nguyên tố theo nguyên tử khối tăng dần và chừa chỗ trống cho nguyên tố chưa được tìm ra. | In 1869 Mendeleev arranged the elements by increasing atomic mass and left gaps for elements not yet discovered. | none |
| bth-o-nguyen-to | Mỗi ô nguyên tố cho biết số hiệu nguyên tử, kí hiệu hóa học, tên nguyên tố và nguyên tử khối. | Each cell shows the atomic number, the chemical symbol, the name and the atomic mass. | none |
| bth-chu-ki | Chu kì là hàng ngang; số thứ tự chu kì bằng số lớp electron. Chu kì 1 có 2 nguyên tố, chu kì 2 và 3 mỗi chu kì có 8 nguyên tố. | A period is a row; the period number equals the number of electron shells. Period 1 has 2 elements, periods 2 and 3 have 8 each. | none |
| bth-nhom | Nhóm là cột dọc; với nhóm A, số thứ tự nhóm bằng số electron lớp ngoài cùng (heli là ngoại lệ: 2 electron nhưng vẫn ở nhóm VIIIA). | A group is a column; for the A groups the group number equals the outer-shell electrons (helium is the exception: 2 electrons, yet group VIIIA). | none |
| bth-cung-nhom | Các nguyên tố cùng nhóm có tính chất hóa học tương tự vì có cùng số electron lớp ngoài cùng. | Elements in the same group behave alike because they have the same number of outer electrons. | none |
| bth-xu-huong | Đi từ trái sang phải trong một chu kì, tính kim loại giảm dần và tính phi kim tăng dần. | Moving left to right along a period, metallic character falls and non-metallic character rises. | none |
| bth-nhom-dac-biet | Nhóm IA (trừ hiđro) là kim loại kiềm (Li, Na, K...); nhóm VIIA là halogen (F, Cl, Br, I); nhóm VIIIA là khí hiếm (He, Ne, Ar...). | Group IA (except hydrogen) holds the alkali metals (Li, Na, K...); group VIIA the halogens (F, Cl, Br, I); group VIIIA the noble gases (He, Ne, Ar...). | none |
| bth-vi-du-mg | Magie có Z = 12, electron xếp 2, 8, 2: có 3 lớp nên ở chu kì 3, có 2 electron ngoài cùng nên ở nhóm IIA. | Magnesium has Z = 12, electrons 2, 8, 2: three shells so period 3, two outer electrons so group IIA. | none |

### Scene concept
`scene.data := ["elements"]`. Use `ctx.data.elements` (`z, symbol, column, period, groupA, kind, shells`) for everything; never hard-code layout or kinds.
- 18 cubes (`BoxGeometry(0.8, 0.8, 0.3)`) in the real table shape: `x = (column - 9.5) * 0.9`, `y = (2 - period) * 0.9 + 0.3`, `z = 0` (so period 1 is the top row, gaps between column 2 and 13 stay empty). Camera (0, 1.2, 15) looking at the origin. `ctx.orbit({ minAzimuthAngle: -0.8, maxAzimuthAngle: 0.8 })`.
- Front face texture per cube: `CanvasTexture` from a 128x128 2D canvas (fill with the group colour, symbol bold 56px `#0f172a` centred, atomic number 22px top-left); `MeshBasicMaterial` array of 6, same colour on other faces. Colours by `kind`: hydro `palette.muted`; kiemKim `palette.cation`; kiemTho `palette.warn`; aKim `palette.accent`; phiKim `palette.electron`; kimLoai `palette.aluminium`; halogen `palette.good`; khiHiem `palette.anion`.
- Controls: `ui.buttons` label `hl-label`, value `none`, options `none` (`hl-none`), `p2` (`hl-p2`), `p3` (`hl-p3`), `g1` (`hl-g1`), `g2` (`hl-g2`), `g7` (`hl-g7`), `g8` (`hl-g8`). Highlighted cubes target `z = 0.9`, others `z = 0` and dimmed to 35% brightness when something is highlighted. Animate `z += (target - z) * min(1, dt * 8)`; if `dt === 0` snap to the target.
- Selection logic from data: `p2` = `period === 2`; `p3` = `period === 3`; `g1` = `groupA === 1` (including H, label notes the exception through the note text); `g2`/`g7`/`g8` = `groupA === 2/7/8`.
- Readouts (`live: true`): `ro-view` and `ro-note`. View text: none `view-none`; period `view-p` with `{n, list}`; group `view-g` with `{g, list}` where `list` = symbols joined by `, `. Note text key: `note-none`, `note-p2`, `note-p3`, `note-g1`, `note-g2`, `note-g7`, `note-g8`.

### Scene labels (key = vi / en)
`hl-label` Làm nổi bật / Highlight; `hl-none` Không / None; `hl-p2` Chu kì 2 / Period 2; `hl-p3` Chu kì 3 / Period 3; `hl-g1` Nhóm IA / Group IA; `hl-g2` Nhóm IIA / Group IIA; `hl-g7` Nhóm VIIA / Group VIIA; `hl-g8` Nhóm VIIIA / Group VIIIA; `ro-view` Đang xem / Viewing; `ro-note` Nhận xét / Note; `view-none` 18 nguyên tố đầu tiên / The first 18 elements; `view-p` Chu kì {n}: {list} / Period {n}: {list}; `view-g` Nhóm {g}: {list} / Group {g}: {list};
`note-none` Chọn một chu kì hoặc một nhóm để làm nổi bật. / Pick a period or a group to highlight it.;
`note-p2` Cùng chu kì: cùng 2 lớp electron. Đi từ trái sang phải, electron lớp ngoài cùng tăng từ 1 đến 8. / Same period: same 2 shells. Left to right, outer electrons rise from 1 to 8.;
`note-p3` (same with 3 lớp / 3 shells);
`note-g1` Cùng nhóm: đều có 1 electron lớp ngoài cùng. Li, Na là kim loại kiềm; hiđro đứng đầu cột nhưng là chất khí, không phải kim loại kiềm. / Same group: one outer electron each. Li and Na are alkali metals; hydrogen sits at the top but is a gas, not an alkali metal.;
`note-g2` Đều có 2 electron lớp ngoài cùng. / Each has 2 outer electrons.;
`note-g7` Đều có 7 electron lớp ngoài cùng: các halogen, rất dễ nhận thêm 1 electron. / Each has 7 outer electrons: the halogens, which readily gain one electron.;
`note-g8` Lớp ngoài cùng đã đầy (He: 2, Ne và Ar: 8): các khí hiếm, rất khó phản ứng hóa học. / The outer shell is full (He: 2, Ne and Ar: 8): the noble gases, which hardly react.

### Prose outline (write in Lean, both languages)
- `lead`: "Bảng tuần hoàn giống một cuốn danh bạ: mỗi nguyên tố có chỗ của mình, và chỗ đứng cho ta đoán được tính chất."
- `core` (4): xếp theo Z; chu kì = hàng = số lớp electron; nhóm = cột = số electron lớp ngoài cùng; cùng nhóm tính chất giống nhau.
- `sections`: "Đọc một ô nguyên tố" (cite `{q:bth-so-nguyen-to}`), "Chu kì: hàng ngang", "Nhóm: cột dọc" (table with caption: nhóm / tên gọi / ví dụ / electron lớp ngoài cùng for IA, IIA, VIIA, VIIIA; cells language-neutral use `Text.both`), "Một chút lịch sử" (Menđêlêép).
- `confusions` (3): chu kì là hàng, nhóm là cột (mẹo: chu kì = số lớp, nhóm = số electron ngoài cùng); hiđro ở nhóm IA nhưng là chất khí, không phải kim loại kiềm; khí hiếm "trơ" nghĩa là khó phản ứng hóa học, không phải không dẫn điện, see `[Bài 4](lesson:kim-loai-dan-dien-va-chat-tro)` (English: `[Lesson 4](…)`).
- `selfCheck` (3): Mg (Z = 12) ở chu kì nào, nhóm nào? (chu kì 3, nhóm IIA); vì sao Li và Na cùng nhóm IA đều phản ứng mạnh với nước? (cùng 1 electron ngoài cùng); vì sao Ne, Ar gọi là khí hiếm và rất khó phản ứng? (lớp ngoài cùng đã đầy 8 electron).
- `description` vi/en 40 to 155 characters each; `scene.alt` <= 140; `altLong` 3 sentences; `caption` "Kéo để xoay nhẹ. Bấm các nút để đẩy một hàng hoặc một cột ra phía trước và đọc nhận xét bên dưới." / English equivalent.

---
## Lesson B: `lien-ket-hoa-hoc` (Bài 3)

Concepts `lien-ket-ion`, `lien-ket-cong-hoa-tri`. Fact sources `[{ subject := .hoa, lop := 10 }]`.

### Facts
| id | concept | vi | en | quantity |
|---|---|---|---|---|
| lk-bat-tu | lien-ket-ion | Các nguyên tử liên kết để lớp electron ngoài cùng có 8 electron (riêng H và He là 2) như khí hiếm: đây là quy tắc bát tử, một xu hướng chứ không phải luật tuyệt đối. | Atoms bond so that the outer shell holds 8 electrons (2 for H and He) like a noble gas: the octet rule, a tendency rather than a strict law. | none |
| lk-ion-dinh-nghia | lien-ket-ion | Liên kết ion tạo giữa kim loại và phi kim: kim loại nhường electron thành ion dương, phi kim nhận electron thành ion âm, hai ion trái dấu hút nhau bằng lực hút tĩnh điện. | An ionic bond forms between a metal and a non-metal: the metal gives away electrons and becomes a positive ion, the non-metal takes them and becomes a negative ion, and the opposite charges attract. | none |
| lk-nacl-vi-du | lien-ket-ion | Na (2, 8, 1) nhường 1 electron thành Na⁺ (2, 8); Cl (2, 8, 7) nhận 1 electron thành Cl⁻ (2, 8, 8). | Na (2, 8, 1) gives one electron and becomes Na⁺ (2, 8); Cl (2, 8, 7) takes it and becomes Cl⁻ (2, 8, 8). | none |
| lk-nacl-tinh-the | lien-ket-ion | NaCl là tinh thể gồm rất nhiều ion Na⁺ và Cl⁻ xen kẽ, không có phân tử NaCl riêng lẻ. | NaCl is a crystal of countless Na⁺ and Cl⁻ ions side by side; there is no separate NaCl molecule. | none |
| lk-nacl-nong-chay | lien-ket-ion | NaCl nóng chảy ở khoảng 801 °C. | Sodium chloride melts at about 801 °C. | ⟨801, 0, "°C"⟩ |
| lk-nacl-dan-dien | lien-ket-ion | NaCl rắn không dẫn điện vì các ion bị giữ cố định; khi nóng chảy hoặc tan trong nước, các ion di chuyển tự do nên dẫn điện. | Solid NaCl does not conduct because its ions are held in place; melted or dissolved in water the ions move freely, so it conducts. | none |
| lk-cht-dinh-nghia | lien-ket-cong-hoa-tri | Liên kết cộng hóa trị tạo giữa các nguyên tử phi kim bằng cách dùng chung các cặp electron. | A covalent bond forms between non-metal atoms that share pairs of electrons. | none |
| lk-h2o | lien-ket-cong-hoa-tri | Trong H₂O, O (2, 6) dùng chung 2 cặp electron với 2 nguyên tử H: O đủ 8 electron ngoài cùng, mỗi H đủ 2. | In H₂O, O (2, 6) shares 2 pairs of electrons with 2 H atoms: O gets 8 outer electrons, each H gets 2. | none |
| lk-nuoc-goc | lien-ket-cong-hoa-tri | Phân tử nước có dạng gấp khúc, góc liên kết khoảng 104,5°. | A water molecule is bent, with a bond angle of about 104.5°. | ⟨1045, -1, "°"⟩ |
| lk-doi-ba | lien-ket-cong-hoa-tri | Phân tử O₂ có liên kết đôi (dùng chung 2 cặp electron), phân tử N₂ có liên kết ba (3 cặp). | O₂ has a double bond (2 shared pairs); N₂ has a triple bond (3 pairs). | none |

### Scene concept
No dataset. Two modes with a progress slider so every state is visible without animation.
- Controls: `ui.buttons` label `mode-label`, options `ion` (`mode-ion`), `cov` (`mode-cov`), default `ion`; `ui.slider` label `progress-label`, min 0, max 100, value 0, unit `%`; `ui.readout` label `ro-phase`.
- `p = value / 100`, `ease(p) = p*p*(3-2p)`. Switching mode removes and disposes the old objects and old labels, resets the camera.
- Mode `ion` (camera (0, 1, 9)): Na = sphere r 0.9 `palette.cation` with a ring r 1.4 holding 1 electron; Cl = sphere r 1.1 `palette.anion` with ring r 1.6 holding 7 electrons. Na x = `-3.2 + 2.2*ease(p)`, Cl x = `3.2 - 2.2*ease(p)`. For `p` from 0.3 to 0.6 the Na electron moves (lerp) from the Na ring to the Cl ring (becoming its 8th). From `p >= 0.6`: Na radius 0.7, Cl radius 1.25 (lerp), labels change from `Na`/`Cl` to `Na⁺`/`Cl⁻` (literal formula text). For `p >= 0.9` show a thin line between centres with the label `lbl-attract`. Readout keys: `ion-p1` (p < 0.3), `ion-p2` (0.3 to < 0.6), `ion-p3` (>= 0.6).
- Mode `cov` (camera (0, 0, 8)): O = sphere r 0.85 `palette.bad` at the origin (label `O`); two H = spheres r 0.5 `palette.silver` (label `H`). Bond length 1.7, angle 104.5° between the two O–H directions in the xy plane (directions `(±sin 52.25°, -cos 52.25°)`). H moves from `2.8 * dir` to `1.7 * dir` with `ease(p)`. Shared electron pairs: for each bond 2 small blue electrons orbiting the bond midpoint on a circle r 0.18 (angle from `t`), opacity fades in from p = 0.5 to 0.8. Before that, O shows a ring r 1.3 with 6 electrons and each H a ring r 0.8 with 1 electron, fading out over the same interval. Readout keys: `cov-p1` (< 0.5), `cov-p2` (0.5 to < 0.8), `cov-p3` (>= 0.8).

### Scene labels
`mode-label` Loại liên kết / Type of bond; `mode-ion` Liên kết ion: NaCl / Ionic bond: NaCl; `mode-cov` Cộng hóa trị: H₂O / Covalent bond: H₂O; `progress-label` Tiến trình / Progress; `ro-phase` Điều đang xảy ra / What is happening; `lbl-attract` lực hút tĩnh điện / electrostatic attraction;
`ion-p1` Na (2, 8, 1) và Cl (2, 8, 7) lại gần nhau. / Na (2, 8, 1) and Cl (2, 8, 7) move closer.;
`ion-p2` Na nhường 1 electron cho Cl. / Na hands one electron to Cl.;
`ion-p3` Na⁺ (2, 8) và Cl⁻ (2, 8, 8) hút nhau bằng lực hút tĩnh điện: đó là liên kết ion. / Na⁺ (2, 8) and Cl⁻ (2, 8, 8) attract each other: that is an ionic bond.;
`cov-p1` Mỗi nguyên tử H cần thêm 1 electron, O (2, 6) cần thêm 2. / Each H needs one more electron, O (2, 6) needs two.;
`cov-p2` Các nguyên tử bắt đầu dùng chung electron. / The atoms start sharing electrons.;
`cov-p3` H₂O: 2 cặp electron dùng chung. O có 8 electron ngoài cùng, mỗi H có 2: đó là liên kết cộng hóa trị. / H₂O: 2 shared pairs. O has 8 outer electrons, each H has 2: a covalent bond.

### Prose outline
- `lead`: "Nguyên tử đứng một mình thường chưa 'ổn'. Chúng nối với nhau bằng cách cho, nhận hoặc dùng chung electron."
- `core` (4): lớp ngoài cùng muốn đầy; liên kết ion = cho và nhận; liên kết cộng hóa trị = dùng chung; kim loại + phi kim thường tạo liên kết ion, phi kim + phi kim tạo liên kết cộng hóa trị.
- `sections`: "Vì sao nguyên tử liên kết?"; "Liên kết ion: cho và nhận" (cite `{q:lk-nacl-nong-chay}`); "Liên kết cộng hóa trị: dùng chung" (cite `{q:lk-nuoc-goc}`); "So sánh hai loại" (table with caption; rows: tạo bởi, electron, ví dụ).
- `confusions` (3): NaCl không phải một phân tử riêng lẻ mà là tinh thể ion; muối ăn rắn có ion nhưng không dẫn điện, hòa tan hoặc nóng chảy mới dẫn điện (see `lesson:kim-loai-dan-dien-va-chat-tro` for how metals differ); ion không phải nguyên tử "hỏng": Na⁺ và Cl⁻ bền vì lớp ngoài cùng đã đủ 8 electron.
- `selfCheck` (3): liên kết trong NaCl là loại nào và electron đi đâu? (ion; Na nhường 1 electron cho Cl); vì sao H₂O là liên kết cộng hóa trị? (O và H đều là phi kim, dùng chung 2 cặp electron); vì sao NaCl rắn không dẫn điện mà nước muối thì có? (ion bị giữ cố định trong tinh thể, trong nước ion tự do).

## Acceptance
```
cd /home/user/knowledge-solo-engineer && export PATH="$HOME/.elan/bin:$PATH"
lake build 2>&1 | tail -1 && lake exe export && node scripts/render.mjs && node scripts/check.mjs --only bang-tuan-hoan,lien-ket-hoa-hoc
# expect last line: CHECK PASSED (6 pages)
grep -c "<details>" dist/bai/bang-tuan-hoan/index.html dist/en/lesson/lien-ket-hoa-hoc/index.html
# expect: 3 for each file
grep -c "801" dist/bai/lien-ket-hoa-hoc/index.html dist/en/lesson/lien-ket-hoa-hoc/index.html
# expect: at least 1 for each (number comes from the Lean fact via {q:lk-nacl-nong-chay})
```
