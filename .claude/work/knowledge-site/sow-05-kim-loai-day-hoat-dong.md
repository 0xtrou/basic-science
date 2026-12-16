# SOW-05: kim loại & dãy hoạt động (Bài 4 kim loại dẫn điện & chất trơ, Bài 9 dãy hoạt động hóa học)

These are the two lessons the owner asked for by name: accuracy matters most.
Read first: `plan.md` sections 3, 6 to 8 and 10, and the reference lesson from SOW-03. Depends on: SOW-01, 02, 03. Parallel-safe: yes.

## Create / edit
- Edit `Knowledge/Data/Lessons/KimLoaiDanDienVaChatTro.lean`, `Knowledge/Data/Lessons/DayHoatDongHoaHoc.lean` (the second one needs `import Knowledge.Data.Datasets` added under `import Knowledge.Basic`).
- Create `web/static/assets/scenes/kim-loai-dan-dien-va-chat-tro.js`, `web/static/assets/scenes/day-hoat-dong-hoa-hoc.js`.

## Do not touch
Everything else. Rules: plan.md 3.1 (general public tone, explain each term at first use, vi then en, only the facts below, `{q:}` for numbers, no model names). The Vietnamese mnemonic appears only through `mnemonic := some Knowledge.Data.activityMnemonic` in Bài 9; never type it in prose, labels or the scene.

---
## Lesson A: `kim-loai-dan-dien-va-chat-tro` (Bài 4)

Concepts `lien-ket-kim-loai`, `kim-loai-dan-dien`, `chat-tro`. Title (from the plan): Kim loại dẫn điện & chất trơ / Conductive metals & inert substances. The resistivity facts `rho-ag`, `rho-cu`, `rho-au`, `rho-al`, `rho-fe` already exist (generated from the datasets): cite them as `{q:rho-au}` etc.; do not redefine them.

### Facts (new, ids as given)
| id | concept | sources | vi | en | quantity |
|---|---|---|---|---|---|
| kl-lien-ket | lien-ket-kim-loai | Hóa 10 | Kim loại gồm các ion dương xếp đều trong mạng tinh thể và các electron tự do chuyển động khắp mạng; đó là liên kết kim loại. | A metal is a regular lattice of positive ions with free electrons moving through it; this is the metallic bond. | none |
| kl-dong-dien | kim-loai-dan-dien | Hóa 9, Lý 7 | Khi nối kim loại vào nguồn điện, các electron tự do chuyển dời có hướng và tạo thành dòng điện. | When a metal is connected to a power source its free electrons drift in one direction, forming a current. | none |
| kl-rho-dinh-nghia | kim-loai-dan-dien | Lý 9 | Điện trở suất ρ (đơn vị Ω·m) cho biết vật liệu cản dòng điện mạnh hay yếu; ρ càng nhỏ thì dẫn điện càng tốt. | Resistivity ρ (unit Ω·m) tells how strongly a material resists current; the smaller ρ is, the better it conducts. | none |
| kl-thu-hang | kim-loai-dan-dien | Hóa 9 | Trong bạc, đồng, vàng, nhôm, sắt: bạc dẫn điện tốt nhất, rồi đồng, rồi vàng (thứ 3), rồi nhôm, sắt kém nhất. | Among silver, copper, gold, aluminium and iron: silver conducts best, then copper, then gold (3rd), then aluminium, with iron the weakest. | none |
| kl-sat-gap-dong | kim-loai-dan-dien | Lý 9 | Điện trở suất của sắt gấp khoảng 6 lần của đồng. | Iron's resistivity is about 6 times copper's. | ⟨6, 0, ""⟩ |
| kl-bac-dong | kim-loai-dan-dien | Hóa 9 | Bạc dẫn điện tốt nhất nhưng đắt và dễ xỉn đen; đồng rẻ hơn nên được dùng làm dây điện. | Silver conducts best but is costly and tarnishes black; copper is cheaper, so it is used for wires. | none |
| kl-vang | kim-loai-dan-dien | Hóa 9 | Vàng vừa dẫn điện tốt vừa trơ: bề mặt không gỉ, không xỉn nên tiếp xúc điện luôn sạch; vì thế vàng được dùng mạ chân cắm, tiếp điểm và làm dây nối trong chip. | Gold both conducts well and is inert: it does not rust or tarnish, so its contacts stay clean; that is why it plates connectors and contacts and forms bonding wires in chips. | none |
| ct-dinh-nghia | chat-tro | Hóa 9, Hóa 10 | Trơ nghĩa là khó phản ứng hóa học (khó bị oxi hóa, không gỉ). Từ này không nói gì về chuyện dẫn điện. | "Inert" means hard to react chemically (hard to oxidise, no rust). It says nothing about conducting electricity. | none |
| ct-khi-hiem | chat-tro | Hóa 10 | Khí hiếm (He, Ne, Ar...) gồm các nguyên tử đứng riêng lẻ, lớp ngoài cùng đã đầy, không có electron tự do; ở điều kiện thường chúng vừa trơ về hóa học vừa cách điện, nhưng đó là hai chuyện khác nhau. | Noble gases (He, Ne, Ar...) are lone atoms with full outer shells and no free electrons; at ordinary conditions they are both chemically inert and electrical insulators, but those are two separate things. | none |

