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
    statement := ⟨"Điện trở của dây dẫn tỉ lệ thuận với chiều dài l, tỉ lệ nghịch với tiết diện S và tùy thuộc vào vật liệu dây dẫn: R = ρ·l / S (ρ là điện trở suất của vật liệu).",
                  "A wire's resistance is proportional to its length l, inversely proportional to its cross-section S, and depends on the wire material: R = ρ·l / S (ρ is the material's resistivity)."⟩,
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
  lead := ⟨"Bật công tắc, bóng đèn sáng ngay tức khắc. Phía sau ánh sáng ấy là một dòng electron tự do đang trôi có hướng dọc theo sợi dây kim loại.",
           "Flip a wall switch and the lamp lights immediately. Behind that glow is a directed stream of free electrons drifting along the metal wire."⟩
  concepts := ["dong-dien", "dien-tro"]
  core := [
    ⟨"Dòng điện là dòng các điện tích chuyển dời có hướng (trong dây kim loại, đó là các electron tự do).",
     "An electric current is a directed flow of charge (in a metal wire, free electrons)."⟩,
    ⟨"Định luật Ôm nối ba đại lượng cường độ dòng điện $I$, hiệu điện thế $U$ và điện trở $R$: $I = \\frac{U}{R}$.",
     "Ohm's law links current $I$, voltage $U$ and resistance $R$: $I = \\frac{U}{R}$."⟩,
    ⟨"Điện trở dây dẫn phụ thuộc vật liệu, chiều dài $l$ và tiết diện $S$: $R = \\rho\\frac{l}{S}$ — dây càng dài hoặc càng mảnh thì $R$ càng lớn.",
     "A wire's resistance depends on material, length $l$ and cross-section $S$: $R = \\rho\\frac{l}{S}$ — longer or thinner wires have larger $R$."⟩,
    ⟨"Công suất điện là $P = U I$ (đơn vị $\\mathrm{W}$); electron thực tế chạy ngược chiều dòng điện quy ước.",
     "Electrical power is $P = U I$ (in $\\mathrm{W}$); electrons actually travel opposite to conventional current."⟩
  ]
  sections := [
    { heading := ⟨"Dòng điện là gì?", "What is an electric current?"⟩
      paras := [
        ⟨"Trong dây kim loại có sẵn rất nhiều **electron tự do** không bị giữ chặt vào một nguyên tử cố định. Khi nối hai đầu dây vào pin hoặc nguồn điện, các electron này bị đẩy trôi theo một hướng xác định: đó là **dòng điện**.",
         "A metal wire holds vast numbers of **free electrons** not bound to a single atom. Connecting its ends to a battery pushes these electrons in one steady direction: that directed flow of charge is an **electric current**."⟩,
        ⟨"Mỗi electron thực ra trôi rất chậm (thường dưới $1\\,\\mathrm{mm/s}$). Tuy vậy đèn vẫn sáng gần như ngay lập tức vì ngay khi đóng mạch, điện trường lan truyền gần bằng tốc độ ánh sáng dọc theo dây, thúc đẩy toàn bộ electron cùng bắt đầu trôi ngay tại chỗ.",
         "Individual electrons drift very slowly (typically under $1\\,\\mathrm{mm/s}$). Yet the lamp lights almost instantaneously because closing the switch sends an electric field down the wire near the speed of light, setting electrons everywhere in motion at once."⟩
      ]
      bullets := [
        ⟨"Theo quy ước, ở mạch ngoài dòng điện đi từ cực dương sang cực âm của nguồn; bên trong nguồn đi từ cực âm sang cực dương. Các electron mang điện âm thực tế trôi theo chiều ngược lại.",
         "By convention, in the external circuit current runs from positive to negative, and inside the source from negative to positive. Negatively charged electrons actually drift the opposite way."⟩
      ]
      table := none },
    { heading := ⟨"Ba đại lượng: $I$, $U$, $R$", "Three quantities: $I$, $U$, $R$"⟩
      paras := [
        ⟨"**Cường độ dòng điện $I$** cho biết lượng điện tích chảy qua tiết diện dây mỗi giây. **Hiệu điện thế $U$** (điện áp) là độ chênh điện thế giữa hai đầu dây thúc đẩy dòng điện. **Điện trở $R$** đo mức độ cản trở dòng điện của dây.",
         "**Current $I$** measures how much charge passes a wire cross-section each second. **Voltage $U$** is the potential difference between the ends that drives the flow. **Resistance $R$** measures how strongly the wire opposes the current."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Ba đại lượng và đơn vị", "Three quantities and their units"⟩
        header := [⟨"Đại lượng", "Quantity"⟩, ⟨"Kí hiệu", "Symbol"⟩, ⟨"Đơn vị", "Unit"⟩]
        rows := [
          [⟨"Cường độ dòng điện", "Current"⟩, .both "$I$", ⟨"ampe ($\\mathrm{A}$)", "ampere ($\\mathrm{A}$)"⟩],
          [⟨"Hiệu điện thế", "Voltage"⟩, .both "$U$", ⟨"vôn ($\\mathrm{V}$)", "volt ($\\mathrm{V}$)"⟩],
          [⟨"Điện trở", "Resistance"⟩, .both "$R$", ⟨"ôm ($\\Omega$)", "ohm ($\\Omega$)"⟩]
        ]
      } },
    { heading := ⟨"Định luật Ôm", "Ohm's law"⟩
      paras := [
        ⟨"Với dây dẫn kim loại ở nhiệt độ không đổi, định luật Ôm phát biểu: $I = \\frac{U}{R}$. Hiệu điện thế $U$ càng lớn thì dòng điện $I$ càng mạnh; điện trở $R$ càng lớn thì dòng điện càng nhỏ. Ví dụ, với $U = 6\\,\\mathrm{V}$ và $R = 12\\,\\Omega$ thì $I = \\frac{6}{12} =$ {q:dt-vi-du}.",
         "For a metal wire at constant temperature, Ohm's law states $I = \\frac{U}{R}$. Higher voltage $U$ drives a stronger current $I$; higher resistance $R$ reduces it. For instance, with $U = 6\\,\\mathrm{V}$ and $R = 12\\,\\Omega$, $I = \\frac{6}{12} =$ {q:dt-vi-du}."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Điện trở của một sợi dây", "The resistance of a wire"⟩
      paras := [
        ⟨"Điện trở dây dẫn phụ thuộc vào **vật liệu dây dẫn**, **chiều dài $l$** và **tiết diện $S$** (diện tích lát cắt ngang dây): $R = \\rho\\frac{l}{S}$, trong đó $\\rho$ là **điện trở suất** đặc trưng cho từng vật liệu (xem thêm [bài Kim loại dẫn điện và chất trơ](lesson:kim-loai-dan-dien-va-chat-tro)).",
         "A wire's resistance depends on the **wire material**, its **length $l$** and its **cross-section $S$**: $R = \\rho\\frac{l}{S}$, where $\\rho$ is the material's **resistivity** (see [the Metals, Conduction and Inertness lesson](lesson:kim-loai-dan-dien-va-chat-tro))."⟩,
        ⟨"Ở $20^\\circ\\mathrm{C}$, điện trở suất của đồng là {q:rho-cu}, còn của sắt là {q:rho-fe}. Sắt cản dòng mạnh hơn đồng khoảng 6 lần, nên cùng kích thước thì dây sắt có điện trở lớn hơn nhiều.",
         "At $20^\\circ\\mathrm{C}$, copper has resistivity {q:rho-cu}, whereas iron has {q:rho-fe}. Iron resists current about 6 times more strongly, so an iron wire of the same size has much higher resistance."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Công suất điện", "Electrical power"⟩
      paras := [
        ⟨"Công suất điện $P = U I$ (cũng có thể viết $P = I^2 R = \\frac{U^2}{R}$ với điện trở thuần), đo bằng **oát** ($\\mathrm{W}$), cho biết điện năng chuyển thành ánh sáng, nhiệt hay cơ năng nhanh đến mức nào.",
         "Electrical power $P = U I$ (also $P = I^2 R = \\frac{U^2}{R}$ for a resistor), measured in **watts** ($\\mathrm{W}$), tells how quickly electrical energy converts into light, heat or motion."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"Electron đi ngược chiều dòng điện quy ước: ở mạch ngoài dòng điện quy ước chạy từ cực dương sang cực âm, còn electron tự do mang điện âm trôi từ cực âm về cực dương.",
     "Electrons travel opposite to conventional current: outside the battery, conventional current runs from positive to negative, while negatively charged electrons drift from negative to positive."⟩,
    ⟨"Electron trôi rất chậm (dưới $1\\,\\mathrm{mm/s}$) nhưng đèn sáng gần như tức thì, vì điện trường lan dọc dây dẫn gần bằng tốc độ ánh sáng ngay khi đóng công tắc.",
     "Electrons drift slowly (under $1\\,\\mathrm{mm/s}$), yet the bulb glows almost instantly because the electric field races along the wire near the speed of light as soon as the switch closes."⟩,
    ⟨"Dòng điện không bị “dùng hết” khi đi qua bóng đèn. Trong mạch nối tiếp, cường độ dòng điện $I$ bằng nhau ở mọi điểm; thứ chuyển hóa thành ánh sáng và nhiệt là năng lượng điện.",
     "Current is not “used up” inside a lamp. In a series loop, the current $I$ is identical everywhere; what converts into light and heat is electrical energy."⟩
  ]
  selfCheck := [
    { q := ⟨"Với $U = 12\\,\\mathrm{V}$ và $R = 4\\,\\Omega$, cường độ dòng điện $I$ và công suất $P$ bằng bao nhiêu?",
            "With $U = 12\\,\\mathrm{V}$ and $R = 4\\,\\Omega$, what are the current $I$ and power $P$?"⟩,
      a := ⟨"$I = \\frac{U}{R} = \\frac{12}{4} = 3\\,\\mathrm{A}$ và $P = U I = 12 \\times 3 = 36\\,\\mathrm{W}$.",
            "$I = \\frac{U}{R} = \\frac{12}{4} = 3\\,\\mathrm{A}$ and $P = U I = 12 \\times 3 = 36\\,\\mathrm{W}$."⟩ },
    { q := ⟨"Giữ nguyên vật liệu và tiết diện $S$, nếu dây dài gấp đôi thì điện trở $R$ thay đổi thế nào?",
            "Keeping the material and cross-section $S$ the same, if the wire length doubles, how does $R$ change?"⟩,
      a := ⟨"$R$ tăng gấp đôi, vì theo $R = \\rho\\frac{l}{S}$, điện trở tỉ lệ thuận với chiều dài $l$.",
            "$R$ doubles, because in $R = \\rho\\frac{l}{S}$, resistance is proportional to length $l$."⟩ },
    { q := ⟨"Giữ nguyên vật liệu và chiều dài $l$, nếu tiết diện dây $S$ tăng gấp đôi thì $R$ thay đổi thế nào?",
            "Keeping the material and length $l$ fixed, if the cross-section $S$ doubles, how does $R$ change?"⟩,
      a := ⟨"$R$ giảm một nửa, vì điện trở tỉ lệ nghịch với tiết diện $S$.",
            "$R$ is halved, because resistance is inversely proportional to cross-section $S$."⟩ }
  ]
  scene := {
    alt := ⟨"Sợi dây nối với nguồn và đèn; các electron chạy dọc dây. Nút chọn vật liệu và thanh trượt đổi U, chiều dài, tiết diện.",
           "A wire connected to a source and a lamp, with electrons running along it. Buttons pick the material; sliders change U, length and thickness."⟩
    altLong := ⟨"Một sợi dây nằm ngang. Bên trái là pin, bên phải là cực dương đánh dấu màu đỏ. Các chấm xanh là electron chạy từ cực âm về phía cực dương. Mũi tên vàng chỉ chiều dòng điện quy ước, ngược chiều electron. Dây phía dưới dẫn về một bóng đèn. Số liệu R, I, P đổi theo vật liệu, chiều dài, tiết diện và hiệu điện thế.",
               "A horizontal wire. On the left is a battery, on the right a red positive terminal. Blue dots are electrons moving from the negative end toward the positive end. A yellow arrow shows the conventional current, which runs opposite to the electrons. A thin wire below leads to a lamp. R, I and P change with material, length, thickness and voltage."⟩
    caption := ⟨"Chọn vật liệu và kéo thanh trượt đổi $U$, chiều dài $l$ và tiết diện $S$. Các số đo $R$, $I$, $P$ tính đúng theo $R = \\rho\\frac{l}{S}$, $I = \\frac{U}{R}$ và $P = U I$ với điện trở suất thật; tốc độ electron được phóng nhanh để dễ quan sát.",
               "Pick a material and adjust $U$, length $l$ and cross-section $S$. Readouts follow $R = \\rho\\frac{l}{S}$, $I = \\frac{U}{R}$ and $P = U I$ using real resistivities; electron motion is sped up for visibility."⟩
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
