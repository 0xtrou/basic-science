# SOW R3-00: registry (plan, concepts, datasets, imports, shared sim libraries)

Sequential, runs alone before wave 1. After it, `lake build` is green with **14 lessons written and 57 stubs**, and every lesson SOW can run in parallel without touching a shared file. Read `curriculum-r3.md` (global picture) and `plan-r3.md` section 2 first.

## Files you own
`Knowledge/Basic.lean`, `Knowledge/Check.lean`, `Knowledge/All.lean`, `Knowledge/Data/Plan.lean`, `Knowledge/Data/Concepts.lean`, `Knowledge/Data/Datasets.lean`, `Main.lean`, 57 new files `Knowledge/Data/Lessons/<Module>.lean` (stubs, sections F6 and I), `web/static/assets/sim/chem.js`, `sim/rng.js`, `sim/ode.js`, `tests/sim/chem.test.mjs`, `tests/sim/rng.test.mjs`, `tests/sim/ode.test.mjs`.
Do not touch: existing lesson files, scenes, `render.mjs`, `check.mjs`, templates, CSS, `scene-runner.js`, `Verify.lean`.

## A. `Basic.lean`: new dataset types (append before `end Knowledge`)
```lean
inductive CodonKind where
  | start | stop | coding
  deriving Repr, BEq, DecidableEq, Inhabited, ToJson

/-- RNA codon `UUU`..`GGG`; `aa` = three-letter symbol (`Met`) or `Stop`. -/
structure Codon where
  codon : String
  aa : String
  name : Text
  kind : CodonKind
  deriving Repr, ToJson

structure Isotope where
  key : String
  symbol : String          -- "C-14"
  name : Text
  z : Nat
  massNumber : Nat
  halfLife : Quantity      -- unit "y" or "d"
  mode : String            -- "β⁻", "α", "β⁻, γ"
  deriving Repr, ToJson

structure SpecificHeat where
  key : String
  name : Text
  c : Quantity             -- unit "J/(kg·K)"
  deriving Repr, ToJson

/-- Standard electrode potential at 25 °C for the couple `couple` (reduction). -/
structure Potential where
  symbol : String
  name : Text
  couple : String          -- "Zn²⁺/Zn", "2H⁺/H₂"
  e0 : Quantity            -- unit "V"
  atomicMass : Nat
  ionCharge : Nat
  deriving Repr, ToJson

/-- A chemical equation. Formulas are ASCII (`Al2O3`), no parentheses. `(coefficient, formula)`. -/
structure Equation where
  key : String
  name : Text
  lhs : List (Nat × String)
  rhs : List (Nat × String)
  deriving Repr, ToJson
```