(Sources: Hóa 9 = `{ subject := .hoa, lop := 9 }`, Lý 7 = `{ subject := .ly, lop := 7 }`, etc.)

### Scene concept
`scene.data := ["resistivity"]`. Use `ctx.data.resistivity` (`key, symbol, name{vi,en}, resistivity{mantissa, exp10, unit, value}`) for the list of metals and their ρ; no ρ literal in the scene.
- Lattice: one `InstancedMesh` of spheres (r 0.28), grid 9 (x) by 4 (y) by 3 (z), spacing 0.85, centred; colour by material key: `ag` `palette.silver`, `cu` `palette.copper`, `au` `palette.gold`, `al` `palette.aluminium`, `fe` `palette.iron`. Static.
- Electrons: one `InstancedMesh`, 110 spheres (r 0.08, `palette.electron`) with seeded random (mulberry32) home position inside the box and frequencies `f1..f3` in 1.5 to 3.5, phases `ph1..ph3`. Position at time t (pure function of t): `x = wrap(x0 + drift * t)` into [-4.2, 4.2]; add `0.12 * sin(f*t + ph)` jitter on each axis. `drift = 0.12 * V / rho` where `rho = resistivity.value / 1e-8` and `V` is the slider value. Electrons drift toward +x. Markers: "+" box (red, x = 5) and "−" box (grey, x = -5) with literal labels `+` and `−`. Indicator lamp: sphere r 0.45 at (6.2, 0, 0), `MeshBasicMaterial` colour lerp `palette.panel` to `palette.warn` by `clamp(drift / 0.8, 0, 1)`.
- Argon mode (`ar`): no lattice and no electrons; 40 instanced spheres (r 0.22, `palette.anion`) wandering with Lissajous motion (amplitude 0.6) around fixed random homes in the same box; drift 0; lamp dark.
- Camera (0, 1.5, 11); `ctx.orbit()`.
- Controls: `ui.buttons` label `mat-label`, options one per dataset material (text = `ctx.tx(material.name)` plus ` (symbol)`) and `ar` (`mat-ar`), default `au`; `ui.slider` label `volt-label`, min 0, max 10, value 5, unit ` V`; readouts `ro-rho`, `ro-free`, `ro-note` (live).
- Readouts: `ro-rho` = `ctx.fmt(material.resistivity)` (for iron prefix text `rho-about` "khoảng"/"about"? NOT needed: the dataset value is 9.7); for `ar` the label `rho-huge`. `ro-free` = `free-yes` or `free-no`. `ro-note` = `note-<key>`.
- Labels: `lbl-ion` on a lattice corner, `lbl-electron` following electron 0 (invisible Object3D moved in `update`); in `ar` mode `lbl-atom` only.

