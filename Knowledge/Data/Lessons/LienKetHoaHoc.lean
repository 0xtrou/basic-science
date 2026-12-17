import Knowledge.Basic
namespace Knowledge.Data.LienKetHoaHoc
open Knowledge

/-- Facts of lesson `lien-ket-hoa-hoc`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "lk-bat-tu", concept := "lien-ket-ion",
    statement := ⟨"Các nguyên tử liên kết để lớp electron ngoài cùng có 8 electron (riêng H và He là 2) như khí hiếm: đây là quy tắc bát tử, một xu hướng chứ không phải luật tuyệt đối.",
                  "Atoms bond so that the outer shell holds 8 electrons (2 for H and He) like a noble gas: the octet rule, a tendency rather than a strict law."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-ion-dinh-nghia", concept := "lien-ket-ion",
    statement := ⟨"Liên kết ion thường tạo giữa kim loại và phi kim: kim loại nhường electron thành ion dương, phi kim nhận electron thành ion âm, hai ion trái dấu hút nhau bằng lực hút tĩnh điện.",
                  "An ionic bond often forms between a metal and a non-metal: the metal gives away electrons and becomes a positive ion, the non-metal takes them and becomes a negative ion, and the opposite charges attract."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-nacl-vi-du", concept := "lien-ket-ion",
    statement := ⟨"Na (2, 8, 1) nhường 1 electron thành Na⁺ (2, 8); Cl (2, 8, 7) nhận 1 electron thành Cl⁻ (2, 8, 8).",
                  "Na (2, 8, 1) gives one electron and becomes Na⁺ (2, 8); Cl (2, 8, 7) takes it and becomes Cl⁻ (2, 8, 8)."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-nacl-tinh-the", concept := "lien-ket-ion",
    statement := ⟨"NaCl rắn là tinh thể gồm rất nhiều ion Na⁺ và Cl⁻ xen kẽ, không có phân tử NaCl riêng lẻ.",
                  "Solid NaCl is a crystal of countless Na⁺ and Cl⁻ ions side by side; there is no separate NaCl molecule."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-nacl-nong-chay", concept := "lien-ket-ion",
    statement := ⟨"NaCl nóng chảy ở khoảng 801 °C.",
                  "Sodium chloride melts at about 801 °C."⟩,
    quantity := some ⟨801, 0, "°C"⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-nacl-dan-dien", concept := "lien-ket-ion",
    statement := ⟨"NaCl rắn không dẫn điện vì các ion bị giữ cố định; khi nóng chảy hoặc tan trong nước, các ion di chuyển tự do nên dẫn điện.",
                  "Solid NaCl does not conduct because its ions are held in place; melted or dissolved in water the ions move freely, so it conducts."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-cht-dinh-nghia", concept := "lien-ket-cong-hoa-tri",
    statement := ⟨"Liên kết cộng hóa trị tạo giữa các nguyên tử phi kim bằng cách dùng chung các cặp electron.",
                  "A covalent bond forms between non-metal atoms that share pairs of electrons."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-h2o", concept := "lien-ket-cong-hoa-tri",
    statement := ⟨"Trong H₂O, O (2, 6) dùng chung 2 cặp electron với 2 nguyên tử H: O đủ 8 electron ngoài cùng, mỗi H đủ 2.",
                  "In H₂O, O (2, 6) shares 2 pairs of electrons with 2 H atoms: O gets 8 outer electrons, each H gets 2."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-nuoc-goc", concept := "lien-ket-cong-hoa-tri",
    statement := ⟨"Phân tử nước có dạng gấp khúc, góc liên kết khoảng 104,5°.",
                  "A water molecule is bent, with a bond angle of about 104.5°."⟩,
    quantity := some ⟨1045, -1, "°"⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-doi-ba", concept := "lien-ket-cong-hoa-tri",
    statement := ⟨"Phân tử O₂ có liên kết đôi (dùng chung 2 cặp electron), phân tử N₂ có liên kết ba (3 cặp).",
                  "O₂ has a double bond (2 shared pairs); N₂ has a triple bond (3 pairs)."⟩,
    sources := [{ subject := .hoa, lop := 10 }] }
]

