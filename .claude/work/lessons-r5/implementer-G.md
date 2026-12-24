# Lesson sheet G (wave 2)

Follow `brief.md`. In your practice and image file names, <letter> is G.

## clo-iot-va-halogen

- Titles: Clo, iot và nhóm halogen / Chlorine, iodine and the halogens. File `Knowledge/Data/Lessons/CloIotVaHalogen.lean`. Concept `halogen`.
- Labels: `first` pH / pH · `result` HOCl (%) / HOCl (%). Slider 5 to 10. Example: 7.5 gives 50.
- Model: share of free chlorine present as hypochlorous acid HOCl, pKa taken as 7.5 near room temperature: 100/(1 + 10^(pH − 7.5)).
- Cover: HOCl kills germs much better than ClO⁻, so pool water is kept near pH 7.2 to 7.8: at pH 7.2 about 67 % is HOCl, at pH 8.5 only about 9 %; the smell comes from chloramines, mainly trichloramine; bleach mixed with acid releases toxic chlorine gas and with ammonia toxic chloramines; table salt versus chlorine gas; iodine is needed to make thyroid hormone; displacement Cl₂ + 2NaBr → 2NaCl + Br₂.
- Often misremembered: mùi hồ bơi là mùi clo sạch; muối ăn độc vì có clo; trộn nước tẩy với axit thì tẩy mạnh hơn.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `hal-nhom` | Các halogen F, Cl, Br, I có 7 electron lớp ngoài cùng nên dễ nhận thêm 1 electron; tính oxi hóa giảm dần từ F đến I | `⟨7, 0, "electron"⟩` | hoa 10 |
| `hal-nuoc-clo` | Clo tan trong nước theo phản ứng thuận nghịch: Cl₂ + H₂O ⇌ HCl + HClO | none | hoa 10 |
| `hal-75` | Với pKₐ bằng 7.5, ở pH 7.5 một nửa clo tự do ở dạng HOCl, một nửa ở dạng ClO⁻ | `⟨50, 0, "%"⟩` | hoa 10 |
| `hal-iot` | Hồ tinh bột gặp iot chuyển màu xanh, dùng để nhận ra tinh bột | none | hoa 9 |

## luu-huynh-va-mua-axit

- Titles: Lưu huỳnh và mưa axit / Sulfur and acid rain. File `Knowledge/Data/Lessons/LuuHuynhVaMuaAxit.lean`. Concept `luu-huynh`.
- Labels: `first` CO₂ (ppm) / CO₂ (ppm) · `result` pH / pH. Slider 180 to 1000. Example: 420 gives 5.6059.
- Model: pure water in balance with CO₂ in air at sea level and 25 °C, only the first ionisation counted: [H⁺]² = 0.034·4.3·10⁻⁷·p with p in atm (ppm × 10⁻⁶), pH = −log₁₀[H⁺].
- Cover: one pH unit is a factor of ten, so rain at pH 4.6 has ten times the H⁺ of rain at 5.6; nitrogen oxides from engines add nitric acid; damage to lakes, forest soil and marble; scrubbers with limestone take SO₂ out of flue gas; more CO₂ moves rain pH only slightly (280 ppm gives 5.69, 420 ppm 5.61), its main effect is warming.
- Often misremembered: mưa sạch có pH bằng 7; mưa axit đốt cháy da; khí CO₂ là nguyên nhân chính của mưa axit.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `sf-chay` | Lưu huỳnh cháy tạo lưu huỳnh đioxit: S + O₂ → SO₂ | none | hoa 9 |
| `sf-h2so4` | Trong không khí SO₂ bị oxi hóa rồi tan vào nước thành axit sunfuric; công nghiệp làm qua SO₂ → SO₃ → H₂SO₄ | none | hoa 9 |
| `sf-mua-sach` | Nước mưa chỉ hòa CO₂ của không khí có pH khoảng 5.6 | `⟨56, -1, ""⟩` | ext:Likens, G. E. and Bormann, F. H. (1974). Acid rain: A serious regional environmental problem. Science 184, 1176-1179. |
| `sf-da-voi` | Axit sunfuric ăn mòn đá vôi: CaCO₃ + H₂SO₄ → CaSO₄ + H₂O + CO₂ | none | hoa 9 |

