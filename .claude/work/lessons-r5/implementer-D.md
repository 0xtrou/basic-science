# Lesson sheet D (wave 1)

Follow `brief.md`. In your practice and image file names, <letter> is D.

## nhom-mau-va-di-truyen-lien-ket-gioi-tinh

- Titles: Nhóm máu và di truyền liên kết giới tính / Blood groups and sex-linked inheritance. File `Knowledge/Data/Lessons/NhomMauVaDiTruyenLienKetGioiTinh.lean`. Concept `di-truyen-nguoi`.
- Labels: `first` Nam mù màu (%) / Colour-blind men (%) · `result` Nữ mù màu (%) / Colour-blind women (%). Slider 0 to 20. Example: 8 gives 0.64.
- Model: one X-linked recessive allele of frequency q in a large, randomly mating population: men affected q, women affected q², so women % = p²/100. Real red-green colour blindness involves two genes, so the true figure for women is somewhat lower.
- Cover: use i for the recessive allele (Iᴬi × Iᴮi); carrier mothers; why blood matching matters (antibodies), but no transfusion advice; haemophilia as another X-linked trait; blood type cannot prove parenthood, only sometimes exclude it; use respectful language.
- Often misremembered: con trai mù màu do nhận gen từ bố; bố mẹ A và B không thể có con O; nhóm máu quyết định tính cách.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `nm-abo` | Nhóm máu ABO do ba alen Iᴬ, Iᴮ đồng trội và i lặn | none | sinh 12 |
| `nm-o` | Bố mẹ IᴬI⁰ và IᴮI⁰ có thể sinh con nhóm O với xác suất 25 % | `⟨25, 0, "%"⟩` | sinh 12 |
| `nm-xy` | Nam XY nhận nhiễm sắc thể X từ mẹ và Y từ bố | none | sinh 9 |
| `nm-mu-mau` | Khoảng 8 % nam giới gốc Âu mù màu đỏ–lục | `⟨8, 0, "%"⟩` | ext:Neitz, J. and Neitz, M. (2011). The genetics of normal and defective color vision. Vision Research 51, 633-651. |
| `nm-nu` | Nếu chỉ một gen, tần số ở nữ là bình phương tần số ở nam: 0.64 % | `⟨64, -2, "%"⟩` | sinh 12 |

## cay-lon-len-ra-hoa

- Titles: Cây lớn lên, ra hoa và kết quả / How plants grow, flower and fruit. File `Knowledge/Data/Lessons/CayLonLenRaHoa.lean`. Concept `sinh-truong-thuc-vat`.
- Labels: `first` T (°C) / T (°C) · `result` Số ngày tới khi chín / Days to maturity. Slider 15 to 30. Example: 20 gives 100.
- Model: thermal time: an illustrative crop needs 1000 °C·day above a base of 10 °C at constant mean temperature T: days = 1000/(T − 10). Holds only in the middle range; heat above the optimum slows real plants.
- Cover: meristems: plants grow at tips; growth rings; ripening bananas in a bag traps ethylene; chrysanthemum growers use lamps at night to delay flowering; bees and wind as pollinators.
- Often misremembered: phía được chiếu sáng của thân mọc nhanh hơn; hạt và quả là một; quả chín chỉ do nắng.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `cl-auxin` | Auxin dồn về phía tối của thân làm tế bào phía đó dài ra nhanh hơn, nên thân cong về phía sáng | none | sinh 11 |
| `cl-tich-nhiet` | Với tổng nhiệt hữu hiệu 1000 °C·ngày và ngưỡng 10 °C, ở 20 °C cây cần 100 ngày (số minh họa) | `⟨100, 0, "d"⟩` | ext:McMaster, G. S. and Wilhelm, W. W. (1997). Growing degree-days: one equation, two interpretations. Agricultural and Forest Meteorology 87, 291-300. |
| `cl-quang-chu-ki` | Nhiều cây ra hoa theo độ dài đêm (quang chu kì) | none | sinh 11 |
| `cl-etilen` | Etilen thúc quả chín | none | sinh 11 |
| `cl-thu-phan` | Sau thụ phấn và thụ tinh, noãn thành hạt, bầu nhụy thành quả | none | sinh 6 |

