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
    statement := ⟨"ADN được xây từ bốn loại nuclêôtit, kí hiệu quốc tế A, T, G, C (trong tiếng Việt trước đây C còn viết là X, xitôzin).",
                  "DNA is built from four kinds of nucleotides, A, T, G and C (C is cytosine; older Vietnamese notation also writes X)."⟩,
    sources := [{ subject := .sinh, lop := 9 }] },
  { id := "adn-bo-sung", concept := "adn",
    statement := ⟨"Hai mạch ghép đôi theo nguyên tắc bổ sung: A với T (2 liên kết hiđro), G với C (hay G–X, 3 liên kết hiđro).",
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
  description := ⟨"ADN là phân tử xoắn kép mang thông tin di truyền. Xem hai mạch tách ra tự nhân đôi, và quy luật trội lặn của Menđen.",
                  "DNA is the double-helix molecule that carries heredity. Watch its strands unzip and copy, and meet dominant and recessive genes."⟩
  lead := ⟨"Vì sao bạn có màu mắt hay nhóm máu giống bố hoặc mẹ? Bên trong nhân của hầu hết tế bào có một “cuốn sách hướng dẫn” siêu mảnh mang mật mã di truyền của bạn: đó là ADN.",
           "Why do you share your eye colour or blood type with a parent? Inside the nucleus of almost every cell sits an ultra-fine “instruction book” carrying your hereditary code: DNA."⟩
  concepts := ["adn", "di-truyen-mendel"]
  core := [
    ⟨"ADN gồm hai mạch xoắn kép chạy ngược chiều nhau, ghép từ bốn loại nuclêôtit theo kí hiệu quốc tế $\\mathrm{A, T, G, C}$ (trong tài liệu tiếng Việt cũ $\\mathrm{C}$ còn viết là $\\mathrm{X}$).",
     "DNA is a double helix of two antiparallel strands built from four kinds of nucleotide: $\\mathrm{A, T, G, C}$."⟩,
    ⟨"Nguyên tắc bổ sung giữ hai mạch khớp nhau: $\\mathrm{A=T}$ ($2$ liên kết hiđro) và $\\mathrm{G\\equiv C}$ ($3$ liên kết hiđro).",
     "Complementary base pairing locks the two strands together: $\\mathrm{A=T}$ ($2$ hydrogen bonds) and $\\mathrm{G\\equiv C}$ ($3$ hydrogen bonds)."⟩,
    ⟨"Khi nhân đôi, hai mạch tách ra và mỗi mạch làm khuôn lắp mạch mới bổ sung, tạo hai phân tử ADN giống hệt nhau (mỗi phân tử giữ một mạch cũ).",
     "During replication, the strands unzip and each templates a new complementary strand, producing two identical DNAs (each keeping one original strand)."⟩,
    ⟨"Gen là đoạn ADN mã hóa pôlipeptit hoặc ARN; ADN cuộn với prôtêin thành nhiễm sắc thể ($46$ chiếc ở tế bào người).",
     "A gene is a stretch of DNA encoding a polypeptide or RNA; DNA wound with proteins forms chromosomes ($46$ in a human body cell)."⟩,
    ⟨"Trong phép lai một cặp tính trạng của Menđen ($A$ trội hoàn toàn so với $a$), $Aa \\times Aa \\to 1\\,AA : 2\\,Aa : 1\\,aa$, cho tỉ lệ kiểu hình $3:1$.",
     "In Mendel's single-trait cross ($A$ completely dominant over $a$), $Aa \\times Aa \\to 1\\,AA : 2\\,Aa : 1\\,aa$, giving a $3:1$ phenotype ratio."⟩
  ]
  sections := [
    { heading := ⟨"Cấu trúc xoắn kép của ADN", "The double helix of DNA"⟩
      paras := [
        ⟨"ADN có cấu trúc **xoắn kép**: hai mạch chạy ngược chiều nhau và xoắn đều quanh một trục chung — mô hình nổi tiếng do Oát-xơn (Watson) và Crích (Crick) công bố năm 1953 dựa trên ảnh nhiễu xạ tia X của Rosalind Franklin.",
         "DNA forms a **double helix**: two antiparallel strands twisted around a common axis — the structure published by Watson and Crick in 1953 building on Rosalind Franklin's X-ray diffraction data."⟩,
        ⟨"Mỗi mạch được xây từ bốn loại **nuclêôtit**: $\\mathrm{A}$ (ađênin), $\\mathrm{T}$ (timin), $\\mathrm{G}$ (guanin) và $\\mathrm{C}$ (xitôzin, trước đây hay viết là $\\mathrm{X}$). Hai mạch ghép cặp theo **nguyên tắc bổ sung**:",
         "Each strand is built from four **nucleotides**: $\\mathrm{A}$ (adenine), $\\mathrm{T}$ (thymine), $\\mathrm{G}$ (guanine) and $\\mathrm{C}$ (cytosine). The strands match by **complementary base pairing**:"⟩,
        ⟨"$\\mathrm{A=T}\\ (2\\text{ H-bonds}), \\qquad \\mathrm{G\\equiv C}\\ (3\\text{ H-bonds})$",
         "$\\mathrm{A=T}\\ (2\\text{ H-bonds}), \\qquad \\mathrm{G\\equiv C}\\ (3\\text{ H-bonds})$"⟩,
        ⟨"Trong ADN dạng B, mỗi vòng xoắn có {q:adn-cap-moi-vong} cặp bazơ cách đều nhau {q:adn-khoang-cach-cap}, nên bước xoắn dài $10 \\times 0.34\\,\\mathrm{nm} = 3.4\\,\\mathrm{nm}$ và đường kính là {q:adn-duong-kinh}.",
         "In B-DNA, each turn holds {q:adn-cap-moi-vong} base pairs spaced {q:adn-khoang-cach-cap} apart, giving a pitch of $10 \\times 0.34\\,\\mathrm{nm} = 3.4\\,\\mathrm{nm}$ and a width of {q:adn-duong-kinh}."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"ADN tự nhân đôi", "DNA replicates itself"⟩
      paras := [
        ⟨"Trước khi một tế bào phân chia thành hai, nó phải sao chép nguyên vẹn bộ ADN. Hai mạch của chuỗi xoắn kép tách dần ra như mở khóa kéo, rồi mỗi mạch cũ làm khuôn để các nuclêôtit tự do ghép vào đúng cặp $\\mathrm{A=T}$ và $\\mathrm{G\\equiv C}$. Kết quả thu được hai phân tử ADN con giống hệt ADN mẹ, mỗi phân tử giữ lại một mạch cũ và một mạch mới (cơ chế bán bảo toàn).",
         "Before a cell divides into two, it copies its DNA completely. The two strands unzip like a zipper, and each old strand serves as a template for free nucleotides pairing via $\\mathrm{A=T}$ and $\\mathrm{G\\equiv C}$. The outcome is two identical daughter DNAs, each keeping one old strand and one new strand (semi-conservative replication)."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Gen, ADN và nhiễm sắc thể", "Genes, DNA and chromosomes"⟩
      paras := [
        ⟨"**Gen** là một đoạn ADN mang thông tin mã hóa một chuỗi pôlipeptit (xây nên prôtêin) hoặc một phân tử ARN.",
         "A **gene** is a stretch of DNA carrying instructions for a polypeptide chain (which builds proteins) or an RNA molecule."⟩,
        ⟨"Phân tử ADN dài hàng mét nếu duỗi thẳng được cuộn gọn cùng prôtêin thành **nhiễm sắc thể** (NST) trong nhân. Tế bào cơ thể người (lưỡng bội) có {q:adn-nst} NST, xếp thành $23$ cặp; giao tử như trứng và tinh trùng chỉ mang $23$ NST để khi thụ tinh ghép lại đủ $46$.",
         "Metres of DNA pack tightly around proteins into **chromosomes** inside the nucleus. A human body cell (diploid) contains {q:adn-nst} chromosomes in $23$ pairs; eggs and sperm carry $23$ each so fertilisation restores $46$."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Menđen và phép lai đậu Hà Lan", "Mendel and garden peas"⟩
      paras := [
        ⟨"Từ giữa thế kỉ 19, Menđen lai các giống đậu Hà Lan thuần chủng khác nhau về một cặp tính trạng tương phản (như hoa tím $AA$ với hoa trắng $aa$). Đời con $F_1$ toàn bộ mang kiểu gen $Aa$ và biểu hiện tính trạng trội; khi $F_1$ tự thụ phấn, đời $F_2$ phân li theo quy luật:",
         "In the mid-1800s, Mendel crossed true-breeding pea varieties differing in one trait (such as purple flowers $AA$ with white $aa$). Every $F_1$ offspring had genotype $Aa$ and showed the dominant trait; when $F_1$ self-pollinated, $F_2$ followed a clean pattern:"⟩,
        ⟨"$Aa \\times Aa \\to 1\\,AA : 2\\,Aa : 1\\,aa$",
         "$Aa \\times Aa \\to 1\\,AA : 2\\,Aa : 1\\,aa$"⟩,
        ⟨"Vì alen $A$ trội hoàn toàn so với $a$, cả $AA$ lẫn $Aa$ đều cho kiểu hình trội còn chỉ $aa$ cho kiểu hình lặn — tạo nên tỉ lệ kiểu hình nổi tiếng $3:1$ như trong bảng Punnett bên dưới.",
         "Because allele $A$ is completely dominant over $a$, both $AA$ and $Aa$ show the dominant trait while only $aa$ shows the recessive trait — yielding the classic $3:1$ ratio shown in the Punnett square below."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Bảng Punnett cho phép lai $Aa \\times Aa$", "Punnett square for the cross $Aa \\times Aa$"⟩
        header := [⟨"Giao tử Bố / Mẹ", "Parent gametes"⟩, .both "$A$", .both "$a$"]
        rows := [
          [.both "$A$", .both "$AA$", .both "$Aa$"],
          [.both "$a$", .both "$Aa$", .both "$aa$"]
        ]
      } }
  ]
  confusions := [
    ⟨"Gen, ADN và nhiễm sắc thể là ba cấp độ lồng nhau: **gen** là một đoạn trên phân tử **ADN**, còn ADN quấn quanh prôtêin tạo thành **nhiễm sắc thể**.",
     "Gene, DNA and chromosome are nested levels: a **gene** is a segment of **DNA**, and DNA coiled with proteins forms a **chromosome**."⟩,
    ⟨"“Trội” không có nghĩa là tốt hơn hay phổ biến hơn trong dân số. Trội chỉ mô tả quan hệ giữa hai alen của cùng một gen: khi có mặt cùng nhau trong kiểu gen $Aa$, alen trội $A$ che lấp biểu hiện của alen lặn $a$.",
     "“Dominant” does not mean better or more common in a population. It simply describes how two alleles interact in a heterozygote $Aa$: the dominant allele $A$ masks the recessive allele $a$."⟩,
    ⟨"Kí hiệu $\\mathrm{G\\text{-}C}$ (quốc tế) và $\\mathrm{G\\text{-}X}$ (cách viết tiếng Việt cũ) chỉ cùng một cặp bazơ guanin–xitôzin; $\\mathrm{A}$ luôn ghép $\\mathrm{T}$ và $\\mathrm{G}$ luôn ghép $\\mathrm{C}$ (hay $\\mathrm{X}$).",
     "Never pair $\\mathrm{A}$ with $\\mathrm{G}$ or $\\mathrm{C}$: complementary pairing is strictly $\\mathrm{A=T}$ and $\\mathrm{G\\equiv C}$."⟩
  ]
  selfCheck := [
    { q := ⟨"Một mạch ADN có trình tự $\\mathrm{A\\text{-}T\\text{-}G\\text{-}C}$ (hay $\\mathrm{A\\text{-}T\\text{-}G\\text{-}X}$). Trình tự mạch bổ sung là gì?",
            "One DNA strand reads $\\mathrm{A\\text{-}T\\text{-}G\\text{-}C}$. What is its complementary strand?"⟩,
      a := ⟨"$\\mathrm{T\\text{-}A\\text{-}C\\text{-}G}$ (hay $\\mathrm{T\\text{-}A\\text{-}X\\text{-}G}$), theo nguyên tắc $\\mathrm{A=T}$ và $\\mathrm{G\\equiv C}$.",
            "$\\mathrm{T\\text{-}A\\text{-}C\\text{-}G}$, following $\\mathrm{A=T}$ and $\\mathrm{G\\equiv C}$."⟩ },
    { q := ⟨"Lai $Aa \\times Aa$ (trội hoàn toàn), tỉ lệ kiểu gen và kiểu hình dự kiến ở đời con là bao nhiêu?",
            "In $Aa \\times Aa$ (complete dominance), what are the expected genotype and phenotype ratios?"⟩,
      a := ⟨"Kiểu gen $1\\,AA : 2\\,Aa : 1\\,aa$; kiểu hình $3$ trội : $1$ lặn ($3:1$).",
            "Genotypes $1\\,AA : 2\\,Aa : 1\\,aa$; phenotypes $3$ dominant : $1$ recessive ($3:1$)."⟩ },
    { q := ⟨"Gen khác ADN thế nào?", "How does a gene differ from DNA?"⟩,
      a := ⟨"Gen là một đoạn của phân tử ADN mang thông tin mã hóa một chuỗi pôlipeptit hoặc một phân tử ARN.",
            "A gene is a specific stretch of DNA that encodes a polypeptide chain or an RNA molecule."⟩ }
  ]
  scene := {
    alt := ⟨"Chuỗi xoắn kép ADN; hai mạch tách ra và mỗi mạch được ghép mạch mới theo cặp A–T, G–C.",
           "A DNA double helix; the strands unzip and each gets a new partner by the A–T and G–C pairing."⟩
    altLong := ⟨"Chuỗi xoắn kép quay chậm, các cặp bazơ nối hai mạch. Thanh trượt tách hai mạch từ trên xuống. Các bazơ mờ là mạch mới được ghép theo nguyên tắc bổ sung. Nút chọn hiện cả khung xương hoặc chỉ các bazơ.",
               "A double helix turns slowly, with base pairs joining its two strands. The slider unzips the strands from the top down. Faint bases are the new partner strands made by complementary pairing. The buttons show either the whole backbone or only the bases."⟩
    caption := ⟨"Mô hình theo đúng tỉ lệ ADN dạng B: $10$ cặp bazơ mỗi vòng xoắn, bước xoắn $3.4\\,\\mathrm{nm}$, đường kính $2\\,\\mathrm{nm}$. Kéo thanh trượt để tách hai mạch và xem các cặp $\\mathrm{A=T}$, $\\mathrm{G\\equiv C}$ mới được lắp vào.",
               "Drawn to B-DNA proportions: $10$ base pairs per turn, $3.4\\,\\mathrm{nm}$ pitch, $2\\,\\mathrm{nm}$ width. Drag the slider to unzip the strands and watch new $\\mathrm{A=T}$ and $\\mathrm{G\\equiv C}$ partners assemble."⟩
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
      { key := "rule-text", text := ⟨"A ghép T, G ghép C (hay X)", "A pairs with T, G pairs with C"⟩ },
      { key := "base-c", text := ⟨"C", "C"⟩ },
      { key := "lbl-strand", text := ⟨"mạch ADN", "DNA strand"⟩ },
      { key := "lbl-pair", text := ⟨"cặp bazơ A–T", "A–T base pair"⟩ },
      { key := "ro-hbonds", text := ⟨"Liên kết hiđro còn nối", "Hydrogen bonds still joining"⟩ },
      { key := "fmt-hb", text := ⟨"{n}", "{n}"⟩ },
      { key := "ro-turn", text := ⟨"Một vòng xoắn", "One turn"⟩ },
      { key := "fmt-turn", text := ⟨"{n} cặp bazơ, dài {l} nm", "{n} base pairs, {l} nm long"⟩ },
      { key := "lbl-hbond", text := ⟨"liên kết hiđro: A–T có 2, G–C có 3", "hydrogen bonds: A–T has 2, G–C has 3"⟩ }
    ]
  }
}

end Knowledge.Data.AdnDiTruyen
