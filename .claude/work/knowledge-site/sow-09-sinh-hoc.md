# SOW-09: sinh học (Bài 12 tế bào, Bài 13 ADN và di truyền)

Read first: `plan.md` sections 3, 6 to 8 and 10, and the reference lesson from SOW-03. Depends on: SOW-01, 02, 03. Parallel-safe: yes.

## Create / edit
- Edit `Knowledge/Data/Lessons/TeBao.lean`, `Knowledge/Data/Lessons/AdnDiTruyen.lean`.
- Create `web/static/assets/scenes/te-bao.js`, `web/static/assets/scenes/adn-di-truyen.js`.

## Do not touch
Everything else. Rules: plan.md 3.1 (general public, plain words, explain each term at first use, vi then en, only the facts below, `{q:}` for numbers, no model names). Use the pre-2016 Vietnamese book words (ribôxôm, nuclêôtit, gen trội / gen lặn, NST), English side with the terms in plan.md 3.2. Scenes are illustrations, not to scale; say so in captions.

---
## Lesson A: `te-bao` (Bài 12)

Concepts `te-bao` (Sinh 6, 8, 10), `bao-quan` (Sinh 10).

### Facts (no quantities)
| id | concept | sources | vi | en |
|---|---|---|---|---|
| tb-don-vi | te-bao | Sinh 6, 8, 10 | Tế bào là đơn vị cấu tạo và chức năng cơ bản của mọi cơ thể sống. | The cell is the basic unit of structure and function of every living thing. |
| tb-hooke | te-bao | Sinh 6 | Năm 1665, Rô-bơ Húc (Hooke) nhìn lát mỏng vỏ cây bần dưới kính hiển vi và gọi các ô nhỏ đó là "tế bào". | In 1665 Robert Hooke looked at a thin slice of cork under a microscope and called the tiny boxes "cells". |
| tb-ba-phan | te-bao | Sinh 6, 8 | Một tế bào gồm màng sinh chất, chất tế bào và nhân (tế bào nhân sơ thì chỉ có vùng nhân). | A cell has a cell membrane, cytoplasm and a nucleus (a prokaryotic cell has only a nuclear region). |
| tb-nhan-so-thuc | te-bao | Sinh 10 | Tế bào nhân sơ (vi khuẩn) chưa có màng nhân, ADN nằm trong vùng nhân; tế bào nhân thực (động vật, thực vật, nấm) có nhân với màng nhân bao quanh và nhiều bào quan, và thường lớn hơn nhiều. | A prokaryotic cell (bacteria) has no nuclear membrane, its DNA lies in a nuclear region; a eukaryotic cell (animals, plants, fungi) has a nucleus wrapped in a membrane, many organelles, and is usually much larger. |
| tb-thuc-vat | te-bao | Sinh 6 | Tế bào thực vật có thêm thành tế bào (xenlulôzơ), lục lạp và không bào lớn; tế bào động vật không có những thứ này. | A plant cell also has a cell wall (cellulose), chloroplasts and a large vacuole; an animal cell has none of these. |
| bq-nhan | bao-quan | Sinh 10 | Nhân chứa ADN và điều khiển hoạt động của tế bào. | The nucleus holds the DNA and directs the cell's activities. |
| bq-ti-the | bao-quan | Sinh 10 | Ti thể là nơi hô hấp tế bào: biến chất dinh dưỡng thành năng lượng dạng ATP mà tế bào dùng được. | Mitochondria carry out cellular respiration: they turn nutrients into ATP, the form of energy the cell can use. |
| bq-luc-lap | bao-quan | Sinh 10 | Lục lạp chỉ có ở tế bào thực vật (và tảo), chứa diệp lục và là nơi quang hợp. | Chloroplasts exist only in plant cells (and algae), contain chlorophyll and are where photosynthesis happens. |
| bq-ribosom | bao-quan | Sinh 10 | Ribôxôm là nơi tổng hợp prôtêin. | Ribosomes are where proteins are made. |