## than-va-can-bang-nuoc

- Titles: Thận và cân bằng nước / The kidneys and water balance. File `Knowledge/Data/Lessons/ThanVaCanBangNuoc.lean`. Concept `bai-tiet`.
- Labels: `first` GFR (mL/phút) / GFR (mL/min) · `result` Dịch lọc (L/ngày) / Filtrate (L/day). Slider 0 to 150. Example: 125 gives 180.
- Model: constant filtration rate for 24 hours: V = GFR·1440/1000 = 1.44·GFR.
- Cover: the whole plasma (about 3 L) passes the filter about 60 times a day; glucose is normally fully reabsorbed; thirst and urine colour as signals; GFR drops in kidney disease, explained neutrally; dialysis idea; no advice on daily litres.
- Often misremembered: uống càng nhiều nước càng thải độc (thận khỏe tự điều chỉnh; uống quá nhiều quá nhanh còn làm loãng natri máu); nước tiểu là phần máu bị bỏ đi; thận chỉ lọc chứ không lấy lại.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `th-gfr` | Hai thận người lớn lọc khoảng 125 mL mỗi phút | `⟨125, 0, "mL/min"⟩` | sinh 8 |
| `th-180` | Mỗi ngày khoảng 180 L dịch lọc được tạo ra | `⟨180, 0, "L"⟩` | sinh 8 |
| `th-nuoc-tieu` | Chỉ khoảng 1.5 L trở thành nước tiểu, trên 99 % được tái hấp thu | `⟨15, -1, "L"⟩` | sinh 8 |
| `th-nephron` | Mỗi thận có khoảng một triệu nephron (đơn vị chức năng) | `⟨1, 6, ""⟩` | sinh 8 |
| `th-adh` | Hoocmôn ADH làm thận giữ nước nhiều hơn khi cơ thể thiếu nước | none | sinh 11 |

## hoocmon-va-duong-huyet

- Titles: Hoocmôn và đường huyết / Hormones and blood sugar. File `Knowledge/Data/Lessons/HoocmonVaDuongHuyet.lean`. Concept `hoocmon`.
- Labels: `first` Đường huyết (mmol/L) / Blood glucose (mmol/L) · `result` Đường trong máu (g) / Sugar in the blood (g). Slider 2 to 20. Example: 5 gives 4.5.
- Model: 5 L of blood treated as evenly mixed, glucose M = 180 g/mol: m = c·5·180/1000 = 0.9c.
- Cover: negative feedback like a thermostat, on both sides; type 1 (immune system destroys insulin-making cells) vs type 2 (cells respond poorly); a meal with 60 g carbohydrate passes through the blood gradually; adrenaline and thyroid hormone in one sentence each; no treatment advice, suggest seeing a doctor for concerns.
- Often misremembered: tiểu đường chỉ do ăn nhiều đường; insulin tiêu hủy đường (nó giúp tế bào nhận đường); hoocmôn chỉ liên quan tới giới tính.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `hm-dinh-nghia` | Hoocmôn là chất truyền tin do tuyến nội tiết tiết vào máu, tác động lên tế bào có thụ thể phù hợp | none | sinh 8 |
| `hm-insulin` | Insulin làm giảm đường huyết, glucagon làm tăng; cả hai do tụy tiết ra | none | sinh 8 |
| `hm-lucdoi` | Đường huyết lúc đói của người khỏe thường khoảng 3.9 đến 5.6 mmol/L | none | ext:World Health Organization, Global Health Observatory. Mean fasting blood glucose, indicator metadata. |
| `hm-vi-du` | Với 5 mmol/L và 5 L máu, lượng đường trong máu khoảng 4.5 g | `⟨45, -1, "g"⟩` | sinh 8 |

## sinh-san-nguoi

