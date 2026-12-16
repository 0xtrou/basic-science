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
  lead := ⟨"Dẫn điện liên tục và công suất Joule. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Continuum conduction and Joule heating. Examine the model, its assumptions and its limits."⟩
  concepts := ["dong-dien", "dien-tro"]
  core := [
    ⟨"Với vật liệu ohmic đẳng hướng, mật độ dòng J=σE. Dây đều có E=U/L và I=JA nên R=L/(σA). Công suất trên đơn vị thể tích là J·E.", "In an isotropic ohmic medium current density J=σE. A uniform wire has E=U/L and I=JA, giving R=L/(σA). Volumetric power is J·E."⟩,
    ⟨"Dây có σ=5×10⁷ S/m, A=1 mm² và L=2 m cho R=0,04 Ω. Ở I=5 A, P=I²R=1 W.", "For σ=5×10⁷ S/m, A=1 mm² and L=2 m, R=0.04 Ω. At I=5 A the power I²R is 1 W."⟩,
    ⟨"R tăng gấp đôi nên U²/R giảm một nửa nếu nhiệt độ không đổi.", "R doubles, halving U²/R at constant temperature."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Công suất trên điện trở 8 Ω ở 12 V?", "Power in 8 Ω at 12 V?"⟩, ⟨"P = 12²/8 = 18 W", "P = 12²/8 = 18 W"⟩] }]
  confusions := [⟨"R tăng gấp đôi nên U²/R giảm một nửa nếu nhiệt độ không đổi.", "R doubles, halving U²/R at constant temperature."⟩]
  selfCheck := [
    { q := ⟨"Giảm nửa diện tích ở điện áp cố định thì sao?", "What if area halves at fixed voltage?"⟩, a := ⟨"R tăng gấp đôi nên U²/R giảm một nửa nếu nhiệt độ không đổi.", "R doubles, halving U²/R at constant temperature."⟩ },
    { q := ⟨"Công suất trên điện trở 8 Ω ở 12 V?", "Power in 8 Ω at 12 V?"⟩, a := ⟨"P = 12²/8 = 18 W", "P = 12²/8 = 18 W"⟩ }]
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
