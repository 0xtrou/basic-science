import Knowledge.Basic
namespace Knowledge.Data.AxitBazoMuoi
open Knowledge

/-- Facts of lesson `axit-bazo-muoi`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "ab-axit", concept := "axit-bazo",
    statement := ⟨"Axit là chất khi tan trong nước phân li ra ion H⁺ (ví dụ HCl, H₂SO₄); dung dịch axit làm quỳ tím hóa đỏ.",
                  "An acid releases H⁺ ions when dissolved in water (for example HCl, H₂SO₄); an acid solution turns litmus paper red."⟩,
    sources := [{ subject := .hoa, lop := 8 }, { subject := .hoa, lop := 9 }] },
  { id := "ab-bazo", concept := "axit-bazo",
    statement := ⟨"Bazơ tan trong nước (kiềm) phân li ra ion OH⁻ (ví dụ NaOH, KOH); dung dịch kiềm làm quỳ tím hóa xanh.",
                  "A soluble base (alkali) releases OH⁻ ions in water (for example NaOH, KOH); an alkaline solution turns litmus paper blue."⟩,
    sources := [{ subject := .hoa, lop := 8 }, { subject := .hoa, lop := 9 }] },
  { id := "ab-trung-hoa", concept := "axit-bazo",
    statement := ⟨"Phản ứng trung hòa: H⁺ + OH⁻ → H₂O. Ví dụ: HCl + NaOH → NaCl + H₂O.",
                  "Neutralisation: H⁺ + OH⁻ → H₂O. Example: HCl + NaOH → NaCl + H₂O."⟩,
    sources := [{ subject := .hoa, lop := 8 }, { subject := .hoa, lop := 9 }] },
  { id := "ab-muoi", concept := "muoi",
    statement := ⟨"Muối gồm ion kim loại (hoặc NH₄⁺) kết hợp với gốc axit, ví dụ NaCl, CuSO₄.",
                  "A salt is a metal ion (or NH₄⁺) joined to an acid radical, for example NaCl or CuSO₄."⟩,
    sources := [{ subject := .hoa, lop := 8 }, { subject := .hoa, lop := 9 }] },
  { id := "ab-nacl-trung-tinh", concept := "muoi",
    statement := ⟨"Dung dịch muối ăn (NaCl) gần trung tính, không làm đổi màu quỳ tím.",
                  "A table-salt (NaCl) solution is nearly neutral and does not change the colour of litmus paper."⟩,
    sources := [{ subject := .hoa, lop := 9 }] },
  { id := "ab-ph", concept := "thang-ph",
    statement := ⟨"Thang pH chạy từ 0 đến 14: pH nhỏ hơn 7 là axit, bằng 7 là trung tính, lớn hơn 7 là bazơ.",
                  "The pH scale runs from 0 to 14: below 7 is acidic, 7 is neutral, above 7 is basic."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 11 }] },
  { id := "ab-ph-trung-tinh", concept := "thang-ph",
    statement := ⟨"Nước tinh khiết ở 25 °C có pH bằng 7; mốc trung tính này phụ thuộc nhiệt độ.",
                  "Pure water at 25 °C has a pH of 7; this neutral point depends on temperature."⟩,
    quantity := some ⟨7, 0, ""⟩,
    sources := [{ subject := .hoa, lop := 11 }] },
  { id := "ab-ph-log", concept := "thang-ph",
    statement := ⟨"Mỗi bậc pH ứng với nồng độ H⁺ chênh nhau 10 lần: dung dịch pH 3 có nhiều H⁺ gấp 10 lần dung dịch pH 4.",
                  "Each pH step means a tenfold difference in H⁺ concentration: a pH 3 solution has ten times more H⁺ than pH 4."⟩,
    sources := [{ subject := .hoa, lop := 11 }] },
  { id := "ab-nuoc", concept := "thang-ph",
    statement := ⟨"Trong nước tinh khiết có H⁺ và OH⁻ với lượng bằng nhau, nên nước trung tính.",
                  "Pure water contains equal amounts of H⁺ and OH⁻, which is why it is neutral."⟩,
    sources := [{ subject := .hoa, lop := 11 }] },
  { id := "ab-nong-do-hcl", concept := "thang-ph",
    statement := ⟨"Dung dịch axit HCl trong hình có nồng độ 0,1 mol/L.",
                  "The HCl acid solution in the picture has a concentration of 0.1 mol/L."⟩,
    quantity := some ⟨1, -1, "mol/L"⟩,
    sources := [] },
  { id := "ab-nong-do-naoh", concept := "thang-ph",
    statement := ⟨"Dung dịch bazơ NaOH trong hình có nồng độ 0,1 mol/L.",
                  "The NaOH base solution in the picture has a concentration of 0.1 mol/L."⟩,
    quantity := some ⟨1, -1, "mol/L"⟩,
    sources := [] },
  { id := "ab-the-tich-nuoc", concept := "thang-ph",
    statement := ⟨"Cốc trong hình ban đầu chứa 100 mL nước tinh khiết.",
                  "The beaker in the picture starts with 100 mL of pure water."⟩,
    quantity := some ⟨100, 0, "mL"⟩,
    sources := [] },
  { id := "ab-tich-so-ion-nuoc", concept := "thang-ph",
    statement := ⟨"Ở 25 °C, trong nước tích [H⁺]·[OH⁻] luôn bằng 10⁻¹⁴ (mol/L)².",
                  "At 25 °C, the product [H⁺]·[OH⁻] in water is always 10⁻¹⁴ (mol/L)²."⟩,
    quantity := some ⟨1, -14, "mol²/L²"⟩,
    sources := [] }
]

