import Knowledge.Basic
namespace Knowledge.Data.ChuyenDongVaLuc
open Knowledge

/-- Facts of lesson `chuyen-dong-va-luc`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "cd-van-toc", concept := "chuyen-dong",
    statement := ⟨"Tốc độ trung bình cho biết vật chuyển động nhanh hay chậm: v = s / t (quãng đường chia cho thời gian).",
                  "Average speed tells how fast something moves: v = s / t (distance divided by time)."⟩,
    sources := [{ subject := .ly, lop := 8 }] },
  { id := "cd-doi-don-vi", concept := "chuyen-dong",
    statement := ⟨"Đổi đơn vị: 1 m/s bằng 3,6 km/h.",
                  "Unit conversion: 1 m/s equals 3.6 km/h."⟩,
    quantity := some ⟨36, -1, "km/h"⟩,
    sources := [{ subject := .ly, lop := 8 }] },
  { id := "luc-tac-dung", concept := "luc",
    statement := ⟨"Lực có thể làm vật biến dạng hoặc làm thay đổi vận tốc (nhanh lên, chậm lại, đổi hướng).",
                  "A force can deform an object or change its velocity (speed up, slow down, turn)."⟩,
    sources := [{ subject := .ly, lop := 8 }] },
  { id := "luc-quan-tinh", concept := "luc",
    statement := ⟨"Khi không có lực tác dụng (hoặc các lực cân bằng), vật đứng yên vẫn đứng yên, vật đang chuyển động cứ chuyển động thẳng đều: đó là quán tính.",
                  "With no force (or balanced forces) a resting object stays at rest and a moving one keeps moving in a straight line at constant speed: this is inertia."⟩,
    sources := [{ subject := .ly, lop := 8 }] },
  { id := "luc-newton2", concept := "luc",
    statement := ⟨"Gia tốc của vật tỉ lệ thuận với hợp lực tác dụng lên vật và tỉ lệ nghịch với khối lượng: a = F / m.",
                  "An object's acceleration is proportional to the net force on it and inversely proportional to its mass: a = F / m."⟩,
    sources := [{ subject := .ly, lop := 10 }] },
  { id := "luc-niuton", concept := "luc",
    statement := ⟨"1 niutơn (N) là lực làm một vật khối lượng 1 kg thu gia tốc 1 m/s².",
                  "One newton (N) is the force that gives a 1 kg object an acceleration of 1 m/s²."⟩,
    sources := [{ subject := .ly, lop := 10 }] },
  { id := "luc-g", concept := "luc",
    statement := ⟨"Gia tốc rơi tự do ở gần mặt đất là g ≈ 9,8 m/s² (ở THCS hay làm tròn 10).",
                  "Near the ground, free-fall acceleration is g ≈ 9.8 m/s² (often rounded to 10 in school)."⟩,
    quantity := some ⟨98, -1, "m/s²"⟩,
    sources := [{ subject := .ly, lop := 10 }] },
  { id := "luc-roi-tu-do", concept := "luc",
    statement := ⟨"Khi bỏ qua sức cản của không khí, mọi vật rơi tự do với cùng gia tốc g, nặng hay nhẹ đều như nhau.",
                  "Ignoring air resistance, every freely falling object has the same acceleration g, heavy or light."⟩,
    sources := [{ subject := .ly, lop := 10 }] },
  { id := "luc-trong-luong", concept := "luc",
    statement := ⟨"Khối lượng đo bằng kg; trọng lượng là lực hút của Trái Đất, đo bằng N, và P = m·g.",
                  "Mass is measured in kg; weight is the pull of the Earth, measured in N, and P = m·g."⟩,
    sources := [{ subject := .ly, lop := 8 }] },
  { id := "luc-ma-sat", concept := "luc",
    statement := ⟨"Lực ma sát cản chuyển động giữa hai bề mặt tiếp xúc; ma sát trượt có độ lớn F = μ·N (N là áp lực); trên mặt phẳng ngang không có lực thẳng đứng khác thì N = m·g và F = μ·m·g (μ là hệ số ma sát).",
                  "Friction resists motion between touching surfaces; sliding friction is F = μ·N (N is the normal force); on a horizontal surface with no other vertical force, N = m·g and F = μ·m·g (μ is the friction coefficient)."⟩,
    sources := [{ subject := .ly, lop := 10 }] },
  { id := "cd-hsms", concept := "luc",
    statement := ⟨"Hệ số ma sát giữa xe và đường ray trong hình là 0,2.",
                  "The friction coefficient between the cart and the track in the picture is 0.2."⟩,
    quantity := some ⟨2, -1, ""⟩ },
  { id := "cd-duong-ray", concept := "chuyen-dong",
    statement := ⟨"Đường ray trong hình dài 10 m.",
                  "The track in the picture is 10 m long."⟩,
    quantity := some ⟨10, 0, "m"⟩ }
]

