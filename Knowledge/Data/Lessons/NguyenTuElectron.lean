import Knowledge.Basic
namespace Knowledge.Data.NguyenTuElectron
open Knowledge

/-- Facts of lesson `nguyen-tu-electron`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "nt-cau-tao", concept := "nguyen-tu",
    statement := ⟨"Nguyên tử gồm hạt nhân (proton mang điện dương; phần lớn hạt nhân còn có nơtron không mang điện) và các electron mang điện âm ở lớp vỏ.",
                  "An atom has a nucleus (protons are positive; most nuclei also contain neutrons, which have no charge) and negatively charged electrons around it."⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "nt-trung-hoa", concept := "nguyen-tu",
    statement := ⟨"Nguyên tử trung hòa về điện: số proton bằng số electron.",
                  "An atom is electrically neutral: it has as many protons as electrons."⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "nt-so-hieu", concept := "nguyen-tu",
    statement := ⟨"Số proton chính là số hiệu nguyên tử Z và quyết định nguyên tố: Z = 11 là natri, Z = 17 là clo.",
                  "The number of protons is the atomic number Z and decides the element: Z = 11 is sodium, Z = 17 is chlorine."⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "nt-ti-so-khoi-luong", concept := "nguyen-tu",
    statement := ⟨"Một proton hay một nơtron nặng hơn một electron khoảng 1836 lần, nên khối lượng nguyên tử gần như nằm hết ở hạt nhân.",
                  "A proton or neutron is about 1836 times heavier than an electron, so almost all of an atom's mass sits in the nucleus."⟩,
    quantity := some ⟨1836, 0, ""⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "nt-duong-kinh", concept := "nguyen-tu",
    statement := ⟨"Đường kính nguyên tử cỡ 10⁻¹⁰ m; hạt nhân nhỏ hơn nguyên tử từ chục nghìn đến trăm nghìn lần, nên phần lớn nguyên tử là khoảng trống.",
                  "An atom is about 10⁻¹⁰ m across; the nucleus is tens of thousands of times smaller, so most of an atom is empty space."⟩,
    quantity := some ⟨1, -10, "m"⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "el-xep-lop", concept := "electron-lop",
    statement := ⟨"Electron xếp thành từng lớp. Với 18 nguyên tố đầu: lớp 1 chứa tối đa 2 electron, lớp 2 tối đa 8, lớp 3 tối đa 8.",
                  "Electrons sit in shells. For the first 18 elements: shell 1 holds at most 2, shell 2 at most 8, shell 3 at most 8."⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "el-ngoai-cung", concept := "electron-lop",
    statement := ⟨"Số electron ở lớp ngoài cùng quyết định tính chất hóa học của nguyên tử.",
                  "The electrons in the outer shell decide an atom's chemical behaviour."⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "el-vi-du", concept := "electron-lop",
    statement := ⟨"Na có 11 electron xếp 2, 8, 1; Cl có 17 electron xếp 2, 8, 7; Ar có 18 electron xếp 2, 8, 8.",
                  "Na has 11 electrons arranged 2, 8, 1; Cl has 17 arranged 2, 8, 7; Ar has 18 arranged 2, 8, 8."⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "ion-dinh-nghia", concept := "ion",
    statement := ⟨"Nguyên tử mất electron thành ion dương, nhận electron thành ion âm; số proton không đổi.",
                  "An atom that loses electrons becomes a positive ion, one that gains electrons becomes a negative ion; the proton count never changes."⟩,
    sources := [{ subject := .hoa, lop := 8 }] }
]

