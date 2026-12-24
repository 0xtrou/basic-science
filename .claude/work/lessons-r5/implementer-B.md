# Lesson sheet B (wave 1)

Follow `brief.md`. In your practice and image file names, <letter> is B.

## chuyen-dong-nem

- Titles: Chuyển động ném / Projectile motion. File `Knowledge/Data/Lessons/ChuyenDongNem.lean`. Concept `chuyen-dong-nem`.
- Labels: `first` θ (°) / θ (°) · `result` d (m) / d (m). Slider 0 to 90. Example: 45 gives 10.2041.
- Model: launch and landing at the same height, v = 10 m/s, g = 9.8 m/s², no air drag: d = v²·sin(2θ)/g.
- Cover: dropped vs thrown horizontally from 1.8 m: both take about 0.61 s; complementary angles 30° and 60° give the same range (8.84 m); at the top the speed is horizontal, not zero; real balls fly shorter because of drag, best angle then below 45°.
- Often misremembered: vật ném ngang rơi chậm hơn vật thả; ở điểm cao nhất vận tốc bằng 0; phải có lực đẩy vật bay tới trước suốt đường bay.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `nem-doc-lap` | Chuyển động ném phân tích thành hai chuyển động độc lập: ngang thẳng đều, dọc rơi với gia tốc g | none | ly 10 |
| `nem-g` | Gia tốc rơi tự do gần mặt đất khoảng 9.8 m/s² | `⟨98, -1, "m/s²"⟩` | ly 10 |
| `nem-tam-xa` | Tầm xa khi bỏ qua sức cản và điểm rơi ngang điểm ném: d = v² sin 2θ/g | none | ly 10 |
| `nem-45` | Với v = 10 m/s, tầm xa lớn nhất ở 45° là khoảng 10.2 m | `⟨102, -1, "m"⟩` | ly 10 |

## dong-luong-va-va-cham

- Titles: Động lượng và va chạm / Momentum and collisions. File `Knowledge/Data/Lessons/DongLuongVaVaCham.lean`. Concept `dong-luong`.
- Labels: `first` m₂ (kg) / m₂ (kg) · `result` v′ (m/s) / v′ (m/s). Slider 0 to 4000. Example: 1500 gives 8.
- Model: a 1000 kg car at 20 m/s hits a car of mass m₂ at rest and they lock together, outside forces negligible during impact: v′ = 1000·20/(1000 + m₂).
- Cover: kinetic energy drops from 200 kJ to 80 kJ, the rest bends metal and becomes heat; the light car changes speed more, so its passengers are at more risk although forces are equal; airbags lengthen Δt; rocket and recoil.
- Often misremembered: xe nhẹ chịu lực lớn hơn xe nặng; động lượng và động năng là một; va chạm mềm làm mất động lượng.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `dl-dinh-nghia` | Động lượng p = m·v, đơn vị kg·m/s | none | ly 10 |
| `dl-bao-toan` | Tổng động lượng của hệ cô lập không đổi | none | ly 10 |
| `dl-newton-3` | Hai vật tác dụng lên nhau hai lực bằng độ lớn, ngược chiều | none | ly 10 |
| `dl-xung-luong` | Độ biến thiên động lượng bằng xung lượng của lực: F·Δt = Δp | none | ly 10 |
| `dl-vi-du` | Xe 1000 kg chạy 20 m/s dính vào xe 1500 kg đứng yên: vận tốc chung 8 m/s | `⟨8, 0, "m/s"⟩` | ly 10 |

## don-bay-va-momen

- Titles: Đòn bẩy và mômen lực / Levers and torque. File `Knowledge/Data/Lessons/DonBayVaMomen.lean`. Concept `momen-luc`.
- Labels: `first` L (m) / L (m) · `result` F (N) / F (N). Slider 0.5 to 3. Example: 1.5 gives 200.
- Model: a 600 N load 0.5 m from the pivot balanced by force F at distance L, forces perpendicular to a weightless bar: F = 600·0.5/L.
- Cover: why door handles sit far from the hinge; spanner length; seesaw with a child and an adult; scissors vs tweezers; work equality: raise load 0.1 m, hand moves 0.3 m, 60 J either way.
- Often misremembered: đòn bẩy tạo thêm năng lượng; chỉ độ lớn của lực mới quan trọng, đặt ở đâu cũng được; mômen (N·m) và công (J) là một.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `mm-dinh-nghia` | Mômen lực M = F·d, với d là khoảng cách từ trục quay đến giá của lực; đơn vị N·m | none | ly 10 |
| `mm-can-bang` | Vật có trục quay cân bằng khi tổng mômen làm quay xuôi bằng tổng mômen làm quay ngược | none | ly 10 |
| `mm-vi-du` | Tải 600 N cách trục 0.5 m cần lực 200 N ở cách trục 1.5 m | `⟨200, 0, "N"⟩` | ly 10 |
| `mm-cong` | Đòn bẩy không cho lợi về công: lợi bao nhiêu lần về lực thì thiệt bấy nhiêu lần về đường đi | none | ly 8 |

## truyen-nhiet

