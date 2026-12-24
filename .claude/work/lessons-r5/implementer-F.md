# Lesson sheet F (wave 2)

Follow `brief.md`. In your practice and image file names, <letter> is F.

## chuyen-dong-tron-va-ve-tinh

- Titles: Chuyển động tròn và vệ tinh / Circular motion and satellites. File `Knowledge/Data/Lessons/ChuyenDongTronVaVeTinh.lean`. Concept `ve-tinh`.
- Labels: `first` h (km) / h (km) · `result` v (km/s) / v (km/s). Slider 200 to 36000. Example: 400 gives 7.6726.
- Model: circular orbit at height h above a round Earth of radius 6371 km, GM = 398600 km³/s², no air drag: v = √(398600/(6371 + h)).
- Cover: gravity at 400 km is still about 89 % of that on the ground, (6371/6771)² = 0.885; astronauts float because they and the station fall together; one lap at 400 km takes 2π·6771/7.6726 ≈ 5545 s ≈ 92 minutes; higher means slower; there is no outward force needed to explain a turning car or a satellite.
- Often misremembered: phi hành gia lơ lửng vì ở đó hết trọng lực; vệ tinh cần động cơ chạy liên tục; vệ tinh càng cao bay càng nhanh.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `vt-huong-tam` | Chuyển động tròn đều có gia tốc hướng về tâm a = v²/r | none | ly 10 |
| `vt-hap-dan` | Lực hấp dẫn giảm theo bình phương khoảng cách tới tâm Trái Đất: F = GMm/r² | none | ly 10 |
| `vt-400` | Ở độ cao 400 km vận tốc quỹ đạo khoảng 7.67 km/s | `⟨767, -2, "km/s"⟩` | ly 10 |
| `vt-dia-tinh` | Vệ tinh địa tĩnh ở độ cao khoảng 35 786 km, quay một vòng đúng bằng một ngày sao | `⟨35786, 0, "km"⟩` | ly 10 |

## vi-sao-may-bay-bay-duoc

- Titles: Vì sao máy bay bay được / Why aeroplanes fly. File `Knowledge/Data/Lessons/ViSaoMayBayBayDuoc.lean`. Concept `luc-nang`.
- Labels: `first` v (m/s) / v (m/s) · `result` L (kN) / L (kN). Slider 0 to 100. Example: 70 gives 540.225.
- Model: L = ½·ρ·v²·S·C with air density 1.225 kg/m³ (sea level, 15 °C), wing area 120 m² and lift coefficient 1.5 (illustrative values for a small airliner with flaps out), shown in kN.
- Cover: 540 kN holds up about 55 tonnes (540225/9.8 = 55125 kg); air over the top is at lower pressure because the streamlines curve; the pressure picture and the downwash picture are two views of the same thing; stall when the angle of attack is too large; aerobatic planes fly upside down by changing the angle; why runways are long.
- Often misremembered: khí phía trên phải đi nhanh để kịp gặp khí phía dưới; máy bay bay vì nhẹ hơn không khí; máy bay tắt động cơ là rơi thẳng xuống.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `bay-cong-thuc` | Lực nâng L = ½ρv²SC, tăng theo bình phương tốc độ | none | ly 10 |
| `bay-70` | Với S = 120 m², C = 1.5 và không khí mặt đất, ở 70 m/s lực nâng khoảng 540 kN | `⟨540, 3, "N"⟩` | ly 10 |
| `bay-lech-khi` | Cánh làm lệch luồng khí xuống dưới nên theo định luật III Niu-tơn không khí đẩy cánh lên | none | ly 10 |
| `bay-khong-cung-luc` | Khí đi phía trên cánh tới mép sau sớm hơn khí đi phía dưới, chứ không gặp lại cùng lúc | none | ext:Babinsky, H. (2003). How do wings work? Physics Education 38(6), 497-503. |

## tan-sac-va-mau-sac