### Scene labels (key = vi / en)
`mat-label` Vật liệu / Material; `mat-ar` Khí agon (Ar) / Argon gas (Ar); `volt-label` Hiệu điện thế / Voltage; `ro-rho` Điện trở suất ρ / Resistivity ρ; `ro-free` Electron tự do / Free electrons; `ro-note` Nhận xét / Note; `rho-huge` rất lớn (cách điện) / very large (insulator); `free-yes` Có: biển electron chuyển động giữa các ion kim loại / Yes: a sea of electrons moving between the metal ions; `free-no` Không có: các nguyên tử khí đứng riêng lẻ / None: the gas atoms stand alone; `lbl-ion` Ion kim loại (cố định) / Metal ion (fixed); `lbl-electron` electron tự do / free electron; `lbl-atom` Nguyên tử agon / Argon atom;
`note-ag` Bạc dẫn điện tốt nhất, nhưng đắt và dễ xỉn đen. / Silver conducts best, but it is costly and tarnishes.;
`note-cu` Đồng đứng thứ 2, rẻ hơn bạc nên làm dây điện. / Copper is 2nd and cheaper than silver, so it makes the wires.;
`note-au` Vàng đứng thứ 3 về dẫn điện, sau bạc và đồng. Vàng còn rất trơ nên không gỉ. / Gold is 3rd for conduction, after silver and copper. It is also very inert, so it never rusts.;
`note-al` Nhôm nhẹ, dẫn điện kém đồng một chút. / Aluminium is light and conducts a little worse than copper.;
`note-fe` Sắt có ρ gấp khoảng 6 lần đồng, dẫn điện kém hơn nhiều. / Iron's ρ is about 6 times copper's, so it conducts much worse.;
`note-ar` Agon là khí trơ: khó phản ứng hóa học. Và ở điều kiện thường nó cách điện vì không có electron tự do. / Argon is a noble gas: hard to react chemically. And at ordinary conditions it insulates because it has no free electrons.

### Prose outline
- `lead` vi: "Vàng dẫn điện rất tốt. Chữ 'trơ' nghe hơi giống 'không dẫn điện', nhưng nó chỉ có nghĩa là khó phản ứng hóa học." en equivalent.
- `core` (4): kim loại có electron tự do nên dẫn điện; ρ càng nhỏ càng dẫn tốt; thứ hạng bạc, đồng, vàng, nhôm, sắt (cite `{q:rho-ag}`, `{q:rho-au}`); trơ = khó phản ứng hóa học, không liên quan trực tiếp tới dẫn điện.
- `sections`: "Vì sao kim loại dẫn điện?"; "Xếp hạng dẫn điện" (table: caption "Điện trở suất ở 20 °C", columns kim loại / ρ / nhận xét; ρ cells MUST be `{q:rho-ag}` ... in both languages); "'Trơ' là gì?"; "Vì sao vàng được ưa chuộng trong đồ điện tử?" (short; link `[Bài 14](lesson:chat-ban-dan-va-chip)`); one sentence linking `[Bài 7](lesson:dong-dien-va-dien-tro)` for điện trở suất.
- `confusions` (3): "Vàng không dẫn điện" sai, vàng dẫn điện tốt (thứ 3); "trơ = cách điện" sai, khí trơ cách điện vì không có electron tự do chứ không phải vì chúng trơ; "chất dẫn điện tốt nhất thì dùng cho mọi thứ" sai (giá, độ bền).
- `selfCheck` (3): xếp bạc, đồng, vàng theo dẫn điện từ tốt đến kém (Ag, Cu, Au; ρ nhỏ hơn là tốt hơn); "vàng là kim loại trơ" có nghĩa vàng không dẫn điện không? (không; trơ là chuyện hóa học); vì sao khí agon cách điện? (nguyên tử riêng lẻ, không có electron tự do).
- `scene.alt`, `altLong`, `caption` (vi: "Chọn vật liệu và kéo thanh hiệu điện thế. Electron xanh trôi nhanh hơn nghĩa là kim loại đó dẫn điện tốt hơn. Chọn khí agon để thấy cảnh không có electron tự do.") in both languages. Scene speeds are illustrative, say so in the caption's second sentence if room ("Hình chỉ minh họa").

