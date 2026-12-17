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
  lead := ⟨"Từ nước chiết suất bốn phần ba sang không khí chiết suất một, tìm góc tới hạn.", "From water of index four thirds to air of unit index, find the critical angle."⟩
  concepts := ["khuc-xa", "phan-xa-toan-phan"]
  core := [
    ⟨"Trên mặt phân cách phẳng, đồng nhất và đứng yên, pha phải khớp tại mọi điểm và mọi thời điểm. Tần số và thành phần tiếp tuyến của vectơ sóng được bảo toàn.", "Phase must match everywhere and at all times along a uniform stationary planar interface. Frequency and tangential wave vector are conserved."⟩,
    ⟨"$k_\\parallel=\\frac{n\\omega}c\\sin\\theta$", "$k_\\parallel=\\frac{n\\omega}c\\sin\\theta$"⟩,
    ⟨"$n_1\\sin\\theta_1=n_2\\sin\\theta_2$", "$n_1\\sin\\theta_1=n_2\\sin\\theta_2$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Sóng phẳng và lượng giác", "**Prerequisites** · Plane waves and trigonometry"⟩, ⟨"Khi mặt sóng đi qua biên, pha dọc biên phải liên tục dù bước sóng thay đổi.", "Wavefronts crossing an interface must match phase along it even as wavelength changes."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$k_\\parallel$ là thành phần tiếp tuyến của vectơ sóng. $n$ là chiết suất.", "$k_\\parallel$ denotes tangential wave vector component. $n$ denotes refractive index."⟩,
      ⟨"$\\sin\\theta_c=n_2/n_1\\quad(n_1>n_2)$", "$\\sin\\theta_c=n_2/n_1\\quad(n_1>n_2)$"⟩,
      ⟨"Đo góc từ pháp tuyến. Khi ánh sáng đi sang môi trường chiết suất thấp hơn và vượt góc tới hạn, trường suy giảm vẫn tồn tại trong môi trường thứ hai.", "Measure angles from the normal. Above the critical angle into a lower-index medium, an evanescent field remains in the second medium."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$n_1=1.5,\\ n_2=1$", "$n_1=1.5,\\ n_2=1$"⟩,
      ⟨"$\\theta_c=\\arcsin(1/1.5)\\approx41.81^\\circ$", "$\\theta_c=\\arcsin(1/1.5)\\approx41.81^\\circ$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Nhìn nghiêng chiếc thìa trong cốc nước, ta thấy cán thìa như gãy ở mặt nước. Ánh sáng đổi hướng khi ra khỏi nước nên mắt suy ra sai vị trí phần chìm.", "A spoon looks bent at the surface of a glass of water. Rays change direction as they leave the water, so the submerged part appears displaced."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Thử nghiệm khúc xạ âm mở rộng trực giác hình học của môi trường chiết suất dương.", "Experimental negative refraction extends intuition from positive-index media."⟩] }]
  confusions := [⟨"Phản xạ toàn phần không đồng nghĩa với trường bằng không phía bên kia biên.", "Total internal reflection does not imply zero field beyond the interface."⟩]
  selfCheck := [
    { q := ⟨"Từ nước chiết suất bốn phần ba sang không khí chiết suất một, tìm góc tới hạn.", "From water of index four thirds to air of unit index, find the critical angle."⟩, a := ⟨"$\\theta_c=\\arcsin(3/4)\\approx48.59^\\circ$", "$\\theta_c=\\arcsin(3/4)\\approx48.59^\\circ$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\sin\\theta_2=\\frac{n_1}{n_2}\\sin\\theta_1<\\sin\\theta_1$", "$\\sin\\theta_2=\\frac{n_1}{n_2}\\sin\\theta_1<\\sin\\theta_1$"⟩ }]
  scene := {
    alt := ⟨"Tia sáng tới mặt phân cách giữa không khí và một môi trường: tia tới, tia phản xạ và tia khúc xạ gặp nhau tại một điểm.",
           "A light ray hits the boundary between air and a medium: the incident, reflected and refracted rays meet at one point."⟩
    altLong := ⟨"Mặt phân cách nằm ngang. Phía trên là không khí, phía dưới là môi trường bạn chọn (nước, thủy tinh hoặc kim cương). Tia xanh lá là tia tới, tia vàng là tia phản xạ, tia đỏ là tia khúc xạ. Đường chấm là pháp tuyến. Thanh trượt đổi góc tới.",
               "The boundary is horizontal. Air is above and the medium you choose (water, glass or diamond) is below. The green ray is the incident ray, the yellow ray is the reflected ray and the red ray is the refracted ray. The dotted line is the normal. A slider changes the angle of incidence."⟩
    caption := ⟨"Tăng góc tới từ phía môi trường chiết suất lớn để tìm ngưỡng phản xạ toàn phần.", "Increase incidence from the higher-index side to locate total internal reflection."⟩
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
