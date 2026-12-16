# Curriculum R3: five courses, 71 lessons

Status: plan for release 3. Written by the architect; the coordinator commits it. Companion files: `plan-r3.md` (waves), `brief-r3.md` (common brief), `sow-r3-00-registry.md` (shared Lean data), `sow-r3-00b-site-courses.md` (site), `sow-r3-01..30` (lesson SOWs).

## 1. Decisions in one page

- Five courses: Vật lý 15, Hóa học 15, Sinh học 16, Địa lý 14, Lượng tử 11 lessons = **71 lessons: 14 existing (unchanged slugs, URLs and facts) and 57 new**.
- Each course reads as one foundational line for adults relearning the subject, from the pre-2016 Vietnamese textbooks (chương trình chuẩn 2006) where one exists, plus clearly marked extension lessons with cited sources (Địa lý and Lượng tử extension material; a few Lượng tử and Địa lý facts cite books and papers instead of textbooks).
- Every lesson keeps the house rules of `conviction.md`: every fact cites a `Source`; numbers are `Quantity` in SI units; plain short Vietnamese; English as translation; mnemonic Vietnamese only; every lesson has a Three.js scene driven by a pure sim module with a node test.
- Existing 14 lessons do not move or change. Only two existing *concepts* change stage: `te-bao` and `bao-quan` from s2 to s1 (so the Sinh course can start with the cell).
- New `Subject` values `dia` and `luongtu`; `Source` gains an optional `ext` citation field for sources that are not school textbooks (rules in `brief-r3.md` section 4 and `sow-r3-00-registry.md` section I1).

## 2. How `order` and `stage` are reassigned

- `order` is the position **inside the course**, dense 1 to n (Lý 1..15, Hóa 1..15, Sinh 1..16, Địa 1..14, Lượng tử 1..11). The renderer numbers lessons per course by `order`; the 14 existing lessons keep their slugs and routes but get their new per-course number (for example `kim-loai-dan-dien-va-chat-tro` was global lesson 4 and is now Hóa 4). Hard-coded "Bài N" labels in existing text are replaced by titles in SOW 30.
- `stage` (s1 foundation, s2 core, s3 applied/advanced) is non-decreasing along each course. Same-subject prerequisite lessons must have `order` less than or equal to the lesson; a prerequisite in another subject (cross-course) only needs stage less than or equal (`sow-r3-00-registry.md` section I2).
- The old global order 1 to 14 is no longer used for navigation. Existing lesson stages are unchanged (`Plan.lean` is rewritten by the registry SOW with the same stage for the 14).
- Reading order across courses is free; the cross-course prerequisites in section 4 are the only recommended links between courses.

## 3. Course tables

Source shorthand used below (same as the Lean helpers): `ly 8` = Vật lí lớp 8; `lyB 12 33` = Vật lí 12 bài 33 (chapter and lesson title known); `hoa 10`, `sinh 9`, `dia 6` likewise; `diaB 10 5` = Địa lí 10 bài 5; `ext(Name)` = extension citation (book, paper or report) with a fixed citation string in the registry or in the lesson SOW. `bai` numbers are given only where verified (section 6).

### Vật lý (Physics): 15 lessons (6 existing, 9 new)

| # | slug | vi | en | stage | status |
|---|---|---|---|---|---|
| 1 | `do-luong-va-don-vi` | Đo lường và đơn vị | Measurement and units | s1 | new |
| 2 | `chuyen-dong-va-luc` | Chuyển động và lực | Motion and force | s1 | existing |
| 3 | `ap-suat-va-luc-day` | Áp suất và lực đẩy Ác-si-mét | Pressure and buoyancy | s1 | new |
| 4 | `nang-luong` | Năng lượng và sự chuyển hóa | Energy and its transformations | s1 | existing |
| 5 | `nhiet-va-nhiet-do` | Nhiệt và nhiệt độ | Heat and temperature | s1 | new |
| 6 | `dong-dien-va-dien-tro` | Dòng điện và điện trở | Electric current and resistance | s1 | existing |
| 7 | `mach-dien-noi-tiep-song-song` | Mạch điện nối tiếp và song song | Series and parallel circuits | s2 | new |
| 8 | `anh-sang-khuc-xa` | Ánh sáng và sự khúc xạ | Light and refraction | s2 | existing |
| 9 | `thau-kinh-va-mat` | Thấu kính và con mắt | Lenses and the eye | s2 | new |
| 10 | `song-va-am-thanh` | Sóng và âm thanh | Waves and sound | s2 | new |
| 11 | `dien-tu` | Điện và từ | Electricity and magnetism | s2 | existing |
| 12 | `chat-khi-va-nhiet-dong-luc` | Chất khí và nhiệt động lực học | Gases and thermodynamics | s2 | new |
| 13 | `song-dien-tu-va-quang-pho` | Sóng điện từ và quang phổ | Electromagnetic waves and the spectrum | s3 | new |
| 14 | `hat-nhan-va-phong-xa` | Hạt nhân và phóng xạ | The nucleus and radioactivity | s3 | new |
| 15 | `chat-ban-dan-va-chip` | Chất bán dẫn và chip | Semiconductors and chips | s3 | existing |

#### 1. `do-luong-va-don-vi`: Đo lường và đơn vị / Measurement and units (s1, new)

