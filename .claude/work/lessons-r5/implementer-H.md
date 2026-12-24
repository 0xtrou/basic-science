# Lesson sheet H (wave 2)

Follow `brief.md`. In your practice and image file names, <letter> is H.

## dieu-hoa-gen

- Titles: Điều hòa gen và biệt hóa tế bào / Gene regulation and cell specialisation. File `Knowledge/Data/Lessons/DieuHoaGen.lean`. Concept `dieu-hoa-gen`.
- Labels: `first` x (lần ngưỡng) / x (times threshold) · `result` Mức bật (%) / Activity (%). Slider 0 to 5. Example: 2 gives 80.
- Model: illustrative Hill curve with exponent 2 for a gene switched on by an activator, x = concentration divided by the concentration that gives half activity: 100·x²/(1 + x²).
- Cover: x = 1 gives 50 %, x = 0.5 gives 20 %: a small change around the threshold matters most; regulation happens at many steps (packing of DNA, transcription, RNA, protein); exceptions to the same genome: egg and sperm cells carry half, mature human red blood cells have no nucleus, some immune cells rearrange genes; chemical tags on DNA help a liver cell stay a liver cell.
- Often misremembered: tế bào da và tế bào gan mang bộ gen khác nhau; gen đã có là luôn hoạt động; tế bào đã biệt hóa thì không bao giờ đổi được.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `dh-cung-gen` | Hầu hết tế bào của cơ thể có cùng một bộ gen; chúng khác nhau vì bật những gen khác nhau | none | sinh 12 |
| `dh-operon` | Ở vi khuẩn E. coli, prôtêin ức chế khóa operon Lac khi không có lactôzơ; có lactôzơ thì các gen tiêu hóa đường này mới hoạt động | none | sinh 12 |
| `dh-vi-du` | Trong mô hình lũy thừa 2, nồng độ gấp 2 lần ngưỡng cho mức bật 80 % | `⟨80, 0, "%"⟩` | sinh 12 |
| `dh-tai-lap-trinh` | Năm 2006, thêm bốn yếu tố điều hòa đã đưa nguyên bào sợi chuột trở lại trạng thái giống tế bào gốc phôi | `⟨4, 0, ""⟩` | ext:Takahashi, K. and Yamanaka, S. (2006). Induction of pluripotent stem cells from mouse embryonic and adult fibroblast cultures by defined factors. Cell 126(4), 663-676. |

## cong-nghe-gen

- Titles: Công nghệ gen: PCR và CRISPR / Gene technology: PCR and CRISPR. File `Knowledge/Data/Lessons/CongNgheGen.lean`. Concept `cong-nghe-gen`.
- Labels: `first` Hiệu suất (%) / Efficiency (%) · `result` log₁₀(số bản) / log₁₀(copies). Slider 0 to 100. Example: 90 gives 8.3626.
- Model: copies after 30 PCR cycles from one starting molecule, same efficiency E every cycle: N = (1 + E/100)³⁰, shown as log₁₀ N.
- Cover: perfect doubling would give 2³⁰ = 1 073 741 824 copies, 90 % gives about a quarter of that (230 million): small losses compound; real PCR levels off as reagents run out; PCR tests, forensics, ancestry; editing versus transferring genes; off-target cuts and the difference between editing body cells and embryos; DNA eaten in any food is digested.
- Often misremembered: ăn thực phẩm biến đổi gen sẽ đổi gen của mình; hiệu suất 90 % thì số bản chỉ kém 10 %; CRISPR luôn cắt đúng tuyệt đối.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `cg-pcr` | Mỗi chu kì PCR gồm tách mạch ở khoảng 95 °C, gắn mồi, rồi kéo dài ở khoảng 72 °C bằng enzim chịu nhiệt | none | ext:Saiki, R. K. et al. (1988). Primer-directed enzymatic amplification of DNA with a thermostable DNA polymerase. Science 239, 487-491. |
| `cg-30` | Hiệu suất 90 % trong 30 chu kì cho khoảng 230 triệu bản từ một phân tử | `⟨230, 6, "bản"⟩` | ext:Saiki, R. K. et al. (1988). Primer-directed enzymatic amplification of DNA with a thermostable DNA polymerase. Science 239, 487-491. |
| `cg-crispr` | Hệ CRISPR–Cas9 dùng một đoạn ARN dẫn đường để đưa enzim Cas9 tới cắt đúng đoạn ADN bổ sung với nó | none | ext:Jinek, M. et al. (2012). A programmable dual-RNA-guided DNA endonuclease in adaptive bacterial immunity. Science 337, 816-821. |
| `cg-chuyen-gen` | Chuyển gen insulin người vào vi khuẩn E. coli giúp sản xuất insulin | none | sinh 12 |

## ung-thu

