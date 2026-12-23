import Knowledge.Basic
namespace Knowledge.Data.KimLoaiDanDienVaChatTro
open Knowledge

/-- Facts of lesson `kim-loai-dan-dien-va-chat-tro`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "kl-lien-ket", concept := "lien-ket-kim-loai",
    statement := ⟨"Kim loại gồm các ion dương xếp đều trong mạng tinh thể và các electron tự do chuyển động khắp mạng; đó là liên kết kim loại.",
                  "A metal is a regular lattice of positive ions with free electrons moving through it; this is the metallic bond."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "kl-dong-dien", concept := "kim-loai-dan-dien",
    statement := ⟨"Khi nối kim loại vào nguồn điện, các electron tự do chuyển dời có hướng và tạo thành dòng điện.",
                  "When a metal is connected to a power source its free electrons drift in one direction, forming a current."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .ly, lop := 7 }] },
  { id := "kl-rho-dinh-nghia", concept := "kim-loai-dan-dien",
    statement := ⟨"Điện trở suất ρ (đơn vị Ω·m) cho biết vật liệu cản dòng điện mạnh hay yếu; ρ càng nhỏ thì dẫn điện càng tốt.",
                  "Resistivity ρ (unit Ω·m) tells how strongly a material resists current; the smaller ρ is, the better it conducts."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "kl-thu-hang", concept := "kim-loai-dan-dien",
    statement := ⟨"Trong bạc, đồng, vàng, nhôm, sắt: bạc dẫn điện tốt nhất, rồi đồng, rồi vàng (thứ 3), rồi nhôm, sắt kém nhất.",
                  "Among silver, copper, gold, aluminium and iron: silver conducts best, then copper, then gold (3rd), then aluminium, with iron the weakest."⟩,
    sources := [{ subject := .hoa, lop := 9 }] },
  { id := "kl-sat-gap-dong", concept := "kim-loai-dan-dien",
    statement := ⟨"Điện trở suất của sắt gấp khoảng 6 lần của đồng.",
                  "Iron's resistivity is about 6 times copper's."⟩,
    quantity := some ⟨6, 0, ""⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "kl-bac-dong", concept := "kim-loai-dan-dien",
    statement := ⟨"Bạc dẫn điện tốt nhất nhưng đắt và dễ xỉn đen; đồng rẻ hơn nên được dùng làm dây điện.",
                  "Silver conducts best but is costly and tarnishes black; copper is cheaper, so it is used for wires."⟩,
    sources := [{ subject := .hoa, lop := 9 }] },
  { id := "kl-vang", concept := "kim-loai-dan-dien",
    statement := ⟨"Vàng vừa dẫn điện tốt vừa trơ: bề mặt không gỉ, không xỉn nên tiếp xúc điện luôn sạch; vì thế vàng được dùng mạ chân cắm, tiếp điểm và làm dây nối trong chip.",
                  "Gold both conducts well and is inert: it does not rust or tarnish, so its contacts stay clean; that is why it plates connectors and contacts and forms bonding wires in chips."⟩,
    sources := [{ subject := .hoa, lop := 9 }] },
  { id := "ct-dinh-nghia", concept := "chat-tro",
    statement := ⟨"Trơ nghĩa là khó phản ứng hóa học (khó bị ăn mòn, không gỉ). Từ này không nói gì về chuyện dẫn điện.",
                  "\"Inert\" means hard to react chemically (hard to corrode, no rust). It says nothing about conducting electricity."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 10 }] },
  { id := "ct-khi-hiem", concept := "chat-tro",
    statement := ⟨"Khí hiếm (He, Ne, Ar...) gồm các nguyên tử đứng riêng lẻ, lớp ngoài cùng đã đầy, không có electron tự do; ở điều kiện thường chúng vừa trơ về hóa học vừa cách điện, nhưng đó là hai chuyện khác nhau.",
                  "Noble gases (He, Ne, Ar...) are lone atoms with full outer shells and no free electrons; at ordinary conditions they are both chemically inert and electrical insulators, but those are two separate things."⟩,
    sources := [{ subject := .hoa, lop := 10 }] }
]