---
## Lesson B: `day-hoat-dong-hoa-hoc` (Bài 9)

Concept `day-hoat-dong`; fact sources `[{ subject := .hoa, lop := 9 }]`. Lean file: `import Knowledge.Basic`, `import Knowledge.Data.Datasets`, and in the lesson `mnemonic := some Knowledge.Data.activityMnemonic`.

### Facts
| id | vi | en |
|---|---|---|
| hd-day | Dãy hoạt động hóa học của kim loại (theo SGK): K, Na, Mg, Al, Zn, Fe, Pb, (H), Cu, Ag, Au. Mức độ hoạt động giảm dần từ trái sang phải. H không phải kim loại, được đặt vào dãy để làm mốc. | The reactivity series of metals (textbook version): K, Na, Mg, Al, Zn, Fe, Pb, (H), Cu, Ag, Au. Reactivity falls from left to right. H is not a metal; it sits in the series as a reference point. |
| hd-axit | Kim loại đứng trước H tác dụng với dung dịch axit loãng (HCl, H₂SO₄ loãng) và giải phóng khí H₂; kim loại đứng sau H (Cu, Ag, Au) thì không. | A metal above H reacts with dilute acid (HCl, dilute H₂SO₄) and releases H₂ gas; metals below H (Cu, Ag, Au) do not. |
| hd-muoi | Kim loại đứng trước đẩy được kim loại đứng sau ra khỏi dung dịch muối của nó. Ví dụ: Fe + CuSO₄ → FeSO₄ + Cu; Cu + 2AgNO₃ → Cu(NO₃)₂ + 2Ag. | A metal higher in the series pushes a lower metal out of its salt solution. Examples: Fe + CuSO₄ → FeSO₄ + Cu; Cu + 2AgNO₃ → Cu(NO₃)₂ + 2Ag. |
| hd-ngoai-le | K và Na phản ứng với nước ngay ở nhiệt độ thường (2Na + 2H₂O → 2NaOH + H₂↑) nên không dùng để đẩy kim loại khỏi dung dịch muối. | K and Na react with water at room temperature (2Na + 2H₂O → 2NaOH + H₂↑), so they cannot be used to displace metals from salt solutions. |
| hd-vang | Vàng đứng cuối dãy nên rất khó phản ứng hóa học: có thể gặp ở dạng đơn chất trong tự nhiên, không gỉ, không xỉn. Vàng chỉ tan trong nước cường toan (hỗn hợp axit nitric đặc và axit clohiđric đặc). | Gold is last in the series, so it hardly reacts: it can occur as the pure metal in nature, and it neither rusts nor tarnishes. Gold dissolves only in aqua regia (a mix of concentrated nitric and hydrochloric acid). |
| hd-nghia-hoat-dong | "Hoạt động" ở đây nghĩa là dễ phản ứng hóa học, không liên quan tới khả năng dẫn điện: vàng đứng cuối dãy nhưng dẫn điện tốt. | "Reactive" here means easy to react chemically; it has nothing to do with conducting electricity: gold is last in the series yet conducts very well. |
| hd-thuy-ngan | Thủy ngân (Hg) không có trong dãy rút gọn; trong dãy đầy đủ nó nằm giữa Cu và Ag. | Mercury (Hg) is not in the short series; in the fuller series it sits between Cu and Ag. |

