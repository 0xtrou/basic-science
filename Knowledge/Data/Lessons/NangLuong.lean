import Knowledge.Basic
namespace Knowledge.Data.NangLuong
open Knowledge

/-- Facts of lesson `nang-luong`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "nl-dong-nang", concept := "nang-luong",
    statement := ⟨"Vật đang chuyển động có động năng: Wđ = ½·m·v².",
                  "A moving object has kinetic energy: K = ½·m·v²."⟩,
    sources := [{ subject := .ly, lop := 8 }, { subject := .ly, lop := 10 }] },
  { id := "nl-the-nang", concept := "nang-luong",
    statement := ⟨"Vật ở trên cao có thế năng trọng trường: Wt = m·g·h (h là độ cao so với mốc chọn).",
                  "An object up high has gravitational potential energy: U = m·g·h (h is the height above a chosen level)."⟩,
    sources := [{ subject := .ly, lop := 8 }, { subject := .ly, lop := 10 }] },
  { id := "nl-co-nang", concept := "nang-luong",
    statement := ⟨"Cơ năng là tổng của động năng và thế năng.",
                  "Mechanical energy is kinetic plus potential energy."⟩,
    sources := [{ subject := .ly, lop := 8 }] },
  { id := "nl-don-vi", concept := "nang-luong",
    statement := ⟨"Năng lượng được đo bằng jun (J).",
                  "Energy is measured in joules (J)."⟩,
    sources := [{ subject := .ly, lop := 8 }] },
  { id := "nl-bao-toan", concept := "bao-toan-nang-luong",
    statement := ⟨"Năng lượng không tự sinh ra và không tự mất đi; nó chỉ chuyển từ dạng này sang dạng khác hoặc từ vật này sang vật khác.",
                  "Energy is neither created nor destroyed; it only changes form or moves from one object to another."⟩,
    sources := [{ subject := .ly, lop := 8 }, { subject := .ly, lop := 10 }] },
  { id := "nl-ma-sat", concept := "bao-toan-nang-luong",
    statement := ⟨"Khi có ma sát hay sức cản, một phần cơ năng biến thành nhiệt: cơ năng giảm nhưng tổng năng lượng không đổi.",
                  "With friction or drag, part of the mechanical energy turns into heat: it falls, but the total energy stays the same."⟩,
    sources := [{ subject := .ly, lop := 8 }] },
  { id := "nl-vi-du", concept := "nang-luong",
    statement := ⟨"Vật 2 kg ở độ cao 5 m (lấy g = 10 m/s²) có thế năng 100 J; rơi xuống chạm đất không ma sát thì có động năng 100 J và vận tốc 10 m/s.",
                  "A 2 kg object 5 m up (taking g = 10 m/s²) has 100 J of potential energy; falling to the ground without friction it has 100 J of kinetic energy and a speed of 10 m/s."⟩,
    quantity := some ⟨100, 0, "J"⟩,
    sources := [{ subject := .ly, lop := 10 }] },
  { id := "nl-dien-nang", concept := "bao-toan-nang-luong",
    statement := ⟨"Điện năng dùng = công suất (không đổi) × thời gian; 1 kWh là điện năng của thiết bị công suất 1 kW chạy trong 1 giờ.",
                  "Electrical energy used = constant power × time; 1 kWh is what a 1 kW device uses in one hour."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "nl-kwh-jun", concept := "bao-toan-nang-luong",
    statement := ⟨"1 kWh bằng 3,6 triệu jun.",
                  "1 kWh equals 3.6 million joules."⟩,
    quantity := some ⟨36, 5, "J"⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "nl-con-lac-dai", concept := "nang-luong",
    statement := ⟨"Con lắc trong hình có dây dài 3 m.",
                  "The pendulum in the picture has a 3 m string."⟩,
    quantity := some ⟨3, 0, "m"⟩ },
  { id := "nl-con-lac-khoi-luong", concept := "nang-luong",
    statement := ⟨"Quả nặng của con lắc trong hình có khối lượng 1 kg.",
                  "The weight of the pendulum in the picture has a mass of 1 kg."⟩,
    quantity := some ⟨1, 0, "kg"⟩ },
  { id := "nl-con-lac-can", concept := "nang-luong",
    statement := ⟨"Khi bật ma sát, lực cản làm vận tốc giảm với hệ số 0,25 mỗi giây (lực cản tỉ lệ với vận tốc).",
                  "With friction on, drag slows the swing at a rate of 0.25 per second (drag proportional to speed)."⟩,
    quantity := some ⟨25, -2, "s⁻¹"⟩ }
]

