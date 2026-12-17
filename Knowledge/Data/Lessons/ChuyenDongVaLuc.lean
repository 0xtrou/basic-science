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
  description := ⟨"Động lượng và xung lực. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Momentum and impulse. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Lực tăng đều từ không tới 12 N trong hai giây. Xe 3 kg thay đổi vận tốc bao nhiêu?", "A net force ramps from zero to 12 N over two seconds. Find the velocity change for a 3 kg cart."⟩
  concepts := ["chuyen-dong", "luc"]
  core := [
    ⟨"Trong hệ quy chiếu quán tính, tổng ngoại lực quyết định tốc độ biến thiên động lượng của một hệ vật chất xác định.", "In an inertial frame the net external force determines the rate of momentum change of a fixed material system."⟩,
    ⟨"$\\mathbf F_{\\rm ext}=\\frac{d\\mathbf p}{dt}$", "$\\mathbf F_{\\rm ext}=\\frac{d\\mathbf p}{dt}$"⟩,
    ⟨"$\\mathbf J=\\int_{t_1}^{t_2}\\mathbf F_{\\rm ext}\\,dt=\\Delta\\mathbf p$", "$\\mathbf J=\\int_{t_1}^{t_2}\\mathbf F_{\\rm ext}\\,dt=\\Delta\\mathbf p$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Vectơ vận tốc và tích phân", "**Prerequisites** · Velocity vectors and integration"⟩, ⟨"Va chạm ngắn khiến lực cực đại khó đo nhưng vận tốc trước và sau có thể lấy từ video.", "Peak collision forces are hard to capture, while video resolves speeds before and after impact."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$\\mathbf J$ là xung lực tổng cộng. $\\mathbf p$ là động lượng.", "$\\mathbf J$ denotes net impulse. $\\mathbf p$ denotes momentum."⟩,
      ⟨"$\\Delta\\mathbf p=m(\\mathbf v_f-\\mathbf v_i)\\quad(m=\\mathrm{const})$", "$\\Delta\\mathbf p=m(\\mathbf v_f-\\mathbf v_i)\\quad(m=\\mathrm{const})$"⟩,
      ⟨"Diện tích có dấu dưới đồ thị lực theo thời gian cho xung lực theo từng trục. Với khối lượng không đổi, chia xung lực cho khối lượng để tìm biến thiên vận tốc.", "Signed area under each force component gives the corresponding impulse. Divide by constant mass to find the velocity change."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$m=2\\,\\mathrm{kg},\\ v_i=3\\,\\mathrm{m/s},\\ v_f=-1\\,\\mathrm{m/s}$", "$m=2\\,\\mathrm{kg},\\ v_i=3\\,\\mathrm{m/s},\\ v_f=-1\\,\\mathrm{m/s}$"⟩,
      ⟨"$J=2(-1-3)\\,\\mathrm{N\\,s}=-8\\,\\mathrm{N\\,s}$", "$J=2(-1-3)\\,\\mathrm{N\\,s}=-8\\,\\mathrm{N\\,s}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Khi bắt bóng, kéo tay lùi theo bóng làm thời gian hãm dài hơn. Cùng một quả bóng dừng từ cùng vận tốc, nếu thời gian hãm gấp đôi thì lực trung bình cần thiết giảm một nửa.", "Move your hands back as you catch a ball. For the same change in momentum, doubling the stopping time halves the average net force."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Dùng video khảo sát động lượng, xung lực và năng lượng trong va chạm nhiều vật.", "Uses video to examine momentum, impulse and energy in multibody collisions."⟩] }]
  confusions := [⟨"Cùng xung lực có thể do các xung có lực cực đại khác nhau tạo ra.", "Different peak forces can produce the same impulse."⟩]
  selfCheck := [
    { q := ⟨"Lực tăng đều từ không tới 12 N trong hai giây. Xe 3 kg thay đổi vận tốc bao nhiêu?", "A net force ramps from zero to 12 N over two seconds. Find the velocity change for a 3 kg cart."⟩, a := ⟨"$\\Delta v=\\frac{12\\times2}{2\\times3}\\,\\mathrm{m/s}=4\\,\\mathrm{m/s}$", "$\\Delta v=\\frac{12\\times2}{2\\times3}\\,\\mathrm{m/s}=4\\,\\mathrm{m/s}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\Delta v=J/m=3\\,\\mathrm{m/s}$", "$\\Delta v=J/m=3\\,\\mathrm{m/s}$"⟩ }]
  scene := {
    alt := ⟨"Xe đẩy trên đường ray; mũi tên lực kéo, ma sát và vận tốc đổi theo lực và khối lượng.",
           "A cart on a track; arrows for pull, friction and speed change with the force and the mass."⟩
    altLong := ⟨"Một xe màu xanh ngọc trên đường ray dài có vạch chia. Mũi tên xanh lá là lực kéo, mũi tên đỏ là ma sát, mũi tên vàng là vận tốc. Thanh trượt đổi lực kéo F và khối lượng m; nút chọn có hoặc không có ma sát.",
               "A teal cart on a long track with tick marks. The green arrow is the pulling force, the red arrow is friction and the yellow arrow is speed. Sliders change the force F and the mass m; buttons choose friction on or off."⟩
    caption := ⟨"Thay đổi lực kéo và ma sát để phân biệt lực kéo với hợp lực.", "Vary pull and friction to distinguish applied force from net force."⟩
    data := []
    facts := ["luc-g", "cd-hsms", "cd-duong-ray"]
    labels := [
      { key := "force-label", text := ⟨"Lực kéo F", "Pulling force F"⟩ },
      { key := "mass-label", text := ⟨"Khối lượng m", "Mass m"⟩ },
      { key := "fric-label", text := ⟨"Ma sát", "Friction"⟩ },
      { key := "fric-none", text := ⟨"Không có", "None"⟩ },
      { key := "fric-some", text := ⟨"Có (μ: 0,2)", "Yes (μ: 0.2)"⟩ },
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
