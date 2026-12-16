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
  lead := ⟨"Vận chuyển hạt tải trong bán dẫn. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Carrier transport in semiconductors. Examine the model, its assumptions and its limits."⟩
  concepts := ["chat-ban-dan", "chip"]
  core := [
    ⟨"Ở điện trường yếu, electron và lỗ trống đóng góp song song vào độ dẫn σ=q(nμₙ+pμₚ). Dòng khuếch tán có thể xuất hiện khi mật độ thay đổi theo vị trí.", "In weak fields electrons and holes contribute in parallel to conductivity σ=q(nμₙ+pμₚ). Spatial density gradients can also drive diffusion."⟩,
    ⟨"Nếu n=10²¹ m⁻³, μₙ=0,1 m²/(V·s) và bỏ qua lỗ trống, σ≈16 S/m với q≈1,6×10⁻¹⁹ C.", "For n=10²¹ m⁻³ and μₙ=0.1 m²/(V·s), neglecting holes gives σ≈16 S/m using q≈1.6×10⁻¹⁹ C."⟩,
    ⟨"Tán xạ do tạp chất có thể làm giảm độ linh động. Cần biết cả mật độ hạt tải tự do và độ linh động.", "Impurity scattering may lower mobility. Both free carrier density and mobility matter."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Độ dẫn do electron khi n = 10²¹ m⁻³ và μ = 0,1 m²/(V·s)?", "Electron conductivity for n = 10²¹ m⁻³ and μ = 0.1 m²/(V·s)?"⟩, ⟨"σ = neμ ≈ 16 S/m", "σ = neμ ≈ 16 S/m"⟩] }]
  confusions := [⟨"Tán xạ do tạp chất có thể làm giảm độ linh động. Cần biết cả mật độ hạt tải tự do và độ linh động.", "Impurity scattering may lower mobility. Both free carrier density and mobility matter."⟩]
  selfCheck := [
    { q := ⟨"Vì sao tăng pha tạp gấp đôi chưa chắc tăng độ dẫn gấp đôi?", "Why might doubling doping fail to double conductivity?"⟩, a := ⟨"Tán xạ do tạp chất có thể làm giảm độ linh động. Cần biết cả mật độ hạt tải tự do và độ linh động.", "Impurity scattering may lower mobility. Both free carrier density and mobility matter."⟩ },
    { q := ⟨"Độ dẫn do electron khi n = 10²¹ m⁻³ và μ = 0,1 m²/(V·s)?", "Electron conductivity for n = 10²¹ m⁻³ and μ = 0.1 m²/(V·s)?"⟩, a := ⟨"σ = neμ ≈ 16 S/m", "σ = neμ ≈ 16 S/m"⟩ }]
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