/-- Lesson `nguyen-tu-electron` (Bài 1, môn Hóa học, giai đoạn 1). -/
def lesson : Option Lesson := some {
  slug := "nguyen-tu-electron"
  description := ⟨"Ion một electron và điện tích hạt nhân. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "One-electron ions and nuclear charge. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Tìm năng lượng photon khi ion heli một electron chuyển từ mức hai xuống mức một.", "Find the photon energy when singly ionized helium drops from level two to level one."⟩
  concepts := ["nguyen-tu", "electron-lop", "ion"]
  core := [
    ⟨"Với ion một electron, dùng thế Coulomb của hạt nhân điểm và bỏ qua chuyển động hạt nhân. Mốc năng lượng là electron tự do ở vô cực.", "For a one-electron ion use the potential of a point nucleus and neglect nuclear motion. Energy is zero for a free electron at infinity."⟩,
    ⟨"$V(r)=-\\frac{Ze^2}{4\\pi\\epsilon_0r}$", "$V(r)=-\\frac{Ze^2}{4\\pi\\epsilon_0r}$"⟩,
    ⟨"$E_n\\approx-13.6\\frac{Z^2}{n^2}\\,\\mathrm{eV}$", "$E_n\\approx-13.6\\frac{Z^2}{n^2}\\,\\mathrm{eV}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Thế năng điện và mức năng lượng", "**Prerequisites** · Electric potential energy and energy levels"⟩, ⟨"Các vạch phổ rời rạc đặt ra câu hỏi vì sao nguyên tử chỉ trao đổi một số mức năng lượng.", "Discrete spectral lines raised the question of why atoms exchange only certain energies."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$Z$ là số proton. $n$ là số lượng tử chính.", "$Z$ denotes proton number. $n$ denotes principal quantum number."⟩,
      ⟨"$E_{\\rm bind}=0-E_n$", "$E_{\\rm bind}=0-E_n$"⟩,
      ⟨"Điện tích hạt nhân lớn hơn làm bán kính đặc trưng giảm và độ lớn năng lượng liên kết tăng. Nguyên tử trung hòa nhiều electron còn có tương tác đẩy giữa các electron.", "Increasing nuclear charge shrinks the characteristic radius and increases binding energy. Neutral many-electron atoms also have electron repulsion."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\mathrm{He}^+,\\quad Z=2,\\ n=2$", "$\\mathrm{He}^+,\\quad Z=2,\\ n=2$"⟩,
      ⟨"$E_2=-13.6\\frac{2^2}{2^2}\\,\\mathrm{eV}=-13.6\\,\\mathrm{eV}$", "$E_2=-13.6\\frac{2^2}{2^2}\\,\\mathrm{eV}=-13.6\\,\\mathrm{eV}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Đèn quảng cáo chứa khí khác nhau phát màu khác nhau vì mỗi nguyên tử có các mức năng lượng riêng. Mô hình một electron giải thích nguồn gốc vạch sáng, còn phổ neon cần tính thêm tương tác nhiều electron.", "Gas signs glow in different colours because each atom has its own energy levels. The one-electron model illustrates spectral lines, while neon requires a treatment of interacting electrons."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Bohr gắn trạng thái dừng với chuyển mức phát xạ trong mô hình nguyên tử sơ khai.", "Bohr connected stationary states with radiative transitions in an early atomic model."⟩] }]
  confusions := [⟨"Mô hình lớp electron trung hòa trong hình không phải phổ của ion một electron.", "The neutral shell illustration is distinct from the single-electron ion spectrum."⟩]
  selfCheck := [
    { q := ⟨"Tìm năng lượng photon khi ion heli một electron chuyển từ mức hai xuống mức một.", "Find the photon energy when singly ionized helium drops from level two to level one."⟩, a := ⟨"$E_\\gamma=13.6(2^2)(1-1/4)\\,\\mathrm{eV}=40.8\\,\\mathrm{eV}$", "$E_\\gamma=13.6(2^2)(1-1/4)\\,\\mathrm{eV}=40.8\\,\\mathrm{eV}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$E_1(2)/E_1(1)=2^2$", "$E_1(2)/E_1(1)=2^2$"⟩ }]
  scene := {
    alt := ⟨"Mô hình nguyên tử: hạt nhân ở giữa, các electron chạy trên ba lớp vòng quanh.",
           "Atom model: a nucleus in the middle with electrons moving on three shells around it."⟩
    altLong := ⟨"Hạt nhân ở giữa gồm proton màu đỏ và nơtron màu xám. Ba vòng mờ là ba lớp electron, electron màu xanh chạy trên các vòng. Thanh trượt đổi số proton Z; ba nút chọn trung hòa, mất hoặc nhận 1 electron.",
               "The nucleus in the middle has red protons and grey neutrons. Three faint rings are the electron shells, with blue electrons moving on them. The slider changes the proton count Z; three buttons choose neutral, losing or gaining one electron."⟩
    caption := ⟨"Kéo để xoay. Hạt nhân được vẽ to hơn thật rất nhiều để dễ nhìn. Thử đổi Z từ 1 đến 18 và xem các lớp electron đầy dần: 2, rồi 8, rồi 8.",
               "Drag to rotate. The nucleus is drawn much larger than it really is, so it is easier to see. Try Z from 1 to 18 and watch the electron shells fill: 2, then 8, then 8."⟩
    data := ["elements"]
    labels := [
      { key := "slider-z", text := ⟨"Số proton Z", "Number of protons Z"⟩ },
      { key := "mode-label", text := ⟨"Trạng thái", "State"⟩ },
      { key := "mode-neutral", text := ⟨"Trung hòa", "Neutral"⟩ },
      { key := "mode-lose", text := ⟨"Mất 1 electron", "Lose 1 electron"⟩ },
      { key := "mode-gain", text := ⟨"Nhận 1 electron", "Gain 1 electron"⟩ },
      { key := "ro-element", text := ⟨"Nguyên tố", "Element"⟩ },
      { key := "ro-particles", text := ⟨"Hạt", "Particles"⟩ },
      { key := "ro-shells", text := ⟨"Lớp electron", "Electron shells"⟩ },
      { key := "ro-charge", text := ⟨"Điện tích", "Charge"⟩ },
      { key := "fmt-element", text := ⟨"{symbol} ({name}), Z: {z}", "{symbol} ({name}), Z: {z}"⟩ },
      { key := "fmt-particles", text := ⟨"{p} proton, {n} nơtron, {e} electron", "{p} protons, {n} neutrons, {e} electrons"⟩ },
      { key := "fmt-no-electrons", text := ⟨"không có electron", "no electrons"⟩ },
      { key := "fmt-neutral", text := ⟨"trung hòa (0)", "neutral (0)"⟩ },
      { key := "fmt-cation", text := ⟨"ion dương (+{c})", "positive ion (+{c})"⟩ },
      { key := "fmt-anion", text := ⟨"ion âm (−{c})", "negative ion (−{c})"⟩ },
      { key := "lbl-nucleus", text := ⟨"Hạt nhân (proton + nơtron)", "Nucleus (protons + neutrons)"⟩ },
      { key := "lbl-electron", text := ⟨"electron", "electron"⟩ }
    ]
  }
}

end Knowledge.Data.NguyenTuElectron
