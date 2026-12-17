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
  lead := ⟨"Ở tần số alen nào tỉ lệ dị hợp cực đại và cực đại bằng bao nhiêu?", "Which allele frequency maximizes heterozygosity and what is the maximum?"⟩
  concepts := ["adn", "di-truyen-mendel"]
  core := [
    ⟨"Với hai alen trên nhiễm sắc thể thường, giả sử hai nguồn giao tử có cùng tần số alen và kết hợp ngẫu nhiên. Nhân xác suất của hai giao tử để tính tần số kiểu gen hợp tử.", "For two autosomal alleles assume equal allele frequencies in both gamete pools and random union. Multiply gamete probabilities to obtain zygote genotype frequencies."⟩,
    ⟨"$p+q=1,\\quad(p+q)^2=p^2+2pq+q^2$", "$p+q=1,\\quad(p+q)^2=p^2+2pq+q^2$"⟩,
    ⟨"$H=2p(1-p),\\quad H'=2-4p$", "$H=2p(1-p),\\quad H'=2-4p$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Xác suất độc lập và alen", "**Prerequisites** · Independent probabilities and alleles"⟩, ⟨"Từ tần số alen, ghép giao tử ngẫu nhiên cho phân bố kiểu gen kỳ vọng của hợp tử.", "Given allele frequencies, random gamete pairing predicts zygote genotype frequencies."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$p,q$ là tần số hai alen. $H$ là tần số dị hợp tử kỳ vọng.", "$p,q$ denotes allele frequencies. $H$ denotes expected heterozygosity."⟩,
      ⟨"$P(Aa)=pq+qp=2pq$", "$P(Aa)=pq+qp=2pq$"⟩,
      ⟨"Có hai thứ tự tạo kiểu dị hợp. Duy trì tần số alen qua các thế hệ còn đòi hỏi không có chọn lọc, di nhập gen, đột biến hay trôi dạt đáng kể.", "Two gamete orders produce heterozygotes. Stable allele frequencies across generations additionally require negligible selection, gene flow, mutation and drift."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$q^2=0.09$", "$q^2=0.09$"⟩,
      ⟨"$q=0.3,\\quad H=2(0.7)(0.3)=0.42$", "$q=0.3,\\quad H=2(0.7)(0.3)=0.42$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Trong đàn mèo có hai alen màu lông giả định, nếu mỗi alen chiếm một nửa và giao phối ngẫu nhiên thì khoảng một nửa mèo con dự kiến mang cả hai alen. Một lứa nhỏ có thể rất khác tỉ lệ này.", "Imagine a cat population with two equally frequent coat alleles at an autosomal locus. Random mating predicts half the kittens will carry both alleles. One small litter may differ considerably."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Hardy giải thích vì sao tính trội không tự làm alen phổ biến hơn.", "Hardy shows why dominance alone need not increase allele frequency."⟩] }]
  confusions := [⟨"Tần số kỳ vọng trong mô hình khác tần số quan sát được trong mẫu hữu hạn.", "Model expectations and finite-sample observations need not coincide."⟩]
  selfCheck := [
    { q := ⟨"Ở tần số alen nào tỉ lệ dị hợp cực đại và cực đại bằng bao nhiêu?", "Which allele frequency maximizes heterozygosity and what is the maximum?"⟩, a := ⟨"$H'=0\\Rightarrow p=1/2,\\quad H_{\\max}=1/2$", "$H'=0\\Rightarrow p=1/2,\\quad H_{\\max}=1/2$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$2p(1-p)=2(0.7)(0.3)=0.42$", "$2p(1-p)=2(0.7)(0.3)=0.42$"⟩ }]
  scene := {
    alt := ⟨"Chuỗi xoắn kép ADN; hai mạch tách ra và mỗi mạch được ghép mạch mới theo cặp A–T, G–X.",
           "A DNA double helix; the strands unzip and each gets a new partner by the A–T and G–C pairing."⟩
    altLong := ⟨"Chuỗi xoắn kép quay chậm, các cặp bazơ nối hai mạch. Thanh trượt tách hai mạch từ trên xuống. Các bazơ mờ là mạch mới được ghép theo nguyên tắc bổ sung. Nút chọn hiện cả khung xương hoặc chỉ các bazơ.",
               "A double helix turns slowly, with base pairs joining its two strands. The slider unzips the strands from the top down. Faint bases are the new partner strands made by complementary pairing. The buttons show either the whole backbone or only the bases."⟩
    caption := ⟨"Quan sát sao chép ADN. Phân biệt sao chép trong tế bào với phân bố alen trong quần thể.", "Observe DNA replication. Distinguish copying inside a cell from allele frequencies in a population."⟩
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
