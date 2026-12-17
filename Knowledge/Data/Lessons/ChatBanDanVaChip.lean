import Knowledge.Basic
namespace Knowledge.Data.ChatBanDanVaChip
open Knowledge

/-- Facts of lesson `chat-ban-dan-va-chip`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "cbd-phan-loai", concept := "chat-ban-dan",
    statement := ⟨"Chất bán dẫn dẫn điện kém hơn kim loại nhiều nhưng khá hơn chất cách điện nhiều.",
                  "A semiconductor conducts far worse than a metal but far better than an insulator."⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "cbd-rho-kl", concept := "chat-ban-dan",
    statement := ⟨"Kim loại: điện trở suất cỡ {q:cbd-rho-kl} (ví dụ đồng: {q:rho-cu}).",
                  "Metals: resistivity around {q:cbd-rho-kl} (copper: {q:rho-cu})."⟩,
    quantity := some ⟨1, -8, "Ω·m"⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "cbd-rho-si", concept := "chat-ban-dan",
    statement := ⟨"Silic tinh khiết: điện trở suất cỡ {q:cbd-rho-si}.",
                  "Pure silicon: resistivity around {q:cbd-rho-si}."⟩,
    quantity := some ⟨1, 3, "Ω·m"⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "cbd-rho-cd", concept := "chat-ban-dan",
    statement := ⟨"Thủy tinh, cao su: điện trở suất cỡ {q:cbd-rho-cd} trở lên.",
                  "Glass, rubber: resistivity around {q:cbd-rho-cd} and above."⟩,
    quantity := some ⟨1, 10, "Ω·m"⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "cbd-si-z", concept := "chat-ban-dan",
    statement := ⟨"Số hiệu nguyên tử của silic (Z) là {q:cbd-si-z}.",
                  "The atomic number of silicon (Z) is {q:cbd-si-z}."⟩,
    quantity := some ⟨14, 0, ""⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "cbd-si-vo", concept := "chat-ban-dan",
    statement := ⟨"Silic có các lớp electron 2, 8, 4: lớp ngoài cùng có 4 electron, nằm ở nhóm IVA, chu kì 3.",
                  "Silicon has electron shells 2, 8, 4: four outer electrons, group IVA, period 3."⟩,
    sources := [{ subject := .ly, lop := 11 }, { subject := .hoa, lop := 10 }] },
  { id := "cbd-nhiet", concept := "chat-ban-dan",
    statement := ⟨"Khi nóng lên, bán dẫn tinh khiết dẫn điện tốt hơn (kim loại thì ngược lại, dẫn điện kém đi).",
                  "When warmed, a pure semiconductor conducts better (a metal does the opposite and conducts worse)."⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "cbd-pha-tap", concept := "chat-ban-dan",
    statement := ⟨"Pha tạp là trộn rất ít nguyên tử khác vào silic. Pha phôtpho (5 electron ngoài cùng) cho loại n: dư một electron tự do. Pha bo (3 electron ngoài cùng) cho loại p: thiếu một electron, tạo ra một “lỗ trống”.",
                  "Doping means mixing a tiny amount of another atom into silicon. Phosphorus (5 outer electrons) gives n-type: one extra free electron. Boron (3 outer electrons) gives p-type: one electron short, which leaves a “hole”."⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "chip-diot", concept := "chip",
    statement := ⟨"Ghép loại p với loại n tạo thành mối nối p-n, chủ yếu chỉ cho dòng điện đi một chiều (đi-ốt); dòng ngược rất nhỏ trước khi đánh thủng.",
                  "Joining p-type to n-type makes a p-n junction that mainly lets current pass one way (a diode); the reverse current is very small until breakdown."⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "chip-tran", concept := "chip",
    statement := ⟨"Tranzito là một công tắc cực nhỏ, dùng điện để đóng hoặc ngắt dòng điện.",
                  "A transistor is a tiny switch that uses electricity to turn current on or off."⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "chip-ty", concept := "chip",
    statement := ⟨"Nhiều con chip hiện đại chứa hàng tỉ tranzito.",
                  "Many modern chips hold billions of transistors."⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "chip-vang", concept := "chip",
    statement := ⟨"Vàng dẫn điện tốt (đứng thứ 3 trong bảng điện trở suất {q:rho-au}) và gần như không bị gỉ, nên được dùng làm dây nối cực mảnh (cỡ vài chục micrômét) và mạ chân tiếp xúc trong chip. Nhiều chip ngày nay dùng dây đồng hoặc nhôm cho rẻ hơn.",
                  "Gold conducts well (third in the resistivity table, {q:rho-au}) and hardly corrodes, so it is used for hair-thin connecting wires (tens of micrometres) and for plating contacts in chips. Many chips now use copper or aluminium wires, which are cheaper."⟩,
    sources := [{ subject := .ly, lop := 11 }] }
]