/-- Lesson `lien-ket-hoa-hoc` (Bài 3, môn Hóa học, giai đoạn 1). -/
def lesson : Option Lesson := some {
  slug := "lien-ket-hoa-hoc"
  description := ⟨"Obitan phân tử và bậc liên kết. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Molecular orbitals and bond order. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Ion hóa phân tử hydro từ trạng thái cơ bản làm đổi bậc liên kết ra sao?", "How does ionizing ground-state molecular hydrogen affect bond order?"⟩
  concepts := ["lien-ket-ion", "lien-ket-cong-hoa-tri"]
  core := [
    ⟨"Kết hợp hai obitan nguyên tử tương đương cùng quy ước pha để tạo trạng thái đối xứng và phản đối xứng. Hằng số chuẩn hóa phụ thuộc độ xen phủ.", "Combine equivalent atomic orbitals with matched phase conventions into symmetric and antisymmetric states. Normalization depends on overlap."⟩,
    ⟨"$\\psi_\\pm=\\frac{\\phi_A\\pm\\phi_B}{\\sqrt{2(1\\pm S)}}$", "$\\psi_\\pm=\\frac{\\phi_A\\pm\\phi_B}{\\sqrt{2(1\\pm S)}}$"⟩,
    ⟨"$\\mathrm{BO}=\\frac{N_{\\rm b}-N_{\\rm a}}2$", "$\\mathrm{BO}=\\frac{N_{\\rm b}-N_{\\rm a}}2$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Hàm sóng và nguyên lý chồng chập", "**Prerequisites** · Wavefunctions and superposition"⟩, ⟨"Một cặp electron không giải thích được mọi liên kết. Cần đếm mức chiếm của cả obitan phản liên kết.", "Electron pairs alone cannot explain every bond. Antibonding occupations also matter."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$S$ là tích phân xen phủ của hai obitan thực đã chuẩn hóa. $N_{\\rm b},N_{\\rm a}$ là số electron liên kết và phản liên kết.", "$S$ denotes overlap of the normalized real orbitals. $N_{\\rm b},N_{\\rm a}$ denotes bonding and antibonding populations."⟩,
      ⟨"$S=\\int\\phi_A(\\mathbf r)\\phi_B(\\mathbf r)\\,d^3r$", "$S=\\int\\phi_A(\\mathbf r)\\phi_B(\\mathbf r)\\,d^3r$"⟩,
      ⟨"Với hai obitan nguyên tử 1s, tổ hợp cùng pha tăng mật độ giữa hai hạt nhân. Lấy số electron liên kết trừ số phản liên kết để ước lượng bậc liên kết, không suy ra trực tiếp năng lượng phân ly.", "For two atomic 1s orbitals the in-phase combination builds density between nuclei. Bonding minus antibonding occupancy estimates bond order but does not directly give dissociation energy."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$N_{\\rm b}=8,\\ N_{\\rm a}=4$", "$N_{\\rm b}=8,\\ N_{\\rm a}=4$"⟩,
      ⟨"$\\mathrm{BO}=(8-4)/2=2$", "$\\mathrm{BO}=(8-4)/2=2$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Oxy trong không khí có hai electron độc thân ở obitan phản liên kết. Chúng làm oxy bị hút yếu vào vùng từ trường mạnh, tính chất được dùng trong một số máy phân tích oxy.", "Oxygen in air has two unpaired electrons in antibonding orbitals. Its weak attraction toward stronger magnetic fields lets some oxygen analysers measure the oxygen content of air."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Phân tích liên kết một và ba electron, những trường hợp vượt ngoài mô hình cặp đơn giản.", "Examines one- and three-electron bonds beyond simple pairing."⟩] }]
  confusions := [⟨"Không coi mọi cặp electron trong phân tử là cặp liên kết.", "Not every electron pair in a molecule contributes to bonding."⟩]
  selfCheck := [
    { q := ⟨"Ion hóa phân tử hydro từ trạng thái cơ bản làm đổi bậc liên kết ra sao?", "How does ionizing ground-state molecular hydrogen affect bond order?"⟩, a := ⟨"$\\mathrm{BO}(\\mathrm H_2)=1,\\quad\\mathrm{BO}(\\mathrm H_2^+)=1/2$", "$\\mathrm{BO}(\\mathrm H_2)=1,\\quad\\mathrm{BO}(\\mathrm H_2^+)=1/2$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\Delta\\mathrm{BO}=(0-1)/2$", "$\\Delta\\mathrm{BO}=(0-1)/2$"⟩ }]
  scene := {
    alt := ⟨"Hai mô hình: Na nhường electron cho Cl để tạo ion, hoặc O dùng chung electron với hai H.",
           "Two models: Na hands an electron to Cl to form ions, or O shares electrons with two H atoms."⟩
    altLong := ⟨"Chế độ liên kết ion: Na và Cl tiến lại gần nhau, Na đưa một electron cho Cl, rồi hai ion trái dấu hút nhau. Chế độ cộng hóa trị: O ở giữa, hai nguyên tử H tiến vào, và các cặp electron dùng chung hiện ra giữa chúng. Thanh trượt chạy tiến trình từ 0 đến 100 phần trăm.",
               "Ionic mode: Na and Cl move closer, Na gives one electron to Cl, and the two opposite ions attract. Covalent mode: O sits in the middle, two H atoms move in, and shared electron pairs appear between them. The slider runs the process from 0 to 100 percent."⟩
    caption := ⟨"Chọn loại liên kết, rồi kéo thanh trượt để xem từng bước.",
               "Choose a type of bond, then drag the slider to see each step."⟩
    data := []
    facts := ["lk-nuoc-goc"]
    labels := [
      { key := "mode-label", text := ⟨"Loại liên kết", "Type of bond"⟩ },
      { key := "mode-ion", text := ⟨"Liên kết ion: NaCl", "Ionic bond: NaCl"⟩ },
      { key := "mode-cov", text := ⟨"Cộng hóa trị: H₂O", "Covalent bond: H₂O"⟩ },
      { key := "progress-label", text := ⟨"Tiến trình", "Progress"⟩ },
      { key := "ro-phase", text := ⟨"Điều đang xảy ra", "What is happening"⟩ },
      { key := "lbl-attract", text := ⟨"lực hút tĩnh điện", "electrostatic attraction"⟩ },
      { key := "ion-p1", text := ⟨"Na (2, 8, 1) và Cl (2, 8, 7) lại gần nhau.", "Na (2, 8, 1) and Cl (2, 8, 7) move closer."⟩ },
      { key := "ion-p2", text := ⟨"Na nhường 1 electron cho Cl.", "Na hands one electron to Cl."⟩ },
      { key := "ion-p3", text := ⟨"Na⁺ (2, 8) và Cl⁻ (2, 8, 8) hút nhau bằng lực hút tĩnh điện: đó là liên kết ion.", "Na⁺ (2, 8) and Cl⁻ (2, 8, 8) attract each other: that is an ionic bond."⟩ },
      { key := "cov-p1", text := ⟨"Mỗi nguyên tử H cần thêm 1 electron, O (2, 6) cần thêm 2.", "Each H needs one more electron, O (2, 6) needs two."⟩ },
      { key := "cov-p2", text := ⟨"Các nguyên tử bắt đầu dùng chung electron.", "The atoms start sharing electrons."⟩ },
      { key := "cov-p3", text := ⟨"H₂O: 2 cặp electron dùng chung. O có 8 electron ngoài cùng, mỗi H có 2: đó là liên kết cộng hóa trị.", "H₂O: 2 shared pairs. O has 8 outer electrons, each H has 2: a covalent bond."⟩ }
    ]
  }
}

end Knowledge.Data.LienKetHoaHoc