/-- Lesson `kim-loai-dan-dien-va-chat-tro` (Bài 4, môn Hóa học, giai đoạn 1). -/
def lesson : Option Lesson := some {
  slug := "kim-loai-dan-dien-va-chat-tro"
  description := ⟨"Vì sao kim loại dẫn điện, vì sao vàng dẫn điện tốt, và vì sao “trơ” không có nghĩa là cách điện.",
                  "Why metals conduct electricity, why gold conducts well, and why “inert” does not mean an insulator."⟩
  lead := ⟨"Nhiều người nghe nói vàng “trơ” nên tưởng vàng không dẫn điện — thực ra vàng dẫn điện tốt thứ ba trong các kim loại quen thuộc. “Trơ” chỉ có nghĩa là khó phản ứng hóa học.",
           "Hearing that gold is “inert”, many people assume it cannot conduct electricity — in fact gold ranks third among familiar metals. “Inert” only means chemically unreactive."⟩
  concepts := ["lien-ket-kim-loai", "kim-loai-dan-dien", "chat-tro"]
  core := [
    ⟨"Kim loại có biển electron tự do chuyển động trong mạng ion dương, nên dẫn điện rất tốt.",
     "A metal has a sea of free electrons moving through its lattice of positive ions, so it conducts electricity well."⟩,
    ⟨"Điện trở suất $\\rho$ (đơn vị $\\Omega\\cdot\\mathrm{m}$) càng nhỏ thì vật liệu dẫn điện càng tốt; với một dây dẫn, $R = \\rho\\frac{l}{S}$.",
     "The smaller the resistivity $\\rho$ (in $\\Omega\\cdot\\mathrm{m}$), the better the conductor; for a wire, $R = \\rho\\frac{l}{S}$."⟩,
    ⟨"Thứ tự dẫn điện từ tốt đến kém: $\\mathrm{Ag} > \\mathrm{Cu} > \\mathrm{Au} > \\mathrm{Al} > \\mathrm{Fe}$ (bạc, đồng, vàng, nhôm, sắt).",
     "Conduction from best to worst: $\\mathrm{Ag} > \\mathrm{Cu} > \\mathrm{Au} > \\mathrm{Al} > \\mathrm{Fe}$ (silver, copper, gold, aluminium, iron)."⟩,
    ⟨"“Trơ” nghĩa là khó phản ứng hóa học (không gỉ, không xỉn), không liên quan trực tiếp đến khả năng dẫn điện.",
     "“Inert” means hard to react chemically (no rust or tarnish); it is separate from electrical conduction."⟩
  ]
  sections := [
    { heading := ⟨"Vì sao kim loại dẫn điện?", "Why do metals conduct electricity?"⟩
      paras := [
        ⟨"Trong kim loại, các ion dương xếp đều đặn thành mạng tinh thể. Giữa chúng là các **electron tự do** chuyển động khắp mạng — lực hút tĩnh điện giữa biển electron tự do và các ion dương chính là **liên kết kim loại**. Khi nối hai đầu thanh kim loại vào nguồn điện, các electron tự do này trôi có hướng và tạo thành dòng điện.",
         "Inside a metal, positive ions form a regular lattice bathed in **free electrons** that roam throughout — electrostatic attraction between the sea of free electrons and the positive ions is the **metallic bond**. Connect the metal to a power source and those free electrons drift in one direction, producing an electric current."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Xếp hạng dẫn điện", "Ranking how well metals conduct"⟩
      paras := [
        ⟨"Mức độ cản dòng điện của vật liệu đo bằng **điện trở suất** $\\rho$, đơn vị $\\Omega\\cdot\\mathrm{m}$, liên hệ với điện trở dây qua công thức $R = \\rho\\frac{l}{S}$. $\\rho$ càng nhỏ thì dẫn điện càng tốt (xem kỹ hơn ở [bài Dòng điện và điện trở](lesson:dong-dien-va-dien-tro)).",
         "How strongly a material resists current is measured by its **resistivity** $\\rho$, in $\\Omega\\cdot\\mathrm{m}$, tied to wire resistance by $R = \\rho\\frac{l}{S}$. Smaller $\\rho$ means better conduction (see [the Electric Current and Resistance lesson](lesson:dong-dien-va-dien-tro))."⟩,
        ⟨"So sánh điện trở suất của năm kim loại quen thuộc ở $20^\\circ\\mathrm{C}$ ta thấy $\\rho_{\\mathrm{Ag}} < \\rho_{\\mathrm{Cu}} < \\rho_{\\mathrm{Au}} < \\rho_{\\mathrm{Al}} < \\rho_{\\mathrm{Fe}}$.",
         "Comparing the resistivities of five familiar metals at $20^\\circ\\mathrm{C}$ gives $\\rho_{\\mathrm{Ag}} < \\rho_{\\mathrm{Cu}} < \\rho_{\\mathrm{Au}} < \\rho_{\\mathrm{Al}} < \\rho_{\\mathrm{Fe}}$."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Điện trở suất ở $20^\\circ\\mathrm{C}$", "Resistivity at $20^\\circ\\mathrm{C}$"⟩
        header := [⟨"Kim loại", "Metal"⟩, ⟨"Điện trở suất $\\rho$", "Resistivity $\\rho$"⟩, ⟨"Nhận xét", "Note"⟩]
        rows := [
          [⟨"Bạc ($\\mathrm{Ag}$)", "Silver ($\\mathrm{Ag}$)"⟩, .both "{q:rho-ag}", ⟨"Tốt nhất, nhưng đắt và dễ xỉn đen", "Best, but costly and tarnishes black"⟩],
          [⟨"Đồng ($\\mathrm{Cu}$)", "Copper ($\\mathrm{Cu}$)"⟩, .both "{q:rho-cu}", ⟨"Đứng thứ 2, rẻ hơn bạc nên làm dây điện", "2nd, cheaper than silver, so it makes wires"⟩],
          [⟨"Vàng ($\\mathrm{Au}$)", "Gold ($\\mathrm{Au}$)"⟩, .both "{q:rho-au}", ⟨"Đứng thứ 3, vừa dẫn điện tốt vừa không gỉ", "3rd, conducts well and never rusts"⟩],
          [⟨"Nhôm ($\\mathrm{Al}$)", "Aluminium ($\\mathrm{Al}$)"⟩, .both "{q:rho-al}", ⟨"Nhẹ, dẫn điện kém đồng khoảng 37%", "Light, conducts about 37% less well than copper"⟩],
          [⟨"Sắt ($\\mathrm{Fe}$)", "Iron ($\\mathrm{Fe}$)"⟩, .both "{q:rho-fe}", ⟨"Kém hơn nhiều: $\\rho$ gấp khoảng {q:kl-sat-gap-dong} lần đồng", "Much worse: $\\rho$ is about {q:kl-sat-gap-dong} times copper's"⟩]
        ]
      } },
    { heading := ⟨"“Trơ” là gì?", "What does “inert” mean?"⟩
      paras := [
        ⟨"“Trơ” nghĩa là khó phản ứng hóa học, ví dụ khó bị ăn mòn hay gỉ. Oxi hóa là quá trình nhường electron, không nhất thiết có oxi tham gia. Từ “trơ” không nói gì về chuyện dẫn điện.",
         "“Inert” means hard to react chemically, such as resisting corrosion or rust. Oxidation is the loss of electrons and does not always involve oxygen. The word says nothing about conducting electricity."⟩,
        ⟨"Khí hiếm như agon ($\\mathrm{Ar}$) vừa trơ về hóa học vừa cách điện ở điều kiện thường. Hai tính chất này hoàn toàn tách biệt: khí agon cách điện vì không có electron tự do, không phải vì nó trơ.",
         "Noble gases such as argon ($\\mathrm{Ar}$) are both chemically inert and insulating at room conditions. Those are two separate facts: argon insulates because it has no free electrons, not because it is inert."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Vì sao vàng được ưa chuộng trong đồ điện tử?", "Why is gold valued in electronics?"⟩
      paras := [
        ⟨"Vàng vừa dẫn điện tốt vừa không gỉ, không xỉn, nên chân tiếp xúc luôn sạch bóng và truyền tín hiệu ổn định suốt nhiều năm. Vì thế vàng được mạ lên đầu cắm HDMI, chân RAM và dùng làm dây nối siêu mảnh trong chip — xem thêm [bài Chất bán dẫn và chip](lesson:chat-ban-dan-va-chip).",
         "Gold conducts well and never rusts or tarnishes, so electrical contacts stay clean and reliable for years. That is why it plates HDMI plugs, RAM pins and forms hair-thin bonding wires inside chips — see [the Semiconductors and Chips lesson](lesson:chat-ban-dan-va-chip)."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"“Vàng không dẫn điện” là sai. Vàng dẫn điện rất tốt, đứng thứ 3 ngay sau bạc và đồng.",
     "“Gold does not conduct electricity” is wrong. Gold conducts very well, 3rd right behind silver and copper."⟩,
    ⟨"“Trơ nghĩa là cách điện” là sai. Khí hiếm cách điện vì không có electron tự do, không phải vì chúng trơ về hóa học.",
     "“Inert means insulating” is wrong. Noble gases insulate because they lack free electrons, not because they are chemically inert."⟩,
    ⟨"“Chất dẫn điện tốt nhất thì dùng cho mọi thứ” là sai. Thực tế còn phụ thuộc giá thành, khối lượng và độ bền bề mặt: đồng rẻ nên làm dây điện trong nhà, nhôm nhẹ nên làm dây tải điện cao thế.",
     "“Always use the best conductor” is wrong. Cost, weight and surface durability matter too: copper is affordable for household wiring, and light aluminium is used for overhead power lines."⟩
  ]
  selfCheck := [
    { q := ⟨"Xếp bạc ($\\mathrm{Ag}$), đồng ($\\mathrm{Cu}$) và vàng ($\\mathrm{Au}$) theo khả năng dẫn điện từ tốt đến kém.",
            "Rank silver ($\\mathrm{Ag}$), copper ($\\mathrm{Cu}$) and gold ($\\mathrm{Au}$) from best to worst conductor."⟩,
      a := ⟨"Bạc, rồi đồng, rồi vàng — vì $\\rho_{\\mathrm{Ag}} < \\rho_{\\mathrm{Cu}} < \\rho_{\\mathrm{Au}}$.",
            "Silver, then copper, then gold — because $\\rho_{\\mathrm{Ag}} < \\rho_{\\mathrm{Cu}} < \\rho_{\\mathrm{Au}}$."⟩ },
    { q := ⟨"Vàng là kim loại trơ. Vậy vàng có phải là chất cách điện không?",
            "Gold is an inert metal. Does that make gold an insulator?"⟩,
      a := ⟨"Không. “Trơ” chỉ nói về phản ứng hóa học; vàng có biển electron tự do nên vẫn dẫn điện rất tốt.",
            "No. “Inert” describes chemical reactivity only; gold has a sea of free electrons, so it conducts very well."⟩ },
    { q := ⟨"Vì sao khí agon ($\\mathrm{Ar}$) cách điện ở điều kiện thường?", "Why does argon gas ($\\mathrm{Ar}$) insulate at ordinary conditions?"⟩,
      a := ⟨"Vì agon gồm các nguyên tử đứng riêng lẻ có lớp vỏ đã đầy, không có electron tự do để mang dòng điện.",
            "Because argon consists of lone atoms with full shells and no free electrons to carry current."⟩ }
  ]
  scene := {
    alt := ⟨"Mạng ion kim loại với các electron xanh trôi qua; chọn khí agon thì không còn electron tự do.",
           "A metal ion lattice with blue electrons drifting through it; choose argon and no free electrons remain."⟩
    altLong := ⟨"Các quả cầu màu là ion kim loại đứng yên thành mạng. Chấm xanh là electron tự do, trôi từ cực âm sang cực dương; hiệu điện thế và vật liệu quyết định chúng trôi nhanh hay chậm. Chọn khí agon để thấy các nguyên tử đứng riêng lẻ, không có electron trôi.",
               "The coloured spheres are metal ions fixed in a lattice. Blue dots are free electrons drifting from the negative to the positive end; the voltage and the material decide how fast they move. Choose argon to see lone atoms with no electrons drifting."⟩
    caption := ⟨"Chọn vật liệu và kéo thanh hiệu điện thế. Electron xanh trôi nhanh hơn ứng với điện trở suất $\\rho$ nhỏ hơn; khí agon không có electron tự do. Tốc độ trôi trong hình là tương đối (tỉ lệ nghịch với $\\rho$) và được phóng nhanh để dễ quan sát.",
               "Choose a material and drag the voltage slider. Faster blue electrons correspond to lower resistivity $\\rho$; argon has no free electrons. The drift speed shown is relative (inversely proportional to $\\rho$) and sped up so you can see it clearly."⟩
    data := ["resistivity"]
    labels := [
      { key := "mat-label", text := ⟨"Vật liệu", "Material"⟩ },
      { key := "mat-ar", text := ⟨"Khí agon (Ar)", "Argon gas (Ar)"⟩ },
      { key := "volt-label", text := ⟨"Hiệu điện thế", "Voltage"⟩ },
      { key := "ro-rho", text := ⟨"Điện trở suất ρ", "Resistivity ρ"⟩ },
      { key := "ro-drift", text := ⟨"Tốc độ trôi tương đối so với đồng", "Drift speed relative to copper"⟩ },
      { key := "fmt-pct", text := ⟨"{v} %", "{v} %"⟩ },
      { key := "lbl-sample", text := ⟨"mẫu kim loại", "metal sample"⟩ },
      { key := "ro-free", text := ⟨"Electron tự do", "Free electrons"⟩ },
      { key := "ro-note", text := ⟨"Nhận xét", "Note"⟩ },
      { key := "rho-huge", text := ⟨"rất lớn (cách điện)", "very large (insulator)"⟩ },
      { key := "free-yes", text := ⟨"Có: biển electron chuyển động giữa các ion kim loại", "Yes: a sea of electrons moving between the metal ions"⟩ },
      { key := "free-no", text := ⟨"Không có: các nguyên tử khí đứng riêng lẻ", "None: the gas atoms stand alone"⟩ },
      { key := "lbl-ion", text := ⟨"Ion kim loại (cố định)", "Metal ion (fixed)"⟩ },
      { key := "lbl-electron", text := ⟨"electron tự do", "free electron"⟩ },
      { key := "lbl-atom", text := ⟨"Nguyên tử agon", "Argon atom"⟩ },
      { key := "note-ag", text := ⟨"Bạc dẫn điện tốt nhất, nhưng đắt và dễ xỉn đen.", "Silver conducts best, but it is costly and tarnishes."⟩ },
      { key := "note-cu", text := ⟨"Đồng đứng thứ 2, rẻ hơn bạc nên làm dây điện.", "Copper is 2nd and cheaper than silver, so it makes the wires."⟩ },
      { key := "note-au", text := ⟨"Vàng đứng thứ 3 về dẫn điện, sau bạc và đồng. Vàng còn rất trơ nên không gỉ.", "Gold is 3rd for conduction, after silver and copper. It is also very inert, so it never rusts."⟩ },
      { key := "note-al", text := ⟨"Nhôm nhẹ, dẫn điện kém đồng khoảng 37%.", "Aluminium is light and conducts about 37% less well than copper."⟩ },
      { key := "note-fe", text := ⟨"Sắt có ρ gấp khoảng 6 lần đồng, dẫn điện kém hơn nhiều.", "Iron's ρ is about 6 times copper's, so it conducts much worse."⟩ },
      { key := "note-ar", text := ⟨"Agon là khí trơ: khó phản ứng hóa học. Và ở điều kiện thường nó cách điện vì không có electron tự do.", "Argon is a noble gas: hard to react chemically. And at ordinary conditions it insulates because it has no free electrons."⟩ }
    ]
  }
}

end Knowledge.Data.KimLoaiDanDienVaChatTro