## B. `Plan.lean`: replace the list (71 entries; **read section I first: it adds two courses and amends this file**)
`order` is now the **position inside the course** (1..n per subject, not globally unique). Stage never decreases along a course. Keep the 14 existing rows byte for byte except `order` (and `te-bao`'s stage). Rows are written grouped by subject. Row format as today: `⟨order, "slug", ⟨"Tiêu đề", "Title"⟩, .subject, .stage, ⟨"Tóm tắt", "Summary"⟩⟩`. Update the doc comment: "71 lessons: Vật lý 15, Hóa học 15, Sinh học 16, Địa lý 14, Lượng tử 11. `order` = position in the course."

Existing rows, new order (and stage change):
| slug | subject | order | stage |
|---|---|---|---|
| chuyen-dong-va-luc | ly | 2 | s1 |
| nang-luong | ly | 4 | s1 |
| dong-dien-va-dien-tro | ly | 6 | s1 |
| anh-sang-khuc-xa | ly | 8 | s2 |
| dien-tu | ly | 11 | s2 |
| chat-ban-dan-va-chip | ly | 15 | s3 |
| nguyen-tu-electron | hoa | 1 | s1 |
| bang-tuan-hoan | hoa | 2 | s1 |
| lien-ket-hoa-hoc | hoa | 3 | s1 |
| kim-loai-dan-dien-va-chat-tro | hoa | 4 | s1 |
| axit-bazo-muoi | hoa | 9 | s2 |
| day-hoat-dong-hoa-hoc | hoa | 10 | s2 |
| te-bao | sinh | 2 | **s1** (was s2) |
| adn-di-truyen | sinh | 8 | s2 |

New rows (title vi / en; summary vi / en):
| subj | ord | st | slug | title vi | title en | summary vi | summary en |
|---|---|---|---|---|---|---|---|
| ly | 1 | s1 | do-luong-va-don-vi | Đo lường và đơn vị | Measurement and units | Mét, kilôgam, giây và cách đọc những con số rất lớn hay rất nhỏ. | Metres, kilograms, seconds, and how to read very large and very small numbers. |
| ly | 3 | s1 | ap-suat-va-luc-day | Áp suất và lực đẩy Ác-si-mét | Pressure and buoyancy | Càng lặn sâu áp suất càng lớn; vật nổi hay chìm tùy khối lượng riêng. | The deeper you dive the greater the pressure; things float or sink by density. |
| ly | 5 | s1 | nhiet-va-nhiet-do | Nhiệt và nhiệt độ | Heat and temperature | Nhiệt truyền từ vật nóng sang vật lạnh; Q = m·c·Δt. | Heat flows from hot to cold; Q = m·c·Δt. |
| ly | 7 | s2 | mach-dien-noi-tiep-song-song | Mạch điện nối tiếp và song song | Series and parallel circuits | Điện trở tương đương, công suất và vì sao đèn trong nhà mắc song song. | Equivalent resistance, power, and why household lamps are wired in parallel. |
| ly | 9 | s2 | thau-kinh-va-mat | Thấu kính và con mắt | Lenses and the eye | Thấu kính tạo ảnh theo 1/f = 1/d + 1/d′; kính cận, kính lão sửa mắt thế nào. | Lenses form images by 1/f = 1/d + 1/d′; how glasses fix the eye. |
| ly | 10 | s2 | song-va-am-thanh | Sóng và âm thanh | Waves and sound | v = λ·f; âm cao thấp, to nhỏ và tiếng vang. | v = λ·f; pitch, loudness and echoes. |
| ly | 12 | s2 | chat-khi-va-nhiet-dong-luc | Chất khí và nhiệt động lực học | Gases and thermodynamics | Áp suất, thể tích, nhiệt độ của khí; nhiệt và công đổi thành nội năng. | Pressure, volume and temperature of a gas; heat and work change internal energy. |
| ly | 13 | s3 | song-dien-tu-va-quang-pho | Sóng điện từ và quang phổ | Electromagnetic waves and the spectrum | Từ sóng radio đến tia X chỉ khác bước sóng; ánh sáng nhìn thấy là một dải nhỏ. | From radio to X-rays only the wavelength differs; visible light is a thin band. |
| ly | 14 | s3 | hat-nhan-va-phong-xa | Hạt nhân và phóng xạ | The nucleus and radioactivity | Chu kì bán rã: sau mỗi chu kì còn lại một nửa số hạt nhân. | Half-life: after each period half of the nuclei remain. |
| hoa | 5 | s1 | phan-ung-hoa-hoc | Phản ứng hóa học và bảo toàn khối lượng | Chemical reactions and conservation of mass | Nguyên tử chỉ được sắp xếp lại, không mất đi: cân bằng phương trình hóa học. | Atoms are only rearranged, never lost: balancing chemical equations. |
| hoa | 6 | s1 | mol-va-tinh-toan-hoa-hoc | Mol và tính toán hóa học | The mole and chemical calculations | Mol là cách đếm nguyên tử bằng cách cân; chất hết trước quyết định lượng sản phẩm. | The mole counts atoms by weighing; the reactant that runs out first sets the yield. |
| hoa | 7 | s1 | oxi-khong-khi-su-chay | Oxi, không khí và sự cháy | Oxygen, air and combustion | Không khí có khoảng 21 % oxi; cháy là phản ứng của chất với oxi. | Air is about 21 % oxygen; burning is a reaction with oxygen. |
| hoa | 8 | s2 | nuoc-va-dung-dich | Nước và dung dịch | Water and solutions | Độ tan, dung dịch bão hòa và nồng độ phần trăm. | Solubility, saturated solutions and percentage concentration. |
| hoa | 11 | s2 | hidrocacbon-va-nhien-lieu | Hiđrocacbon và nhiên liệu | Hydrocarbons and fuels | Metan, etilen, axetilen, benzen và vì sao nhiên liệu thải CO₂. | Methane, ethylene, acetylene, benzene and why fuels release CO₂. |
| hoa | 12 | s3 | toc-do-phan-ung-va-can-bang | Tốc độ phản ứng và cân bằng hóa học | Reaction rate and chemical equilibrium | Phản ứng nhanh chậm do đâu, và vì sao nhiều phản ứng dừng ở trạng thái cân bằng. | What makes reactions fast or slow, and why many stop at equilibrium. |
| hoa | 13 | s3 | oxi-hoa-khu-va-pin-dien | Oxi hóa – khử và pin điện hóa | Redox and electrochemical cells | Electron chuyển từ chất khử sang chất oxi hóa; pin Zn–Cu cho 1,10 V. | Electrons pass from reducer to oxidiser; a Zn–Cu cell gives 1.10 V. |
| hoa | 14 | s3 | ancol-axit-este | Ancol, axit hữu cơ và este | Alcohols, organic acids and esters | Rượu etylic, giấm ăn và mùi thơm của este. | Ethanol, vinegar and the fruity smell of esters. |
| hoa | 15 | s3 | polime-va-vat-lieu | Polime và vật liệu | Polymers and materials | Nối hàng nghìn mắt xích thành nhựa, cao su và tơ. | Joining thousands of units into plastics, rubber and fibres. |
| sinh | 1 | s1 | phan-tu-cua-su-song | Phân tử của sự sống | The molecules of life | Đường, béo, đạm và axit nuclêic: bốn họ phân tử xây nên cơ thể. | Sugars, fats, proteins and nucleic acids: four families of molecules build the body. |
| sinh | 3 | s1 | van-chuyen-qua-mang | Vận chuyển qua màng tế bào | Transport across the cell membrane | Nước đi qua màng bằng thẩm thấu: tế bào căng lên hay teo lại tùy nước muối. | Water crosses the membrane by osmosis: cells swell or shrink in salt water. |
| sinh | 4 | s2 | enzim-va-atp | Enzim và ATP | Enzymes and ATP | Enzim là chất xúc tác của cơ thể; ATP là đồng tiền năng lượng. | Enzymes are the body's catalysts; ATP is its energy currency. |
| sinh | 5 | s2 | quang-hop | Quang hợp | Photosynthesis | Cây biến CO₂, nước và ánh sáng thành đường và oxi. | Plants turn CO₂, water and light into sugar and oxygen. |
| sinh | 6 | s2 | ho-hap-te-bao | Hô hấp tế bào | Cellular respiration | Tế bào đốt đường với oxi để tạo ATP. | Cells burn sugar with oxygen to make ATP. |
| sinh | 7 | s2 | phan-bao | Nguyên phân và giảm phân | Mitosis and meiosis | Một tế bào thành hai tế bào giống hệt; giảm phân tạo ra giao tử. | One cell becomes two identical cells; meiosis makes gametes. |
| sinh | 9 | s2 | gen-protein-va-dot-bien | Từ gen đến prôtêin và đột biến | From gene to protein, and mutation | Ba bazơ mã hóa một axit amin; đổi một bazơ có thể đổi cả prôtêin. | Three bases code one amino acid; changing one base can change a protein. |
| sinh | 10 | s2 | thuc-vat-nuoc-va-khoang | Cây hút nước và thoát hơi nước | How plants move water | Rễ hút nước, lá thoát hơi nước qua khí khổng. | Roots take up water, leaves lose it through stomata. |
| sinh | 11 | s2 | tieu-hoa-va-dinh-duong | Tiêu hóa và dinh dưỡng | Digestion and nutrition | Enzim cắt thức ăn thành phân tử nhỏ; 1 g đường, đạm, béo cho bao nhiêu năng lượng. | Enzymes cut food into small molecules; how much energy 1 g of sugar, protein or fat gives. |
| sinh | 12 | s2 | tuan-hoan-va-ho-hap | Tuần hoàn và hô hấp | Circulation and breathing | Tim bơm máu, phổi đổi khí: mỗi phút cơ thể lấy bao nhiêu oxi. | The heart pumps, the lungs swap gases: how much oxygen the body takes in each minute. |
| sinh | 13 | s2 | than-kinh-va-giac-quan | Thần kinh và giác quan | Nerves and the senses | Nơron truyền xung điện; bao miêlin làm tín hiệu nhanh hơn hàng chục lần. | Neurons send electrical pulses; myelin makes signals tens of times faster. |
| sinh | 14 | s3 | vi-sinh-vat-va-mien-dich | Vi sinh vật, virut và miễn dịch | Microbes, viruses and immunity | Vi khuẩn nhân đôi mỗi 20 phút; vắc xin giúp cơ thể sẵn sàng. | Bacteria double every 20 minutes; vaccines get the body ready. |
| sinh | 15 | s3 | tien-hoa | Tiến hóa và chọn lọc tự nhiên | Evolution and natural selection | Biến dị, chọn lọc và tần số alen thay đổi qua các thế hệ. | Variation, selection and allele frequencies shifting across generations. |
| sinh | 16 | s3 | he-sinh-thai | Hệ sinh thái và quần thể | Ecosystems and populations | Năng lượng giảm khoảng 10 % mỗi bậc; thú và mồi lên xuống theo chu kì. | Energy drops about 10 % per level; predator and prey rise and fall in cycles. |

## C. `Concepts.lean`
1. Change `te-bao` and `bao-quan`: `stage := .s1` (only that). Do not touch any other existing concept.
2. Add helper constructors next to `ly/hoa/sinh`:
```lean
private def lyB (lop bai : Nat) (vi en : String) : Source := { subject := .ly, lop, bai := some bai, baiTitle := some ⟨vi, en⟩ }
private def hoaB (lop bai : Nat) (vi en : String) : Source := { subject := .hoa, lop, bai := some bai, baiTitle := some ⟨vi, en⟩ }
private def sinhB (lop bai : Nat) (vi en : String) : Source := { subject := .sinh, lop, bai := some bai, baiTitle := some ⟨vi, en⟩ }
```
3. Append the 71 concepts below to `concepts` (same record shape as the existing ones; `prereqs` in the order given). In "sources", `ly 8` = `ly 8`; items `lyB n` use the bài numbers and titles of the table in section C2, copied exactly.

`lyB`/`hoaB`/`sinhB` titles (verified against the pre-2016 tables of contents, see `curriculum-r3.md` section "Sources"):
| call | vi | en |
|---|---|---|
| lyB 12 7 | Sóng cơ và sự truyền sóng cơ | Mechanical waves and their propagation |
| lyB 12 10 | Đặc trưng vật lí của âm | Physical characteristics of sound |
| lyB 12 11 | Đặc trưng sinh lí của âm | Physiological characteristics of sound |
| lyB 12 22 | Sóng điện từ | Electromagnetic waves |
| lyB 12 26 | Các loại quang phổ | Types of spectra |
| lyB 12 24 | Tán sắc ánh sáng | Dispersion of light |
| lyB 12 35 | Tính chất và cấu tạo hạt nhân | Properties and structure of the nucleus |
| lyB 12 36 | Năng lượng liên kết của hạt nhân. Phản ứng hạt nhân | Nuclear binding energy and nuclear reactions |
| lyB 12 37 | Phóng xạ | Radioactivity |
| lyB 12 38 | Phản ứng phân hạch | Nuclear fission |
| lyB 12 39 | Phản ứng nhiệt hạch | Nuclear fusion |
| hoaB 8 18 | Mol | The mole |
| hoaB 8 19 | Chuyển đổi giữa khối lượng, thể tích và lượng chất | Converting between mass, volume and amount of substance |
| hoaB 8 22 | Tính theo phương trình hóa học | Calculations from chemical equations |
| sinhB 12 1 | Gen, mã di truyền và quá trình nhân đôi ADN | Genes, the genetic code and DNA replication |
| sinhB 12 2 | Phiên mã và dịch mã | Transcription and translation |
| sinhB 12 4 | Đột biến gen | Gene mutations |
| sinhB 12 5 | Nhiễm sắc thể và đột biến cấu trúc nhiễm sắc thể | Chromosomes and structural chromosome mutations |
| sinhB 12 6 | Đột biến số lượng nhiễm sắc thể | Chromosome number mutations |

Concepts (stage s1/s2/s3; every row: `name`, `summary` as ⟨vi, en⟩, `subject` from the group):

**Vật lý (`.ly`)**
| id | name vi / en | st | prereqs | sources | summary vi / en |
|---|---|---|---|---|---|
| do-luong | Đo lường và đơn vị SI / Measurement and SI units | s1 | – | ly 6, ly 10 | Đo là so sánh với một đơn vị; hệ SI dùng mét, kilôgam, giây. / To measure is to compare with a unit; SI uses the metre, kilogram and second. |
| ap-suat | Áp suất / Pressure | s1 | luc | ly 8 | Áp suất là lực ép lên mỗi đơn vị diện tích; chất lỏng ép theo mọi hướng và tăng theo độ sâu. / Pressure is force per unit area; liquids push in every direction and pressure grows with depth. |
| luc-day-acsimet | Lực đẩy Ác-si-mét và sự nổi / Buoyancy and floating | s1 | ap-suat | ly 8 | Vật trong chất lỏng chịu lực đẩy bằng trọng lượng phần chất lỏng bị chiếm chỗ. / An object in a fluid feels an upward force equal to the weight of the fluid it displaces. |
| nhiet-do | Nhiệt độ và sự nở vì nhiệt / Temperature and thermal expansion | s1 | nguyen-tu | ly 6, ly 8 | Nhiệt độ cho biết các phân tử chuyển động nhanh hay chậm; vật nóng lên thì nở ra. / Temperature tells how fast molecules move; objects expand when heated. |
| nhiet-luong | Nhiệt lượng và nhiệt dung riêng / Heat and specific heat capacity | s1 | nhiet-do, bao-toan-nang-luong | ly 8 | Nhiệt truyền từ vật nóng sang vật lạnh; Q = m·c·Δt. / Heat flows from hot to cold objects; Q = m·c·Δt. |
| chat-khi-ly-tuong | Khí lí tưởng / The ideal gas | s2 | nhiet-do, ap-suat | ly 10 | p·V = n·R·T liên hệ áp suất, thể tích và nhiệt độ của khí. / p·V = n·R·T links the pressure, volume and temperature of a gas. |
| nguyen-ly-nhiet-dong-luc | Nguyên lí I nhiệt động lực học / First law of thermodynamics | s2 | chat-khi-ly-tuong, nhiet-luong | ly 10 | Độ biến thiên nội năng bằng nhiệt nhận vào cộng công nhận vào. / The change in internal energy equals the heat received plus the work done on the system. |
| mach-noi-tiep-song-song | Đoạn mạch nối tiếp và song song / Series and parallel circuits | s2 | dien-tro | ly 7, ly 9 | Nối tiếp thì cùng dòng điện, song song thì cùng hiệu điện thế. / In series the current is the same, in parallel the voltage is the same. |
| dinh-luat-jun | Công suất điện và định luật Jun–Len-xơ / Electric power and Joule's law | s2 | mach-noi-tiep-song-song, bao-toan-nang-luong | ly 9 | P = U·I; nhiệt tỏa ra trên điện trở là Q = I²·R·t. / P = U·I; the heat released in a resistor is Q = I²·R·t. |
| thau-kinh | Thấu kính / Lenses | s2 | khuc-xa | ly 9, ly 11 | Thấu kính hội tụ làm tia sáng chụm lại, thấu kính phân kì làm tia sáng tỏa ra. / A converging lens bends rays together, a diverging lens spreads them apart. |
| mat-va-kinh | Mắt và kính / The eye and glasses | s2 | thau-kinh | ly 9, ly 11 | Mắt là một thấu kính; kính cận và kính lão đưa ảnh về đúng võng mạc. / The eye is a lens; glasses move the image onto the retina. |
| song-co | Sóng cơ / Mechanical waves | s2 | nang-luong | ly 7, lyB 12 7 | Sóng truyền năng lượng chứ không truyền vật chất; v = λ·f. / Waves carry energy, not matter; v = λ·f. |
| am-thanh | Âm thanh / Sound | s2 | song-co | ly 7, lyB 12 10, lyB 12 11 | Âm là sóng cơ trong môi trường; tần số quyết định độ cao, biên độ quyết định độ to. / Sound is a mechanical wave in a medium; frequency sets pitch, amplitude sets loudness. |
| song-dien-tu | Sóng điện từ / Electromagnetic waves | s3 | cam-ung-dien-tu, song-co | lyB 12 22 | Điện trường và từ trường biến thiên lan truyền trong chân không với tốc độ c. / Changing electric and magnetic fields travel through vacuum at speed c. |
| quang-pho | Phổ sóng điện từ / The electromagnetic spectrum | s3 | song-dien-tu, khuc-xa | lyB 12 24, lyB 12 26 | Từ sóng radio đến tia X chỉ khác bước sóng, tần số và cách ta dùng chúng. / From radio waves to X-rays only the wavelength, frequency and use differ. |
| hat-nhan | Hạt nhân nguyên tử / The atomic nucleus | s3 | nguyen-tu | lyB 12 35 | Hạt nhân gồm proton và nơtron; đồng vị cùng số proton, khác số nơtron. / The nucleus holds protons and neutrons; isotopes share the proton number but not the neutron number. |
| phong-xa | Phóng xạ và chu kì bán rã / Radioactivity and half-life | s3 | hat-nhan | lyB 12 37 | Hạt nhân không bền tự phân rã; sau mỗi chu kì bán rã còn lại một nửa. / Unstable nuclei decay by themselves; after each half-life half remain. |
| nang-luong-hat-nhan | Phân hạch và nhiệt hạch / Fission and fusion | s3 | phong-xa, bao-toan-nang-luong | lyB 12 36, lyB 12 38, lyB 12 39 | Khối lượng hụt biến thành năng lượng theo E = m·c². / The missing mass becomes energy through E = m·c². |

**Hóa học (`.hoa`)**
| id | name vi / en | st | prereqs | sources | summary vi / en |
|---|---|---|---|---|---|
| chat-va-hon-hop | Chất, hỗn hợp, đơn chất và hợp chất / Substances, mixtures, elements and compounds | s1 | nguyen-tu | hoa 8 | Chất tinh khiết có tính chất nhất định; hỗn hợp gồm nhiều chất trộn lẫn. / A pure substance has fixed properties; a mixture is several substances blended together. |
| phan-ung-hoa-hoc | Phản ứng hóa học và bảo toàn khối lượng / Chemical reactions and conservation of mass | s1 | chat-va-hon-hop | hoa 8 | Phản ứng chỉ sắp xếp lại nguyên tử nên tổng khối lượng không đổi. / A reaction only rearranges atoms, so the total mass does not change. |
| mol | Mol và khối lượng mol / The mole and molar mass | s1 | phan-ung-hoa-hoc | hoaB 8 18, hoaB 8 19 | 1 mol chứa 6·10²³ hạt; khối lượng 1 mol tính bằng gam bằng khối lượng phân tử. / 1 mol holds 6·10²³ particles; its mass in grams equals the molecular mass. |
| tinh-theo-pthh | Tính theo phương trình hóa học / Calculations from chemical equations | s1 | mol | hoaB 8 22 | Hệ số trong phương trình cho tỉ lệ số mol; chất hết trước quyết định lượng sản phẩm. / Coefficients give mole ratios; the reactant that runs out first sets the yield. |
| oxi-va-oxit | Oxi, không khí và oxit / Oxygen, air and oxides | s1 | phan-ung-hoa-hoc | hoa 8 | Không khí có khoảng 21 % oxi; oxi hợp với nhiều chất tạo oxit. / Air is about 21 % oxygen; oxygen combines with many substances to form oxides. |
| su-chay | Sự cháy và sự oxi hóa chậm / Combustion and slow oxidation | s1 | oxi-va-oxit | hoa 8 | Cháy tỏa nhiệt, phát sáng và cần chất cháy, oxi và nhiệt độ đủ cao. / Burning gives off heat and light and needs fuel, oxygen and enough heat. |
| nuoc | Nước / Water | s2 | lien-ket-cong-hoa-tri | hoa 8 | Nước gồm hiđro và oxi theo tỉ lệ khối lượng 1 : 8; phân tử phân cực hòa tan được nhiều chất. / Water is hydrogen and oxygen in a 1 : 8 mass ratio; its polar molecules dissolve many substances. |
| dung-dich | Dung dịch, độ tan và nồng độ / Solutions, solubility and concentration | s2 | nuoc, mol | hoa 8 | Với phần lớn chất rắn, độ tan tăng theo nhiệt độ; nồng độ cho biết lượng chất tan. / For most solids solubility rises with temperature; concentration tells how much is dissolved. |
| hop-chat-huu-co | Hợp chất hữu cơ / Organic compounds | s2 | lien-ket-cong-hoa-tri | hoa 9, hoa 11 | Hợp chất của cacbon; cacbon luôn có hóa trị IV. / Compounds of carbon; carbon always forms four bonds. |
| hidrocacbon | Hiđrocacbon / Hydrocarbons | s2 | hop-chat-huu-co | hoa 9, hoa 11 | Metan, etilen, axetilen, benzen chỉ gồm cacbon và hiđro, khác nhau ở kiểu liên kết. / Methane, ethylene, acetylene and benzene hold only carbon and hydrogen and differ in bond type. |
| nhien-lieu | Nhiên liệu và dầu mỏ / Fuels and petroleum | s2 | hidrocacbon, su-chay | hoa 9 | Nhiên liệu cháy tỏa nhiệt và thải CO₂, mỗi loại một mức khác nhau. / Fuels give heat and release CO₂, each in a different amount. |
| toc-do-phan-ung | Tốc độ phản ứng / Reaction rate | s3 | phan-ung-hoa-hoc, mol | hoa 10 | Nồng độ, nhiệt độ, diện tích bề mặt và chất xúc tác làm phản ứng nhanh hay chậm. / Concentration, temperature, surface area and catalysts change how fast a reaction goes. |
| can-bang-hoa-hoc | Cân bằng hóa học / Chemical equilibrium | s3 | toc-do-phan-ung | hoa 10 | Ở cân bằng, phản ứng thuận và nghịch cùng tốc độ; hằng số cân bằng K không đổi. / At equilibrium the forward and reverse reactions run at the same rate; the constant K stays fixed. |
| oxi-hoa-khu | Phản ứng oxi hóa – khử / Redox reactions | s3 | ion, phan-ung-hoa-hoc | hoa 10 | Chất khử nhường electron, chất oxi hóa nhận electron. / The reducing agent gives electrons, the oxidising agent takes them. |
| pin-dien-hoa | Pin điện hóa / Electrochemical cells | s3 | oxi-hoa-khu, day-hoat-dong, dong-dien | hoa 12 | Hai kim loại khác nhau cho hiệu điện thế bằng hiệu hai thế điện cực chuẩn. / Two different metals give a voltage equal to the difference of their standard potentials. |
| dien-phan | Điện phân / Electrolysis | s3 | pin-dien-hoa | hoa 12 | Dòng điện ép phản ứng xảy ra; khối lượng chất tạo ra tính theo định luật Fa-ra-đây. / Current forces a reaction to run; the mass made follows Faraday's law. |
| ancol | Ancol etylic / Ethanol | s3 | hop-chat-huu-co | hoa 9, hoa 11 | Ancol có nhóm –OH; độ rượu là số mL ancol trong 100 mL dung dịch. / Alcohols carry an –OH group; alcohol by volume is the mL of ethanol in 100 mL. |
| axit-cacboxylic | Axit axetic và axit hữu cơ / Acetic acid and organic acids | s3 | ancol, axit-bazo | hoa 9, hoa 11 | Axit hữu cơ có nhóm –COOH; giấm ăn là dung dịch axit axetic loãng. / Organic acids carry –COOH; vinegar is dilute acetic acid. |
| este-lipit | Este và chất béo / Esters and fats | s3 | ancol, axit-cacboxylic | hoa 9, hoa 12 | Axit tác dụng với ancol tạo este (mùi thơm) và nước; chất béo là este của glixerol. / An acid reacts with an alcohol to give an ester (fruity smell) and water; fats are esters of glycerol. |
| polime | Polime / Polymers | s3 | hidrocacbon | hoa 9, hoa 12 | Phân tử rất lớn nối từ n mắt xích giống nhau: M = n × M(mắt xích). / Very large molecules made of n repeating units: M = n × M(unit). |
| vat-lieu-polime | Chất dẻo, cao su và tơ / Plastics, rubber and fibres | s3 | polime | hoa 9, hoa 12 | Cách các mạch polime nối với nhau quyết định vật liệu cứng, dẻo hay đàn hồi. / How polymer chains link decides whether a material is rigid, flexible or elastic. |

**Sinh học (`.sinh`)**
| id | name vi / en | st | prereqs | sources | summary vi / en |
|---|---|---|---|---|---|
| nguyen-to-co-the | Các nguyên tố trong cơ thể / Elements of the body | s1 | nguyen-tu | sinh 10 | C, H, O, N chiếm khoảng 96 % khối lượng cơ thể sống. / C, H, O and N make up about 96 % of living matter. |
| phan-tu-sinh-hoc | Cacbohiđrat, lipit, prôtêin, axit nuclêic / Carbohydrates, lipids, proteins, nucleic acids | s1 | nguyen-to-co-the, lien-ket-cong-hoa-tri | sinh 10 | Đại phân tử được nối từ các đơn phân nhỏ bằng phản ứng tách nước. / Large molecules are built from small units by removing water. |
| mang-te-bao | Màng sinh chất / The cell membrane | s1 | te-bao | sinh 10 | Màng bao quanh tế bào và chỉ cho một số chất đi qua. / The membrane surrounds the cell and lets only some substances through. |
| khuech-tan-tham-thau | Khuếch tán và thẩm thấu / Diffusion and osmosis | s1 | mang-te-bao | sinh 10 | Nước đi qua màng về phía dung dịch đậm đặc hơn: môi trường ưu trương, đẳng trương, nhược trương. / Water crosses the membrane toward the more concentrated side: hypertonic, isotonic, hypotonic. |
| enzim | Enzim / Enzymes | s2 | phan-tu-sinh-hoc | sinh 10 | Enzim là prôtêin xúc tác; mỗi enzim chỉ hợp với một cơ chất và làm việc tốt nhất ở nhiệt độ, pH nhất định. / Enzymes are protein catalysts; each fits one substrate and works best at a certain temperature and pH. |
| atp | ATP / ATP | s2 | enzim | sinh 10 | ATP là phân tử trung chuyển năng lượng của tế bào. / ATP is the cell's energy carrier. |
| quang-hop | Quang hợp / Photosynthesis | s2 | bao-quan, enzim | sinh 6, sinh 10, sinh 11 | 6CO₂ + 6H₂O + ánh sáng → C₆H₁₂O₆ + 6O₂ trong lục lạp. / 6CO₂ + 6H₂O + light → C₆H₁₂O₆ + 6O₂ in chloroplasts. |
| yeu-to-quang-hop | Nhân tố ảnh hưởng quang hợp / Factors limiting photosynthesis | s2 | quang-hop | sinh 11 | Ánh sáng, CO₂ và nhiệt độ: nhân tố thiếu nhất quyết định tốc độ. / Light, CO₂ and temperature: the scarcest one sets the rate. |
| ho-hap-te-bao | Hô hấp tế bào / Cellular respiration | s2 | atp, bao-quan | sinh 10, sinh 11 | Đường phân, chu trình Crep và chuỗi chuyền electron tạo ATP từ glucôzơ và oxi. / Glycolysis, the Krebs cycle and the electron chain make ATP from glucose and oxygen. |
| len-men | Lên men / Fermentation | s2 | ho-hap-te-bao | sinh 10 | Không có oxi, tế bào chỉ thu được 2 ATP từ mỗi glucôzơ. / Without oxygen a cell gets only 2 ATP from each glucose. |
| nhiem-sac-the | Nhiễm sắc thể / Chromosomes | s2 | te-bao | sinh 9, sinh 10 | ADN cuộn với prôtêin thành nhiễm sắc thể; mỗi loài có bộ 2n riêng. / DNA coiled with protein forms chromosomes; each species has its own 2n number. |
| phan-bao | Nguyên phân và giảm phân / Mitosis and meiosis | s2 | nhiem-sac-the | sinh 9, sinh 10 | Nguyên phân: 1 → 2 tế bào 2n; giảm phân: 1 → 4 tế bào n. / Mitosis: 1 → 2 cells of 2n; meiosis: 1 → 4 cells of n. |
| ma-di-truyen | Mã di truyền / The genetic code | s2 | adn | sinhB 12 1, sinh 9 | Ba bazơ liên tiếp (một bộ ba) mã hóa một axit amin; có 64 bộ ba. / Three consecutive bases (a codon) code one amino acid; there are 64 codons. |
| phien-ma-dich-ma | Phiên mã và dịch mã / Transcription and translation | s2 | ma-di-truyen, phan-tu-sinh-hoc | sinhB 12 2 | ADN → mARN → prôtêin. / DNA → mRNA → protein. |
| dot-bien-gen | Đột biến / Mutation | s2 | phien-ma-dich-ma, nhiem-sac-the | sinhB 12 4, sinhB 12 5, sinhB 12 6 | Thay, thêm hoặc mất bazơ có thể đổi prôtêin; thừa một nhiễm sắc thể 21 gây hội chứng Đao. / Substituting, adding or losing bases can change a protein; an extra chromosome 21 causes Down syndrome. |
| re-hut-nuoc | Rễ hút nước và khoáng / Roots take up water and minerals | s2 | khuech-tan-tham-thau | sinh 6, sinh 11 | Lông hút hút nước bằng thẩm thấu; nước đi lên theo mạch gỗ. / Root hairs take up water by osmosis; it rises through the xylem. |
| thoat-hoi-nuoc | Thoát hơi nước và khí khổng / Transpiration and stomata | s2 | re-hut-nuoc, quang-hop | sinh 6, sinh 11 | Khoảng 98 % nước cây hút vào thoát ra qua khí khổng, cũng là cửa lấy CO₂. / About 98 % of the water a plant takes in leaves through stomata, which are also the door for CO₂. |
| he-tieu-hoa | Hệ tiêu hóa / The digestive system | s2 | enzim | sinh 8 | Enzim ở miệng, dạ dày, ruột non cắt thức ăn thành phân tử nhỏ để hấp thụ. / Enzymes in the mouth, stomach and small intestine cut food into small molecules to absorb. |
| dinh-duong | Dinh dưỡng và năng lượng thức ăn / Nutrition and food energy | s2 | he-tieu-hoa, phan-tu-sinh-hoc, ho-hap-te-bao | sinh 8 | 1 g gluxit, prôtêin, lipit giải phóng lần lượt 4,3; 4,1; 9,3 kcal. / 1 g of carbohydrate, protein and fat releases 4.3, 4.1 and 9.3 kcal. |
| tuan-hoan-mau | Tuần hoàn máu / Blood circulation | s2 | te-bao | sinh 8 | Tim bơm máu qua hai vòng tuần hoàn; lưu lượng = nhịp tim × thể tích mỗi nhát bóp. / The heart pumps blood through two circuits; output = heart rate × stroke volume. |
| ho-hap-nguoi | Hô hấp ở người / Human breathing | s2 | tuan-hoan-mau, khuech-tan-tham-thau, ho-hap-te-bao | sinh 8 | Phổi trao đổi khí bằng khuếch tán; khí thở ra còn khoảng 16 % oxi. / The lungs swap gases by diffusion; exhaled air still holds about 16 % oxygen. |
| no-ron | Nơron và xung thần kinh / Neurons and nerve impulses | s2 | te-bao, ion | sinh 8, sinh 11 | Nơron truyền xung điện; điện thế nghỉ khoảng −70 mV. / Neurons carry electrical pulses; the resting potential is about −70 mV. |
| he-than-kinh | Hệ thần kinh và giác quan / The nervous system and the senses | s2 | no-ron | sinh 8 | Phản xạ đi qua cung phản xạ năm bộ phận; mắt và tai là cơ quan phân tích. / A reflex follows a five-part arc; the eye and ear are analysers. |
| vi-khuan | Vi khuẩn / Bacteria | s3 | te-bao | sinh 10 | Tế bào nhân sơ phân đôi; mỗi loài có thời gian thế hệ riêng. / Prokaryotic cells divide in two; each species has its own generation time. |
| virus | Virut / Viruses | s3 | vi-khuan, adn | sinh 10 | Virut không có cấu tạo tế bào, chỉ nhân lên trong tế bào chủ. / Viruses are not cells and multiply only inside host cells. |
| mien-dich | Miễn dịch và vắc xin / Immunity and vaccines | s3 | virus, tuan-hoan-mau | sinh 8, sinh 10 | Kháng thể nhận diện mầm bệnh; vắc xin tập cho cơ thể nhớ trước. / Antibodies recognise germs; vaccines train the body to remember them. |
| chon-loc-tu-nhien | Chọn lọc tự nhiên / Natural selection | s3 | di-truyen-mendel, dot-bien-gen | sinh 9, sinh 12 | Biến dị di truyền làm cá thể khác nhau; kiểu hình thích nghi để lại nhiều con hơn. / Heritable variation makes individuals differ; better-suited ones leave more offspring. |
| di-truyen-quan-the | Tần số alen và Hardy–Weinberg / Allele frequencies and Hardy–Weinberg | s3 | di-truyen-mendel, chon-loc-tu-nhien | sinh 12 | p² + 2pq + q² = 1; tiến hóa là sự thay đổi tần số alen. / p² + 2pq + q² = 1; evolution is a change in allele frequencies. |
| bang-chung-tien-hoa | Bằng chứng tiến hóa / Evidence for evolution | s3 | chon-loc-tu-nhien | sinh 12 | Hóa thạch, giải phẫu so sánh và ADN cùng kể một câu chuyện. / Fossils, comparative anatomy and DNA tell the same story. |
| he-sinh-thai | Hệ sinh thái và chuỗi thức ăn / Ecosystems and food chains | s3 | quang-hop, ho-hap-te-bao | sinh 9, sinh 12 | Sinh vật sản xuất, tiêu thụ, phân giải và môi trường tạo thành hệ sinh thái. / Producers, consumers, decomposers and their environment form an ecosystem. |
| nang-luong-sinh-thai | Dòng năng lượng và tháp sinh thái / Energy flow and ecological pyramids | s3 | he-sinh-thai, bao-toan-nang-luong | sinh 9, sinh 12 | Khoảng 10 % năng lượng truyền lên bậc dinh dưỡng kế tiếp. / About 10 % of energy passes to the next trophic level. |
| quan-the-sinh-vat | Quần thể: tăng trưởng và thú – mồi / Populations: growth and predator–prey | s3 | he-sinh-thai | sinh 12 | Quần thể tăng rồi chững lại ở sức chứa K; thú và mồi dao động theo chu kì. / Populations grow then level off at capacity K; predator and prey oscillate. |

Consistency reminders (the build checks them): a prereq's stage <= the concept's stage; the learning-order check (`Check.lean`, section F) needs every prereq concept that is taught to sit in the same or an earlier lesson of the same course, or in a lesson of an earlier-or-equal stage of another course. The table above already satisfies this with the plan order of section B.

## D. `Datasets.lean`: new datasets (append) and generated facts
```lean
def codons : List Codon := [ ... 64 rows ... ]
def isotopes : List Isotope := [ ... ]
def specificHeats : List SpecificHeat := [ ... ]
def potentials : List Potential := [ ... ]
def equations : List Equation := [ ... ]
```
**codons** (RNA, standard code; `kind` = `.start` for AUG only, `.stop` for UAA UAG UGA, else `.coding`; `name` = ⟨vi, en⟩ of the amino acid, `Text.both "—"`-like for stop: ⟨"Kết thúc", "Stop"⟩; AUG `aa := "Met"` and kind `.start`). Row order: by first base U, C, A, G, then second base U, C, A, G, then third base U, C, A, G.
| codons | aa | name vi / en |
|---|---|---|
| UUU UUC | Phe | Phêninalanin / Phenylalanine |
| UUA UUG, CUU CUC CUA CUG | Leu | Lơxin / Leucine |
| AUU AUC AUA | Ile | Izôlơxin / Isoleucine |
| AUG | Met | Mêtiônin / Methionine |
| GUU GUC GUA GUG | Val | Valin / Valine |
| UCU UCC UCA UCG, AGU AGC | Ser | Xêrin / Serine |
| CCU CCC CCA CCG | Pro | Prôlin / Proline |
| ACU ACC ACA ACG | Thr | Trêônin / Threonine |
| GCU GCC GCA GCG | Ala | Alanin / Alanine |
| UAU UAC | Tyr | Tirôzin / Tyrosine |
| UAA UAG UGA | Stop | Kết thúc / Stop |
| CAU CAC | His | Hixtiđin / Histidine |
| CAA CAG | Gln | Glutamin / Glutamine |
| AAU AAC | Asn | Asparagin / Asparagine |
| AAA AAG | Lys | Lizin / Lysine |
| GAU GAC | Asp | Axit aspartic / Aspartic acid |
| GAA GAG | Glu | Axit glutamic / Glutamic acid |
| UGU UGC | Cys | Xistêin / Cysteine |
| UGG | Trp | Triptôphan / Tryptophan |
| CGU CGC CGA CGG, AGA AGG | Arg | Acginin / Arginine |
| GGU GGC GGA GGG | Gly | Glixin / Glycine |
(4+6+3+1+4+6+4+4+4+2+3+2+2+2+2+2+2+2+1+6+4 = 64; the build checks it.)

**isotopes** (`halfLife` as `⟨mantissa, exp10, unit⟩`): C-14 `⟨5730, 0, "y"⟩` z 6 A 14 "β⁻" ⟨"Cacbon-14","Carbon-14"⟩ key `c14`; I-131 `⟨802, -2, "d"⟩` z 53 A 131 "β⁻, γ" ⟨"Iot-131","Iodine-131"⟩ key `i131`; Co-60 `⟨527, -2, "y"⟩` z 27 A 60 "β⁻, γ" ⟨"Coban-60","Cobalt-60"⟩ key `co60`; Po-210 `⟨138, 0, "d"⟩` z 84 A 210 "α" ⟨"Poloni-210","Polonium-210"⟩ key `po210`; U-238 `⟨447, 7, "y"⟩` z 92 A 238 "α" ⟨"Urani-238","Uranium-238"⟩ key `u238`.
**specificHeats** (unit `"J/(kg·K)"`, descending): `nuoc` ⟨"Nước","Water"⟩ 4200 = `⟨42, 2, ..⟩`; `ruou` ⟨"Rượu","Alcohol"⟩ `⟨25, 2⟩`; `nuoc-da` ⟨"Nước đá","Ice"⟩ `⟨18, 2⟩`; `nhom` ⟨"Nhôm","Aluminium"⟩ `⟨88, 1⟩`; `thep` ⟨"Thép","Steel"⟩ `⟨46, 1⟩`; `dong` ⟨"Đồng","Copper"⟩ `⟨38, 1⟩`; `chi` ⟨"Chì","Lead"⟩ `⟨13, 1⟩`.
**potentials** (series order, unit "V", `e0` mantissa with exp10 -2): K `-293` "K⁺/K" mass 39 charge 1; Na `-271` "Na⁺/Na" 23 1; Mg `-237` "Mg²⁺/Mg" 24 2; Al `-166` "Al³⁺/Al" 27 3; Zn `-76` "Zn²⁺/Zn" 65 2; Fe `-44` "Fe²⁺/Fe" 56 2; Pb `-13` "Pb²⁺/Pb" 207 2; H `0` "2H⁺/H₂" 1 1; Cu `34` "Cu²⁺/Cu" 64 2; Ag `80` "Ag⁺/Ag" 108 1; Au `150` "Au³⁺/Au" 197 3. Names: copy from `activitySeries` (`activitySeries.map ...` is fine: build the list with `Text` from the series entry of the same symbol).
**equations** (key; vi name / en name; lhs; rhs; each pair `(coef, "Formula")`):
| key | name vi / en | equation |
|---|---|---|
| h2-o2 | Hiđro cháy trong oxi / Hydrogen burning in oxygen | 2H2 + O2 → 2H2O |
| ch4-o2 | Metan cháy / Methane burning | CH4 + 2O2 → CO2 + 2H2O |
| mg-o2 | Magie cháy / Magnesium burning | 2Mg + O2 → 2MgO |
| n2-h2 | Tổng hợp amoniac / Making ammonia | N2 + 3H2 → 2NH3 |
| al-o2 | Nhôm cháy / Aluminium burning | 4Al + 3O2 → 2Al2O3 |
| p-o2 | Photpho cháy / Phosphorus burning | 4P + 5O2 → 2P2O5 |
| c-o2 | Cacbon cháy / Carbon burning | C + O2 → CO2 |
| c2h4-o2 | Etilen cháy / Ethylene burning | C2H4 + 3O2 → 2CO2 + 2H2O |
| c2h5oh-o2 | Etanol cháy / Ethanol burning | C2H5OH + 3O2 → 2CO2 + 3H2O |
| c8h18-o2 | Octan cháy / Octane burning | 2C8H18 + 25O2 → 16CO2 + 18H2O |
| quang-hop | Quang hợp / Photosynthesis | 6CO2 + 6H2O → C6H12O6 + 6O2 |
| ho-hap | Hô hấp tế bào / Cellular respiration | C6H12O6 + 6O2 → 6CO2 + 6H2O |
| len-men | Lên men etilic / Ethanol fermentation | C6H12O6 → 2C2H5OH + 2CO2 |

**Generated facts**: extend `datasetFacts` (`++`):
- `specificHeats.map`: id `s!"c-{m.key}"`, concept `"nhiet-luong"`, statement ⟨s!"Nhiệt dung riêng của {m.name.vi.toLower}", s!"Specific heat capacity of {m.name.en.toLower}"⟩, quantity `some m.c`, sources `[{ subject := .ly, lop := 8 }]`.
- `potentials.map`: id `s!"e0-{m.symbol.toLower}"`, concept `"pin-dien-hoa"`, statement ⟨s!"Thế điện cực chuẩn của cặp {m.couple}", s!"Standard electrode potential of the {m.couple} couple"⟩, quantity `some m.e0`, sources `[{ subject := .hoa, lop := 12 }]`.
- `isotopes.map`: id `s!"t12-{m.key}"`, concept `"phong-xa"`, statement ⟨s!"Chu kì bán rã của {m.name.vi}", s!"Half-life of {m.name.en}"⟩, quantity `some m.halfLife`, sources `[{ subject := .ly, lop := 12 }]`.

## E. `Main.lean`
Add to the `datasets` object: `("codons", toJson Data.codons), ("isotopes", toJson Data.isotopes), ("specificHeats", toJson Data.specificHeats), ("standardPotentials", toJson Data.potentials), ("equations", toJson Data.equations)`. Note the JSON name `standardPotentials` (scenes read `ctx.data.standardPotentials`).

## F. `Check.lean`, `All.lean`, stubs
**F1. `datasetNames`**: `["elements", "activitySeries", "resistivity", "media", "solutions", "reactions", "codons", "isotopes", "specificHeats", "standardPotentials", "equations"]`.
**F2. Learning-order rule (course-local order).** In `lessonErrors`, replace
`| some pp => if pp.order ≤ p.order then [] else [tag ++ s!"tiên quyết {pre} nằm ở bài sau"]`
by
```lean
| some pp =>
  let ok := if pp.subject == p.subject then pp.order ≤ p.order else pp.stage.toNat ≤ p.stage.toNat
  if ok then [] else [tag ++ s!"tiên quyết {pre} nằm ở bài sau"]
```
**F3. New `planErrors`** (add to `errors`):
```lean
def planErrors : List String :=
  [Subject.ly, .hoa, .sinh].flatMap fun s =>
    let es := ((plan.filter (·.subject == s)).toArray.qsort (fun a b => a.order < b.order)).toList
    let tag := s!"plan {repr s}: "
    (if es.map (·.order) == List.range' 1 es.length then [] else [tag ++ "order phải là 1, 2, 3, ... liên tục trong môn"]) ++
    (if (es.zip es.tail).all (fun (a, b) => a.stage.toNat ≤ b.stage.toNat) then [] else [tag ++ "giai đoạn không được giảm dần theo order"])
```
**F4. Dataset checks** (add to `datasetErrors`): write `codonErrors`, `isotopeErrors`, `heatErrors`, `potentialErrors`, `equationErrors`:
- codons: exactly 64; codon strings unique; each is 3 chars from `A C G U`; the `.stop` codons are exactly `["UAA","UAG","UGA"]`; the `.start` codons are exactly `["AUG"]`; the distinct `aa` of the non-stop codons number exactly 20; `textErr` on every name.
- isotopes: `halfLife.mantissa > 0`; unit is `"y"` or `"d"`; `z < massNumber`; keys unique; `textErr` names.
- specificHeats: unit `"J/(kg·K)"`; mantissa > 0; strictly **descending** (`(xs.zip xs.tail).all fun (a, b) => b.c.lt a.c`); `nuoc` is the first.
- potentials: `potentials.map (·.symbol) == activitySeries.map (·.symbol)` (same order as the series); `ascending (potentials.map (·.e0))` (strictly ascending: this is the electrochemical series equal to the activity series); every unit `"V"`; the symbol `H` has `e0.mantissa == 0`; `atomicMass > 0`, `ionCharge > 0`; `textErr` names.
- equations: keys unique; `lhs` and `rhs` non-empty; every coefficient >= 1; every formula non-empty and made only of ASCII letters and digits; `textErr` names.
**F5. `All.lean`**: add 32 `import Knowledge.Data.Lessons.<Module>` lines; add `Data.<Module>.facts ++` for each to `allFacts` (before `Data.datasetFacts`); add `Data.<Module>.lesson` for each to `allLessons`.
**F6. Stub files.** For each module below create `Knowledge/Data/Lessons/<Module>.lean`:
```lean
import Knowledge.Basic
namespace Knowledge.Data.<Module>
open Knowledge
def facts : List Fact := []
def lesson : Option Lesson := none
end Knowledge.Data.<Module>
```
Modules (slug -> Module): do-luong-va-don-vi DoLuongVaDonVi; ap-suat-va-luc-day ApSuatVaLucDay; nhiet-va-nhiet-do NhietVaNhietDo; mach-dien-noi-tiep-song-song MachDienNoiTiepSongSong; thau-kinh-va-mat ThauKinhVaMat; song-va-am-thanh SongVaAmThanh; chat-khi-va-nhiet-dong-luc ChatKhiVaNhietDongLuc; song-dien-tu-va-quang-pho SongDienTuVaQuangPho; hat-nhan-va-phong-xa HatNhanVaPhongXa; phan-ung-hoa-hoc PhanUngHoaHoc; mol-va-tinh-toan-hoa-hoc MolVaTinhToanHoaHoc; oxi-khong-khi-su-chay OxiKhongKhiSuChay; nuoc-va-dung-dich NuocVaDungDich; hidrocacbon-va-nhien-lieu HidrocacbonVaNhienLieu; toc-do-phan-ung-va-can-bang TocDoPhanUngVaCanBang; oxi-hoa-khu-va-pin-dien OxiHoaKhuVaPinDien; ancol-axit-este AncolAxitEste; polime-va-vat-lieu PolimeVaVatLieu; phan-tu-cua-su-song PhanTuCuaSuSong; van-chuyen-qua-mang VanChuyenQuaMang; enzim-va-atp EnzimVaAtp; quang-hop QuangHop; ho-hap-te-bao HoHapTeBao; phan-bao PhanBao; gen-protein-va-dot-bien GenProteinVaDotBien; thuc-vat-nuoc-va-khoang ThucVatNuocVaKhoang; tieu-hoa-va-dinh-duong TieuHoaVaDinhDuong; tuan-hoan-va-ho-hap TuanHoanVaHoHap; than-kinh-va-giac-quan ThanKinhVaGiacQuan; vi-sinh-vat-va-mien-dich ViSinhVatVaMienDich; tien-hoa TienHoa; he-sinh-thai HeSinhThai.
Wave SOWs later **replace** their own stub; nothing else in `All.lean` changes.

## G. Shared JS libraries (ES modules, pure, no DOM)
**`web/static/assets/sim/chem.js`**
```js
// Formulas are ASCII: element symbol = capital letter + optional lowercase letter, then optional digits. No parentheses, no charges.
export function parseFormula(f)            // 'Al2O3' -> { Al: 2, O: 3 }; 'C6H12O6' -> { C: 6, H: 12, O: 6 }; throws Error on '', '(' , ')' or an unknown pattern
export function atomCounts(side)           // side = [[coef, formula], ...] -> { symbol: totalAtoms }
export function isBalanced(eq)             // eq = { lhs: [[n, f]], rhs: [[n, f]] } (the shape of the `equations` dataset after JSON export) -> boolean
export function massOfFrom(elements)       // elements = the `elements` dataset -> (symbol) => massNumber ; throws on unknown symbol
export function molarMass(formula, massOf) // sum of massOf(symbol) * count (g/mol); massOf is a function symbol -> number
export function balance(lhsFormulas, rhsFormulas, maxCoef = 12) // smallest-total integer coefficients that balance, as { lhs: [n..], rhs: [n..] }, or null. Brute force over 1..maxCoef.
export function sub(formula)               // 'H2O' -> 'H₂O' (digits to Unicode subscripts)
export function formatEquation(eq)         // 2H₂ + O₂ → 2H₂O (coefficient 1 omitted)
export function massBalance(eq, massOf)    // -> { lhs: grams, rhs: grams } using molarMass * coef
```
`tests/sim/chem.test.mjs` (dataset `equations` and `elements` through `_k.mjs`): every equation of the dataset `isBalanced`; `balance()` of the unbalanced formula lists returns the dataset coefficients for every equation (for `quang-hop`: `balance(['CO2','H2O'],['C6H12O6','O2'])` gives lhs [6,6], rhs [1,6]); `massBalance` lhs equals rhs for every equation (uses `massOfFrom(dataset('elements'))`); `parseFormula('Al2O3')`, `parseFormula('C6H12O6')`, a throw on `'Ca(OH)2'`; `molarMass('H2O')` = 18 and `molarMass('CO2')` = 44 and `molarMass('C6H12O6')` = 180 (these three expected values are derived in the test from the element masses of the dataset, not typed); `sub('Al2O3') === 'Al₂O₃'`; `formatEquation` of `h2-o2` equals `'2H₂ + O₂ → 2H₂O'`.

**`web/static/assets/sim/rng.js`**: `export function mulberry32(seed)` returns `() => number in [0,1)`, the standard mulberry32 (`a |= 0; a = a + 0x6D2B79F5 | 0; let t = Math.imul(a ^ a >>> 15, 1 | a); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296;`). Test: same seed gives the same first 5 values; values in [0,1); mean of 10000 draws within 0.02 of 0.5.
**`web/static/assets/sim/ode.js`**: `export function rk4Step(f, t, y, h)` (`f(t, y)` returns an array; returns the new state array) and `export function integrate(f, y0, t0, t1, h)` returning `{ t: number[], y: number[][] }` with a sample at `t0`, then one per step, the last step shortened to land exactly on `t1`. Test: y' = −y, y(0)=1, h = 0.01, error at t = 1 below 1e-9 against `Math.exp(-1)`; harmonic oscillator y'' = −y energy drift below 1e-8 over 10 time units; the last sample time equals `t1`.

## H. Acceptance
```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
lake build && lake exe export && node scripts/render.mjs
node --test tests/sim/chem.test.mjs tests/sim/rng.test.mjs tests/sim/ode.test.mjs
npm test
```
Expected: `lake build` green; `lake exe export` prints `wrote build/knowledge.json (14 lessons)`; `node scripts/render.mjs` still renders the 14 lessons (plan entries without a lesson must not break it; if they do, stop and report the exact error: the renderer is outside this SOW); `# fail 0`. Then prove the new rules fail correctly (do each on a scratch edit, then undo): (1) set one new plan row's `order` to a duplicate: `lake build` must report `order phải là 1, 2, 3...`; (2) swap two codons' `aa`... or delete one codon: must report `codons: phải có 64 bộ ba`; (3) swap two potentials: must report the ascending error. Report the three messages.
`lake exe export --release` is expected to FAIL now (57 lessons missing): that is correct and is the final gate of plan-r3 step 5.

---
## I. Courses 4 and 5: Địa lý (`.dia`) and Lượng tử (`.luongtu`). This section amends and overrides sections A to H where they differ

### I1. `Basic.lean`
1. `inductive Subject` becomes `| ly | hoa | sinh | dia | luongtu` (keep the deriving line). `Subject.dia` = Địa lý / Geography, `Subject.luongtu` = Lượng tử / Quantum physics.
2. `structure Source` gets a last field `ext : Option String := none` (a citation for knowledge beyond the pre-2016 textbooks). Convention: an extension source is `{ subject := .<course>, lop := 0, ext := some "citation" }`.
3. Two more dataset types (append next to the others):
```lean
/-- A named place on Earth. lat/lon in degrees (north and east positive), utcOffset in hours. -/
structure Place where
  key : String
  name : Text
  lat : Quantity        -- unit "°", e.g. 2103 with exp10 -2 = 21.03
  lon : Quantity        -- unit "°"
  utcOffset : Int       -- standard time offset, hours
  deriving Repr, ToJson

structure Planet where
  key : String
  name : Text
  a : Quantity          -- semi-major axis, unit "AU"
  period : Quantity     -- orbital period, unit "y"
  deriving Repr, ToJson
```
### I2. `Check.lean`
- `lopOk`: add `| .dia => 6 ≤ lop && lop ≤ 12` and `| .luongtu => lop == 0` (Lượng tử has no textbook of its own: only extension sources use it).
- New `def srcOk (s : Source) : Bool := match s.ext with | some t => s.lop == 0 && !t.isEmpty | none => lopOk s.subject s.lop`. In `conceptErrors` and `factErrors` replace every `lopOk s.subject s.lop` test by `srcOk s` (message: "nguồn không hợp lệ"). Keep the bai/baiTitle pairing rule.
- `planErrors`: the subject list becomes `[Subject.ly, .hoa, .sinh, .dia, .luongtu]`.
- `datasetNames` gets `"places"` and `"planets"` as well. New `placeErrors` (keys unique; `lat` between -90 and 90 and `lon` between -180 and 180 degrees, compared by `mantissa * 10^(exp10+2)` since all use exp10 = -2; unit `"°"`; `utcOffset` between -12 and 14; `textErr` names) and `planetErrors` (keys unique; `a.unit == "AU"`, `period.unit == "y"`; strictly ascending `a` using `ascending`; Earth is `a = 1.000` and `period = 1.000`; `textErr` names). The Kepler check (T² = a³ within 2 %) is done in `tests/sim/astro.test.mjs` by SOW 06, not in Lean.
- The learning-order check (F2) already treats other courses by stage only.
### I3. `Main.lean`
Add `("places", toJson Data.places), ("planets", toJson Data.planets)` to the dataset object.
### I4. `Datasets.lean`: `places` and `planets`
`places` (key, name vi/en, lat, lon, utcOffset; all lat/lon `⟨v, -2, "°"⟩`, e.g. 21.03 = `⟨2103, -2, "°"⟩`):
| key | name | lat | lon | UTC |
|---|---|---|---|---|
| ha-noi | Hà Nội / Hanoi | 2103 | 10585 | 7 |
| hue | Huế / Hue | 1646 | 10757 | 7 |
| da-nang | Đà Nẵng / Da Nang | 1607 | 10822 | 7 |
| ho-chi-minh | TP. Hồ Chí Minh / Ho Chi Minh City | 1082 | 10663 | 7 |
| fansipan | Đỉnh Phan Xi Păng / Fansipan | 2230 | 10375 | 7 |
| quito | Quito | -22 | -7850 | -5 |
| singapore | Xin-ga-po / Singapore | 135 | 10382 | 8 |
| london | Luân Đôn / London | 5151 | -13 | 0 |
| tokyo | Tô-ki-ô / Tokyo | 3568 | 13969 | 9 |
| new-york | Niu Ước / New York | 4071 | -7401 | -5 |
| sydney | Xít-ni / Sydney | -3387 | 15121 | 10 |
| reykjavik | Rây-ki-a-vích / Reykjavik | 6415 | -2194 | 0 |
| mc-murdo | Trạm McMurdo (Nam Cực) / McMurdo Station (Antarctica) | -7785 | 16665 | 12 |
| cape-town | Ke-p Tao-nơ / Cape Town | -3392 | 1842 | 2 |
`planets` (a in AU `⟨v, -3, "AU"⟩`, period in y `⟨v, -3, "y"⟩`): thuy-tinh "Sao Thủy / Mercury" 387, 241; kim-tinh "Sao Kim / Venus" 723, 615; trai-dat "Trái Đất / Earth" 1000, 1000; hoa-tinh "Sao Hỏa / Mars" 1524, 1881; moc-tinh "Sao Mộc / Jupiter" 5203, 11860; tho-tinh "Sao Thổ / Saturn" 9537, 29460; thien-vuong-tinh "Sao Thiên Vương / Uranus" 19190, 84010; hai-vuong-tinh "Sao Hải Vương / Neptune" 30070, 164800 (period for the last four: `⟨1186, -2⟩`-style is wrong: write the exact decimals as mantissa with exp10 -3, e.g. 11.860 y = `⟨11860, -3, "y"⟩`, 164.8 y = `⟨164800, -3, "y"⟩`). Source for planets: NASA Planetary Fact Sheet (ext; cited in lessons, not stored in the dataset).
### I5. Plan rows added (25). Same format as section B (vi summary given; write the English summary as a faithful translation)
| subj | ord | st | slug | title vi | title en | summary vi |
|---|---|---|---|---|---|---|
| dia | 1 | s1 | he-mat-troi | Trái Đất trong Hệ Mặt Trời | The Earth in the Solar System | Tám hành tinh quay quanh Mặt Trời: càng xa càng đi chậm. |
| dia | 2 | s1 | ban-do-va-toa-do | Bản đồ, kinh độ và vĩ độ | Maps, longitude and latitude | Mỗi nơi trên Trái Đất có một địa chỉ gồm hai con số; bản đồ thu nhỏ theo tỉ lệ. |
| dia | 3 | s1 | trai-dat-tu-quay | Trái Đất tự quay: ngày đêm và múi giờ | Earth's rotation: day, night and time zones | Mỗi giờ Trái Đất quay 15°: đó là lí do có 24 múi giờ. |
| dia | 4 | s1 | trai-dat-quay-mat-troi-mua | Trái Đất quanh Mặt Trời và bốn mùa | The Earth's orbit and the four seasons | Trục nghiêng 23,5° làm ngày dài ngắn khác nhau và tạo ra các mùa. |
| dia | 5 | s2 | kien-tao-mang | Cấu tạo Trái Đất và kiến tạo mảng | Earth's structure and plate tectonics | Vỏ Trái Đất vỡ thành các mảng trôi vài xentimét mỗi năm. |
| dia | 6 | s2 | dong-dat-va-nui-lua | Động đất và núi lửa | Earthquakes and volcanoes | Đo hiệu thời gian giữa sóng P và sóng S để tìm tâm động đất. |
| dia | 7 | s2 | khi-quyen | Khí quyển: nhiệt độ và áp suất theo độ cao | The atmosphere: temperature and pressure with height | Lên cao 1000 m, nhiệt độ giảm khoảng 6 °C và không khí loãng dần. |
| dia | 8 | s2 | khi-hau-va-dai-khi-hau | Khí hậu và các đới khí hậu | Climate and climate zones | Góc chiếu của Mặt Trời quyết định nhiệt đới, ôn đới hay hàn đới. |
| dia | 9 | s2 | vong-tuan-hoan-nuoc | Vòng tuần hoàn nước, sông và đại dương | The water cycle, rivers and oceans | Nước bốc hơi, ngưng tụ, rơi xuống rồi trở về biển: bao lâu một vòng. |
| dia | 10 | s2 | thuy-trieu-va-dong-bien | Thủy triều và dòng biển | Tides and ocean currents | Mặt Trăng và Mặt Trời kéo nước biển lên xuống hai lần mỗi ngày. |
| dia | 11 | s3 | dat-va-sinh-quyen | Đất và các đới sinh thái | Soils and biomes | Nhiệt độ và lượng mưa quyết định rừng, đồng cỏ hay hoang mạc. |
| dia | 12 | s3 | dan-so-va-do-thi | Dân số và đô thị hóa | Population and urbanisation | Tốc độ tăng dân số và thời gian dân số tăng gấp đôi. |
| dia | 13 | s3 | bien-doi-khi-hau | Hiệu ứng nhà kính và tài nguyên | The greenhouse effect and resources | Khí nhà kính giữ Trái Đất ấm; tăng CO₂ làm nhiệt độ tăng bao nhiêu. |
| dia | 14 | s3 | thien-nhien-viet-nam | Thiên nhiên Việt Nam | The natural geography of Vietnam | Vị trí, đồi núi, gió mùa và vì sao nước ta có hai mùa gió. |
| luongtu | 1 | s2 | giao-thoa-anh-sang | Ánh sáng là sóng: giao thoa | Light as a wave: interference | Hai khe hẹp tạo ra vân sáng tối: bằng chứng ánh sáng là sóng. |
| luongtu | 2 | s2 | quang-dien-va-photon | Hiệu ứng quang điện và photon | The photoelectric effect and the photon | Ánh sáng đến theo từng hạt năng lượng E = h·f. |
| luongtu | 3 | s2 | nguyen-tu-bo-quang-pho | Nguyên tử Bo và quang phổ vạch | The Bohr atom and line spectra | Electron chỉ ở các mức năng lượng nhất định nên nguyên tử chỉ phát ra vài màu. |
| luongtu | 4 | s2 | luong-tinh-song-hat | Lưỡng tính sóng – hạt | Wave–particle duality | Electron cũng giao thoa: mỗi hạt mang một bước sóng λ = h/p. |
| luongtu | 5 | s3 | nguyen-ly-bat-dinh | Nguyên lí bất định | The uncertainty principle | Biết vị trí càng chính xác thì càng kém chắc về động lượng. |
| luongtu | 6 | s3 | hat-trong-hop | Hạt trong hộp: năng lượng bị lượng tử hóa | A particle in a box: quantised energy | Bị nhốt lại, hạt chỉ có thể có những mức năng lượng rời rạc. |
| luongtu | 7 | s3 | obitan-va-bang-tuan-hoan | Obitan, số lượng tử và bảng tuần hoàn | Orbitals, quantum numbers and the periodic table | Các số lượng tử sắp electron vào obitan và giải thích độ dài các chu kì. |
| luongtu | 8 | s3 | hieu-ung-duong-ham | Hiệu ứng đường hầm lượng tử | Quantum tunnelling | Hạt có thể xuyên qua hàng rào mà theo cơ học cổ điển nó không vượt nổi. |
| luongtu | 9 | s3 | dai-nang-luong-va-led | Dải năng lượng, bán dẫn và LED | Energy bands, semiconductors and LEDs | Độ rộng vùng cấm quyết định màu ánh sáng của đèn LED. |
| luongtu | 10 | s3 | laze | Laze | Lasers | Phát xạ cảm ứng và sự đảo mức tạo ra chùm sáng đơn sắc, kết hợp. |
| luongtu | 11 | s3 | may-tinh-luong-tu | Bit lượng tử, rối lượng tử và máy tính lượng tử | Qubits, entanglement and quantum computers | Qubit và rối lượng tử là gì, và máy tính lượng tử làm được và không làm được gì. |
### I6. Concepts added (43). Same format as section C (`subject` = `.dia` or `.luongtu`; vi name | en name | stage | prereqs | sources | vi summary; write the English summary yourself)
Helper: `private def dia (lop : Nat) : Source := { subject := .dia, lop }` and `private def ext (subject : Subject) (cite : String) : Source := { subject, lop := 0, ext := some cite }`.
**Địa lý (`.dia`)**
| id | vi / en name | st | prereqs | sources | vi summary |
|---|---|---|---|---|---|
| he-mat-troi | Hệ Mặt Trời / The Solar System | s1 | – | dia 6, dia 10 | Tám hành tinh quay quanh Mặt Trời; chu kì quay tăng theo khoảng cách (T² = a³). |
| toa-do-dia-li | Kinh độ và vĩ độ / Longitude and latitude | s1 | – | dia 6, dia 10 | Vĩ độ đo từ xích đạo, kinh độ đo từ kinh tuyến gốc; hai số xác định một điểm. |
| ti-le-ban-do | Tỉ lệ bản đồ / Map scale | s1 | toa-do-dia-li | dia 6, dia 10 | Tỉ lệ cho biết 1 cm trên bản đồ ứng với bao nhiêu ngoài thực tế. |
| trai-dat-tu-quay | Sự tự quay của Trái Đất / Earth's rotation | s1 | he-mat-troi | dia 6, diaB 10 5 | Trái Đất quay một vòng mỗi ngày, tạo ngày đêm. |
| mui-gio | Múi giờ / Time zones | s1 | trai-dat-tu-quay, toa-do-dia-li | dia 6 | Mỗi 15° kinh độ lệch nhau một giờ; có 24 múi giờ. |
| trai-dat-quanh-mat-troi | Chuyển động quanh Mặt Trời / Earth's orbit | s1 | trai-dat-tu-quay | dia 6, dia 10 | Trái Đất quay quanh Mặt Trời một vòng mất khoảng 365,25 ngày, trục nghiêng không đổi. |
| bon-mua | Các mùa / The seasons | s1 | trai-dat-quanh-mat-troi | dia 6, dia 10 | Trục nghiêng 23,5° làm góc chiếu và độ dài ngày thay đổi trong năm. |
| cau-tao-trai-dat | Cấu tạo bên trong Trái Đất / Earth's interior | s2 | he-mat-troi | dia 6, diaB 10 7 | Vỏ, lớp manti và lõi; vỏ rất mỏng so với bán kính. |
| kien-tao-mang | Thuyết kiến tạo mảng / Plate tectonics | s2 | cau-tao-trai-dat | diaB 10 7 | Thạch quyển chia thành các mảng trôi chậm trên lớp manti. |
| song-dia-chan | Sóng địa chấn và động đất / Seismic waves and earthquakes | s2 | kien-tao-mang, song-co | dia 6, dia 10, ext(Stein & Wysession) | Sóng P đi nhanh hơn sóng S, nên hiệu thời gian cho biết khoảng cách tới tâm. |
| nui-lua | Núi lửa / Volcanoes | s2 | kien-tao-mang | dia 6, dia 10 | Núi lửa nằm chủ yếu dọc ranh giới các mảng. |
| khi-quyen | Khí quyển / The atmosphere | s2 | he-mat-troi | dia 6, dia 10 | Lớp không khí bao quanh Trái Đất, gồm khoảng 78 % nitơ và 21 % oxi. |
| nhiet-do-theo-do-cao | Nhiệt độ và áp suất theo độ cao / Temperature and pressure with height | s2 | khi-quyen, ap-suat | dia 6, dia 10 | Trong tầng đối lưu nhiệt độ giảm khoảng 6 °C mỗi 1000 m. |
| buc-xa-mat-troi | Bức xạ Mặt Trời / Solar radiation | s2 | bon-mua | dia 10, ext(Kopp & Lean) | Lượng nắng nhận được phụ thuộc vĩ độ và mùa. |
| khi-hau | Khí hậu và đới khí hậu / Climate and climate zones | s2 | bon-mua, khi-quyen, buc-xa-mat-troi | dia 6, dia 7, dia 10 | Nhiệt đới, ôn đới, hàn đới do góc chiếu của Mặt Trời. |
| vong-tuan-hoan-nuoc | Vòng tuần hoàn nước / The water cycle | s2 | khi-quyen | dia 6, dia 10 | Nước bốc hơi, ngưng tụ, mưa rồi chảy về biển. |
| dai-duong | Đại dương / Oceans | s2 | vong-tuan-hoan-nuoc | dia 6, dia 10 | Đại dương chiếm khoảng 71 % bề mặt; độ muối trung bình 35 g/kg. |
| thuy-trieu | Thủy triều / Tides | s2 | trai-dat-quanh-mat-troi, luc | dia 10, ext(Pugh & Woodworth) | Lực hút của Mặt Trăng và Mặt Trời làm mực nước lên xuống. |
| dong-bien | Dòng biển / Ocean currents | s2 | dai-duong, khi-quyen | dia 10 | Gió và sự quay của Trái Đất đẩy nước biển thành các dòng lớn. |
| tho-nhuong | Đất / Soils | s3 | khi-hau | dia 10 | Đất hình thành từ đá mẹ, khí hậu và sinh vật. |
| quan-xa-sinh-vat | Các đới sinh thái / Biomes | s3 | khi-hau, tho-nhuong | dia 7, dia 10, ext(Whittaker) | Nhiệt độ và lượng mưa quyết định kiểu thảm thực vật. |
| dan-so | Dân số / Population | s3 | – | dia 7, dia 10, dia 12 | Dân số tăng theo tỉ lệ phần trăm mỗi năm; thời gian tăng gấp đôi = ln2 / r. |
| do-thi-hoa | Đô thị hóa / Urbanisation | s3 | dan-so | dia 7, dia 10 | Tỉ lệ dân sống ở thành thị tăng cùng công nghiệp hóa. |
| hieu-ung-nha-kinh | Hiệu ứng nhà kính / The greenhouse effect | s3 | khi-hau, bao-toan-nang-luong | dia 10, ext(IPCC AR6) | Khí nhà kính giữ nhiệt, làm Trái Đất ấm hơn khoảng 33 °C. |
| tai-nguyen | Tài nguyên và bảo vệ môi trường / Resources and the environment | s3 | hieu-ung-nha-kinh | dia 10, dia 12 | Dùng hợp lí tài nguyên và giảm khí thải. |
| vi-tri-viet-nam | Vị trí và lãnh thổ Việt Nam / Vietnam's position | s3 | toa-do-dia-li, bon-mua | dia 8, dia 12 | Nằm trong vùng nội chí tuyến Bắc bán cầu, gần như cả năm có Mặt Trời cao. |
| khi-hau-gio-mua-vn | Khí hậu gió mùa Việt Nam / Vietnam's monsoon climate | s3 | vi-tri-viet-nam, khi-hau | dia 8, dia 12 | Gió mùa Đông Bắc lạnh khô, gió mùa Tây Nam nóng ẩm. |
`diaB 10 5` = `{ subject := .dia, lop := 10, bai := some 5, baiTitle := some ⟨"Vũ trụ. Hệ Mặt Trời và Trái Đất. Hệ quả của chuyển động tự quay quanh trục của Trái Đất", "The universe, the Solar System and the Earth; effects of the Earth's rotation"⟩ }` and `diaB 10 7` the same with 7 / "Cấu trúc của Trái Đất. Thạch quyển. Thuyết kiến tạo mảng" / "The structure of the Earth; the lithosphere; plate tectonics" (add `diaB` next to `dia`). Citations used by `ext(...)`, one fixed string each:
- Stein & Wysession = "Stein, S. and Wysession, M. (2003). An Introduction to Seismology, Earthquakes, and Earth Structure. Blackwell."
- Kopp & Lean = "Kopp, G. and Lean, J. L. (2011). A new, lower value of total solar irradiance. Geophysical Research Letters 38, L01706."
- Pugh & Woodworth = "Pugh, D. and Woodworth, P. (2014). Sea-Level Science. Cambridge University Press."
- Whittaker = "Whittaker, R. H. (1975). Communities and Ecosystems, 2nd ed. Macmillan."
- IPCC AR6 = "IPCC (2021). Climate Change 2021: The Physical Science Basis. Working Group I contribution to the Sixth Assessment Report. Cambridge University Press."
**Lượng tử (`.luongtu`)**
| id | vi / en name | st | prereqs | sources | vi summary |
|---|---|---|---|---|---|
| giao-thoa-anh-sang | Giao thoa ánh sáng / Interference of light | s2 | song-co | lyB 12 25 | Hai sóng ánh sáng chồng lên nhau tạo vân sáng tối; khoảng vân i = λ·D / a. |
| hieu-ung-quang-dien | Hiệu ứng quang điện / The photoelectric effect | s2 | giao-thoa-anh-sang | lyB 12 30 | Ánh sáng đủ tần số làm bật electron ra khỏi kim loại, dù rất yếu. |
| photon | Photon / The photon | s2 | hieu-ung-quang-dien | lyB 12 30 | Ánh sáng gồm các hạt năng lượng ε = h·f. |
| mau-bo | Mẫu nguyên tử Bo / The Bohr model | s2 | photon, electron-lop | lyB 12 33 | Electron ở các quỹ đạo có năng lượng xác định Eₙ = −13,6 / n² eV. |
| quang-pho-vach | Quang phổ vạch / Line spectra | s2 | mau-bo | lyB 12 26, lyB 12 33 | Nguyên tử phát ra đúng những bước sóng ứng với hiệu hai mức năng lượng. |
| song-hat-de-broglie | Lưỡng tính sóng – hạt / Wave–particle duality | s2 | photon, giao-thoa-anh-sang | ly 12, ext(Feynman) | Hạt vật chất có bước sóng λ = h / p. |
| nguyen-ly-bat-dinh | Nguyên lí bất định / The uncertainty principle | s3 | song-hat-de-broglie | ext(Griffiths) | Δx·Δp ≥ ħ / 2. |
| muc-nang-luong-luong-tu | Mức năng lượng lượng tử hóa / Quantised energy levels | s3 | song-hat-de-broglie | ext(Griffiths) | Hạt bị nhốt chỉ có năng lượng rời rạc Eₙ = n²h² / (8mL²). |
| obitan | Obitan nguyên tử / Atomic orbitals | s3 | muc-nang-luong-luong-tu, mau-bo, bang-tuan-hoan | hoa 10 | Vùng có xác suất tìm thấy electron cao; có dạng s, p, d. |
| cau-hinh-electron | Cấu hình electron / Electron configuration | s3 | obitan | hoa 10 | Electron điền theo mức năng lượng tăng dần, nguyên lí Pau-li và quy tắc Hun. |
| xuyen-ham | Hiệu ứng đường hầm / Quantum tunnelling | s3 | muc-nang-luong-luong-tu | ext(Griffiths) | Xác suất xuyên hàng rào giảm rất nhanh theo bề dày. |
| dai-nang-luong | Dải năng lượng / Energy bands | s3 | muc-nang-luong-luong-tu, chat-ban-dan | lyB 12 31 | Electron trong chất rắn chiếm các dải; vùng cấm quyết định dẫn điện. |
| led | Đèn LED / LEDs | s3 | dai-nang-luong, photon | lyB 12 31, ext(Nobel) | Electron rơi qua vùng cấm phát ra photon có năng lượng bằng độ rộng vùng cấm. |
| laze | Laze / Lasers | s3 | quang-pho-vach | lyB 12 34 | Phát xạ cảm ứng khuếch đại ánh sáng cùng pha, cùng hướng, cùng màu. |
| qubit | Bit lượng tử / The qubit | s3 | nguyen-ly-bat-dinh | ext(Nielsen) | Qubit là chồng chập của 0 và 1; đo cho kết quả 0 hoặc 1 với xác suất. |
| ro-luong-tu | Rối lượng tử và máy tính lượng tử / Entanglement and quantum computing | s3 | qubit | ext(Nielsen), ext(Preskill), ext(Nobel2022) | Hai qubit rối cho tương quan mạnh hơn mọi mô hình cổ điển; máy tính lượng tử chỉ nhanh hơn với một số bài toán. |
`lyB` extra titles: 12 25 = "Giao thoa ánh sáng" / "Interference of light"; 12 30 as in the table of section C (restore the row: "Hiện tượng quang điện. Thuyết lượng tử ánh sáng"); 12 31 = "Hiện tượng quang điện trong" / "The internal photoelectric effect"; 12 33 = "Mẫu nguyên tử Bo" / "The Bohr atom model"; 12 34 = "Sơ lược về laze" / "A brief introduction to lasers"; 12 24 = "Tán sắc ánh sáng" / "Dispersion of light". Citations: Feynman = "Feynman, R. P., Leighton, R. B. and Sands, M. The Feynman Lectures on Physics, Vol. III (Quantum Mechanics), chapters 1 to 3."; Griffiths = "Griffiths, D. J. and Schroeter, D. F. (2018). Introduction to Quantum Mechanics, 3rd ed. Cambridge University Press."; Nielsen = "Nielsen, M. A. and Chuang, I. L. (2010). Quantum Computation and Quantum Information, 10th anniversary ed. Cambridge University Press."; Preskill = "Preskill, J. (2018). Quantum Computing in the NISQ era and beyond. Quantum 2, 79."; Nobel = "The Nobel Prize in Physics 2014, awarded to I. Akasaki, H. Amano and S. Nakamura for efficient blue light-emitting diodes. NobelPrize.org."; Nobel2022 = "The Nobel Prize in Physics 2022, awarded to A. Aspect, J. F. Clauser and A. Zeilinger for experiments with entangled photons. NobelPrize.org." Restore the `lyB 12 30` row in the section C title table (it was replaced above by 12 24; keep **both** 12 24 and 12 30).
### I7. Generated facts: none for the new datasets. Stubs (F6): add 25 more modules: HeMatTroi, BanDoVaToaDo, TraiDatTuQuay, TraiDatQuayMatTroiMua, KienTaoMang, DongDatVaNuiLua, KhiQuyen, KhiHauVaDaiKhiHau, VongTuanHoanNuoc, ThuyTrieuVaDongBien, DatVaSinhQuyen, DanSoVaDoThi, BienDoiKhiHau, ThienNhienVietNam (slugs as in I5), GiaoThoaAnhSang, QuangDienVaPhoton, NguyenTuBoQuangPho, LuongTinhSongHat, NguyenLyBatDinh, HatTrongHop, ObitanVaBangTuanHoan, HieuUngDuongHam, DaiNangLuongVaLed, Laze, MayTinhLuongTu.
### I8. Extra shared sim: none (astro.js is built by SOW 11).
### I9. Acceptance additions
`lake exe export` reports `plan` 71 and concepts 29 + 71 + 43 = 143: print them with `node -e` from `build/knowledge.json`. Three negative tests as in section H, plus: set one `places` latitude to 95 degrees (must fail), and give a fact a `Source` with `lop := 0` and no `ext` (must fail).
### I10. Lesson to concepts map (binding: each lesson SOW and each stub's later `concepts` list equals this; `releaseErrors` needs every concept taught once)
Lý: do-luong-va-don-vi [do-luong]; ap-suat-va-luc-day [ap-suat, luc-day-acsimet]; nhiet-va-nhiet-do [nhiet-do, nhiet-luong]; mach-dien-noi-tiep-song-song [mach-noi-tiep-song-song, dinh-luat-jun]; thau-kinh-va-mat [thau-kinh, mat-va-kinh]; song-va-am-thanh [song-co, am-thanh]; chat-khi-va-nhiet-dong-luc [chat-khi-ly-tuong, nguyen-ly-nhiet-dong-luc]; song-dien-tu-va-quang-pho [song-dien-tu, quang-pho]; hat-nhan-va-phong-xa [hat-nhan, phong-xa, nang-luong-hat-nhan].
Hóa: phan-ung-hoa-hoc [chat-va-hon-hop, phan-ung-hoa-hoc]; mol-va-tinh-toan-hoa-hoc [mol, tinh-theo-pthh]; oxi-khong-khi-su-chay [oxi-va-oxit, su-chay]; nuoc-va-dung-dich [nuoc, dung-dich]; hidrocacbon-va-nhien-lieu [hop-chat-huu-co, hidrocacbon, nhien-lieu]; toc-do-phan-ung-va-can-bang [toc-do-phan-ung, can-bang-hoa-hoc]; oxi-hoa-khu-va-pin-dien [oxi-hoa-khu, pin-dien-hoa, dien-phan]; ancol-axit-este [ancol, axit-cacboxylic, este-lipit]; polime-va-vat-lieu [polime, vat-lieu-polime].
Sinh: phan-tu-cua-su-song [nguyen-to-co-the, phan-tu-sinh-hoc]; van-chuyen-qua-mang [mang-te-bao, khuech-tan-tham-thau]; enzim-va-atp [enzim, atp]; quang-hop [quang-hop, yeu-to-quang-hop]; ho-hap-te-bao [ho-hap-te-bao, len-men]; phan-bao [nhiem-sac-the, phan-bao]; gen-protein-va-dot-bien [ma-di-truyen, phien-ma-dich-ma, dot-bien-gen]; thuc-vat-nuoc-va-khoang [re-hut-nuoc, thoat-hoi-nuoc]; tieu-hoa-va-dinh-duong [he-tieu-hoa, dinh-duong]; tuan-hoan-va-ho-hap [tuan-hoan-mau, ho-hap-nguoi]; than-kinh-va-giac-quan [no-ron, he-than-kinh]; vi-sinh-vat-va-mien-dich [vi-khuan, virus, mien-dich]; tien-hoa [chon-loc-tu-nhien, di-truyen-quan-the, bang-chung-tien-hoa]; he-sinh-thai [he-sinh-thai, nang-luong-sinh-thai, quan-the-sinh-vat].
Địa: he-mat-troi [he-mat-troi]; ban-do-va-toa-do [toa-do-dia-li, ti-le-ban-do]; trai-dat-tu-quay [trai-dat-tu-quay, mui-gio]; trai-dat-quay-mat-troi-mua [trai-dat-quanh-mat-troi, bon-mua]; kien-tao-mang [cau-tao-trai-dat, kien-tao-mang]; dong-dat-va-nui-lua [song-dia-chan, nui-lua]; khi-quyen [khi-quyen, nhiet-do-theo-do-cao]; khi-hau-va-dai-khi-hau [buc-xa-mat-troi, khi-hau]; vong-tuan-hoan-nuoc [vong-tuan-hoan-nuoc, dai-duong]; thuy-trieu-va-dong-bien [thuy-trieu, dong-bien]; dat-va-sinh-quyen [tho-nhuong, quan-xa-sinh-vat]; dan-so-va-do-thi [dan-so, do-thi-hoa]; bien-doi-khi-hau [hieu-ung-nha-kinh, tai-nguyen]; thien-nhien-viet-nam [vi-tri-viet-nam, khi-hau-gio-mua-vn].
Lượng tử: giao-thoa-anh-sang [giao-thoa-anh-sang]; quang-dien-va-photon [hieu-ung-quang-dien, photon]; nguyen-tu-bo-quang-pho [mau-bo, quang-pho-vach]; luong-tinh-song-hat [song-hat-de-broglie]; nguyen-ly-bat-dinh [nguyen-ly-bat-dinh]; hat-trong-hop [muc-nang-luong-luong-tu]; obitan-va-bang-tuan-hoan [obitan, cau-hinh-electron]; hieu-ung-duong-ham [xuyen-ham]; dai-nang-luong-va-led [dai-nang-luong, led]; laze [laze]; may-tinh-luong-tu [qubit, ro-luong-tu].
Counts check: Lý 17+1(do-luong)... run `node -e` to confirm total concepts 29 + 71 + 43 = 143 (Lý 18 new, Hóa 21, Sinh 32 per section C, Địa 27, Lượng tử 16).

## J. Override from Opus (binding, supersedes H and plan-r3 step 5 where they differ)
The site ships after **every** wave. Therefore `lake exe export --release` MUST PASS with stubs present:
- Stubs are excluded from the export JSON entirely. That means no page, no course listing and no curriculum row, and every link to a stub lesson is a build error, as already planned.
- Release-only rules (for example "every concept taught once", "every planned lesson written") apply only to written lessons and their concepts. A concept whose lesson is still a stub is not an error.
- Keep one explicit gate, `lake exe export --release --complete` (or an equivalent flag), that enforces the full 71-lesson rules. It is expected to fail until wave 5, and plan-r3 step 5 uses it.
- After this SOW, these must all be green with 14 lessons:
  - `lake build && lake exe export --release && node scripts/render.mjs && npm test && node scripts/check.mjs`
  - check.mjs must still report 36 pages.