### Scene concept
No dataset. A cut-away 3D cell.
- Animal cell: membrane = `SphereGeometry(3, 48, 32, 0, 1.5π)` (a quarter cut away) translucent (`palette.accent`, opacity .25, double-sided); plant cell: translucent box 5.6 x 4.4 x 4.4 as the cell wall (`palette.good`, opacity .2) plus an inner membrane box 5.2 x 4.0 x 4.0 (`palette.accent`, opacity .2), same cut-away by leaving the front-right quarter open (acceptable: omit the front face and the right face).
- Organelles (cytoplasm region): nucleus sphere r 0.9 at (0.3, 0, 0) (`palette.anion`) with a smaller darker nucleolus; 4 mitochondria (capsules r 0.2, length 0.7, `palette.bad`) at fixed positions; 40 ribosomes (InstancedMesh r 0.05, `palette.warn`); plant only: 6 chloroplasts (flattened ellipsoids, `palette.good`) near the wall and a big vacuole (sphere r 1.3, translucent `0x93c5fd`, opacity .3, at (-1.5, 0.3, 0.3)). Organelles rotate/wobble slightly with `t`.
- Controls: `ui.buttons` `kind-label` options `animal` (`kind-animal`), `plant` (`kind-plant`), default `animal`; `ui.buttons` `part-label` options `none`, `membrane`, `nucleus`, `mito`, `chloro`, `ribo`, `wall` (texts `part-*`), default `none`; readouts `ro-part` and `ro-desc` (live).
- Selecting a part highlights it (emissive/brightness x1.6 and scale 1.15) and dims the others to 40%. If the part does not exist in the current kind (`chloro` or `wall` in animal mode), show `desc-missing`. `ro-desc` texts: `desc-<part>` (labels below). Switching kind rebuilds the cell (dispose removed meshes yourself).
- Camera (3.5, 2.5, 8.5) looking at origin; `ctx.orbit()`. Static labels (always shown if present in this kind): `part-nucleus` at the nucleus, `part-mito` at one mitochondrion.

### Scene labels
`kind-label` Loại tế bào / Cell type; `kind-animal` Động vật / Animal; `kind-plant` Thực vật / Plant; `part-label` Xem bộ phận / Look at; `part-none` Tất cả / All; `part-membrane` Màng sinh chất / Cell membrane; `part-nucleus` Nhân / Nucleus; `part-mito` Ti thể / Mitochondria; `part-chloro` Lục lạp / Chloroplasts; `part-ribo` Ribôxôm / Ribosomes; `part-wall` Thành tế bào / Cell wall; `ro-part` Bộ phận / Part; `ro-desc` Làm gì / What it does;
`desc-none` Kéo để xoay tế bào, rồi chọn một bộ phận. / Drag to turn the cell, then pick a part.;
`desc-membrane` Màng mỏng bao quanh, kiểm soát chất đi vào và đi ra. / A thin skin around the cell that controls what goes in and out.;
`desc-nucleus` Chứa ADN và điều khiển hoạt động của tế bào. / Holds the DNA and directs the cell.;
`desc-mito` Nơi hô hấp tế bào: biến chất dinh dưỡng thành năng lượng ATP. / Where cellular respiration turns nutrients into ATP energy.;
`desc-chloro` Chứa diệp lục, nơi quang hợp (chỉ có ở thực vật). / Contain chlorophyll, where photosynthesis happens (plants only).;
`desc-ribo` Những hạt nhỏ tổng hợp prôtêin. / Tiny grains that make proteins.;
`desc-wall` Lớp vỏ cứng ngoài màng, giữ hình dạng tế bào (chỉ có ở thực vật). / A tough layer outside the membrane that keeps the cell's shape (plants only).;
`desc-missing` Bộ phận này không có ở tế bào động vật. / Animal cells do not have this part.

### Prose outline
- `lead`: "Bạn, con mèo và cây hoa đều được xây từ những 'viên gạch' rất nhỏ gọi là tế bào."
- `core` (4): tế bào là đơn vị cơ bản của sự sống; gồm màng, chất tế bào, nhân; nhân sơ khác nhân thực; mỗi bào quan có việc riêng (nhân, ti thể, lục lạp, ribôxôm).
- `sections`: "Tế bào là gì?" (`tb-don-vi`, `tb-hooke`); "Ba phần chính" (`tb-ba-phan`); "Nhân sơ và nhân thực" (`tb-nhan-so-thuc`); "Các bào quan" (table: bào quan / việc làm / có ở; texts from facts); "Động vật và thực vật khác nhau thế nào?" (`tb-thuc-vat`).
- `confusions` (3): ti thể không "tạo ra" năng lượng từ hư không mà chuyển hóa năng lượng của thức ăn thành ATP (cf. `[Bài 6](lesson:nang-luong)`); tế bào vi khuẩn vẫn có ADN, chỉ là không có màng nhân; lục lạp không có ở tế bào động vật.
- `selfCheck` (3): bộ phận nào có ở tế bào thực vật mà không có ở tế bào động vật? (thành tế bào, lục lạp, không bào lớn); ADN nằm ở đâu trong tế bào người? (trong nhân); vi khuẩn là tế bào nhân sơ hay nhân thực? (nhân sơ).