- Titles: Ung thư / Cancer. File `Knowledge/Data/Lessons/UngThu.lean`. Concept `ung-thu`.
- Labels: `first` t (tuổi) / t (years) · `result` Tỉ lệ so với tuổi 40 / Rate relative to age 40. Slider 20 to 90. Example: 80 gives 64.
- Model: multistage model of Armitage and Doll (1954): rate proportional to the sixth power of age, compared with age 40: (t/40)⁶. It fits many carcinomas in adults of that era, not every cancer.
- Cover: must state that the power law does not fit every cancer (childhood leukaemia, testicular cancer, and breast cancer around menopause behave differently); at 60 the model gives 11.4 times; oncogene as a stuck accelerator and tumour suppressor as failed brakes; benign versus malignant; known causes: tobacco smoke, ultraviolet light, some viruses such as HPV; most mutations are not inherited; a pointer that any worry about symptoms belongs with a doctor, no treatment advice.
- Often misremembered: ung thư do một đột biến duy nhất gây ra; ung thư lây từ người sang người như cảm cúm; có gen ung thư nghĩa là chắc chắn mắc.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `ut-nhieu-buoc` | Đa số ung thư cần nhiều đột biến tích lũy ở gen thúc đẩy phân bào và gen ức chế khối u | none | sinh 12 |
| `ut-luy-thua` | Armitage và Doll nhận thấy tỉ lệ tử vong của nhiều loại ung thư tăng gần theo lũy thừa 6 của tuổi | `⟨6, 0, ""⟩` | ext:Armitage, P. and Doll, R. (1954). The age distribution of cancer and a multi-stage theory of carcinogenesis. British Journal of Cancer 8(1), 1-12. |
| `ut-64` | Theo mô hình đó, tỉ lệ ở tuổi 80 gấp 64 lần tuổi 40 | `⟨64, 0, ""⟩` | ext:Armitage, P. and Doll, R. (1954). The age distribution of cancer and a multi-stage theory of carcinogenesis. British Journal of Cancer 8(1), 1-12. |
| `ut-di-can` | Tế bào khối u ác tính xâm lấn mô lân cận và theo máu, bạch huyết tạo khối u ở nơi khác (di căn) | none | sinh 12 |

## cay-phat-sinh-su-song

- Titles: Phân loại và cây phát sinh sự sống / Classification and the tree of life. File `Knowledge/Data/Lessons/CayPhatSinhSuSong.lean`. Concept `phan-loai`.
- Labels: `first` d (%) / d (%) · `result` T (triệu năm) / T (million years). Slider 0 to 10. Example: 2 gives 1.
- Model: molecular clock for mitochondrial DNA: two lineages drift apart by about 2 % of sites per million years, so T = d/2; only for recent splits, because later changes start hitting the same sites.
- Cover: how to read a tree: closeness is about the most recent shared branch point, not about how near the tips are drawn; no living species is higher; the clock differs by gene and group, must be calibrated with fossils and is only rough; the 1.23 % for whole genomes must not be put in this mitochondrial formula; fungi are closer to animals than to plants; birds are inside the dinosaur branch.
- Often misremembered: người tiến hóa từ tinh tinh; loài ở đầu cây là tiến hóa cao nhất; đồng hồ phân tử chạy đều ở mọi loài.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `pl-ba-lanh-gioi` | Sinh vật được chia thành ba lãnh giới: vi khuẩn, vi khuẩn cổ và sinh vật nhân thực | `⟨3, 0, ""⟩` | ext:Woese, C. R., Kandler, O. and Wheelis, M. L. (1990). Towards a natural system of organisms. PNAS 87(12), 4576-4579. |
| `pl-ten-kep` | Mỗi loài có tên khoa học gồm hai phần, tên chi và tên loài, như Homo sapiens | none | sinh 10 |
| `pl-dong-ho` | ADN ti thể của động vật linh trưởng thay đổi khoảng 0.02 nuclêôtit trên mỗi vị trí mỗi triệu năm tính cho cặp loài | `⟨2, -2, ""⟩` | ext:Brown, W. M., George, M. and Wilson, A. C. (1979). Rapid evolution of animal mitochondrial DNA. PNAS 76(4), 1967-1971. |
| `pl-chim` | Một khảo sát chim năm 2008 cho tốc độ trung bình khoảng 2.1 % mỗi triệu năm với gen cytochrome b | `⟨21, -1, "%"⟩` | ext:Weir, J. T. and Schluter, D. (2008). Calibrating the avian molecular clock. Molecular Ecology 17(10), 2321-2328. |
| `pl-tinh-tinh` | Bộ gen người và tinh tinh khác nhau khoảng 1.23 % ở những vị trí đơn lẻ so sánh được | `⟨123, -2, "%"⟩` | ext:Chimpanzee Sequencing and Analysis Consortium (2005). Initial sequence of the chimpanzee genome and comparison with the human genome. Nature 437, 69-87. |