/-- Lesson `chuyen-dong-va-luc` (Bài 5, môn Vật lý, giai đoạn 1). -/
def lesson : Option Lesson := some {
  slug := "chuyen-dong-va-luc"
  description := ⟨"Vì sao xe đẩy nhẹ chạy nhanh hơn? Vận tốc, lực, gia tốc và ma sát. Kéo thanh trượt để thử các lực và khối lượng khác nhau.",
                  "Why does a light cart speed up faster? Speed, force, acceleration and friction. Use the sliders to try different forces and masses."⟩
  lead := ⟨"Vì sao xe đẩy nhẹ thì chạy nhanh dần, còn xe đầy hàng thì ì ạch? Câu trả lời nằm trong một công thức rất gọn: a = F / m, với F là hợp lực tác dụng lên xe.",
           "Why does a light cart speed up quickly while a loaded one crawls? The answer is one short formula: a = F / m, where F is the net force on the cart."⟩
  concepts := ["chuyen-dong", "luc"]
  core := [
    ⟨"Tốc độ trung bình là quãng đường chia cho thời gian. Lực không cần để giữ vật chuyển động; lực làm thay đổi vận tốc.",
     "Average speed is distance divided by time. A force is not needed to keep an object moving; a force changes its velocity."⟩,
    ⟨"Gia tốc a = F / m, với F là hợp lực: hợp lực càng lớn thì gia tốc càng lớn; khối lượng càng lớn thì vận tốc càng khó đổi. Hợp lực có thể làm vật chậm lại hoặc đổi hướng.",
     "Acceleration a = F / m, where F is the net force: a bigger net force gives a bigger acceleration; a bigger mass makes its velocity harder to change. The net force can also slow an object down or change its direction."⟩,
    ⟨"Ma sát thường cản chuyển động và làm vật chậm lại; nhưng ma sát nghỉ có thể giúp vật tăng tốc, như khi bánh xe bắt đầu chạy.",
     "Friction usually resists motion and slows an object down, but static friction can speed an object up, such as when a wheel starts to roll."⟩,
    ⟨"Khối lượng và trọng lượng khác nhau. Rơi tự do thì mọi vật có cùng gia tốc g ≈ {q:luc-g}.",
     "Mass and weight are different. In free fall every object has the same acceleration, g ≈ {q:luc-g}."⟩
  ]
  sections := [
    { heading := ⟨"Vận tốc", "Speed"⟩
      paras := [
        ⟨"**Tốc độ trung bình** cho biết vật đi nhanh hay chậm: lấy quãng đường chia cho thời gian, v = s / t. Đổi đơn vị: 1 m/s bằng {q:cd-doi-don-vi}.",
         "**Average speed** tells how fast something moves: distance divided by time, v = s / t. Unit conversion: 1 m/s equals {q:cd-doi-don-vi}."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Lực làm gì?", "What does a force do?"⟩
      paras := [
        ⟨"Lực có thể làm vật **biến dạng** (như lò xo bị kéo giãn) hoặc làm **thay đổi vận tốc**: nhanh lên, chậm lại hoặc đổi hướng.",
         "A force can **deform** an object (like stretching a spring) or **change its velocity**: speed it up, slow it down or turn it."⟩
      ]
      bullets := [
        ⟨"Vật đứng yên vẫn đứng yên, vật đang chạy thẳng đều vẫn chạy tiếp, khi các lực cân bằng hoặc không có lực nào. Đó là **quán tính**.",
         "A resting object stays at rest, and a moving one keeps going straight at steady speed, when forces are balanced or absent. This is **inertia**."⟩
      ]
      table := none },
    { heading := ⟨"a = F / m", "a = F / m"⟩
      paras := [
        ⟨"Gia tốc a của vật tỉ lệ thuận với hợp lực F và tỉ lệ nghịch với khối lượng m: **a = F / m**. Hợp lực càng lớn thì gia tốc càng lớn; xe càng nặng thì tăng tốc càng chậm.",
         "An object's acceleration **a** is proportional to the net force F and inversely proportional to its mass m: **a = F / m**. A bigger net force gives a larger acceleration; a heavier cart speeds up more slowly."⟩,
        ⟨"Một **niutơn** (N) là lực làm một vật khối lượng 1 kg thu gia tốc 1 m/s².",
         "One **newton** (N) is the force that gives a 1 kg object an acceleration of 1 m/s²."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Ma sát và rơi tự do", "Friction and free fall"⟩
      paras := [
        ⟨"**Ma sát** cản chuyển động giữa hai bề mặt tiếp xúc. Độ lớn ma sát trượt là F = μ·N, với N là áp lực của vật lên mặt tiếp xúc. Trên mặt phẳng ngang, nếu không có lực thẳng đứng nào khác thì N = m·g, nên F = μ·m·g (μ là hệ số ma sát).",
         "**Friction** resists motion between two surfaces in contact. Sliding friction is F = μ·N, where N is the normal force from the surface. On a flat, level surface with no other vertical force, N = m·g, so F = μ·m·g (μ is the friction coefficient)."⟩,
        ⟨"**Trọng lượng** là lực Trái Đất hút vật, đo bằng niutơn (N), tính bằng P = m·g. **Khối lượng** đo bằng kg.",
         "**Weight** is the pull of the Earth on an object, measured in newtons (N), with P = m·g. **Mass** is measured in kg."⟩,
        ⟨"Gần mặt đất, gia tốc rơi tự do là g ≈ {q:luc-g}; ở THCS người ta hay làm tròn thành 10.",
         "Near the ground, the free-fall acceleration is g ≈ {q:luc-g}; in school it is often rounded to 10."⟩
      ]
      bullets := [
        ⟨"Bỏ qua sức cản của không khí, mọi vật rơi tự do với cùng gia tốc g, nặng hay nhẹ đều như nhau.",
         "Ignoring air resistance, every freely falling object has the same acceleration g, heavy or light."⟩
      ]
      table := none }
  ]
  confusions := [
    ⟨"Cần lực để duy trì chuyển động là hiểu sai: lực làm **thay đổi** vận tốc. Vật chậm dần vì có ma sát hoặc lực cản, không phải vì thiếu lực đẩy.",
     "Thinking a force is needed to keep something moving is a mistake: a force **changes** velocity. Things slow down because friction or drag acts on them, not because a push is missing."⟩,
    ⟨"Vật nặng rơi nhanh hơn vật nhẹ là hiểu sai: khi bỏ qua không khí thì chúng rơi như nhau.",
     "A heavy object falling faster than a light one is a mistake: ignoring air, they fall together."⟩,
    ⟨"Khối lượng (kg) không phải trọng lượng (N). Khối lượng đo lượng vật chất, còn trọng lượng là lực hút của Trái Đất.",
     "Mass (kg) is not weight (N). Mass measures how much matter there is; weight is the pull of the Earth."⟩
  ]
  selfCheck := [
    { q := ⟨"Một lực 10 N kéo xe 2 kg, bỏ qua ma sát. Gia tốc bằng bao nhiêu? Sau 3 giây kể từ lúc đứng yên, vận tốc là bao nhiêu?",
            "A 10 N force pulls a 2 kg cart and friction is ignored. What is its acceleration? What is its speed 3 seconds after starting from rest?"⟩,
      a := ⟨"a = F / m = 10 / 2 = 5 m/s². Sau 3 giây: v = 5 × 3 = 15 m/s.",
            "a = F / m = 10 / 2 = 5 m/s². After 3 s: v = 5 × 3 = 15 m/s."⟩ },
    { q := ⟨"Nếu ngừng đẩy xe và không có ma sát, xe sẽ làm gì?",
            "If the push stops and there is no friction, what does the cart do?"⟩,
      a := ⟨"Xe tiếp tục chuyển động thẳng đều với vận tốc đang có, vì không còn lực nào làm đổi vận tốc.",
            "It keeps moving in a straight line at the speed it already has, because no force is left to change its velocity."⟩ },
    { q := ⟨"36 km/h bằng bao nhiêu m/s?", "How many m/s is 36 km/h?"⟩,
      a := ⟨"36 km/h = 10 m/s, vì 1 m/s = 3,6 km/h nên 36 ÷ 3,6 = 10.",
            "36 km/h = 10 m/s, because 1 m/s = 3.6 km/h, so 36 ÷ 3.6 = 10."⟩ }
  ]
  scene := {
    alt := ⟨"Xe đẩy trên đường ray; mũi tên lực kéo, ma sát và vận tốc đổi theo lực và khối lượng.",
           "A cart on a track; arrows for pull, friction and speed change with the force and the mass."⟩
    altLong := ⟨"Một xe màu xanh ngọc trên đường ray dài có vạch chia. Mũi tên xanh lá là lực kéo, mũi tên đỏ là ma sát, mũi tên vàng là vận tốc. Thanh trượt đổi lực kéo F và khối lượng m; nút chọn có hoặc không có ma sát.",
               "A teal cart on a long track with tick marks. The green arrow is the pulling force, the red arrow is friction and the yellow arrow is speed. Sliders change the force F and the mass m; buttons choose friction on or off."⟩
    caption := ⟨"Kéo thanh trượt để đổi lực kéo và khối lượng, rồi bật hoặc tắt ma sát. Số liệu tính theo F = m·a với đơn vị thật (N, kg, m/s², m). Xe chỉ to dần theo khối lượng cho dễ nhìn.",
               "Move the sliders to change the pull and the mass, then switch friction on or off. The numbers follow F = m·a in real units (N, kg, m/s², m). The cart only grows with its mass, to make it easier to see."⟩
    data := []
    facts := ["luc-g", "cd-hsms", "cd-duong-ray"]
    labels := [
      { key := "force-label", text := ⟨"Lực kéo F", "Pulling force F"⟩ },
      { key := "mass-label", text := ⟨"Khối lượng m", "Mass m"⟩ },
      { key := "fric-label", text := ⟨"Ma sát", "Friction"⟩ },
      { key := "fric-none", text := ⟨"Không có", "None"⟩ },
      { key := "fric-some", text := ⟨"Có (μ = 0,2)", "Yes (μ = 0.2)"⟩ },
      { key := "ro-net", text := ⟨"Lực ròng", "Net force"⟩ },
      { key := "ro-acc", text := ⟨"Gia tốc a", "Acceleration a"⟩ },
      { key := "ro-v", text := ⟨"Vận tốc v (đang chạy)", "Speed v (live)"⟩ },
      { key := "ro-x", text := ⟨"Vị trí", "Position"⟩ },
      { key := "ro-t", text := ⟨"Thời gian", "Time"⟩ },
      { key := "fmt-s", text := ⟨"{v} s", "{v} s"⟩ },
      { key := "fmt-n", text := ⟨"{v} N", "{v} N"⟩ },
      { key := "fmt-ms2", text := ⟨"{v} m/s²", "{v} m/s²"⟩ },
      { key := "fmt-ms", text := ⟨"{v} m/s", "{v} m/s"⟩ },
      { key := "fmt-m", text := ⟨"{v} m", "{v} m"⟩ },
      { key := "fmt-static", text := ⟨"Lực kéo chưa thắng ma sát: xe đứng yên", "The pull does not beat friction: the cart stays still"⟩ },
      { key := "lbl-force", text := ⟨"lực kéo", "pull"⟩ },
      { key := "lbl-friction", text := ⟨"ma sát", "friction"⟩ },
      { key := "lbl-velocity", text := ⟨"vận tốc", "velocity"⟩ }
    ]
  }
}

end Knowledge.Data.ChuyenDongVaLuc