- Titles: Tán sắc và màu sắc / Dispersion and colour. File `Knowledge/Data/Lessons/TanSacVaMauSac.lean`. Concept `tan-sac`.
- Labels: `first` λ (nm) / λ (nm) · `result` Chiết suất / Refractive index. Slider 400 to 700. Example: 589 gives 1.5167.
- Model: Cauchy approximation for a common optical crown glass: n(λ) = 1.5046 + 4200/λ², λ in nanometres, 400 to 700 nm.
- Cover: 400 nm gives 1.5309 and 700 nm gives 1.5132, a difference of about 0.018 that is enough to make a spectrum; rainbow: refraction, reflection and refraction again in raindrops; adding light (red + green = yellow, all three = white) versus mixing paints, which removes light; three kinds of cone cells, so a screen fakes yellow with red and green.
- Often misremembered: trộn ánh sáng giống trộn sơn; lăng kính nhuộm màu cho ánh sáng; vật màu đỏ phát ra ánh sáng đỏ.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `ts-tan-sac` | Ánh sáng trắng là hỗn hợp nhiều ánh sáng đơn sắc; lăng kính tách chúng vì chiết suất phụ thuộc bước sóng | none | ly 12 |
| `ts-589` | Theo mô hình, thủy tinh quang học có chiết suất khoảng 1.517 với ánh sáng vàng 589 nm | `⟨1517, -3, ""⟩` | ly 12 |
| `ts-tim-do` | Chiết suất của thủy tinh với ánh sáng tím lớn hơn với ánh sáng đỏ nên tia tím lệch nhiều hơn | none | ly 12 |
| `ts-mau-vat` | Vật có màu nào là do nó phản xạ hoặc cho truyền qua ánh sáng màu ấy nhiều hơn các màu khác | none | ly 9 |

## dao-dong-va-cong-huong

- Titles: Dao động và cộng hưởng / Oscillation and resonance. File `Knowledge/Data/Lessons/DaoDongVaCongHuong.lean`. Concept `cong-huong`.
- Labels: `first` f/f₀ / f/f₀ · `result` Độ khuếch đại / Amplification. Slider 0 to 3. Example: 1 gives 5.
- Model: steady driven oscillator with damping ratio ζ = 0.1; amplification = amplitude divided by the displacement the same force would cause if applied slowly: 1/√((1 − r²)² + (0.2r)²), r = f/f₀.
- Cover: a 1 m pendulum has a period of about 2.01 s; energy comes from whoever pushes, in step with the motion, and resonance creates none; less damping means a taller and narrower peak; at r = 2 the amplification is only about 0.33; tuned dampers in tall buildings, soldiers breaking step, radio tuning.
- Often misremembered: cộng hưởng tự sinh ra năng lượng; đẩy càng nhanh thì biên độ càng lớn; mọi cây cầu rung sập đều do cộng hưởng.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `ch-rieng` | Con lắc đơn dao động nhỏ có chu kì T = 2π√(l/g), không phụ thuộc khối lượng | none | ly 12 |
| `ch-cong-huong` | Cộng hưởng xảy ra khi tần số lực cưỡng bức gần bằng tần số riêng của hệ | none | ly 12 |
| `ch-khuech-dai` | Với hệ số tắt 0.1, đẩy đúng tần số riêng cho biên độ gấp 5 lần khi đẩy rất chậm | `⟨5, 0, ""⟩` | ly 12 |
| `ch-tacoma` | Cầu Tacoma Narrows sập năm 1940 do dao động tự kích trong gió, không phải cộng hưởng cưỡng bức đơn giản | none | ext:Billah, K. Y. and Scanlan, R. H. (1991). Resonance, Tacoma Narrows bridge failure, and undergraduate physics textbooks. American Journal of Physics 59(2), 118-124. |

## dong-co-nhiet-va-tu-lanh

