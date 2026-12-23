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
    statement := ⟨"Gia tốc rơi tự do ở gần mặt đất là g ≈ 9,8 m/s² (trong ước lượng nhanh hay làm tròn 10).",
                  "Near the ground, free-fall acceleration is g ≈ 9.8 m/s² (often rounded to 10 in quick estimates)."⟩,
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
    statement := ⟨"Lực ma sát cản sự trượt giữa hai bề mặt tiếp xúc: ma sát nghỉ tự điều chỉnh bằng lực kéo lên tới tối đa μs·N (khi không kéo thì ma sát bằng 0); ma sát trượt có độ lớn F = μ·N (trên mặt ngang không có lực đứng khác thì N = m·g).",
                  "Friction resists sliding between touching surfaces: static friction matches the applied pull up to μs·N (zero when no pull acts); sliding friction is F = μ·N (on a level surface with no other vertical force, N = m·g)."⟩,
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
  lead := ⟨"Đẩy chiếc xe siêu thị trống thì xe vọt đi ngay, còn xe chất đầy hàng lại ì ạch hẳn; bóp phanh xe đạp thì xe chậm dần rồi dừng lại. Đằng sau mọi chuyển động ấy chỉ có một công thức rất gọn: $a = \\frac{F}{m}$, với $F$ là hợp lực tác dụng lên vật.",
           "Push an empty supermarket cart and it shoots forward, while a loaded one barely budges; squeeze a bicycle brake and you slow to a stop. Behind all of this is one compact rule: $a = \\frac{F}{m}$, where $F$ is the net force on the object."⟩
  concepts := ["chuyen-dong", "luc"]
  core := [
    ⟨"Tốc độ trung bình là quãng đường chia cho thời gian: $v = \\frac{s}{t}$. Lực không cần để duy trì chuyển động thẳng đều; lực làm **thay đổi** vận tốc.",
     "Average speed is distance divided by time: $v = \\frac{s}{t}$. No force is needed to keep moving straight at steady speed; a force **changes** velocity."⟩,
    ⟨"Định luật II Niutơn: $a = \\frac{F}{m}$ (hay $F = m a$), với $F$ là hợp lực. Hợp lực càng lớn thì gia tốc càng lớn; khối lượng càng lớn thì vận tốc càng khó đổi.",
     "Newton's second law: $a = \\frac{F}{m}$ (or $F = m a$), where $F$ is the net force. A bigger net force produces a larger acceleration; a larger mass resists velocity change more."⟩,
    ⟨"Ma sát nghỉ bằng $0$ khi chưa có lực kéo và tự tăng bằng đúng lực kéo cho tới mức cực đại $f_s \\le \\mu_s N$; khi vật đã trượt, ma sát trượt là $f_k = \\mu N$.",
     "Static friction is $0$ when no pull acts and matches the pull up to a maximum $f_s \\le \\mu_s N$; once sliding, kinetic friction is $f_k = \\mu N$."⟩,
    ⟨"Khối lượng ($\\mathrm{kg}$) khác trọng lượng ($P = m g$, đơn vị $\\mathrm{N}$). Rơi tự do gần mặt đất có cùng gia tốc $g \\approx$ {q:luc-g}.",
     "Mass ($\\mathrm{kg}$) differs from weight ($P = m g$, in $\\mathrm{N}$). Near the ground, all objects in free fall share the same acceleration $g \\approx$ {q:luc-g}."⟩
  ]
  sections := [
    { heading := ⟨"Vận tốc và tốc độ", "Velocity and speed"⟩
      paras := [
        ⟨"**Tốc độ trung bình** cho biết vật đi nhanh hay chậm: lấy quãng đường $s$ chia cho thời gian $t$, tức $v = \\frac{s}{t}$. Khi đổi đơn vị, $1\\,\\mathrm{m/s}$ bằng {q:cd-doi-don-vi}.",
         "**Average speed** tells how fast something moves: distance $s$ divided by time $t$, written $v = \\frac{s}{t}$. For unit conversion, $1\\,\\mathrm{m/s}$ equals {q:cd-doi-don-vi}."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Lực và quán tính (Định luật I Niutơn)", "Force and inertia (Newton's first law)"⟩
      paras := [
        ⟨"Lực có thể làm vật **biến dạng** (như kéo giãn lò xo) hoặc làm **thay đổi vận tốc**: tăng tốc, giảm tốc khi bóp phanh xe đạp, hay bẻ cua đổi hướng.",
         "A force can **deform** an object (like stretching a spring) or **change its velocity**: speed up, slow down when you brake a bicycle, or steer around a corner."⟩
      ]
      bullets := [
        ⟨"Khi không có lực tác dụng hoặc các lực cân bằng ($F = 0$), vật đứng yên tiếp tục đứng yên và vật đang chuyển động giữ nguyên chuyển động thẳng đều. Tính chất đó gọi là **quán tính**.",
         "When no net force acts ($F = 0$), a resting object stays at rest and a moving one keeps gliding in a straight line at constant speed. That tendency is **inertia**."⟩
      ]
      table := none },
    { heading := ⟨"Định luật II Niutơn: $a = F / m$", "Newton's second law: $a = F / m$"⟩
      paras := [
        ⟨"Gia tốc $a$ tỉ lệ thuận với hợp lực $F$ và tỉ lệ nghịch với khối lượng $m$: $a = \\frac{F}{m}$, hay viết gọn $F = m a$. Cùng một lực đẩy, xe hàng trống ($m$ nhỏ) tăng tốc nhanh hơn hẳn xe đầy hàng ($m$ lớn).",
         "Acceleration $a$ is proportional to net force $F$ and inversely proportional to mass $m$: $a = \\frac{F}{m}$, or $F = m a$. Under the same push, an empty cart (small $m$) speeds up much faster than a loaded cart (large $m$)."⟩,
        ⟨"Một **niutơn** ($1\\,\\mathrm{N} = 1\\,\\mathrm{kg\\cdot m/s^2}$) là lực làm vật khối lượng $1\\,\\mathrm{kg}$ thu gia tốc $1\\,\\mathrm{m/s^2}$.",
         "One **newton** ($1\\,\\mathrm{N} = 1\\,\\mathrm{kg\\cdot m/s^2}$) is the force that gives a $1\\,\\mathrm{kg}$ object an acceleration of $1\\,\\mathrm{m/s^2}$."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Ma sát, trọng lượng và rơi tự do", "Friction, weight and free fall"⟩
      paras := [
        ⟨"**Ma sát** cản trở sự trượt giữa hai bề mặt tiếp xúc. Với vật đang đứng yên, nếu lực kéo bằng $0$ thì **ma sát nghỉ** cũng bằng $0$; khi bạn kéo nhẹ dần, ma sát nghỉ tăng theo đúng bằng lực kéo để giữ vật yên cho đến ngưỡng cực đại $f_{s,\\max} = \\mu_s N$ (với $N$ là áp lực vuông góc lên mặt tiếp xúc). Khi lực kéo vượt ngưỡng đó, vật bắt đầu trượt và chịu **ma sát trượt** $f_k = \\mu N$. Trên mặt phẳng ngang không có lực thẳng đứng nào khác thì $N = m g$, nên $f_k = \\mu m g$.",
         "**Friction** resists sliding between touching surfaces. For an object at rest, when the pull is $0$, **static friction** is also $0$; as you pull harder, static friction rises to match your pull up to a ceiling $f_{s,\\max} = \\mu_s N$ (where $N$ is the normal force). Once your pull beats that limit, the object slides under **kinetic friction** $f_k = \\mu N$. On a level surface with no extra vertical force, $N = m g$, giving $f_k = \\mu m g$."⟩,
        ⟨"**Trọng lượng** là lực Trái Đất hút vật, đo bằng niutơn ($\\mathrm{N}$), tính theo $P = m g$. **Khối lượng** $m$ đo bằng $\\mathrm{kg}$. Gần mặt đất, gia tốc rơi tự do là $g \\approx$ {q:luc-g} (khi tính nhẩm nhanh hay làm tròn $10\\,\\mathrm{m/s^2}$).",
         "**Weight** is Earth's pull on an object, measured in newtons ($\\mathrm{N}$), given by $P = m g$. **Mass** $m$ is measured in $\\mathrm{kg}$. Near the ground, free-fall acceleration is $g \\approx$ {q:luc-g} (often rounded to $10\\,\\mathrm{m/s^2}$ in quick estimates)."⟩
      ]
      bullets := [
        ⟨"Khi bỏ qua sức cản không khí, mọi vật rơi tự do với cùng gia tốc $g$, không phụ thuộc nặng hay nhẹ.",
         "Ignoring air resistance, every freely falling object shares the same acceleration $g$, whether heavy or light."⟩
      ]
      table := none }
  ]
  confusions := [
    ⟨"“Phải có lực mới giữ vật chạy tiếp” là hiểu sai: lực làm **thay đổi** vận tốc. Chiếc xe đạp chậm dần rồi dừng khi ngừng đạp là vì ma sát và lực cản không khí, không phải vì thiếu lực đẩy.",
     "“A force is needed to keep moving” is wrong: forces **change** velocity. A coasting bicycle slows down because of friction and air drag, not because a forward push ran out."⟩,
    ⟨"Ma sát nghỉ không phải lúc nào cũng bằng $\\mu N$. Khi chiếc thùng nằm yên trên sàn và không ai đẩy ($F = 0$), ma sát nghỉ bằng $0$; nó chỉ lớn tới mức đủ cân bằng lực kéo, tối đa bằng $\\mu_s N$.",
     "Static friction is not always equal to $\\mu N$. When a box rests on a flat floor with no one pushing ($F = 0$), static friction is $0$; it only grows to match the pull, up to $\\mu_s N$."⟩,
    ⟨"Khối lượng ($\\mathrm{kg}$) không phải trọng lượng ($\\mathrm{N}$). Lên Mặt Trăng, khối lượng của bạn giữ nguyên nhưng trọng lượng giảm còn khoảng một phần sáu vì $g$ nhỏ hơn.",
     "Mass ($\\mathrm{kg}$) is not weight ($\\mathrm{N}$). On the Moon your mass stays the same, while your weight drops to about one-sixth because $g$ is smaller."⟩
  ]
  selfCheck := [
    { q := ⟨"Một lực $10\\,\\mathrm{N}$ kéo xe $2\\,\\mathrm{kg}$, bỏ qua ma sát. Gia tốc bằng bao nhiêu? Sau $3\\,\\mathrm{s}$ kể từ lúc đứng yên, vận tốc là bao nhiêu?",
            "A $10\\,\\mathrm{N}$ force pulls a $2\\,\\mathrm{kg}$ cart with no friction. What is its acceleration, and what is its speed $3\\,\\mathrm{s}$ after starting from rest?"⟩,
      a := ⟨"$a = \\frac{F}{m} = \\frac{10}{2} = 5\\,\\mathrm{m/s^2}$. Sau $3\\,\\mathrm{s}$: $v = a t = 5 \\times 3 = 15\\,\\mathrm{m/s}$.",
            "$a = \\frac{F}{m} = \\frac{10}{2} = 5\\,\\mathrm{m/s^2}$. After $3\\,\\mathrm{s}$: $v = a t = 5 \\times 3 = 15\\,\\mathrm{m/s}$."⟩ },
    { q := ⟨"Một chiếc thùng nằm yên trên sàn ngang có ngưỡng ma sát nghỉ cực đại $12\\,\\mathrm{N}$. Nếu bạn kéo nhẹ bằng lực $5\\,\\mathrm{N}$, lực ma sát lúc đó bằng bao nhiêu?",
            "A box rests on a flat floor with a maximum static friction of $12\\,\\mathrm{N}$. If you pull gently with $5\\,\\mathrm{N}$, how big is the friction force?"⟩,
      a := ⟨"$5\\,\\mathrm{N}$ (ngược chiều lực kéo), vì lực kéo chưa vượt ngưỡng $12\\,\\mathrm{N}$ nên thùng đứng yên và ma sát nghỉ vừa đúng cân bằng lực kéo.",
            "$5\\,\\mathrm{N}$ (opposite the pull), because the pull has not exceeded $12\\,\\mathrm{N}$, so the box stays still and static friction just balances the pull."⟩ },
    { q := ⟨"$36\\,\\mathrm{km/h}$ bằng bao nhiêu $\\mathrm{m/s}$?", "How many $\\mathrm{m/s}$ is $36\\,\\mathrm{km/h}$?"⟩,
      a := ⟨"$v = \\frac{36}{3.6} = 10\\,\\mathrm{m/s}$, vì $1\\,\\mathrm{m/s} = 3.6\\,\\mathrm{km/h}$.",
            "$v = \\frac{36}{3.6} = 10\\,\\mathrm{m/s}$, since $1\\,\\mathrm{m/s} = 3.6\\,\\mathrm{km/h}$."⟩ }
  ]
  scene := {
    alt := ⟨"Xe đẩy trên đường ray; mũi tên lực kéo, ma sát và vận tốc đổi theo lực và khối lượng.",
           "A cart on a track; arrows for pull, friction and speed change with the force and the mass."⟩
    altLong := ⟨"Một xe màu xanh ngọc trên đường ray dài có vạch chia. Mũi tên xanh lá là lực kéo, mũi tên đỏ là ma sát, mũi tên vàng là vận tốc. Thanh trượt đổi lực kéo F và khối lượng m; nút chọn có hoặc không có ma sát.",
               "A teal cart on a long track with tick marks. The green arrow is the pulling force, the red arrow is friction and the yellow arrow is speed. Sliders change the force F and the mass m; buttons choose friction on or off."⟩
    caption := ⟨"Kéo thanh trượt để đổi lực kéo $F$ và khối lượng $m$, rồi bật hoặc tắt ma sát ($\\mu = 0.2$). Số liệu tính đúng theo $F_{\\mathrm{net}} = m a$ với đơn vị thật ($\\mathrm{N}, \\mathrm{kg}, \\mathrm{m/s^2}, \\mathrm{m}$); xe chỉ phóng to theo khối lượng để dễ nhìn.",
               "Move the sliders to vary pull $F$ and mass $m$, then toggle friction ($\\mu = 0.2$). Numbers follow $F_{\\mathrm{net}} = m a$ in real units ($\\mathrm{N}, \\mathrm{kg}, \\mathrm{m/s^2}, \\mathrm{m}$); the cart only scales with mass for visibility."⟩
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
