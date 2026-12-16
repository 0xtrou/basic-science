import Knowledge.Basic
namespace Knowledge.Data.AdnDiTruyen
open Knowledge

/-- Facts of lesson `adn-di-truyen`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "adn-xoan-kep", concept := "adn",
    statement := ⟨"ADN có cấu trúc xoắn kép gồm hai mạch song song; cấu trúc này được Oát-xơn và Crích mô tả năm 1953.",
                  "DNA is a double helix of two parallel strands; Watson and Crick described its structure in 1953."⟩,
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
    statement := ⟨"Gen là một đoạn ADN mang thông tin quy định một loại prôtêin.",
                  "A gene is a stretch of DNA carrying the information for one protein."⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "adn-nst", concept := "adn",
    statement := ⟨"ADN cuộn gói cùng prôtêin thành nhiễm sắc thể (NST) trong nhân; tế bào người có 46 NST (23 cặp).",
                  "DNA is wound with proteins into chromosomes inside the nucleus; a human cell has 46 chromosomes (23 pairs)."⟩,
    quantity := some ⟨46, 0, ""⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "mdl-lai", concept := "di-truyen-mendel",
    statement := ⟨"Menđen lai các giống đậu Hà Lan khác nhau về một tính trạng: đời con F₁ đều mang tính trạng trội, đời F₂ phân li theo tỉ lệ 3 trội : 1 lặn.",
                  "Mendel crossed pea varieties that differ in one trait: all F₁ offspring show the dominant trait, and F₂ splits 3 dominant : 1 recessive."⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "mdl-gen", concept := "di-truyen-mendel",
    statement := ⟨"Mỗi tính trạng do một cặp gen quy định. Gen trội (viết hoa, A) lấn át gen lặn (viết thường, a): kiểu gen AA và Aa biểu hiện tính trạng trội, chỉ aa biểu hiện tính trạng lặn.",
                  "Each trait is set by a pair of genes. A dominant gene (capital, A) overrides a recessive one (small, a): genotypes AA and Aa show the dominant trait, only aa shows the recessive one."⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "mdl-aa-aa", concept := "di-truyen-mendel",
    statement := ⟨"Phép lai Aa × Aa cho đời con 1 AA : 2 Aa : 1 aa, tức 3 trội : 1 lặn.",
                  "The cross Aa × Aa gives 1 AA : 2 Aa : 1 aa, which is 3 dominant : 1 recessive."⟩,
    sources := [{ subject := .sinh, lop := 9 }] }
]

