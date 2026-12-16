# SOW-10: chất bán dẫn và chip (Bài 14)

Read first: `plan.md` sections 3, 6 to 8 and 10, the reference lesson from SOW-03, and lesson 4 from SOW-05 (this lesson links to it). Depends on: SOW-01, 02, 03 (SOW-05 for the link target only; the link must still validate at build, so run after SOW-05 is merged). Parallel-safe: yes with SOW-04, 06 to 09.

## Create / edit
- Edit `Knowledge/Data/Lessons/ChatBanDanVaChip.lean` (must `import Knowledge.Data.Datasets`; `data := ["resistivity"]`).
- Create `web/static/assets/scenes/chat-ban-dan-va-chip.js`.

## Do not touch
Everything else. Rules: plan.md 3.1 (general public, plain words, explain each term at first use, vi and en, only the facts below, `{q:}` for numbers, no model names). Môn Lý, stage as in `Plan.lean`. Scene is an illustration, not to scale; captions must say so.

Concepts: `chat-ban-dan` (Lý 11), `chip` (Lý 11).

## Facts
Quantities use `Quantity {mantissa, exp10, unit}`. Resistivity facts already exist from the dataset (`rho-ag`, `rho-cu`, `rho-au`, `rho-al`, `rho-fe`); reuse them, do not redefine. Add:

| id | concept | sources | vi | en | quantity |
|---|---|---|---|---|---|
| cbd-phan-loai | chat-ban-dan | Lý 11 | Chất bán dẫn dẫn điện kém hơn kim loại nhiều nhưng khá hơn chất cách điện nhiều. | A semiconductor conducts far worse than a metal but far better than an insulator. | none |
| cbd-rho-kl | chat-ban-dan | Lý 11 | Kim loại: điện trở suất cỡ {q:cbd-rho-kl} (ví dụ đồng: {q:rho-cu}). | Metals: resistivity around {q:cbd-rho-kl} (copper: {q:rho-cu}). | 1e-8 Ω·m |
| cbd-rho-si | chat-ban-dan | Lý 11 | Silic tinh khiết: điện trở suất cỡ {q:cbd-rho-si}. | Pure silicon: resistivity around {q:cbd-rho-si}. | 1e3 Ω·m |
| cbd-rho-cd | chat-ban-dan | Lý 11 | Thủy tinh, cao su: điện trở suất cỡ {q:cbd-rho-cd} trở lên. | Glass, rubber: resistivity around {q:cbd-rho-cd} and above. | 1e10 Ω·m |
| cbd-si-vo | chat-ban-dan | Lý 11, Hóa 10 | Silic có số hiệu nguyên tử {q:cbd-si-z}, các lớp electron 2, 8, 4: lớp ngoài cùng có 4 electron, nằm ở nhóm IVA, chu kì 3. | Silicon has atomic number {q:cbd-si-z}, electron shells 2, 8, 4: four outer electrons, group IVA, period 3. | 14 (unit "") id `cbd-si-z` |
| cbd-nhiet | chat-ban-dan | Lý 11 | Khi nóng lên, chất bán dẫn dẫn điện tốt hơn (kim loại thì ngược lại, dẫn điện kém đi). | When warmed, a semiconductor conducts better (a metal does the opposite and conducts worse). | none |
| cbd-pha-tap | chat-ban-dan | Lý 11 | Pha tạp là trộn rất ít nguyên tử khác vào silic. Pha phôtpho (5 electron ngoài cùng) cho loại n: dư một electron tự do. Pha bo (3 electron ngoài cùng) cho loại p: thiếu một electron, tạo ra một "lỗ trống". | Doping means mixing a tiny amount of another atom into silicon. Phosphorus (5 outer electrons) gives n-type: one extra free electron. Boron (3 outer electrons) gives p-type: one electron short, which leaves a "hole". | none |
| chip-diot | chip | Lý 11 | Ghép loại p với loại n tạo thành mối nối p-n, chỉ cho dòng điện đi một chiều (đi-ốt). | Joining p-type to n-type makes a p-n junction that lets current pass one way only (a diode). | none |
| chip-tran | chip | Lý 11 | Tranzito là một công tắc cực nhỏ, dùng điện để đóng hoặc ngắt dòng điện. | A transistor is a tiny switch that uses electricity to turn current on or off. | none |
| chip-ty | chip | Lý 11 | Một con chip hiện đại chứa hàng tỉ tranzito. | A modern chip holds billions of transistors. | none |
| chip-vang | chip | Lý 11 | Vàng dẫn điện tốt (đứng thứ 3 trong bảng điện trở suất {q:rho-au}) và gần như không bị gỉ, nên được dùng làm dây nối cực mảnh (cỡ vài chục micrômét) và mạ chân tiếp xúc trong chip. Nhiều chip ngày nay dùng dây đồng hoặc nhôm cho rẻ hơn. | Gold conducts well (third in the resistivity table, {q:rho-au}) and hardly corrodes, so it is used for hair-thin connecting wires (tens of micrometres) and for plating contacts in chips. Many chips now use copper or aluminium wires, which are cheaper. | none |

Check rule: `cbd-rho-kl` / `cbd-rho-si` / `cbd-rho-cd` must increase in that order (the dataset check already covers pure-metal values; for these three add nothing, just keep the numbers above). Cross-check fact ids: every `{q:...}` must exist. If the Lean `{q:}` resolver cannot print the unitless `cbd-si-z`, use plain digits "14" in text and drop the placeholder.

