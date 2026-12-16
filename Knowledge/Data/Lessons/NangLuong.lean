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
  description := ⟨"Động năng, thế năng và cơ năng. Năng lượng không tự mất đi: ma sát biến một phần thành nhiệt. Xem con lắc đổi năng lượng.",
                  "Kinetic and potential energy. Energy is never lost on its own: friction turns part of it into heat. Watch a pendulum trade energy."⟩
  lead := ⟨"Quả bóng rơi, con lắc đung đưa, bóng đèn sáng: ở đâu cũng có năng lượng đổi từ dạng này sang dạng khác. Điều kỳ diệu là tổng của chúng không đổi.",
           "A falling ball, a swinging pendulum, a glowing bulb: energy changes from one form to another everywhere. The remarkable part is that the total stays the same."⟩
  concepts := ["nang-luong", "bao-toan-nang-luong"]
  core := [
    ⟨"Động năng là năng lượng của vật đang chuyển động; thế năng trọng trường là năng lượng của vật ở trên cao, phụ thuộc vào mốc đã chọn. Vật bị biến dạng đàn hồi cũng có thế năng đàn hồi.",
     "Kinetic energy belongs to a moving object; gravitational potential energy belongs to an object held up high and depends on the chosen reference level. An elastically deformed object also has elastic potential energy."⟩,
    ⟨"Cơ năng là tổng động năng và thế năng.",
     "Mechanical energy is kinetic plus potential energy."⟩,
    ⟨"Năng lượng không tự sinh ra cũng không tự mất đi; nó chỉ đổi dạng hoặc chuyển từ vật này sang vật khác.",
     "Energy is neither created nor destroyed on its own; it only changes form or moves from one object to another."⟩,
    ⟨"Ma sát và sức cản thường biến một phần cơ năng thành nhiệt năng, nên cơ năng giảm đi. Ma sát nghỉ không nhất thiết làm giảm cơ năng.",
     "Friction and drag usually convert part of the mechanical energy into internal (thermal) energy, so the mechanical energy drops; static friction does not necessarily reduce it."⟩
  ]
  sections := [
    { heading := ⟨"Động năng và thế năng", "Kinetic and potential energy"⟩
      paras := [
        ⟨"**Động năng** là năng lượng của vật đang chuyển động, tính bằng Wđ = ½·m·v². Vật càng nặng hoặc càng nhanh thì động năng càng lớn.",
         "**Kinetic energy** is the energy of a moving object: K = ½·m·v². The heavier or faster the object, the more kinetic energy it has."⟩,
        ⟨"**Thế năng trọng trường** là năng lượng của vật ở trên cao. Trong trọng trường đều, Wt = m·g·h, với h là độ cao so với mốc đã chọn.",
         "**Gravitational potential energy** is the energy of an object up high. In a uniform gravitational field, U = m·g·h, where h is its height above a chosen level."⟩
      ]
      bullets := [
        ⟨"Cơ năng là tổng của động năng và thế năng.",
         "Mechanical energy is kinetic energy plus potential energy."⟩,
        ⟨"Năng lượng đo bằng **jun** (J).",
         "Energy is measured in **joules** (J)."⟩
      ]
      table := none },
    { heading := ⟨"Ví dụ: vật rơi", "Example: a falling object"⟩
      paras := [
        ⟨"Thả một vật 2 kg từ độ cao 5 m (lấy g = 10 m/s²). Lúc đầu nó có thế năng {q:nl-vi-du}.",
         "Drop a 2 kg object from 5 m up (taking g = 10 m/s²). At the start it has {q:nl-vi-du} of potential energy."⟩,
        ⟨"Khi chạm đất, nếu không có ma sát thì toàn bộ thế năng đã chuyển thành động năng: ½·2·v² = 100, nên v = 10 m/s.",
         "On landing, with no friction, all the potential energy has become kinetic energy: ½·2·v² = 100, so v = 10 m/s."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Bảo toàn năng lượng", "Conservation of energy"⟩
      paras := [
        ⟨"Năng lượng **không tự sinh ra và không tự mất đi**. Nó chỉ chuyển từ dạng này sang dạng khác, hoặc từ vật này sang vật khác.",
         "Energy is **never created or destroyed on its own**. It only changes form, or moves from one object to another."⟩,
        ⟨"Khi có **ma sát** hoặc sức cản, một phần cơ năng biến thành **nhiệt**. Cơ năng giảm đi, nhưng tổng năng lượng vẫn không đổi.",
         "When **friction** or drag is present, part of the mechanical energy turns into **heat**. Mechanical energy drops, but the total energy stays the same."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Năng lượng trong hóa đơn tiền điện", "Energy on your electricity bill"⟩
      paras := [
        ⟨"Điện năng dùng bằng công suất nhân với thời gian (khi công suất không đổi; nếu công suất thay đổi thì dùng công suất trung bình). Một thiết bị 1 kW chạy trong 1 giờ dùng hết **1 kWh**, đơn vị thường thấy trên hóa đơn điện.",
         "Electrical energy used equals power times time (if power is constant; otherwise use the average power). A 1 kW device running for 1 hour uses **1 kWh**, the unit you see on an electricity bill."⟩,
        ⟨"Một kWh bằng {q:nl-kwh-jun}.",
         "One kWh equals {q:nl-kwh-jun}."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"Năng lượng 'bị mất' thường đã chuyển thành nhiệt, truyền sang vật khác, hoặc đổi sang dạng khác như âm thanh. Nó vẫn còn, chỉ không còn ở dạng ta cần.",
     "Energy that seems 'lost' has usually turned into heat, passed to other objects, or changed into another form such as sound. It still exists, just not in the form we wanted."⟩,
    ⟨"Năng lượng không phải là lực. Lực đo bằng N, còn năng lượng đo bằng J; xem thêm [Bài 5](lesson:chuyen-dong-va-luc).",
     "Energy is not force. Force is measured in N and energy in J; see also [Lesson 5](lesson:chuyen-dong-va-luc)."⟩,
    ⟨"kWh là đơn vị năng lượng, không phải công suất. Công suất cho biết năng lượng được dùng nhanh hay chậm.",
     "kWh is a unit of energy, not power. Power tells how quickly energy is used."⟩
  ]
  selfCheck := [
    { q := ⟨"Một vật 2 kg ở độ cao 5 m, lấy g = 10 m/s². Nó có thế năng bao nhiêu?",
            "An object of 2 kg is 5 m up, taking g = 10 m/s². How much potential energy does it have?"⟩,
      a := ⟨"Wt = m·g·h = 2 × 10 × 5 = 100 J.",
            "U = m·g·h = 2 × 10 × 5 = 100 J."⟩ },
    { q := ⟨"Thả vật đó từ trạng thái nghỉ, khi chạm đất nếu không có ma sát thì vận tốc bằng bao nhiêu?",
            "Released from rest, when that object hits the ground with no friction, what is its speed?"⟩,
      a := ⟨"Động năng ngay trước khi chạm đất bằng thế năng ban đầu: ½·2·v² = 100, nên v = 10 m/s.",
            "Kinetic energy just before impact equals the initial gravitational potential energy: ½·2·v² = 100, so v = 10 m/s."⟩ },
    { q := ⟨"Bóng đèn 100 W bật liên tục trong 10 giờ dùng bao nhiêu kWh?",
            "A 100 W bulb is on for 10 hours. How many kWh does it use?"⟩,
      a := ⟨"100 W = 0,1 kW; 0,1 kW × 10 giờ = 1 kWh.",
            "100 W = 0.1 kW; 0.1 kW × 10 hours = 1 kWh."⟩ }
  ]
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
