import Knowledge.Basic
namespace Knowledge.Data.AnhSangKhucXa
open Knowledge

/-- Facts of lesson `anh-sang-khuc-xa`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "kx-thang", concept := "khuc-xa",
    statement := ⟨"Trong một môi trường trong suốt và đồng tính, ánh sáng truyền theo đường thẳng.",
                  "In a transparent, uniform medium light travels in straight lines."⟩,
    sources := [{ subject := .ly, lop := 7 }] },
  { id := "kx-phan-xa", concept := "khuc-xa",
    statement := ⟨"Định luật phản xạ: góc phản xạ bằng góc tới; tia tới, tia phản xạ và pháp tuyến nằm trong cùng một mặt phẳng.",
                  "Law of reflection: the angle of reflection equals the angle of incidence; the incident ray, reflected ray and normal lie in one plane."⟩,
    sources := [{ subject := .ly, lop := 7 }] },
  { id := "kx-khuc-xa", concept := "khuc-xa",
    statement := ⟨"Khúc xạ: tia sáng bị gãy khúc tại mặt phân cách giữa hai môi trường trong suốt khác nhau (trừ khi tia tới vuông góc với mặt phân cách). Các góc được đo từ pháp tuyến, tức đường vuông góc với mặt phân cách.",
                  "Refraction: a light ray bends at the boundary between two different transparent media, unless it hits the boundary at a right angle. Angles are measured from the normal, the line perpendicular to the boundary."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "kx-lai-gan", concept := "khuc-xa",
    statement := ⟨"Khi đi từ không khí sang nước hay thủy tinh, tia khúc xạ lệch lại gần pháp tuyến (khi tia tới không vuông góc): góc khúc xạ nhỏ hơn góc tới.",
                  "Going from air into water or glass, the refracted ray bends toward the normal (when the ray is not perpendicular to the surface): the refraction angle is smaller than the incidence angle."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "kx-chiet-suat", concept := "khuc-xa",
    statement := ⟨"Chiết suất n cho biết ánh sáng truyền trong môi trường đó chậm hơn trong chân không bao nhiêu lần. Với cùng góc tới khác 0° và cùng môi trường tới, nếu n₂ > n₁ thì n₂ càng lớn, tia khúc xạ càng lệch về phía pháp tuyến.",
                  "The refractive index n says how many times slower light travels in that medium than in a vacuum. For the same nonzero angle of incidence and the same incident medium, if n₂ > n₁, a larger n₂ bends the refracted ray further toward the normal."⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "kx-snell", concept := "khuc-xa",
    statement := ⟨"Định luật khúc xạ: n₁·sin i = n₂·sin r.",
                  "Law of refraction: n₁·sin i = n₂·sin r."⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "kx-vi-du", concept := "khuc-xa",
    statement := ⟨"Tia sáng từ không khí tới mặt nước với góc tới 30° có góc khúc xạ khoảng 22°.",
                  "A ray from air hitting water at 30° is refracted at about 22°."⟩,
    quantity := some ⟨22, 0, "°"⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "kx-dua-gay", concept := "khuc-xa",
    statement := ⟨"Chiếc đũa nhúng trong nước trông như bị gãy vì ánh sáng từ phần đũa trong nước bị khúc xạ khi ra không khí.",
                  "A chopstick dipped in water looks broken because light from its underwater part is refracted as it leaves the water."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "pxtp-dieu-kien", concept := "phan-xa-toan-phan",
    statement := ⟨"Phản xạ toàn phần xảy ra khi ánh sáng đi từ môi trường chiết quang hơn sang môi trường chiết quang kém hơn và góc tới lớn hơn góc giới hạn; khi đó toàn bộ ánh sáng bị phản xạ.",
                  "Total internal reflection happens when light goes from a denser to a rarer medium at an angle larger than the critical angle; then all the light is reflected."⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "pxtp-goc-gioi-han", concept := "phan-xa-toan-phan",
    statement := ⟨"Từ nước ra không khí, góc giới hạn khoảng 49°.",
                  "From water into air the critical angle is about 49°."⟩,
    quantity := some ⟨49, 0, "°"⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "pxtp-ung-dung", concept := "phan-xa-toan-phan",
    statement := ⟨"Cáp quang truyền tín hiệu ánh sáng nhờ phản xạ toàn phần nhiều lần bên trong sợi thủy tinh.",
                  "Optical fibres carry light signals by total internal reflection again and again inside a glass strand."⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "kx-van-toc-as", concept := "khuc-xa",
    statement := ⟨"Tốc độ ánh sáng trong chân không là khoảng 3 × 10⁸ m/s.",
                  "The speed of light in vacuum is about 3 × 10⁸ m/s."⟩,
    quantity := some ⟨3, 8, "m/s"⟩,
    sources := [] }
]