/-- Lesson `chat-ban-dan-va-chip` (Bài 14, môn Vật lý, giai đoạn 3). -/
def lesson : Option Lesson := some {
  slug := "chat-ban-dan-va-chip"
  description := ⟨"Vận chuyển hạt tải trong bán dẫn. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Carrier transport in semiconductors. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Nếu mật độ electron gấp đôi nhưng độ linh động giảm một phần tư thì độ dẫn riêng do electron thay đổi thế nào?", "If electron density doubles but mobility falls by one quarter, how does electron conductivity change?"⟩
  concepts := ["chat-ban-dan", "chip"]
  core := [
    ⟨"Trong điện trường yếu, vận tốc trôi của electron và lỗ trống ngược chiều. Điện tích trái dấu làm hai đóng góp dòng điện cùng chiều.", "In weak fields electrons and holes drift in opposite directions. Their opposite charges make the conventional current contributions add."⟩,
    ⟨"$\\mathbf v_n=-\\mu_n\\mathbf E,\\quad\\mathbf v_p=\\mu_p\\mathbf E$", "$\\mathbf v_n=-\\mu_n\\mathbf E,\\quad\\mathbf v_p=\\mu_p\\mathbf E$"⟩,
    ⟨"$\\sigma=q(n\\mu_n+p\\mu_p)$", "$\\sigma=q(n\\mu_n+p\\mu_p)$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Điện tích và vận tốc trôi", "**Prerequisites** · Charge and drift velocity"⟩, ⟨"Dòng điện trong bán dẫn có hai loại hạt tải. Hướng trôi trái nhau vẫn tạo dòng quy ước cùng chiều.", "Two carrier types drift oppositely in semiconductors yet contribute current in the same direction."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$n,p$ là mật độ electron và lỗ trống. $\\mu_n,\\mu_p$ là độ linh động của từng loại hạt tải.", "$n,p$ denotes electron and hole densities. $\\mu_n,\\mu_p$ denotes respective carrier mobilities."⟩,
      ⟨"$\\mathbf J=q(p\\mathbf v_p-n\\mathbf v_n)$", "$\\mathbf J=q(p\\mathbf v_p-n\\mathbf v_n)$"⟩,
      ⟨"Dùng độ lớn điện tích nguyên tố. Mật độ hạt tải tự do có thể khác mật độ pha tạp. Tán xạ do tạp chất làm thay đổi độ linh động.", "Use the positive elementary charge. Free carrier density can differ from dopant density. Impurity scattering affects mobility."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$n=10^{21}\\,\\mathrm{m^{-3}},\\ \\mu_n=0.1\\,\\mathrm{m^2/(V\\,s)}$", "$n=10^{21}\\,\\mathrm{m^{-3}},\\ \\mu_n=0.1\\,\\mathrm{m^2/(V\\,s)}$"⟩,
      ⟨"$\\sigma_n=qn\\mu_n\\approx16\\,\\mathrm{S/m}$", "$\\sigma_n=qn\\mu_n\\approx16\\,\\mathrm{S/m}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Khi điện thoại tự giảm sáng trong phòng tối, cảm biến ánh sáng đang tạo ít cặp electron và lỗ trống hơn. Mạch đọc dòng quang điện để ước lượng độ sáng xung quanh.", "When your phone dims indoors, its light sensor generates fewer electron–hole pairs. The circuit uses photocurrent to estimate ambient light."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Giới thiệu transistor tiếp xúc điểm, ứng dụng điều khiển dòng trong bán dẫn.", "Introduces the point-contact transistor as a device for controlling semiconductor current."⟩] }]
  confusions := [⟨"Gradient mật độ còn có thể tạo dòng khuếch tán khi không có điện trường.", "Density gradients can drive diffusion current even without a field."⟩]
  selfCheck := [
    { q := ⟨"Nếu mật độ electron gấp đôi nhưng độ linh động giảm một phần tư thì độ dẫn riêng do electron thay đổi thế nào?", "If electron density doubles but mobility falls by one quarter, how does electron conductivity change?"⟩, a := ⟨"$\\sigma'_n/\\sigma_n=2(1-0.25)=1.5$", "$\\sigma'_n/\\sigma_n=2(1-0.25)=1.5$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\sigma=qn(\\mu_n+\\mu_p)>0$", "$\\sigma=qn(\\mu_n+\\mu_p)>0$"⟩ }]
  scene := {
    alt := ⟨"Mô hình silic với lưới nguyên tử và electron, hoặc con chip có dây vàng nối ra chân.",
           "Model of silicon: a lattice of atoms and electrons, or a chip with gold wires to its pins."⟩
    altLong := ⟨"Chế độ silic tinh khiết là một lưới nguyên tử với các liên kết và electron. Chế độ loại n thêm một nguyên tử phôtpho và một electron tự do. Chế độ loại p có một chỗ thiếu electron, gọi là lỗ trống, nhảy từ liên kết này sang liên kết khác. Chế độ con chip là một con chip nhỏ với các dây vàng nối ra chân.",
               "Pure silicon is a lattice of atoms with bonds and electrons. The n-type mode adds a phosphorus atom and one free electron. The p-type mode has one missing electron, called a hole, that hops from bond to bond. The chip mode shows a small chip with gold wires running to its pins."⟩
    caption := ⟨"Hình minh họa, không đúng tỉ lệ và không phải cấu trúc đo được. Chọn chế độ để xem silic tinh khiết, loại n, loại p, hoặc con chip với dây vàng.",
               "An illustration, not to scale and not a measured structure. Choose a mode to see pure silicon, n-type, p-type, or a chip with gold wires."⟩
    data := ["resistivity"]
    labels := [
      { key := "mode-label", text := ⟨"Chế độ", "Mode"⟩ },
      { key := "mode-pure", text := ⟨"Silic tinh khiết", "Pure silicon"⟩ },
      { key := "mode-n", text := ⟨"Pha phôtpho (loại n)", "Phosphorus-doped (n-type)"⟩ },
      { key := "mode-p", text := ⟨"Pha bo (loại p)", "Boron-doped (p-type)"⟩ },
      { key := "mode-chip", text := ⟨"Con chip", "The chip"⟩ },
      { key := "ro-what", text := ⟨"Đang xem", "Showing"⟩ },
      { key := "what-pure", text := ⟨"Mỗi nguyên tử silic chia sẻ 4 electron với 4 hàng xóm nên rất ít electron tự do.", "Each silicon atom shares 4 electrons with 4 neighbours, so almost no electron is free."⟩ },
      { key := "what-n", text := ⟨"Nguyên tử phôtpho dư một electron, electron này đi lang thang và mang điện.", "The phosphorus atom has one electron to spare; it wanders around and carries current."⟩ },
      { key := "what-p", text := ⟨"Nguyên tử bo thiếu một electron, chỗ thiếu (\"lỗ trống\") nhảy từ liên kết này sang liên kết khác.", "The boron atom is one electron short; the gap (a \"hole\") hops from bond to bond."⟩ },
      { key := "what-chip", text := ⟨"Lõi silic nhỏ được nối ra chân cắm bằng những sợi dây vàng mảnh hơn sợi tóc.", "A small silicon die is wired to the pins with gold threads thinner than a hair."⟩ },
      { key := "lbl-gold", text := ⟨"dây vàng", "gold wire"⟩ },
      { key := "lbl-package", text := ⟨"con chip nhìn từ ngoài", "the chip seen from outside"⟩ },
      { key := "lbl-inside", text := ⟨"bên trong: lõi silic và dây vàng", "inside: the silicon die and gold wires"⟩ },
      { key := "lbl-p", text := ⟨"phôtpho", "phosphorus"⟩ },
      { key := "lbl-b", text := ⟨"bo", "boron"⟩ },
      { key := "lbl-hole", text := ⟨"lỗ trống", "hole"⟩ }
    ]
  }
}

end Knowledge.Data.ChatBanDanVaChip