- Titles: Truyền nhiệt: dẫn, đối lưu, bức xạ / Heat transfer: conduction, convection, radiation. File `Knowledge/Data/Lessons/TruyenNhiet.lean`. Concept `truyen-nhiet`.
- Labels: `first` d (cm) / d (cm) · `result` P (W) / P (W). Slider 1 to 20. Example: 5 gives 16.
- Model: steady conduction through 1 m² of foam, λ = 0.04 W/(m·K), surfaces 20 °C apart: P = λSΔt/d (d in metres).
- Cover: one everyday example of each way; a vacuum flask blocks all three; why a tile floor feels colder than a mat at the same temperature; foil reflects radiation; insulation also keeps cold things cold.
- Often misremembered: áo len tự sinh hơi ấm; cái lạnh truyền vào nhà (thật ra nhiệt đi ra); sàn gạch lạnh hơn thảm trong cùng phòng.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `tn-ba-cach` | Nhiệt truyền bằng dẫn nhiệt, đối lưu và bức xạ nhiệt | none | ly 8 |
| `tn-dan-nhiet` | Chất khí dẫn nhiệt kém nhất, chất rắn tốt hơn, kim loại dẫn nhiệt tốt nhất | none | ly 8 |
| `tn-xop` | Hệ số dẫn nhiệt của xốp cách nhiệt thông dụng khoảng 0.04 W/(m·K) | `⟨4, -2, "W/(m·K)"⟩` | ext:Jelle, B. P. (2011). Traditional, state-of-the-art and future thermal building insulation materials and solutions. Energy and Buildings 43, 2549-2563. |
| `tn-vi-du` | Tấm xốp 1 m² dày 5 cm, hai mặt chênh 20 °C, để lọt 16 W | `⟨16, 0, "W"⟩` | ext:Ling, S. J., Sanny, J. and Moebs, W. (2016). University Physics Volume 2, section 1.6. OpenStax. |
| `tn-chan-khong` | Bức xạ nhiệt truyền được qua chân không | none | ly 8 |

## tinh-dien-va-tu-dien

- Titles: Tĩnh điện và tụ điện / Static electricity and capacitors. File `Knowledge/Data/Lessons/TinhDienVaTuDien.lean`. Concept `tinh-dien`.
- Labels: `first` r (cm) / r (cm) · `result` F (N) / F (N). Slider 5 to 50. Example: 10 gives 0.898755.
- Model: two point charges of 1 µC each in vacuum (air is almost the same): F = kq²/r², k = 8.98755×10⁹ N·m²/C².
- Cover: rubbing moves electrons, creates none; lightning; capacitor in a camera flash: 100 µF at 300 V holds 4.5 J; why high-voltage sparks from a doorknob hurt little: tiny charge and very short current; but charged capacitors and mains are dangerous.
- Often misremembered: cọ xát tạo ra điện tích mới; cứ vôn cao là chết người (dòng điện và thời gian mới quyết định), nhưng đừng suy ra vôn cao là an toàn; khoảng cách gấp đôi thì lực còn một nửa.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `td-dinh-luat` | Định luật Cu-lông: F = k\|q₁q₂\|/r²; cùng dấu đẩy, trái dấu hút | none | ly 11 |
| `td-k` | Hằng số k ≈ 8.98755×10⁹ N·m²/C² | `⟨898755, 4, "N·m²/C²"⟩` | ly 11 |
| `td-vi-du` | Hai điện tích 1 µC cách nhau 10 cm đẩy nhau khoảng 0.899 N | `⟨899, -3, "N"⟩` | ly 11 |
| `td-tu-dien` | Tụ điện tích điện Q = C·U và giữ năng lượng W = CU²/2 | none | ly 11 |

## dien-xoay-chieu-va-bien-ap

- Titles: Điện xoay chiều và máy biến áp / Alternating current and transformers. File `Knowledge/Data/Lessons/DienXoayChieuVaBienAp.lean`. Concept `dien-xoay-chieu`.
- Labels: `first` U (kV) / U (kV) · `result` Hao phí (W) / Loss (W). Slider 2 to 40. Example: 10 gives 200.
- Model: 100 kW sent through a line of total resistance 2 Ω, power factor 1: I = P/U, loss = R(P/U)².
- Cover: 50 Hz means 50 cycles, 100 direction changes a second; why transformers need changing current; step up at the plant, step down near homes; at 2 kV the loss would be 5000 W.
- Often misremembered: truyền ở điện áp cao hao điện hơn; máy biến áp tạo thêm công suất; máy biến áp chạy được với dòng một chiều không đổi.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `xc-hieu-dung` | Điện áp hiệu dụng U = U₀/√2; ổ điện 220 V có đỉnh khoảng 311 V | `⟨311, 0, "V"⟩` | ly 12 |
| `xc-tan-so` | Lưới điện Việt Nam có tần số 50 Hz | `⟨50, 0, "Hz"⟩` | ly 12 |
| `xc-bien-ap` | Máy biến áp lí tưởng: U₁/U₂ = N₁/N₂ | none | ly 12 |
| `xc-hao-phi` | Công suất hao phí trên dây: P_hp = R·P²/U² | none | ly 12 |
| `xc-vi-du` | Tải 100 kW qua dây 2 Ω ở 10 kV mất 200 W | `⟨200, 0, "W"⟩` | ly 12 |
