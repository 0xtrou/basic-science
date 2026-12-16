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
  description := ⟨"ADN là phân tử mang thông tin di truyền, xoắn kép. Xem hai mạch tách ra và tự sao chép, cùng quy luật trội lặn.",
                  "DNA is the double-helix molecule that carries heredity. Watch its strands unzip and copy, and meet dominant and recessive genes."⟩
  lead := ⟨"Trong nhân của phần lớn tế bào có các phân tử dài mang thông tin để xây dựng nên bạn. Những phân tử này là ADN.",
           "Inside the nucleus of most cells are long molecules that carry the information used to build you. These molecules are called DNA."⟩
  concepts := ["adn", "di-truyen-mendel"]
  core := [
    ⟨"ADN là hai mạch xoắn kép, xây từ bốn loại nuclêôtit (đơn vị nhỏ) kí hiệu A, T, G, X.",
     "DNA is two strands twisted into a double helix, built from four kinds of nucleotide (small building blocks) called A, T, G and C."⟩,
    ⟨"A ghép với T, G ghép với X: đó là nguyên tắc bổ sung.",
     "A pairs with T and G pairs with C: this is the complementary pairing rule."⟩,
    ⟨"Khi ADN nhân đôi, hai mạch tách ra và mỗi mạch làm khuôn cho một mạch mới, nên hai ADN con giống hệt ADN mẹ.",
     "When DNA copies itself, the strands separate and each one serves as a template for a new partner, so the two copies match the parent."⟩,
    ⟨"Gen là đoạn ADN mang thông tin mã hóa một chuỗi pôlipeptit hoặc một phân tử ARN. ADN cuộn với prôtêin thì thành nhiễm sắc thể.",
     "A gene is a stretch of DNA that encodes a polypeptide chain or an RNA molecule. DNA wound up with proteins forms chromosomes."⟩,
    ⟨"Menđen cho thấy: với tính trạng do một gen quy định, khi alen A trội hoàn toàn so với alen a, phép lai Aa × Aa cho tỉ lệ kiểu hình dự kiến 3 trội : 1 lặn.",
     "Mendel showed that, for a single-gene trait where allele A is completely dominant over allele a, the cross Aa × Aa gives an expected ratio of 3 dominant : 1 recessive."⟩
  ]
  sections := [
    { heading := ⟨"ADN là gì?", "What is DNA?"⟩
      paras := [
        ⟨"ADN có cấu trúc **xoắn kép**: hai mạch chạy ngược chiều nhau và xoắn quanh nhau. Cấu trúc này được Oát-xơn (Watson) và Crích (Crick) mô tả năm 1953.",
         "DNA has a **double helix** shape: two strands run in opposite directions (antiparallel) and twist around each other. Watson and Crick described this structure in 1953."⟩,
        ⟨"Mỗi mạch được xây từ bốn loại **nuclêôtit** (đơn vị nhỏ), kí hiệu A, T, G và X (X là xitôzin).",
         "Each strand is built from four kinds of **nucleotide** (small building blocks), written A, T, G and C (C is cytosine)."⟩,
        ⟨"Hai mạch ghép đôi theo **nguyên tắc bổ sung**: A với T (2 liên kết hiđro), G với X (3 liên kết hiđro).",
         "The two strands pair by **complementarity**: A with T (2 hydrogen bonds), G with C (3 hydrogen bonds)."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"ADN tự sao chép", "DNA copies itself"⟩
      paras := [
        ⟨"Khi ADN **nhân đôi**, hai mạch tách ra và mỗi mạch làm khuôn để ghép một mạch mới theo nguyên tắc bổ sung. Kết quả là hai ADN giống hệt ADN mẹ, mỗi ADN giữ lại một mạch cũ.",
         "When DNA **copies itself**, its two strands separate and each serves as a template for a new partner strand. The result is two DNAs identical to the parent, each keeping one old strand."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Gen, ADN và nhiễm sắc thể", "Genes, DNA and chromosomes"⟩
      paras := [
        ⟨"**Gen** là một đoạn ADN mang thông tin mã hóa một chuỗi pôlipeptit hoặc một phân tử ARN.",
         "A **gene** is a stretch of DNA that encodes a polypeptide chain or an RNA molecule."⟩,
        ⟨"ADN cuộn gói cùng prôtêin thành **nhiễm sắc thể** (NST) trong nhân. Tế bào lưỡng bội (thường gặp trong cơ thể) của người có {q:adn-nst} NST, tức 23 cặp. Giao tử như trứng và tinh trùng chỉ có 23 NST.",
         "DNA is wound together with proteins into **chromosomes** (NST) inside the nucleus. A typical human body cell (diploid) has {q:adn-nst} chromosomes, which is 23 pairs. Gametes such as eggs and sperm carry only 23."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Menđen và đậu Hà Lan", "Mendel and garden peas"⟩
      paras := [
        ⟨"Menđen lai các giống đậu Hà Lan thuần chủng khác nhau về một cặp tính trạng tương phản. Đời con **F₁** đều mang tính trạng trội; khi F₁ tự thụ phấn, đời **F₂** có tỉ lệ xấp xỉ 3 trội : 1 lặn.",
         "Mendel crossed true-breeding pea varieties that differ in one contrasting trait. All offspring in **F₁** show the dominant trait; when F₁ self-pollinates, **F₂** shows roughly 3 dominant : 1 recessive."⟩,
        ⟨"Trong ví dụ này, một gen có hai **alen** A và a quy định tính trạng. Alen A trội hoàn toàn so với alen a, nên AA và Aa biểu hiện tính trạng trội, còn aa biểu hiện tính trạng lặn.",
         "In this example, one gene with two **alleles**, A and a, controls the trait. A is completely dominant over a, so AA and Aa show the dominant phenotype, while aa shows the recessive phenotype."⟩,
        ⟨"Phép lai Aa × Aa cho đời con 1 AA : 2 Aa : 1 aa, tức 3 trội : 1 lặn.",
         "The cross Aa × Aa gives 1 AA : 2 Aa : 1 aa, which is 3 dominant : 1 recessive."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Phép lai Aa × Aa (ô là kiểu gen đời con)", "Cross Aa × Aa (cells are offspring genotypes)"⟩
        header := [⟨"Bố / Mẹ", "Father / Mother"⟩, .both "A", .both "a"]
        rows := [
          [.both "A", .both "AA", .both "Aa"],
          [.both "a", .both "Aa", .both "aa"]
        ]
      } }
  ]
  confusions := [
    ⟨"Gen, ADN và nhiễm sắc thể là ba cấp độ khác nhau: gen là một đoạn của ADN, còn ADN cuộn với prôtêin thì thành nhiễm sắc thể.",
     "Gene, DNA and chromosome are three different levels: a gene is a piece of DNA, and DNA wound together with proteins makes a chromosome."⟩,
    ⟨"\"Trội\" không có nghĩa là phổ biến hơn hay tốt hơn. Trội là quan hệ giữa hai alen của cùng một gen: alen trội lấn át alen lặn khi cả hai cùng có mặt trong kiểu gen dị hợp. Nó không nói về số người mang gen hay giá trị của gen.",
     "\"Dominant\" does not mean more common or better. Dominance is a relation between two alleles of the same gene: the dominant allele overrides the recessive one when both are present in a heterozygote. It says nothing about how many people carry it or whether it is good."⟩,
    ⟨"A không ghép với G, và A cũng không ghép với X. Quy tắc đúng là A–T và G–X.",
     "A does not pair with G, and A does not pair with C either. The correct rule is A–T and G–C."⟩
  ]
  selfCheck := [
    { q := ⟨"Một mạch ADN có trình tự A T G X. Mạch bổ sung là gì?",
            "One DNA strand reads A-T-G-C. What is the complementary strand?"⟩,
      a := ⟨"T A X G (A với T, T với A, G với X, X với G).",
            "T-A-C-G (A pairs with T, T with A, G with C, C with G)."⟩ },
    { q := ⟨"Lai Aa × Aa (trội hoàn toàn), tỉ lệ kiểu hình ở đời con là bao nhiêu?",
            "In the cross Aa × Aa (complete dominance), what is the ratio of phenotypes (visible traits) in the offspring?"⟩,
      a := ⟨"3 trội : 1 lặn.", "3 dominant : 1 recessive."⟩ },
    { q := ⟨"Gen khác ADN thế nào?", "How does a gene differ from DNA?"⟩,
      a := ⟨"Gen là một đoạn của ADN, mang thông tin mã hóa một chuỗi pôlipeptit hoặc một phân tử ARN.",
            "A gene is a stretch of DNA that encodes a polypeptide chain or an RNA molecule."⟩ }
  ]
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
