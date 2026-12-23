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
    statement := ⟨"Khúc xạ: tia sáng bị gãy khúc tại mặt phân cách giữa hai môi trường trong suốt khác nhau (trừ khi tia tới vuông góc với mặt phân cách, i = 0°). Các góc được đo từ pháp tuyến, tức đường vuông góc với mặt phân cách.",
                  "Refraction: a light ray bends at the boundary between two different transparent media, unless it hits at normal incidence (i = 0°). Angles are measured from the normal, the line perpendicular to the boundary."⟩,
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
    statement := ⟨"Chiếc đũa hay chiếc thìa nhúng trong nước trông như bị gãy vì ánh sáng từ phần chìm bị khúc xạ khi ra không khí.",
                  "A chopstick or spoon dipped in water looks broken because light from its underwater part is refracted as it leaves the water."⟩,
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
  lead := ⟨"Nhúng chiếc thìa hay chiếc đũa vào cốc nước, nó trông như bị gãy ngay tại mặt nước. Chiếc thìa không hề cong: chính tia sáng đã đổi hướng khi bước ra khỏi nước.",
           "Dip a spoon or chopstick into a glass of water and it looks broken right at the surface. The spoon is straight: the light ray bent as it left the water."⟩
  concepts := ["khuc-xa", "phan-xa-toan-phan"]
  core := [
    ⟨"Trong một môi trường trong suốt, đồng tính, ánh sáng truyền thẳng; gặp mặt gương thì phản xạ với góc phản xạ bằng góc tới ($i' = i$, đo từ pháp tuyến).",
     "In a uniform transparent medium light travels straight; at a mirror it reflects with angle of reflection equal to angle of incidence ($i' = i$, measured from the normal)."⟩,
    ⟨"Khúc xạ tuân theo định luật Snell: $n_1 \\sin i = n_2 \\sin r$. Nếu tia tới vuông góc mặt phân cách ($i = 0^\\circ$), tia sáng truyền thẳng không bị gãy khúc ($r = 0^\\circ$).",
     "Refraction obeys Snell's law: $n_1 \\sin i = n_2 \\sin r$. At normal incidence ($i = 0^\\circ$), the ray goes straight through without bending ($r = 0^\\circ$)."⟩,
    ⟨"Đi từ không khí vào nước, thủy tinh hay kim cương ($n_2 > n_1$, với $i > 0^\\circ$), tia khúc xạ lệch lại gần pháp tuyến ($r < i$).",
     "Entering water, glass or diamond from air ($n_2 > n_1$, with $i > 0^\\circ$), the refracted ray bends toward the normal ($r < i$)."⟩,
    ⟨"Phản xạ toàn phần xảy ra khi ánh sáng đi từ môi trường chiết quang hơn ra môi trường kém hơn ($n_1 > n_2$) và $i > i_{\\mathrm{gh}}$, với $\\sin i_{\\mathrm{gh}} = \\frac{n_2}{n_1}$.",
     "Total internal reflection occurs when light travels from a higher-index to a lower-index medium ($n_1 > n_2$) at $i > i_c$, where $\\sin i_c = \\frac{n_2}{n_1}$."⟩
  ]
  sections := [
    { heading := ⟨"Truyền thẳng và phản xạ", "Straight lines and reflection"⟩
      paras := [
        ⟨"Trong một môi trường đồng tính, ánh sáng đi theo đường thẳng. Khi gặp bề mặt phản xạ, góc phản xạ bằng góc tới ($i' = i$), và tia tới, tia phản xạ cùng pháp tuyến nằm trong một mặt phẳng.",
         "Inside one uniform medium, light travels in straight lines. At a reflecting surface, the angle of reflection equals the angle of incidence ($i' = i$), and the incident ray, reflected ray and normal share one plane."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Khúc xạ ánh sáng", "Refraction of light"⟩
      paras := [
        ⟨"Khi tia sáng đi qua mặt phân cách giữa hai môi trường trong suốt khác nhau, nó bị **khúc xạ** (đổi hướng). Riêng khi tia tới chiếu vuông góc vào mặt phân cách ($i = 0^\\circ$), ta có $\\sin r = 0 \\Rightarrow r = 0^\\circ$: tia sáng đi thẳng, không gãy khúc. Mọi góc $i$ và $r$ đều đo từ **pháp tuyến** (đường vuông góc với mặt phân cách).",
         "When light crosses the boundary between two transparent media, it is **refracted** (bent). At normal incidence ($i = 0^\\circ$), $\\sin r = 0 \\Rightarrow r = 0^\\circ$, so the ray passes straight through without bending. Both $i$ and $r$ are always measured from the **normal** (the line perpendicular to the boundary)."⟩,
        ⟨"Đi từ không khí sang nước hoặc thủy tinh với $i > 0^\\circ$, tia khúc xạ lệch lại gần pháp tuyến ($r < i$). Ngược lại, ánh sáng từ phần chìm của chiếc thìa hay chiếc đũa khi đi từ nước ra không khí lại lệch ra xa pháp tuyến — mắt ta nối ngược tia sáng thành đường thẳng nên thấy phần chìm như bị nâng lên và gãy khúc.",
         "Going from air into water or glass at $i > 0^\\circ$, the ray bends toward the normal ($r < i$). Conversely, light from a submerged spoon or chopstick leaving water into air bends away from the normal — our eye traces the rays back in straight lines, making the underwater half look raised and broken."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Chiết suất và định luật Snell", "Refractive index and Snell's law"⟩
      paras := [
        ⟨"**Chiết suất** $n = \\frac{c}{v}$ cho biết ánh sáng truyền trong môi trường đó chậm hơn trong chân không ($c \\approx$ {q:kx-van-toc-as}) bao nhiêu lần. Góc tới $i$ và góc khúc xạ $r$ liên hệ qua định luật Snell:",
         "The **refractive index** $n = \\frac{c}{v}$ tells how many times slower light travels in a medium than in vacuum ($c \\approx$ {q:kx-van-toc-as}). Incidence angle $i$ and refraction angle $r$ obey Snell's law:"⟩,
        ⟨"$n_1 \\sin i = n_2 \\sin r$",
         "$n_1 \\sin i = n_2 \\sin r$"⟩,
        ⟨"Ví dụ: tia sáng từ không khí ($n_1 \\approx 1$) chiếu vào nước ($n_2 \\approx 1.33$) ở góc $i = 30^\\circ$ có $\\sin r = \\frac{1 \\cdot \\sin 30^\\circ}{1.33} \\approx 0.376$, suy ra $r \\approx$ {q:kx-vi-du}.",
         "Example: a ray from air ($n_1 \\approx 1$) entering water ($n_2 \\approx 1.33$) at $i = 30^\\circ$ gives $\\sin r = \\frac{1 \\cdot \\sin 30^\\circ}{1.33} \\approx 0.376$, so $r \\approx$ {q:kx-vi-du}."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Chiết suất của một số môi trường", "Refractive index of some media"⟩
        header := [⟨"Môi trường", "Medium"⟩, ⟨"Chiết suất $n$", "Refractive index $n$"⟩]
        rows := [
          [⟨"Không khí", "Air"⟩, .both "{q:n-khong-khi}"],
          [⟨"Nước", "Water"⟩, .both "{q:n-nuoc}"],
          [⟨"Thủy tinh", "Glass"⟩, .both "{q:n-thuy-tinh}"],
          [⟨"Kim cương", "Diamond"⟩, .both "{q:n-kim-cuong}"]
        ]
      } },
    { heading := ⟨"Phản xạ toàn phần", "Total internal reflection"⟩
      paras := [
        ⟨"Khi ánh sáng đi từ môi trường chiết suất lớn hơn sang môi trường chiết suất nhỏ hơn ($n_1 > n_2$), tia khúc xạ lệch ra xa pháp tuyến. Khi góc tới đạt **góc giới hạn** $i_{\\mathrm{gh}}$ ứng với $r = 90^\\circ$, ta có:",
         "When light goes from a higher-index to a lower-index medium ($n_1 > n_2$), the refracted ray bends away from the normal. At the **critical angle** $i_c$, where $r = 90^\\circ$:"⟩,
        ⟨"$\\sin i_{\\mathrm{gh}} = \\frac{n_2}{n_1} \\quad (n_1 > n_2)$",
         "$\\sin i_c = \\frac{n_2}{n_1} \\quad (n_1 > n_2)$"⟩,
        ⟨"Vượt quá góc giới hạn ($i > i_{\\mathrm{gh}}$), không còn tia khúc xạ mà toàn bộ ánh sáng bị phản xạ trở lại. Từ nước ra không khí, $i_{\\mathrm{gh}} \\approx$ {q:pxtp-goc-gioi-han}; với kim cương ($n \\approx 2.42$), $i_{\\mathrm{gh}}$ chỉ khoảng $24^\\circ$ nên ánh sáng bật đi bật lại bên trong tạo độ lấp lánh rực rỡ. **Cáp quang** truyền dữ liệu internet xuyên đại dương nhờ giữ các xung ánh sáng phản xạ toàn phần liên tiếp trong lõi sợi thủy tinh.",
         "Beyond the critical angle ($i > i_c$), no refracted ray escapes and all the light reflects back inside. From water into air, $i_c \\approx$ {q:pxtp-goc-gioi-han}; for diamond ($n \\approx 2.42$), $i_c$ is only about $24^\\circ$, trapping light inside to create its brilliant sparkle. **Optical fibres** carry internet data across oceans by bouncing light pulses down a glass core via repeated total internal reflection."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"Các góc $i$ và $r$ luôn đo từ **pháp tuyến**, không đo từ mặt nước hay mặt kính. Khi tia chiếu vuông góc vào mặt nước, $i = 0^\\circ$ (không phải $90^\\circ$) và tia đi thẳng.",
     "Angles $i$ and $r$ are always measured from the **normal**, not from the surface. A ray hitting water straight on has $i = 0^\\circ$ (not $90^\\circ$) and goes straight through."⟩,
    ⟨"Ngay cả khi có tia khúc xạ, một phần ánh sáng vẫn bị phản xạ tại mặt phân cách — vì thế bạn vừa nhìn thấy đáy hồ vừa thấy bóng mây phản chiếu trên mặt nước.",
     "Even when light refracts, part of it still reflects at the boundary — which is why you can see fish under water and clouds mirrored on the surface at the same time."⟩,
    ⟨"Phản xạ toàn phần chỉ xảy ra khi đi từ môi trường chiết suất lớn ra môi trường chiết suất nhỏ ($n_1 > n_2$). Chiếu từ không khí vào nước hay thủy tinh sẽ không bao giờ có phản xạ toàn phần.",
     "Total internal reflection only occurs going from higher to lower index ($n_1 > n_2$). Light entering water or glass from air never undergoes total internal reflection."⟩
  ]
  selfCheck := [
    { q := ⟨"Tia sáng từ không khí chiếu vuông góc vào mặt nước ($i = 0^\\circ$) thì góc khúc xạ $r$ bằng bao nhiêu?",
            "A light ray hits water perpendicularly from air ($i = 0^\\circ$). What is the refraction angle $r$?"⟩,
      a := ⟨"$r = 0^\\circ$: từ $n_1 \\sin 0^\\circ = n_2 \\sin r$ suy ra tia sáng đi thẳng, không bị gãy khúc.",
            "$r = 0^\\circ$: from $n_1 \\sin 0^\\circ = n_2 \\sin r$, the ray travels straight on without bending."⟩ },
    { q := ⟨"Tia sáng từ không khí vào nước ở góc tới $30^\\circ$: góc khúc xạ lớn hơn hay nhỏ hơn $30^\\circ$?",
            "A ray enters water from air at $30^\\circ$. Is the refraction angle larger or smaller than $30^\\circ$?"⟩,
      a := ⟨"Nhỏ hơn, khoảng {q:kx-vi-du}, vì nước có chiết suất lớn hơn không khí nên tia lệch về phía pháp tuyến.",
            "Smaller, about {q:kx-vi-du}, because water has a higher refractive index than air, bending the ray toward the normal."⟩ },
    { q := ⟨"Ánh sáng đi từ nước ra không khí với góc tới $60^\\circ$ sẽ xảy ra hiện tượng gì?",
            "What happens when light travels from water into air at an incidence angle of $60^\\circ$?"⟩,
      a := ⟨"Phản xạ toàn phần: vì $60^\\circ$ lớn hơn góc giới hạn {q:pxtp-goc-gioi-han}, không còn tia khúc xạ mà toàn bộ ánh sáng bị phản xạ lại vào nước.",
            "Total internal reflection: $60^\\circ$ exceeds the critical angle {q:pxtp-goc-gioi-han}, so no ray escapes and all the light reflects back into the water."⟩ }
  ]
  scene := {
    alt := ⟨"Tia sáng tới mặt phân cách giữa không khí và một môi trường: tia tới, tia phản xạ và tia khúc xạ gặp nhau tại một điểm.",
           "A light ray hits the boundary between air and a medium: the incident, reflected and refracted rays meet at one point."⟩
    altLong := ⟨"Mặt phân cách nằm ngang. Phía trên là không khí, phía dưới là môi trường bạn chọn (nước, thủy tinh hoặc kim cương). Tia xanh lá là tia tới, tia vàng là tia phản xạ, tia đỏ là tia khúc xạ. Đường chấm là pháp tuyến. Thanh trượt đổi góc tới.",
               "The boundary is horizontal. Air is above and the medium you choose (water, glass or diamond) is below. The green ray is the incident ray, the yellow ray is the reflected ray and the red ray is the refracted ray. The dotted line is the normal. A slider changes the angle of incidence."⟩
    caption := ⟨"Chọn môi trường, hướng đi của tia sáng rồi đổi góc tới $i$. Các góc tính đúng theo $n_1 \\sin i = n_2 \\sin r$ với chiết suất thật; độ sáng tia phản xạ tính theo công thức Fresnel.",
               "Choose the medium and light direction, then vary the incidence angle $i$. Angles follow $n_1 \\sin i = n_2 \\sin r$ with real indices; reflected brightness follows the Fresnel equations."⟩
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