---
## Lesson B: `adn-di-truyen` (Bài 13)

Concepts `adn` (Sinh 9, 12), `di-truyen-mendel` (Sinh 9).

### Facts
| id | concept | sources | vi | en | quantity |
|---|---|---|---|---|---|
| adn-xoan-kep | adn | Sinh 9 | ADN có cấu trúc xoắn kép gồm hai mạch song song; cấu trúc này được Oát-xơn và Crích mô tả năm 1953. | DNA is a double helix of two parallel strands; Watson and Crick described its structure in 1953. | none |
| adn-nuclêôtit | adn | Sinh 9 | ADN được xây từ bốn loại nuclêôtit, kí hiệu A, T, G, X (X là xitôzin). | DNA is built from four kinds of nucleotides, A, T, G and C (C is cytosine; Vietnamese books write X). | none |
| adn-bo-sung | adn | Sinh 9 | Hai mạch ghép đôi theo nguyên tắc bổ sung: A với T (2 liên kết hiđro), G với X (3 liên kết hiđro). | The two strands pair by complementarity: A with T (2 hydrogen bonds), G with C (3 hydrogen bonds). | none |
| adn-nhan-doi | adn | Sinh 9 | Khi nhân đôi, hai mạch tách ra và mỗi mạch làm khuôn để ghép mạch mới theo nguyên tắc bổ sung. Kết quả là hai ADN giống hệt ADN mẹ, mỗi ADN giữ lại một mạch cũ. | When DNA copies itself, the strands separate and each serves as a template for a new partner strand. The result is two identical DNAs, each keeping one old strand. | none |
| adn-gen | adn | Sinh 9 | Gen là một đoạn ADN mang thông tin quy định một loại prôtêin. | A gene is a stretch of DNA carrying the information for one protein. | none |
| adn-nst | adn | Sinh 9 | ADN cuộn gói cùng prôtêin thành nhiễm sắc thể (NST) trong nhân; tế bào người có 46 NST (23 cặp). | DNA is wound with proteins into chromosomes inside the nucleus; a human cell has 46 chromosomes (23 pairs). | ⟨46, 0, ""⟩ |
| mdl-lai | di-truyen-mendel | Sinh 9 | Menđen lai các giống đậu Hà Lan khác nhau về một tính trạng: đời con F₁ đều mang tính trạng trội, đời F₂ phân li theo tỉ lệ 3 trội : 1 lặn. | Mendel crossed pea varieties that differ in one trait: all F₁ offspring show the dominant trait, and F₂ splits 3 dominant : 1 recessive. | none |
| mdl-gen | di-truyen-mendel | Sinh 9 | Mỗi tính trạng do một cặp gen quy định. Gen trội (viết hoa, A) lấn át gen lặn (viết thường, a): kiểu gen AA và Aa biểu hiện tính trạng trội, chỉ aa biểu hiện tính trạng lặn. | Each trait is set by a pair of genes. A dominant gene (capital, A) overrides a recessive one (small, a): genotypes AA and Aa show the dominant trait, only aa shows the recessive one. | none |
| mdl-aa-aa | di-truyen-mendel | Sinh 9 | Phép lai Aa × Aa cho đời con 1 AA : 2 Aa : 1 aa, tức 3 trội : 1 lặn. | The cross Aa × Aa gives 1 AA : 2 Aa : 1 aa, which is 3 dominant : 1 recessive. | none |

