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
    statement := ⟨"Vật 2 kg ở độ cao 5 m (lấy g ≈ 10 m/s² để ước lượng nhanh) có thế năng khoảng 100 J; rơi xuống chạm đất không ma sát thì có động năng 100 J và vận tốc 10 m/s.",
                  "A 2 kg object 5 m up (rounding g ≈ 10 m/s² for a quick estimate) has about 100 J of potential energy; falling to the ground without friction it has 100 J of kinetic energy and a speed of 10 m/s."⟩,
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
  lead := ⟨"Quả bóng rơi, con lắc đung đưa, bóng đèn sáng: ở đâu cũng có năng lượng chuyển từ dạng này sang dạng khác. Điều kỳ diệu nhất là tổng năng lượng không hề biến mất.",
           "A falling ball, a swinging pendulum, a glowing bulb: energy shifts from one form to another everywhere. The remarkable part is that the total never disappears."⟩
  concepts := ["nang-luong", "bao-toan-nang-luong"]
  core := [
    ⟨"Động năng là năng lượng của vật đang chuyển động: $W_d = \\frac{1}{2}mv^2$; thế năng trọng trường là năng lượng ở độ cao $h$: $W_t = mgh$.",
     "Kinetic energy belongs to motion: $K = \\frac{1}{2}mv^2$; gravitational potential energy belongs to height $h$: $U = mgh$."⟩,
    ⟨"Cơ năng là tổng động năng và thế năng: $W = W_d + W_t$. Khi con lắc đung đưa không ma sát, $W_t$ và $W_d$ đổi chỗ cho nhau liên tục còn $W$ giữ nguyên.",
     "Mechanical energy is kinetic plus potential energy: $E = K + U$. In a frictionless pendulum, $U$ and $K$ trade back and forth while $E$ stays constant."⟩,
    ⟨"Năng lượng không tự sinh ra cũng không tự mất đi; nó chỉ chuyển từ dạng này sang dạng khác hoặc truyền từ vật này sang vật khác.",
     "Energy is neither created nor destroyed on its own; it only changes form or transfers from one object to another."⟩,
    ⟨"Khi có ma sát và sức cản, một phần cơ năng biến thành nhiệt năng: cơ năng giảm dần nhưng tổng năng lượng (cơ năng $+$ nhiệt) vẫn bảo toàn.",
     "With friction and drag, part of the mechanical energy becomes heat: mechanical energy falls, yet total energy (mechanical $+$ heat) stays conserved."⟩
  ]
  sections := [
    { heading := ⟨"Động năng và thế năng", "Kinetic and potential energy"⟩
      paras := [
        ⟨"**Động năng** là năng lượng của vật đang chuyển động, tính bằng $W_d = \\frac{1}{2}mv^2$. Vật càng nặng hoặc chạy càng nhanh thì động năng càng lớn — đặc biệt khi vận tốc tăng gấp đôi, động năng tăng gấp $4$ lần.",
         "**Kinetic energy** is the energy of motion, given by $K = \\frac{1}{2}mv^2$. The heavier or faster an object moves, the more kinetic energy it carries — doubling speed quadruples kinetic energy."⟩,
        ⟨"**Thế năng trọng trường** là năng lượng của vật khi ở trên cao. Trong trọng trường đều gần mặt đất, $W_t = mgh$, với $h$ là độ cao so với mốc đã chọn và $g \\approx$ {q:luc-g} (khi tính nhẩm nhanh ta hay làm tròn $g \\approx 10\\,\\mathrm{m/s^2}$).",
         "**Gravitational potential energy** is stored energy due to height. Near the ground, $U = mgh$, where $h$ is the height above a chosen reference level and $g \\approx$ {q:luc-g} (often rounded to $10\\,\\mathrm{m/s^2}$ in quick mental estimates)."⟩
      ]
      bullets := [
        ⟨"**Cơ năng** là tổng của động năng và thế năng: $W = W_d + W_t$.",
         "**Mechanical energy** is the sum of kinetic and potential energy: $E = K + U$."⟩,
        ⟨"Năng lượng được đo bằng **jun** ($\\mathrm{J}$), với $1\\,\\mathrm{J} = 1\\,\\mathrm{N\\cdot m}$.",
         "Energy is measured in **joules** ($\\mathrm{J}$), with $1\\,\\mathrm{J} = 1\\,\\mathrm{N\\cdot m}$."⟩
      ]
      table := none },
    { heading := ⟨"Con lắc và ví dụ vật rơi", "The pendulum and a falling object"⟩
      paras := [
        ⟨"Hãy nhìn con lắc ở mô hình phía trên: ở hai điểm cao nhất, vận tốc bằng $0$ nên toàn bộ cơ năng là thế năng $W_t$. Khi đi qua điểm thấp nhất, độ cao bằng $0$ nên toàn bộ thế năng đã chuyển thành động năng $W_d$ lớn nhất.",
         "Watch the pendulum in the model above: at its highest points, speed is $0$ so all mechanical energy is potential energy $U$. At the lowest point, height is $0$ and all that potential energy has become peak kinetic energy $K$."⟩,
        ⟨"Tương tự, thả một vật $m = 2\\,\\mathrm{kg}$ từ độ cao $h = 5\\,\\mathrm{m}$: với $g \\approx 9.8\\,\\mathrm{m/s^2}$, thế năng ban đầu là $W_t = 2 \\times 9.8 \\times 5 = 98\\,\\mathrm{J}$ (ước lượng nhanh với $g \\approx 10\\,\\mathrm{m/s^2}$ được {q:nl-vi-du}). Khi chạm đất không có sức cản, toàn bộ thế năng đổi thành động năng: $\\frac{1}{2}mv^2 = mgh \\Rightarrow v = \\sqrt{2gh} \\approx 9.9\\,\\mathrm{m/s}$ (khoảng $10\\,\\mathrm{m/s}$).",
         "Likewise, drop a $m = 2\\,\\mathrm{kg}$ object from $h = 5\\,\\mathrm{m}$: using $g \\approx 9.8\\,\\mathrm{m/s^2}$, initial potential energy is $U = 2 \\times 9.8 \\times 5 = 98\\,\\mathrm{J}$ (a quick estimate with $g \\approx 10\\,\\mathrm{m/s^2}$ gives {q:nl-vi-du}). Reaching the ground without drag, all of it turns into kinetic energy: $\\frac{1}{2}mv^2 = mgh \\Rightarrow v = \\sqrt{2gh} \\approx 9.9\\,\\mathrm{m/s}$ (about $10\\,\\mathrm{m/s}$)."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Bảo toàn năng lượng", "Conservation of energy"⟩
      paras := [
        ⟨"Định luật bảo toàn năng lượng khẳng định: năng lượng **không tự sinh ra và không tự mất đi**, chỉ chuyển từ dạng này sang dạng khác hoặc truyền từ vật này sang vật khác.",
         "The law of conservation of energy states that energy is **never created or destroyed on its own**; it only converts from one form to another or moves between objects."⟩,
        ⟨"Khi bạn bật **ma sát và sức cản** ở con lắc, quả nặng dao động yếu dần rồi dừng lại. Cột cơ năng giảm xuống, nhưng cột **nhiệt** tăng lên đúng bằng phần hụt đó — tổng năng lượng vẫn đứng yên một mức.",
         "When you turn on **friction and drag** in the pendulum scene, the swing dies down. The mechanical energy bars shrink, yet the **heat** bar grows by the exact amount lost — the total stays flat."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Năng lượng trên hóa đơn tiền điện", "Energy on your electricity bill"⟩
      paras := [
        ⟨"Điện năng tiêu thụ bằng công suất không đổi nhân với thời gian: $A = P \\cdot t$ (nếu công suất thay đổi thì dùng công suất trung bình). Một thiết bị $1\\,\\mathrm{kW}$ chạy liên tục $1$ giờ tiêu thụ **$1\\,\\mathrm{kWh}$** (một “số điện”).",
         "Electrical energy used equals constant power times time: $E = P \\cdot t$ (for varying power, use average power). A $1\\,\\mathrm{kW}$ appliance running for $1$ hour uses **$1\\,\\mathrm{kWh}$**."⟩,
        ⟨"Đổi sang jun: $1\\,\\mathrm{kWh} = 1000\\,\\mathrm{W} \\times 3600\\,\\mathrm{s} = 3.6 \\times 10^6\\,\\mathrm{J}$, tức {q:nl-kwh-jun}.",
         "In joules: $1\\,\\mathrm{kWh} = 1000\\,\\mathrm{W} \\times 3600\\,\\mathrm{s} = 3.6 \\times 10^6\\,\\mathrm{J}$, which is {q:nl-kwh-jun}."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"Năng lượng “bị mất” thực ra đã biến thành nhiệt, âm thanh hoặc truyền sang môi trường xung quanh. Tổng năng lượng vẫn còn nguyên, chỉ không còn ở dạng có ích ta muốn.",
     "Energy that seems “lost” has actually become heat, sound or moved to the surroundings. The total still exists, just not in the useful form we wanted."⟩,
    ⟨"Năng lượng không phải là lực. Lực đo bằng $\\mathrm{N}$, còn năng lượng đo bằng $\\mathrm{J}$; xem thêm [bài Chuyển động và lực](lesson:chuyen-dong-va-luc).",
     "Energy is not force. Force is measured in $\\mathrm{N}$ while energy is measured in $\\mathrm{J}$; see [the Motion and Force lesson](lesson:chuyen-dong-va-luc)."⟩,
    ⟨"$\\mathrm{kWh}$ là đơn vị năng lượng, không phải công suất. Công suất ($\\mathrm{W}$ hay $\\mathrm{kW}$) cho biết năng lượng được tiêu thụ nhanh hay chậm mỗi giây.",
     "$\\mathrm{kWh}$ is a unit of energy, not power. Power ($\\mathrm{W}$ or $\\mathrm{kW}$) measures how rapidly energy is used each second."⟩
  ]
  selfCheck := [
    { q := ⟨"Một vật $2\\,\\mathrm{kg}$ ở độ cao $5\\,\\mathrm{m}$ (lấy $g \\approx 9.8\\,\\mathrm{m/s^2}$; ước lượng nhanh $10\\,\\mathrm{m/s^2}$). Thế năng trọng trường bằng bao nhiêu?",
            "A $2\\,\\mathrm{kg}$ object is $5\\,\\mathrm{m}$ high (using $g \\approx 9.8\\,\\mathrm{m/s^2}$, or $10\\,\\mathrm{m/s^2}$ for a quick estimate). What is its gravitational potential energy?"⟩,
      a := ⟨"$W_t = mgh = 2 \\times 9.8 \\times 5 = 98\\,\\mathrm{J}$ (ước lượng nhanh với $g = 10\\,\\mathrm{m/s^2}$ cho $100\\,\\mathrm{J}$).",
            "$U = mgh = 2 \\times 9.8 \\times 5 = 98\\,\\mathrm{J}$ (a quick estimate with $g = 10\\,\\mathrm{m/s^2}$ gives $100\\,\\mathrm{J}$)."⟩ },
    { q := ⟨"Thả vật trên từ trạng thái nghỉ và bỏ qua sức cản, vận tốc ngay trước khi chạm đất xấp xỉ bao nhiêu?",
            "Released from rest with no drag, what is the object's speed right before hitting the ground?"⟩,
      a := ⟨"Từ $\\frac{1}{2}mv^2 = mgh \\Rightarrow v = \\sqrt{2gh} = \\sqrt{2 \\times 9.8 \\times 5} \\approx 9.9\\,\\mathrm{m/s}$ (ước lượng nhanh: $10\\,\\mathrm{m/s}$).",
            "From $\\frac{1}{2}mv^2 = mgh \\Rightarrow v = \\sqrt{2gh} = \\sqrt{2 \\times 9.8 \\times 5} \\approx 9.9\\,\\mathrm{m/s}$ (quick estimate: $10\\,\\mathrm{m/s}$)."⟩ },
    { q := ⟨"Một bóng đèn $100\\,\\mathrm{W}$ bật liên tục trong $10$ giờ tiêu thụ bao nhiêu $\\mathrm{kWh}$?",
            "A $100\\,\\mathrm{W}$ lamp stays on for $10$ hours. How many $\\mathrm{kWh}$ does it use?"⟩,
      a := ⟨"$100\\,\\mathrm{W} = 0.1\\,\\mathrm{kW}$, nên $A = 0.1\\,\\mathrm{kW} \\times 10\\,\\mathrm{h} = 1\\,\\mathrm{kWh}$.",
            "$100\\,\\mathrm{W} = 0.1\\,\\mathrm{kW}$, so $E = 0.1\\,\\mathrm{kW} \\times 10\\,\\mathrm{h} = 1\\,\\mathrm{kWh}$."⟩ }
  ]
  scene := {
    alt := ⟨"Con lắc đung đưa; ba cột bên phải cho thấy thế năng, động năng và nhiệt đổi theo thời gian.",
           "A swinging pendulum; three bars on the right show how potential energy, kinetic energy and heat change over time."⟩
    altLong := ⟨"Quả nặng màu vàng treo trên sợi dây, đung đưa qua lại. Ba cột: cột xanh dương là thế năng, cột xanh lá là động năng, cột đỏ là nhiệt. Thanh trượt đổi góc lệch ban đầu; nút chọn có hoặc không có ma sát và sức cản.",
               "A yellow weight hangs on a string and swings back and forth. Three bars: the blue bar is potential energy, the green bar is kinetic energy, the red bar is heat. The slider changes the starting angle; buttons choose friction and drag on or off."⟩
    caption := ⟨"Quả nặng {q:nl-con-lac-khoi-luong} treo dây dài {q:nl-con-lac-dai} với $g = 9.8\\,\\mathrm{m/s^2}$. Ba cột hiển thị thế năng $W_t$, động năng $W_d$ và nhiệt năng; tổng của chúng luôn bằng năng lượng ban đầu.",
               "A {q:nl-con-lac-khoi-luong} bob on a {q:nl-con-lac-dai} string with $g = 9.8\\,\\mathrm{m/s^2}$. The three bars show potential energy $U$, kinetic energy $K$ and heat; together they always equal the starting energy."⟩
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