## chu-trinh-cacbon-va-nito

- Titles: Chu trình cacbon và nitơ / The carbon and nitrogen cycles. File `Knowledge/Data/Lessons/ChuTrinhCacbonVaNito.lean`. Concept `chu-trinh-sinh-dia-hoa`.
- Labels: `first` m (tỉ tấn C) / m (billion t C) · `result` CO₂ (ppm) / CO₂ (ppm). Slider 0 to 400. Example: 212.4 gives 100.
- Model: rise of atmospheric CO₂ when m billion tonnes of carbon stay in the air, 2.124 billion tonnes of carbon per ppm: m/2.124.
- Cover: only the part that stays in the air counts, so emissions must first be multiplied by the airborne share; 1 kg of carbon is 44/12 ≈ 3.67 kg of CO₂; fast cycle (plants, soil) versus slow cycle (rock, coal, oil); a mature forest stores a lot of carbon but its yearly net uptake is much smaller than its photosynthesis; plants need nitrogen from the soil although air is 78 % nitrogen; energy flows through an ecosystem, matter goes round.
- Often misremembered: cây lớn lên chủ yếu bằng chất lấy từ đất; cây hút thẳng nitơ trong không khí; CO₂ do người và thú thở ra là nguyên nhân làm CO₂ khí quyển tăng.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `ct-ppm` | Cứ khoảng 2.124 tỉ tấn cacbon ở lại khí quyển thì CO₂ tăng 1 ppm | `⟨2124, -3, "tỉ tấn"⟩` | ext:Friedlingstein, P. et al. (2023). Global Carbon Budget 2023. Earth System Science Data 15, 5301-5369. |
| `ct-chia` | Trong giai đoạn 2013–2022, khoảng 47 % lượng CO₂ con người thải ra ở lại khí quyển, phần còn lại do đất liền và đại dương hấp thụ | `⟨47, 0, "%"⟩` | ext:Friedlingstein, P. et al. (2023). Global Carbon Budget 2023. Earth System Science Data 15, 5301-5369. |
| `ct-cacbon` | Cacbon vào sinh vật qua quang hợp, trở lại không khí qua hô hấp, phân giải và đốt cháy | none | sinh 12 |
| `ct-nito` | Vi khuẩn cố định đạm biến N₂ thành amôni, vi khuẩn nitrat hóa tạo nitrat cho cây hút, vi khuẩn phản nitrat hóa trả N₂ về không khí | none | sinh 12 |

## da-dang-sinh-hoc

- Titles: Đa dạng sinh học và bảo tồn / Biodiversity and conservation. File `Knowledge/Data/Lessons/DaDangSinhHoc.lean`. Concept `da-dang-sinh-hoc`.
- Labels: `first` A (% rừng còn lại) / A (% forest left) · `result` S (% số loài) / S (% of species). Slider 0 to 100. Example: 10 gives 56.2341.
- Model: species–area rule S = c·A^z with an illustrative z = 0.25: S = 100·(A/100)^0.25 percent of species expected to remain in the long run.
- Cover: half the forest keeps about 84 % of species in the model, so the last patches matter most; must state that the method is disputed and that z varies with place; extinction debt: populations too small to last; one big reserve versus corridors between small ones; services: pollination, clean water, medicines; saving a species also means keeping enough genetic variety.
- Often misremembered: mất 90 % rừng là mất 90 % số loài; loài còn sót lại là đã an toàn; trồng rừng một loài cây là khôi phục được đa dạng.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `dd-ba-muc` | Đa dạng sinh học gồm đa dạng nguồn gen, đa dạng loài và đa dạng hệ sinh thái | `⟨3, 0, ""⟩` | sinh 9 |
| `dd-loai-dien-tich` | Số loài tăng theo diện tích gần với quy luật S = cAᶻ | none | ext:Arrhenius, O. (1921). Species and area. Journal of Ecology 9(1), 95-99. |
| `dd-10` | Với z = 0.25, còn 10 % diện tích thì còn khoảng 56 % số loài | `⟨56, 0, "%"⟩` | ext:Arrhenius, O. (1921). Species and area. Journal of Ecology 9(1), 95-99. |
| `dd-tranh-luan` | Một nghiên cứu năm 2011 chỉ ra cách suy ngược từ quan hệ loài và diện tích ước lượng quá cao tốc độ tuyệt chủng do mất nơi sống | none | ext:He, F. and Hubbell, S. P. (2011). Species-area relationships always overestimate extinction rates from habitat loss. Nature 473, 368-371. |
| `dd-nguyen-nhan` | Trên đất liền, thay đổi cách sử dụng đất là tác động trực tiếp lớn nhất lên thiên nhiên từ năm 1970 | none | ext:IPBES (2019). Global Assessment Report on Biodiversity and Ecosystem Services. |
