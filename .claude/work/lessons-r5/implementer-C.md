# Lesson sheet C (wave 1)

Follow `brief.md`. In your practice and image file names, <letter> is C.

## hinh-dang-phan-tu-va-lien-ket-hidro

- Titles: Hình dạng phân tử và liên kết hiđro / Molecular shape and hydrogen bonds. File `Knowledge/Data/Lessons/HinhDangPhanTuVaLienKetHidro.lean`. Concept `lien-ket-hidro`.
- Labels: `first` Góc H–O–H (°) / H–O–H angle (°) · `result` μ (D) / μ (D). Slider 90 to 180. Example: 104.5 gives 1.8489.
- Model: vector sum of two O–H bond dipoles of 1.51 D each at angle θ: μ = 2·1.51·cos(θ/2). 1.51 D is chosen so that 104.5° gives the measured value of about 1.85 D.
- Cover: electron pairs repel, so shape follows; hydrogen bond is an attraction between molecules, much weaker than the O–H covalent bond; open ice lattice; salt dissolves because water is polar; oil does not mix.
- Often misremembered: nước đá nổi vì có bọt khí; đun sôi nước là bẻ gãy liên kết O–H; liên kết hiđro là liên kết bên trong phân tử nước.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `lh-goc` | Góc H–O–H trong phân tử nước khoảng 104.5° | `⟨1045, -1, "°"⟩` | hoa 10 |
| `lh-luong-cuc` | Momen lưỡng cực đo được của phân tử nước khoảng 1.85 D | `⟨185, -2, "D"⟩` | ext:Flowers, P., Theopold, K., Langley, R. and Robinson, W. R. (2019). Chemistry 2e, sections 7.6 and 10.1. OpenStax. |
| `lh-da-noi` | Khối lượng riêng nước đá ở 0 °C khoảng 917 kg/m³, nhỏ hơn nước lỏng khoảng 1000 kg/m³ | `⟨917, 0, "kg/m³"⟩` | ly 6 |
| `lh-co2` | CO₂ thẳng, hai liên kết phân cực triệt tiêu nhau nên phân tử không phân cực | none | hoa 10 |
| `lh-h2s` | H₂S sôi khoảng −60 °C dù nặng hơn H₂O, vì liên kết hiđro của nước mạnh hơn nhiều | `⟨-60, 0, "°C"⟩` | hoa 10 |

## nhiet-phan-ung

- Titles: Nhiệt phản ứng / Heat of reaction. File `Knowledge/Data/Lessons/NhietPhanUng.lean`. Concept `nhiet-phan-ung`.
- Labels: `first` m(CH₄) (g) / m(CH₄) (g) · `result` Q (kJ) / Q (kJ). Slider 0 to 64. Example: 16 gives 890.
- Model: complete combustion of methane with liquid water formed, 890 kJ per mol, M = 16 g/mol, nothing lost: Q = 890·m/16.
- Cover: 16 g of methane could at best heat about 2.6 kg of water from 20 to 100 °C (890/(4.2·80) = 2.65 kg); hand warmers (iron oxidising) and cold packs (dissolving ammonium nitrate); activation energy: why gas needs a spark; O=O bond is weak, which is why burning releases so much.
- Often misremembered: phá liên kết tỏa năng lượng; phản ứng tỏa nhiệt thì tự xảy ra ngay; phản ứng thu nhiệt không thể tự xảy ra.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `npu-metan` | Đốt cháy hoàn toàn 1 mol CH₄ (tạo nước lỏng) tỏa khoảng 890 kJ | `⟨890, 0, "kJ/mol"⟩` | ext:Flowers, P., Theopold, K., Langley, R. and Robinson, W. R. (2019). Chemistry 2e, section 5.3. OpenStax. |
| `npu-toa-thu` | Phản ứng tỏa nhiệt có ΔH < 0, thu nhiệt có ΔH > 0 | none | hoa 10 |
| `npu-lien-ket` | Phá vỡ liên kết luôn thu năng lượng, tạo thành liên kết luôn tỏa năng lượng | none | hoa 10 |
| `npu-nuoc` | Nhiệt dung riêng của nước 4.2 kJ/(kg·K) | `⟨42, -1, "kJ/(kg·K)"⟩` | ly 8 |