- Titles: Sinh sản và phát triển ở người / Human reproduction and development. File `Knowledge/Data/Lessons/SinhSanNguoi.lean`. Concept `sinh-san-nguoi`.
- Labels: `first` n / n · `result` Khả năng cộng dồn (%) / Cumulative chance (%). Slider 0 to 24. Example: 12 gives 93.12805.
- Model: n menstrual cycles with an assumed, constant and independent 20 % chance each: P = 100(1 − 0.8ⁿ). The 20 % is illustrative; the real chance varies with age and health and differs between couples.
- Cover: clinical, neutral, adult tone; hormones of the cycle (FSH, LH, estrogen, progesterone) in plain words; placenta exchanges gas and food, the two bloods do not normally mix; identical and fraternal twins; 12 cycles is not 240 %; contraception named as a topic for a health professional.
- Often misremembered: trứng luôn rụng vào ngày 14; mỗi chu kì 20 % thì 5 chu kì chắc chắn 100 % (thật ra 67.2 %); máu mẹ chảy thẳng vào con.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `ss-thu-tinh` | Thụ tinh thường xảy ra ở ống dẫn trứng: một tinh trùng (23 nhiễm sắc thể) kết hợp với trứng (23) thành hợp tử 46 | `⟨46, 0, ""⟩` | sinh 8 |
| `ss-lam-to` | Phôi làm tổ ở tử cung khoảng 6 đến 10 ngày sau thụ tinh | none | ext:Wilcox, A. J., Baird, D. D. and Weinberg, C. R. (1999). Time of implantation of the conceptus and loss of pregnancy. New England Journal of Medicine 340, 1796-1799. |
| `ss-38-tuan` | Thai phát triển khoảng 38 tuần kể từ thụ tinh, tức 40 tuần từ kì kinh cuối | `⟨38, 0, "week"⟩` | sinh 8 |
| `ss-cua-so` | Ngày rụng trứng dao động nhiều giữa các chu kì, không phải lúc nào cũng ngày 14 | none | ext:Wilcox, A. J., Dunson, D. and Baird, D. D. (2000). The timing of the fertile window in the menstrual cycle. BMJ 321, 1259-1262. |

## co-xuong-va-van-dong

- Titles: Cơ, xương và vận động / Muscles, bones and movement. File `Knowledge/Data/Lessons/CoXuongVaVanDong.lean`. Concept `co-xuong`.
- Labels: `first` m (kg) / m (kg) · `result` F (N) / F (N). Slider 0 to 20. Example: 5 gives 428.75.
- Model: forearm horizontal and still, load 35 cm and tendon 4 cm from the elbow, tendon pulling straight up, weight of the forearm left out: F = m·9.8·35/4 = 85.75m.
- Cover: trade force for speed: the hand moves 8.75 times as far as the tendon; bone is living tissue that thickens under load and thins without it; delayed soreness comes from microscopic damage and inflammation; joints and cartilage.
- Often misremembered: đau cơ hôm sau do axit lactic đọng lại; cơ có thể đẩy; xương là vật chết.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `cx-206` | Bộ xương người lớn có khoảng 206 xương | `⟨206, 0, ""⟩` | sinh 8 |
| `cx-truot` | Cơ co khi các sợi actin trượt vào giữa các sợi miôzin, dùng ATP và ion Ca²⁺ | none | sinh 11 |
| `cx-cap-doi` | Cơ chỉ kéo, không đẩy, nên hoạt động theo cặp đối kháng như cơ hai đầu và cơ ba đầu | none | sinh 8 |
| `cx-vi-du` | Giữ vật 5 kg với tay đòn 35 cm và 4 cm cần lực cơ khoảng 429 N | `⟨429, 0, "N"⟩` | sinh 8 |
| `cx-lactic` | Lactat trong máu trở về mức nghỉ khoảng một giờ sau khi tập, nên không gây đau cơ ngày hôm sau | none | ext:Schwane, J. A., Watrous, B. G., Johnson, S. R. and Armstrong, R. B. (1983). Is lactic acid related to delayed-onset muscle soreness? The Physician and Sportsmedicine 11(3), 124-131. |