/-- Lesson `anh-sang-khuc-xa` (Bài 10, môn Vật lý, giai đoạn 2). -/
def lesson : Option Lesson := some {
  slug := "anh-sang-khuc-xa"
  description := ⟨"Khớp pha tại mặt phân cách. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Phase matching at an interface. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Khớp pha tại mặt phân cách. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Phase matching at an interface. Examine the model, its assumptions and its limits."⟩
  concepts := ["khuc-xa", "phan-xa-toan-phan"]
  core := [
    ⟨"Tính liên tục của pha dọc mặt phân cách phẳng giữ nguyên thành phần tiếp tuyến của vectơ sóng. Với k=nω/c, suy ra n₁ sin θ₁=n₂ sin θ₂.", "Phase continuity along a planar interface conserves tangential wave vector. With k=nω/c this implies n₁ sin θ₁=n₂ sin θ₂."⟩,
    ⟨"Từ thủy tinh n₁=1,5 sang không khí n₂≈1, góc tới hạn là arcsin(1/1,5)≈41,81° so với pháp tuyến.", "From glass with n₁=1.5 into air with n₂≈1 the critical angle is arcsin(1/1.5)≈41.81° from the normal."⟩,
    ⟨"Trường suy giảm theo khoảng cách vẫn tồn tại dù không có sóng truyền ra xa trong môi trường thứ hai lý tưởng.", "An evanescent field remains despite the absence of an outgoing propagating wave in the ideal second medium."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Góc tới hạn từ thủy tinh n = 1,5 sang không khí n = 1?", "Critical angle from glass of index 1.5 to air of index 1?"⟩, ⟨"θc = arcsin(1/1.5) ≈ 41.8°", "θc = arcsin(1/1.5) ≈ 41.8°"⟩] }]
  confusions := [⟨"Trường suy giảm theo khoảng cách vẫn tồn tại dù không có sóng truyền ra xa trong môi trường thứ hai lý tưởng.", "An evanescent field remains despite the absence of an outgoing propagating wave in the ideal second medium."⟩]
  selfCheck := [
    { q := ⟨"Điều gì tồn tại bên kia mặt phân cách ở 50°?", "What exists across the interface at 50°?"⟩, a := ⟨"Trường suy giảm theo khoảng cách vẫn tồn tại dù không có sóng truyền ra xa trong môi trường thứ hai lý tưởng.", "An evanescent field remains despite the absence of an outgoing propagating wave in the ideal second medium."⟩ },
    { q := ⟨"Góc tới hạn từ thủy tinh n = 1,5 sang không khí n = 1?", "Critical angle from glass of index 1.5 to air of index 1?"⟩, a := ⟨"θc = arcsin(1/1.5) ≈ 41.8°", "θc = arcsin(1/1.5) ≈ 41.8°"⟩ }]
  scene := {
    alt := ⟨"Tia sáng tới mặt phân cách giữa không khí và một môi trường: tia tới, tia phản xạ và tia khúc xạ gặp nhau tại một điểm.",
           "A light ray hits the boundary between air and a medium: the incident, reflected and refracted rays meet at one point."⟩
    altLong := ⟨"Mặt phân cách nằm ngang. Phía trên là không khí, phía dưới là môi trường bạn chọn (nước, thủy tinh hoặc kim cương). Tia xanh lá là tia tới, tia vàng là tia phản xạ, tia đỏ là tia khúc xạ. Đường chấm là pháp tuyến. Thanh trượt đổi góc tới.",
               "The boundary is horizontal. Air is above and the medium you choose (water, glass or diamond) is below. The green ray is the incident ray, the yellow ray is the reflected ray and the red ray is the refracted ray. The dotted line is the normal. A slider changes the angle of incidence."⟩
    caption := ⟨"Chọn môi trường và hướng đi của tia sáng, rồi đổi góc tới. Các góc tính đúng theo định luật khúc xạ n₁·sin i = n₂·sin r với chiết suất thật; độ sáng tia phản xạ tính theo công thức Fresnel (thêm vào để hình sát thực tế).",
               "Choose the medium and the direction of the light, then change the angle of incidence. The angles follow the law of refraction n₁·sin i = n₂·sin r with real refractive indices; the brightness of the reflected ray follows the Fresnel formula (added to keep the picture close to reality)."⟩
    data := ["media"]
    facts := ["kx-van-toc-as"]
    labels := [
      { key := "med-label", text := ⟨"Môi trường", "Medium"⟩ },
      { key := "dir-label", text := ⟨"Hướng đi của tia sáng", "Light direction"⟩ },
      { key := "dir-in", text := ⟨"Từ không khí vào môi trường", "From air into the medium"⟩ },
      { key := "dir-out", text := ⟨"Từ môi trường ra không khí", "From the medium into air"⟩ },
      { key := "angle-label", text := ⟨"Góc tới", "Angle of incidence"⟩ },
      { key := "ro-i", text := ⟨"Góc tới", "Angle of incidence"⟩ },
      { key := "ro-r", text := ⟨"Góc khúc xạ", "Angle of refraction"⟩ },
      { key := "ro-note", text := ⟨"Nhận xét", "Note"⟩ },
      { key := "fmt-deg", text := ⟨"{v}°", "{v}°"⟩ },
      { key := "tir-text", text := ⟨"không có tia khúc xạ: phản xạ toàn phần", "no refracted ray: total internal reflection"⟩ },
      { key := "note-in-lean", text := ⟨"Tia khúc xạ lệch lại gần pháp tuyến vì môi trường chiết quang hơn không khí.", "The refracted ray bends toward the normal because the medium is denser than air."⟩ },
      { key := "note-out-lean", text := ⟨"Tia khúc xạ lệch xa pháp tuyến: ra không khí, ánh sáng bị bẻ ra xa hơn.", "The refracted ray bends away from the normal when leaving into air."⟩ },
      { key := "note-tir", text := ⟨"Góc tới lớn hơn góc giới hạn nên toàn bộ ánh sáng bị phản xạ.", "The angle is above the critical angle, so all the light is reflected."⟩ },
      { key := "lbl-incident", text := ⟨"tia tới", "incident ray"⟩ },
      { key := "lbl-reflected", text := ⟨"tia phản xạ", "reflected ray"⟩ },
      { key := "lbl-refracted", text := ⟨"tia khúc xạ", "refracted ray"⟩ },
      { key := "lbl-normal", text := ⟨"pháp tuyến", "normal"⟩ },
      { key := "ro-crit", text := ⟨"Góc giới hạn", "Critical angle"⟩ },
      { key := "ro-nocrit", text := ⟨"không có: ánh sáng đi vào môi trường chiết quang hơn", "none: light enters a denser medium"⟩ },
      { key := "ro-v", text := ⟨"Tốc độ ánh sáng trong môi trường đã chọn", "Speed of light in the chosen medium"⟩ },
      { key := "ro-refl", text := ⟨"Phần ánh sáng bị phản xạ", "Share of light reflected"⟩ },
      { key := "fmt-pct", text := ⟨"{v} %", "{v} %"⟩ },
      { key := "fmt-ms", text := ⟨"{v} m/s", "{v} m/s"⟩ }
    ]
  }
}

end Knowledge.Data.AnhSangKhucXa
