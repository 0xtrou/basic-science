# Lesson sheet A (wave 1)

Follow `brief.md`. In your practice and image file names, <letter> is A.

## phan-tram-va-ti-le

- Titles: Phần trăm và tỉ lệ / Percentages and ratios. File `Knowledge/Data/Lessons/PhanTramVaTiLe.lean`. Concept `phan-tram`.
- Labels: `first` x (%) / x (%) · `result` Giá cuối (% giá gốc) / Final price (% of original). Slider 0 to 100. Example: 20 gives 96.
- Model: price cut by x % then raised by x %: y = 100(1 − x/100)(1 + x/100) = 100 − x²/100.
- Cover: base of a percentage; ratio and proportion (quy tắc tam suất: 3 kg cost 90 nghìn, 5 kg cost 150 nghìn); two discounts in a row (30 % then 20 % is 44 % off, not 50 %); percentage points.
- Often misremembered: giảm 20 % rồi tăng 20 % là về giá cũ; hai lần giảm thì cộng phần trăm; điểm phần trăm và phần trăm là một.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `pt-dinh-nghia` | p phần trăm của A là A·p/100 | none | toan 6 |
| `pt-giam-tang` | Giảm x % rồi tăng x % nhân giá với (1 − x/100)(1 + x/100) = 1 − (x/100)²; x = 20 còn 96 % giá gốc | `⟨96, 0, "%"⟩` | toan 6 |
| `pt-hoan-lai` | Sau khi giảm 20 %, phải tăng 25 % mới về giá gốc vì 1/0.8 = 1.25 | `⟨25, 0, "%"⟩` | toan 6 |
| `pt-diem-phan-tram` | Từ 4 % lên 6 % là tăng 2 điểm phần trăm, tức tăng 50 % so với mức cũ | `⟨50, 0, "%"⟩` | toan 6 |

## ham-so-bac-nhat-va-do-thi

- Titles: Hàm số bậc nhất và đồ thị / Linear functions and graphs. File `Knowledge/Data/Lessons/HamSoBacNhatVaDoThi.lean`. Concept `ham-so-bac-nhat`.
- Labels: `first` x (km) / x (km) · `result` y (nghìn đồng) / y (thousand VND). Slider 0 to 20. Example: 10 gives 162.
- Model: illustrative taxi fare: 12 thousand VND to start plus 15 thousand per km: y = 12 + 15x.
- Cover: reading a and b off a graph; where two lines meet: a second illustrative company charges 18 per km with no base fare, equal at x = 4 km (72 thousand); negative slope (a phone battery draining).
- Often misremembered: cứ tăng đều là tỉ lệ thuận: 20 km giá 312, không gấp đôi 162; đường dốc hơn luôn nằm trên; b là giá của 1 km đầu.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `hb-dinh-nghia` | Hàm số bậc nhất có dạng y = ax + b với a ≠ 0; đồ thị là đường thẳng | none | toan 9 |
| `hb-he-so-goc` | Hệ số góc a cho biết y đổi bao nhiêu khi x tăng 1; a = (y₂ − y₁)/(x₂ − x₁) | none | toan 9 |
| `hb-ti-le-thuan` | y tỉ lệ thuận với x khi b = 0, tức y = ax | none | toan 7 |
| `hb-cuoc-10km` | Với y = 12 + 15x (nghìn đồng), 10 km là 162 nghìn đồng | `⟨162, 3, "đ"⟩` | toan 9 |

## dinh-ly-pytago

- Titles: Định lý Pytago / The Pythagorean theorem. File `Knowledge/Data/Lessons/DinhLyPytago.lean`. Concept `dinh-ly-pytago`.
- Labels: `first` a / a · `result` c / c. Slider 0 to 8. Example: 3 gives 5.
- Model: right triangle whose other leg is b = 4: c = √(a² + 16).
- Cover: proof by rearranging four triangles in a square of side a + b: (a+b)² = c² + 2ab; checking a wall corner with 3 m, 4 m, 5 m; the shortcut across a park; straight-line distance between two points.
- Often misremembered: c = a + b; dùng được cho mọi tam giác; cạnh nào cũng có thể là c.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `pyt-dinh-ly` | Trong tam giác vuông, bình phương cạnh huyền bằng tổng bình phương hai cạnh góc vuông: c² = a² + b² | none | toan 7 |
| `pyt-dao` | Định lý đảo: nếu ba cạnh thỏa c² = a² + b² thì tam giác vuông | none | toan 7 |
| `pyt-345` | Bộ ba 3, 4, 5 thỏa 9 + 16 = 25 | `⟨5, 0, ""⟩` | toan 7 |
| `pyt-can-2` | Đường chéo hình vuông cạnh 1 dài √2 ≈ 1.4142, là số vô tỉ | `⟨14142, -4, ""⟩` | toan 7 |

