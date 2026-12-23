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
  lead := ⟨"Điện thoại và máy tính bạn đang dùng chạy nhờ hàng tỉ công tắc tí hon khắc trên một lát silic nhỏ hơn móng tay. Bí mật nằm ở nhóm vật liệu đứng giữa kim loại và chất cách điện: chất bán dẫn.",
           "The phone or computer in front of you runs on billions of tiny switches carved into a sliver of silicon smaller than a fingernail. The secret is a class of materials between metals and insulators: semiconductors."⟩
  concepts := ["chat-ban-dan", "chip"]
  core := [
    ⟨"Chất bán dẫn có điện trở suất $\\rho$ nằm giữa kim loại ($\\sim 10^{-8}\\,\\Omega\\cdot\\mathrm{m}$) và chất cách điện ($\\ge 10^{10}\\,\\Omega\\cdot\\mathrm{m}$); bán dẫn tinh khiết dẫn điện tốt hơn khi nóng lên.",
     "A semiconductor's resistivity $\\rho$ sits between metals ($\\sim 10^{-8}\\,\\Omega\\cdot\\mathrm{m}$) and insulators ($\\ge 10^{10}\\,\\Omega\\cdot\\mathrm{m}$); pure semiconductors conduct better when warmed."⟩,
    ⟨"Pha tạp lượng cực nhỏ nguyên tử khác vào silic ($\\mathrm{Si}$, $Z = 14$) tạo bán dẫn loại n (pha $\\mathrm{P}$, dư electron tự do) hoặc loại p (pha $\\mathrm{B}$, tạo lỗ trống).",
     "Doping silicon ($\\mathrm{Si}$, $Z = 14$) with trace impurities produces n-type (with $\\mathrm{P}$, extra free electrons) or p-type (with $\\mathrm{B}$, mobile holes)."⟩,
    ⟨"Ghép vùng p và vùng n tạo đi-ốt (chỉ cho dòng qua một chiều); ghép tiếp thành tranzito — công tắc điện tử tí hon xây nên con chip hàng tỉ tranzito.",
     "Joining p-type and n-type creates a diode (one-way current valve); combining junctions builds transistors — microscopic switches packed by the billions into chips."⟩,
    ⟨"Vàng ($\\mathrm{Au}$) trong chip không phải chất bán dẫn mà là dây nối mảnh và lớp mạ chân tiếp xúc vì dẫn điện tốt và không bị gỉ.",
     "Gold ($\\mathrm{Au}$) inside a chip is not a semiconductor — it serves as ultra-fine bonding wire and contact plating because it conducts well and never corrodes."⟩
  ]
  sections := [
    { heading := ⟨"Ở giữa kim loại và cách điện", "Between metals and insulators"⟩
      paras := [
        ⟨"Điện trở suất $\\rho$ đo mức độ cản trở dòng điện của vật liệu (xem [bài Kim loại dẫn điện và chất trơ](lesson:kim-loai-dan-dien-va-chat-tro)). Điện trở suất của chất bán dẫn nằm lọt giữa kim loại như đồng ({q:rho-cu}) và các chất cách điện như thủy tinh hay cao su: $\\rho_{\\mathrm{Cu}} \\ll \\rho_{\\mathrm{Si}} \\ll \\rho_{\\mathrm{glass}}$.",
         "Resistivity $\\rho$ measures how strongly a material opposes current (see [the Metals, Conduction and Inertness lesson](lesson:kim-loai-dan-dien-va-chat-tro)). A semiconductor's resistivity lies right between metals like copper ({q:rho-cu}) and insulators like glass or rubber: $\\rho_{\\mathrm{Cu}} \\ll \\rho_{\\mathrm{Si}} \\ll \\rho_{\\mathrm{glass}}$."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Điện trở suất (bậc độ lớn ở nhiệt độ phòng), từ nhỏ đến lớn", "Resistivity (order of magnitude at room temperature), smallest to largest"⟩
        header := [⟨"Vật liệu", "Material"⟩, ⟨"Điện trở suất $\\rho$", "Resistivity $\\rho$"⟩, ⟨"Nhận xét", "Note"⟩]
        rows := [
          [⟨"Kim loại", "Metal"⟩, Text.both "{q:cbd-rho-kl}", ⟨"Dẫn điện tốt", "Conducts well"⟩],
          [⟨"Silic tinh khiết ($\\mathrm{Si}$)", "Pure silicon ($\\mathrm{Si}$)"⟩, Text.both "{q:cbd-rho-si}", ⟨"Chất bán dẫn, nằm ở giữa", "Semiconductor, in between"⟩],
          [⟨"Thủy tinh, cao su", "Glass, rubber"⟩, Text.both "{q:cbd-rho-cd}", ⟨"Cách điện, còn có thể lớn hơn nhiều", "Insulators, often far larger"⟩]
        ]
      } },
    { heading := ⟨"Silic và ảnh hưởng của nhiệt độ", "Silicon and temperature"⟩
      paras := [
        ⟨"Silic ($\\mathrm{Si}$) có số hiệu nguyên tử $Z =$ {q:cbd-si-z}, các lớp electron xếp $2, 8, 4$ (nhóm IVA, chu kì 3). Trong tinh thể silic tinh khiết, mỗi nguyên tử dùng $4$ electron ngoài cùng liên kết cộng hóa trị với $4$ hàng xóm, nên ở nhiệt độ phòng có rất ít electron tự do.",
         "Silicon ($\\mathrm{Si}$) has atomic number $Z =$ {q:cbd-si-z} and electron shells $2, 8, 4$ (group IVA, period 3). In a pure silicon crystal, each atom shares its $4$ outer electrons covalently with $4$ neighbours, leaving very few free electrons at room temperature."⟩,
        ⟨"Khi nóng lên, nhiều liên kết bị phá vỡ hơn nên **bán dẫn tinh khiết dẫn điện tốt hơn** ($\\rho$ giảm) — trái ngược hẳn với kim loại, vốn dẫn điện kém đi khi nóng.",
         "When warmed, thermal energy frees more electrons, so a **pure semiconductor conducts better** ($\\rho$ drops) — the exact opposite of a metal, which conducts worse when hot."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Pha tạp: loại n và loại p", "Doping: n-type and p-type"⟩
      paras := [
        ⟨"Sức mạnh thật sự của bán dẫn nằm ở **pha tạp** — trộn một lượng cực nhỏ nguyên tử khác vào mạng silic để điều khiển độ dẫn điện chính xác theo ý muốn:",
         "The real power of semiconductors is **doping** — mixing tiny amounts of chosen atoms into silicon to tune conductivity with pinpoint control:"⟩
      ]
      bullets := [
        ⟨"**Loại n**: pha phôtpho ($\\mathrm{P}$, $5$ electron ngoài cùng). Bốn electron nối với silic, còn dư $1$ electron tự do dễ dàng chạy đi mang điện.",
         "**n-type**: add phosphorus ($\\mathrm{P}$, $5$ outer electrons). Four bond with silicon, leaving $1$ spare free electron to carry current."⟩,
        ⟨"**Loại p**: pha bo ($\\mathrm{B}$, $3$ electron ngoài cùng). Thiếu $1$ electron nên xuất hiện một “lỗ trống” nhảy từ liên kết này sang liên kết khác như hạt mang điện dương.",
         "**p-type**: add boron ($\\mathrm{B}$, $3$ outer electrons). One missing electron creates a “hole” that hops from bond to bond like a positive charge carrier."⟩
      ]
      table := none },
    { heading := ⟨"Từ đi-ốt đến con chip", "From diodes to chips"⟩
      paras := [
        ⟨"Ghép vùng loại p sát vùng loại n tạo ra **mối nối p-n**, chủ yếu chỉ cho dòng điện đi qua theo một chiều (dòng ngược cực nhỏ trước khi đánh thủng): đó là **đi-ốt**. Từ các mối nối p-n, kỹ sư chế tạo **tranzito** — một công tắc siêu nhỏ dùng tín hiệu điện để đóng hoặc ngắt dòng điện hàng tỉ lần mỗi giây. Một con chip hiện đại tích hợp hàng tỉ tranzito như thế trên diện tích chỉ vài $\\mathrm{cm^2}$.",
         "Joining p-type to n-type builds a **p-n junction** that passes current mainly in one direction (a **diode**). Combining junctions gives a **transistor** — a microscopic switch using voltage to turn current on or off billions of times per second. A modern processor packs billions of transistors onto a few $\\mathrm{cm^2}$."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Vậy vàng làm gì trong con chip?", "So what is gold doing in a chip?"⟩
      paras := [
        ⟨"Vàng ($\\mathrm{Au}$) đứng thứ 3 về dẫn điện ({q:rho-au}) và gần như không bao giờ gỉ, nên được kéo thành những sợi **dây nối** mảnh hơn sợi tóc (cỡ vài chục $\\mu\\mathrm{m}$) nối lõi silic ra chân cắm và **mạ** lên các đầu tiếp xúc.",
         "Gold ($\\mathrm{Au}$) ranks 3rd in conduction ({q:rho-au}) and virtually never corrodes, so it is drawn into hair-thin **bonding wires** (tens of $\\mu\\mathrm{m}$ wide) linking the silicon die to its pins, and **plated** onto external contacts."⟩,
        ⟨"Nhiều chip ngày nay chuyển sang dây đồng ($\\mathrm{Cu}$) hoặc nhôm ($\\mathrm{Al}$) để tiết kiệm chi phí. Như vậy vàng đóng vai trò kim loại dẫn điện bền bỉ bên ngoài lõi bán dẫn, chứ không phải vật liệu làm nên các tranzito.",
         "Many modern chips use copper ($\\mathrm{Cu}$) or aluminium ($\\mathrm{Al}$) wires to cut cost. Either way, gold serves as durable metal wiring outside the active silicon, not as the material that builds the transistors."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"Vàng không phải chất bán dẫn. Vàng là kim loại dẫn điện tốt và trơ về hóa học nên làm dây nối và tiếp điểm rất bền.",
     "Gold is not a semiconductor. It is a chemically inert metal that conducts well, making it ideal for reliable wires and contacts."⟩,
    ⟨"“Bán dẫn” không có nghĩa là “chỉ dẫn một nửa dòng điện”. Ý của từ này là khả năng dẫn điện nằm giữa kim loại và cách điện, và có thể điều chỉnh mạnh mẽ bằng pha tạp và điện trường.",
     "“Semiconductor” does not mean “conducts half the current”. It means conductivity sits between metals and insulators and can be dramatically tuned by doping and electric fields."⟩,
    ⟨"Bán dẫn loại p không mang điện tích dương cả khối. Cả loại n lẫn loại p đều trung hòa về điện; chúng chỉ khác nhau ở loại hạt tải điện đa số (electron ở loại n, lỗ trống ở loại p).",
     "A piece of p-type silicon is not positively charged overall. Both n-type and p-type are electrically neutral; they differ in their majority charge carriers (electrons in n-type, holes in p-type)."⟩
  ]
  selfCheck := [
    { q := ⟨"Vì sao nhiều người hay nhớ nhầm rằng “vàng không dẫn điện”?",
            "Why do many people mistakenly think “gold does not conduct electricity”?"⟩,
      a := ⟨"Vì nhầm khái niệm “trơ” (khó phản ứng hóa học) với “cách điện”. Vàng vừa trơ vừa dẫn điện rất tốt ($\\rho_{\\mathrm{Au}} =$ {q:rho-au}).",
            "They confuse “inert” (hard to react chemically) with “insulating”. Gold is both inert and an excellent conductor ($\\rho_{\\mathrm{Au}} =$ {q:rho-au})."⟩ },
    { q := ⟨"Pha thêm phôtpho ($\\mathrm{P}$) vào silic ($\\mathrm{Si}$) tạo bán dẫn loại nào? Vì sao?",
            "Adding phosphorus ($\\mathrm{P}$) to silicon ($\\mathrm{Si}$) makes which type of semiconductor, and why?"⟩,
      a := ⟨"Loại n, vì $\\mathrm{P}$ có $5$ electron lớp ngoài cùng trong khi $\\mathrm{Si}$ chỉ cần $4$ để liên kết, nên dư $1$ electron tự do.",
            "n-type, because $\\mathrm{P}$ has $5$ outer electrons while $\\mathrm{Si}$ bonds with $4$, leaving $1$ spare free electron."⟩ },
    { q := ⟨"Tranzito đóng vai trò gì trong con chip máy tính?", "What role does a transistor play inside a computer chip?"⟩,
      a := ⟨"Nó là một công tắc điện tử siêu nhỏ, dùng tín hiệu điện để đóng hoặc ngắt dòng điện.",
            "It acts as a tiny electronic switch that uses an electrical signal to turn current on or off."⟩ }
  ]
  scene := {
    alt := ⟨"Mô hình silic với lưới nguyên tử và electron, hoặc con chip có dây vàng nối ra chân.",
           "Model of silicon: a lattice of atoms and electrons, or a chip with gold wires to its pins."⟩
    altLong := ⟨"Chế độ silic tinh khiết là một lưới nguyên tử với các liên kết và electron. Chế độ loại n thêm một nguyên tử phôtpho và một electron tự do. Chế độ loại p có một chỗ thiếu electron, gọi là lỗ trống, nhảy từ liên kết này sang liên kết khác. Chế độ con chip là một con chip nhỏ với các dây vàng nối ra chân.",
               "Pure silicon is a lattice of atoms with bonds and electrons. The n-type mode adds a phosphorus atom and one free electron. The p-type mode has one missing electron, called a hole, that hops from bond to bond. The chip mode shows a small chip with gold wires running to its pins."⟩
    caption := ⟨"Hình minh họa không theo tỉ lệ thật. Chọn từng chế độ để quan sát mạng tinh thể $\\mathrm{Si}$ tinh khiết, pha tạp loại n ($\\mathrm{P}$), loại p ($\\mathrm{B}$) và cấu trúc con chip có dây nối bằng vàng.",
               "An illustration, not to scale. Switch modes to explore the pure $\\mathrm{Si}$ crystal lattice, n-type ($\\mathrm{P}$) and p-type ($\\mathrm{B}$) doping, and the chip package with gold bonding wires."⟩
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
