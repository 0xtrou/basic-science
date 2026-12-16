import Knowledge.Basic
namespace Knowledge.Data.DongDienVaDienTro
open Knowledge

/-- Facts of lesson `dong-dien-va-dien-tro`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "dd-dinh-nghia", concept := "dong-dien",
    statement := ⟨"Dòng điện là dòng các điện tích dịch chuyển có hướng; trong dây kim loại đó là các electron tự do.",
                  "An electric current is a directed flow of charges; in a metal wire it is the free electrons."⟩,
    sources := [{ subject := .ly, lop := 7 }] },
  { id := "dd-chieu", concept := "dong-dien",
    statement := ⟨"Ở mạch ngoài, chiều dòng điện được quy ước là chiều từ cực dương sang cực âm của nguồn; electron thực tế chuyển động ngược chiều đó.",
                  "In the external circuit, by convention current flows from the positive to the negative terminal; the electrons actually move the opposite way."⟩,
    sources := [{ subject := .ly, lop := 7 }] },
  { id := "dd-troi-cham", concept := "dong-dien",
    statement := ⟨"Các electron trôi rất chậm, thường dưới 1 mm mỗi giây, nhưng đèn sáng gần như ngay lập tức vì khi đóng mạch, điện trường lan truyền rất nhanh dọc theo dây và làm các electron cùng bắt đầu trôi.",
                  "Electrons drift very slowly, usually under 1 mm per second, yet a lamp lights almost at once because, when the circuit closes, the electric field spreads along the wire very quickly and all the electrons start drifting."⟩ },
  { id := "dd-don-vi", concept := "dong-dien",
    statement := ⟨"Cường độ dòng điện I đo bằng ampe (A), hiệu điện thế U đo bằng vôn (V), điện trở R đo bằng ôm (Ω).",
                  "Current I is measured in amperes (A), voltage U in volts (V), resistance R in ohms (Ω)."⟩,
    sources := [{ subject := .ly, lop := 7 }, { subject := .ly, lop := 9 }] },
  { id := "dd-noi-tiep", concept := "dong-dien",
    statement := ⟨"Trong mạch nối tiếp, cường độ dòng điện bằng nhau ở mọi điểm: dòng điện không bị “dùng hết”, chỉ có năng lượng của nó được chuyển thành ánh sáng và nhiệt.",
                  "In a series circuit the current is the same at every point: current is not “used up”, only its energy is turned into light and heat."⟩,
    sources := [{ subject := .ly, lop := 7 }] },
  { id := "dt-om", concept := "dien-tro",
    statement := ⟨"Định luật Ôm: I = U / R.",
                  "Ohm's law: I = U / R."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "dt-vi-du", concept := "dien-tro",
    statement := ⟨"Với U = 6 V và R = 12 Ω thì I = 0,5 A.",
                  "With U = 6 V and R = 12 Ω the current is I = 0.5 A."⟩,
    quantity := some ⟨5, -1, "A"⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "dt-day-dan", concept := "dien-tro",
    statement := ⟨"Điện trở của dây dẫn tỉ lệ thuận với chiều dài l, tỉ lệ nghịch với tiết diện S và phụ thuộc vật liệu: R = ρ·l / S (ρ là điện trở suất, xem Bài 4).",
                  "A wire's resistance is proportional to its length l, inversely proportional to its cross-section S, and depends on the material: R = ρ·l / S (ρ is resistivity, see Lesson 4)."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "dt-cong-suat", concept := "dien-tro",
    statement := ⟨"Công suất điện P = U·I, đơn vị oát (W).",
                  "Electrical power P = U·I, in watts (W)."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "dt-day-dai", concept := "dien-tro",
    statement := ⟨"Dây dẫn trong hình dài 10 m (khi thanh trượt chiều dài ở mức 1).",
                  "The wire in the picture is 10 m long (length slider at 1)."⟩,
    quantity := some ⟨10, 0, "m"⟩ },
  { id := "dt-day-tiet-dien", concept := "dien-tro",
    statement := ⟨"Dây dẫn trong hình có tiết diện 0,05 mm² (khi thanh trượt tiết diện ở mức 1).",
                  "The wire in the picture has a cross-section of 0.05 mm² (thickness slider at 1)."⟩,
    quantity := some ⟨5, -2, "mm²"⟩ }
]

