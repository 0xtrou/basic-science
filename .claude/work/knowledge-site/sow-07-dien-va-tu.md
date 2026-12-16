# SOW-07: điện & từ (Bài 7 dòng điện và điện trở, Bài 11 điện và từ)

Read first: `plan.md` sections 3, 6 to 8 and 10, and the reference lesson from SOW-03. Depends on: SOW-01, 02, 03. Parallel-safe: yes.

## Create / edit
- Edit `Knowledge/Data/Lessons/DongDienVaDienTro.lean`, `Knowledge/Data/Lessons/DienTu.lean`.
- Create `web/static/assets/scenes/dong-dien-va-dien-tro.js`, `web/static/assets/scenes/dien-tu.js`.

## Do not touch
Everything else. Rules: plan.md 3.1 (general public, plain words, explain each term at first use, vi then en, only the facts below, `{q:}` for numbers, no model names). Scenes are illustrations; say so in captions.

---
## Lesson A: `dong-dien-va-dien-tro` (Bài 7)

Concepts `dong-dien` (sources Lý 7, Lý 9), `dien-tro` (Lý 9). Cite the resistivity facts `rho-cu`, `rho-fe` already generated from datasets (do not redefine).

### Facts
| id | concept | sources | vi | en | quantity |
|---|---|---|---|---|---|
| dd-dinh-nghia | dong-dien | Lý 7 | Dòng điện là dòng các điện tích dịch chuyển có hướng; trong dây kim loại đó là các electron tự do. | An electric current is a directed flow of charges; in a metal wire it is the free electrons. | none |
| dd-chieu | dong-dien | Lý 7 | Chiều dòng điện được quy ước là chiều từ cực dương sang cực âm của nguồn; electron thực tế chuyển động ngược chiều đó. | By convention current flows from the positive to the negative terminal; the electrons actually move the opposite way. | none |
| dd-troi-cham | dong-dien | | Các electron trôi rất chậm, thường dưới 1 mm mỗi giây, nhưng đèn sáng gần như ngay lập tức vì mọi electron trong dây cùng bắt đầu dịch chuyển một lúc. | Electrons drift very slowly, usually under 1 mm per second, yet a lamp lights almost at once because all the electrons in the wire start moving together. | none |
| dd-don-vi | dong-dien | Lý 7, Lý 9 | Cường độ dòng điện I đo bằng ampe (A), hiệu điện thế U đo bằng vôn (V), điện trở R đo bằng ôm (Ω). | Current I is measured in amperes (A), voltage U in volts (V), resistance R in ohms (Ω). | none |
| dd-noi-tiep | dong-dien | Lý 7 | Trong mạch nối tiếp, cường độ dòng điện bằng nhau ở mọi điểm: dòng điện không bị "dùng hết", chỉ có năng lượng của nó được chuyển thành ánh sáng và nhiệt. | In a series circuit the current is the same at every point: current is not "used up", only its energy is turned into light and heat. | none |
| dt-om | dien-tro | Lý 9 | Định luật Ôm: I = U / R. | Ohm's law: I = U / R. | none |
| dt-vi-du | dien-tro | Lý 9 | Với U = 6 V và R = 12 Ω thì I = 0,5 A. | With U = 6 V and R = 12 Ω the current is I = 0.5 A. | ⟨5, -1, "A"⟩ |
| dt-day-dan | dien-tro | Lý 9 | Điện trở của dây dẫn tỉ lệ thuận với chiều dài l, tỉ lệ nghịch với tiết diện S và phụ thuộc vật liệu: R = ρ·l / S (ρ là điện trở suất, xem Bài 4). | A wire's resistance is proportional to its length l, inversely proportional to its cross-section S, and depends on the material: R = ρ·l / S (ρ is resistivity, see Lesson 4). | none |
| dt-cong-suat | dien-tro | Lý 9 | Công suất điện P = U·I, đơn vị oát (W). | Electrical power P = U·I, in watts (W). | none |

### Scene concept
`scene.data := ["resistivity"]`.
- A horizontal wire (cylinder along x; length `2 * l` units, radius `0.25 * sqrt(S)`). A battery box at the left end with its − terminal on the left and a red + terminal marker at the right end of the wire (label literal `+` and `−`); a thin return wire below ending in a lamp sphere (visual only).
- Controls: `ui.buttons` `mat-label` with one option per `ctx.data.resistivity` entry (text `ctx.tx(name)`), default `cu`; `ui.slider` `u-label` (0 to 12 V, step 1, value 6); `ui.slider` `len-label` (1 to 4, step 1, value 1, unit ` ×`); `ui.slider` `area-label` (1 to 4, step 1, value 1, unit ` ×`); readouts `ro-r`, `ro-i`, `ro-p` (live).
- Illustrative numbers: `rhoRel = value / valueOfCu` (from the dataset, so ρ comes from Lean); `R = 2 * rhoRel * l / S` (ohm; the base copper wire of l = 1, S = 1 is 2 Ω); `I = U / R`; `P = U * I`. Electron drift (units/s) = `0.15 * I`; electrons: `InstancedMesh` of 90 spheres (r 0.07) moving along the wire from the − terminal toward the + terminal (toward +x), `x = wrap(x0 + drift * t)` plus small jitter. Conventional-current arrow (`palette.warn`) pointing from + to − (toward −x) and electron arrow (`palette.electron`) pointing +x, with labels `lbl-conv` and `lbl-elec`. Lamp brightness lerp by `clamp(I / 6, 0, 1)`.
- Camera (0, 1.5, 10); `ctx.orbit()`. Readout texts `fmt-ohm`, `fmt-amp`, `fmt-watt` with `{v}` to 2 decimals (comma in vi).