### Scene concept
`scene.data := ["activitySeries", "solutions", "reactions"]`.
- Top row: one sphere per `ctx.data.activitySeries` entry in order (r 0.3; the H entry r 0.22), `x = (i - 5) * 0.85`, `y = 2.9`. Colours by symbol: K `0xd1d5db`, Na `0xe5e7eb`, Mg `0xcbd5e1`, Al `palette.aluminium`, Zn `0x9fb3c8`, Fe `palette.iron`, Pb `0x6b7280`, H `0x38bdf8`, Cu `palette.copper`, Ag `palette.silver`, Au `palette.gold`. Labels = symbol (H shows `(H)`). Two labels `lbl-strong` (left end) and `lbl-weak` (right end) at y = 2.2. The sphere of the chosen metal and the sphere of the solution's element (`solution.ion`) are scaled 1.4. The scene never shows the Vietnamese mnemonic.
- Beaker at y offset -1.0: open `CylinderGeometry(1.4, 1.4, 2.4, 32, 1, true)` wireframe (`palette.muted`); liquid `CylinderGeometry(1.3, 1.3, 1.6, 32)` transparent, colour by solution key: `hcl` `0x93c5fd` opacity .30, `feso4` `0x86efac` .35, `cuso4` `0x2563eb` .45, `agno3` `0xcbd5e1` .25. Strip `BoxGeometry(0.3, 2.2, 0.1)` at x = 0, y = -0.6, colour of the metal (Mg `0xcbd5e1`, Zn `0x9fb3c8`, Fe `palette.iron`, Cu `palette.copper`, Ag `palette.silver`, Au `palette.gold`); if a reaction occurs `scale.x = 1 - 0.3 * p`.
- Metals offered: entries of `activitySeries` with `testable === true` (Mg, Zn, Fe, Cu, Ag, Au); solutions: all of `ctx.data.solutions` (text `ctx.tx(label)`).
- Reaction rule computed from data, never hard-coded: `iM` = index of the metal in `activitySeries`; `iX` = index of the entry whose symbol equals `solution.ion`; reaction occurs iff `iM < iX`. Equation = `reactions.find(r => r.metal === metal.symbol && r.solution === solution.key)?.equation` (the build guarantees it exists whenever the rule says yes).
- With progress `p = time / 100`: acid case (`ion === 'H'`): 40 bubbles (InstancedMesh r 0.06) visible for `j < floor(40 p)`, `y = -1.4 + ((t * 0.7 + j * 0.37) % 1) * 2.0`, fixed random x and z inside radius 1.0. Displacement case: 30 small spheres (r 0.07) of the displaced metal's colour (`ion` colour table above) at fixed random spots on the strip surface, visible for `j < floor(30 p)`.
- Controls: `ui.buttons` `metal-label` (value `Zn`), `ui.buttons` `sol-label` (value `hcl`), `ui.slider` `time-label` (0 to 100, value 60, unit `%`); readouts `ro-react`, `ro-eq`.
- Readout texts: occurs and acid: `yes-acid` {m}; occurs and salt: `yes-salt` {m, x}; no and acid: `no-acid` {m}; no and salt: `no-salt` {m, x}; same element (`metal.symbol === solution.ion`): `same`. Equation: the string, or `eq-none` when there is none.
- Camera (0, 0.8, 11); `ctx.orbit({ minAzimuthAngle: -0.6, maxAzimuthAngle: 0.6 })`.