- Summary: Mét, kilôgam, giây và cách đọc những con số rất lớn hay rất nhỏ.
- Concepts: `do-luong`
- Prerequisite lessons (from the concept graph): none
- Textbook / citation sources: ly 6; ly 10
- Core ideas: (1) Đo là so sánh với một đơn vị chuẩn; SI dùng mét, kilôgam, giây. (2) Ghi số rất lớn hay rất nhỏ bằng lũy thừa của 10: a × 10ⁿ. (3) Tiền tố (nano, micrô, mili, kilô, mêga, giga) chỉ là cách viết gọn lũy thừa của 10. (4) Nhân hay chia cho 10ⁿ là đổi đơn vị; luôn ghi đơn vị kèm số. (5) Cùng một vật có thể đo bằng nhiều đơn vị; chọn đơn vị gần cỡ của nó.
- Key numeric facts (7 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `dl-duong-kinh-nguyen-tu` = 1e-10 m; `dl-khoi-luong-electron` = 9.11e-31 kg; `dl-cao-nguoi` = 1.7 m; `dl-ban-kinh-trai-dat` = 6.37e+06 m; `dl-nam-anh-sang` = 9.46e+15 m; `dl-giay-ngay` = 86400 s; `dl-lit-nuoc` = 1 kg
- Scene concept: "Thang lũy thừa của 10". The user drags one slider (exponent from -10 to 16, step 0.05, logarithmic distance) and the scene shows a long ruler (a bar with decade ticks drawn as small boxes; one tick per power of 10 as `InstancedMesh`) with a marker at the chosen length x = 10^e. Four object markers sit on the ruler at the lengths of the facts atom, human, Earth radius, light year (small `ctx.plastic` spheres/boxes, label each with `ctx.addLabel`, label text = `ctx.t` of key). A readout shows x in SI prefix form ...
- Sim module and test: `web/static/assets/sim/scale.js`, `tests/sim/scale.test.mjs`; implementer SOW `sow-r3-01-ly-do-luong-ap-suat.md`.

#### 2. `chuyen-dong-va-luc`: Chuyển động và lực / Motion and force (s1, existing, unchanged)

- Summary: Lực làm thay đổi vận tốc; F = m·a.
- Concepts: `chuyen-dong`, `luc`
- Prerequisite lessons (from the concept graph): none
- Textbook / citation sources: ly 8; ly 10
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

#### 3. `ap-suat-va-luc-day`: Áp suất và lực đẩy Ác-si-mét / Pressure and buoyancy (s1, new)

- Summary: Càng lặn sâu áp suất càng lớn; vật nổi hay chìm tùy khối lượng riêng.
- Concepts: `ap-suat`, `luc-day-acsimet`
- Prerequisite lessons (from the concept graph): `chuyen-dong-va-luc`
- Textbook / citation sources: ly 8
- Core ideas: (1) p = F/S; cùng lực, diện tích nhỏ thì áp suất lớn (dao sắc, ván trượt tuyết). (2) Trong chất lỏng đứng yên, áp suất tại độ sâu h là p = p₀ + ρ·g·h, mọi hướng như nhau. (3) Mỗi 10 m nước, áp suất tăng gần bằng một áp suất khí quyển (plain consequence of ρ g h with the facts: show the arithmetic 1000 × 9,8 × 10 = 98 000 Pa). (4) Lực đẩy Ác-si-mét F_A = ρ_lỏng · g · V_chìm hướng lên. (5) Nổi hay chìm: vật đặc nổi khi ρ_vật < ρ_lỏng, phần chìm bằng ρ_vật / ρ_lỏng thể tích.
- Key numeric facts (8 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `as-p-khi-quyen` = 101325 Pa; `as-ap-suat-dinh-nghia` = 1 Pa; `as-rho-nuoc` = 1000 kg/m³; `as-rho-thuy-ngan` = 13600 kg/m³; `as-rho-dau-an` = 800 kg/m³; `as-rho-go` = 800 kg/m³; `as-rho-nhom` = 2700 kg/m³; `as-rho-sat` = 7800 kg/m³
- Scene concept: a transparent tank (box with edges, liquid as a translucent box, `ctx.plastic` for the block). Two buttons: "Áp suất" and "Nổi và chìm". Mode 1: slider "Độ sâu h" 0 to 30 m (a scene choice, not a textbook fact; say so in the caption); a small probe sphere moves down; a gauge bar (box scaled by p) and readout `p = p₀ + ρ·g·h` in Pa from `pressureAt` with `as-p-khi-quyen`, `as-rho-nuoc`, `luc-g`. Mode 2: buttons choose block material (gỗ, nhôm, sắt, dầu ăn) and liquid (nước, thủy ngân); the block sits at the ...
- Sim module and test: `web/static/assets/sim/fluid.js`, `tests/sim/fluid.test.mjs`; implementer SOW `sow-r3-01-ly-do-luong-ap-suat.md`.

#### 4. `nang-luong`: Năng lượng và sự chuyển hóa / Energy and its transformations (s1, existing, unchanged)

- Summary: Năng lượng không mất đi, chỉ đổi dạng.
- Concepts: `nang-luong`, `bao-toan-nang-luong`
- Prerequisite lessons (from the concept graph): `chuyen-dong-va-luc`
- Textbook / citation sources: ly 8; ly 10
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

#### 5. `nhiet-va-nhiet-do`: Nhiệt và nhiệt độ / Heat and temperature (s1, new)

- Summary: Nhiệt truyền từ vật nóng sang vật lạnh; Q = m·c·Δt.
- Concepts: `nhiet-do`, `nhiet-luong`
- Prerequisite lessons (from the concept graph): `nang-luong`, `nguyen-tu-electron` (Hóa)
- Textbook / citation sources: ly 6; ly 8
- Core ideas: (1) Nhiệt độ đo mức chuyển động nhanh hay chậm của các phân tử; nhiệt là năng lượng truyền. (2) Nhiệt truyền từ vật nóng sang vật lạnh (dẫn nhiệt, đối lưu, bức xạ) cho tới khi cân bằng. (3) Q = m·c·Δt; nhiệt dung riêng c của nước (4200 J/(kg·K)) lớn nên nước nóng lên chậm và giữ nhiệt lâu. (4) Khi nước đá tan hay nước sôi, nhiệt dùng để đổi trạng thái, nhiệt độ đứng yên. (5) Vật nở ra khi nóng lên.
- Key numeric facts (6 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `nh-nuoc-dong` = 0 °C; `nh-nuoc-soi` = 100 °C; `nh-khong-tuyet-doi` = -273.15 °C; `nh-nhiet-nong-chay-nuoc-da` = 334000 J/kg; `nh-nhiet-hoa-hoi-nuoc` = 2.26e+06 J/kg; `nh-no-nhiet-thep` = 1.2e-05
- Scene concept: "Đun nóng và pha trộn". Two modes (buttons): (a) "Đường đun": a beaker of 1 kg ice at -10 °C on a hotplate; slider "Công suất" (500 to 3000 W, a scene choice); a time slider "Thời gian" scrubs 0 to 3 hours of simulated heating (computed with `heatingCurve`); a thermometer (a cylinder whose coloured column height follows T) and a live graph (a line drawn from sample points, `THREE.Line`) of T against t with the flat segments visible; readout: T, phase, energy Q delivered. (b) "So sánh vật liệu": the user picks a ...
- Sim module and test: `web/static/assets/sim/thermal.js`, `tests/sim/thermal.test.mjs`; implementer SOW `sow-r3-02-ly-nhiet-khi.md`.

#### 6. `dong-dien-va-dien-tro`: Dòng điện và điện trở / Electric current and resistance (s1, existing, unchanged)

- Summary: Dòng electron chuyển dời có hướng; I = U / R.
- Concepts: `dong-dien`, `dien-tro`
- Prerequisite lessons (from the concept graph): `nguyen-tu-electron` (Hóa)
- Textbook / citation sources: ly 7; ly 9
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

#### 7. `mach-dien-noi-tiep-song-song`: Mạch điện nối tiếp và song song / Series and parallel circuits (s2, new)

- Summary: Điện trở tương đương, công suất và vì sao đèn trong nhà mắc song song.
- Concepts: `mach-noi-tiep-song-song`, `dinh-luat-jun`
- Prerequisite lessons (from the concept graph): `nang-luong`, `dong-dien-va-dien-tro`
- Textbook / citation sources: ly 7; ly 9
- Core ideas: (1) Nối tiếp: một đường, một dòng; hỏng một chỗ là cả mạch tắt; R = R₁ + R₂. (2) Song song: nhiều nhánh cùng hiệu điện thế; một nhánh hỏng, nhánh khác vẫn chạy; điện trở tương đương nhỏ hơn mọi nhánh. (3) Nhà ta nối song song vì mỗi đồ dùng cần đủ 220 V và hoạt động độc lập. (4) Công suất P = U·I = I²R = U²/R; thiết bị công suất lớn có điện trở nhỏ trên cùng 220 V. (5) Dòng điện qua điện trở tỏa nhiệt Q = I²Rt; vì vậy dây quá nhỏ gặp tải lớn sẽ nóng (nguy cơ cháy), cầu chì và aptomat bảo vệ.
- Key numeric facts (6 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `mc-dien-ap-nha` = 220 V; `mc-pin` = 1.5 V; `mc-cong-suat` = 75 W
- Scene concept: a bench with a battery (box with `+` `−` terminals) and **three bulbs** (spheres whose emissive-like brightness comes from `ctx.plastic` colour lerp from dark to bright by power ratio, plus a small point glow sprite is not allowed: use scale of a halo disc) and wires drawn as thin boxes/lines. Buttons choose the topology: "Nối tiếp", "Song song", "Hỗn hợp" (bulb 1 in series with the parallel pair 2 and 3). Slider "Hiệu điện thế nguồn" 0 to 24 V (scene range); sliders for each bulb resistance 5 to 50 Ω (scene ...
- Sim module and test: `web/static/assets/sim/circuit.js`, `tests/sim/circuit.test.mjs`; implementer SOW `sow-r3-09-ly-mach-thau-kinh.md`.

#### 8. `anh-sang-khuc-xa`: Ánh sáng và sự khúc xạ / Light and refraction (s2, existing, unchanged)

- Summary: Tia sáng gập lại khi đổi môi trường; phản xạ toàn phần.
- Concepts: `khuc-xa`, `phan-xa-toan-phan`
- Prerequisite lessons (from the concept graph): none
- Textbook / citation sources: ly 9; ly 11
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

#### 9. `thau-kinh-va-mat`: Thấu kính và con mắt / Lenses and the eye (s2, new)

- Summary: Thấu kính tạo ảnh theo 1/f = 1/d + 1/d′; kính cận, kính lão sửa mắt thế nào.
- Concepts: `thau-kinh`, `mat-va-kinh`
- Prerequisite lessons (from the concept graph): `anh-sang-khuc-xa`
- Textbook / citation sources: ly 9; ly 11
- Core ideas: (1) Thấu kính hội tụ làm tia song song chụm tại tiêu điểm; phân kì làm tia tỏa ra. (2) Ảnh thật (hứng được trên màn, ngược chiều) khi vật xa hơn tiêu cự; ảnh ảo (cùng chiều, phóng đại, như kính lúp) khi vật gần hơn tiêu cự. (3) 1/f = 1/d + 1/d′ và độ phóng đại k = −d′/d. (4) Mắt là một thấu kính có tiêu cự thay đổi được để ảnh luôn rơi đúng võng mạc (điều tiết). (5) Cận thị: ảnh rơi trước võng mạc, đeo kính phân kì; viễn/lão thị: ảnh rơi sau võng mạc, đeo kính hội tụ.
- Key numeric facts (6 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `tk-do-tu` = 1 m⁻¹; `tk-cuc-can` = 0.25 m; `tk-vong-mac` = 0.017 m
- Scene concept: two modes. "Thấu kính": a lens (a lathe/double-convex shape from `THREE.LatheGeometry`, glassy `ctx.plastic`) on an optical bench (a long thin box with tick boxes), an object arrow (cone + cylinder) and its image arrow; sliders "Vật cách kính d" 0.05 to 0.6 m and "Tiêu cự f" −0.3 to 0.3 m excluding |f| < 0.03 (scene ranges); three principal rays as `THREE.Line`s (solid for real, dashed-look for virtual extension drawn thinner); readouts d′, k, "ảnh thật/ảo, cùng/ngược chiều", power in dioptres. "Mắt": a simplified ...
- Sim module and test: `web/static/assets/sim/lens.js`, `tests/sim/lens.test.mjs`; implementer SOW `sow-r3-09-ly-mach-thau-kinh.md`.

#### 10. `song-va-am-thanh`: Sóng và âm thanh / Waves and sound (s2, new)

- Summary: v = λ·f; âm cao thấp, to nhỏ và tiếng vang.
- Concepts: `song-co`, `am-thanh`
- Prerequisite lessons (from the concept graph): `nang-luong`
- Textbook / citation sources: ly 7; lyB 12 7; lyB 12 10; lyB 12 11
- Core ideas: (1) Sóng cơ là dao động lan truyền trong môi trường; mang năng lượng, không mang vật chất đi theo; v = λ·f. (2) Âm là sóng cơ, cần môi trường (không truyền trong chân không); truyền nhanh nhất trong chất rắn, rồi lỏng, rồi khí (340, 1500, 6100 m/s). (3) Tần số quyết định độ cao, biên độ quyết định độ to; tai nghe 20 Hz đến 20 000 Hz. (4) Mức cường độ âm tính theo lôga: mỗi 10 dB là gấp 10 lần cường độ; 130 dB gây đau. (5) Hai sóng gặp nhau chồng lên nhau: sóng dừng trên dây đàn (f_n = n·v/2L) và phách (hai tần số gần nhau tạo nhịp chênh lệch |f₁ − f₂|).
- Key numeric facts (10 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `sa-v-khong-khi` = 340 m/s; `sa-v-nuoc` = 1500 m/s; `sa-v-thep` = 6100 m/s; `sa-tan-so-nghe-min` = 20 Hz; `sa-tan-so-nghe-max` = 20000 Hz; `sa-i0` = 1e-12 W/m²; `sa-nguong-dau` = 130 dB
- Scene concept: three modes. "Sóng truyền": a row of 160 spheres (`InstancedMesh`) along x; each moves vertically by `travelling` (animated from `t`); slider "Tần số" 0.2 to 2 Hz **in the picture** is a display frequency (mark in the caption); buttons choose the medium (không khí, nước, thép) and the readout shows the real frequency 440 Hz and the real wavelength λ = v / 440 from `wavelength` with `sa-v-*`; the displayed spatial wavelength is fixed (scale) but the readout is true. "Sóng dừng": a string (a line of 80 spheres), ...
- Sim module and test: `web/static/assets/sim/wave.js`, `tests/sim/wave.test.mjs`; implementer SOW `sow-r3-12-ly-song-am-dien-tu.md`.

#### 11. `dien-tu`: Điện và từ / Electricity and magnetism (s2, existing, unchanged)

- Summary: Nam châm, từ trường và cảm ứng điện từ.
- Concepts: `tu-truong`, `cam-ung-dien-tu`
- Prerequisite lessons (from the concept graph): `dong-dien-va-dien-tro`
- Textbook / citation sources: ly 9; ly 11
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

#### 12. `chat-khi-va-nhiet-dong-luc`: Chất khí và nhiệt động lực học / Gases and thermodynamics (s2, new)

- Summary: Áp suất, thể tích, nhiệt độ của khí; nhiệt và công đổi thành nội năng.
- Concepts: `chat-khi-ly-tuong`, `nguyen-ly-nhiet-dong-luc`
- Prerequisite lessons (from the concept graph): `ap-suat-va-luc-day`, `nhiet-va-nhiet-do`
- Textbook / citation sources: ly 10
- Core ideas: (1) Khí lí tưởng: p·V = n·R·T với T tính bằng Ken-vin. (2) Nhiệt độ cao thì phân tử nhanh hơn và va vào thành bình mạnh hơn nên áp suất tăng. (3) Nén khí nhanh làm khí nóng lên; giãn khí làm nó lạnh đi (nguyên lí I: ΔU = Q + A). (4) Không thể biến toàn bộ nhiệt thành công: hiệu suất động cơ nhiệt tối đa 1 − T_lạnh/T_nóng. (5) 1 mol khí ở 0 °C, 1 atm chiếm 22,4 lít (tính được từ p V = n R T).
- Key numeric facts (6 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `ck-r` = 8.314 J/(mol·K); `ck-v-mol-dktc` = 22.4 L; `ck-t-dktc` = 273.15 K; `ck-dong-co-hieu-suat` = 1
- Scene concept: a transparent cylinder with a movable piston and about 80 spheres (`InstancedMesh`, no outline) bouncing (computed with `stepGas`, positions advanced from `t`). Three sliders: "Nhiệt độ T" 200 to 600 K (display choice), "Thể tích V" via piston position, "Lượng khí n" fixed at 1 mol (readout). Readouts: `p = nRT/V` live from `pressure`, hits per second proxy bar; a button "Nén nhanh (đoạn nhiệt)": the piston goes to half volume and T changes by `adiabaticT` (γ = 1.4 scene choice), the particles visibly speed up; a ...
- Sim module and test: `web/static/assets/sim/gas.js`, `tests/sim/gas.test.mjs`; implementer SOW `sow-r3-02-ly-nhiet-khi.md`.

#### 13. `song-dien-tu-va-quang-pho`: Sóng điện từ và quang phổ / Electromagnetic waves and the spectrum (s3, new)

- Summary: Từ sóng radio đến tia X chỉ khác bước sóng; ánh sáng nhìn thấy là một dải nhỏ.
- Concepts: `song-dien-tu`, `quang-pho`
- Prerequisite lessons (from the concept graph): `anh-sang-khuc-xa`, `song-va-am-thanh`, `dien-tu`
- Textbook / citation sources: lyB 12 22; lyB 12 24; lyB 12 26
- Core ideas: (1) Điện trường biến thiên sinh từ trường và ngược lại: sóng điện từ tự lan truyền, không cần môi trường, với tốc độ c = 3 × 10⁸ m/s. (2) c = λ·f với mọi sóng điện từ; tần số càng cao thì bước sóng càng ngắn. (3) Từ sóng vô tuyến, vi sóng, hồng ngoại, ánh sáng nhìn thấy (380 đến 760 nm), tử ngoại, tia X đến tia gamma: chỉ khác bước sóng và cách tương tác với vật chất. (4) Ánh sáng trắng qua lăng kính tán sắc thành dải màu vì chiết suất phụ thuộc bước sóng: tím lệch nhiều nhất, đỏ ít nhất. (5) Quang phổ liên tục, vạch phát xạ, vạch hấp thụ cho biết thành phần của nguồn sáng, kể cả của các ngôi sao.
- Key numeric facts (12 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `sd-nhin-thay-min` = 3.8e-07 m; `sd-nhin-thay-max` = 7.6e-07 m; `sd-tia-x-min` = 1e-11 m; `sd-tia-x-max` = 1e-08 m; `sd-wifi` = 2.4e+09 Hz; `sd-mat-trang` = 3.84e+08 m; `sd-n-do` = 1.5143; `sd-n-lam` = 1.5224
- Scene concept: two modes. "Phổ sóng điện từ": a long horizontal bar (a row of coloured boxes, one per band; the visible band shows the rainbow as 7 boxes) on a **logarithmic frequency axis** from 10⁴ Hz to 10²⁰ Hz; slider "Tần số (log)" moves a marker; readouts: f, λ = c/f from `wavelengthOf`, band name and one typical use (text labels per band, e.g. radio: phát thanh, truyền hình; vi sóng: Wi-Fi, lò vi sóng; hồng ngoại: điều khiển từ xa; nhìn thấy: ánh sáng; tử ngoại: diệt khuẩn, bỏng nắng; tia X: chụp X-quang), and a small ...
- Sim module and test: `web/static/assets/sim/spectrum.js`, `tests/sim/spectrum.test.mjs`; implementer SOW `sow-r3-12-ly-song-am-dien-tu.md`.

#### 14. `hat-nhan-va-phong-xa`: Hạt nhân và phóng xạ / The nucleus and radioactivity (s3, new)

- Summary: Chu kì bán rã: sau mỗi chu kì còn lại một nửa số hạt nhân.
- Concepts: `hat-nhan`, `phong-xa`, `nang-luong-hat-nhan`
- Prerequisite lessons (from the concept graph): `nang-luong`, `nguyen-tu-electron` (Hóa)
- Textbook / citation sources: lyB 12 35; lyB 12 37; lyB 12 36; lyB 12 38; lyB 12 39
- Core ideas: (1) Hạt nhân (proton + nơtron) nhỏ hơn nguyên tử 10⁵ lần nhưng chứa gần hết khối lượng; Z quyết định nguyên tố, N quyết định đồng vị. (2) Hạt nhân không bền tự phân rã, phát tia α, β, γ; không thể đoán lúc nào một hạt nhân cụ thể phân rã, nhưng có thể nói chắc về số lớn. (3) Chu kì bán rã T: sau T còn 1/2, sau 2T còn 1/4: N = N₀·2^(−t/T); C-14 5730 năm, I-131 8,02 ngày, Co-60 5,27 năm, Po-210 138 ngày, U-238 4,47 tỉ năm. (4) Định tuổi bằng C-14: đo tỉ lệ còn lại f rồi t = T·log₂(1/f). (5) Khối lượng hụt biến thành năng lượng E = Δm·c²: phân hạch (200 MeV mỗi hạt nhân U-235) và nhiệt hạch (17,6 MeV) tỏa năng lượng gấp triệu lần phản ứng hóa học.
- Key numeric facts (9 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `hn-kich-thuoc` = 1e-15 m; `hn-u` = 1.66e-27 kg; `hn-u-mev` = 931.5 MeV; `hn-mev-jun` = 1.6e-13 J; `hn-phan-hach` = 200 MeV; `hn-nhiet-hach` = 17.6 MeV
- Scene concept: two modes. "Phân rã": 400 small spheres (`InstancedMesh`) on a 20 × 20 grid; those that decayed fade to a dark small shape; isotope buttons from dataset `isotopes` (names via `ctx.tx`); the time slider "Thời gian (số chu kì bán rã)" 0 to 6 (the displayed time unit is the isotope's own half-life; the real half-life is read out from the dataset in its unit, e.g. 5730 năm); the grid shows one fixed seeded realisation (`mulberry32(2024)` precomputed per nucleus decay time `t = -T log2(1-u)` so scrubbing is monotone), ...
- Sim module and test: `web/static/assets/sim/decay.js`, `tests/sim/decay.test.mjs`; implementer SOW `sow-r3-15-ly-hat-nhan-hoa-pin.md`.

#### 15. `chat-ban-dan-va-chip`: Chất bán dẫn và chip / Semiconductors and chips (s3, existing, unchanged)

- Summary: Silic pha tạp, transistor và vì sao dây nối chip dùng vàng.
- Concepts: `chat-ban-dan`, `chip`
- Prerequisite lessons (from the concept graph): `dong-dien-va-dien-tro`, `lien-ket-hoa-hoc` (Hóa), `kim-loai-dan-dien-va-chat-tro` (Hóa)
- Textbook / citation sources: ly 11
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

### Hóa học (Chemistry): 15 lessons (6 existing, 9 new)

| # | slug | vi | en | stage | status |
|---|---|---|---|---|---|
| 1 | `nguyen-tu-electron` | Nguyên tử và electron | Atoms and electrons | s1 | existing |
| 2 | `bang-tuan-hoan` | Bảng tuần hoàn các nguyên tố | The periodic table | s1 | existing |
| 3 | `lien-ket-hoa-hoc` | Liên kết hóa học | Chemical bonds | s1 | existing |
| 4 | `kim-loai-dan-dien-va-chat-tro` | Kim loại dẫn điện & chất trơ | Conductive metals & inert substances | s1 | existing |
| 5 | `phan-ung-hoa-hoc` | Phản ứng hóa học và bảo toàn khối lượng | Chemical reactions and conservation of mass | s1 | new |
| 6 | `mol-va-tinh-toan-hoa-hoc` | Mol và tính toán hóa học | The mole and chemical calculations | s1 | new |
| 7 | `oxi-khong-khi-su-chay` | Oxi, không khí và sự cháy | Oxygen, air and combustion | s1 | new |
| 8 | `nuoc-va-dung-dich` | Nước và dung dịch | Water and solutions | s2 | new |
| 9 | `axit-bazo-muoi` | Axit, bazơ và muối | Acids, bases and salts | s2 | existing |
| 10 | `day-hoat-dong-hoa-hoc` | Dãy hoạt động hóa học | The reactivity series | s2 | existing |
| 11 | `hidrocacbon-va-nhien-lieu` | Hiđrocacbon và nhiên liệu | Hydrocarbons and fuels | s2 | new |
| 12 | `toc-do-phan-ung-va-can-bang` | Tốc độ phản ứng và cân bằng hóa học | Reaction rate and chemical equilibrium | s3 | new |
| 13 | `oxi-hoa-khu-va-pin-dien` | Oxi hóa – khử và pin điện hóa | Redox and electrochemical cells | s3 | new |
| 14 | `ancol-axit-este` | Ancol, axit hữu cơ và este | Alcohols, organic acids and esters | s3 | new |
| 15 | `polime-va-vat-lieu` | Polime và vật liệu | Polymers and materials | s3 | new |

#### 1. `nguyen-tu-electron`: Nguyên tử và electron / Atoms and electrons (s1, existing, unchanged)

- Summary: Hạt nhân ở giữa, electron xếp thành lớp quanh nó.
- Concepts: `nguyen-tu`, `electron-lop`, `ion`
- Prerequisite lessons (from the concept graph): none
- Textbook / citation sources: hoa 8; hoa 10
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

#### 2. `bang-tuan-hoan`: Bảng tuần hoàn các nguyên tố / The periodic table (s1, existing, unchanged)

- Summary: Chu kì là hàng ngang, nhóm là cột dọc; cùng nhóm thì tính chất giống nhau.
- Concepts: `bang-tuan-hoan`
- Prerequisite lessons (from the concept graph): `nguyen-tu-electron`
- Textbook / citation sources: hoa 9; hoa 10
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

#### 3. `lien-ket-hoa-hoc`: Liên kết hóa học / Chemical bonds (s1, existing, unchanged)

- Summary: Nguyên tử cho nhận hoặc dùng chung electron để bền hơn.
- Concepts: `lien-ket-ion`, `lien-ket-cong-hoa-tri`
- Prerequisite lessons (from the concept graph): `nguyen-tu-electron`
- Textbook / citation sources: hoa 10
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

#### 4. `kim-loai-dan-dien-va-chat-tro`: Kim loại dẫn điện & chất trơ / Conductive metals & inert substances (s1, existing, unchanged)

- Summary: Vàng dẫn điện tốt, \"trơ\" chỉ là khó phản ứng hóa học.
- Concepts: `lien-ket-kim-loai`, `kim-loai-dan-dien`, `chat-tro`
- Prerequisite lessons (from the concept graph): `nguyen-tu-electron`, `bang-tuan-hoan`
- Textbook / citation sources: hoa 10; hoa 9; ly 7
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

#### 5. `phan-ung-hoa-hoc`: Phản ứng hóa học và bảo toàn khối lượng / Chemical reactions and conservation of mass (s1, new)

- Summary: Nguyên tử chỉ được sắp xếp lại, không mất đi: cân bằng phương trình hóa học.
- Concepts: `chat-va-hon-hop`, `phan-ung-hoa-hoc`
- Prerequisite lessons (from the concept graph): `nguyen-tu-electron`
- Textbook / citation sources: hoa 8
- Core ideas: (1) Chất tinh khiết có tính chất nhất định; hỗn hợp trộn nhiều chất và tách được bằng cách vật lí. (2) Đơn chất chỉ có một nguyên tố, hợp chất có từ hai nguyên tố trở lên. (3) Phản ứng hóa học tạo chất mới: chỉ sắp xếp lại nguyên tử. (4) Vì số nguyên tử mỗi nguyên tố không đổi nên khối lượng được bảo toàn. (5) Cân bằng phương trình là làm số nguyên tử hai vế bằng nhau bằng cách thêm hệ số (không đổi chỉ số).
- Key numeric facts (5 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `pu-tinh-khiet-nuoc-soi` = 100 °C; `pu-khong-khi-oxi` = 21 %; `pu-khong-khi-nito` = 78 %
- Scene concept: "Cân bằng phương trình". Pick one reaction with buttons (from the dataset: `h2-o2`, `mg-o2`, `n2-h2`, `al-o2`, `p-o2`, `ch4-o2`, six buttons, labels from dataset names via `ctx.tx`). Each formula has coefficient +/- buttons (use `ctx.ui.buttons` pairs or a slider 1..9 per species; at most 4 species). The left and right sides show atom balls as `InstancedMesh` grouped per molecule (spheres coloured per element from `ctx.palette` roles, molecules arranged in a row on a "tray" box); a balance beam (box pivot, tilts ...
- Sim module and test: `web/static/assets/sim/reaction.js`, `tests/sim/reaction.test.mjs`; implementer SOW `sow-r3-03-hoa-phan-ung-mol.md`.

#### 6. `mol-va-tinh-toan-hoa-hoc`: Mol và tính toán hóa học / The mole and chemical calculations (s1, new)

- Summary: Mol là cách đếm nguyên tử bằng cách cân; chất hết trước quyết định lượng sản phẩm.
- Concepts: `mol`, `tinh-theo-pthh`
- Prerequisite lessons (from the concept graph): `phan-ung-hoa-hoc`
- Textbook / citation sources: hoaB 8 18; hoaB 8 19; hoaB 8 22
- Core ideas: (1) Mol là "tá" của nhà hóa học: 1 mol = 6,02 × 10²³ hạt. (2) Khối lượng mol (g/mol) bằng khối lượng phân tử tính bằng đơn vị, tính từ khối lượng nguyên tử của bảng tuần hoàn. (3) Chuyển đổi: n = m / M ; n = V / 22,4 (ở điều kiện tiêu chuẩn) ; n = N / N_A. (4) Hệ số phương trình là tỉ lệ số mol; từ đó tính khối lượng chất cần dùng hay thu được. (5) Chất hết trước quyết định lượng sản phẩm.
- Key numeric facts (7 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `ml-na` = 6.02e+23 mol⁻¹; `ml-the-tich-mol` = 22.4 L/mol; `ml-the-tich-phong` = 24 L/mol; `ml-khoi-luong-mol` = 18 g/mol; `ml-n-hat-nuoc` = 18 g
- Scene concept: "Cân khối lượng, đếm mol". Pick a reaction (buttons: `h2-o2`, `mg-o2`, `ch4-o2`, `c-o2`, `n2-h2`, `p-o2`) and set the amount of the first reactant with a slider (0.5 to 6 mol, step 0.5; a scene choice) and of the second (0.5 to 6 mol). The scene shows the **reactants** as piles of spheres (one sphere = 1 mol, `InstancedMesh`) on a pan scale (a box balance) with the grams from `massFromMoles` as a readout; the **products** appear as piles after pressing "Phản ứng" (animate from `t` over 2 s: reactant piles shrink, ...
- Sim module and test: `web/static/assets/sim/stoich.js`, `tests/sim/stoich.test.mjs`; implementer SOW `sow-r3-03-hoa-phan-ung-mol.md`.

#### 7. `oxi-khong-khi-su-chay`: Oxi, không khí và sự cháy / Oxygen, air and combustion (s1, new)

- Summary: Không khí có khoảng 21 % oxi; cháy là phản ứng của chất với oxi.
- Concepts: `oxi-va-oxit`, `su-chay`
- Prerequisite lessons (from the concept graph): `phan-ung-hoa-hoc`
- Textbook / citation sources: hoa 8
- Core ideas: (1) Oxi là khí không màu, không mùi, nặng hơn không khí một chút, duy trì sự cháy và sự sống; chiếm 1/5 thể tích không khí. (2) Oxi hợp với hầu hết các nguyên tố tạo oxit (oxit bazơ của kim loại, oxit axit của phi kim). (3) Sự cháy là phản ứng với oxi tỏa nhiệt và phát sáng; cháy trong oxi mạnh hơn trong không khí vì không khí chỉ có 21 % oxi. (4) Cháy cần ba điều kiện; dập lửa là bỏ một điều kiện. (5) Sự oxi hóa chậm (gỉ sắt, hô hấp) cũng là phản ứng với oxi nhưng không phát sáng.
- Key numeric facts (8 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `ox-oxi-khong-khi` = 21 %; `ox-nito-khong-khi` = 78 %; `ox-oxi-long` = -183 °C; `ox-khoi-luong-mol-oxi` = 32 g/mol; `ox-the-tich-mol-phong` = 24 L/mol; `ox-p-do` = 250 °C
- Scene concept: "Đốt trong bình kín". A glass jar upside down over a water trough (transparent cylinder with a water box under it). Controls: slider "Thể tích bình" 0.5 to 5 L (scene choice), buttons to pick fuel (`p-o2`, `mg-o2`, `c-o2`, `h2-o2`, `al-o2`, labels from the dataset name via `ctx.tx`), button "Châm lửa". The jar holds 100 small spheres (`InstancedMesh`): oxygen (accent role) and nitrogen (neutral role) in the ratio of the facts 21 : 78 (rounded counts computed from the facts, rest "khác"); on ignition (animated from ...
- Sim module and test: `web/static/assets/sim/combustion.js`, `tests/sim/combustion.test.mjs`; implementer SOW `sow-r3-04-hoa-oxi-nuoc.md`.

#### 8. `nuoc-va-dung-dich`: Nước và dung dịch / Water and solutions (s2, new)

- Summary: Độ tan, dung dịch bão hòa và nồng độ phần trăm.
- Concepts: `nuoc`, `dung-dich`
- Prerequisite lessons (from the concept graph): `lien-ket-hoa-hoc`, `mol-va-tinh-toan-hoa-hoc`
- Textbook / citation sources: hoa 8
- Core ideas: (1) Nước gồm H và O theo tỉ lệ khối lượng 1:8; phân tử gấp khúc (khoảng 104,5°), có cực nên hòa tan được nhiều chất. (2) Dung dịch = chất tan + dung môi; dung dịch bão hòa là không hòa tan thêm được nữa ở nhiệt độ đó. (3) Độ tan là số gam chất tan trong 100 g nước ở dung dịch bão hòa; với phần lớn chất rắn, nhiệt độ cao thì tan nhiều hơn (KNO₃, đường) nhưng NaCl gần như không đổi. (4) Hạ nhiệt độ dung dịch bão hòa, phần dư kết tinh: cách làm tinh thể và đường phèn. (5) Nồng độ phần trăm cho biết bao nhiêu gam chất tan trong 100 g dung dịch.
- Key numeric facts (14 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `nd-ti-le-h-o` = 8; `nd-khoi-luong-mol-nuoc` = 18 g/mol; `nd-goc-lien-ket` = 104.5 °; `nd-dien-phan-the-tich` = 2; `nd-sol-kno3-20` = 31.6 g/100 g; `nd-sol-kno3-40` = 63.9 g/100 g; `nd-sol-kno3-60` = 110 g/100 g; `nd-sol-kno3-80` = 169 g/100 g
- Scene concept: "Hòa tan và kết tinh". Beaker with 100 g water (fixed). Buttons choose the salt (KNO₃, NaCl, đường). Sliders: "Nhiệt độ" 0 to 80 °C (display range; the curves are interpolated between the fact points, say so), "Chất tan thêm vào" 0 to 300 g. A live solubility curve panel drawn as a `THREE.Line` (T on x, g/100 g on y) through the fact points with a moving dot at the current (T, mass) showing under/over the curve; in the beaker: dissolved solute is a tint of the liquid box (opacity by percent), undissolved solute a ...
- Sim module and test: `web/static/assets/sim/solution.js`, `tests/sim/solution.test.mjs`; implementer SOW `sow-r3-04-hoa-oxi-nuoc.md`.

#### 9. `axit-bazo-muoi`: Axit, bazơ và muối / Acids, bases and salts (s2, existing, unchanged)

- Summary: H⁺, OH⁻, thang pH và phản ứng trung hòa.
- Concepts: `axit-bazo`, `muoi`, `thang-ph`
- Prerequisite lessons (from the concept graph): `nguyen-tu-electron`, `lien-ket-hoa-hoc`
- Textbook / citation sources: hoa 8; hoa 9; hoa 11
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

#### 10. `day-hoat-dong-hoa-hoc`: Dãy hoạt động hóa học / The reactivity series (s2, existing, unchanged)

- Summary: Kim loại nào đẩy được kim loại nào; vì sao vàng đứng cuối.
- Concepts: `day-hoat-dong`
- Prerequisite lessons (from the concept graph): `kim-loai-dan-dien-va-chat-tro`, `axit-bazo-muoi`
- Textbook / citation sources: hoa 9
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

#### 11. `hidrocacbon-va-nhien-lieu`: Hiđrocacbon và nhiên liệu / Hydrocarbons and fuels (s2, new)

- Summary: Metan, etilen, axetilen, benzen và vì sao nhiên liệu thải CO₂.
- Concepts: `hop-chat-huu-co`, `hidrocacbon`, `nhien-lieu`
- Prerequisite lessons (from the concept graph): `lien-ket-hoa-hoc`, `oxi-khong-khi-su-chay`
- Textbook / citation sources: hoa 9; hoa 11
- Core ideas: (1) Hợp chất hữu cơ là hợp chất của cacbon (trừ CO, CO₂, muối cacbonat...); cacbon hóa trị IV nên tạo được mạch dài, mạch vòng. (2) Hiđrocacbon chỉ gồm C và H: metan (liên kết đơn, tứ diện), etilen (liên kết đôi, phẳng), axetilen (liên kết ba, thẳng), benzen (vòng sáu cạnh, C₆H₆). (3) Đốt hiđrocacbon hoàn toàn: sản phẩm là CO₂ và H₂O và tỏa nhiệt; thiếu oxi sinh CO độc và muội than. (4) So sánh nhiên liệu: năng lượng trên mỗi kilôgam = (nhiệt đốt mol / khối lượng mol); hiđro nhiều nhất nhưng khó chứa; CO₂ thải trên mỗi MJ cho biết mức "sạch". (5) Dầu mỏ chưng cất thành khí, xăng, dầu hỏa, dầu diesel, nhựa đường; xăng và dầu là nhiên liệu hóa thạch, đốt thêm CO₂ vào khí quyển.
- Key numeric facts (10 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `hc-hoa-tri-c` = 4; `hc-kk-mol` = 29 g/mol; `hc-goc-metan` = 109.5 °; `hc-goc-etilen` = 120 °; `hc-goc-axetilen` = 180 °; `hc-dh-metan` = 890.3 kJ/mol; `hc-dh-etanol` = 1367 kJ/mol; `hc-dh-octan` = 5470 kJ/mol
- Scene concept: two modes. "Phân tử": buttons CH₄, C₂H₄, C₂H₂, C₆H₆; the molecule drawn with sphere atoms (C neutral dark, H light) and cylinder bonds (double and triple drawn as 2 or 3 parallel thin cylinders) from `molecule`; slider "Xoay"; readout formula, molar mass from the dataset, bond type, and the measured angle label. "Nhiên liệu": five buttons (hiđro, metan, etanol, octan, cacbon); slider "Lượng nhiên liệu" 0 to 10 kg (scene range); a kettle (cylinder) with 20 °C water; readouts: energy (MJ), kilograms of 20→100 °C ...
- Sim module and test: `web/static/assets/sim/hydrocarbon.js`, `tests/sim/hydrocarbon.test.mjs`; implementer SOW `sow-r3-10-hoa-hidrocacbon-can-bang.md`.

#### 12. `toc-do-phan-ung-va-can-bang`: Tốc độ phản ứng và cân bằng hóa học / Reaction rate and chemical equilibrium (s3, new)

- Summary: Phản ứng nhanh chậm do đâu, và vì sao nhiều phản ứng dừng ở trạng thái cân bằng.
- Concepts: `toc-do-phan-ung`, `can-bang-hoa-hoc`
- Prerequisite lessons (from the concept graph): `phan-ung-hoa-hoc`, `mol-va-tinh-toan-hoa-hoc`
- Textbook / citation sources: hoa 10
- Core ideas: (1) Phản ứng xảy ra khi các hạt va chạm đủ mạnh (đạt năng lượng hoạt hóa) và đúng hướng. (2) Nồng độ cao, diện tích bề mặt lớn, nhiệt độ cao, chất xúc tác: làm số va chạm hiệu quả tăng nên phản ứng nhanh hơn. (3) Tăng 10 °C làm tốc độ tăng 2 đến 4 lần; vì sao: một phần nhỏ phân tử vượt ngưỡng năng lượng tăng rất nhanh (Arrhenius). (4) Nhiều phản ứng thuận nghịch (⇌): đến lúc tốc độ thuận bằng nghịch thì đạt cân bằng; K_c = [HI]² / ([H₂][I₂]) không đổi ở một nhiệt độ. (5) Nguyên lí Lơ Sa-tơ-li-ê: thêm chất tham gia thì cân bằng dịch sang phải, bớt sản phẩm cũng vậy; chất xúc tác không làm dịch chuyển cân bằng, chỉ giúp đến cân bằng nhanh hơn.
- Key numeric facts (7 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `tc-van-hoff-min` = 2; `tc-van-hoff-max` = 4; `tc-nhiet-do-phong` = 298 K; `tc-k-hi` = 50
- Scene concept: two modes. "Va chạm": a box with about 60 particles (`InstancedMesh`; two colours A and B), controls: slider "Nhiệt độ" 273 to 373 K (display range), slider "Số hạt (nồng độ)" 20 to 100 percent of max, button "Thêm chất xúc tác" (lowers Eₐ from a base 70 kJ/mol to 50: **scene choices stated in the caption**), a speed proxy from `rateRatio`; particles bounce (positions from `t`, no accumulation), effective collisions flash and turn the pair into product colour at a rate proportional to the computed relative rate ...
- Sim module and test: `web/static/assets/sim/kinetics.js`, `tests/sim/kinetics.test.mjs`; implementer SOW `sow-r3-10-hoa-hidrocacbon-can-bang.md`.

#### 13. `oxi-hoa-khu-va-pin-dien`: Oxi hóa – khử và pin điện hóa / Redox and electrochemical cells (s3, new)

- Summary: Electron chuyển từ chất khử sang chất oxi hóa; pin Zn–Cu cho 1,10 V.
- Concepts: `oxi-hoa-khu`, `pin-dien-hoa`, `dien-phan`
- Prerequisite lessons (from the concept graph): `nguyen-tu-electron`, `phan-ung-hoa-hoc`, `day-hoat-dong-hoa-hoc`, `dong-dien-va-dien-tro` (Vật)
- Textbook / citation sources: hoa 10; hoa 12
- Core ideas: (1) Oxi hóa – khử là sự chuyển electron; số oxi hóa theo dõi electron. (2) Kim loại có thế điện cực chuẩn E° thấp (K, Na, Zn) dễ nhường electron; thế cao (Cu, Ag, Au) khó. (3) Hai kim loại khác nhau nối với dây dẫn và cầu muối tạo pin: E = E°(+) − E°(−); Zn–Cu: 0,34 − (−0,76) = 1,10 V. (4) Điện phân: dòng điện từ ngoài ép phản ứng không tự xảy ra. (5) Định luật Fa-ra-đây: 1 A chạy 965 s qua dung dịch Cu²⁺ mạ lên 0,32 g đồng (m = 64 × 1 × 965 / (2 × 96 500)).
- Key numeric facts (6 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `or-pin-daniell` = 1.1 V; `or-faraday` = 96500 C/mol
- Scene concept: two modes. "Pin": two beakers (cylinders, translucent liquid) joined by a salt bridge (arched tube) and a wire with a bulb (sphere) and a voltmeter bar; choose the left and right metal from the dataset (buttons for the 11 rows or at most 6: K and Na are excluded because they react with water, Au kept; the list is Mg, Al, Zn, Fe, Pb, Cu, Ag, Au: 8 buttons, **scene choice**); the cathode/anode are assigned by `electrodes`, the anode plate shrinks and the cathode plate grows over time at the rate of the current ...
- Sim module and test: `web/static/assets/sim/electrochem.js`, `tests/sim/electrochem.test.mjs`; implementer SOW `sow-r3-15-ly-hat-nhan-hoa-pin.md`.

#### 14. `ancol-axit-este`: Ancol, axit hữu cơ và este / Alcohols, organic acids and esters (s3, new)

- Summary: Rượu etylic, giấm ăn và mùi thơm của este.
- Concepts: `ancol`, `axit-cacboxylic`, `este-lipit`
- Prerequisite lessons (from the concept graph): `axit-bazo-muoi`, `hidrocacbon-va-nhien-lieu`
- Textbook / citation sources: hoa 9; hoa 11; hoa 12
- Core ideas: (1) Ancol có nhóm –OH; etanol C₂H₅OH, sôi 78,3 °C, tan tốt trong nước, cháy tỏa nhiệt, là thành phần của rượu bia (độ rượu: mL etanol trong 100 mL). (2) Axit cacboxylic có nhóm –COOH; axit axetic có trong giấm ăn (khoảng 5 %). (3) Axit + ancol ⇌ este + nước: este hóa thuận nghịch, tới cân bằng K_c = 4 thì 1 mol : 1 mol cho tối đa 2/3 mol este (66,7 %); dư ancol hoặc rút nước thì hiệu suất cao hơn (Lơ Sa-tơ-li-ê). (4) Chất béo là este của glixerol; xà phòng hóa tạo xà phòng. (5) Este cho mùi thơm của trái cây và hương liệu.
- Key numeric facts (9 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `ae-etanol-soi` = 78.3 °C; `ae-etanol-ti-khoi` = 800 kg/m³; `ae-do-ruou` = 40 %; `ae-giam` = 5 %; `ae-este-hoa` = 4; `ae-hieu-suat` = 66.7 %
- Scene concept: two modes. "Rượu bia và giấm": slider "Độ rượu" 0 to 70 % (scene range) with a bottle (cylinder + neck) of 750 mL (scene constant): the liquid column shows ethanol (amber) at the bottom and water above with proportions from `ethanolVolume`; readouts mL ethanol, grams (`ethanolMass` with the 0.8 fact), moles (`ethanolMoles`) and a note that ethanol boils at 78.3 °C (fact) vs water 100 °C with a thermometer bar. "Este hóa": sliders for initial mol of acetic acid, ethanol (0 to 3) and a toggle "Rút nước ra"; the ...
- Sim module and test: `web/static/assets/sim/ester.js`, `tests/sim/ester.test.mjs`; implementer SOW `sow-r3-21-hoa-ancol-polime.md`.

#### 15. `polime-va-vat-lieu`: Polime và vật liệu / Polymers and materials (s3, new)

- Summary: Nối hàng nghìn mắt xích thành nhựa, cao su và tơ.
- Concepts: `polime`, `vat-lieu-polime`
- Prerequisite lessons (from the concept graph): `hidrocacbon-va-nhien-lieu`
- Textbook / citation sources: hoa 9; hoa 12
- Core ideas: (1) Polime là phân tử khổng lồ nối từ n mắt xích giống nhau (monome): M = n × M(mắt xích); PE n cỡ hàng nghìn nên M cỡ hàng chục nghìn. (2) Các loại: PE, PP (đồ nhựa, túi), PS (xốp), cao su, tơ; chỉ khác mắt xích và cách nối. (3) Mạch thẳng cho chất dẻo nhiệt (nóng chảy được, tái chế), mạch nối ngang cho cao su (đàn hồi) và nhựa cứng không nóng chảy; mức nối ngang tăng thì vật liệu từ mềm đến cứng. (4) Polime bền nên tồn tại trong môi trường hàng trăm năm; thế giới sản xuất 381 triệu tấn năm 2015 nhưng chỉ 9 % tái chế. (5) Tiết kiệm, tái sử dụng và phân loại là cách giảm rác thải nhựa.
- Key numeric facts (8 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `pl-pe` = 28 g/mol; `pl-pp` = 42 g/mol; `pl-ps` = 104 g/mol; `pl-cao-su` = 68 g/mol; `pl-san-xuat` = 3.81e+11 kg; `pl-tai-che` = 9 %
- Scene concept: two modes. "Mạch polime": choose a monomer (PE, PP, PS, cao su; molecule drawn as a few spheres and the repeated unit in a bracket) and slider "Số mắt xích n" 1 to 2000 (log feel; scene range); the chain drawn as a random coil of `min(n, 400)` beads on a `THREE.Line`/spheres (`InstancedMesh`) from `chainCoil` with seed 1 (each drawn bead = `n/min(n,400)` units when n > 400, label); readouts M = n × M(mắt xích) with `ctx.num`, the RMS end-to-end size relative to the bond length, and the world production fact in kg ...
- Sim module and test: `web/static/assets/sim/polymer.js`, `tests/sim/polymer.test.mjs`; implementer SOW `sow-r3-21-hoa-ancol-polime.md`.

### Sinh học (Biology): 16 lessons (2 existing, 14 new)

| # | slug | vi | en | stage | status |
|---|---|---|---|---|---|
| 1 | `phan-tu-cua-su-song` | Phân tử của sự sống | The molecules of life | s1 | new |
| 2 | `te-bao` | Tế bào | The cell | s1 | existing |
| 3 | `van-chuyen-qua-mang` | Vận chuyển qua màng tế bào | Transport across the cell membrane | s1 | new |
| 4 | `enzim-va-atp` | Enzim và ATP | Enzymes and ATP | s2 | new |
| 5 | `quang-hop` | Quang hợp | Photosynthesis | s2 | new |
| 6 | `ho-hap-te-bao` | Hô hấp tế bào | Cellular respiration | s2 | new |
| 7 | `phan-bao` | Nguyên phân và giảm phân | Mitosis and meiosis | s2 | new |
| 8 | `adn-di-truyen` | ADN và di truyền | DNA and heredity | s2 | existing |
| 9 | `gen-protein-va-dot-bien` | Từ gen đến prôtêin và đột biến | From gene to protein, and mutation | s2 | new |
| 10 | `thuc-vat-nuoc-va-khoang` | Cây hút nước và thoát hơi nước | How plants move water | s2 | new |
| 11 | `tieu-hoa-va-dinh-duong` | Tiêu hóa và dinh dưỡng | Digestion and nutrition | s2 | new |
| 12 | `tuan-hoan-va-ho-hap` | Tuần hoàn và hô hấp | Circulation and breathing | s2 | new |
| 13 | `than-kinh-va-giac-quan` | Thần kinh và giác quan | Nerves and the senses | s2 | new |
| 14 | `vi-sinh-vat-va-mien-dich` | Vi sinh vật, virut và miễn dịch | Microbes, viruses and immunity | s3 | new |
| 15 | `tien-hoa` | Tiến hóa và chọn lọc tự nhiên | Evolution and natural selection | s3 | new |
| 16 | `he-sinh-thai` | Hệ sinh thái và quần thể | Ecosystems and populations | s3 | new |

#### 1. `phan-tu-cua-su-song`: Phân tử của sự sống / The molecules of life (s1, new)

- Summary: Đường, béo, đạm và axit nuclêic: bốn họ phân tử xây nên cơ thể.
- Concepts: `nguyen-to-co-the`, `phan-tu-sinh-hoc`
- Prerequisite lessons (from the concept graph): `nguyen-tu-electron` (Hóa), `lien-ket-hoa-hoc` (Hóa)
- Textbook / citation sources: sinh 10
- Core ideas: (1) Cơ thể sống được xây chủ yếu từ bốn nguyên tố C, H, O, N (96 % khối lượng); nước chiếm khoảng 70 % tế bào. (2) Bốn nhóm đại phân tử: cacbohiđrat (đường), lipit (mỡ, dầu), prôtêin, axit nuclêic (ADN, ARN). (3) Đại phân tử là chuỗi dài nối từ các mắt xích nhỏ giống nhau hoặc gần giống: đường đơn, axit amin, nuclêôtit. (4) Mỗi mối nối là một phản ứng ngưng tụ mất 1 phân tử nước; khối lượng chuỗi n mắt xích = n × khối lượng mắt xích − (n − 1) × 18. (5) Thứ tự các mắt xích quyết định chức năng: 20 axit amin cho vô số prôtêin.
- Key numeric facts (10 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `pt-oxi` = 65 %; `pt-cacbon` = 18 %; `pt-hidro` = 10 %; `pt-nito` = 3 %; `pt-chno` = 96 %; `pt-nuoc-te-bao` = 70 %; `pt-20-axit-amin` = 20; `pt-4-nucleotit` = 4
- Scene concept: two modes (buttons). Mode "Cơ thể": slider "Khối lượng cơ thể" 30 to 120 kg (scene choice); a tall stacked column (boxes, `ctx.plastic`, one box per element O, C, H, N, other) with heights from the four facts and the remainder = 100 − 96; readouts the kg of each element for the chosen body mass. Mode "Nối chuỗi": choose a family with buttons (Đường: glucôzơ, Prôtêin: three amino acids glycine `C2H5NO2`, alanine `C3H7NO2`, serine `C3H7NO3`, ADN: four nucleotide letters as coloured beads without a formula) and press ...
- Sim module and test: `web/static/assets/sim/biopolymer.js`, `tests/sim/biopolymer.test.mjs`; implementer SOW `sow-r3-05-sinh-phan-tu-mang.md`.

#### 2. `te-bao`: Tế bào / The cell (s1, existing, unchanged)

- Summary: Đơn vị nhỏ nhất của sự sống và các bào quan.
- Concepts: `te-bao`, `bao-quan`
- Prerequisite lessons (from the concept graph): none
- Textbook / citation sources: sinh 6; sinh 8; sinh 10
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

#### 3. `van-chuyen-qua-mang`: Vận chuyển qua màng tế bào / Transport across the cell membrane (s1, new)

- Summary: Nước đi qua màng bằng thẩm thấu: tế bào căng lên hay teo lại tùy nước muối.
- Concepts: `mang-te-bao`, `khuech-tan-tham-thau`
- Prerequisite lessons (from the concept graph): `te-bao`
- Textbook / citation sources: sinh 10
- Core ideas: (1) Màng sinh chất bao quanh tế bào và chỉ cho một số chất đi qua (thấm chọn lọc). (2) Khuếch tán: phân tử tự chuyển động nhiệt nên đi từ nơi đông sang nơi thưa, không tốn năng lượng. (3) Thẩm thấu là khuếch tán của nước qua màng: nước đi về phía dung dịch đậm đặc hơn. (4) Ưu trương, đẳng trương, nhược trương: tế bào teo, giữ nguyên hay phồng (hồng cầu trong nước cất sẽ vỡ). (5) Vận chuyển chủ động đi ngược chiều nồng độ và tốn ATP (bơm Na–K).
- Key numeric facts (7 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `vc-do-day-mang` = 1e-08 m; `vc-hong-cau` = 7e-06 m; `vc-bom-na-k` = 3; `vc-muoi-sinh-ly` = 0.9 %; `vc-nong-do-mau` = 0.3 mol/L
- Scene concept: two modes. Mode "Khuếch tán": a box divided by a membrane wall (thin box with holes, `ctx.plastic`), 200 small spheres (`InstancedMesh`) moving as `stepWalkers` (3D positions with the 1D logic along x, y z random jiggle); slider "Độ thấm của màng" 0 to 1 and button "Thả chất tan vào bên trái"; a small bar pair shows left and right counts. Mode "Hồng cầu": a disc-like cell (scaled sphere, `ctx.plastic`, outlined) in a bath; slider "Nồng độ NaCl của dung dịch" 0 to 2 % (display range) mapped with ...
- Sim module and test: `web/static/assets/sim/osmosis.js`, `tests/sim/osmosis.test.mjs`; implementer SOW `sow-r3-05-sinh-phan-tu-mang.md`.

#### 4. `enzim-va-atp`: Enzim và ATP / Enzymes and ATP (s2, new)

- Summary: Enzim là chất xúc tác của cơ thể; ATP là đồng tiền năng lượng.
- Concepts: `enzim`, `atp`
- Prerequisite lessons (from the concept graph): `phan-tu-cua-su-song`
- Textbook / citation sources: sinh 10
- Core ideas: (1) Enzim là prôtêin xúc tác: làm phản ứng nhanh hàng triệu lần mà không bị dùng hết. (2) Mỗi enzim chỉ vừa với một cơ chất (khóa và chìa); hình dạng bị hỏng thì mất tác dụng. (3) Nhiệt độ, pH và nồng độ cơ chất quyết định tốc độ: có nhiệt độ và pH tối ưu; cơ chất nhiều thì tốc độ tăng rồi bão hòa vì enzim hết chỗ trống. (4) ATP là "đồng tiền năng lượng" của tế bào: thủy phân ATP → ADP + Pi giải phóng 7,3 kcal/mol, rồi tế bào nạp lại ADP thành ATP. (5) Sốt cao nguy hiểm vì enzim bắt đầu biến tính.
- Key numeric facts (9 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `ez-nhiet-do-toi-uu` = 37 °C; `ez-ph-pepsin` = 2; `ez-ph-amilaza` = 7; `ez-ph-tripsin` = 8; `ez-q10` = 2; `ez-nhiet-bien-tinh` = 47 °C; `ez-atp-nang-luong` = 7.3 kcal/mol; `ez-atp-nhom-photphat` = 3
- Scene concept: (three buttons): "Enzim và cơ chất": an enzyme (a torus or a rounded box with a notch, `ctx.plastic`) and 30 substrate pieces (`InstancedMesh`) drifting; slider "Cơ chất [S]" 0 to 20 (arbitrary units, scene choice); the number of substrate pieces and the **speed readout** from `michaelisMenten` (Km = 4 units scene choice), a small curve (`THREE.Line`) of v against S with a dot. "Nhiệt độ và pH": choose the enzyme (pepsin, amilaza, tripsin; optimum pH from the three facts, optimum T from `ez-nhiet-do-toi-uu`); ...
- Sim module and test: `web/static/assets/sim/enzyme.js`, `tests/sim/enzyme.test.mjs`; implementer SOW `sow-r3-07-sinh-enzim-quang-hop.md`.

#### 5. `quang-hop`: Quang hợp / Photosynthesis (s2, new)

- Summary: Cây biến CO₂, nước và ánh sáng thành đường và oxi.
- Concepts: `quang-hop`, `yeu-to-quang-hop`
- Prerequisite lessons (from the concept graph): `te-bao`, `enzim-va-atp`
- Textbook / citation sources: sinh 6; sinh 10; sinh 11
- Core ideas: (1) Lục lạp của lá dùng ánh sáng để biến CO₂ và H₂O thành glucôzơ và oxi: 6CO₂ + 6H₂O → C₆H₁₂O₆ + 6O₂. (2) Cân khối lượng: 264 g CO₂ + 108 g H₂O → 180 g glucôzơ + 192 g O₂ (tính từ khối lượng mol). (3) Diệp lục hấp thụ đỏ và xanh tím nhất, ít hấp thụ lục nên lá xanh. (4) Tốc độ quang hợp phụ thuộc ánh sáng, CO₂, nhiệt độ; nhân tố thiếu nhất quyết định (nguyên tắc nhân tố giới hạn). (5) Quang hợp là nguồn oxi của khí quyển và là gốc của hầu hết chuỗi thức ăn.
- Key numeric facts (7 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `qh-co2-khong-khi` = 0.04 %; `qh-glucozo-mol` = 180 g/mol; `qh-diep-luc-do` = 662 nm; `qh-diep-luc-xanh` = 430 nm; `qh-xanh-luc` = 550 nm; `qh-san-pham` = 6
- Scene concept: an aquatic plant in a flask (Elodea: a few green planes/cylinders, `ctx.plastic`) with a lamp mesh at the left. Mode 1 "Nhân tố giới hạn": sliders "Ánh sáng" 0 to 100 %, "CO₂" 0 to 100 %, "Nhiệt độ" 5 to 45 °C (scene ranges; Ik, ck, Topt are scene choices stated in the caption); bubbles (`InstancedMesh` of 40 spheres rising from the plant, emission rate ∝ rate, animated from `t`), a three-bar chart of the three responses with the lowest bar highlighted and the text "Nhân tố giới hạn: ..." Mode 2 "Màu ánh sáng": ...
- Sim module and test: `web/static/assets/sim/photosynthesis.js`, `tests/sim/photosynthesis.test.mjs`; implementer SOW `sow-r3-07-sinh-enzim-quang-hop.md`.

#### 6. `ho-hap-te-bao`: Hô hấp tế bào / Cellular respiration (s2, new)

- Summary: Tế bào đốt đường với oxi để tạo ATP.
- Concepts: `ho-hap-te-bao`, `len-men`
- Prerequisite lessons (from the concept graph): `te-bao`, `enzim-va-atp`
- Textbook / citation sources: sinh 10; sinh 11
- Core ideas: (1) Hô hấp tế bào: C₆H₁₂O₆ + 6O₂ → 6CO₂ + 6H₂O + năng lượng; năng lượng được "đóng gói" vào ATP. (2) Ba giai đoạn: đường phân (tế bào chất), chu trình Crep và chuỗi chuyền electron (ti thể); phần lớn ATP sinh ra ở chuỗi chuyền electron và cần oxi. (3) Sách giáo khoa nói 38 ATP, đo hiện nay khoảng 30–32; hiệu suất thu năng lượng khoảng 40 % (38 × 7,3 / 686 ≈ 0,40) và phần còn lại thành nhiệt (giữ ấm cơ thể). (4) Không có oxi: lên men chỉ cho 2 ATP (men rượu tạo rượu etylic và CO₂, cơ tạo axit lactic). (5) Vì vậy cơ thể cần thở: oxi quyết định hiệu quả khai thác năng lượng gấp khoảng 19 lần (38 / 2).
- Key numeric facts (8 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `hh-glucozo-nang-luong` = 686 kcal/mol; `hh-atp-sach` = 38; `hh-atp-hien-nay` = 31; `hh-atp-nang-luong` = 7.3 kcal/mol; `hh-duong-phan` = 2; `hh-len-men` = 2; `hh-glucozo-mol` = 180 g/mol; `hh-len-men-ruou` = 2
- Scene concept: a cell cut-away: cytoplasm (translucent sphere) with one mitochondrion (capsule with a folded inner surface drawn as a few nested rings). Controls: slider "Glucôzơ" 0 to 360 g (scene choice), buttons "Có oxi" / "Không có oxi" (second one shows the ethanol path) and a toggle "ATP: sách giáo khoa 38 / hiện nay 31". Pressing "Chạy" animates (from `t`, 4 s) glucose spheres entering, O₂ spheres entering the mitochondrion (only aerobic), then ATP beads (`InstancedMesh`, capped at 100 beads, each bead = a fixed number of ...
- Sim module and test: `web/static/assets/sim/respiration.js`, `tests/sim/respiration.test.mjs`; implementer SOW `sow-r3-08-sinh-ho-hap-phan-bao.md`.

#### 7. `phan-bao`: Nguyên phân và giảm phân / Mitosis and meiosis (s2, new)

- Summary: Một tế bào thành hai tế bào giống hệt; giảm phân tạo ra giao tử.
- Concepts: `nhiem-sac-the`, `phan-bao`
- Prerequisite lessons (from the concept graph): `te-bao`
- Textbook / citation sources: sinh 9; sinh 10
- Core ideas: (1) ADN cuộn cùng prôtêin thành nhiễm sắc thể; mỗi loài có số 2n riêng (người 46, ruồi giấm 8, gà 78); số nhiễm sắc thể không liên quan đến độ "tiến hóa". (2) Nhiễm sắc thể xếp thành cặp tương đồng, một từ bố một từ mẹ. (3) Nguyên phân: 1 → 2 tế bào 2n giống hệt, dùng để lớn lên và thay tế bào. (4) Giảm phân: 1 → 4 tế bào n, tạo giao tử; thụ tinh ghép hai giao tử n thành 2n. (5) Mỗi cặp phân li ngẫu nhiên nên một người tạo được 2²³ ≈ 8,4 triệu loại giao tử (chưa kể trao đổi chéo): đó là nguồn của sự đa dạng.
- Key numeric facts (10 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `pb-nguoi-2n` = 46; `pb-nguoi-n` = 23; `pb-ruoi-giam` = 8; `pb-dau-ha-lan` = 14; `pb-ngo` = 20; `pb-tinh-tinh` = 48; `pb-ga` = 78; `pb-nguyen-phan` = 2
- Scene concept: a cell (translucent sphere, `ctx.plastic` + outline) containing chromosomes as capsules, **pairs coloured by origin** (maternal accent, paternal secondary). Buttons choose the species (ruồi giấm, đậu Hà Lan, ngô, người; from the facts; a drawn cap of 8 pairs: for 23 pairs draw 8 pairs only and say so in a label; counts shown are the true ones) and the process ("Nguyên phân" / "Giảm phân"). Buttons "Kì trước" / "Kì sau" step through `stages`; the capsule positions for each stage are laid out by simple rules: ...
- Sim module and test: `web/static/assets/sim/division.js`, `tests/sim/division.test.mjs`; implementer SOW `sow-r3-08-sinh-ho-hap-phan-bao.md`.

#### 8. `adn-di-truyen`: ADN và di truyền / DNA and heredity (s2, existing, unchanged)

- Summary: Xoắn kép, cặp bazơ A–T, G–X và quy luật Menđen.
- Concepts: `adn`, `di-truyen-mendel`
- Prerequisite lessons (from the concept graph): `te-bao`
- Textbook / citation sources: sinh 9; sinh 12
- Existing lesson: no change of text, facts or scene in R3, except link labels and cross-links added by SOW 30.

#### 9. `gen-protein-va-dot-bien`: Từ gen đến prôtêin và đột biến / From gene to protein, and mutation (s2, new)

- Summary: Ba bazơ mã hóa một axit amin; đổi một bazơ có thể đổi cả prôtêin.
- Concepts: `ma-di-truyen`, `phien-ma-dich-ma`, `dot-bien-gen`
- Prerequisite lessons (from the concept graph): `phan-tu-cua-su-song`, `phan-bao`, `adn-di-truyen`
- Textbook / citation sources: sinhB 12 1; sinh 9; sinhB 12 2; sinhB 12 4; sinhB 12 5; sinhB 12 6
- Core ideas: (1) Gen là đoạn ADN mã hóa một prôtêin (hay ARN); thông tin đi theo chiều ADN → mARN → prôtêin. (2) Mã di truyền là bộ ba: 64 bộ ba, 61 mã hóa 20 axit amin (thoái hóa), 3 kết thúc, 1 mở đầu AUG. (3) Phiên mã chép ADN thành mARN (T thành U); dịch mã đọc mARN theo từng bộ ba để nối axit amin. (4) Đột biến gen là thay đổi trình tự bazơ: thay thế (có thể đồng nghĩa, sai nghĩa hoặc vô nghĩa), thêm hoặc mất một bazơ (làm lệch khung đọc, thay đổi toàn bộ phần sau). (5) Đột biến nhiễm sắc thể (thừa, thiếu cả một nhiễm sắc thể như hội chứng Đao) thay đổi số lượng gen; một bazơ thay đổi cũng đủ gây bệnh: hồng cầu hình liềm.
- Key numeric facts (10 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `gp-bo-ba` = 64; `gp-bo-ba-ket-thuc` = 3; `gp-thoai-hoa` = 61; `gp-tan-so-dot-bien-min` = 1e-06; `gp-tan-so-dot-bien-max` = 0.0001; `gp-hbb-do-dai` = 146; `gp-hbb-vi-tri` = 6; `gp-down` = 47
- Scene concept: a ribbon of the first 12 codons (36 bases) of HBB as three rows: DNA (coloured small spheres A, T, G, C in 4 `ctx.palette` roles), mRNA (U instead of T), and amino-acid beads (larger spheres, one per codon, colour by amino acid class, 3-letter text label via `ctx.addLabel` for the **selected** bead only). Controls: slider "Vị trí bazơ" 1 to 36, buttons "A", "T", "G", "X" (C) to substitute, "Thêm bazơ" (inserts A at the position), "Mất bazơ" (deletes it), "Hoàn tác", and a button "Hồng cầu hình liềm" (substitution ...
- Sim module and test: `web/static/assets/sim/codon.js`, `tests/sim/codon.test.mjs`; implementer SOW `sow-r3-13-sinh-gen-tien-hoa.md`.

#### 10. `thuc-vat-nuoc-va-khoang`: Cây hút nước và thoát hơi nước / How plants move water (s2, new)

- Summary: Rễ hút nước, lá thoát hơi nước qua khí khổng.
- Concepts: `re-hut-nuoc`, `thoat-hoi-nuoc`
- Prerequisite lessons (from the concept graph): `van-chuyen-qua-mang`, `quang-hop`
- Textbook / citation sources: sinh 6; sinh 11
- Core ideas: (1) Rễ hút nước nhờ lông hút bằng thẩm thấu; nước và muối đi lên theo mạch gỗ. (2) Động lực chính kéo nước lên là thoát hơi nước ở lá: nước bay hơi ở khí khổng "kéo" cả cột nước nhờ lực dính giữa các phân tử nước (thuyết lực hút – lực dính). (3) Một cột nước chỉ có thể được **đẩy** lên cao nhất p₀/(ρ·g) ≈ 10,3 m bằng áp suất khí quyển; cây cao hàng chục mét nên nước phải bị **kéo** (cột nước ở trạng thái căng). (4) Khoảng 98 % nước hút vào thoát qua lá: thoát hơi làm mát lá và đưa khoáng lên; khí khổng cân bằng giữa lấy CO₂ và mất nước. (5) Thoát hơi mạnh khi trời khô nóng, thiếu hơi nước (độ thiếu hụt hơi nước lớn) và khí khổng mở.
- Key numeric facts (6 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `tn-thoat-hoi` = 98 %; `tn-cay-cao` = 112 m; `tn-hoi-nuoc-tetens` = 0.6108 kPa
- Scene concept: a plant (stem cylinder, leaves as flattened ellipsoids, roots as thin branching cylinders under a soil box) with a visible xylem tube (a translucent cylinder up the stem) filled with water-sphere markers (`InstancedMesh`) moving upward at a speed ∝ the transpiration rate (animated from `t`). Two modes. "Cột nước": slider "Chiều cao ngọn" 1 to 120 m (scene range); a side-by-side straw demo: a straw column that only reaches `maxSuctionHeight` (bar) vs the tree height bar; readouts of the tension required, ratio to ...
- Sim module and test: `web/static/assets/sim/transpiration.js`, `tests/sim/transpiration.test.mjs`; implementer SOW `sow-r3-19-sinh-than-kinh-thuc-vat.md`.

#### 11. `tieu-hoa-va-dinh-duong`: Tiêu hóa và dinh dưỡng / Digestion and nutrition (s2, new)

- Summary: Enzim cắt thức ăn thành phân tử nhỏ; 1 g đường, đạm, béo cho bao nhiêu năng lượng.
- Concepts: `he-tieu-hoa`, `dinh-duong`
- Prerequisite lessons (from the concept graph): `phan-tu-cua-su-song`, `enzim-va-atp`, `ho-hap-te-bao`
- Textbook / citation sources: sinh 8
- Core ideas: (1) Thức ăn phải được cắt nhỏ (cơ học: nhai, nhào trộn; hóa học: enzim) thành các phân tử nhỏ tới mức đi qua được thành ruột. (2) Mỗi chặng một enzim và một môi trường: miệng (amilaza, pH 7) cắt tinh bột; dạ dày (pepsin, pH 2) cắt prôtêin; ruột non (pH 8, enzim tụy, mật nhũ tương hóa mỡ) hoàn tất mọi thứ. (3) Chất dinh dưỡng được hấp thụ ở ruột non (đường, axit amin vào máu; mỡ vào bạch huyết), ruột già hút nước. (4) Gluxit 4,3, prôtêin 4,1, lipit 9,3 kcal/g: năng lượng bữa ăn = tổng khối lượng từng chất nhân với số kcal/g. (5) Nhu cầu năng lượng gồm chuyển hóa cơ sở (nghỉ) và hoạt động; ăn nhiều hơn dùng thì tích mỡ.
- Key numeric facts (8 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `td-gluxit` = 4.3 kcal/g; `td-protein` = 4.1 kcal/g; `td-lipit` = 9.3 kcal/g; `td-ruot-non` = 3 m; `td-ph-da-day` = 2; `td-ph-nuoc-bot` = 7; `td-ph-ruot` = 8
- Scene concept: two modes. "Ống tiêu hóa": a stylised tube (a path of cylinders and a stomach ellipsoid, mouth, stomach, small intestine as a coiled tube made from a `THREE.TubeGeometry` along a helix, large intestine) with a travelling bolus (sphere) animated from `t` over 12 s; three buttons choose the food type: "Tinh bột (cơm)", "Prôtêin (thịt, trứng)", "Mỡ (dầu)". The bolus changes colour (large chunk → small pieces, drawn as 1, then 4, then 12 small spheres) at the stage where its enzyme acts: tinh bột broken in the mouth ...
- Sim module and test: `web/static/assets/sim/nutrition.js`, `tests/sim/nutrition.test.mjs`; implementer SOW `sow-r3-14-sinh-tieu-hoa-tuan-hoan.md`.

#### 12. `tuan-hoan-va-ho-hap`: Tuần hoàn và hô hấp / Circulation and breathing (s2, new)

- Summary: Tim bơm máu, phổi đổi khí: mỗi phút cơ thể lấy bao nhiêu oxi.
- Concepts: `tuan-hoan-mau`, `ho-hap-nguoi`
- Prerequisite lessons (from the concept graph): `te-bao`, `van-chuyen-qua-mang`, `ho-hap-te-bao`
- Textbook / citation sources: sinh 8
- Core ideas: (1) Tim là máy bơm bốn ngăn (hai tâm nhĩ, hai tâm thất); mỗi chu kì 0,8 s. (2) Lưu lượng tim = nhịp tim × thể tích mỗi lần bóp = 75 × 70 mL ≈ 5,25 L/phút: gần bằng cả lượng máu 5 L, nên toàn bộ máu qua tim khoảng một lần mỗi phút. (3) Hai vòng tuần hoàn: nhỏ (phổi) nhận oxi, lớn đưa oxi đến mọi tế bào và mang CO₂ về. (4) Thở là đưa khí ra vào phổi (500 mL × 16 lần = 8 L/phút); oxi và CO₂ trao đổi ở phế nang bằng khuếch tán qua màng rất mỏng (khí thở ra còn 16 % oxi, có 4 % CO₂). (5) Vận động làm nhịp tim và nhịp thở tăng để cung cấp thêm oxi cho cơ.
- Key numeric facts (11 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `th-nhip-tim` = 75 min⁻¹; `th-chu-ky-tim` = 0.8 s; `th-the-tich-bom` = 70 mL; `th-luong-mau` = 5 L; `th-hai-vong` = 2; `th-nhip-tho` = 16 min⁻¹; `th-khi-luu-thong` = 500 mL; `th-o2-hit-vao` = 21 %
- Scene concept: two modes. "Tim và máu": four chambers (spheres/ellipsoids, `ctx.plastic`, two blue-ish for oxygen-poor side and two red-ish for oxygen-rich side, using palette roles) joined by tubes in a figure-eight (pulmonary loop to a lung icon, systemic loop to a body icon); the chambers pulse (scale) according to `phase`; 60 blood particles (`InstancedMesh`) travel along the two loops, colour switching blue/red at lungs/body; slider "Nhịp tim" 50 to 180 min⁻¹ (scene range) and button "Chạy bộ" sets 150 and stroke 90 mL ...
- Sim module and test: `web/static/assets/sim/circulation.js`, `tests/sim/circulation.test.mjs`; implementer SOW `sow-r3-14-sinh-tieu-hoa-tuan-hoan.md`.

#### 13. `than-kinh-va-giac-quan`: Thần kinh và giác quan / Nerves and the senses (s2, new)

- Summary: Nơron truyền xung điện; bao miêlin làm tín hiệu nhanh hơn hàng chục lần.
- Concepts: `no-ron`, `he-than-kinh`
- Prerequisite lessons (from the concept graph): `te-bao`, `nguyen-tu-electron` (Hóa)
- Textbook / citation sources: sinh 8; sinh 11
- Core ideas: (1) Nơron là tế bào dài truyền tín hiệu điện: thân, sợi nhánh nhận tin, sợi trục dẫn đi (có thể có bao miêlin). (2) Màng nghỉ có hiệu điện thế −70 mV do bơm Na–K và ion K⁺ rò ra; kích thích đủ mạnh mở kênh Na⁺, điện thế vọt lên +30 mV rồi kênh K⁺ kéo về: một xung dài khoảng 1 ms. (3) Xung "tất cả hoặc không có gì": kích thích yếu không cho xung, mạnh hơn không cho xung to hơn mà cho xung dày hơn. (4) Bao miêlin làm xung nhảy cóc nhanh 100 m/s so với 1 m/s: một sợi dài 1 m dẫn trong 10 ms so với 1 s. (5) Phản xạ là phản ứng tự động qua cung 5 bộ phận; thời gian đáp ứng được cộng từ các đoạn dây dẫn và khớp thần kinh; giác quan (mắt, tai) biến ánh sáng, âm thanh thành xung.
- Key numeric facts (7 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `nk-dien-the-nghi` = -0.07 V; `nk-dien-the-dong` = 0.03 V; `nk-nguong` = -0.055 V; `nk-toc-do-bao-myelin` = 100 m/s; `nk-toc-do-khong-bao` = 1 m/s; `nk-cung-phan-xa` = 5; `nk-mo-hinh` = -0.065 V
- Scene concept: two modes. "Xung thần kinh": a neuron drawn as a soma (sphere), dendrites (a few thin cylinders) and an axon (long tube of cylinders with myelin sheaths as small capsules when "Bao miêlin" is on); button "Kích thích" runs `hodgkinHuxley` (slider "Cường độ kích thích" 0 to 30 µA/cm², scene range) and a pulse travels along the axon (a bright ring moving at a **display** speed, ratio myelin : no myelin = the facts' ratio), while a graph panel (`THREE.Line`) draws V(t) from the model with the −70 mV and +30 mV facts ...
- Sim module and test: `web/static/assets/sim/neuron.js`, `tests/sim/neuron.test.mjs`; implementer SOW `sow-r3-19-sinh-than-kinh-thuc-vat.md`.

#### 14. `vi-sinh-vat-va-mien-dich`: Vi sinh vật, virut và miễn dịch / Microbes, viruses and immunity (s3, new)

- Summary: Vi khuẩn nhân đôi mỗi 20 phút; vắc xin giúp cơ thể sẵn sàng.
- Concepts: `vi-khuan`, `virus`, `mien-dich`
- Prerequisite lessons (from the concept graph): `te-bao`, `adn-di-truyen`, `tuan-hoan-va-ho-hap`
- Textbook / citation sources: sinh 10; sinh 8
- Core ideas: (1) Vi khuẩn là tế bào nhân sơ, phân đôi (20 phút) nên tăng theo cấp số nhân: sau 10 giờ từ 1 con thành 2³⁰ ≈ 10⁹ con nếu đủ thức ăn. (2) Virut không phải tế bào, nhỏ hơn vi khuẩn cỡ 20 lần, phải mượn máy móc của tế bào chủ để nhân lên. (3) Cơ thể có hàng rào (da, niêm mạc), miễn dịch không đặc hiệu (thực bào, sốt) và miễn dịch đặc hiệu (kháng thể, tế bào nhớ). (4) Vắc xin tập cho hệ miễn dịch "nhớ" mầm bệnh trước. (5) Dịch lan nhanh hay chậm phụ thuộc R₀; khi tỉ lệ người miễn dịch vượt 1 − 1/R₀ thì dịch tự tắt (miễn dịch cộng đồng); kháng sinh diệt vi khuẩn chứ không diệt virut.
- Key numeric facts (7 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `vs-thoi-gian-the-he` = 20 min; `vs-kich-thuoc-vi-khuan` = 2e-06 m; `vs-kich-thuoc-virut` = 1e-07 m
- Scene concept: two modes. "Vi khuẩn nhân lên": a petri dish (flat cylinder); slider "Thời gian" 0 to 10 h (scene range); colonies drawn as small spheres (`InstancedMesh`, cap 300; one drawn sphere stands for `n/300` bacteria when n is larger; label `each-dot`), the exact count shown with `ctx.sci` from `bacteriaCount` (generation time from `vs-thoi-gian-the-he`); a log-scale bar; a toggle "Có kháng sinh" halves the growth? **No** (not a fact); instead a toggle "Thức ăn hết sau 6 giờ" (scene choice) that plateaus the count. "Dịch ...
- Sim module and test: `web/static/assets/sim/infection.js`, `tests/sim/infection.test.mjs`; implementer SOW `sow-r3-20-sinh-vi-sinh-sinh-thai.md`.

#### 15. `tien-hoa`: Tiến hóa và chọn lọc tự nhiên / Evolution and natural selection (s3, new)

- Summary: Biến dị, chọn lọc và tần số alen thay đổi qua các thế hệ.
- Concepts: `chon-loc-tu-nhien`, `di-truyen-quan-the`, `bang-chung-tien-hoa`
- Prerequisite lessons (from the concept graph): `adn-di-truyen`, `gen-protein-va-dot-bien`
- Textbook / citation sources: sinh 9; sinh 12
- Core ideas: (1) Biến dị di truyền (đột biến, tổ hợp gen) làm cá thể khác nhau. (2) Chọn lọc tự nhiên: kiểu hình thích nghi hơn để lại nhiều con hơn nên tần số alen thay đổi qua các thế hệ: tiến hóa là sự thay đổi tần số alen trong quần thể. (3) Hácđi–Vanbéc: nếu không có lực nào tác động thì tần số alen và kiểu gen không đổi: đó là "mốc không" để đo tiến hóa; từ tần số bệnh q² ta tính được tần số người mang gen 2pq (xơ nang: q = 0,02 và 2pq ≈ 4 %). (4) Ngoài chọn lọc, quần thể nhỏ còn thay đổi ngẫu nhiên (phiêu bạt di truyền). (5) Bằng chứng: hóa thạch, giải phẫu so sánh, ADN (người và tinh tinh giống 98,7 %); Trái Đất 4,54 tỉ năm, sự sống 3,5 tỉ năm, người hiện đại 300 000 năm.
- Key numeric facts (7 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `tv-xo-nang` = 0.0004; `tv-nguoi-tinh-tinh` = 98.7 %; `tv-tuoi-trai-dat` = 4.54e+09 y; `tv-su-song-dau-tien` = 3.5e+09 y; `tv-homo-sapiens` = 300000 y
- Scene concept: two modes. "Quần thể qua các thế hệ": a population grid of 100 small sphere "individuals" coloured by genotype (`InstancedMesh`: three colours AA, Aa, aa drawn according to `genotypes(q)` at the current generation); sliders "Tần số alen lặn q₀" 0.05 to 0.95, "Kích thước quần thể" 10 to 1000 (a scene range; label "∞" at the right end meaning no drift), "Chọn lọc chống aa (s)" 0 to 0.5, button "Chạy 100 thế hệ" which draws five seeded replicates as coloured lines of q against generation (`THREE.Line`, fixed seeds 1 ...
- Sim module and test: `web/static/assets/sim/popgen.js`, `tests/sim/popgen.test.mjs`; implementer SOW `sow-r3-13-sinh-gen-tien-hoa.md`.

#### 16. `he-sinh-thai`: Hệ sinh thái và quần thể / Ecosystems and populations (s3, new)

- Summary: Năng lượng giảm khoảng 10 % mỗi bậc; thú và mồi lên xuống theo chu kì.
- Concepts: `he-sinh-thai`, `nang-luong-sinh-thai`, `quan-the-sinh-vat`
- Prerequisite lessons (from the concept graph): `quang-hop`, `ho-hap-te-bao`, `nang-luong` (Vật)
- Textbook / citation sources: sinh 9; sinh 12
- Core ideas: (1) Hệ sinh thái = quần xã sinh vật + môi trường; thực vật biến ánh sáng thành chất hữu cơ (quang hợp), động vật ăn, vi sinh vật phân giải trả khoáng cho đất. (2) Năng lượng đi một chiều qua chuỗi thức ăn và hao hụt khoảng 90 % ở mỗi bậc nên có tháp năng lượng: 10 000 kcal ở cỏ chỉ còn 10 kcal ở bậc 4; vật chất thì tuần hoàn. (3) Vì vậy chuỗi dài chỉ 4 đến 5 bậc; ăn thực vật tiết kiệm năng lượng hơn ăn thịt. (4) Quần thể tăng theo hàm logistic: nhanh rồi chững ở K (sức chứa). (5) Thú – mồi dao động tuần hoàn; cân bằng sinh thái dễ bị phá nếu mất một mắt xích.
- Key numeric facts (6 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `st-10-phan-tram` = 10 %; `st-so-bac` = 5; `st-hien-qua` = 5
- Scene concept: three modes. "Tháp năng lượng": the stacked pyramid of 5 boxes (width ∝ energy at the log scale? **linear** widths make the top invisible: use width ∝ log10 energy and say so) with slider "Năng lượng cỏ" 1000 to 100 000 kcal (scene range) and "Hiệu suất truyền" 5 to 20 % (the default is the fact `st-10-phan-tram`); readouts energy per level (`energyAtLevel`), number of viable levels (`trophicLevels`, minimum viable energy 1 kcal is a scene choice). "Quần thể": the logistic curve (`THREE.Line`) with moving dot; ...
- Sim module and test: `web/static/assets/sim/ecology.js`, `tests/sim/ecology.test.mjs`; implementer SOW `sow-r3-20-sinh-vi-sinh-sinh-thai.md`.

### Địa lý (Geography): 14 lessons (0 existing, 14 new)

| # | slug | vi | en | stage | status |
|---|---|---|---|---|---|
| 1 | `he-mat-troi` | Trái Đất trong Hệ Mặt Trời | The Earth in the Solar System | s1 | new |
| 2 | `ban-do-va-toa-do` | Bản đồ, kinh độ và vĩ độ | Maps, longitude and latitude | s1 | new |
| 3 | `trai-dat-tu-quay` | Trái Đất tự quay: ngày đêm và múi giờ | Earth's rotation: day, night and time zones | s1 | new |
| 4 | `trai-dat-quay-mat-troi-mua` | Trái Đất quanh Mặt Trời và bốn mùa | The Earth's orbit and the four seasons | s1 | new |
| 5 | `kien-tao-mang` | Cấu tạo Trái Đất và kiến tạo mảng | Earth's structure and plate tectonics | s2 | new |
| 6 | `dong-dat-va-nui-lua` | Động đất và núi lửa | Earthquakes and volcanoes | s2 | new |
| 7 | `khi-quyen` | Khí quyển: nhiệt độ và áp suất theo độ cao | The atmosphere: temperature and pressure with height | s2 | new |
| 8 | `khi-hau-va-dai-khi-hau` | Khí hậu và các đới khí hậu | Climate and climate zones | s2 | new |
| 9 | `vong-tuan-hoan-nuoc` | Vòng tuần hoàn nước, sông và đại dương | The water cycle, rivers and oceans | s2 | new |
| 10 | `thuy-trieu-va-dong-bien` | Thủy triều và dòng biển | Tides and ocean currents | s2 | new |
| 11 | `dat-va-sinh-quyen` | Đất và các đới sinh thái | Soils and biomes | s3 | new |
| 12 | `dan-so-va-do-thi` | Dân số và đô thị hóa | Population and urbanisation | s3 | new |
| 13 | `bien-doi-khi-hau` | Hiệu ứng nhà kính và tài nguyên | The greenhouse effect and resources | s3 | new |
| 14 | `thien-nhien-viet-nam` | Thiên nhiên Việt Nam | The natural geography of Vietnam | s3 | new |

#### 1. `he-mat-troi`: Trái Đất trong Hệ Mặt Trời / The Earth in the Solar System (s1, new)

- Summary: Tám hành tinh quay quanh Mặt Trời: càng xa càng đi chậm.
- Concepts: `he-mat-troi`
- Prerequisite lessons (from the concept graph): none
- Textbook / citation sources: dia 6; dia 10
- Core ideas: (1) Hệ Mặt Trời: một ngôi sao (Mặt Trời), 8 hành tinh và các thiên thể nhỏ; Mặt Trời nắm gần hết khối lượng nên các hành tinh quay quanh nó. (2) Trái Đất là hành tinh thứ ba, cách Mặt Trời 1 AU; ánh sáng mất khoảng 8 phút 19 giây để tới nơi (tính từ AU và tốc độ ánh sáng). (3) Hành tinh càng xa càng đi chậm và vòng càng dài: định luật Kê-ple, T² = a³ (T năm, a AU). (4) Quỹ đạo gần tròn, tốc độ trung bình v = 2πa / T. (5) Khoảng cách trong vũ trụ lớn đến mức dùng AU và năm ánh sáng thay cho km.
- Key numeric facts (7 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `hm-au` = 1.5e+11 m; `hm-ban-kinh-trai-dat` = 6.37e+06 m; `hm-duong-kinh-mat-troi` = 1.39e+09 m; `hm-nam` = 365.25 d; `hm-giay-ngay` = 86400 s; `hm-so-hanh-tinh` = 8; `hm-khoi-luong-mat-troi` = 99.86 %
- Scene concept: top-down view of the Sun (emissive-looking sphere via `ctx.plastic('accent')`, no lights) and eight planet spheres from the dataset; orbit rings as thin `THREE.Line` loops; planets move with `positionAt` (animation time from `t`, a time-scale slider "1 giây = 0.5 đến 20 năm", scene choice; the pose at `update(0, t)` uses the current `t`). Toggle button "Thang tỉ lệ": `linear` / `compressed` (default compressed, explained in the caption). Click-free selection by buttons (eight planets, names from dataset via ...
- Sim module and test: `web/static/assets/sim/orbit.js`, `tests/sim/orbit.test.mjs`; implementer SOW `sow-r3-06-dia-he-mat-troi-ban-do.md`.

#### 2. `ban-do-va-toa-do`: Bản đồ, kinh độ và vĩ độ / Maps, longitude and latitude (s1, new)

- Summary: Mỗi nơi trên Trái Đất có một địa chỉ gồm hai con số; bản đồ thu nhỏ theo tỉ lệ.
- Concepts: `toa-do-dia-li`, `ti-le-ban-do`
- Prerequisite lessons (from the concept graph): none
- Textbook / citation sources: dia 6; dia 10
- Core ideas: (1) Vị trí trên Trái Đất cho bằng hai số: vĩ độ (từ xích đạo, 0° đến 90°) và kinh độ (từ kinh tuyến gốc, 0° đến 180°). (2) Mỗi độ vĩ tuyến dài khoảng 111 km; mỗi độ kinh tuyến ngắn dần về phía cực (nhân với cos của vĩ độ). (3) Đường ngắn nhất giữa hai điểm trên mặt cầu là cung tròn lớn, trông cong trên bản đồ phẳng. (4) Tỉ lệ bản đồ 1 : N nghĩa là 1 cm trên giấy bằng N cm ngoài thực tế. (5) Bản đồ phẳng luôn méo ít nhiều vì không thể trải mặt cầu ra mặt phẳng.
- Key numeric facts (7 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `bd-ban-kinh` = 6.37e+06 m; `bd-chu-vi-xich-dao` = 4.01e+07 m; `bd-vi-do-cuc` = 90 °; `bd-kinh-do-max` = 180 °; `bd-1-do-vi-do` = 111000 m; `bd-ha-noi-hcm` = 1.14e+06 m; `bd-ti-le-1-trieu` = 10000 m
- Scene concept: a globe (sphere with `ctx.plastic`, graticule lines every 30° as thin `THREE.Line` loops, the equator and the Greenwich meridian drawn a little brighter) that the user can rotate with two sliders "Xoay ngang" and "Xoay dọc" (view rotation, no OrbitControls). Place markers from the dataset (small spheres, label at most 6 via `ctx.addLabel`). Two button groups pick place A and place B (names via `ctx.tx`); the great circle between them is drawn as a `THREE.Line` just above the surface; readouts: lat/lon of both ...
- Sim module and test: `web/static/assets/sim/geo.js`, `tests/sim/geo.test.mjs`; implementer SOW `sow-r3-06-dia-he-mat-troi-ban-do.md`.

#### 3. `trai-dat-tu-quay`: Trái Đất tự quay: ngày đêm và múi giờ / Earth's rotation: day, night and time zones (s1, new)

- Summary: Mỗi giờ Trái Đất quay 15°: đó là lí do có 24 múi giờ.
- Concepts: `trai-dat-tu-quay`, `mui-gio`
- Prerequisite lessons (from the concept graph): `he-mat-troi`, `ban-do-va-toa-do`
- Textbook / citation sources: dia 6; diaB 10 5
- Core ideas: (1) Trái Đất tự quay một vòng quanh trục trong khoảng 24 giờ, từ tây sang đông; nửa hướng về Mặt Trời là ban ngày, nửa kia là ban đêm. (2) Quay đều nên mỗi giờ quay 15°; tốc độ ở xích đạo gần 465 m/s nhưng ta không cảm thấy vì mọi thứ cùng chuyển động. (3) Giờ Mặt Trời địa phương = UTC + kinh độ / 15 (kinh độ đông dương): Hà Nội 105,85°Đ chênh Gren-uých khoảng 7 giờ 3 phút. (4) Chia thành 24 múi giờ để cả múi dùng một giờ chung: giờ múi = UTC + số múi; Việt Nam là UTC+7. (5) Đường đổi ngày quanh kinh tuyến 180° để "ngày mới" bắt đầu ở một chỗ cố định.
- Key numeric facts (8 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `tq-chu-ky` = 86164 s; `tq-ngay-mat-troi` = 86400 s; `tq-toc-do-xich-dao` = 465 m/s; `tq-goc-moi-gio` = 15 °; `tq-so-mui-gio` = 24; `tq-viet-nam` = 7 h; `tq-doi-ngay` = 180 °
- Scene concept: a globe (sphere, 64 × 32 segments, vertex colours recomputed when the controls change from `sunElevation`: day = light surface colour, night = dark, with a smooth twilight over −6° to 0°) with graticule lines each 30°, the rotation axis as a thin cylinder, and the Sun direction shown by a small sun sphere far on +x. Controls: slider "Giờ UTC" 0 to 24 h step 0.25, slider "Ngày trong năm" 1 to 365 (default 80), button "Chạy một ngày" (auto-advance UTC from `t`, 12 s per day, can be paused), place buttons from the ...
- Sim module and test: `web/static/assets/sim/?`, `tests/sim/?.test.mjs`; implementer SOW `sow-r3-11-dia-quay-mua.md`.

#### 4. `trai-dat-quay-mat-troi-mua`: Trái Đất quanh Mặt Trời và bốn mùa / The Earth's orbit and the four seasons (s1, new)

- Summary: Trục nghiêng 23,5° làm ngày dài ngắn khác nhau và tạo ra các mùa.
- Concepts: `trai-dat-quanh-mat-troi`, `bon-mua`
- Prerequisite lessons (from the concept graph): `trai-dat-tu-quay`
- Textbook / citation sources: dia 6; dia 10
- Core ideas: (1) Trái Đất quay quanh Mặt Trời một vòng hết 365,25 ngày trên quỹ đạo gần tròn; trục nghiêng 23,44° và không đổi hướng. (2) Mùa do độ nghiêng, **không** do khoảng cách: tháng 1 Trái Đất gần Mặt Trời nhất (1,471 × 10¹¹ m) mà bán cầu Bắc đang mùa đông. (3) Bán cầu nào nghiêng về phía Mặt Trời thì tia nắng chiếu gần thẳng đứng hơn và ngày dài hơn, nên nóng hơn. (4) Ngày dài theo vĩ độ và mùa: xích đạo luôn 12 giờ; trong vòng cực có ngày hoặc đêm 24 giờ. (5) Mốc: xuân phân và thu phân (ngày đêm bằng nhau), hạ chí và đông chí; Mặt Trời ở thiên đỉnh giữa hai chí tuyến.
- Key numeric facts (8 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `ts-chu-ky` = 365.25 d; `ts-nghieng-truc` = 23.44 °; `ts-cuc-can-nhat` = 1.47e+11 m; `ts-cuc-vien-nhat` = 1.52e+11 m; `ts-chi-tuyen` = 23.44 °; `ts-vong-cuc` = 66.56 °; `ts-ngay-dai-ha-noi` = 13.3 h
- Scene concept: orbit view from above and slightly tilted: Sun at the centre (sphere), Earth as a globe (sphere with day-side shading by vertex colours from `sunElevation` at a fixed UTC of 12 h, i.e. the sub-solar longitude 0 facing the sun: compute shading directly from the Sun direction vector instead for this scene: lit if `dot(normal, toSun) > 0`), tilt axis arrow with constant direction, the orbit as a ring. Slider "Ngày trong năm" 1 to 365 moves Earth with angle `2π (N − 3)/365.25` (display scale: orbit radius is a scene ...
- Sim module and test: `web/static/assets/sim/?`, `tests/sim/?.test.mjs`; implementer SOW `sow-r3-11-dia-quay-mua.md`.

#### 5. `kien-tao-mang`: Cấu tạo Trái Đất và kiến tạo mảng / Earth's structure and plate tectonics (s2, new)

- Summary: Vỏ Trái Đất vỡ thành các mảng trôi vài xentimét mỗi năm.
- Concepts: `cau-tao-trai-dat`, `kien-tao-mang`
- Prerequisite lessons (from the concept graph): `he-mat-troi`
- Textbook / citation sources: dia 6; diaB 10 7
- Core ideas: (1) Trái Đất như quả trứng: vỏ rất mỏng (5 đến 70 km) so với bán kính 6371 km, manti dày đến 2900 km, lõi ngoài lỏng, lõi trong rắn. (2) Vỏ và phần trên manti tạo thạch quyển cứng, vỡ thành mảng nổi trên lớp manti mềm. (3) Các mảng trôi vài xentimét mỗi năm (bằng tốc độ móng tay mọc); cộng dồn hàng chục triệu năm thành hàng nghìn kilômét. (4) Ranh giới tách ra tạo đáy đại dương mới; hội tụ tạo núi và hố sâu; chuyển dạng gây đứt gãy. (5) Hầu hết núi lửa và động đất nằm dọc ranh giới các mảng.
- Key numeric facts (9 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `kt-ban-kinh` = 6.37e+06 m; `kt-vo-mong` = 5000 m; `kt-vo-day` = 70000 m; `kt-manti` = 2.9e+06 m; `kt-loi-ngoai` = 5.1e+06 m; `kt-so-mang` = 7; `kt-toc-do-dai-tay-duong` = 2.5 cm/y; `kt-toc-do-thai-binh-duong` = 7 cm/y
- Scene concept: two modes. "Lát cắt Trái Đất": a quarter-cut globe made of concentric spherical shells (`SphereGeometry` with `thetaLength` cut, `ctx.plastic` per layer colour, thicknesses to scale from the facts; the crust is thin: draw it with an outline so it stays visible); slider "Độ sâu" 0 to 6371 km (a pointer sphere moves inward) and readout of the layer from `layerAt` and the depth as fraction of the radius; label names of the layers. "Ranh giới mảng": a cross-section of two plates (boxes sliding on a mantle box) with ...
- Sim module and test: `web/static/assets/sim/earth.js`, `tests/sim/earth.test.mjs`; implementer SOW `sow-r3-16-dia-kien-tao-dong-dat.md`.

#### 6. `dong-dat-va-nui-lua`: Động đất và núi lửa / Earthquakes and volcanoes (s2, new)

- Summary: Đo hiệu thời gian giữa sóng P và sóng S để tìm tâm động đất.
- Concepts: `song-dia-chan`, `nui-lua`
- Prerequisite lessons (from the concept graph): `kien-tao-mang`, `song-va-am-thanh` (Vật)
- Textbook / citation sources: dia 6; dia 10; ext(Stein & Wysession)
- Core ideas: (1) Động đất là sự giải phóng đột ngột năng lượng khi đá dọc đứt gãy trượt; sóng địa chấn lan đi mọi hướng. (2) Sóng P nhanh (6 km/s), sóng S chậm (3,5 km/s); trạm đo thấy S đến sau P: Δt càng lớn càng xa; khoảng cách d = Δt·v_P·v_S / (v_P − v_S) ≈ 8,4 km mỗi giây Δt. (3) Ba trạm vẽ ba vòng tròn, giao nhau tại tâm động đất. (4) Độ lớn tính theo lôga: hơn nhau 1 độ là biên độ 10 lần và năng lượng khoảng 32 lần; hơn nhau 2 độ là 1000 lần năng lượng. (5) Động đất và núi lửa tập trung ở ranh giới mảng, nhất là Vành đai lửa Thái Bình Dương.
- Key numeric facts (7 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `dn-song-p` = 6000 m/s; `dn-song-s` = 3500 m/s; `dn-thang-do` = 31.6; `dn-vanh-dai-lua-dong-dat` = 90 %; `dn-vanh-dai-lua-nui-lua` = 75 %
- Scene concept: two modes. "Tìm tâm động đất": a top-down map (a flat plane 300 km square, grid) with three station markers (cones) at fixed positions and a **hidden** epicentre drawn from a seeded list of 5 positions (button "Động đất mới" cycles them; button "Hiện đáp án" shows it); each station has a seismogram strip (a `THREE.Line` from `seismogram`) with the P and S arrivals marked; the user reads Δt with the slider "Hiệu thời gian S − P" **for each station** (three sliders, 0 to 40 s) and the scene draws a ring of radius ...
- Sim module and test: `web/static/assets/sim/seismo.js`, `tests/sim/seismo.test.mjs`; implementer SOW `sow-r3-16-dia-kien-tao-dong-dat.md`.

#### 7. `khi-quyen`: Khí quyển: nhiệt độ và áp suất theo độ cao / The atmosphere: temperature and pressure with height (s2, new)

- Summary: Lên cao 1000 m, nhiệt độ giảm khoảng 6 °C và không khí loãng dần.
- Concepts: `khi-quyen`, `nhiet-do-theo-do-cao`
- Prerequisite lessons (from the concept graph): `he-mat-troi`, `ap-suat-va-luc-day` (Vật)
- Textbook / citation sources: dia 6; dia 10
- Core ideas: (1) Khí quyển là lớp không khí quanh Trái Đất, giữ lại nhờ trọng lực: 78 % nitơ, 21 % oxi, khoảng 1 % khác; phần lớn khối lượng nằm trong tầng đối lưu (8 đến 16 km). (2) Áp suất giảm theo độ cao vì cột không khí phía trên mỏng đi: p = p₀·(T/T₀)^(g·M / R·L). (3) Trong tầng đối lưu nhiệt độ giảm khoảng 6 °C mỗi km vì mặt đất là nguồn nóng chính; trên đỉnh Ê-vơ-rét còn khoảng 288 − 53 = 235 K. (4) Thời tiết (mây, mưa, gió) xảy ra ở tầng đối lưu; không khí ẩm bốc lên nguội dần, hơi nước ngưng tụ thành mây ở độ cao khoảng 125 m × (T − T_sương). (5) Lên cao thì loãng: trên đỉnh Ê-vơ-rét áp suất khoảng 1/3, vì vậy leo núi cần bình oxi.
- Key numeric facts (8 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `kq-nito` = 78 %; `kq-oxi` = 21 %; `kq-doi-luu-xich-dao` = 16000 m; `kq-doi-luu-cuc` = 8000 m; `kq-giam-nhiet` = 6 °C/km; `kq-nhiet-be-mat` = 288 K; `kq-everest` = 8849 m; `kq-day-may` = 125 m/°C
- Scene concept: a vertical column (tall box, translucent, with coloured layer slabs: tầng đối lưu thickness from the facts, with the troposphere top at the equatorial value by default and a button "Cực" to switch to 8 km; layers above drawn but not to scale: say so) and a mountain silhouette (cone) with Everest marked at `kq-everest`. Slider "Độ cao" 0 to 30 km (scene range) moves a balloon (sphere); live readouts: temperature (`temperatureAt` with surface T from the slider "Nhiệt độ mặt đất" 0 to 40 °C, a scene range, tropopause ...
- Sim module and test: `web/static/assets/sim/atmosphere.js`, `tests/sim/atmosphere.test.mjs`; implementer SOW `sow-r3-17-dia-khi-quyen-khi-hau.md`.

#### 8. `khi-hau-va-dai-khi-hau`: Khí hậu và các đới khí hậu / Climate and climate zones (s2, new)

- Summary: Góc chiếu của Mặt Trời quyết định nhiệt đới, ôn đới hay hàn đới.
- Concepts: `buc-xa-mat-troi`, `khi-hau`
- Prerequisite lessons (from the concept graph): `trai-dat-quay-mat-troi-mua`, `khi-quyen`
- Textbook / citation sources: dia 10; ext(Kopp & Lean); dia 6; dia 7
- Core ideas: (1) Mặt Trời cung cấp gần như toàn bộ năng lượng của khí hậu: 1361 W/m² ngoài khí quyển, trung bình một phần tư (340 W/m²) trên toàn bề mặt, sau đó 30 % bị phản xạ. (2) Lượng nắng một ngày ở một nơi phụ thuộc vĩ độ và mùa, qua góc cao Mặt Trời và độ dài ngày: tính từ độ lệch của Mặt Trời. (3) Xích đạo nhận nhiều nhất và gần như đều quanh năm; cực nhận ít nhất và rất khác nhau giữa hè và đông. (4) Từ đó có ba đới: nóng (nắng gần như thẳng đứng, nóng quanh năm), ôn hòa (bốn mùa rõ rệt), lạnh (nắng xiên, đêm cực). (5) Khí hậu còn bị chi phối bởi gần biển hay xa biển, độ cao, gió và dòng biển (nói bằng lời).
- Key numeric facts (6 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `kh-hang-so-mat-troi` = 1361 W/m²; `kh-albedo` = 0.3; `kh-chia-bon` = 4; `kh-nhiet-doi` = 23.44 °; `kh-on-doi` = 66.56 °
- Scene concept: a globe on the left (vertex colours by the daily mean insolation for the chosen day, a warm to cool ramp from `dailyMean` per latitude band; graticule; the three zones' boundaries drawn as rings at the two fact latitudes with zone names) and a chart on the right (`THREE.Line`): insolation against day of year for the chosen latitude, plus a second faint line for the equator. Controls: slider "Ngày trong năm" 1 to 365 with the four landmark buttons (same day numbers as the seasons scene), slider "Vĩ độ" −90 to 90, ...
- Sim module and test: `web/static/assets/sim/climate.js`, `tests/sim/climate.test.mjs`; implementer SOW `sow-r3-17-dia-khi-quyen-khi-hau.md`.

#### 9. `vong-tuan-hoan-nuoc`: Vòng tuần hoàn nước, sông và đại dương / The water cycle, rivers and oceans (s2, new)

- Summary: Nước bốc hơi, ngưng tụ, rơi xuống rồi trở về biển: bao lâu một vòng.
- Concepts: `vong-tuan-hoan-nuoc`, `dai-duong`
- Prerequisite lessons (from the concept graph): `khi-quyen`
- Textbook / citation sources: dia 6; dia 10
- Core ideas: (1) Mặt Trời làm nước bốc hơi, hơi nước ngưng thành mây rồi rơi xuống; nước chảy về biển: một vòng kín, tổng lượng nước gần như không đổi. (2) Mỗi năm biển bốc hơi 430 nghìn km³ nhưng chỉ nhận lại 390 nghìn km³ mưa; phần thiếu (40 nghìn km³) do gió đưa vào đất liền rồi sông trả về. (3) Thời gian lưu = kho chứa / dòng chảy: hơi nước khí quyển lưu khoảng 9 ngày, đại dương hơn 3000 năm. (4) Đại dương phủ 71 % bề mặt, mặn khoảng 35 g/kg; nước ngọt chỉ 2,5 % tổng nước, phần dễ lấy (sông, hồ) rất nhỏ. (5) Sông bắt nguồn từ mưa và băng tuyết, chảy theo địa hình về biển; lưu vực là vùng đất hứng nước cho một con sông.
- Key numeric facts (10 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `vt-dai-duong-dien-tich` = 71 %; `vt-do-man` = 35 g/kg; `vt-nuoc-ngot` = 2.5 %; `vt-the-tich-dai-duong` = 1.34e+18 m³; `vt-hoi-nuoc-khi-quyen` = 1.27e+13 m³; `vt-bay-hoi-bien` = 4.3e+14 m³/y; `vt-mua-bien` = 3.9e+14 m³/y; `vt-mua-dat-lien` = 1.1e+14 m³/y
- Scene concept: a landscape cross-section (sea plane, a land wedge with a mountain, a river as a tube, clouds as grouped spheres, the Sun) and water parcels (`InstancedMesh` of 120 small blue spheres) travelling along the five arcs (evaporation from sea and land, rain onto sea and land, river back to the sea) with number of parcels on each arc ∝ the flow (labels show the flow in 10³ km³ per year computed from the facts); reservoirs drawn as three boxes (ocean, atmosphere, land) whose heights are log-scaled stocks (say so). ...
- Sim module and test: `web/static/assets/sim/waterbox.js`, `tests/sim/waterbox.test.mjs`; implementer SOW `sow-r3-22-dia-nuoc-thuy-trieu.md`.

#### 10. `thuy-trieu-va-dong-bien`: Thủy triều và dòng biển / Tides and ocean currents (s2, new)

- Summary: Mặt Trăng và Mặt Trời kéo nước biển lên xuống hai lần mỗi ngày.
- Concepts: `thuy-trieu`, `dong-bien`
- Prerequisite lessons (from the concept graph): `trai-dat-quay-mat-troi-mua`, `khi-quyen`, `vong-tuan-hoan-nuoc`, `chuyen-dong-va-luc` (Vật)
- Textbook / citation sources: dia 10; ext(Pugh & Woodworth)
- Core ideas: (1) Lực hút của Mặt Trăng (và Mặt Trời) lên các phần khác nhau của Trái Đất hơi khác nhau, làm nước biển phồng lên hai phía: phía gần Mặt Trăng và phía xa. (2) Lực triều tỉ lệ khối lượng / khoảng cách³: Mặt Trăng gần nên mạnh hơn Mặt Trời khoảng 2,2 lần dù nhẹ hơn rất nhiều; tính từ các sự kiện. (3) Trái Đất quay dưới hai bướu triều nên mỗi nơi có hai lần triều lên mỗi ngày (chu kì 12 giờ 25 phút); tuần trăng 29,53 ngày làm triều cường (cùng chiều Mặt Trời + Mặt Trăng: trăng tròn và không trăng) và triều kém (vuông góc). (4) Biên độ triều thay đổi theo địa hình: ngoài khơi chỉ vài chục cm, vịnh Phân-đi đến 16 m. (5) Dòng biển do gió và quay Trái Đất: lệch phải ở bắc bán cầu; hình thành các vòng hoàn lưu lớn; Gơn-xtrim 2 m/s mang nước ấm lên Bắc Đại Tây Dương.
- Key numeric facts (9 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `tb-khoi-luong-mat-trang` = 7.35e+22 kg; `tb-khoang-cach-mat-trang` = 3.84e+08 m; `tb-khoi-luong-mat-troi` = 1.99e+30 kg; `tb-khoang-cach-mat-troi` = 1.5e+11 m; `tb-chu-ky-trieu` = 12.42 h; `tb-thang-am-lich` = 29.53 d; `tb-bien-do-fundy` = 16 m; `tb-van-toc-vinh` = 2 m/s
- Scene concept: three modes. "Hai bướu triều": top-down Earth (sphere) wrapped by a translucent water ellipsoid elongated toward the Moon (bulge scale from the Moon + Sun tidal ratio, **exaggerated** and stated), the Moon on an orbit ring (slider "Ngày trong tuần trăng" 0 to 29.53 d; phase shown) and the Sun fixed left; a place marker (a small cone on the surface) rotates with Earth (button "Chạy một ngày") and a live height graph. "Triều theo ngày": graph (`THREE.Line`) of `tideHeight` for 30 days with the spring and neap ...
- Sim module and test: `web/static/assets/sim/tide.js`, `tests/sim/tide.test.mjs`; implementer SOW `sow-r3-22-dia-nuoc-thuy-trieu.md`.

#### 11. `dat-va-sinh-quyen`: Đất và các đới sinh thái / Soils and biomes (s3, new)

- Summary: Nhiệt độ và lượng mưa quyết định rừng, đồng cỏ hay hoang mạc.
- Concepts: `tho-nhuong`, `quan-xa-sinh-vat`
- Prerequisite lessons (from the concept graph): `khi-hau-va-dai-khi-hau`
- Textbook / citation sources: dia 10; dia 7; ext(Whittaker)
- Core ideas: (1) Đất = đá bị phong hóa + chất hữu cơ từ sinh vật, hình thành rất chậm bởi khí hậu, địa hình và thời gian. (2) Mặt cắt đất có các tầng; tầng mùn trên cùng là nơi cây lấy dinh dưỡng, dễ bị xói mòn. (3) Nhiệt độ và lượng mưa quyết định kiểu thảm thực vật (đài nguyên, rừng lá kim, rừng ôn đới, thảo nguyên, hoang mạc, rừng mưa nhiệt đới…): đồ thị Whittaker. (4) Đất và sinh vật phân bố theo vĩ độ và độ cao vì khí hậu thay đổi theo vĩ độ và độ cao (link khi-hau-va-dai-khi-hau, khi-quyen). (5) Ba trạm Việt Nam (Hà Nội, Huế, TP. Hồ Chí Minh) cùng thuộc nhóm rừng mưa/rừng nhiệt đới theo mô hình thô, và khác nhau chủ yếu ở lượng mưa.
- Key numeric facts (9 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `sq-toc-do` = 1000 y; `sq-hoang-mac` = 250 mm; `sq-rung-mua` = 2000 mm; `sq-dai-nguyen` = -5 °C; `sq-ha-noi-khi-hau` = 23.5 °C; `sq-hue-khi-hau` = 25.2 °C; `sq-hcm-khi-hau` = 27.1 °C
- Scene concept: two modes. "Mặt cắt đất": a 3D soil block (stacked boxes O, A, B, C with colours and the labels `sq-tang`) with slider "Thời gian (nghìn năm)" 0 to 10 growing the topsoil thickness linearly at the `sq-toc-do` rate (2.5 cm per 1000 y, the 2 to 3 cm midpoint: scene choice, stated), a toggle "Rừng / trơ trụi" where the bare slope loses a layer per step (qualitative, labelled "minh họa"). "Đồ thị Whittaker": a 2D plot (x = nhiệt độ −15 to 30 °C, y = lượng mưa 0 to 4000 mm, drawn as a plane with coloured biome regions ...
- Sim module and test: `web/static/assets/sim/biome.js`, `tests/sim/biome.test.mjs`; implementer SOW `sow-r3-28-dia-sinh-quyen-dan-so.md`.

#### 12. `dan-so-va-do-thi`: Dân số và đô thị hóa / Population and urbanisation (s3, new)

- Summary: Tốc độ tăng dân số và thời gian dân số tăng gấp đôi.
- Concepts: `dan-so`, `do-thi-hoa`
- Prerequisite lessons (from the concept graph): none
- Textbook / citation sources: dia 7; dia 10; dia 12
- Core ideas: (1) Dân số tăng theo tỉ lệ phần trăm mỗi năm là tăng theo cấp số nhân; tăng 1 % mỗi năm thì khoảng 70 năm gấp đôi. (2) Tốc độ tăng = tỉ suất sinh − tỉ suất tử (và di cư); các nước trải qua "quá trình chuyển đổi dân số". (3) Việt Nam tăng từ 53,7 triệu (1979) lên 85,8 triệu (2009); tốc độ tăng mỗi năm giảm dần theo từng kỳ. (4) Đô thị hóa là tỉ lệ dân sống ở thành thị tăng lên cùng công nghiệp hóa: thế giới 54 % (2014), Việt Nam 29,6 % (2009). (5) Dân số đông và tăng nhanh gây sức ép lên tài nguyên và môi trường; tăng chậm lại thì cơ cấu già hơn.
- Key numeric facts (10 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `ds-1979` = 5.37e+07; `ds-1989` = 6.44e+07; `ds-1999` = 7.63e+07; `ds-2009` = 8.58e+07; `ds-the-gioi-7-ti` = 7e+09; `ds-tang-ti-le` = 70; `ds-thanh-thi-vn-2009` = 29.6 %; `ds-thanh-thi-the-gioi-2014` = 54 %
- Scene concept: three parts with buttons. "Điều tra Việt Nam": bars (boxes) for the four census years from the facts with the annual rate between each pair as an arrow label, plus a slider "Thêm năm" projecting forward from 2009 at the 1999–2009 rate up to 2049 (dashed ghost bars, labelled "dự phóng đơn giản, không phải dự báo chính thức"). "Gấp đôi": sliders "Tốc độ tăng r (%)" 0.1 to 4 shows a curve of P(t) (`THREE.Line`) with the doubling time marked and the 70/r estimate beside it, and the line for the Vietnam rate. "Đô thị": ...
- Sim module and test: `web/static/assets/sim/population.js`, `tests/sim/population.test.mjs`; implementer SOW `sow-r3-28-dia-sinh-quyen-dan-so.md`.

#### 13. `bien-doi-khi-hau`: Hiệu ứng nhà kính và tài nguyên / The greenhouse effect and resources (s3, new)

- Summary: Khí nhà kính giữ Trái Đất ấm; tăng CO₂ làm nhiệt độ tăng bao nhiêu.
- Concepts: `hieu-ung-nha-kinh`, `tai-nguyen`
- Prerequisite lessons (from the concept graph): `khi-hau-va-dai-khi-hau`, `nang-luong` (Vật)
- Textbook / citation sources: dia 10; ext(IPCC AR6); dia 12
- Core ideas: (1) Trái Đất nhận nắng (1361 W/m² ở đỉnh khí quyển, chia 4, phản xạ 30 %) và phải thải lại đúng bằng bức xạ hồng ngoại: P = σT⁴ cho 255 K khi không có khí quyển. (2) Thực tế mặt đất ấm 288 K: chênh 33 K do khí nhà kính chặn một phần bức xạ hồng ngoại. (3) Mô hình một lớp khí quyển giải thích hiệu ứng nhưng đơn giản hóa: lớp hấp thụ hoàn toàn cho 303 K (quá cao), hấp thụ một phần (hệ số hấp thụ ≈ 0,77) cho 288 K. (4) CO₂ tăng từ 280 ppm (tiền công nghiệp) lên 410 ppm (2019) tăng cưỡng bức bức xạ ΔF = 5,35 ln(410/280) ≈ 2,04 W/m²; nhiệt độ tăng thêm khoảng λ·ΔF với độ nhạy cân bằng cỡ 0,8 K cho mỗi W/m² (3 K ÷ 3,71), và khí hậu chưa đạt cân bằng nên số đo thực tế (khoảng 1,09 K) thấp hơn. (5) Tài nguyên: tái tạo và không tái tạo; đốt nhiên liệu hóa thạch làm tăng CO₂; giảm khí thải và dùng năng lượng hiệu quả là hướng giải quyết (statement plain, no policy advocacy).
- Key numeric facts (11 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `bk-stefan` = 5.67e-08 W/(m²·K⁴); `bk-co-nhiet-do` = 255 K; `bk-nha-kinh-33` = 33 K; `bk-co2-tien-cong-nghiep` = 280 ppm; `bk-co2-2019` = 410 ppm; `bk-cuong-buc` = 5.35 W/m²; `bk-nhay-cam` = 3 K; `bk-ap-1-09` = 1.09 K
- Scene concept: three modes. "Cân bằng": a globe (sphere) with incoming sun arrows (cones, count ∝ 1361 W/m²), 30 % reflected arrows (albedo slider "Suất phản chiếu" 0.1 to 0.5 default from `kh-albedo`), and outgoing infrared arrows; readout of the emission temperature from `emissionTemp` in K and °C vs the 288 K actual line (two horizontal thermometer bars). "Chăn hồng ngoại": a one-layer atmosphere drawn as a translucent shell with slider "Mức hấp thụ hồng ngoại ε" 0 to 1; the surface temperature `oneLayerSurface` shown against ...
- Sim module and test: `web/static/assets/sim/greenhouse.js`, `tests/sim/greenhouse.test.mjs`; implementer SOW `sow-r3-29-dia-moi-truong-viet-nam.md`.

#### 14. `thien-nhien-viet-nam`: Thiên nhiên Việt Nam / The natural geography of Vietnam (s3, new)

- Summary: Vị trí, đồi núi, gió mùa và vì sao nước ta có hai mùa gió.
- Concepts: `vi-tri-viet-nam`, `khi-hau-gio-mua-vn`
- Prerequisite lessons (from the concept graph): `ban-do-va-toa-do`, `trai-dat-quay-mat-troi-mua`, `khi-hau-va-dai-khi-hau`
- Textbook / citation sources: dia 8; dia 12
- Core ideas: (1) Vị trí: từ 8°34′ B đến 23°23′ B, nên toàn bộ lãnh thổ ở nội chí tuyến: góc chiếu cao và nắng nhiều quanh năm. (2) Hình dạng hẹp ngang, kéo dài khoảng 1650 km bắc nam; bờ biển 3260 km. (3) Mặt Trời lên thiên đỉnh hai lần mỗi năm ở mọi nơi trong nước (khi vĩ độ trùng với độ lệch Mặt Trời): ví dụ Hà Nội khoảng cuối tháng 5 và giữa tháng 7, Cà Mau khoảng giữa tháng 4 và cuối tháng 8 (computed in the test). (4) Gió mùa: hướng gió đổi theo mùa do chênh lệch nóng lạnh giữa lục địa và đại dương (nối với bài khi-quyen): đông bắc lạnh khô mùa đông, tây nam nóng ẩm mùa hạ. (5) Hệ quả: nóng ẩm, mưa nhiều và theo mùa; núi cao như Phan Xi Păng có khí hậu mát hơn (liên hệ độ giảm nhiệt 6 °C mỗi km).
- Key numeric facts (12 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `vn-dien-tich` = 331212 km²; `vn-bo-bien` = 3260 km; `vn-vi-do-bac` = 23.38 °; `vn-vi-do-nam` = 8.57 °; `vn-fansipan` = 3143 m; `vn-dai-bac-nam` = 1650 km; `vn-nhiet-do` = 21 °C; `vn-mua` = 1500 mm
- Scene concept: a lat-lon plate (plane, 100° to 120° E and 5° to 25° N scene window, graticule every 5°) with the tropic line (the `ts-chi-tuyen` latitude) and the five `places` markers (Hà Nội, Huế, Đà Nẵng, TP. Hồ Chí Minh, Phan Xi Păng) joined by a thin polyline labelled "đường nối các điểm (không phải biên giới)" (no country outline is drawn: there is no outline data in the repo), plus the two extreme latitudes as horizontal lines from the facts. Controls: slider "Tháng" 1 to 12 plus "Ngày trong năm" 1 to 365 (one linked ...
- Sim module and test: `web/static/assets/sim/vietnam.js`, `tests/sim/vietnam.test.mjs`; implementer SOW `sow-r3-29-dia-moi-truong-viet-nam.md`.

### Lượng tử (Quantum physics): 11 lessons (0 existing, 11 new)

| # | slug | vi | en | stage | status |
|---|---|---|---|---|---|
| 1 | `giao-thoa-anh-sang` | Ánh sáng là sóng: giao thoa | Light as a wave: interference | s2 | new |
| 2 | `quang-dien-va-photon` | Hiệu ứng quang điện và photon | The photoelectric effect and the photon | s2 | new |
| 3 | `nguyen-tu-bo-quang-pho` | Nguyên tử Bo và quang phổ vạch | The Bohr atom and line spectra | s2 | new |
| 4 | `luong-tinh-song-hat` | Lưỡng tính sóng – hạt | Wave–particle duality | s2 | new |
| 5 | `nguyen-ly-bat-dinh` | Nguyên lí bất định | The uncertainty principle | s3 | new |
| 6 | `hat-trong-hop` | Hạt trong hộp: năng lượng bị lượng tử hóa | A particle in a box: quantised energy | s3 | new |
| 7 | `obitan-va-bang-tuan-hoan` | Obitan, số lượng tử và bảng tuần hoàn | Orbitals, quantum numbers and the periodic table | s3 | new |
| 8 | `hieu-ung-duong-ham` | Hiệu ứng đường hầm lượng tử | Quantum tunnelling | s3 | new |
| 9 | `dai-nang-luong-va-led` | Dải năng lượng, bán dẫn và LED | Energy bands, semiconductors and LEDs | s3 | new |
| 10 | `laze` | Laze | Lasers | s3 | new |
| 11 | `may-tinh-luong-tu` | Bit lượng tử, rối lượng tử và máy tính lượng tử | Qubits, entanglement and quantum computers | s3 | new |

#### 1. `giao-thoa-anh-sang`: Ánh sáng là sóng: giao thoa / Light as a wave: interference (s2, new)

- Summary: Hai khe hẹp tạo ra vân sáng tối: bằng chứng ánh sáng là sóng.
- Concepts: `giao-thoa-anh-sang`
- Prerequisite lessons (from the concept graph): `song-va-am-thanh` (Vật)
- Textbook / citation sources: lyB 12 25
- Core ideas: (1) Y-âng (1801): cho ánh sáng đi qua hai khe hẹp, trên màn xuất hiện các vân sáng tối xen kẽ: điều chỉ sóng mới làm được. (2) Vân sáng khi hiệu đường đi δ = a·x/D bằng k·λ; vân tối khi δ = (k + ½)·λ. (3) Khoảng vân i = λD/a: λ càng lớn (đỏ) vân càng thưa; a càng nhỏ vân càng thưa. (4) Ánh sáng trắng cho vân màu vì mỗi bước sóng có khoảng vân khác nhau (vân giữa trắng). (5) Giao thoa đo được bước sóng cỡ 0,5 µm, nhỏ hơn bề rộng sợi tóc nhiều lần.
- Key numeric facts (6 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `gt-vi-du-i` = 0.001 m; `gt-bs-vang` = 5.8e-07 m; `gt-bs-do` = 6.5e-07 m; `gt-bs-luc` = 5.5e-07 m
- Scene concept: a bench top view: laser box (left), a barrier with two slits (box with two gaps), and a screen at distance D; on the screen a strip (a `PlaneGeometry` of 400 columns with vertex colours = `doubleSlit` × the colour of the chosen wavelength through `wavelengthColor`-like mapping **written locally** (do not import from `spectrum.js`: it is another lesson's file... it exists from wave 2; you **may** import `./spectrum.js` `wavelengthColor` (documented API in SOW 12))), and beneath it a graph (`THREE.Line`) of ...
- Sim module and test: `web/static/assets/sim/interference.js`, `tests/sim/interference.test.mjs`; implementer SOW `sow-r3-18-luongtu-giao-thoa-quang-dien.md`.

#### 2. `quang-dien-va-photon`: Hiệu ứng quang điện và photon / The photoelectric effect and the photon (s2, new)

- Summary: Ánh sáng đến theo từng hạt năng lượng E = h·f.
- Concepts: `hieu-ung-quang-dien`, `photon`
- Prerequisite lessons (from the concept graph): `giao-thoa-anh-sang`
- Textbook / citation sources: lyB 12 30
- Core ideas: (1) Sóng không giải thích được quang điện: theo sóng, ánh sáng đủ mạnh và đủ lâu thì phải bật được electron ở mọi màu; thực tế ánh sáng đỏ mạnh cũng không, ánh sáng tím yếu thì có ngay. (2) Anh-xtanh (1905): ánh sáng đến theo từng hạt năng lượng ε = hf; mỗi photon tương tác với một electron. (3) h·f = A + K_max: dưới tần số ngưỡng f₀ = A/h không có electron; trên ngưỡng, K_max tăng tuyến tính theo f và **không phụ thuộc** cường độ. (4) Cường độ lớn hơn nghĩa là nhiều photon hơn nên dòng quang điện lớn hơn (số electron tăng), không phải electron nhanh hơn. (5) Ánh sáng vừa là sóng (giao thoa) vừa là hạt (quang điện): tính "lưỡng tính".
- Key numeric facts (11 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `qd-h` = 6.63e-34 J·s; `qd-e` = 1.6e-19 C; `qd-ev` = 1.6e-19 J; `qd-a-cs` = 2.14 eV; `qd-a-k` = 2.3 eV; `qd-a-na` = 2.75 eV; `qd-a-zn` = 4.33 eV; `qd-a-cu` = 4.65 eV
- Scene concept: a vacuum tube: a metal plate (left, `ctx.plastic`), a collector plate (right), a lamp beam as a translucent cone from the top-left whose colour follows the wavelength, a voltmeter bar (stopping voltage) and an ammeter bar (current). Controls: metal buttons Cs, K, Na, Zn, Cu (work functions from facts); slider "Bước sóng" 200 to 700 nm (scene range, shown with colour; UV drawn violet-grey) with a marker for the threshold wavelength of the chosen metal; slider "Cường độ" 0 to 100 % (scene range). Electrons (up to 60 ...
- Sim module and test: `web/static/assets/sim/photon.js`, `tests/sim/photon.test.mjs`; implementer SOW `sow-r3-18-luongtu-giao-thoa-quang-dien.md`.

#### 3. `nguyen-tu-bo-quang-pho`: Nguyên tử Bo và quang phổ vạch / The Bohr atom and line spectra (s2, new)

- Summary: Electron chỉ ở các mức năng lượng nhất định nên nguyên tử chỉ phát ra vài màu.
- Concepts: `mau-bo`, `quang-pho-vach`
- Prerequisite lessons (from the concept graph): `quang-dien-va-photon`, `nguyen-tu-electron` (Hóa)
- Textbook / citation sources: lyB 12 33; lyB 12 26
- Core ideas: (1) Rơ-dơ-pho: electron quay quanh hạt nhân nhưng theo cơ học cũ nó phải mất năng lượng và rơi vào hạt nhân; Bo (1913) đặt tiên đề: electron chỉ ở các mức năng lượng xác định và không bức xạ khi ở yên một mức. (2) Mức hiđro: Eₙ = −13,6/n² eV; mức càng cao càng sát nhau và tiến tới 0 (ion hóa). (3) Nhảy từ mức cao xuống thấp phát photon năng lượng bằng hiệu hai mức: λ = h·c / (Eₙ − E_m). (4) Mỗi nguyên tố có các mức riêng nên có quang phổ vạch riêng như "vân tay": dùng nhận biết nguyên tố, kể cả trong ngôi sao. (5) Dãy Ban-me (về n = 2) có bốn vạch nhìn thấy: 656,3, 486,1, 434,0 và 410,2 nm; mô hình Bo đúng với hiđro nhưng không đủ cho nguyên tử nhiều electron.
- Key numeric facts (9 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `bo-muc-nang-luong` = -13.6 eV; `bo-ban-kinh` = 5.29e-11 m; `bo-ion-hoa` = 13.6 eV; `bo-halpha` = 6.56e-07 m; `bo-hbeta` = 4.86e-07 m; `bo-hgamma` = 4.34e-07 m; `bo-hdelta` = 4.1e-07 m
- Scene concept: two modes. "Nguyên tử": a nucleus (sphere) with orbit rings at radii ∝ n² (n = 1 to 6, display scaled) and one electron (sphere) on the chosen orbit; buttons "Lên mức n" and a target-level selector (two sliders "Mức đầu" and "Mức cuối" 1 to 6); pressing "Nhảy" animates the electron to the new ring and emits a photon (a small sphere flying out coloured by `wavelengthColor` when visible, grey-violet for UV, deep red for IR, with the wavelength in the readout from `wavelength`); energy-level ladder drawn on the right ...
- Sim module and test: `web/static/assets/sim/bohr.js`, `tests/sim/bohr.test.mjs`; implementer SOW `sow-r3-23-luongtu-bo-debroglie.md`.

#### 4. `luong-tinh-song-hat`: Lưỡng tính sóng – hạt / Wave–particle duality (s2, new)

- Summary: Electron cũng giao thoa: mỗi hạt mang một bước sóng λ = h/p.
- Concepts: `song-hat-de-broglie`
- Prerequisite lessons (from the concept graph): `giao-thoa-anh-sang`, `quang-dien-va-photon`
- Textbook / citation sources: ly 12; ext(Feynman)
- Core ideas: (1) Ánh sáng vừa là sóng (giao thoa) vừa là hạt (photon); Đơ Brơi đề xuất mọi hạt vật chất cũng có bước sóng λ = h/p. (2) Electron 100 V có λ ≈ 0,123 nm: nhiễu xạ trên tinh thể (Đa-vít-xơn – Giơ-me 1927) xác nhận; kính hiển vi điện tử dùng được vì λ nhỏ hơn ánh sáng nhiều lần. (3) Với vật lớn, p rất lớn nên λ cỡ 10⁻³⁴ m: sóng không lộ ra. (4) Cho từng electron qua hai khe: mỗi hạt đến một điểm nhưng xác suất đến nơi nào tuân theo cường độ giao thoa: vân hiện dần khi số hạt tăng. (5) Vì vậy hạt lượng tử không "vừa là sóng vừa là hạt" theo hình ảnh đời thường: nó được mô tả bằng sóng xác suất, đo ra luôn là một chấm.
- Key numeric facts (5 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `db-electron-100v` = 1.23e-10 m; `db-davisson` = 54 V; `db-vat-lon` = 0.145 kg
- Scene concept: two modes. "Bước sóng": buttons choose an object: electron (slider "Hiệu điện thế" 1 to 10 000 V), proton? (**omit**), bóng (0.145 kg, 40 m/s from `db-vat-lon`), hạt bụi (a scene choice: 1 µg at 1 mm/s: stated), and the readouts λ (`ctx.sci`), the atom size fact for comparison and a log-scale bar (`THREE.Line` ruler from 10⁻³⁵ to 10⁻⁶ m) with markers for λ, the atom size and the wavelength of visible light (`sd-nhin-thay-min`), plus the verdict "có thể thấy sóng" if the ratio to the atom size exceeds 10⁻³. "Hai ...
- Sim module and test: `web/static/assets/sim/matter.js`, `tests/sim/matter.test.mjs`; implementer SOW `sow-r3-23-luongtu-bo-debroglie.md`.

#### 5. `nguyen-ly-bat-dinh`: Nguyên lí bất định / The uncertainty principle (s3, new)

- Summary: Biết vị trí càng chính xác thì càng kém chắc về động lượng.
- Concepts: `nguyen-ly-bat-dinh`
- Prerequisite lessons (from the concept graph): `luong-tinh-song-hat`
- Textbook / citation sources: ext(Griffiths)
- Core ideas: (1) Hạt lượng tử được mô tả bằng sóng; sóng càng gọn (vị trí rõ) thì càng phải gồm nhiều bước sóng khác nhau (động lượng không rõ). (2) Δx · Δp ≥ ħ/2: đây là tính chất của sóng, không phải lỗi dụng cụ đo. (3) Với vật thường bất định nhỏ đến mức vô hình; với electron trong nguyên tử thì rất lớn: electron không thể "đậu" trên quỹ đạo có vị trí và vận tốc rõ ràng. (4) Hệ quả: nhốt hạt vào vùng nhỏ thì hạt phải có động năng tối thiểu (nền tảng của bài "Hạt trong hộp"). (5) Điều này khác với "đo làm nhiễu": nguyên lý nói về giới hạn của chính trạng thái.
- Key numeric facts (5 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `bt-hbar` = 1.05e-34 J·s; `bt-electron-nguyen-tu` = 580000 m/s; `bt-bong` = 3.6e-31 m/s
- Scene concept: two parts. "Gói sóng": a 3D plot of ψ along x (a `THREE.Line` ribbon in the xz plane) and below it a bar chart of the momentum spectrum |φ(k)|² (bars as boxes); slider "Độ rộng vị trí σ" (0.3 to 3) re-computes both; readouts σₓ, σₖ and the product with the bound 0.5 shown as a line, plus "Δx·Δp / (ħ/2)" ratio equal to 1.0 for Gaussians; a button "Gói không Gauss" swaps a box-shaped packet to show the ratio above 1. "Cộng sóng": slider "Số sóng cộng" 1 to 30 and "Độ rộng phổ" shows the sum of cosines growing ...
- Sim module and test: `web/static/assets/sim/uncertainty.js`, `tests/sim/uncertainty.test.mjs`; implementer SOW `sow-r3-24-luongtu-bat-dinh-hop.md`.

#### 6. `hat-trong-hop`: Hạt trong hộp: năng lượng bị lượng tử hóa / A particle in a box: quantised energy (s3, new)

- Summary: Bị nhốt lại, hạt chỉ có thể có những mức năng lượng rời rạc.
- Concepts: `muc-nang-luong-luong-tu`
- Prerequisite lessons (from the concept graph): `luong-tinh-song-hat`
- Textbook / citation sources: ext(Griffiths)
- Core ideas: (1) Nhốt sóng trong hộp thì chỉ có những sóng đứng vừa khít: L = n·λ/2, như dây đàn. (2) Từ λ = h/p suy ra p = nh/2L và Eₙ = p²/2m = n²h²/8mL²: năng lượng bị lượng tử hóa. (3) Mức thấp nhất không bằng 0 (năng lượng điểm không): phù hợp nguyên lý bất định. (4) Hộp càng hẹp, các mức càng cao và càng thưa (∝ 1/L²). (5) Mô hình cho ý nghĩa của "mức năng lượng" trong nguyên tử và giải thích màu của chấm lượng tử.
- Key numeric facts (5 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `ht-e1-electron-1nm` = 0.376 eV; `ht-e1-nguyen-tu` = 37.6 eV
- Scene concept: a box drawn as a wireframe well (two walls and floor) with sliders "Độ rộng hộp L" (0.2 to 2 nm, scene range) and button group "Mức n" 1 to 5; ψ(x) drawn as a line (ribbon) lifted to its energy height in an energy ladder with all five levels (heights ∝ Eₙ, labels in eV from `energy`), |ψ|² shaded as translucent boxes under it, nodes as small spheres on the axis; a "hạt" (a glowing sphere) is repeatedly sampled at random positions from |ψ|² (seeded rng, one new dot per 0.2 s, accumulating up to 300 ghost dots) so ...
- Sim module and test: `web/static/assets/sim/qbox.js`, `tests/sim/qbox.test.mjs`; implementer SOW `sow-r3-24-luongtu-bat-dinh-hop.md`.

#### 7. `obitan-va-bang-tuan-hoan`: Obitan, số lượng tử và bảng tuần hoàn / Orbitals, quantum numbers and the periodic table (s3, new)

- Summary: Các số lượng tử sắp electron vào obitan và giải thích độ dài các chu kì.
- Concepts: `obitan`, `cau-hinh-electron`
- Prerequisite lessons (from the concept graph): `nguyen-tu-bo-quang-pho`, `hat-trong-hop`, `bang-tuan-hoan` (Hóa)
- Textbook / citation sources: hoa 10
- Core ideas: (1) Obitan là vùng không gian quanh hạt nhân nơi có xác suất cao tìm thấy electron (không phải quỹ đạo); nó là "sóng đứng" của electron quanh hạt nhân. (2) Mỗi lớp n có n² obitan; phân lớp s, p, d, f có 1, 3, 5, 7 obitan. (3) Điền electron theo ba quy tắc: năng lượng thấp trước (Madelung), Pauli (tối đa 2/obitan), Hund (trải đều rồi mới ghép đôi). (4) Hình dạng chu kì của bảng tuần hoàn (2, 8, 8, 18) chính là thứ tự điền phân lớp. (5) Tính chất hóa học do electron lớp ngoài cùng quyết định: các nguyên tố cùng nhóm có cấu hình ngoài cùng giống nhau.
- Key numeric facts (7 facts in the SOW; value = mantissa x 10^exp, shown evaluated): none numeric
- Scene concept: (1) "Obitan": 3D point clouds (≤ 4000 `Points`, seeded sampling by rejection from |ψ|² for 1s, 2s, and 2p (dumbbell: use the analytic angular part cos²θ with radial r² e^(−r/a0)); buttons "1s", "2s", "2p"); (2) "Điền electron": slider Z 1 to 36 builds the boxes-and-arrows diagram (small boxes per orbital with up/down arrows as thin cones) in Madelung order plus the readout notation and the element name for Z ≤ 18 (from `elements`), for Z > 18 "Z = {z}"; (3) "Bảng": a compact periodic grid of the first 36 cells ...
- Sim module and test: `web/static/assets/sim/orbital.js`, `tests/sim/orbital.test.mjs`; implementer SOW `sow-r3-25-luongtu-obitan-xuyen-ham.md`.

#### 8. `hieu-ung-duong-ham`: Hiệu ứng đường hầm lượng tử / Quantum tunnelling (s3, new)

- Summary: Hạt có thể xuyên qua hàng rào mà theo cơ học cổ điển nó không vượt nổi.
- Concepts: `xuyen-ham`
- Prerequisite lessons (from the concept graph): `hat-trong-hop`
- Textbook / citation sources: ext(Griffiths)
- Core ideas: (1) Sóng không dừng đột ngột ở rào; bên trong rào nó giảm theo hàm mũ nên có phần nhỏ "rò" sang phía bên kia. (2) Xác suất T ≈ e^(−2κL) nhạy cực mạnh với độ dày L và hạt càng nặng càng khó chui. (3) Với electron và rào cỡ nanomét có hiệu ứng đáng kể; với quả bóng thì T gần bằng 0. (4) Ứng dụng: STM nhìn từng nguyên tử; Mặt Trời sáng nhờ hạt nhân hiđro chui hầm qua rào đẩy tĩnh điện (qualitative one-liner); chip nhớ flash. (5) Không có hạt "vượt qua đỉnh" hay "đào đường hầm": đó là kết quả của tính sóng.
- Key numeric facts (5 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `dh-electron-1ev` = 1.95e-10 m; `dh-stm` = 1e-10 m
- Scene concept: a 3D side view: energy axis vertical, a rectangular barrier (box) of adjustable height and width, the incident wave as a line ribbon on the left, the decaying exponential inside and a small transmitted wave on the right drawn from `stationaryProfile` (amplitude ∝ |ψ|), sliders "Chiều cao rào V₀ (eV)" 1 to 10, "Độ dày L (nm)" 0.1 to 2, "Năng lượng E (eV)" 0.2 to 5, and button group "Hạt": "Electron" and "Hạt nặng gấp 100 lần electron" (a scene choice stated in the caption). Readouts: T (`ctx.sci`), 1/κ in nm, and a ...
- Sim module and test: `web/static/assets/sim/tunnel.js`, `tests/sim/tunnel.test.mjs`; implementer SOW `sow-r3-25-luongtu-obitan-xuyen-ham.md`.

#### 9. `dai-nang-luong-va-led`: Dải năng lượng, bán dẫn và LED / Energy bands, semiconductors and LEDs (s3, new)

- Summary: Độ rộng vùng cấm quyết định màu ánh sáng của đèn LED.
- Concepts: `dai-nang-luong`, `led`
- Prerequisite lessons (from the concept graph): `quang-dien-va-photon`, `hat-trong-hop`, `chat-ban-dan-va-chip` (Vật)
- Textbook / citation sources: lyB 12 31; ext(Nobel)
- Core ideas: (1) Nhiều nguyên tử ghép lại thì mức năng lượng đơn lẻ nở thành dải. (2) Kim loại dẫn điện vì dải electron chưa đầy; cách điện có vùng cấm lớn; bán dẫn có vùng cấm nhỏ nên một ít electron nhảy lên dải dẫn (link chat-ban-dan-va-chip, kim-loai-dan-dien-va-chat-tro). (3) Electron rơi từ dải dẫn xuống dải hóa trị phát photon: λ = hc/Eg, nên vật liệu quyết định màu. (4) Tại mối nối p–n khi cho dòng thuận, electron và lỗ trống gặp nhau và tái hợp, phát sáng. (5) LED nhỏ, bền, chuyển phần lớn điện năng thành ánh sáng hơn đèn dây tóc (qualitative; no fact).
- Key numeric facts (7 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `bg-eg-si` = 1.12 eV; `bg-eg-gaas` = 1.42 eV; `bg-eg-gan` = 3.4 eV
- Scene concept: (1) "Tạo dải": slider "Số nguyên tử" 1 to 40: levels (thin boxes) split from one level to N levels forming a band, with the bandwidth readout; (2) "Vùng cấm": three material rows (kim loại, bán dẫn Si, cách điện) as band diagrams with the electron occupancy at 300 K (dots from `fermiDirac`, seeded), and a slider "Nhiệt độ" 50 to 600 K moving the carriers; (3) "LED": dropdown buttons Si, GaAs, "InGaN (2,7 eV, ví dụ)", GaN with the gap arrow in the diagram and the emitted photon as a coloured sphere ...
- Sim module and test: `web/static/assets/sim/bands.js`, `tests/sim/bands.test.mjs`; implementer SOW `sow-r3-26-luongtu-led-laze.md`.

#### 10. `laze`: Laze / Lasers (s3, new)

- Summary: Phát xạ cảm ứng và sự đảo mức tạo ra chùm sáng đơn sắc, kết hợp.
- Concepts: `laze`
- Prerequisite lessons (from the concept graph): `nguyen-tu-bo-quang-pho`
- Textbook / citation sources: lyB 12 34
- Core ideas: (1) Ba quá trình: hấp thụ, phát xạ tự phát (như LED), phát xạ cảm ứng. (2) Phát xạ cảm ứng nhân bản photon giống hệt: khuếch đại ánh sáng. (3) Cần "nghịch đảo độ cư trú" (bơm), nếu không hấp thụ thắng. (4) Hai gương làm photon đi qua lại nhiều lần để khuếch đại; một gương cho một phần ánh sáng lọt ra. (5) Vì vậy laze đơn sắc, cùng pha, tia hẹp: khác LED (nhiều photon độc lập).
- Key numeric facts (6 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `lz-laze-ruby` = 6.94e-07 m; `lz-laze-he-ne` = 6.33e-07 m
- Scene concept: a 3D tube with two mirrors (one fully, one 95 % reflective) and a gain medium full of small spheres (atoms: grey ground, orange excited); slider "Công suất bơm" 0 to 3 (in units of the threshold) sets the excitation; photons are small bright spheres bouncing along the axis (spawn from the simulated `s`, count capped at 300; spontaneous photons go in random directions and leave the tube, stimulated photons go along the axis and multiply); output beam drawn as a thin glowing cylinder whose radius and brightness ...
- Sim module and test: `web/static/assets/sim/laser.js`, `tests/sim/laser.test.mjs`; implementer SOW `sow-r3-26-luongtu-led-laze.md`.

#### 11. `may-tinh-luong-tu`: Bit lượng tử, rối lượng tử và máy tính lượng tử / Qubits, entanglement and quantum computers (s3, new)

- Summary: Qubit và rối lượng tử là gì, và máy tính lượng tử làm được và không làm được gì.
- Concepts: `qubit`, `ro-luong-tu`
- Prerequisite lessons (from the concept graph): `nguyen-ly-bat-dinh`
- Textbook / citation sources: ext(Nielsen); ext(Preskill); ext(Nobel2022)
- Core ideas: (1) Qubit không phải "vừa 0 vừa 1 cùng lúc" theo nghĩa đời thường: đó là trạng thái có biên độ, đo ra luôn là 0 hoặc 1 với xác suất. (2) Mặt cầu Bloch cho thấy mọi trạng thái của một qubit; cổng lượng tử là phép quay mặt cầu. (3) Nhiều qubit: số biên độ tăng gấp đôi mỗi qubit; giả lập bằng máy tính thường nhanh chóng khó khăn (từ cỡ 50 qubit trở lên). (4) Rối lượng tử: kết quả đo hai qubit tương quan mạnh hơn mọi mô hình cổ điển cho phép (CHSH: 2,83 so với 2), nhưng không truyền được tin nhanh hơn ánh sáng. (5) Máy tính lượng tử không "thử mọi đáp án cùng lúc rồi chọn": nó giúp một số bài toán cụ thể (phân tích thừa số, mô phỏng hóa học và vật liệu); hiện nay vẫn nhiều nhiễu và còn nhiều năm nghiên cứu phía trước (honest).
- Key numeric facts (10 facts in the SOW; value = mantissa x 10^exp, shown evaluated): `mt-nhieu-qubit` = 1024; `mt-chsh-co-dien` = 2; `mt-chsh-luong-tu` = 2.83
- Scene concept: Three modes with buttons. (1) "Qubit": the Bloch sphere (wire sphere with axes, a state arrow from the centre drawn as cone and line, label |0⟩ at the north pole and |1⟩ at the south) with sliders "θ" 0 to 180° and "φ" 0 to 360°, gate buttons X, Z, H, S animating the rotation of the arrow, a probability bar pair p0/p1 and a button "Đo 100 lần" that draws 100 outcomes as a histogram (seeded; shows frequency vs probability) and the sphere arrow collapses to the pole on a single "Đo 1 lần". (2) "Rối": two small ...
- Sim module and test: `web/static/assets/sim/qubit.js`, `tests/sim/qubit.test.mjs`; implementer SOW `sow-r3-27-luongtu-may-tinh.md`.

## 4. Cross-course prerequisites

| lesson | needs (other course) | why |
|---|---|---|
| `nhiet-va-nhiet-do` (Vật) | `nguyen-tu-electron` (Hóa) | concept `nhiet-do` needs `nguyen-tu` |
| `dong-dien-va-dien-tro` (Vật) | `nguyen-tu-electron` (Hóa) | concept `dong-dien` needs `nguyen-tu` |
| `hat-nhan-va-phong-xa` (Vật) | `nguyen-tu-electron` (Hóa) | concept `hat-nhan` needs `nguyen-tu` |
| `chat-ban-dan-va-chip` (Vật) | `lien-ket-hoa-hoc` (Hóa) | concept `chat-ban-dan` needs `lien-ket-cong-hoa-tri` |
| `chat-ban-dan-va-chip` (Vật) | `kim-loai-dan-dien-va-chat-tro` (Hóa) | concept `chat-ban-dan` needs `kim-loai-dan-dien` |
| `oxi-hoa-khu-va-pin-dien` (Hóa) | `dong-dien-va-dien-tro` (Vật) | concept `pin-dien-hoa` needs `dong-dien` |
| `phan-tu-cua-su-song` (Sinh) | `nguyen-tu-electron` (Hóa) | concept `nguyen-to-co-the` needs `nguyen-tu` |
| `phan-tu-cua-su-song` (Sinh) | `lien-ket-hoa-hoc` (Hóa) | concept `phan-tu-sinh-hoc` needs `lien-ket-cong-hoa-tri` |
| `than-kinh-va-giac-quan` (Sinh) | `nguyen-tu-electron` (Hóa) | concept `no-ron` needs `ion` |
| `he-sinh-thai` (Sinh) | `nang-luong` (Vật) | concept `nang-luong-sinh-thai` needs `bao-toan-nang-luong` |
| `dong-dat-va-nui-lua` (Địa) | `song-va-am-thanh` (Vật) | concept `song-dia-chan` needs `song-co` |
| `khi-quyen` (Địa) | `ap-suat-va-luc-day` (Vật) | concept `nhiet-do-theo-do-cao` needs `ap-suat` |
| `thuy-trieu-va-dong-bien` (Địa) | `chuyen-dong-va-luc` (Vật) | concept `thuy-trieu` needs `luc` |
| `bien-doi-khi-hau` (Địa) | `nang-luong` (Vật) | concept `hieu-ung-nha-kinh` needs `bao-toan-nang-luong` |
| `giao-thoa-anh-sang` (Lượng) | `song-va-am-thanh` (Vật) | concept `giao-thoa-anh-sang` needs `song-co` |
| `nguyen-tu-bo-quang-pho` (Lượng) | `nguyen-tu-electron` (Hóa) | concept `mau-bo` needs `electron-lop` |
| `obitan-va-bang-tuan-hoan` (Lượng) | `bang-tuan-hoan` (Hóa) | concept `obitan` needs `bang-tuan-hoan` |
| `dai-nang-luong-va-led` (Lượng) | `chat-ban-dan-va-chip` (Vật) | concept `dai-nang-luong` needs `chat-ban-dan` |

## 5. Cross-links

- Lesson SOWs may link only to the 14 existing lessons, earlier waves and their own pair, because `render.mjs` fails on a `lesson:` link to an unwritten lesson. SOW 30 (last) adds the forward links and replaces "Bài N" labels in existing text by titles.
- Planned forward links (full list in `sow-r3-30-crosslinks.md`): in Lý, pressure from force, energy to heat, circuit to series/parallel, refraction to lenses, electromagnetism to electromagnetic waves, semiconductors to bands and LEDs; in Hóa, atom and periodic table to orbitals, reactions to mole and rates, hydrocarbons to alcohols and polymers; in Sinh, cell to molecules and membrane, DNA to gene expression, respiration to circulation; in Địa, solar system to seasons, atmosphere to climate, water cycle to tides, climate to biomes and Vietnam; in Lượng tử, a straight chain from interference through photon, Bohr, duality, uncertainty, box, orbital, tunnelling, bands, laser and qubits.
- Each lesson page shows prerequisites from the concept graph automatically; cross-course prerequisites (section 4) are shown with the other course's badge.

## 6. Sources and what is verified

Verified against the pre-2016 tables of contents (fetched from loigiaihay.com and vietjack.com during research): Vật lí 10, 11 and 12 chapter lists (loigiaihay `vat-ly-lop-10/11/12`, categories c61, c62, c63, "Sách cũ"), Sinh học 12 chương I "Cơ chế di truyền và biến dị", Hóa học 8 chương 3 "Mol và tính toán hóa học", Hóa học 10 nâng cao chương 7, Địa lí 10 bài 5 (vũ trụ, Hệ Mặt Trời và hệ quả chuyển động tự quay) and bài 7 (cấu trúc Trái Đất, thuyết kiến tạo mảng), and the loigiaihay theory page on the universe, Solar System and Earth. `bai` numbers appear in the registry only for these.

Recalled from memory and flagged for the review pass (statements and `bai` omitted or generic):
- Hóa 8 solubility table values and Hóa 9 chapter content; Sinh 8 enzyme optimum pH values, nerve speeds (340, 1500, 6100 m/s), and food energy 4.3, 4.1, 9.3 kcal per gram; Sinh 8 heart stroke volume 75 mL and 70 beats per minute; Sinh 10 respiration yield of 38 ATP (modern value about 30 to 32, both stated); neuron resting potential about -70 mV and peak about +30 mV; the 98 percent of absorbed water lost by transpiration; fresh water 2.5 percent of all water.
- Địa 6, 7, 10 and 12 chapter lists (titles only, no `bai`); Vietnam facts (area 331 212 km2, coastline 3260 km, latitudes 8 degrees 34 minutes and 23 degrees 23 minutes north, Fansipan 3143 m, rainfall 1500 to 2000 mm); census counts for 1979, 1989, 1999, 2009; station climate for Hà Nội, Huế and TP. Hồ Chí Minh (QCVN 02:2009/BXD or similar).
- Air pressure at sea level: the textbooks use about 103 360 Pa in places, the standard value is 101 325 Pa; the lesson states 101 325 Pa. CO2 in air: textbooks say 0.03 percent, modern value about 0.04 percent (both stated where relevant).

Extension citations that the review pass should spot-check: Oki and Kanae (water fluxes), DeMets (plate speeds), Lawrence (cloud base, 125 m per degree), CRC Handbook (work functions), Atkins (equilibrium constant 50), NIST heats of combustion, Mifflin (basal metabolic rate), Ochs (about 480 million alveoli), Koch (112 m tree), Geyer (plastics), Hublin (300 000 years), Strachan (cystic fibrosis 1 in 2500), Stein and Wysession, Kopp and Lean, Pugh and Woodworth, Whittaker, IPCC AR6 (CO2 410 ppm, 280 ppm, 1.09 K, ECS 3 K), Myhre (5.35 ln), Feynman, Griffiths, Sze, Einstein (1917), Maiman (1960), Binnig (1982), Davisson and Germer (1927), Tonomura (1989), CHSH (1969), Nielsen and Chuang, Preskill (2018), Nobel Prize press releases 2014 and 2022, Shor (1994). Known simplifications (stated in captions): Hà Nội to Hồ Chí Minh great-circle distance 1140 km versus haversine about 1138 km; the HBB 90-base DNA sequence in SOW 13 is self-checked by its test.

### Source URLs used in research

- https://loigiaihay.com/vat-ly-lop-10 (and lop-11, lop-12; categories c61, c62, c63, "Sách cũ")
- loigiaihay.com `chuong-i-co-che-di-truyen-va-bien-di-e2375` (Sinh 12 chương I)
- loigiaihay.com `chuong-3-mol-va-tinh-toan-hoa-hoc-e1933` (Hóa 8 chương 3)
- vietjack.com Hóa 10 nâng cao chương 7 (cân bằng hóa học, tốc độ phản ứng) and Hóa 8 chương 3
- loigiaihay.com `ly-thuyet-vu-tru-he-mat-troi-va-trai-dat-a11502` (Địa 10 bài 5)
- vietjack.com Địa lí 10 bài 5 and bài 7

## 7. Counts check

Lý 15 (6 existing + 9 new), Hóa 15 (6 + 9), Sinh 16 (2 + 14), Địa 14 (0 + 14), Lượng tử 11 (0 + 11): total 71, of which 14 existing and 57 new. Concepts: 29 existing + 71 new for Lý, Hóa and Sinh + 43 for Địa lý and Lượng tử = 143 as stated in `sow-r3-00-registry.md`.
