import Knowledge.Basic
namespace Knowledge.Data.AdnDiTruyen
open Knowledge

/-- Facts of lesson `adn-di-truyen`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "adn-xoan-kep", concept := "adn",
    statement := ⟨"ADN có cấu trúc xoắn kép gồm hai mạch chạy ngược chiều nhau; cấu trúc này được Oát-xơn và Crích mô tả năm 1953.",
                  "DNA is a double helix of two antiparallel strands; Watson and Crick described its structure in 1953."⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "adn-nuclêôtit", concept := "adn",
    statement := ⟨"ADN được xây từ bốn loại nuclêôtit, kí hiệu A, T, G, X (X là xitôzin).",
                  "DNA is built from four kinds of nucleotides, A, T, G and C (C is cytosine; Vietnamese books write X)."⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "adn-bo-sung", concept := "adn",
    statement := ⟨"Hai mạch ghép đôi theo nguyên tắc bổ sung: A với T (2 liên kết hiđro), G với X (3 liên kết hiđro).",
                  "The two strands pair by complementarity: A with T (2 hydrogen bonds), G with C (3 hydrogen bonds)."⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "adn-nhan-doi", concept := "adn",
    statement := ⟨"Khi nhân đôi, hai mạch tách ra và mỗi mạch làm khuôn để ghép mạch mới theo nguyên tắc bổ sung. Kết quả là hai ADN giống hệt ADN mẹ, mỗi ADN giữ lại một mạch cũ.",
                  "When DNA copies itself, the strands separate and each serves as a template for a new partner strand. The result is two identical DNAs, each keeping one old strand."⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "adn-gen", concept := "adn",
    statement := ⟨"Gen là một đoạn ADN mang thông tin mã hóa một chuỗi pôlipeptit hoặc một phân tử ARN.",
                  "A gene is a stretch of DNA that encodes a polypeptide chain or an RNA molecule."⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "adn-nst", concept := "adn",
    statement := ⟨"ADN cuộn gói cùng prôtêin thành nhiễm sắc thể (NST) trong nhân; tế bào lưỡng bội của người có 46 NST (23 cặp).",
                  "DNA is wound with proteins into chromosomes inside the nucleus; a typical human body cell (diploid) has 46 chromosomes (23 pairs)."⟩,
    quantity := some ⟨46, 0, ""⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "mdl-lai", concept := "di-truyen-mendel",
    statement := ⟨"Menđen lai các giống đậu Hà Lan thuần chủng khác nhau về một cặp tính trạng tương phản: đời con F₁ đều mang tính trạng trội; khi F₁ tự thụ phấn, đời F₂ có tỉ lệ xấp xỉ 3 trội : 1 lặn.",
                  "Mendel crossed true-breeding pea varieties that differ in one contrasting trait: all F₁ offspring show the dominant trait, and when F₁ self-pollinates, F₂ shows roughly 3 dominant : 1 recessive."⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "mdl-gen", concept := "di-truyen-mendel",
    statement := ⟨"Trong ví dụ này, một gen có hai alen A và a quy định tính trạng. Alen A trội hoàn toàn so với alen a, nên AA và Aa biểu hiện tính trạng trội, còn aa biểu hiện tính trạng lặn.",
                  "In this example, one gene with two alleles, A and a, controls the trait. A is completely dominant over a, so AA and Aa show the dominant phenotype, while aa shows the recessive phenotype."⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "mdl-aa-aa", concept := "di-truyen-mendel",
    statement := ⟨"Phép lai Aa × Aa cho đời con 1 AA : 2 Aa : 1 aa, tức 3 trội : 1 lặn.",
                  "The cross Aa × Aa gives 1 AA : 2 Aa : 1 aa, which is 3 dominant : 1 recessive."⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "adn-cap-moi-vong", concept := "adn",
    statement := ⟨"Mỗi vòng xoắn của ADN có 10 cặp nuclêôtit.",
                  "Each turn of the DNA helix has 10 base pairs."⟩,
    quantity := some ⟨10, 0, ""⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "adn-buoc-xoan", concept := "adn",
    statement := ⟨"Mỗi vòng xoắn dài 3,4 nm.",
                  "Each turn of the helix is 3.4 nm long."⟩,
    quantity := some ⟨34, -1, "nm"⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "adn-duong-kinh", concept := "adn",
    statement := ⟨"Đường kính của chuỗi xoắn kép là 2 nm.",
                  "The double helix is 2 nm wide."⟩,
    quantity := some ⟨2, 0, "nm"⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "adn-khoang-cach-cap", concept := "adn",
    statement := ⟨"Hai cặp nuclêôtit kề nhau cách nhau 0,34 nm.",
                  "Neighbouring base pairs are 0.34 nm apart."⟩,
    quantity := some ⟨34, -2, "nm"⟩,
    sources := [{ subject := .sinh, lop := 9 }] }
]