### Scene labels
`mat-label` Vật liệu dây / Wire material; `u-label` Hiệu điện thế U / Voltage U; `len-label` Chiều dài dây (so với dây gốc) / Wire length (compared with the base wire); `area-label` Tiết diện dây (so với dây gốc) / Wire thickness (compared with the base wire); `ro-r` Điện trở R / Resistance R; `ro-i` Cường độ I / Current I; `ro-p` Công suất P / Power P; `fmt-ohm` {v} Ω / {v} Ω; `fmt-amp` {v} A / {v} A; `fmt-watt` {v} W / {v} W; `lbl-conv` chiều dòng điện quy ước / conventional current; `lbl-elec` electron chuyển động / electron motion.

### Prose outline
- `lead`: "Bật công tắc, đèn sáng ngay. Phía sau là một dòng electron nhỏ bé đang chạy trong dây."
- `core` (4): dòng điện = dòng electron chuyển dời có hướng; I, U, R và I = U / R; dây dài hơn hoặc mảnh hơn thì điện trở lớn hơn (R = ρ·l / S); electron đi ngược chiều quy ước.
- `sections`: "Dòng điện là gì?"; "Ba đại lượng: I, U, R" (table with units; neutral cells `Text.both`); "Định luật Ôm" (cite `{q:dt-vi-du}`); "Điện trở của một sợi dây" (link `[Bài 4](lesson:kim-loai-dan-dien-va-chat-tro)`, cite `{q:rho-cu}` and `{q:rho-fe}`); "Công suất".
- `confusions` (3): electron đi ngược chiều dòng điện quy ước; electron trôi chậm nhưng đèn sáng ngay; dòng điện không bị "dùng hết" khi qua đèn (`dd-noi-tiep`).
- `selfCheck` (3): U = 12 V, R = 4 Ω thì I? (3 A); dây dài gấp đôi (cùng vật liệu, cùng tiết diện) thì R thay đổi thế nào? (gấp đôi); tiết diện gấp đôi thì R? (giảm một nửa).

---
## Lesson B: `dien-tu` (Bài 11)

Concepts `tu-truong` (Lý 9, Lý 11), `cam-ung-dien-tu` (Lý 9, Lý 11).

### Facts
| id | concept | sources | vi | en |
|---|---|---|---|---|
| tt-cuc | tu-truong | Lý 9 | Nam châm có hai cực: Bắc (N) và Nam (S). Các cực cùng tên đẩy nhau, khác tên hút nhau. | A magnet has two poles, north (N) and south (S). Like poles repel, unlike poles attract. |
| tt-duong-suc | tu-truong | Lý 9 | Xung quanh nam châm có từ trường; bên ngoài nam châm, đường sức từ đi ra từ cực Bắc và đi vào cực Nam. | A magnet is surrounded by a magnetic field; outside the magnet the field lines leave the north pole and enter the south pole. |
| tt-dong-dien | tu-truong | Lý 9 | Dòng điện cũng tạo ra từ trường (Ơ-xtét phát hiện năm 1820). | An electric current also makes a magnetic field (Oersted found this in 1820). |
| tt-kim-loai | tu-truong | Lý 9 | Nam châm chỉ hút một số kim loại như sắt, niken, coban; nó không hút vàng, đồng hay nhôm. | A magnet attracts only some metals such as iron, nickel and cobalt; it does not attract gold, copper or aluminium. |
| cu-hien-tuong | cam-ung-dien-tu | Lý 9 | Khi số đường sức từ xuyên qua một cuộn dây thay đổi, trong cuộn dây xuất hiện dòng điện cảm ứng. | When the number of field lines through a coil changes, an induced current appears in the coil. |
| cu-dung-yen | cam-ung-dien-tu | Lý 9 | Nam châm đứng yên trong cuộn dây (số đường sức không đổi) thì không tạo ra dòng điện cảm ứng. | A magnet resting inside a coil (the number of field lines does not change) produces no induced current. |
| cu-faraday | cam-ung-dien-tu | Lý 11 | Cảm ứng điện từ được Fa-ra-đây phát hiện năm 1831. | Faraday discovered electromagnetic induction in 1831. |
| cu-may-phat | cam-ung-dien-tu | Lý 9 | Máy phát điện dựa trên cảm ứng điện từ: quay nam châm hoặc cuộn dây để tạo ra dòng điện. | Generators rely on induction: turning a magnet or a coil produces current. |