- Titles: Động cơ nhiệt và tủ lạnh / Heat engines and refrigerators. File `Knowledge/Data/Lessons/DongCoNhietVaTuLanh.lean`. Concept `dong-co-nhiet`.
- Labels: `first` T₁ (K) / T₁ (K) · `result` Hiệu suất tối đa (%) / Maximum efficiency (%). Slider 300 to 1500. Example: 600 gives 50.
- Model: Carnot limit with the cold side at 300 K: η = 100·(1 − 300/T₁), temperatures in kelvin.
- Cover: second law: heat does not flow from cold to hot by itself; a real engine stays below the limit because of friction and hurried heat flow; an open fridge warms the room, since the heat pushed out equals heat taken in plus electrical work; a heat pump delivers more heat than the electricity it uses because it moves heat; using Celsius in the formula gives nonsense.
- Often misremembered: mở cửa tủ lạnh sẽ làm mát phòng; động cơ đủ tốt sẽ đạt 100 %; công thức dùng được độ C.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `dn-hieu-suat` | Hiệu suất động cơ nhiệt là phần công có ích trên nhiệt nhận từ nguồn nóng: η = A/Q₁ | none | ly 8 |
| `dn-carnot` | Không động cơ nào làm việc giữa T₁ và T₂ vượt được hiệu suất 1 − T₂/T₁, với nhiệt độ tính bằng kelvin | none | ly 10 |
| `dn-600` | Nguồn lạnh 300 K, nguồn nóng 600 K: hiệu suất tối đa 50 % | `⟨50, 0, "%"⟩` | ly 10 |
| `dn-tu-lanh` | Tủ lạnh dùng công để chuyển nhiệt từ chỗ lạnh sang chỗ nóng và thải ra phòng nhiều nhiệt hơn lượng lấy từ trong tủ | none | ly 10 |

## thuyet-tuong-doi-hep

- Titles: Thuyết tương đối hẹp / Special relativity. File `Knowledge/Data/Lessons/ThuyetTuongDoiHep.lean`. Concept `tuong-doi-hep`.
- Labels: `first` v/c / v/c · `result` γ / γ. Slider 0 to 0.99. Example: 0.6 gives 1.25.
- Model: constant relative speed v, no gravity: γ = 1/√(1 − (v/c)²); a moving clock is seen to tick γ times slower.
- Cover: light clock and Pythagoras derive γ; at 0.99c γ ≈ 7.09; E = mc²: one gram is 9 × 10¹³ J; light travels about 11 km in 38 microseconds, the size of the daily GPS drift without correction; the clock on the plane also feels gravity, which is general relativity; the effect is mutual between two steadily moving observers.
- Often misremembered: thuyết này không liên quan đời sống; đồng hồ hỏng nên chạy chậm; mọi thứ đều tương đối, kể cả tốc độ ánh sáng.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `td-c` | Tốc độ ánh sáng trong chân không là 299 792 458 m/s, như nhau với mọi người quan sát quán tính | `⟨299792458, 0, "m/s"⟩` | ly 12 |
| `td-06` | Ở tốc độ 0.6c, hệ số giãn thời gian là 1.25 | `⟨125, -2, ""⟩` | ly 12 |
| `td-may-bay` | Năm 1971 đồng hồ nguyên tử bay vòng quanh Trái Đất về phía đông chậm đi 59 ± 10 nano giây, về phía tây nhanh lên 273 ± 7 nano giây | none | ext:Hafele, J. C. and Keating, R. E. (1972). Around-the-world atomic clocks: Observed relativistic time gains. Science 177, 168-170. |
| `td-gps` | Đồng hồ trên vệ tinh GPS nhanh hơn dưới đất khoảng 38 micro giây mỗi ngày: chuyển động làm chậm khoảng 7, trọng lực yếu hơn làm nhanh khoảng 45 | `⟨38, -6, "s"⟩` | ext:Ashby, N. (2003). Relativity in the Global Positioning System. Living Reviews in Relativity 6, 1. |