/-- Lesson `adn-di-truyen` (Bài 13, môn Sinh học, giai đoạn 2). -/
def lesson : Option Lesson := some {
  slug := "adn-di-truyen"
  description := ⟨"Di truyền quần thể và cân bằng Hardy–Weinberg. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Population genetics and Hardy–Weinberg equilibrium. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Di truyền quần thể và cân bằng Hardy–Weinberg. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Population genetics and Hardy–Weinberg equilibrium. Examine the model, its assumptions and its limits."⟩
  concepts := ["adn", "di-truyen-mendel"]
  core := [
    ⟨"Với hai alen có tần số p và q=1−p, sự kết hợp giao tử độc lập cho p², 2pq và q². Hệ số 2 đếm hai thứ tự tạo kiểu dị hợp.", "For two alleles of frequencies p and q=1−p, independent gamete pairing gives p², 2pq and q². The factor 2 counts two orders producing a heterozygote."⟩,
    ⟨"Với p=0,7, tần số dị hợp là 0,42. Trong 1000 hợp tử số dị hợp kỳ vọng là 420, không phải một giá trị chắc chắn.", "With p=0.7 the heterozygote frequency is 0.42. Among 1,000 zygotes the expected count is 420, not a guaranteed outcome."⟩,
    ⟨"Đạo hàm của 2p(1−p) bằng 2−4p nên cực đại tại p=0,5. Giao phối không ngẫu nhiên có thể làm lệch tỉ lệ.", "The derivative of 2p(1−p) is 2−4p, so the maximum occurs at p=0.5. Nonrandom mating can change the proportions."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Ở cân bằng, nếu tần số aa là 0,09 thì tần số Aa bằng bao nhiêu?", "At equilibrium, if aa has frequency 0.09, what is the frequency of Aa?"⟩, ⟨"q = √0.09 = 0.3 → 2pq = 2 × 0.7 × 0.3 = 0.42", "q = √0.09 = 0.3 → 2pq = 2 × 0.7 × 0.3 = 0.42"⟩] }]
  confusions := [⟨"Đạo hàm của 2p(1−p) bằng 2−4p nên cực đại tại p=0,5. Giao phối không ngẫu nhiên có thể làm lệch tỉ lệ.", "The derivative of 2p(1−p) is 2−4p, so the maximum occurs at p=0.5. Nonrandom mating can change the proportions."⟩]
  selfCheck := [
    { q := ⟨"Tần số dị hợp lớn nhất tại đâu?", "Where is heterozygosity maximal?"⟩, a := ⟨"Đạo hàm của 2p(1−p) bằng 2−4p nên cực đại tại p=0,5. Giao phối không ngẫu nhiên có thể làm lệch tỉ lệ.", "The derivative of 2p(1−p) is 2−4p, so the maximum occurs at p=0.5. Nonrandom mating can change the proportions."⟩ },
    { q := ⟨"Ở cân bằng, nếu tần số aa là 0,09 thì tần số Aa bằng bao nhiêu?", "At equilibrium, if aa has frequency 0.09, what is the frequency of Aa?"⟩, a := ⟨"q = √0.09 = 0.3 → 2pq = 2 × 0.7 × 0.3 = 0.42", "q = √0.09 = 0.3 → 2pq = 2 × 0.7 × 0.3 = 0.42"⟩ }]
  scene := {
    alt := ⟨"Chuỗi xoắn kép ADN; hai mạch tách ra và mỗi mạch được ghép mạch mới theo cặp A–T, G–X.",
           "A DNA double helix; the strands unzip and each gets a new partner by the A–T and G–C pairing."⟩
    altLong := ⟨"Chuỗi xoắn kép quay chậm, các cặp bazơ nối hai mạch. Thanh trượt tách hai mạch từ trên xuống. Các bazơ mờ là mạch mới được ghép theo nguyên tắc bổ sung. Nút chọn hiện cả khung xương hoặc chỉ các bazơ.",
               "A double helix turns slowly, with base pairs joining its two strands. The slider unzips the strands from the top down. Faint bases are the new partner strands made by complementary pairing. The buttons show either the whole backbone or only the bases."⟩
    caption := ⟨"Hình vẽ theo đúng tỉ lệ của ADN dạng B: 10 cặp bazơ mỗi vòng xoắn, bước xoắn 3,4 nm, đường kính 2 nm (hai rãnh được vẽ bằng nhau cho đơn giản; trình tự bazơ chỉ là ví dụ). Kéo thanh trượt để tách hai mạch và xem mạch mới được ghép thế nào.",
               "The helix is drawn to the proportions of B-DNA: 10 base pairs per turn, a 3.4 nm pitch and a 2 nm width (the two grooves are drawn equal to keep it simple; the base sequence is only an example). Move the slider to unzip the strands and see how the new partners are added."⟩
    data := []
    facts := ["adn-cap-moi-vong", "adn-buoc-xoan", "adn-duong-kinh", "adn-khoang-cach-cap"]
    labels := [
      { key := "unzip-label", text := ⟨"Tách hai mạch (nhân đôi ADN)", "Unzip the strands (DNA copying)"⟩ },
      { key := "view-label", text := ⟨"Hiển thị", "Show"⟩ },
      { key := "view-all", text := ⟨"Cả khung xương", "Backbone and bases"⟩ },
      { key := "view-pairs", text := ⟨"Chỉ các bazơ", "Bases only"⟩ },
      { key := "ro-pairs", text := ⟨"Cặp bazơ đã tách", "Base pairs separated"⟩ },
      { key := "ro-rule", text := ⟨"Quy tắc ghép cặp", "Pairing rule"⟩ },
      { key := "fmt-pairs", text := ⟨"{n} / 20", "{n} / 20"⟩ },
      { key := "rule-text", text := ⟨"A ghép T, G ghép X (C)", "A pairs with T, G pairs with C"⟩ },
      { key := "base-c", text := ⟨"X", "C"⟩ },
      { key := "lbl-strand", text := ⟨"mạch ADN", "DNA strand"⟩ },
      { key := "lbl-pair", text := ⟨"cặp bazơ A–T", "A–T base pair"⟩ },
      { key := "ro-hbonds", text := ⟨"Liên kết hiđro còn nối", "Hydrogen bonds still joining"⟩ },
      { key := "fmt-hb", text := ⟨"{n}", "{n}"⟩ },
      { key := "ro-turn", text := ⟨"Một vòng xoắn", "One turn"⟩ },
      { key := "fmt-turn", text := ⟨"{n} cặp bazơ, dài {l} nm", "{n} base pairs, {l} nm long"⟩ },
      { key := "lbl-hbond", text := ⟨"liên kết hiđro: A–T có 2, G–X có 3", "hydrogen bonds: A–T has 2, G–C has 3"⟩ }
    ]
  }
}

end Knowledge.Data.AdnDiTruyen