/-- Lesson `nang-luong` (Bài 6, môn Vật lý, giai đoạn 1). -/
def lesson : Option Lesson := some {
  slug := "nang-luong"
  description := ⟨"Dao động và tuyến tính hóa. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Oscillations and linearization. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Ước lượng hiệu chỉnh tương đối bậc thấp nhất ở biên độ 0,2 radian.", "Estimate the leading relative correction at 0.2 radians."⟩
  concepts := ["nang-luong", "bao-toan-nang-luong"]
  core := [
    ⟨"Lấy mômen trọng lực quanh điểm treo của con lắc đơn không ma sát. Lực căng đi qua điểm treo nên không đóng góp mômen.", "Take the gravitational torque about the pivot of an undamped simple pendulum. Tension passes through the pivot and contributes no torque."⟩,
    ⟨"$mL^2\\ddot\\theta=-mgL\\sin\\theta$", "$mL^2\\ddot\\theta=-mgL\\sin\\theta$"⟩,
    ⟨"$\\sin\\theta\\approx\\theta\\Rightarrow T_0=2\\pi\\sqrt{L/g}$", "$\\sin\\theta\\approx\\theta\\Rightarrow T_0=2\\pi\\sqrt{L/g}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Mômen lực và góc radian", "**Prerequisites** · Torque and radians"⟩, ⟨"Đồng hồ con lắc cần chu kỳ ổn định khi biên độ giảm dần do ma sát.", "Pendulum clocks need stable periods as friction reduces amplitude."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$L$ là chiều dài dây. $\\theta_0$ là biên độ góc theo radian.", "$L$ denotes pendulum length. $\\theta_0$ denotes amplitude in radians."⟩,
      ⟨"$\\ddot\\theta+(g/L)\\theta\\approx0,\\quad\\omega_0=\\sqrt{g/L}$", "$\\ddot\\theta+(g/L)\\theta\\approx0,\\quad\\omega_0=\\sqrt{g/L}$"⟩,
      ⟨"Tuyến tính hóa quanh cân bằng bền đòi hỏi góc nhỏ tính bằng radian. Khi biên độ tăng, chu kỳ thực dài hơn dự đoán tuyến tính.", "Linearization about stable equilibrium requires a small angle in radians. Larger amplitudes lengthen the period beyond the linear prediction."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$L=0.25\\,\\mathrm m,\\ g=9.81\\,\\mathrm{m/s^2}$", "$L=0.25\\,\\mathrm m,\\ g=9.81\\,\\mathrm{m/s^2}$"⟩,
      ⟨"$T_0=2\\pi\\sqrt{0.25/9.81}\\,\\mathrm s\\approx1.00\\,\\mathrm s$", "$T_0=2\\pi\\sqrt{0.25/9.81}\\,\\mathrm s\\approx1.00\\,\\mathrm s$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Hai xích đu có dây dài khác nhau sẽ dần lệch nhịp dù cùng được thả một lúc. Với góc nhỏ, dây dài gấp bốn lần cho chu kỳ dài gấp đôi.", "Two playground swings with different chain lengths drift out of step when released together. At small angles four times the length gives twice the period."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Xét sự phụ thuộc của chu kỳ vào biên độ lớn.", "Examines the period beyond small oscillations."⟩] }]
  confusions := [⟨"Tăng gấp đôi độ dài chỉ làm chu kỳ góc nhỏ tăng theo căn bậc hai của hai.", "Doubling the length increases the small-angle period by a factor of the square root of two."⟩]
  selfCheck := [
    { q := ⟨"Ước lượng hiệu chỉnh tương đối bậc thấp nhất ở biên độ 0,2 radian.", "Estimate the leading relative correction at 0.2 radians."⟩, a := ⟨"$\\frac{T-T_0}{T_0}\\approx\\frac{\\theta_0^2}{16}=0.0025$", "$\\frac{T-T_0}{T_0}\\approx\\frac{\\theta_0^2}{16}=0.0025$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\sqrt{4L/g}=2\\sqrt{L/g}$", "$\\sqrt{4L/g}=2\\sqrt{L/g}$"⟩ }]
  scene := {
    alt := ⟨"Con lắc đung đưa; ba cột bên phải cho thấy thế năng, động năng và nhiệt đổi theo thời gian.",
           "A swinging pendulum; three bars on the right show how potential energy, kinetic energy and heat change over time."⟩
    altLong := ⟨"Quả nặng màu vàng treo trên sợi dây, đung đưa qua lại. Ba cột: cột xanh dương là thế năng, cột xanh lá là động năng, cột đỏ là nhiệt. Thanh trượt đổi góc lệch ban đầu; nút chọn có hoặc không có ma sát và sức cản.",
               "A yellow weight hangs on a string and swings back and forth. Three bars: the blue bar is potential energy, the green bar is kinetic energy, the red bar is heat. The slider changes the starting angle; buttons choose friction and drag on or off."⟩
    caption := ⟨"Quả nặng {q:nl-con-lac-khoi-luong} treo dây dài {q:nl-con-lac-dai}, chuyển động tính từ phương trình của con lắc. Ba cột là thế năng, động năng và nhiệt; cộng lại luôn bằng năng lượng lúc đầu. Ma sát ở đây là lực cản đơn giản, tỉ lệ với vận tốc.",
               "A {q:nl-con-lac-khoi-luong} weight on a {q:nl-con-lac-dai} string, moving according to the pendulum's equation of motion. The three bars are potential energy, kinetic energy and heat; together they always add up to the starting energy. Friction here is a simple drag proportional to speed."⟩
    data := []
    facts := ["luc-g", "nl-con-lac-dai", "nl-con-lac-khoi-luong", "nl-con-lac-can"]
    labels := [
      { key := "amp-label", text := ⟨"Góc lệch ban đầu", "Starting angle"⟩ },
      { key := "fric-label", text := ⟨"Ma sát và sức cản", "Friction and drag"⟩ },
      { key := "fric-none", text := ⟨"Không có", "None"⟩ },
      { key := "fric-some", text := ⟨"Có", "Yes"⟩ },
      { key := "ro-wt", text := ⟨"Thế năng", "Potential energy"⟩ },
      { key := "ro-wd", text := ⟨"Động năng", "Kinetic energy"⟩ },
      { key := "ro-heat", text := ⟨"Nhiệt (năng lượng \"thất thoát\")", "Heat (energy \"lost\" as warmth)"⟩ },
      { key := "ro-sum", text := ⟨"Tổng (không đổi)", "Total (constant)"⟩ },
      { key := "ro-period", text := ⟨"Chu kỳ đo được", "Measured period"⟩ },
      { key := "fmt-j", text := ⟨"{v} J", "{v} J"⟩ },
      { key := "fmt-s", text := ⟨"{v} s", "{v} s"⟩ },
      { key := "lbl-wt", text := ⟨"thế năng", "potential"⟩ },
      { key := "lbl-wd", text := ⟨"động năng", "kinetic"⟩ },
      { key := "lbl-heat", text := ⟨"nhiệt", "heat"⟩ }
    ]
  }
}

end Knowledge.Data.NangLuong