## ti-so-luong-giac

- Titles: Sin, cos, tan trong tam giác vuông / Sine, cosine and tangent in a right triangle. File `Knowledge/Data/Lessons/TiSoLuongGiac.lean`. Concept `ti-so-luong-giac`.
- Labels: `first` α (°) / α (°) · `result` h (m) / h (m). Slider 0 to 75. Example: 45 gives 20.
- Model: height above eye level of a vertical tree seen at angle α from 20 m away on flat ground: h = 20·tan α.
- Cover: similar triangles make the ratio depend on the angle only; add eye height (1.6 m) to h; ramp slope 1:12 is about 4.8°.
- Often misremembered: góc gấp đôi thì chiều cao gấp đôi: 30° cho 11.55 m, 60° cho 34.64 m, gấp 3; sin 60° gấp đôi sin 30°; quên cộng chiều cao mắt.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `lg-dinh-nghia` | sin α = đối/huyền, cos α = kề/huyền, tan α = đối/kề | none | toan 9 |
| `lg-45` | tan 45° = 1 | `⟨1, 0, ""⟩` | toan 9 |
| `lg-60` | tan 60° = √3 ≈ 1.7321 | `⟨17321, -4, ""⟩` | toan 9 |
| `lg-30` | sin 30° = 0.5 | `⟨5, -1, ""⟩` | toan 9 |
| `lg-binh-phuong` | sin²α + cos²α = 1 | none | toan 9 |

## phong-to-dien-tich-the-tich

- Titles: Diện tích, thể tích và tỉ lệ phóng to / Area, volume and scaling up. File `Knowledge/Data/Lessons/PhongToDienTichTheTich.lean`. Concept `phong-to`.
- Labels: `first` d (cm) / d (cm) · `result` Gấp mấy lần bánh 20 cm / Times a 20 cm pizza. Slider 10 to 40. Example: 30 gives 2.25.
- Model: area of a round pizza of diameter d compared with a 20 cm one: S/S₂₀ = (d/20)².
- Cover: one 30 cm pizza vs two 20 cm ones (2.25 > 2); doubling a cube: area ×4, volume ×8, so surface per volume halves; why large animals lose heat slowly and why cells stay small.
- Often misremembered: đường kính gấp đôi thì to gấp đôi; 1 m² = 100 cm² (đúng là 10 000 cm²); diện tích và thể tích tăng cùng tốc độ.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `ptl-dien-tich` | Phóng to mọi chiều dài k lần thì diện tích gấp k² lần | none | toan 8 |
| `ptl-the-tich` | Phóng to mọi chiều dài k lần thì thể tích gấp k³ lần | none | toan 9 |
| `ptl-pizza` | Bánh đường kính 30 cm có diện tích gấp 2.25 lần bánh 20 cm | `⟨225, -2, ""⟩` | toan 9 |
| `ptl-hinh-tron` | Diện tích hình tròn là πr² = πd²/4 | none | toan 9 |

## duong-tron-va-so-pi