## thuy-tinh-gom-xi-mang

- Titles: Thủy tinh, gốm và xi măng / Glass, ceramics and cement. File `Knowledge/Data/Lessons/ThuyTinhGomXiMang.lean`. Concept `thuy-tinh-xi-mang`.
- Labels: `first` m (kg) / m (kg) · `result` CO₂ (kg) / CO₂ (kg). Slider 0 to 2000. Example: 1000 gives 440.
- Model: pure limestone fully decomposed, CaCO₃ → CaO + CO₂, rounded molar masses 100 and 44 g/mol: CO₂ = 0.44·m; fuel burnt to heat the kiln is not included.
- Cover: glass softens over a range of temperatures instead of melting at one point; ceramics are fired clay whose grains fuse; cement hardens by reacting with water, not by drying, so fresh concrete is kept wet; quicklime plus water gives slaked lime and heat.
- Often misremembered: thủy tinh là chất lỏng chảy rất chậm; bê tông cứng lại vì khô đi; chỉ nhiên liệu đốt lò mới thải CO₂.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `tx-nung-voi` | Nung đá vôi: CaCO₃ → CaO + CO₂; 1000 kg đá vôi nguyên chất cho tối đa 440 kg CO₂ | `⟨440, 0, "kg"⟩` | hoa 9 |
| `tx-thuy-tinh` | Thủy tinh thường làm từ cát thạch anh, sôđa và đá vôi, thành phần gần đúng Na₂O·CaO·6SiO₂ | none | hoa 11 |
| `tx-vo-dinh-hinh` | Thủy tinh là chất rắn vô định hình; tính toán cho thấy ở nhiệt độ phòng nó chảy chậm đến mức kính nhà thờ cổ không thể dày đáy vì chảy | none | ext:Zanotto, E. D. (1998). Do cathedral glasses flow? American Journal of Physics 66(5), 392-395. |
| `tx-phat-thai` | Riêng phản ứng phân hủy đá vôi khi làm xi măng thải khoảng 1.45 tỉ tấn CO₂ trong năm 2016, khoảng 4 % lượng thải từ nhiên liệu hóa thạch | `⟨145, 7, "tấn"⟩` | ext:Andrew, R. M. (2018). Global CO₂ emissions from cement production. Earth System Science Data 10, 195-217. |

## dong-phan

- Titles: Đồng phân: cùng công thức, khác chất / Isomers: same formula, different substance. File `Knowledge/Data/Lessons/DongPhan.lean`. Concept `dong-phan`.
- Labels: `first` n / n · `result` Số đồng phân / Number of isomers. Slider 1 to 10. Example: 5 gives 3.
- Model: number of carbon skeletons (structural isomers) of the alkane CₙH₂ₙ₊₂ for n = 1 to 10: 1, 1, 1, 2, 3, 5, 9, 18, 35, 75; mirror-image forms are not counted.
- Cover: the three pentanes boil at about 36, 28 and 9.5 °C because rounder molecules touch less; table of n and count; cis and trans forms at a double bond; mirror-image molecules such as the two forms of an amino acid, which the body tells apart; glucose and fructose are both C₆H₁₂O₆.
- Often misremembered: cùng công thức phân tử là cùng một chất; xoay hay vẽ gập mạch cacbon ra đồng phân mới; số đồng phân tăng đều theo số cacbon.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `dp-dinh-nghia` | Đồng phân là các chất khác nhau có cùng công thức phân tử | none | hoa 11 |
| `dp-c5` | Pentan C₅H₁₂ có 3 đồng phân cấu tạo | `⟨3, 0, ""⟩` | hoa 11 |
| `dp-c10` | Decan C₁₀H₂₂ có 75 đồng phân cấu tạo | `⟨75, 0, ""⟩` | ext:Henze, H. R. and Blair, C. M. (1931). The number of isomeric hydrocarbons of the methane series. Journal of the American Chemical Society 53(8), 3077-3085. |
| `dp-c2h6o` | Công thức C₂H₆O ứng với rượu etylic sôi ở khoảng 78 °C và đimetyl ete sôi ở khoảng −24 °C | `⟨78, 0, "°C"⟩` | hoa 11 |

