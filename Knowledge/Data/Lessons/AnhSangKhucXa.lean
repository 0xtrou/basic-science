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
  description := ⟨"Ánh sáng đổi hướng khi đi qua mặt phân cách hai môi trường. Chọn nước, thủy tinh hay kim cương rồi đổi góc tới để xem tia khúc xạ.",
                  "Light bends where two media meet. Pick water, glass or diamond, change the angle and watch the refracted ray."⟩
  lead := ⟨"Nhúng chiếc đũa vào cốc nước, nó như gãy ở mặt nước. Không phải đũa gãy: ánh sáng đã đổi hướng.",
           "Dip a chopstick into a glass of water and it looks broken at the surface. The stick is not broken: the light has changed direction."⟩
  concepts := ["khuc-xa", "phan-xa-toan-phan"]
  core := [
    ⟨"Trong một môi trường trong suốt và đồng tính, ánh sáng truyền theo đường thẳng.",
     "In a transparent, uniform medium, light travels in straight lines."⟩,
    ⟨"Phản xạ: góc phản xạ bằng góc tới. Các góc đo từ pháp tuyến, tức đường vuông góc với mặt phân cách.",
     "Reflection: the angle of reflection equals the angle of incidence. Angles are measured from the normal, the line perpendicular to the boundary."⟩,
    ⟨"Khúc xạ: khi sang môi trường khác qua mặt phân cách, tia sáng bị gãy khúc (trừ khi tia tới vuông góc với mặt phân cách). Từ không khí vào nước hay thủy tinh, tia lệch lại gần pháp tuyến.",
     "Refraction: at a boundary into another medium, a ray bends (unless it hits the boundary at a right angle). From air into water or glass, it bends toward the normal."⟩,
    ⟨"Phản xạ toàn phần: đi từ môi trường chiết quang hơn (ánh sáng truyền chậm hơn trong đó) ra môi trường kém hơn với góc tới đủ lớn thì toàn bộ ánh sáng bị phản xạ.",
     "Total internal reflection: going from a denser medium (where light travels more slowly) into a rarer one at a large enough angle, all the light is reflected."⟩
  ]
  sections := [
    { heading := ⟨"Truyền thẳng và phản xạ", "Straight lines and reflection"⟩
      paras := [
        ⟨"Ánh sáng đi thẳng trong cùng một môi trường. Khi gặp gương, ánh sáng phản xạ theo định luật phản xạ: góc phản xạ bằng góc tới. Tia tới, tia phản xạ và pháp tuyến cùng nằm trong một mặt phẳng.",
         "Light travels in straight lines inside one medium. At a mirror it reflects by the law of reflection: the angle of reflection equals the angle of incidence. The incident ray, the reflected ray and the normal all lie in one plane."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Khúc xạ", "Refraction"⟩
      paras := [
        ⟨"Khi tia sáng đi qua mặt phân cách giữa hai môi trường trong suốt khác nhau, nó bị **khúc xạ** (gãy khúc). Nếu tia tới vuông góc với mặt phân cách thì nó đi thẳng, không gãy khúc. Góc tới và góc khúc xạ đều đo từ **pháp tuyến**, đường thẳng vuông góc với mặt phân cách, không đo từ chính mặt phân cách.",
         "When a light ray crosses the boundary between two different transparent media, it is **refracted** (bent). If the ray hits the boundary at a right angle, it goes straight on without bending. The angle of incidence and the refraction angle are both measured from the **normal**, the line perpendicular to the boundary, not from the boundary itself."⟩,
        ⟨"Đi từ không khí vào nước hoặc thủy tinh, tia khúc xạ lệch lại gần pháp tuyến (khi tia tới không vuông góc): góc khúc xạ nhỏ hơn góc tới.",
         "Going from air into water or glass, the refracted ray bends toward the normal (when the ray is not perpendicular to the boundary): the refraction angle is smaller than the angle of incidence."⟩,
        ⟨"Đó là lý do chiếc đũa trong nước trông như bị gãy: ánh sáng từ phần đũa dưới nước bị khúc xạ khi đi ra không khí.",
         "That is why a chopstick in water looks broken: light from its underwater part is refracted as it leaves the water."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Chiết suất", "Refractive index"⟩
      paras := [
        ⟨"**Chiết suất** n cho biết ánh sáng truyền trong môi trường đó chậm hơn trong chân không bao nhiêu lần. Với cùng góc tới khác 0° và cùng môi trường tới, nếu n₂ > n₁ thì n₂ càng lớn, tia khúc xạ càng lệch về phía pháp tuyến. Định luật khúc xạ: n₁·sin i = n₂·sin r, với i là góc tới và r là góc khúc xạ.",
         "The **refractive index** n tells how many times slower light travels in a medium than in a vacuum. For a fixed nonzero angle of incidence and a fixed incident medium, if n₂ > n₁, increasing n₂ bends the refracted ray further toward the normal. Law of refraction: n₁·sin i = n₂·sin r, where i is the angle of incidence and r is the refraction angle."⟩,
        ⟨"Ví dụ: tia sáng từ không khí tới mặt nước với góc tới 30° có góc khúc xạ khoảng {q:kx-vi-du}.",
         "Example: a ray from air hitting water at 30° is refracted at about {q:kx-vi-du}."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Chiết suất của một số môi trường", "Refractive index of some media"⟩
        header := [⟨"Môi trường", "Medium"⟩, ⟨"Chiết suất n", "Refractive index n"⟩]
        rows := [
          [⟨"Không khí", "Air"⟩, .both "{q:n-khong-khi}"],
          [⟨"Nước", "Water"⟩, .both "{q:n-nuoc}"],
          [⟨"Thủy tinh", "Glass"⟩, .both "{q:n-thuy-tinh}"],
          [⟨"Kim cương", "Diamond"⟩, .both "{q:n-kim-cuong}"]
        ]
      } },
    { heading := ⟨"Phản xạ toàn phần", "Total internal reflection"⟩
      paras := [
        ⟨"Khi ánh sáng đi từ môi trường chiết quang hơn sang môi trường kém hơn (ví dụ từ nước ra không khí) và góc tới đủ lớn, sẽ không còn tia khúc xạ: toàn bộ ánh sáng bị phản xạ lại. **Góc giới hạn** là góc tới ứng với góc khúc xạ 90°. Từ nước ra không khí, góc giới hạn khoảng {q:pxtp-goc-gioi-han}.",
         "When light goes from a denser medium into a rarer one (for example from water into air) and the angle is large enough, there is no refracted ray: all the light is reflected back. The **critical angle** is the angle of incidence at which the refraction angle is 90°. From water into air, the critical angle is about {q:pxtp-goc-gioi-han}."⟩,
        ⟨"Ứng dụng: **cáp quang** truyền tín hiệu ánh sáng nhờ phản xạ toàn phần nhiều lần bên trong sợi thủy tinh.",
         "Application: **optical fibres** carry light signals by total internal reflection again and again inside a glass strand."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"Các góc luôn đo từ pháp tuyến, không đo từ mặt phân cách, nên đừng lấy góc so với mặt nước.",
     "Angles are always measured from the normal, not from the surface, so do not measure them against the water surface."⟩,
    ⟨"Tia khúc xạ không mang toàn bộ năng lượng của tia tới. Một phần ánh sáng vẫn phản xạ ở mặt phân cách, nên công suất truyền sang môi trường mới nhỏ hơn công suất tia tới. Khúc xạ làm đổi hướng và tốc độ ánh sáng.",
     "The refracted ray does not carry all the energy of the incident ray. Some light is still reflected at the boundary, so less power passes into the new medium. Refraction changes the direction and speed of light."⟩,
    ⟨"Phản xạ toàn phần chỉ xảy ra khi đi từ môi trường chiết quang hơn ra môi trường kém hơn. Từ không khí vào nước thì không xảy ra.",
     "Total internal reflection happens only when going from a denser to a rarer medium. It does not happen going from air into water."⟩
  ]
  selfCheck := [
    { q := ⟨"Tia từ không khí vào nước với góc tới 30°: góc khúc xạ lớn hay nhỏ hơn 30°?",
            "A ray goes from air into water at 30°. Is the refraction angle larger or smaller than 30°?"⟩,
      a := ⟨"Nhỏ hơn, khoảng {q:kx-vi-du}.", "Smaller, about {q:kx-vi-du}."⟩ },
    { q := ⟨"Vì sao chiếc đũa trong nước trông như bị gãy?", "Why does a chopstick in water look broken?"⟩,
      a := ⟨"Vì ánh sáng từ phần đũa dưới nước bị khúc xạ khi đi ra không khí.",
            "Because light from the underwater part is refracted as it leaves the water."⟩ },
    { q := ⟨"Ánh sáng từ nước ra không khí với góc tới 60° thì sao?",
            "What happens to light going from water into air at an angle of 60°?"⟩,
      a := ⟨"60° lớn hơn góc giới hạn {q:pxtp-goc-gioi-han}, nên toàn bộ ánh sáng bị phản xạ.",
            "60° is larger than the critical angle {q:pxtp-goc-gioi-han}, so all the light is reflected."⟩ }
  ]
  scene := {
    alt := ⟨"Tia sáng tới mặt phân cách giữa không khí và một môi trường: tia tới, tia phản xạ và tia khúc xạ gặp nhau tại một điểm.",
           "A light ray hits the boundary between air and a medium: the incident, reflected and refracted rays meet at one point."⟩
    altLong := ⟨"Mặt phân cách nằm ngang. Phía trên là không khí, phía dưới là môi trường bạn chọn (nước, thủy tinh hoặc kim cương). Tia xanh lá là tia tới, tia vàng là tia phản xạ, tia đỏ là tia khúc xạ. Đường chấm là pháp tuyến. Thanh trượt đổi góc tới.",
               "The boundary is horizontal. Air is above and the medium you choose (water, glass or diamond) is below. The green ray is the incident ray, the yellow ray is the reflected ray and the red ray is the refracted ray. The dotted line is the normal. A slider changes the angle of incidence."⟩
    caption := ⟨"Chọn môi trường và hướng đi của tia sáng, rồi đổi góc tới. Các góc tính đúng theo định luật khúc xạ n₁·sin i = n₂·sin r với chiết suất thật; độ sáng tia phản xạ tính theo công thức Fresnel (kiến thức ngoài sách giáo khoa, chỉ để hình sát thực tế).",
               "Choose the medium and the direction of the light, then change the angle of incidence. The angles follow the law of refraction n₁·sin i = n₂·sin r with real refractive indices; the brightness of the reflected ray follows the Fresnel formula (beyond the textbook, only to keep the picture close to reality)."⟩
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