- Titles: Đường tròn và số π / The circle and π. File `Knowledge/Data/Lessons/DuongTronVaSoPi.lean`. Concept `so-pi`.
- Labels: `first` n / n · `result` Chu vi / đường kính / Perimeter / diameter. Slider 3 to 60. Example: 6 gives 3.
- Model: regular n-gon inscribed in a circle: perimeter/diameter = n·sin(180°/n).
- Cover: why a hexagon gives exactly 3 (six equilateral triangles); Archimedes used a 96-gon to show 3 + 10/71 < π < 3 + 1/7; area πr² by cutting the disc into thin sectors; π is irrational; a wheel 0.65 m across travels about 2.04 m per turn.
- Often misremembered: π bằng đúng 22/7 hoặc 3.14; đường tròn lớn có π lớn hơn; chu vi và diện tích dùng cùng đơn vị.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `pi-dinh-nghia` | π là tỉ số giữa chu vi và đường kính của mọi đường tròn: C = πd | none | toan 9 |
| `pi-gia-tri` | π ≈ 3.14159 | `⟨314159, -5, ""⟩` | toan 9 |
| `pi-luc-giac` | Lục giác đều nội tiếp có chu vi bằng đúng 3 lần đường kính | `⟨3, 0, ""⟩` | toan 9 |
| `pi-22-7` | 22/7 ≈ 3.142857, lớn hơn π khoảng 0.0013 | `⟨3142857, -6, ""⟩` | ext:Archimedes, Measurement of a Circle, in Heath, T. L. (1897), The Works of Archimedes, Cambridge University Press. |

## luy-thua-logarit-lai-kep

- Titles: Lũy thừa, logarit và lãi kép / Powers, logarithms and compound interest. File `Knowledge/Data/Lessons/LuyThuaLogaritLaiKep.lean`. Concept `lai-kep`.
- Labels: `first` n / n · `result` Số tiền (triệu đồng) / Balance (million VND). Slider 0 to 30. Example: 12 gives 201.2196.
- Model: 100 million VND at a fixed 6 % a year, interest added once a year, n whole years: A = 100·1.06ⁿ (inflation and tax ignored).
- Cover: simple interest gives 172 after 12 years, compound 201.22; logarithm as the undo of a power; rule of 72 (72/6 = 12, an approximation); a debt grows by the same law; neutral tone, no investment advice.
- Often misremembered: 6 % trong 12 năm là lời 72 %; lãi suất gấp đôi thì tiền lời gấp đôi (12 % cho 389.6 triệu); logarit là phép chia.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `lk-cong-thuc` | Lãi kép: sau n kì, A = P(1 + r)ⁿ | none | toan 12 |
| `lk-12-nam` | 100 triệu đồng lãi 6 %/năm sau 12 năm thành khoảng 201.22 triệu đồng | `⟨20122, 4, "đ"⟩` | toan 12 |
| `lk-logarit` | Logarit trả lời câu hỏi mũ bao nhiêu: aˣ = b thì x = log_a b | none | toan 12 |
| `lk-gap-doi` | Thời gian gấp đôi ở 6 %/năm là ln 2/ln 1.06 ≈ 11.9 năm | `⟨119, -1, "y"⟩` | toan 12 |

## trung-binh-va-trung-vi

- Titles: Trung bình, trung vị và ngoại lệ / Mean, median and outliers. File `Knowledge/Data/Lessons/TrungBinhVaTrungVi.lean`. Concept `trung-binh-trung-vi`.
- Labels: `first` x (triệu đồng) / x (million VND) · `result` Trung bình (triệu đồng) / Mean (million VND). Slider 10 to 210. Example: 110 gives 20.
- Model: nine people earn 10 million VND a month, the tenth earns x: mean = (90 + x)/10; the median stays 10 for every x ≥ 10.
- Cover: when to use which; mode (mốt); spread matters too: 5,5,5,5 and 0,0,10,10 have the same mean; averages of averages need weights.
- Often misremembered: thu nhập trung bình là thu nhập của người ở giữa; luôn có một nửa số người dưới trung bình (ở đây là 9 trên 10); bỏ mọi ngoại lệ là đúng.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `tb-trung-binh` | Số trung bình cộng bằng tổng các giá trị chia cho số giá trị | none | toan 7 |
| `tb-trung-vi` | Số trung vị đứng giữa dãy đã sắp thứ tự; dãy chẵn thì lấy trung bình hai số giữa | none | toan 10 |
| `tb-vi-du` | Chín người 10 triệu và một người 110 triệu: trung bình 20 triệu | `⟨2, 7, "đ"⟩` | toan 7 |
| `tb-trung-vi-vi-du` | Cùng nhóm đó, trung vị là 10 triệu | `⟨1, 7, "đ"⟩` | toan 10 |
