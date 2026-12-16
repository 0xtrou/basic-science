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
  description := ⟨"Cân bằng axit yếu và hoạt độ. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Weak acid equilibria and activity. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Cân bằng axit yếu và hoạt độ. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Weak acid equilibria and activity. Examine the model, its assumptions and its limits."⟩
  concepts := ["axit-bazo", "muoi", "thang-ph"]
  core := [
    ⟨"Với axit đơn chức HA trong dung dịch loãng, bỏ qua tự phân ly của nước và lấy hoạt độ gần bằng nồng độ chuẩn hóa. Cân bằng cho Kₐ≈x²/(C−x) với x là nồng độ H⁺ theo mol/L.", "For dilute monoprotic HA neglect water autoionization and approximate activities by normalized concentrations. Equilibrium gives Kₐ≈x²/(C−x) for proton concentration x in mol/L."⟩,
    ⟨"C=0,10 M và Kₐ=10⁻⁵ cho x≈√(KₐC)=10⁻³ M, pH≈3. Tỉ lệ x/C≈1% xác nhận gần đúng.", "C=0.10 M and Kₐ=10⁻⁵ give x≈√(KₐC)=10⁻³ M and pH≈3. The fraction x/C≈1% supports the approximation."⟩,
    ⟨"Giữ C−x và giải phương trình bậc hai. Ở độ pha loãng rất cao còn phải xét cân bằng nước.", "Retain C−x and solve the quadratic. At extreme dilution include water equilibrium too."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Ước lượng pH với Ka = 10⁻⁶, C = 0,01 M, bỏ qua hệ số hoạt độ.", "Estimate pH for Ka = 10⁻⁶ and C = 0.01 M with ideal activities."⟩, ⟨"x ≈ √(10⁻⁶ × 0.01) = 10⁻⁴ M → pH ≈ 4", "x ≈ √(10⁻⁶ × 0.01) = 10⁻⁴ M → pH ≈ 4"⟩] }]
  confusions := [⟨"Giữ C−x và giải phương trình bậc hai. Ở độ pha loãng rất cao còn phải xét cân bằng nước.", "Retain C−x and solve the quadratic. At extreme dilution include water equilibrium too."⟩]
  selfCheck := [
    { q := ⟨"Khi x không nhỏ so với C cần làm gì?", "What changes if x is not small relative to C?"⟩, a := ⟨"Giữ C−x và giải phương trình bậc hai. Ở độ pha loãng rất cao còn phải xét cân bằng nước.", "Retain C−x and solve the quadratic. At extreme dilution include water equilibrium too."⟩ },
    { q := ⟨"Ước lượng pH với Ka = 10⁻⁶, C = 0,01 M, bỏ qua hệ số hoạt độ.", "Estimate pH for Ka = 10⁻⁶ and C = 0.01 M with ideal activities."⟩, a := ⟨"x ≈ √(10⁻⁶ × 0.01) = 10⁻⁴ M → pH ≈ 4", "x ≈ √(10⁻⁶ × 0.01) = 10⁻⁴ M → pH ≈ 4"⟩ }]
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