## Scene concept
Dataset `resistivity` is only used for the labels bar (optional; may be skipped). Four modes via `ui.buttons` `mode-label`: `pure` (`mode-pure`), `n` (`mode-n`), `p` (`mode-p`), `chip` (`mode-chip`), default `pure`.
- Modes pure / n / p: a 5x5x1 slab of silicon atoms on a square grid (spacing 1.2; spheres r 0.35, `palette.silver`), bonds as thin cylinders between neighbours, each bond carrying 2 tiny electron spheres (r 0.07, `palette.electron`). Camera (0, 0, 9), orbit allowed.
  - `n`: replace the centre atom with a phosphorus atom (`palette.warn`, r 0.4) plus one extra free electron (r 0.12, bright) wandering in a smooth Lissajous path across the slab: position `(3*sin(0.7t), 2.4*sin(1.1t+1), 0)`.
  - `p`: replace the centre atom with boron (`palette.bad`, r 0.4) and remove one bond electron next to it, drawing a hollow ring (torus r 0.12) as the hole; every 2 s the hole hops to a neighbouring bond (use `Math.floor(t/2)` to index a fixed path of 6 positions).
  - `pure`: all bonds full, electrons gently vibrate (offset 0.03 sin(3t + i)).
- Mode `chip`: a flat die (box 5 x 0.2 x 5, `palette.accent`) on a package base (box 7 x 0.3 x 7, dark grey), 6 pins per side as small boxes at the package edge, and 12 gold wires (`0xd4af37`, `TubeGeometry` from `QuadraticBezierCurve3`: from a die edge pad up in an arc of height 0.6 to a package pin) with radius 0.035. A grid of fine lines on the die (LineSegments) hints at circuits. Camera (5, 5, 7), slow auto-rotation `0.2 * t`.
- Readouts: `ro-what` (text `what-<mode>`), live false. Static label in `chip` mode: `lbl-gold` pointing at one wire; in `n` mode: `lbl-p` at the phosphorus atom; in `p` mode: `lbl-b` at boron and `lbl-hole` at the hole.
- `update(0, STATIC_T)` must show a valid pose in every mode; mode switching rebuilds the group and disposes old geometry.

## Scene labels
`mode-label` Chế độ / Mode; `mode-pure` Silic tinh khiết / Pure silicon; `mode-n` Pha phôtpho (loại n) / Phosphorus-doped (n-type); `mode-p` Pha bo (loại p) / Boron-doped (p-type); `mode-chip` Con chip / The chip; `ro-what` Đang xem / Showing;
`what-pure` Mỗi nguyên tử silic chia sẻ 4 electron với 4 hàng xóm nên rất ít electron tự do. / Each silicon atom shares 4 electrons with 4 neighbours, so almost no electron is free.;
`what-n` Nguyên tử phôtpho dư một electron, electron này đi lang thang và mang điện. / The phosphorus atom has one electron to spare; it wanders around and carries current.;
`what-p` Nguyên tử bo thiếu một electron, chỗ thiếu ("lỗ trống") nhảy từ liên kết này sang liên kết khác. / The boron atom is one electron short; the gap (a "hole") hops from bond to bond.;
`what-chip` Lõi silic nhỏ được nối ra chân cắm bằng những sợi dây vàng mảnh hơn sợi tóc. / A small silicon die is wired to the pins with gold threads thinner than a hair.;
`lbl-gold` dây vàng / gold wire; `lbl-p` phôtpho / phosphorus; `lbl-b` bo / boron; `lbl-hole` lỗ trống / hole.

## Prose outline
- `lead`: "Bạn đã biết kim loại dẫn điện tốt và cao su thì không. Còn một nhóm ở giữa, và cả thế giới điện tử xây trên nhóm đó."
- `core` (4): bán dẫn dẫn điện vừa phải, phụ thuộc nhiệt độ; pha tạp tạo loại n và loại p; ghép n với p được đi-ốt, từ đó có tranzito và chip; vàng trong chip là dây nối chứ không phải vật liệu chính.
- `sections`: "Ở giữa kim loại và cách điện" (`cbd-phan-loai`; table of resistivity: `cbd-rho-kl`, `cbd-rho-si`, `cbd-rho-cd` as 3 rows; short link `[Bài 4](lesson:kim-loai-dan-dien-va-chat-tro)`); "Silic" (`cbd-si-vo`, `cbd-nhiet`); "Pha tạp: loại n và loại p" (`cbd-pha-tap`); "Từ đi-ốt đến con chip" (`chip-diot`, `chip-tran`, `chip-ty`); "Vậy vàng làm gì trong chip?" (`chip-vang`).
- `confusions` (3): vàng không phải chất bán dẫn, nó là kim loại dẫn điện tốt và trơ, nên dùng làm dây nối; "bán dẫn" không có nghĩa là "dẫn một nửa" mà là dẫn điện ở mức giữa và điều chỉnh được; loại p không mang điện dương hay âm "tổng cộng", cả hai loại đều trung hòa về điện, chỉ khác ở hạt tải điện.
- `selfCheck` (3): vì sao nhiều người nhớ nhầm "vàng không dẫn điện"? (vàng trơ, không phản ứng hóa học, nhưng dẫn điện tốt); thêm phôtpho vào silic cho loại gì? (loại n, dư electron); tranzito làm việc gì? (công tắc cực nhỏ).

## Acceptance
```
cd /home/user/knowledge-solo-engineer && export PATH="$HOME/.elan/bin:$PATH"
lake build 2>&1 | tail -1 && lake exe export && node scripts/render.mjs && node scripts/check.mjs --only chat-ban-dan-va-chip
# expect last line: CHECK PASSED (4 pages)
grep -c "Khi Nào" dist/en/lesson/chat-ban-dan-va-chip/index.html
# expect: 0
grep -c 'lesson:' build/knowledge.json
# expect: at least 1 (the Bài 4 link is in the prose)
```
