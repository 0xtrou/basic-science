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
  description := ⟨"Chất bán dẫn nằm giữa kim loại và cách điện. Pha tạp, đi-ốt và tranzito tạo ra con chip; vàng là dây nối trong đó.",
                  "A semiconductor sits between a metal and an insulator. Doping, diodes and transistors make up a chip; gold is the wiring inside it."⟩
  lead := ⟨"Bạn đã biết kim loại dẫn điện tốt và cao su thì không. Còn một nhóm ở giữa, và cả thế giới điện tử xây trên nhóm đó.",
           "You already know metals conduct electricity well and rubber does not. There is a group in between, and the whole electronics world is built on it."⟩
  concepts := ["chat-ban-dan", "chip"]
  core := [
    ⟨"Chất bán dẫn dẫn điện kém kim loại nhiều nhưng tốt hơn chất cách điện nhiều. Bán dẫn tinh khiết dẫn tốt hơn khi nóng lên; bán dẫn pha tạp phụ thuộc nhiệt độ phức tạp hơn.",
     "A semiconductor conducts far worse than a metal but far better than an insulator. A pure semiconductor conducts better when warmed; doped semiconductors depend on temperature in a more complex way."⟩,
    ⟨"Pha tạp một lượng rất nhỏ nguyên tử khác vào silic tạo ra loại n (dư electron) và loại p (thiếu electron, có lỗ trống).",
     "Adding a tiny amount of another atom to silicon makes n-type (extra electrons) or p-type (short of electrons, with holes)."⟩,
    ⟨"Ghép loại n với loại p tạo ra đi-ốt. Từ đó có tranzito, một công tắc cực nhỏ, và con chip chứa hàng tỉ tranzito.",
     "Joining n-type to p-type makes a diode. From there come transistors, tiny switches, and chips that hold billions of them."⟩,
    ⟨"Vàng trong chip là dây nối và lớp mạ tiếp xúc, không phải vật liệu làm nên các tranzito.",
     "Gold in a chip is used for connecting wires and contact plating, not as the material the transistors are made of."⟩
  ]
  sections := [
    { heading := ⟨"Ở giữa kim loại và cách điện", "Between metals and insulators"⟩
      paras := [
        ⟨"Điện trở suất ρ cho biết vật liệu cản dòng điện mạnh hay yếu, đã học ở [Bài 4](lesson:kim-loai-dan-dien-va-chat-tro). Chất bán dẫn có điện trở suất nằm giữa kim loại và cách điện. Đồng là một kim loại, ρ của nó là {q:rho-cu}.",
         "Resistivity ρ tells how strongly a material resists current; it was covered in [Lesson 4](lesson:kim-loai-dan-dien-va-chat-tro). A semiconductor's resistivity lies between that of a metal and an insulator. Copper is a metal, and its ρ is {q:rho-cu}."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Điện trở suất (bậc độ lớn, ở nhiệt độ thường), từ nhỏ đến lớn", "Resistivity (order of magnitude, at room temperature), from smallest to largest"⟩
        header := [⟨"Vật liệu", "Material"⟩, ⟨"Điện trở suất ρ", "Resistivity ρ"⟩, ⟨"Nhận xét", "Note"⟩]
        rows := [
          [⟨"Kim loại", "Metal"⟩, Text.both "{q:cbd-rho-kl}", ⟨"Dẫn điện tốt", "Conducts well"⟩],
          [⟨"Silic tinh khiết", "Pure silicon"⟩, Text.both "{q:cbd-rho-si}", ⟨"Chất bán dẫn, nằm ở giữa", "Semiconductor, in between"⟩],
          [⟨"Thủy tinh, cao su", "Glass, rubber"⟩, Text.both "{q:cbd-rho-cd}", ⟨"Cách điện, và còn lớn hơn nhiều", "Insulators, and far larger"⟩]
        ]
      } },
    { heading := ⟨"Silic", "Silicon"⟩
      paras := [
        ⟨"Silic có số hiệu nguyên tử Z = {q:cbd-si-z}. Các lớp electron của nó xếp 2, 8, 4: có 4 electron ở lớp ngoài cùng, nằm ở nhóm IVA, chu kì 3 trong bảng tuần hoàn. Mỗi nguyên tử silic dùng 4 electron để liên kết với 4 nguyên tử bên cạnh.",
         "Silicon has atomic number Z = {q:cbd-si-z}. Its electron shells are arranged 2, 8, 4: four electrons in the outer shell, in group IVA, period 3 of the periodic table. Each silicon atom uses its 4 electrons to bond with its 4 neighbours."⟩,
        ⟨"Khi nóng lên, bán dẫn tinh khiết dẫn điện tốt hơn. Kim loại thì ngược lại: nóng lên thì dẫn điện kém đi.",
         "When warmed, a pure semiconductor conducts better. A metal does the opposite: it conducts worse when hot."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Pha tạp: loại n và loại p", "Doping: n-type and p-type"⟩
      paras := [
        ⟨"**Pha tạp** là trộn rất ít nguyên tử khác vào silic. Pha **phôtpho** (5 electron ngoài cùng) cho loại n: thừa một electron tự do. Pha **bo** (3 electron ngoài cùng) cho loại p: thiếu một electron, tạo ra một “lỗ trống”.",
         "**Doping** means mixing a tiny amount of another atom into silicon. **Phosphorus** (5 outer electrons) gives n-type: one extra free electron. **Boron** (3 outer electrons) gives p-type: one electron short, which leaves a “hole”."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Từ đi-ốt đến con chip", "From diodes to chips"⟩
      paras := [
        ⟨"Ghép loại p với loại n tạo thành **mối nối p-n**, chủ yếu cho dòng điện đi qua theo một chiều (dòng ngược rất nhỏ trước khi đánh thủng): đó là **đi-ốt**. Từ đó, **tranzito** là một công tắc cực nhỏ, dùng điện để đóng hoặc ngắt dòng điện. Nhiều con chip hiện đại chứa hàng tỉ tranzito.",
         "Joining p-type to n-type makes a **p-n junction** that mainly lets current pass one way (the reverse current is very small until breakdown): this is a **diode**. From there, a **transistor** is a tiny switch that uses electricity to turn current on or off. Many modern chips hold billions of transistors."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Vậy vàng làm gì trong chip?", "So what is gold doing in a chip?"⟩
      paras := [
        ⟨"Vàng dẫn điện tốt, đứng thứ 3 trong bảng điện trở suất với ρ = {q:rho-au}, và gần như không bị gỉ. Nhờ vậy, vàng được kéo thành **dây nối** cực mảnh, cỡ vài chục micrômét, và được **mạ** lên các chân tiếp xúc.",
         "Gold conducts well, third in the resistivity table with ρ = {q:rho-au}, and hardly corrodes. So it is drawn into very fine **connecting wires**, tens of micrometres thick, and **plated** onto contacts."⟩,
        ⟨"Nhiều chip ngày nay dùng dây đồng hoặc nhôm cho rẻ hơn. Vàng trong lõi silic làm giảm thời gian sống của hạt tải điện thiểu số, dù không làm silic mất tính bán dẫn; người ta từng chủ động pha vàng để chế tạo linh kiện chuyển mạch nhanh. Đường dẫn bên trong chip thường là đồng hoặc nhôm, nhưng việc chọn vật liệu còn phụ thuộc điện trở suất, chi phí và công nghệ chế tạo.",
         "Many chips now use copper or aluminium wires, which are cheaper. Gold in the silicon itself lowers the lifetime of minority charge carriers, though it does not stop silicon being a semiconductor; people have deliberately added gold to make fast-switching devices. Wiring inside a chip is often copper or aluminium, but the choice also depends on resistivity, cost and manufacturing."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"Vàng không phải chất bán dẫn. Nó là kim loại dẫn điện tốt và trơ, nên được dùng làm dây nối.",
     "Gold is not a semiconductor. It is a metal that conducts well and is inert, so it is used for wires."⟩,
    ⟨"“Bán dẫn” không có nghĩa là “dẫn một nửa”. Nó nghĩa là dẫn điện ở mức giữa kim loại và cách điện, và mức đó điều chỉnh được bằng pha tạp và nhiệt độ.",
     "“Semiconductor” does not mean “half a conductor”. It means conduction at a level between metal and insulator, and that level can be tuned by doping and temperature."⟩,
    ⟨"Loại p không mang điện dương cả khối. Loại n và loại p đều trung hòa về điện; khác nhau ở hạt tải điện đa số: electron ở loại n, lỗ trống ở loại p. Cả hai loại đều có cả electron và lỗ trống tham gia dẫn điện.",
     "A p-type piece is not positively charged as a whole. Both n-type and p-type are electrically neutral; they differ mainly in their majority carriers: electrons in n-type, holes in p-type. Both types contain some of each carrier."⟩
  ]
  selfCheck := [
    { q := ⟨"Vì sao nhiều người nhớ nhầm “vàng không dẫn điện”?",
            "Why do many people wrongly remember “gold does not conduct electricity”?"⟩,
      a := ⟨"Vì vàng trơ, khó phản ứng hóa học, nhưng vàng vẫn dẫn điện tốt. “Trơ” và “dẫn điện” là hai chuyện khác nhau.",
            "Because gold is inert and hard to react, yet it still conducts well. “Inert” and “conducts” are two different properties."⟩ },
    { q := ⟨"Thêm phôtpho vào silic cho loại nào? Vì sao?",
            "Adding phosphorus to silicon gives which type, and why?"⟩,
      a := ⟨"Loại n, vì phôtpho có 5 electron ngoài cùng nên dư một electron tự do.",
            "n-type, because phosphorus has 5 outer electrons, leaving one free electron spare."⟩ },
    { q := ⟨"Tranzito làm việc gì trong chip?", "What does a transistor do in a chip?"⟩,
      a := ⟨"Nó là một công tắc cực nhỏ, dùng điện để đóng hoặc ngắt dòng điện.",
            "It is a tiny switch that uses electricity to turn current on or off."⟩ }
  ]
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