### Scene labels
`metal-label` Thanh kim loại / Metal strip; `sol-label` Dung dịch / Solution; `time-label` Thời gian / Time; `ro-react` Có phản ứng không? / Does it react?; `ro-eq` Phương trình / Equation; `eq-none` Không có / None; `lbl-strong` Hoạt động mạnh / More reactive; `lbl-weak` yếu / less;
`yes-acid` Có: {m} đứng trước H trong dãy nên đẩy được hiđro ra khỏi axit, có khí H₂ thoát ra. / Yes: {m} is above H in the series, so it pushes hydrogen out of the acid and H₂ bubbles off.;
`yes-salt` Có: {m} đứng trước {x} trong dãy nên đẩy được {x} ra khỏi dung dịch. / Yes: {m} is above {x} in the series, so it displaces {x} from the solution.;
`no-acid` Không: {m} đứng sau H trong dãy nên không đẩy được hiđro ra khỏi axit. / No: {m} is below H in the series, so it cannot push hydrogen out of the acid.;
`no-salt` Không: {m} đứng sau {x} trong dãy nên không đẩy được {x}. / No: {m} is below {x} in the series, so it cannot displace {x}.;
`same` Không có gì xảy ra: cùng một kim loại. / Nothing happens: it is the same metal.

### Prose outline
- `lead`: "Có kim loại phản ứng rất mạnh, có kim loại gần như đứng yên. Dãy hoạt động hóa học xếp chúng từ mạnh đến yếu để ta đoán trước phản ứng."
- `core` (4): the series; reactivity falls left to right; a metal above H pushes hydrogen out of acids; a metal above another pushes it out of its salt solution.
- `sections`: "Dãy hoạt động hóa học của kim loại" (use `hd-day` content; vi only: one sentence saying there is a Vietnamese memory phrase shown in the box below; do NOT write that sentence in English and do not type the phrase); "Quy tắc 1: phản ứng với axit"; "Quy tắc 2: đẩy kim loại khỏi muối" (with the two examples); "Còn Na và K thì sao?" (`hd-ngoai-le`); "Vàng đứng cuối nghĩa là gì?" (`hd-vang`; link `[Bài 4](lesson:kim-loai-dan-dien-va-chat-tro)`); a short paragraph on mercury (`hd-thuy-ngan`; in Vietnamese you may add that some people extend the Vietnamese phrase with the word "Hàng" for Hg: the phrase itself still lives only in the mnemonic box).
- `confusions` (3): "vàng đứng cuối dãy nên không dẫn điện" sai (dãy nói về phản ứng hóa học); K, Na không dùng để đẩy kim loại khỏi dung dịch muối vì phản ứng với nước trước; H không phải kim loại, chỉ là mốc so sánh với axit.
- `selfCheck` (3): sắt có đẩy được đồng khỏi dung dịch CuSO₄ không, viết phương trình (Fe + CuSO₄ → FeSO₄ + Cu); đồng có tác dụng với HCl loãng không, vì sao (không, Cu đứng sau H); vì sao vàng có thể nằm trong tự nhiên ở dạng đơn chất và đồ vàng không xỉn (đứng cuối dãy, rất khó phản ứng).

## Acceptance
```
cd /home/user/knowledge-solo-engineer && export PATH="$HOME/.elan/bin:$PATH"
lake build 2>&1 | tail -1 && lake exe export && node scripts/render.mjs && node scripts/check.mjs --only kim-loai-dan-dien-va-chat-tro,day-hoat-dong-hoa-hoc
# expect last line: CHECK PASSED (6 pages)
grep -c "Khi Nào May Áo Giáp Sắt Phải Hỏi Cửa Á Âu" dist/bai/day-hoat-dong-hoa-hoc/index.html
# expect: at least 1
grep -c "Khi Nào\|class=\"mnemonic\"" dist/en/lesson/day-hoat-dong-hoa-hoc/index.html dist/web/static/assets/scenes/day-hoat-dong-hoa-hoc.js 2>/dev/null; grep -rc "Khi Nào" dist/en dist/assets
# expect: 0 everywhere (the English page and the scenes never contain the Vietnamese phrase)
grep -c "2,44" dist/bai/kim-loai-dan-dien-va-chat-tro/index.html; grep -c "2.44" dist/en/lesson/kim-loai-dan-dien-va-chat-tro/index.html
# expect: at least 1 each (comes from {q:rho-au})
grep -c "<details>" dist/bai/day-hoat-dong-hoa-hoc/index.html
# expect: 3
```
