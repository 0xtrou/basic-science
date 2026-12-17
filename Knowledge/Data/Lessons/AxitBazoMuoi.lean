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
  lead := ⟨"Kiểm tra tỉ lệ phân ly với nồng độ ban đầu một phần mười mol trên lít và hằng số axit mười mũ âm năm.", "Check the dissociated fraction for an initial tenth of a mole per litre and acid constant ten to the negative fifth."⟩
  concepts := ["axit-bazo", "muoi", "thang-ph"]
  core := [
    ⟨"Xét axit yếu đơn chức trong nước, bỏ qua tự phân ly của nước và lấy hệ số hoạt độ bằng một. Dùng nồng độ chuẩn một mol trên lít để hoạt độ không thứ nguyên.", "Consider a weak monoprotic acid in water. Neglect water autoionization and take activity coefficients as unity. Normalize concentrations by one mole per litre to obtain dimensionless activities."⟩,
    ⟨"$K_a=\\frac{a_{\\mathrm H^+}a_{\\mathrm A^-}}{a_{\\mathrm{HA}}}\\approx\\frac{x^2}{c^\\circ(C-x)}$", "$K_a=\\frac{a_{\\mathrm H^+}a_{\\mathrm A^-}}{a_{\\mathrm{HA}}}\\approx\\frac{x^2}{c^\\circ(C-x)}$"⟩,
    ⟨"$\\mathrm{pH}=-\\log_{10}a_{\\mathrm H^+},\\quad x\\approx\\sqrt{K_a c^\\circ C}$", "$\\mathrm{pH}=-\\log_{10}a_{\\mathrm H^+},\\quad x\\approx\\sqrt{K_a c^\\circ C}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Cân bằng hóa học và logarit", "**Prerequisites** · Chemical equilibrium and logarithms"⟩, ⟨"Độ phân ly của axit yếu phụ thuộc nồng độ. Muốn liên hệ với pH cần phân biệt hoạt độ và nồng độ.", "Weak acid dissociation depends on concentration. Connecting it to pH requires distinguishing activity from concentration."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$C$ là nồng độ axit ban đầu. $x$ là nồng độ proton cân bằng.", "$C$ denotes initial acid concentration. $x$ denotes equilibrium proton concentration."⟩,
      ⟨"$x^2+K_a c^\\circ x-K_a c^\\circ C=0$", "$x^2+K_a c^\\circ x-K_a c^\\circ C=0$"⟩,
      ⟨"Nồng độ proton phải nhỏ so với nồng độ axit ban đầu để dùng căn gần đúng. Nếu không, giữ mẫu số đầy đủ. Ở độ pha loãng rất cao phải xét cân bằng nước.", "Proton concentration must be small relative to initial acid concentration for the square-root approximation. Otherwise retain the full denominator. At extreme dilution include water equilibrium."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$K_a=10^{-6},\\ C=0.01\\,\\mathrm{mol/L}$", "$K_a=10^{-6},\\ C=0.01\\,\\mathrm{mol/L}$"⟩,
      ⟨"$a_{\\mathrm H^+}\\approx\\sqrt{10^{-6}(0.01)}=10^{-4}$", "$a_{\\mathrm H^+}\\approx\\sqrt{10^{-6}(0.01)}=10^{-4}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Pha giấm với nước để làm nước trộn salad không làm pH tăng theo tỉ lệ pha. Trong gần đúng axit yếu loãng, pha loãng giấm 100 lần làm pH tăng khoảng một đơn vị.", "Diluting vinegar for salad dressing changes pH nonlinearly. In the dilute weak-acid approximation, a hundredfold dilution raises pH by about one unit."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Thảo luận mối liên hệ giữa pH và phương trình Henderson–Hasselbalch cho hệ đệm.", "Discusses pH and the Henderson–Hasselbalch relation for buffers."⟩] }]
  confusions := [⟨"Mô phỏng trung hòa axit mạnh không dùng gần đúng phân ly yếu của ví dụ.", "The strong-acid neutralization simulation does not use this weak-acid approximation."⟩]
  selfCheck := [
    { q := ⟨"Kiểm tra tỉ lệ phân ly với nồng độ ban đầu một phần mười mol trên lít và hằng số axit mười mũ âm năm.", "Check the dissociated fraction for an initial tenth of a mole per litre and acid constant ten to the negative fifth."⟩, a := ⟨"$x/C\\approx\\sqrt{10^{-5}/0.1}=0.01$", "$x/C\\approx\\sqrt{10^{-5}/0.1}=0.01$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$-\\log_{10}(10^{-4})=4$", "$-\\log_{10}(10^{-4})=4$"⟩ }]
  scene := {
    alt := ⟨"Thêm giọt axit (H⁺) và bazơ (OH⁻) vào cốc nước: chúng kết hợp thành nước, còn giấy quỳ đổi màu theo pH.",
           "Acid (H⁺) and base (OH⁻) drops go into a beaker: they join into water, and the litmus strip changes colour with pH."⟩
    altLong := ⟨"Một cốc nước hình trụ. Hai thanh trượt thêm dung dịch axit HCl và bazơ NaOH theo mL. Hạt đỏ là H⁺, hạt xanh là OH⁻; khi gặp nhau chúng thành hạt nước xám. Hạt cam và tím là Na⁺ và Cl⁻. Giấy quỳ bên cạnh đổi màu theo pH.",
               "A cylindrical beaker of water. Two sliders add HCl acid and NaOH base solutions, in mL. Red dots are H⁺, blue dots are OH⁻; when they meet they become grey water molecules. Orange and purple dots are Na⁺ and Cl⁻. A litmus strip beside the beaker changes colour with the pH."⟩
    caption := ⟨"So sánh sự trung hòa axit mạnh và bazơ mạnh trong cốc với cân bằng axit yếu trong bài.", "Compare the strong acid–base neutralization in the beaker with weak-acid equilibrium in the text."⟩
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
