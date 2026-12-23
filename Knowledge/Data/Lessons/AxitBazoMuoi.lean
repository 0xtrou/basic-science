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
    statement := ⟨"Với các dung dịch nước loãng thường gặp, thang pH chạy từ 0 đến 14 (axit hay bazơ mạnh rất đậm đặc có thể hơi vượt ngoài khoảng này): pH nhỏ hơn 7 là axit, bằng 7 là trung tính (ở 25 °C), lớn hơn 7 là bazơ.",
                  "For common dilute aqueous solutions, the pH scale runs from 0 to 14 (very concentrated strong acids or bases can lie slightly outside 0–14): below 7 is acidic, 7 is neutral (at 25 °C), above 7 is basic."⟩,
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
  lead := ⟨"Nước chanh chua gắt, xà phòng trơn nhờn, nước muối mặn dịu: đứng sau ba cảm giác quen thuộc hằng ngày ấy là ba họ chất quan trọng nhất của hóa học — axit, bazơ và muối.",
           "Lemon juice tastes sharp, soap feels slippery, salt water tastes salty: behind those everyday sensations stand three cornerstone families of chemistry — acids, bases and salts."⟩
  concepts := ["axit-bazo", "muoi", "thang-ph"]
  core := [
    ⟨"Axit phân li ra ion $\\mathrm{H^+}$ khi tan trong nước (làm quỳ tím hóa đỏ); bazơ tan (kiềm) phân li ra ion $\\mathrm{OH^-}$ (làm quỳ tím hóa xanh).",
     "An acid releases $\\mathrm{H^+}$ ions in water (turning litmus red); a soluble base (alkali) releases $\\mathrm{OH^-}$ ions (turning litmus blue)."⟩,
    ⟨"Khi axit gặp bazơ, ion $\\mathrm{H^+}$ kết hợp với $\\mathrm{OH^-}$ tạo thành nước: $\\mathrm{H^+} + \\mathrm{OH^-} \\to \\mathrm{H_2O}$ (phản ứng trung hòa).",
     "When an acid meets a base, $\\mathrm{H^+}$ joins $\\mathrm{OH^-}$ to form water: $\\mathrm{H^+} + \\mathrm{OH^-} \\to \\mathrm{H_2O}$ (neutralisation)."⟩,
    ⟨"Muối gồm ion kim loại (hoặc $\\mathrm{NH_4^+}$) kết hợp với gốc axit; ví dụ muối ăn $\\mathrm{NaCl}$.",
     "A salt pairs a metal ion (or $\\mathrm{NH_4^+}$) with an acid radical; for example table salt $\\mathrm{NaCl}$."⟩,
    ⟨"Thang $\\mathrm{pH} = -\\log_{10}[\\mathrm{H^+}]$ thường chạy từ $0$ đến $14$ cho dung dịch nước loãng: nhỏ hơn $7$ là axit, bằng $7$ là trung tính (ở $25^\\circ\\mathrm{C}$), lớn hơn $7$ là bazơ.",
     "The scale $\\mathrm{pH} = -\\log_{10}[\\mathrm{H^+}]$ runs from $0$ to $14$ for common dilute aqueous solutions: below $7$ is acidic, $7$ is neutral (at $25^\\circ\\mathrm{C}$), above $7$ is basic."⟩
  ]
  sections := [
    { heading := ⟨"Axit và quỳ tím", "Acids and litmus paper"⟩
      paras := [
        ⟨"Quỳ tím là giấy thử màu tím. Khi tan trong nước, **axit** phân li và giải phóng ion $\\mathrm{H^+}$, ví dụ axit clohiđric $\\mathrm{HCl}$ hay axit sunfuric $\\mathrm{H_2SO_4}$. Dung dịch axit làm **quỳ tím hóa đỏ**.",
         "Litmus paper is a purple indicator strip. Dissolved in water, an **acid** dissociates and releases $\\mathrm{H^+}$ ions, such as hydrochloric acid $\\mathrm{HCl}$ or sulfuric acid $\\mathrm{H_2SO_4}$. Acidic solutions turn **litmus paper red**."⟩
      ]
      bullets := [
        ⟨"Nước chanh và giấm ăn có vị chua vì chứa các axit yếu.", "Lemon juice and vinegar taste sour because they contain weak acids."⟩
      ]
      table := none },
    { heading := ⟨"Bazơ (kiềm)", "Bases (alkalis)"⟩
      paras := [
        ⟨"**Bazơ** tan trong nước (gọi là **kiềm**) giải phóng ion $\\mathrm{OH^-}$, ví dụ natri hiđroxit $\\mathrm{NaOH}$ và kali hiđroxit $\\mathrm{KOH}$. Dung dịch kiềm làm **quỳ tím hóa xanh** và thường có cảm giác nhờn tay như nước xà phòng.",
         "A water-soluble **base** (an **alkali**) releases $\\mathrm{OH^-}$ ions, such as sodium hydroxide $\\mathrm{NaOH}$ and potassium hydroxide $\\mathrm{KOH}$. Alkaline solutions turn **litmus paper blue** and often feel soapy."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Trung hòa: khi axit gặp bazơ", "Neutralisation: when an acid meets a base"⟩
      paras := [
        ⟨"Khi trộn axit với bazơ, ion $\\mathrm{H^+}$ và $\\mathrm{OH^-}$ kết hợp thành phân tử nước. Đó là **phản ứng trung hòa**:",
         "When an acid and a base mix, $\\mathrm{H^+}$ and $\\mathrm{OH^-}$ combine into water. That is **neutralisation**:"⟩,
        ⟨"$\\mathrm{H^+} + \\mathrm{OH^-} \\to \\mathrm{H_2O}, \\qquad \\mathrm{HCl} + \\mathrm{NaOH} \\to \\mathrm{NaCl} + \\mathrm{H_2O}$",
         "$\\mathrm{H^+} + \\mathrm{OH^-} \\to \\mathrm{H_2O}, \\qquad \\mathrm{HCl} + \\mathrm{NaOH} \\to \\mathrm{NaCl} + \\mathrm{H_2O}$"⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Muối là gì?", "What is a salt?"⟩
      paras := [
        ⟨"**Muối** gồm ion kim loại (hoặc ion amoni $\\mathrm{NH_4^+}$) ghép với **gốc axit**, chẳng hạn $\\mathrm{NaCl}$ (muối ăn), $\\mathrm{CuSO_4}$ (đồng sunfat) hay muối axit như $\\mathrm{NaHCO_3}$ (baking soda). Cách liên kết ion trong muối ăn được giải thích ở [bài Liên kết hóa học](lesson:lien-ket-hoa-hoc).",
         "A **salt** consists of a metal ion (or ammonium $\\mathrm{NH_4^+}$) paired with an **acid radical**, such as $\\mathrm{NaCl}$ (table salt), $\\mathrm{CuSO_4}$ (copper sulfate) or an acid salt like $\\mathrm{NaHCO_3}$ (baking soda). Ionic bonding in table salt is explored in [the Chemical Bonds lesson](lesson:lien-ket-hoa-hoc)."⟩,
        ⟨"Dung dịch muối ăn $\\mathrm{NaCl}$ gần trung tính nên không làm đổi màu giấy quỳ tím.",
         "A table-salt ($\\mathrm{NaCl}$) solution is nearly neutral and leaves litmus paper unchanged."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Thang pH", "The pH scale"⟩
      paras := [
        ⟨"**pH** đo độ axit hay bazơ của dung dịch theo công thức $\\mathrm{pH} = -\\log_{10}[\\mathrm{H^+}]$, với $[\\mathrm{H^+}]$ là nồng độ mol/L của ion $\\mathrm{H^+}$ trong dung dịch loãng. Khoảng $0$ đến $14$ là thang chuẩn cho các dung dịch nước loãng thường gặp (axit mạnh hoặc bazơ mạnh rất đậm đặc có thể hơi thấp hơn $0$ hoặc vượt quá $14$). Ở $25^\\circ\\mathrm{C}$, nước tinh khiết có $\\mathrm{pH} =$ {q:ab-ph-trung-tinh}.",
         "**pH** measures acidity via $\\mathrm{pH} = -\\log_{10}[\\mathrm{H^+}]$, where $[\\mathrm{H^+}]$ is the molar concentration of $\\mathrm{H^+}$ in a dilute solution. The range $0$ to $14$ is the standard scale for common dilute aqueous solutions (very concentrated strong acids or bases can lie slightly below $0$ or above $14$). At $25^\\circ\\mathrm{C}$, pure water has $\\mathrm{pH} =$ {q:ab-ph-trung-tinh}."⟩,
        ⟨"Vì có logarit cơ số $10$, mỗi bậc pH chênh nhau đúng **$10$ lần** nồng độ $\\mathrm{H^+}$: dung dịch $\\mathrm{pH} = 3$ ($[\\mathrm{H^+}] = 10^{-3}\\,\\mathrm{mol/L}$) có nồng độ $\\mathrm{H^+}$ gấp $10$ lần dung dịch $\\mathrm{pH} = 4$ ($[\\mathrm{H^+}] = 10^{-4}\\,\\mathrm{mol/L}$).",
         "Because of the base-$10$ logarithm, every step of $1$ in pH is a **$10\\times$** change in $\\mathrm{H^+}$ concentration: a $\\mathrm{pH} = 3$ solution ($[\\mathrm{H^+}] = 10^{-3}\\,\\mathrm{mol/L}$) has $10$ times more $\\mathrm{H^+}$ per litre than a $\\mathrm{pH} = 4$ solution ($[\\mathrm{H^+}] = 10^{-4}\\,\\mathrm{mol/L}$)."⟩,
        ⟨"Ở $25^\\circ\\mathrm{C}$, nước luôn giữ tích $[\\mathrm{H^+}][\\mathrm{OH^-}] = 10^{-14}\\,(\\mathrm{mol/L})^2$. Trong nước tinh khiết, $[\\mathrm{H^+}] = [\\mathrm{OH^-}] = 10^{-7}\\,\\mathrm{mol/L}$ nên không bên nào trội hơn và nước trung tính.",
         "At $25^\\circ\\mathrm{C}$, water always satisfies $[\\mathrm{H^+}][\\mathrm{OH^-}] = 10^{-14}\\,(\\mathrm{mol/L})^2$. Pure water has $[\\mathrm{H^+}] = [\\mathrm{OH^-}] = 10^{-7}\\,\\mathrm{mol/L}$, so neither ion dominates and water is neutral."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"$\\mathrm{pH} = 7$ không có nghĩa là “không có ion”. Nước tinh khiết vẫn có $\\mathrm{H^+}$ và $\\mathrm{OH^-}$ ở nồng độ $10^{-7}\\,\\mathrm{mol/L}$, chỉ là hai loại bằng nhau.",
     "$\\mathrm{pH} = 7$ does not mean “no ions”. Pure water still holds $\\mathrm{H^+}$ and $\\mathrm{OH^-}$ at $10^{-7}\\,\\mathrm{mol/L}$ each, simply in equal balance."⟩,
    ⟨"Axit không phải lúc nào cũng gây bỏng: nước chanh, giấm ăn là dung dịch axit yếu. Ngược lại, cả axit mạnh lẫn kiềm mạnh đậm đặc đều ăn mòn da rất nguy hiểm.",
     "Acids are not always dangerous: lemon juice and vinegar are dilute weak acids. Conversely, both concentrated strong acids and concentrated strong bases can cause severe burns."⟩,
    ⟨"Trung hòa không làm các chất “biến mất”: $\\mathrm{H^+}$ và $\\mathrm{OH^-}$ hóa thành nước $\\mathrm{H_2O}$, còn các ion $\\mathrm{Na^+}$ và $\\mathrm{Cl^-}$ vẫn ở lại trong cốc thành nước muối.",
     "Neutralisation does not make substances “vanish”: $\\mathrm{H^+}$ and $\\mathrm{OH^-}$ form water $\\mathrm{H_2O}$, while $\\mathrm{Na^+}$ and $\\mathrm{Cl^-}$ remain in the beaker as salt water."⟩
  ]
  selfCheck := [
    { q := ⟨"Trộn dung dịch $\\mathrm{HCl}$ với $\\mathrm{NaOH}$ thu được những chất nào?",
            "What do $\\mathrm{HCl}$ and $\\mathrm{NaOH}$ produce when mixed?"⟩,
      a := ⟨"Muối ăn $\\mathrm{NaCl}$ và nước $\\mathrm{H_2O}$: $\\mathrm{HCl} + \\mathrm{NaOH} \\to \\mathrm{NaCl} + \\mathrm{H_2O}$.",
            "Table salt $\\mathrm{NaCl}$ and water $\\mathrm{H_2O}$: $\\mathrm{HCl} + \\mathrm{NaOH} \\to \\mathrm{NaCl} + \\mathrm{H_2O}$."⟩ },
    { q := ⟨"Dung dịch $\\mathrm{pH} = 3$ có nồng độ $\\mathrm{H^+}$ lớn gấp bao nhiêu lần dung dịch $\\mathrm{pH} = 5$?",
            "How many times higher is the $\\mathrm{H^+}$ concentration at $\\mathrm{pH} = 3$ than at $\\mathrm{pH} = 5$?"⟩,
      a := ⟨"Chênh $2$ bậc pH nên gấp $10^2 = 100$ lần ($10^{-3}$ so với $10^{-5}\\,\\mathrm{mol/L}$).",
            "A gap of $2$ pH units means $10^2 = 100$ times higher ($10^{-3}$ versus $10^{-5}\\,\\mathrm{mol/L}$)."⟩ },
    { q := ⟨"Nhúng giấy quỳ tím vào nước muối ăn ($\\mathrm{NaCl}$), giấy quỳ có đổi màu không?",
            "If you dip litmus paper into table-salt water ($\\mathrm{NaCl}$), does it change colour?"⟩,
      a := ⟨"Không. Dung dịch $\\mathrm{NaCl}$ gần trung tính nên quỳ tím giữ nguyên màu tím.",
            "No. An $\\mathrm{NaCl}$ solution is nearly neutral, so the litmus stays purple."⟩ }
  ]
  scene := {
    alt := ⟨"Thêm giọt axit (H⁺) và bazơ (OH⁻) vào cốc nước: chúng kết hợp thành nước, còn giấy quỳ đổi màu theo pH.",
           "Acid (H⁺) and base (OH⁻) drops go into a beaker: they join into water, and the litmus strip changes colour with pH."⟩
    altLong := ⟨"Một cốc nước hình trụ. Hai thanh trượt thêm dung dịch axit HCl và bazơ NaOH theo mL. Hạt đỏ là H⁺, hạt xanh là OH⁻; khi gặp nhau chúng thành hạt nước xám. Hạt cam và tím là Na⁺ và Cl⁻. Giấy quỳ bên cạnh đổi màu theo pH.",
               "A cylindrical beaker of water. Two sliders add HCl acid and NaOH base solutions, in mL. Red dots are H⁺, blue dots are OH⁻; when they meet they become grey water molecules. Orange and purple dots are Na⁺ and Cl⁻. A litmus strip beside the beaker changes colour with the pH."⟩
    caption := ⟨"Cốc có sẵn {q:ab-the-tich-nuoc} nước tinh khiết. Kéo hai thanh trượt để thêm $\\mathrm{HCl}$ và $\\mathrm{NaOH}$ ({q:ab-nong-do-hcl} mỗi loại). $\\mathrm{pH}$ tính đúng theo $\\mathrm{pH} = -\\log_{10}[\\mathrm{H^+}]$ từ lượng ion còn dư; số hạt vẽ thu nhỏ tỉ lệ $30$ hạt mỗi milimol.",
               "The beaker starts with {q:ab-the-tich-nuoc} of pure water. Drag the sliders to add $\\mathrm{HCl}$ and $\\mathrm{NaOH}$ ({q:ab-nong-do-hcl} each). $\\mathrm{pH}$ is computed from $\\mathrm{pH} = -\\log_{10}[\\mathrm{H^+}]$ using the real leftover ions; particles are scaled at $30$ per millimole."⟩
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