/-- Lesson `dong-dien-va-dien-tro` (Bài 7, môn Vật lí, giai đoạn 1). -/
def lesson : Option Lesson := some {
  slug := "dong-dien-va-dien-tro"
  description := ⟨"Dòng điện là dòng electron chuyển dời có hướng. Đổi vật liệu, chiều dài, tiết diện dây và hiệu điện thế để xem I, R, P thay đổi.",
                  "An electric current is a directed flow of electrons. Change the wire material, length, thickness and voltage to see R, I and P change."⟩
  lead := ⟨"Bật công tắc, đèn sáng ngay. Phía sau là một dòng electron nhỏ bé đang chạy trong dây.",
           "Flip the switch and the lamp lights at once. Behind it, a stream of tiny electrons is moving through the wire."⟩
  concepts := ["dong-dien", "dien-tro"]
  core := [
    ⟨"Dòng điện là dòng các điện tích chuyển dời có hướng (trong dây kim loại, đó là các electron).",
     "A current is a directed flow of charge (in a metal wire, the flow of electrons)."⟩,
    ⟨"Ba đại lượng liên hệ với nhau: cường độ dòng điện I, hiệu điện thế U và điện trở R, với I = U / R.",
     "Three quantities are linked: current I, voltage U and resistance R, with I = U / R."⟩,
    ⟨"Dây càng dài hoặc càng mảnh thì điện trở càng lớn, vì R = ρ·l / S.",
     "A longer or thinner wire has a higher resistance, because R = ρ·l / S."⟩,
    ⟨"Electron chạy ngược với chiều quy ước của dòng điện.",
     "Electrons move opposite to the conventional direction of the current."⟩
  ]
  sections := [
    { heading := ⟨"Dòng điện là gì?", "What is an electric current?"⟩
      paras := [
        ⟨"Trong dây kim loại có sẵn nhiều **electron tự do**, tức là electron không gắn chặt với một nguyên tử nào nên có thể di chuyển. Khi nối hai đầu dây với nguồn điện, các electron này bị đẩy đi theo một hướng. Dòng các điện tích chuyển dời có hướng đó chính là **dòng điện**.",
         "A metal wire contains many **free electrons**: electrons not tied to one atom, so they can move. When the two ends of the wire are connected to a power source, these electrons are pushed in one direction. That directed flow of charge is an **electric current**."⟩,
        ⟨"Các electron trôi rất chậm, thường dưới 1 mm mỗi giây. Khi đóng mạch, sự thay đổi điện trường lan truyền rất nhanh dọc theo mạch, khiến các electron tự do bắt đầu trôi có hướng. Vì vậy, đèn sáng gần như ngay lập tức dù electron trôi rất chậm.",
         "Electrons drift very slowly, usually under 1 mm per second. When the circuit is closed, the change in the electric field spreads very rapidly along the circuit and makes the free electrons start drifting, so the lamp lights almost at once even though the electrons drift slowly."⟩
      ]
      bullets := [
        ⟨"Theo quy ước, ở mạch ngoài dòng điện đi từ cực dương sang cực âm của nguồn; bên trong nguồn, dòng điện đi từ cực âm sang cực dương. Electron thực tế chuyển động ngược chiều đó.",
         "By convention, in the external circuit current flows from the positive terminal to the negative terminal, and inside the source from negative to positive. Electrons actually move the opposite way."⟩
      ]
      table := none },
    { heading := ⟨"Ba đại lượng: I, U, R", "Three quantities: I, U, R"⟩
      paras := [
        ⟨"Ba đại lượng này đi cùng nhau. **Cường độ dòng điện I** cho biết mỗi giây có bao nhiêu điện tích chạy qua một tiết diện của dây. **Hiệu điện thế U** (còn gọi là điện áp) là sự chênh lệch điện thế giữa hai đầu dây, thứ thúc đẩy electron chạy. **Điện trở R** là mức cản trở dòng điện của dây.",
         "These three go together. **Current I** tells how much charge passes a cross-section of the wire each second. **Voltage U** is the difference in electric potential between the two ends, which pushes the electrons along. **Resistance R** is how strongly the wire opposes the current."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Ba đại lượng và đơn vị", "Three quantities and their units"⟩
        header := [⟨"Đại lượng", "Quantity"⟩, ⟨"Kí hiệu", "Symbol"⟩, ⟨"Đơn vị", "Unit"⟩]
        rows := [
          [⟨"Cường độ dòng điện", "Current"⟩, .both "I", ⟨"ampe (A)", "ampere (A)"⟩],
          [⟨"Hiệu điện thế", "Voltage"⟩, .both "U", ⟨"vôn (V)", "volt (V)"⟩],
          [⟨"Điện trở", "Resistance"⟩, .both "R", ⟨"ôm (Ω)", "ohm (Ω)"⟩]
        ]
      } },
    { heading := ⟨"Định luật Ôm", "Ohm's law"⟩
      paras := [
        ⟨"Với dây dẫn có điện trở không đổi (nhiệt độ không đổi), định luật Ôm nói rằng: **I = U / R**. Hiệu điện thế càng lớn thì dòng điện càng mạnh; điện trở càng lớn thì dòng điện càng yếu. Ví dụ, với U = 6 V và R = 12 Ω thì cường độ dòng điện là {q:dt-vi-du}.",
         "For a conductor whose resistance stays constant (temperature unchanged), Ohm's law says: **I = U / R**. A higher voltage drives a stronger current; a higher resistance lets less current through. For example, with U = 6 V and R = 12 Ω, the current is {q:dt-vi-du}."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Điện trở của một sợi dây", "The resistance of a wire"⟩
      paras := [
        ⟨"Điện trở của dây phụ thuộc ba thứ: **vật liệu**, **chiều dài l** và **tiết diện S** (diện tích của một lát cắt ngang dây). Dây càng dài thì điện trở càng lớn; dây càng to thì điện trở càng nhỏ: **R = ρ·l / S**, trong đó ρ (đọc là rô) là **điện trở suất**, con số đặc trưng cho từng vật liệu (xem [Bài 4](lesson:kim-loai-dan-dien-va-chat-tro)).",
         "A wire's resistance depends on three things: the **material**, its **length l** and its **cross-section S** (the area of a slice through the wire). A longer wire has more resistance; a thicker wire has less: **R = ρ·l / S**, where ρ (rho) is the **resistivity**, a number that describes each material (see [Lesson 4](lesson:kim-loai-dan-dien-va-chat-tro))."⟩,
        ⟨"Điện trở suất của đồng ở 20 °C là {q:rho-cu}, của sắt là {q:rho-fe}. Sắt dẫn điện kém hơn đồng nhiều, nên dây sắt cùng kích thước sẽ cản dòng điện mạnh hơn dây đồng.",
         "The resistivity of copper at 20 °C is {q:rho-cu}, and that of iron is {q:rho-fe}. Iron conducts far less well than copper, so an iron wire of the same size resists the current more."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Công suất", "Power"⟩
      paras := [
        ⟨"Công suất điện **P = U·I**, đo bằng **oát (W)**, cho biết điện năng được chuyển thành ánh sáng, nhiệt hay dạng khác nhanh đến mức nào.",
         "Electrical power **P = U·I**, measured in **watts (W)**, tells how fast electrical energy is turned into light, heat or another form."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"Electron đi ngược chiều dòng điện quy ước. Dòng điện ở mạch ngoài được vẽ đi từ cực dương sang cực âm, nhưng electron thật sự chạy theo chiều ngược lại.",
     "Electrons move opposite to the conventional current. In the external circuit, current is drawn from the positive terminal to the negative one, but the electrons really travel the other way."⟩,
    ⟨"Electron trôi rất chậm nhưng đèn sáng gần như ngay lập tức, vì khi đóng mạch điện trường lan truyền rất nhanh dọc theo dây.",
     "Electrons drift very slowly, yet the lamp lights almost at once, because the electric field spreads along the wire very quickly when the circuit closes."⟩,
    ⟨"Dòng điện không bị “dùng hết” khi đi qua đèn. Trong mạch nối tiếp, cường độ dòng điện bằng nhau ở mọi điểm; thứ được chuyển hóa là năng lượng của nó.",
     "Current is not “used up” when it passes through a lamp. In a series circuit the current is equal at every point; what gets converted is its energy."⟩
  ]
  selfCheck := [
    { q := ⟨"U = 12 V và R = 4 Ω thì I bằng bao nhiêu?", "With U = 12 V and R = 4 Ω, what is I?"⟩,
      a := ⟨"I = U / R = 12 / 4 = 3 A.", "I = U / R = 12 / 4 = 3 A."⟩ },
    { q := ⟨"Dây dài gấp đôi, cùng vật liệu và cùng tiết diện, thì điện trở R thay đổi thế nào?",
            "The wire is twice as long, with the same material and cross-section. How does R change?"⟩,
      a := ⟨"R tăng gấp đôi, vì R tỉ lệ thuận với chiều dài.", "R doubles, because R is proportional to length."⟩ },
    { q := ⟨"Tiết diện dây tăng gấp đôi, cùng vật liệu và chiều dài, thì R thay đổi thế nào?",
            "The cross-section is doubled, with the same material and length. How does R change?"⟩,
      a := ⟨"R giảm một nửa, vì R tỉ lệ nghịch với tiết diện.", "R is halved, because R is inversely proportional to cross-section."⟩ }
  ]
  scene := {
    alt := ⟨"Sợi dây nối với nguồn và đèn; các electron chạy dọc dây. Nút chọn vật liệu và thanh trượt đổi U, chiều dài, tiết diện.",
           "A wire connected to a source and a lamp, with electrons running along it. Buttons pick the material; sliders change U, length and thickness."⟩
    altLong := ⟨"Một sợi dây nằm ngang. Bên trái là pin, bên phải là cực dương đánh dấu màu đỏ. Các chấm xanh là electron chạy từ cực âm về phía cực dương. Mũi tên vàng chỉ chiều dòng điện quy ước, ngược chiều electron. Dây phía dưới dẫn về một bóng đèn. Số liệu R, I, P đổi theo vật liệu, chiều dài, tiết diện và hiệu điện thế.",
               "A horizontal wire. On the left is a battery, on the right a red positive terminal. Blue dots are electrons moving from the negative end toward the positive end. A yellow arrow shows the conventional current, which runs opposite to the electrons. A thin wire below leads to a lamp. R, I and P change with material, length, thickness and voltage."⟩
    caption := ⟨"Chọn vật liệu, kéo thanh trượt để đổi U, chiều dài và tiết diện dây. R, I và P tính đúng theo R = ρ·l / S với điện trở suất thật; dây vẽ không theo tỉ lệ và electron vẽ chạy nhanh hơn thật nhiều.",
               "Choose a material and drag the sliders to change U, the wire length and its thickness. R, I and P are computed exactly from R = ρ·l / S with the real resistivity; the wire is not drawn to scale and the electrons are drawn moving much faster than in reality."⟩
    data := ["resistivity"]
    facts := ["dt-day-dai", "dt-day-tiet-dien"]
    labels := [
      { key := "mat-label", text := ⟨"Vật liệu dây", "Wire material"⟩ },
      { key := "u-label", text := ⟨"Hiệu điện thế U", "Voltage U"⟩ },
      { key := "len-label", text := ⟨"Chiều dài dây (so với dây gốc)", "Wire length (compared with the base wire)"⟩ },
      { key := "area-label", text := ⟨"Tiết diện dây (so với dây gốc)", "Wire thickness (compared with the base wire)"⟩ },
      { key := "ro-rho", text := ⟨"Điện trở suất ρ", "Resistivity ρ"⟩ },
      { key := "ro-len", text := ⟨"Chiều dài l", "Length l"⟩ },
      { key := "ro-area", text := ⟨"Tiết diện S", "Cross-section S"⟩ },
      { key := "ro-r", text := ⟨"Điện trở R", "Resistance R"⟩ },
      { key := "ro-i", text := ⟨"Cường độ I", "Current I"⟩ },
      { key := "ro-p", text := ⟨"Công suất P", "Power P"⟩ },
      { key := "fmt-ohm", text := ⟨"{v} Ω", "{v} Ω"⟩ },
      { key := "fmt-amp", text := ⟨"{v} A", "{v} A"⟩ },
      { key := "fmt-watt", text := ⟨"{v} W", "{v} W"⟩ },
      { key := "lbl-conv", text := ⟨"chiều dòng điện quy ước", "conventional current"⟩ },
      { key := "lbl-elec", text := ⟨"electron chuyển động", "electron motion"⟩ }
    ]
  }
}

end Knowledge.Data.DongDienVaDienTro