### Scene concept
No dataset. A rotating double helix that can "unzip" and copy itself.
- Sequence (constant in the scene, illustrative): `ATGCCGATTAGCTAGGCATC` (20 base pairs). Complement: A to T, T to A, G to C, C to G (the letter C is shown as `base-c` label: X in Vietnamese, C in English).
- Helix: axis y, height 8 (y from -4 to 4), radius 1, 2.5 turns. Backbones: two chains of small spheres (r 0.08, `palette.silver`) every 1/6 pair, plus thin tubes or lines; rungs: for pair i, base A sphere on strand 1 at angle `θ_i`, its partner on strand 2 at `θ_i + π`; bases are spheres (r 0.17) joined to the backbone by thin cylinders. Colours: A `palette.bad`, T `palette.warn`, G `palette.good`, C `palette.electron`. The whole helix rotates about y with angle `0.4 * t`.
- Control: `ui.slider` `unzip-label` (0 to 100, step 1, value 0, unit `%`). Unzipping starts at the top: pair `i` (0 at top) separation `s_i = clamp(p * 1.5 * N - i, 0, 1)` (N = 20, p = slider/100) widens the two strands apart along x by `s_i * 1.4` and bends them outward. Copying: where `s_i > 0.5`, a new "ghost" complementary base (same colours, opacity .55) appears next to each separated old base on both strands (the ghost of strand 1's base is the complement, and vice versa).
- Controls also: `ui.buttons` `view-label` options `all` (`view-all`), `pairs` (`view-pairs`: hide backbones, show only bases), default `all`. Readouts: `ro-pairs` = `fmt-pairs` `{n}` separated pairs; `ro-rule` = `rule-text`; readouts live: false for `ro-pairs`.
- Camera (0, 0.5, 11); `ctx.orbit()` limited polar angle; labels `lbl-strand` (top of strand 1), `lbl-pair` (pointing at one A–T pair, text from `lbl-pair`).

### Scene labels
`unzip-label` Tách hai mạch (nhân đôi ADN) / Unzip the strands (DNA copying); `view-label` Hiển thị / Show; `view-all` Cả khung xương / Backbone and bases; `view-pairs` Chỉ các bazơ / Bases only; `ro-pairs` Cặp bazơ đã tách / Base pairs separated; `ro-rule` Quy tắc ghép cặp / Pairing rule; `fmt-pairs` {n} / 20 / {n} / 20; `rule-text` A ghép T, G ghép X (C) / A pairs with T, G pairs with C; `base-c` X / C; `lbl-strand` mạch ADN / DNA strand; `lbl-pair` cặp bazơ A–T / A–T base pair.

### Prose outline
- `lead`: "Trong nhân mỗi tế bào có một phân tử dài mang thông tin để xây dựng nên bạn. Nó có tên là ADN."
- `core` (4): ADN xoắn kép với 4 loại nuclêôtit; A–T và G–X ghép đôi; ADN nhân đôi bằng cách tách mạch rồi mỗi mạch làm khuôn; gen là đoạn ADN, ADN cuộn thành NST; Menđen: gen trội/lặn và tỉ lệ 3 : 1 (5 items at most).
- `sections`: "ADN là gì?" (`adn-xoan-kep`, `adn-nuclêôtit`, `adn-bo-sung`); "ADN tự sao chép" (`adn-nhan-doi`); "Gen, ADN và nhiễm sắc thể" (`adn-gen`, cite `{q:adn-nst}`); "Menđen và đậu Hà Lan" (`mdl-lai`, `mdl-gen`; a Punnett table for Aa × Aa with caption; cells `Text.both` such as `AA`, `Aa`, `aa`; `mdl-aa-aa`).
- `confusions` (3): gen, ADN và NST là ba cấp độ khác nhau (gen là đoạn của ADN, ADN cuộn lại thành NST); "trội" không có nghĩa là phổ biến hơn hay tốt hơn, chỉ là biểu hiện được khi có mặt; A không ghép với G, đúng quy tắc là A–T và G–X.
- `selfCheck` (3): một mạch ADN có trình tự ATGC thì mạch bổ sung là gì? (TACG); lai Aa × Aa, tỉ lệ kiểu hình? (3 trội : 1 lặn); gen khác ADN thế nào? (gen là một đoạn của ADN mang thông tin cho một prôtêin).

## Acceptance
```
cd /home/user/knowledge-solo-engineer && export PATH="$HOME/.elan/bin:$PATH"
lake build 2>&1 | tail -1 && lake exe export && node scripts/render.mjs && node scripts/check.mjs --only te-bao,adn-di-truyen
# expect last line: CHECK PASSED (6 pages)
grep -c "<details>" dist/bai/te-bao/index.html dist/en/lesson/adn-di-truyen/index.html
# expect: 3 for each file (or 2 if you wrote 2 questions; 2 or 3 is allowed)
grep -c "46" dist/bai/adn-di-truyen/index.html
# expect: at least 1
```