(All facts without quantity.)

### Scene concept
No dataset. A bar magnet slides back and forth through a coil connected to a lamp.
- Magnet: box 2.4 x 0.6 x 0.6 along x, left half `palette.bad` (N) right half `palette.electron` (S), labels literal `N` and `S`. Coil: 7 torus rings (radius 0.9, tube 0.05) spaced 0.25 along x centred at x = 0 (`palette.copper`). Wires from the coil ends to a lamp sphere (r 0.4) at (0, -2.2, 0) (two thin tubes or lines). Field lines: 6 closed curves around the magnet (dipole shape `r = 1.8 * sin²θ` in the xy plane rotated around the x axis in steps) drawn with `Line` (`palette.muted`, opacity .6), attached to the magnet group.
- Controls: `ui.buttons` `move-label` options `swing` (`move-swing`), `still` (`move-still`), default `swing`; `ui.slider` `speed-label` (0 to 3, step 0.5, value 1.5, unit ` ×`); readout (live: false) `ro-induced`, readout (live: true) `ro-explain`.
- Pure function of t: `omega = 1.5 * speed`; swing: `x = 3 * sin(omega * t)`, `vx = 3 * omega * cos(omega * t)`; still: `x = 0`, `vx = 0`. Induced strength `emf = |vx| * exp(-x*x / 2)` (largest when the magnet is moving near the coil, zero when still), lamp brightness `clamp(emf / 3, 0, 1)` (lerp `palette.panel` to `palette.warn`). `ro-induced` = bar text `fmt-emf` with `{v}` = emf to one decimal; `ro-explain` = `explain-on` if `emf > 0.15` else `explain-off`.
- Camera (0, 1.2, 10); `ctx.orbit()`.

### Scene labels
`move-label` Chuyển động của nam châm / Magnet motion; `move-swing` Đưa qua lại / Swing back and forth; `move-still` Đứng yên trong cuộn dây / Rest inside the coil; `speed-label` Tốc độ / Speed; `ro-induced` Dòng điện cảm ứng (đơn vị minh họa) / Induced current (illustrative units); `ro-explain` Nhận xét / Note; `fmt-emf` {v} / {v}; `explain-on` Nam châm đang chuyển động: số đường sức qua cuộn dây thay đổi nên có dòng điện cảm ứng, đèn sáng. / The magnet is moving: the field lines through the coil change, so a current is induced and the lamp glows.; `explain-off` Số đường sức qua cuộn dây không đổi nên không có dòng điện cảm ứng, đèn tắt. / The field lines through the coil do not change, so no current is induced and the lamp stays dark.

### Prose outline
- `lead`: "Nam châm hút sắt, dòng điện làm kim la bàn lệch, và nam châm chuyển động có thể sinh ra điện. Cả ba đều là một câu chuyện: điện và từ gắn liền với nhau."
- `core` (4): nam châm có hai cực, cùng đẩy khác hút; từ trường và đường sức; dòng điện tạo ra từ trường; từ trường biến thiên tạo ra dòng điện (cảm ứng điện từ).
- `sections`: "Nam châm và từ trường"; "Dòng điện cũng có từ trường"; "Cảm ứng điện từ: từ nam châm ra điện" (`cu-hien-tuong`, `cu-dung-yen`, `cu-faraday`); "Máy phát điện" (`cu-may-phat`; link `[Bài 6](lesson:nang-luong)` for energy conversion and `[Bài 7](lesson:dong-dien-va-dien-tro)` for current).
- `confusions` (3): nam châm đứng yên trong cuộn dây không sinh dòng điện (phải có chuyển động hoặc thay đổi); nam châm không hút mọi kim loại (không hút vàng, đồng, nhôm: `tt-kim-loai`); đường sức từ là cách vẽ để hình dung, không phải sợi dây thật.
- `selfCheck` (3): vì sao đèn nối cuộn dây tắt khi nam châm nằm yên trong cuộn? (số đường sức không đổi); hai cực Bắc đặt gần nhau thì sao? (đẩy nhau); nam châm có hút được chiếc nhẫn vàng không? (không).

## Acceptance
```
cd /home/user/knowledge-solo-engineer && export PATH="$HOME/.elan/bin:$PATH"
lake build 2>&1 | tail -1 && lake exe export && node scripts/render.mjs && node scripts/check.mjs --only dong-dien-va-dien-tro,dien-tu
# expect last line: CHECK PASSED (6 pages)
grep -c "1,68\|9,7" dist/bai/dong-dien-va-dien-tro/index.html
# expect: at least 1 (from {q:rho-cu} and {q:rho-fe})
grep -c "<details>" dist/en/lesson/dien-tu/index.html
# expect: 3
```
