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
  lead := ⟨"Vàng dẫn điện rất tốt. Chữ “trơ” nghe hơi giống “không dẫn điện”, nhưng nó chỉ có nghĩa là khó phản ứng hóa học.",
           "Gold conducts electricity very well. The word “inert” sounds like “does not conduct”, but it only means hard to react chemically."⟩
  concepts := ["lien-ket-kim-loai", "kim-loai-dan-dien", "chat-tro"]
  core := [
    ⟨"Kim loại có electron tự do chuyển động trong mạng ion dương, nên dẫn điện.",
     "A metal has free electrons moving through its lattice of positive ions, so it conducts electricity."⟩,
    ⟨"Điện trở suất ρ càng nhỏ thì dẫn điện càng tốt. Trong năm kim loại này, bạc tốt nhất, đồng thứ hai, vàng thứ ba.",
     "The smaller the resistivity ρ, the better the conductor. Of these five metals, silver is best, copper second and gold third."⟩,
    ⟨"Thứ tự dẫn điện từ tốt đến kém: bạc, đồng, vàng, nhôm, sắt.",
     "Conduction from best to worst: silver, copper, gold, aluminium, iron."⟩,
    ⟨"“Trơ” nghĩa là khó phản ứng hóa học, không liên quan trực tiếp tới việc dẫn điện.",
     "“Inert” means hard to react chemically; it is not directly linked to conducting electricity."⟩
  ]
  sections := [
    { heading := ⟨"Vì sao kim loại dẫn điện?", "Why do metals conduct electricity?"⟩
      paras := [
        ⟨"Trong kim loại, các ion dương xếp đều đặn thành mạng tinh thể. Giữa chúng là các electron tự do, có thể chuyển động khắp mạng. Đó gọi là liên kết kim loại: lực hút tĩnh điện giữa các electron tự do và các ion dương giữ mạng lại với nhau. Khi nối kim loại vào nguồn điện, các electron này trôi có hướng và tạo thành dòng điện.",
         "Inside a metal, positive ions form a regular lattice. Between them, free electrons can move through the whole lattice; this is called the metallic bond: electrostatic attraction between the free electrons and the positive ions holds the lattice together. Connect the metal to a power source and these electrons drift in one direction, forming a current."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Xếp hạng dẫn điện", "Ranking how well metals conduct"⟩
      paras := [
        ⟨"Mức độ cản dòng điện của vật liệu được đo bằng **điện trở suất** ρ, đơn vị Ω·m. ρ càng nhỏ thì dẫn điện càng tốt. Điện trở và điện trở suất được nói kỹ hơn ở [Bài 7](lesson:dong-dien-va-dien-tro).",
         "How strongly a material resists current is measured by its **resistivity** ρ, in Ω·m. The smaller ρ is, the better it conducts. Resistance and resistivity are explained in more depth in [Lesson 7](lesson:dong-dien-va-dien-tro)."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Điện trở suất ở 20 °C", "Resistivity at 20 °C"⟩
        header := [⟨"Kim loại", "Metal"⟩, ⟨"Điện trở suất ρ", "Resistivity ρ"⟩, ⟨"Nhận xét", "Note"⟩]
        rows := [
          [⟨"Bạc (Ag)", "Silver (Ag)"⟩, .both "{q:rho-ag}", ⟨"Tốt nhất, nhưng đắt và dễ xỉn đen", "Best, but costly and tarnishes black"⟩],
          [⟨"Đồng (Cu)", "Copper (Cu)"⟩, .both "{q:rho-cu}", ⟨"Đứng thứ 2, rẻ hơn bạc nên dùng làm dây điện", "2nd, cheaper than silver, so it makes wires"⟩],
          [⟨"Vàng (Au)", "Gold (Au)"⟩, .both "{q:rho-au}", ⟨"Đứng thứ 3, vừa dẫn điện tốt vừa không gỉ", "3rd, conducts well and never rusts"⟩],
          [⟨"Nhôm (Al)", "Aluminium (Al)"⟩, .both "{q:rho-al}", ⟨"Nhẹ, dẫn điện kém đồng khoảng 37%", "Light, conducts about 37% less well than copper"⟩],
          [⟨"Sắt (Fe)", "Iron (Fe)"⟩, .both "{q:rho-fe}", ⟨"Kém hơn nhiều: ρ gấp khoảng {q:kl-sat-gap-dong} lần đồng", "Much worse: ρ is about {q:kl-sat-gap-dong} times copper's"⟩]
        ]
      } },
    { heading := ⟨"“Trơ” là gì?", "What does “inert” mean?"⟩
      paras := [
        ⟨"“Trơ” nghĩa là khó phản ứng hóa học, ví dụ khó bị ăn mòn hay gỉ. Oxi hóa là quá trình nhường electron, không nhất thiết có oxi tham gia. Từ “trơ” không nói gì về chuyện dẫn điện.",
         "“Inert” means hard to react chemically, for example hard to corrode or rust. Oxidation is the loss of electrons and does not always involve oxygen. The word says nothing about conducting electricity."⟩,
        ⟨"Khí hiếm như agon (Ar) là chất trơ, và ở điều kiện thường chúng cũng cách điện. Hai tính chất này khác nhau: khí cách điện vì không có electron tự do, không phải vì chúng trơ.",
         "Noble gases such as argon (Ar) are inert, and at ordinary conditions they also insulate. These are two different properties: the gas insulates because it has no free electrons, not because it is inert."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Vì sao vàng được ưa chuộng trong đồ điện tử?", "Why is gold valued in electronics?"⟩
      paras := [
        ⟨"Vàng dẫn điện tốt và không gỉ, không xỉn, nên tiếp xúc điện luôn sạch. Vì vậy vàng được mạ lên chân cắm và tiếp điểm, và dùng làm dây nối trong chip. Xem thêm [Bài 14](lesson:chat-ban-dan-va-chip) về chất bán dẫn và chip.",
         "Gold conducts well and does not rust or tarnish, so its electrical contacts stay clean. That is why it is plated on connector pins and contacts, and used as bonding wire inside chips. See [Lesson 14](lesson:chat-ban-dan-va-chip) on semiconductors and chips."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"“Vàng không dẫn điện” là sai. Vàng dẫn điện tốt, đứng thứ 3 sau bạc và đồng.",
     "“Gold does not conduct electricity” is wrong. Gold conducts well, 3rd after silver and copper."⟩,
    ⟨"“Trơ nghĩa là cách điện” là sai. Khí hiếm cách điện vì không có electron tự do, không phải vì chúng trơ.",
     "“Inert means insulating” is wrong. Noble gases insulate because they have no free electrons, not because they are inert."⟩,
    ⟨"“Chất dẫn điện tốt nhất thì dùng cho mọi thứ” là sai. Còn phải tính giá: bạc dẫn điện tốt nhất nhưng đắt, nên đồng thường được dùng làm dây.",
     "“The best conductor should be used for everything” is wrong. Price matters too: silver conducts best but is costly, so copper is usually used for wires."⟩
  ]
  selfCheck := [
    { q := ⟨"Xếp bạc, đồng, vàng theo khả năng dẫn điện, từ tốt đến kém.",
            "Rank silver, copper and gold from best to worst conductor."⟩,
      a := ⟨"Bạc, rồi đồng, rồi vàng. Trong ba chất này, bạc có ρ nhỏ nhất, vàng có ρ lớn nhất.",
            "Silver, then copper, then gold. Of the three, silver has the smallest ρ and gold the largest."⟩ },
    { q := ⟨"Vàng là kim loại trơ. Vậy vàng có không dẫn điện không?",
            "Gold is an inert metal. Does that mean gold does not conduct electricity?"⟩,
      a := ⟨"Không. “Trơ” chỉ nói về phản ứng hóa học; vàng vẫn dẫn điện tốt.",
            "No. “Inert” is about chemical reactions only; gold still conducts well."⟩ },
    { q := ⟨"Vì sao khí agon cách điện?", "Why does argon gas insulate?"⟩,
      a := ⟨"Vì agon gồm các nguyên tử đứng riêng lẻ và không có electron tự do để mang dòng điện.",
            "Because argon is made of lone atoms with no free electrons to carry a current."⟩ }
  ]
  scene := {
    alt := ⟨"Mạng ion kim loại với các electron xanh trôi qua; chọn khí agon thì không còn electron tự do.",
           "A metal ion lattice with blue electrons drifting through it; choose argon and no free electrons remain."⟩
    altLong := ⟨"Các quả cầu màu là ion kim loại đứng yên thành mạng. Chấm xanh là electron tự do, trôi từ cực âm sang cực dương; hiệu điện thế và vật liệu quyết định chúng trôi nhanh hay chậm. Chọn khí agon để thấy các nguyên tử đứng riêng lẻ, không có electron trôi.",
               "The coloured spheres are metal ions fixed in a lattice. Blue dots are free electrons drifting from the negative to the positive end; the voltage and the material decide how fast they move. Choose argon to see lone atoms with no electrons drifting."⟩
    caption := ⟨"Chọn vật liệu và kéo thanh hiệu điện thế. Electron xanh trôi nhanh hơn nghĩa là điện trở suất nhỏ hơn; khí agon không có electron tự do. Tốc độ trôi trong hình là tương đối, tỉ lệ nghịch với điện trở suất (coi như mọi kim loại có cùng số electron tự do); tốc độ thật còn phụ thuộc số electron tự do của từng kim loại và nhỏ hơn nhiều so với hình vẽ.",
               "Choose a material and drag the voltage. Blue electrons drifting faster means a lower resistivity; argon has no free electrons. The drift speed shown is relative, inversely proportional to resistivity (as if every metal had the same number of free electrons); the real speed also depends on each metal's free-electron density and is far smaller than drawn."⟩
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