/-- Lesson `axit-bazo-muoi` (Bài 8, môn Hóa học, giai đoạn 2). -/
def lesson : Option Lesson := some {
  slug := "axit-bazo-muoi"
  description := ⟨"Axit làm quỳ tím đỏ còn bazơ làm quỳ tím xanh. Thêm giọt axit và bazơ vào cốc nước để thấy chúng trung hòa nhau.",
                  "Acids turn litmus red and bases turn it blue. Add acid and base drops to a beaker and watch them neutralise each other."⟩
  lead := ⟨"Chanh chua, xà phòng nhờn, nước muối mặn: đằng sau là ba nhóm chất quen thuộc: axit, bazơ và muối.",
           "Lemons taste sour, soap feels slippery, salt water is salty: behind these are three familiar groups of substances, acids, bases and salts."⟩
  concepts := ["axit-bazo", "muoi", "thang-ph"]
  core := [
    ⟨"Axit là chất cho ion H⁺ (hạt hiđro mang điện dương) khi tan trong nước; bazơ cho ion OH⁻ (mang điện âm). Bazơ tan trong nước thì gọi là kiềm.",
     "An acid gives H⁺ ions (positively charged hydrogen particles) when dissolved in water; a base gives OH⁻ ions (negatively charged); a base that dissolves in water is called an alkali."⟩,
    ⟨"H⁺ gặp OH⁻ thì kết hợp thành nước: H⁺ + OH⁻ → H₂O. Đó là phản ứng trung hòa.",
     "When H⁺ meets OH⁻ they join into water: H⁺ + OH⁻ → H₂O. This is neutralisation."⟩,
    ⟨"Muối gồm ion kim loại (hoặc NH₄⁺) kết hợp với gốc axit; ví dụ NaCl là muối ăn.",
     "A salt is a metal ion (or NH₄⁺) joined to an acid radical (the leftover part of an acid); for example NaCl is table salt."⟩,
    ⟨"Thang pH thường gặp chạy từ 0 đến 14: nhỏ hơn 7 là axit, bằng 7 là trung tính (ở 25 °C), lớn hơn 7 là bazơ.",
     "The usual pH scale runs from 0 to 14: below 7 is acidic, 7 is neutral (at 25 °C), above 7 is basic."⟩
  ]
  sections := [
    { heading := ⟨"Axit và quỳ tím", "Acids and litmus paper"⟩
      paras := [
        ⟨"Quỳ tím là giấy thử màu tím. Khi tan trong nước, **axit** phân li (tách ra thành các ion) và giải phóng ion H⁺. Ví dụ: axit clohiđric HCl và axit sunfuric H₂SO₄. Dung dịch axit làm **quỳ tím hóa đỏ**.",
         "Litmus paper is a purple test paper. When dissolved in water, an **acid** dissociates (splits into ions) and releases H⁺ ions. Examples: hydrochloric acid HCl and sulfuric acid H₂SO₄. An acid solution turns **litmus paper red**."⟩
      ]
      bullets := [
        ⟨"Chanh và giấm có vị chua vì chứa axit yếu.", "Lemon juice and vinegar taste sour because they contain weak acids."⟩
      ]
      table := none },
    { heading := ⟨"Bazơ (kiềm)", "Bases (alkalis)"⟩
      paras := [
        ⟨"**Bazơ** là chất khi tan trong nước giải phóng ion OH⁻ (mang điện âm). Bazơ tan được trong nước còn gọi là **kiềm**, ví dụ natri hiđroxit NaOH và kali hiđroxit KOH. Dung dịch kiềm làm **quỳ tím hóa xanh**.",
         "A **base** releases OH⁻ ions (negatively charged) when it dissolves in water. A base that dissolves in water is also called an **alkali**, for example sodium hydroxide NaOH and potassium hydroxide KOH. An alkaline solution turns **litmus paper blue**."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Trung hòa: khi axit gặp bazơ", "Neutralisation: when an acid meets a base"⟩
      paras := [
        ⟨"Khi trộn axit với bazơ, ion H⁺ và OH⁻ kết hợp thành nước. Đây gọi là **phản ứng trung hòa**: H⁺ + OH⁻ → H₂O. Ví dụ: HCl + NaOH → NaCl + H₂O.",
         "When an acid and a base are mixed, H⁺ and OH⁻ join to form water. This is a **neutralisation** reaction: H⁺ + OH⁻ → H₂O. Example: HCl + NaOH → NaCl + H₂O."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Muối là gì?", "What is a salt?"⟩
      paras := [
        ⟨"Muối gồm ion kim loại (hoặc ion amoni NH₄⁺) kết hợp với **gốc axit**, tức phần còn lại của axit sau khi các hiđro đã được thay bằng kim loại. (Muối axit còn giữ lại hiđro, ví dụ NaHCO₃.) Ví dụ: NaCl (muối ăn) và CuSO₄ (đồng sunfat). Liên kết trong muối ăn được nói rõ ở [Bài 3](lesson:lien-ket-hoa-hoc) (liên kết hóa học).",
         "A salt is a metal ion (or the ammonium ion NH₄⁺) joined to an **acid radical**, the part of an acid left after its hydrogen has been replaced by metal. (Acid salts keep some hydrogen, for example NaHCO₃.) Examples: NaCl (table salt) and CuSO₄ (copper sulfate). How the bond in table salt works is explained in [Lesson 3](lesson:lien-ket-hoa-hoc) (chemical bonds)."⟩,
        ⟨"Dung dịch muối ăn gần trung tính nên không làm đổi màu quỳ tím.",
         "A table-salt solution is nearly neutral, so it does not change the colour of litmus paper."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Thang pH", "The pH scale"⟩
      paras := [
        ⟨"**pH** là thang đo độ axit hay bazơ của dung dịch, chạy từ 0 đến 14 (khoảng thường gặp). Nhỏ hơn 7 là axit, bằng 7 là trung tính (ở 25 °C), lớn hơn 7 là bazơ. Nước tinh khiết ở 25 °C có pH bằng {q:ab-ph-trung-tinh}.",
         "**pH** is a scale that measures how acidic or basic a solution is, over the usual range 0 to 14. Below 7 is acidic, 7 is neutral (at 25 °C), above 7 is basic. Pure water at 25 °C has a pH of {q:ab-ph-trung-tinh}."⟩,
        ⟨"Thang pH không đều từng bậc: mỗi bậc chênh nhau 10 lần nồng độ H⁺ trong dung dịch loãng. Dung dịch pH 3 có nồng độ H⁺ gấp 10 lần dung dịch pH 4. Đây là nồng độ, không phải tổng lượng H⁺, nên hai dung dịch khác thể tích không nhất thiết có lượng H⁺ chênh nhau 10 lần.",
         "The pH scale is not even: each step is a tenfold change in H⁺ concentration in a dilute solution. A pH 3 solution has ten times the H⁺ concentration of a pH 4 solution. This is concentration, not total amount, so two solutions of different volumes do not necessarily differ tenfold in H⁺ amount."⟩,
        ⟨"Vì sao nước trung tính? Trong nước tinh khiết, H⁺ và OH⁻ có lượng bằng nhau nên không bên nào trội hơn.",
         "Why is water neutral? Pure water has equal amounts of H⁺ and OH⁻, so neither one dominates."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"pH bằng 7 không có nghĩa là “không có ion”. Nước tinh khiết vẫn có H⁺ và OH⁻, chỉ là hai loại bằng nhau.",
     "pH 7 does not mean “no ions”. Pure water still has H⁺ and OH⁻, just in equal amounts."⟩,
    ⟨"Axit không phải lúc nào cũng nguy hiểm: chanh và giấm là hỗn hợp có chứa axit yếu. Nhưng axit đậm đặc cần hết sức cẩn thận khi tiếp xúc.",
     "Acids are not always dangerous: lemon juice and vinegar are mixtures that contain weak acids. Concentrated acids, though, need great care when handled."⟩,
    ⟨"Trung hòa không làm các chất “biến mất”: chúng tạo thành nước và muối. Nước muối vẫn còn ion Na⁺ và Cl⁻.",
     "Neutralisation does not make the substances “disappear”: they turn into water and salt. Salt water still contains Na⁺ and Cl⁻ ions."⟩
  ]
  selfCheck := [
    { q := ⟨"HCl + NaOH cho ra gì?", "What do HCl and NaOH make?"⟩,
      a := ⟨"NaCl (muối ăn) và H₂O (nước).", "NaCl (table salt) and H₂O (water)."⟩ },
    { q := ⟨"Dung dịch pH 3 có nhiều H⁺ hơn dung dịch pH 4 bao nhiêu lần?",
            "How many times more H⁺ does a pH 3 solution have than a pH 4 solution?"⟩,
      a := ⟨"10 lần.", "10 times."⟩ },
    { q := ⟨"Nhúng giấy quỳ tím vào nước muối ăn, quỳ có đổi màu không?",
            "If you dip litmus paper into table-salt water, does it change colour?"⟩,
      a := ⟨"Không. Nước muối ăn gần trung tính nên quỳ tím giữ nguyên màu.",
            "No. Table-salt water is nearly neutral, so the litmus keeps its colour."⟩ }
  ]
  scene := {
    alt := ⟨"Thêm giọt axit (H⁺) và bazơ (OH⁻) vào cốc nước: chúng kết hợp thành nước, còn giấy quỳ đổi màu theo pH.",
           "Acid (H⁺) and base (OH⁻) drops go into a beaker: they join into water, and the litmus strip changes colour with pH."⟩
    altLong := ⟨"Một cốc nước hình trụ. Hai thanh trượt thêm dung dịch axit HCl và bazơ NaOH theo mL. Hạt đỏ là H⁺, hạt xanh là OH⁻; khi gặp nhau chúng thành hạt nước xám. Hạt cam và tím là Na⁺ và Cl⁻. Giấy quỳ bên cạnh đổi màu theo pH.",
               "A cylindrical beaker of water. Two sliders add HCl acid and NaOH base solutions, in mL. Red dots are H⁺, blue dots are OH⁻; when they meet they become grey water molecules. Orange and purple dots are Na⁺ and Cl⁻. A litmus strip beside the beaker changes colour with the pH."⟩
    caption := ⟨"Cốc có {q:ab-the-tich-nuoc} nước. Kéo hai thanh trượt để thêm dung dịch axit HCl và bazơ NaOH ({q:ab-nong-do-hcl} mỗi loại). pH tính theo pH = −log[H⁺] từ lượng chất thật còn dư. Số hạt trong hình là số mol thu nhỏ lại: 30 hạt cho mỗi mili mol.",
               "A beaker holds {q:ab-the-tich-nuoc} of water. Drag the two sliders to add HCl acid and NaOH base solutions ({q:ab-nong-do-hcl} each). pH is computed as pH = −log[H⁺] from the real amount of substance left over. The particles in the picture are moles scaled down: 30 particles per millimole."⟩
    data := []
    facts := ["ab-nong-do-hcl", "ab-nong-do-naoh", "ab-the-tich-nuoc", "ab-tich-so-ion-nuoc"]
    labels := [
      { key := "acid-label", text := ⟨"Thể tích dung dịch HCl ({c}) thêm vào", "Volume of HCl solution ({c}) added"⟩ },
      { key := "base-label", text := ⟨"Thể tích dung dịch NaOH ({c}) thêm vào", "Volume of NaOH solution ({c}) added"⟩ },
      { key := "ro-ph", text := ⟨"pH", "pH"⟩ },
      { key := "ro-h", text := ⟨"Nồng độ H⁺", "H⁺ concentration"⟩ },
      { key := "ro-total", text := ⟨"Thể tích dung dịch", "Solution volume"⟩ },
      { key := "fmt-molL", text := ⟨"{v} mol/L", "{v} mol/L"⟩ },
      { key := "fmt-ml", text := ⟨"{v} mL", "{v} mL"⟩ },
      { key := "ro-litmus", text := ⟨"Giấy quỳ tím", "Litmus paper"⟩ },
      { key := "ro-note", text := ⟨"Nhận xét", "Note"⟩ },
      { key := "litmus-red", text := ⟨"đỏ", "red"⟩ },
      { key := "litmus-purple", text := ⟨"tím", "purple"⟩ },
      { key := "litmus-blue", text := ⟨"xanh", "blue"⟩ },
      { key := "note-water", text := ⟨"Nước tinh khiết: H⁺ và OH⁻ bằng nhau, trung tính.", "Pure water: equal H⁺ and OH⁻, neutral."⟩ },
      { key := "note-acid", text := ⟨"Dư H⁺ nên dung dịch có tính axit.", "Extra H⁺ makes the solution acidic."⟩ },
      { key := "note-base", text := ⟨"Dư OH⁻ nên dung dịch có tính bazơ.", "Extra OH⁻ makes the solution basic."⟩ },
      { key := "note-neutral", text := ⟨"H⁺ và OH⁻ kết hợp hết thành nước: trung hòa. Còn lại Na⁺ và Cl⁻ (nước muối).", "All H⁺ and OH⁻ have joined into water: neutralised. Na⁺ and Cl⁻ (salt water) remain."⟩ },
      { key := "lbl-h", text := ⟨"H⁺", "H⁺"⟩ },
      { key := "lbl-oh", text := ⟨"OH⁻", "OH⁻"⟩ },
      { key := "lbl-water", text := ⟨"nước H₂O tạo thành", "water H₂O formed"⟩ }
    ]
  }
}

end Knowledge.Data.AxitBazoMuoi