## tach-chat

- Titles: Tách chất: chưng cất, chiết, sắc ký / Separating mixtures: distillation, extraction, chromatography. File `Knowledge/Data/Lessons/TachChat.lean`. Concept `tach-chat`.
- Labels: `first` n / n · `result` Còn lại (%) / Left behind (%). Slider 0 to 6. Example: 2 gives 6.25.
- Model: n extractions, each with fresh solvent equal in volume to the water, distribution coefficient K = 3 (illustrative): left = 100·(1/(1 + K))ⁿ = 100/4ⁿ.
- Cover: filtering, evaporating salt from sea water; one extraction with twice the solvent leaves 1/(1+6) = 14.29 %, two with one volume each leave 6.25 %; simple distillation cannot make pure ethanol (95.6 % azeotrope, mention without detail); ink on wet paper as home chromatography; no home distilling instructions.
- Often misremembered: một lần nhiều dung môi tốt bằng nhiều lần ít; lọc tách được muối tan; chưng cất rượu cho ngay cồn tinh khiết.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `tc-chung-cat` | Chưng cất tách các chất lỏng có nhiệt độ sôi khác nhau | none | hoa 11 |
| `tc-chiet` | Chiết tách chất nhờ độ tan khác nhau trong hai chất lỏng không trộn lẫn | none | hoa 11 |
| `tc-sac-ky` | Sắc ký tách chất nhờ mức bám khác nhau vào pha tĩnh khi dung môi chảy qua | none | hoa 11 |
| `tc-etanol` | Etanol sôi ở 78.3 °C ở áp suất 1 atm | `⟨783, -1, "°C"⟩` | hoa 11 |
| `tc-chiet-2` | Với K = 3 và hai lần chiết bằng thể tích dung môi bằng thể tích nước, còn lại 6.25 % | `⟨625, -2, "%"⟩` | ext:Flowers, P., Theopold, K., Langley, R. and Robinson, W. R. (2019). Chemistry 2e. OpenStax. |

## nuoc-cung-da-voi-hang-dong

- Titles: Nước cứng, đá vôi và hang động / Hard water, limestone and caves. File `Knowledge/Data/Lessons/NuocCungDaVoiHangDong.lean`. Concept `nuoc-cung`.
- Labels: `first` V (L) / V (L) · `result` Cặn CaCO₃ (g) / CaCO₃ scale (g). Slider 0 to 500. Example: 100 gives 20.
- Model: water whose temporary hardness is 200 mg/L counted as CaCO₃, all of it precipitated by boiling: m = 0.2·V (an upper limit).
- Cover: rain with CO₂ slowly dissolves limestone and makes caves (Phong Nha, Hạ Long); dripping water loses CO₂ and leaves stalactites; vinegar dissolves scale: CaCO₃ + 2CH₃COOH; soap forms scum with Ca²⁺; softening by ion exchange.
- Often misremembered: nước cứng là nước độc (không phải, chủ yếu gây phiền); đun sôi khử được mọi độ cứng; cặn ấm là bụi bẩn trong nước.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `ncg-dinh-nghia` | Nước cứng chứa nhiều ion Ca²⁺ và Mg²⁺ | none | hoa 12 |
| `ncg-phan-ung` | Ca(HCO₃)₂ → CaCO₃ + CO₂ + H₂O khi đun nóng; chiều ngược lại hòa tan đá vôi | none | hoa 12 |
| `ncg-tam-thoi` | Độ cứng tạm thời do hiđrocacbonat mất khi đun sôi; độ cứng vĩnh cửu do clorua, sunfat thì không | none | hoa 12 |
| `ncg-vi-du` | Đun 100 L nước có độ cứng tạm thời 200 mg/L để lại tối đa 20 g cặn | `⟨20, 0, "g"⟩` | hoa 12 |

