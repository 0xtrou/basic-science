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
  description := ⟨"Dẫn điện liên tục và công suất Joule. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Continuum conduction and Joule heating. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Dây dài 2 m, tiết diện một milimét vuông, độ dẫn năm mươi triệu siemens trên mét. Tìm điện trở.", "A two-metre wire has area one square millimetre and conductivity fifty million siemens per metre. Find its resistance."⟩
  concepts := ["dong-dien", "dien-tro"]
  core := [
    ⟨"Trong vật liệu Ohm đẳng hướng, mật độ dòng điện tỉ lệ với điện trường. Lấy dây đồng chất có tiết diện đều và nhiệt độ không đổi.", "In an isotropic ohmic material current density is proportional to electric field. Consider a uniform wire at constant temperature."⟩,
    ⟨"$\\mathbf J=\\sigma\\mathbf E,\\quad I=JA,\\quad U=EL$", "$\\mathbf J=\\sigma\\mathbf E,\\quad I=JA,\\quad U=EL$"⟩,
    ⟨"$R=\\frac{L}{\\sigma A},\\quad P=I^2R=\\frac{U^2}R$", "$R=\\frac{L}{\\sigma A},\\quad P=I^2R=\\frac{U^2}R$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Định luật Ohm và công suất", "**Prerequisites** · Ohm’s law and power"⟩, ⟨"Điện trở biến năng lượng điện thành nhiệt. Cách cấp nguồn quyết định hệ quả khi thay đổi tiết diện.", "Resistance converts electrical energy to heat. The supply mode determines how cross-section changes affect heating."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$\\sigma$ là độ dẫn điện. $A$ là diện tích tiết diện.", "$\\sigma$ denotes electrical conductivity. $A$ denotes cross-sectional area."⟩,
      ⟨"$P=\\int_V\\mathbf J\\cdot\\mathbf E\\,dV$", "$P=\\int_V\\mathbf J\\cdot\\mathbf E\\,dV$"⟩,
      ⟨"Tích vô hướng của mật độ dòng và điện trường cho công suất trên thể tích. Khi giảm tiết diện, công suất tổng thay đổi ngược chiều tùy giữ dòng hay giữ áp.", "The dot product of current density and field gives power per volume. Reducing area has opposite effects on total power at fixed current and at fixed voltage."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$R=8\\,\\Omega,\\ U=12\\,\\mathrm V$", "$R=8\\,\\Omega,\\ U=12\\,\\mathrm V$"⟩,
      ⟨"$P=\\frac{12^2}{8}\\,\\mathrm W=18\\,\\mathrm W$", "$P=\\frac{12^2}{8}\\,\\mathrm W=18\\,\\mathrm W$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Ấm điện 1.500 W chạy bốn phút tiêu thụ 0,1 kWh. Dòng điện làm nóng dây điện trở, rồi nhiệt truyền sang nước và một phần thoát ra môi trường.", "A 1,500 W kettle running for four minutes uses 0.1 kWh. Current heats a resistive element, which warms the water and loses some heat to its surroundings."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Khảo sát thực nghiệm nhiệt sinh ra trong vật dẫn điện.", "Investigates heat released in metallic conductors experimentally."⟩] }]
  confusions := [⟨"Công suất trên thể tích khác tổng công suất của dây.", "Volumetric heating differs from total wire power."⟩]
  selfCheck := [
    { q := ⟨"Dây dài 2 m, tiết diện một milimét vuông, độ dẫn năm mươi triệu siemens trên mét. Tìm điện trở.", "A two-metre wire has area one square millimetre and conductivity fifty million siemens per metre. Find its resistance."⟩, a := ⟨"$R=\\frac{2}{(5\\times10^7)(10^{-6})}\\,\\Omega=0.04\\,\\Omega$", "$R=\\frac{2}{(5\\times10^7)(10^{-6})}\\,\\Omega=0.04\\,\\Omega$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$(2I)^2R=4I^2R$", "$(2I)^2R=4I^2R$"⟩ }]
  scene := {
    alt := ⟨"Sợi dây nối với nguồn và đèn; các electron chạy dọc dây. Nút chọn vật liệu và thanh trượt đổi U, chiều dài, tiết diện.",
           "A wire connected to a source and a lamp, with electrons running along it. Buttons pick the material; sliders change U, length and thickness."⟩
    altLong := ⟨"Một sợi dây nằm ngang. Bên trái là pin, bên phải là cực dương đánh dấu màu đỏ. Các chấm xanh là electron chạy từ cực âm về phía cực dương. Mũi tên vàng chỉ chiều dòng điện quy ước, ngược chiều electron. Dây phía dưới dẫn về một bóng đèn. Số liệu R, I, P đổi theo vật liệu, chiều dài, tiết diện và hiệu điện thế.",
               "A horizontal wire. On the left is a battery, on the right a red positive terminal. Blue dots are electrons moving from the negative end toward the positive end. A yellow arrow shows the conventional current, which runs opposite to the electrons. A thin wire below leads to a lamp. R, I and P change with material, length, thickness and voltage."⟩
    caption := ⟨"Đổi vật liệu và tiết diện dây. Quan sát công suất khi giữ điện áp cố định.", "Change material and area. Observe power at fixed voltage."⟩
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