/-- Lesson `adn-di-truyen` (Bài 13, môn Sinh học, giai đoạn 2). -/
def lesson : Option Lesson := some {
  slug := "adn-di-truyen"
  description := ⟨"ADN là phân tử mang thông tin di truyền, xoắn kép. Xem hai mạch tách ra và tự sao chép, cùng quy luật trội lặn.",
                  "DNA is the double-helix molecule that carries heredity. Watch its strands unzip and copy, and meet dominant and recessive genes."⟩
  lead := ⟨"Trong nhân mỗi tế bào có một phân tử dài mang thông tin để xây dựng nên bạn. Nó có tên là ADN.",
           "Inside the nucleus of each cell is a long molecule that carries the information used to build you. It is called DNA."⟩
  concepts := ["adn", "di-truyen-mendel"]
  core := [
    ⟨"ADN là hai mạch xoắn kép, xây từ bốn loại nuclêôtit (đơn vị nhỏ) kí hiệu A, T, G, X.",
     "DNA is two strands twisted into a double helix, built from four kinds of nucleotide (small building blocks) called A, T, G and C."⟩,
    ⟨"A ghép với T, G ghép với X: đó là nguyên tắc bổ sung.",
     "A pairs with T and G pairs with C: this is the complementary pairing rule."⟩,
    ⟨"Khi ADN nhân đôi, hai mạch tách ra và mỗi mạch làm khuôn cho một mạch mới, nên hai ADN con giống hệt ADN mẹ.",
     "When DNA copies itself, the strands separate and each one serves as a template for a new partner, so the two copies match the parent."⟩,
    ⟨"Gen là đoạn ADN mang thông tin cho một prôtêin. ADN cuộn với prôtêin thì thành nhiễm sắc thể.",
     "A gene is a stretch of DNA that carries the information for one protein. DNA wound up with proteins forms chromosomes."⟩,
    ⟨"Menđen cho thấy mỗi tính trạng do một cặp gen quy định, và tỉ lệ đời con là 3 trội : 1 lặn.",
     "Mendel showed that each trait is set by a pair of genes, and that the offspring ratio is 3 dominant : 1 recessive."⟩
  ]
  sections := [
    { heading := ⟨"ADN là gì?", "What is DNA?"⟩
      paras := [
        ⟨"ADN có cấu trúc **xoắn kép**: hai mạch chạy song song và xoắn quanh nhau. Cấu trúc này được Oát-xơn (Watson) và Crích (Crick) mô tả năm 1953.",
         "DNA has a **double helix** shape: two strands run side by side and twist around each other. Watson and Crick described this structure in 1953."⟩,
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
        ⟨"**Gen** là một đoạn ADN mang thông tin quy định một loại prôtêin.",
         "A **gene** is a stretch of DNA that carries the information for one kind of protein."⟩,
        ⟨"ADN cuộn gói cùng prôtêin thành **nhiễm sắc thể** (NST) trong nhân. Tế bào người có {q:adn-nst} NST, tức 23 cặp.",
         "DNA is wound together with proteins into **chromosomes** (NST) inside the nucleus. A human cell has {q:adn-nst} chromosomes, which is 23 pairs."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Menđen và đậu Hà Lan", "Mendel and garden peas"⟩
      paras := [
        ⟨"Menđen lai các giống đậu Hà Lan khác nhau về một tính trạng. Đời con **F₁** đều mang tính trạng trội; đời **F₂** phân li theo tỉ lệ 3 trội : 1 lặn.",
         "Mendel crossed pea varieties that differ in one trait. All offspring in **F₁** show the dominant trait; in **F₂** the traits split 3 dominant : 1 recessive."⟩,
        ⟨"Mỗi tính trạng do một cặp gen quy định. **Gen trội** (viết hoa, A) lấn át **gen lặn** (viết thường, a): kiểu gen AA và Aa cho tính trạng trội, chỉ aa cho tính trạng lặn.",
         "Each trait is set by a pair of genes. A **dominant gene** (capital, A) overrides a **recessive gene** (small, a): genotypes AA and Aa show the dominant trait, and only aa shows the recessive one."⟩,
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
    ⟨"\"Trội\" không có nghĩa là phổ biến hơn hay tốt hơn. Gen trội chỉ là gen lấn át khi có mặt; nó không nói về số người mang gen hay giá trị của gen.",
     "\"Dominant\" does not mean more common or better. A dominant gene simply shows itself when it is present; it says nothing about how many people carry it or whether it is good."⟩,
    ⟨"A không ghép với G, và A cũng không ghép với X. Quy tắc đúng là A–T và G–X.",
     "A does not pair with G, and A does not pair with C either. The correct rule is A–T and G–C."⟩
  ]
  selfCheck := [
    { q := ⟨"Một mạch ADN có trình tự A T G X. Mạch bổ sung là gì?",
            "One DNA strand reads A-T-G-C. What is the complementary strand?"⟩,
      a := ⟨"T A X G (A với T, T với A, G với X, X với G).",
            "T-A-C-G (A pairs with T, T with A, G with C, C with G)."⟩ },
    { q := ⟨"Lai Aa × Aa, tỉ lệ kiểu hình ở đời con là bao nhiêu?",
            "In the cross Aa × Aa, what is the ratio of phenotypes (visible traits) in the offspring?"⟩,
      a := ⟨"3 trội : 1 lặn.", "3 dominant : 1 recessive."⟩ },
    { q := ⟨"Gen khác ADN thế nào?", "How does a gene differ from DNA?"⟩,
      a := ⟨"Gen là một đoạn của ADN, mang thông tin cho một prôtêin.",
            "A gene is a stretch of DNA that carries the information for one protein."⟩ }
  ]
  scene := {
    alt := ⟨"Chuỗi xoắn kép ADN; hai mạch tách ra và mỗi mạch được ghép mạch mới theo cặp A–T, G–X.",
           "A DNA double helix; the strands unzip and each gets a new partner by the A–T and G–C pairing."⟩
    altLong := ⟨"Chuỗi xoắn kép quay chậm, các cặp bazơ nối hai mạch. Thanh trượt tách hai mạch từ trên xuống. Các bazơ mờ là mạch mới được ghép theo nguyên tắc bổ sung. Nút chọn hiện cả khung xương hoặc chỉ các bazơ.",
               "A double helix turns slowly, with base pairs joining its two strands. The slider unzips the strands from the top down. Faint bases are the new partner strands made by complementary pairing. The buttons show either the whole backbone or only the bases."⟩
    caption := ⟨"Hình minh họa, không đúng tỉ lệ thật. Kéo thanh trượt để tách hai mạch và xem mạch mới được ghép thế nào.",
               "An illustration, not to scale. Move the slider to unzip the strands and see how the new partners are added."⟩
    data := []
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
      { key := "lbl-pair", text := ⟨"cặp bazơ A–T", "A–T base pair"⟩ }
    ]
  }
}

end Knowledge.Data.AdnDiTruyen