## sat-thep-va-su-gi

- Titles: Sắt, thép và sự gỉ / Iron, steel and rust. File `Knowledge/Data/Lessons/SatThepVaSuGi.lean`. Concept `sat-thep`.
- Labels: `first` Fe₂O₃ trong quặng (%) / Fe₂O₃ in ore (%) · `result` m(Fe) (kg) / m(Fe) (kg). Slider 0 to 100. Example: 60 gives 420.
- Model: iron in 1 tonne of ore containing p % Fe₂O₃, all of it recovered: m = 1000·(p/100)·112/160 = 7p kg (Fe = 56, O = 16).
- Cover: rust is flaky and does not protect, unlike aluminium oxide; stainless steel has at least about 10.5 % chromium forming a very thin oxide film; zinc coating as sacrificial metal; paint and oil keep water and oxygen out.
- Often misremembered: inox không bao giờ gỉ (nước muối và trầy xước vẫn làm gỉ); chỉ cần nước là sắt gỉ (cần cả oxi); gang là sắt nguyên chất.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `st-khu` | Trong lò cao CO khử quặng: Fe₂O₃ + 3CO → 2Fe + 3CO₂ | none | hoa 9 |
| `st-gang` | Gang là hợp kim sắt chứa 2 đến 5 % cacbon | none | hoa 9 |
| `st-thep` | Thép chứa dưới 2 % cacbon | `⟨2, 0, "%"⟩` | hoa 9 |
| `st-gi` | Sắt gỉ khi có cả nước và oxi; muối làm gỉ nhanh hơn | none | hoa 12 |
| `st-ti-le` | Sắt chiếm 70 % khối lượng Fe₂O₃ | `⟨70, 0, "%"⟩` | hoa 9 |

## xa-phong-va-chat-giat-rua

- Titles: Xà phòng và chất giặt rửa / Soap and detergents. File `Knowledge/Data/Lessons/XaPhongVaChatGiatRua.lean`. Concept `xa-phong`.
- Labels: `first` m chất béo (kg) / m fat (kg) · `result` m(NaOH) (g) / m(NaOH) (g). Slider 0 to 5. Example: 1 gives 134.8315.
- Model: saponification of pure tristearin (C₁₇H₃₅COO)₃C₃H₅, M = 890 g/mol, with three NaOH of 40 g/mol: m(NaOH) = 1000·m·120/890.
- Cover: soap lowers surface tension; washing hands mostly lifts germs off and also breaks the fatty envelope of some viruses; real fats are mixtures so the needed NaOH differs; NaOH is corrosive: no home recipe.
- Often misremembered: càng nhiều bọt càng sạch; xà phòng làm sạch vì giết hết vi khuẩn; xà phòng bánh còn nhiều NaOH nên mới rửa được.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `xp-phan-ung` | Chất béo + 3NaOH → 3 muối của axit béo (xà phòng) + glixerol | none | hoa 9 |
| `xp-ti-le` | 1 kg tristearin (M = 890 g/mol) cần khoảng 135 g NaOH | `⟨135, 0, "g"⟩` | hoa 12 |
| `xp-micelle` | Trong nước, phân tử xà phòng tụ thành mixen: đuôi kị nước quay vào trong, đầu ưa nước quay ra ngoài | none | ext:Tanford, C. (1978). The hydrophobic effect and the organization of living matter. Science 200, 1012-1018. |
| `xp-nuoc-cung` | Xà phòng tạo kết tủa với Ca²⁺, Mg²⁺ trong nước cứng; nhiều chất giặt rửa tổng hợp thì không | none | hoa 12 |