## chuan-do-va-dung-dich-dem

- Titles: Chuẩn độ và dung dịch đệm / Titration and buffers. File `Knowledge/Data/Lessons/ChuanDoVaDungDichDem.lean`. Concept `chuan-do`.
- Labels: `first` V NaOH (mL) / V NaOH (mL) · `result` pH / pH. Slider 0 to 50. Example: 20 gives 1.9542.
- Model: 0.1 M NaOH dripped into 25 mL of 0.1 M HCl at 25 °C, volumes add, both fully ionised: before the end point [H⁺] = (2.5 − 0.1V)/(25 + V); pH 7 at V = 25 mL; after it the excess is OH⁻.
- Cover: pH at V = 0, 20, 24.5, 25, 25.5, 30 is 1, 1.95, 3.00, 7, 11.00, 11.96 and why the last drops matter; 0.1 M acetic acid at its equivalence point with 0.1 M NaOH has pH about 8.7; indicators change colour inside the jump; blood stays at pH 7.35 to 7.45 with the hydrogencarbonate buffer, helped by lungs and kidneys; pH = pKa when acid and conjugate base are equal.
- Often misremembered: trung hòa xong thì pH luôn bằng 7; pH đổi đều theo lượng bazơ nhỏ vào; dung dịch đệm giữ pH không đổi dù thêm bao nhiêu axit.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `cd-trung-hoa` | Phản ứng trung hòa axit mạnh và bazơ mạnh: H⁺ + OH⁻ → H₂O | none | hoa 11 |
| `cd-20` | Đã nhỏ 20 mL NaOH 0.1 M vào 25 mL HCl 0.1 M thì pH khoảng 1.95 | `⟨195, -2, ""⟩` | hoa 12 |
| `cd-tuong-duong` | Ở điểm tương đương số mol axit và bazơ phản ứng vừa đủ; axit yếu gặp bazơ mạnh thì điểm này có pH lớn hơn 7 | none | hoa 12 |
| `cd-dem` | Dung dịch đệm chứa một axit yếu và bazơ liên hợp của nó, nên pH ít đổi khi thêm một ít axit hoặc bazơ | none | hoa 11 |

## nito-amoniac-phan-bon

- Titles: Nitơ, amoniac và phân bón / Nitrogen, ammonia and fertiliser. File `Knowledge/Data/Lessons/NitoAmoniacPhanBon.lean`. Concept `nito`.
- Labels: `first` m (kg) / m (kg) · `result` N (kg) / N (kg). Slider 0 to 200. Example: 100 gives 46.6667.
- Model: nitrogen in pure urea CO(NH₂)₂, rounded molar masses 28 g of N in 60 g of urea: N = 28m/60.
- Cover: why a compromise temperature: hotter is faster but gives less ammonia at equilibrium; a 50 kg bag labelled 16-16-8 has 8 kg of N; bacteria in root nodules fix nitrogen without any furnace; too much fertiliser burns roots by osmosis and washes nitrate into lakes where algae bloom; ammonia is also a refrigerant and the start of nitric acid.
- Often misremembered: bón đạm càng nhiều cây càng tốt; cây lấy đạm thẳng từ khí nitơ trong không khí; phân hóa học khác hẳn ion nitrat trong phân chuồng.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `nt-khong-khi` | Nitơ chiếm khoảng 78 % thể tích không khí khô, nhưng liên kết ba N≡N rất bền nên khó phản ứng | `⟨78, 0, "%"⟩` | hoa 11 |
| `nt-haber` | Tổng hợp amoniac: N₂ + 3H₂ ⇌ 2NH₃, tỏa nhiệt, cần áp suất cao, khoảng 400 đến 500 °C và chất xúc tác sắt | none | hoa 11 |
| `nt-ure` | 100 kg urê nguyên chất chứa khoảng 46.7 kg nitơ | `⟨467, -1, "kg"⟩` | hoa 9 |
| `nt-npk` | Ba con số trên bao phân NPK là phần trăm khối lượng N, P₂O₅ và K₂O | none | hoa 11 |
