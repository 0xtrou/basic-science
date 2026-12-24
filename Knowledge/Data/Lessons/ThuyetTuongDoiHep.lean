import Knowledge.Basic
namespace Knowledge.Data.ThuyetTuongDoiHep
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "td-c", concept := "tuong-doi-hep",
    statement := ⟨"Tốc độ ánh sáng trong chân không là $299\\,792\\,458\\,\\mathrm{m/s}$, như nhau với mọi người quan sát quán tính.", "The speed of light in vacuum is $299\\,792\\,458\\,\\mathrm{m/s}$, the same for every inertial observer."⟩,
    quantity := some ⟨299792458, 0, "m/s"⟩, sources := [ly 12] },
  { id := "td-06", concept := "tuong-doi-hep",
    statement := ⟨"Ở tốc độ $0.6c$, hệ số giãn thời gian là $1.25$.", "At a speed of $0.6c$, the time-dilation factor is $1.25$."⟩,
    quantity := some ⟨125, -2, ""⟩, sources := [ly 12] },
  { id := "td-may-bay", concept := "tuong-doi-hep",
    statement := ⟨"Năm $1971$, đồng hồ nguyên tử bay vòng quanh Trái Đất về phía đông chậm đi $59 \\pm 10\\,\\mathrm{ns}$, về phía tây nhanh lên $273 \\pm 7\\,\\mathrm{ns}$.", "In $1971$, atomic clocks flying around the Earth eastward lost $59 \\pm 10\\,\\mathrm{ns}$, and westward gained $273 \\pm 7\\,\\mathrm{ns}$."⟩,
    sources := [{ subject := .ly, lop := 0, ext := some "Hafele, J. C. and Keating, R. E. (1972). Around-the-world atomic clocks: Observed relativistic time gains. Science 177, 168-170." }] },
  { id := "td-gps", concept := "tuong-doi-hep",
    statement := ⟨"Đồng hồ trên vệ tinh GPS nhanh hơn dưới đất khoảng $38\\,\\mu\\mathrm{s}$ mỗi ngày: chuyển động làm chậm khoảng $7\\,\\mu\\mathrm{s}$, trọng lực yếu hơn làm nhanh khoảng $45\\,\\mu\\mathrm{s}$.", "A clock on a GPS satellite gains about $38\\,\\mu\\mathrm{s}$ a day relative to the ground: motion slows it by about $7\\,\\mu\\mathrm{s}$, and weaker gravity speeds it up by about $45\\,\\mu\\mathrm{s}$."⟩,
    quantity := some ⟨38, -6, "s"⟩,
    sources := [{ subject := .ly, lop := 0, ext := some "Ashby, N. (2003). Relativity in the Global Positioning System. Living Reviews in Relativity 6, 1." }] }
]

def lesson : Option Lesson := some {
  slug := "thuyet-tuong-doi-hep"
  description := ⟨"Giải thích vì sao đồng hồ chuyển động chạy chậm, công thức hệ số γ và vì sao GPS phải hiệu chỉnh đồng hồ mỗi ngày.", "Explain why moving clocks run slow, the factor γ, and why GPS must correct its clocks every day."⟩
  lead := ⟨"Vì sao đồng hồ bay vòng quanh Trái Đất lại lệch một chút so với đồng hồ dưới đất, và vì sao hệ thống định vị vệ tinh phải tính đến điều đó mỗi ngày? Chuyển động làm thời gian trôi khác đi, và tốc độ ánh sáng là chìa khóa.", "Why does a clock flown around the world end up slightly out of step with one on the ground, and why must satellite navigation allow for it every day? Motion changes how fast time passes, and the speed of light is the key."⟩
  concepts := ["tuong-doi-hep"]
  core := [
    ⟨"Tốc độ ánh sáng trong chân không là $c = 299\\,792\\,458\\,\\mathrm{m/s}$ với mọi người quan sát quán tính. Đó là điểm xuất phát của thuyết tương đối hẹp.", "The speed of light in vacuum is $c = 299\\,792\\,458\\,\\mathrm{m/s}$ for every inertial observer. This is the starting point of special relativity."⟩,
    ⟨"Đồng hồ chuyển động chạy chậm hơn đồng hồ đứng yên theo hệ số $\\gamma = 1/\\sqrt{1 - (v/c)^2}$. Ở $0.6c$, $\\gamma = 1.25$.", "A moving clock runs slow relative to a stationary one by the factor $\\gamma = 1/\\sqrt{1 - (v/c)^2}$. At $0.6c$, $\\gamma = 1.25$."⟩,
    ⟨"Hai người quan sát chuyển động đều so với nhau đều thấy đồng hồ của người kia chạy chậm. Không ai đứng yên tuyệt đối.", "Two observers moving steadily relative to each other each see the other's clock run slow. Neither is absolutely at rest."⟩,
    ⟨"Hiệu ứng rất nhỏ ở tốc độ máy bay, nhưng GPS vẫn phải hiệu chỉnh. Chuyển động làm đồng hồ vệ tinh chậm khoảng $7\\,\\mu\\mathrm{s}$ mỗi ngày, còn trọng lực yếu hơn làm nó nhanh khoảng $45\\,\\mu\\mathrm{s}$, tổng cộng nhanh khoảng $38\\,\\mu\\mathrm{s}$.", "The effect is tiny at aircraft speeds, but GPS must still correct for it. Motion slows a satellite clock by about $7\\,\\mu\\mathrm{s}$ a day, weaker gravity speeds it up by about $45\\,\\mu\\mathrm{s}$, and the net gain is about $38\\,\\mu\\mathrm{s}$."⟩]
  sections := [
    { heading := ⟨"Đồng hồ ánh sáng và định lý Pytago", "A light clock and Pythagoras"⟩, paras := [
      ⟨"Hãy tưởng tượng một đồng hồ ánh sáng: một tia sáng dội thẳng đứng giữa hai gương, mỗi lần chạm gương là một nhịp. Nếu đồng hồ bay ngang, tia sáng phải đi theo đường chéo dài hơn, trong khi ánh sáng vẫn có tốc độ $c$. Đi quãng đường dài hơn với cùng tốc độ thì mất nhiều thời gian hơn, nên nhịp chậm lại.",
       "Picture a light clock: a beam bounces straight up and down between two mirrors, and each bounce is a tick. If the clock flies sideways, the beam must travel a longer diagonal path, yet light still moves at $c$. A longer path at the same speed takes more time, so the ticks slow."⟩,
      ⟨"Từ định lý Pytago cho tam giác vuông, thời gian đo bởi người quan sát đứng yên bằng $\\gamma$ lần thời gian của đồng hồ đang bay, với $\\gamma = 1/\\sqrt{1 - (v/c)^2}$.",
       "From Pythagoras' theorem for the right triangle, the time measured by a stationary observer is $\\gamma$ times the time on the moving clock, with $\\gamma = 1/\\sqrt{1 - (v/c)^2}$."⟩] },
    { heading := ⟨"Hệ số $\\gamma$ và ví dụ $0.6c$", "The factor $\\gamma$ and an example at $0.6c$"⟩, paras := [
      ⟨"Ký hiệu $\\beta = v/c$ là tỉ lệ giữa tốc độ và tốc độ ánh sáng. Hệ số giãn thời gian là:", "Write $\\beta = v/c$ for the ratio of speed to the speed of light. The time-dilation factor is:"⟩,
      ⟨"$\\gamma = \\dfrac{1}{\\sqrt{1 - \\beta^2}}$", "$\\gamma = \\dfrac{1}{\\sqrt{1 - \\beta^2}}$"⟩,
      ⟨"Trong đó $v$ là tốc độ tương đối đều giữa hai người quan sát ($\\mathrm{m/s}$), $c = 299\\,792\\,458\\,\\mathrm{m/s}$, và $\\gamma$ là số lần đồng hồ chuyển động chạy chậm hơn đồng hồ đứng yên. Mô hình giả định tốc độ không đổi và bỏ qua trọng lực.",
       "Here $v$ is the constant relative speed of the two observers ($\\mathrm{m/s}$), $c = 299\\,792\\,458\\,\\mathrm{m/s}$, and $\\gamma$ is how many times slower the moving clock ticks. The model assumes constant speed and no gravity."⟩,
      ⟨"Ví dụ: với $v = 0.6c$, $\\beta = 0.6$ nên $\\gamma = 1/\\sqrt{1 - 0.36} = 1/0.8 = 1.25$. Trong khi người đứng yên đếm được $1.25\\,\\mathrm{s}$, đồng hồ bay chỉ hiển thị $1\\,\\mathrm{s}$.",
       "Example: with $v = 0.6c$, $\\beta = 0.6$, so $\\gamma = 1/\\sqrt{1 - 0.36} = 1/0.8 = 1.25$. While the stationary observer counts $1.25\\,\\mathrm{s}$, the moving clock shows $1\\,\\mathrm{s}$."⟩],
      table := some {
        caption := ⟨"Hệ số $\\gamma$ ở vài tốc độ", "The factor $\\gamma$ at a few speeds"⟩,
        header := [⟨"Tốc độ $v/c$", "Speed $v/c$"⟩, ⟨"Hệ số $\\gamma$", "Factor $\\gamma$"⟩],
        rows := [
          [⟨"$0.1$", "$0.1$"⟩, ⟨"$1.005$", "$1.005$"⟩],
          [⟨"$0.6$", "$0.6$"⟩, ⟨"$1.25$", "$1.25$"⟩],
          [⟨"$0.8$", "$0.8$"⟩, ⟨"$1.67$", "$1.67$"⟩],
          [⟨"$0.9$", "$0.9$"⟩, ⟨"$2.29$", "$2.29$"⟩],
          [⟨"$0.99$", "$0.99$"⟩, ⟨"$7.09$", "$7.09$"⟩]] } },
    { heading := ⟨"Từ phòng thí nghiệm tới GPS", "From experiments to GPS"⟩, paras := [
      ⟨"Năm $1971$, các đồng hồ nguyên tử được đưa lên máy bay thương mại bay vòng quanh Trái Đất. Khi bay về phía đông, đồng hồ chậm đi $59 \\pm 10\\,\\mathrm{ns}$; bay về phía tây, nó nhanh lên $273 \\pm 7\\,\\mathrm{ns}$. Hai chiều khác nhau vì tốc độ bay cộng hoặc trừ với tốc độ quay của Trái Đất. Trên cao trọng lực yếu hơn cũng làm đồng hồ chạy nhanh hơn, nên con số đo được gồm cả hai hiệu ứng.",
       "In $1971$, atomic clocks were flown around the Earth on commercial airliners. Flying east, the clocks lost $59 \\pm 10\\,\\mathrm{ns}$; flying west, they gained $273 \\pm 7\\,\\mathrm{ns}$. The two directions differ because the flight speed adds to or subtracts from Earth's rotation. Weaker gravity at altitude also makes the clocks run faster, so the measured figures include both effects."⟩,
      ⟨"Vệ tinh GPS cũng cần hiệu chỉnh như vậy. Đồng hồ nhanh thêm $38\\,\\mu\\mathrm{s}$ mỗi ngày sẽ làm sai số vị trí tích lũy: trong một ngày ánh sáng đi được khoảng $3\\times 10^8 \\times 38\\times 10^{-6} \\approx 11\\,400\\,\\mathrm{m}$, tức cỡ $11\\,\\mathrm{km}$. Phần trọng lực thuộc thuyết tương đối rộng, chỉ được nhắc tới ở đây.",
       "GPS satellites need the same kind of correction. A clock that gains $38\\,\\mu\\mathrm{s}$ a day would let position error build up: in one day light covers about $3\\times 10^8 \\times 38\\times 10^{-6} \\approx 11\\,400\\,\\mathrm{m}$, roughly $11\\,\\mathrm{km}$. The gravity part belongs to general relativity and is only mentioned here."⟩] }
  ]
  confusions := [
    ⟨"Thuyết này không chỉ là chuyện xa xôi. Hiệu chỉnh thời gian trong GPS là ví dụ hằng ngày; nếu bỏ qua, vị trí sẽ lệch khoảng $11\\,\\mathrm{km}$ mỗi ngày.", "Relativity is not just remote theory. GPS timing corrections are a daily example; without them, positions would drift by about $11\\,\\mathrm{km}$ a day."⟩,
    ⟨"Đồng hồ chạy chậm không phải vì hỏng. Một đồng hồ hoàn toàn tốt khi chuyển động vẫn chạy chậm so với người đứng yên; đó là tính chất của thời gian và không gian, không phải lỗi kỹ thuật.", "A moving clock does not run slow because it is broken. A perfect clock in motion runs slow relative to a stationary observer; it is a property of space and time, not a fault."⟩,
    ⟨"Không phải mọi thứ đều tương đối: tốc độ ánh sáng trong chân không là như nhau với mọi người quan sát quán tính. Thời gian và độ dài là tương đối, còn $c$ thì không.", "Not everything is relative: the speed of light in vacuum is the same for every inertial observer. Time and length are relative; $c$ is not."⟩]
  selfCheck := [
    { q := ⟨"Một tàu vũ trụ bay với $v = 0.8c$. Hệ số $\\gamma$ là bao nhiêu? Nếu người đứng yên đo được $10\\,\\mathrm{s}$, đồng hồ trên tàu hiển thị bao nhiêu giây?", "A spacecraft flies at $v = 0.8c$. What is $\\gamma$? If the stationary observer measures $10\\,\\mathrm{s}$, how many seconds does the clock on board show?"⟩,
      a := ⟨"$\\gamma = 1/\\sqrt{1 - 0.64} = 1/0.6 \\approx 1.67$. Đồng hồ trên tàu hiển thị $10/\\gamma = 6\\,\\mathrm{s}$.", "$\\gamma = 1/\\sqrt{1 - 0.64} = 1/0.6 \\approx 1.67$. The clock on board shows $10/\\gamma = 6\\,\\mathrm{s}$."⟩ },
    { q := ⟨"Theo $E = mc^2$, một gam vật chất có năng lượng nghỉ khoảng bao nhiêu jun?", "By $E = mc^2$, roughly how many joules is the rest energy of one gram of matter?"⟩,
      a := ⟨"$E = 0.001 \\times (2.998\\times 10^8)^2 \\approx 9 \\times 10^{13}\\,\\mathrm{J}$.", "$E = 0.001 \\times (2.998\\times 10^8)^2 \\approx 9 \\times 10^{13}\\,\\mathrm{J}$."⟩ },
    { q := ⟨"Với $v = 0.1c$, $\\gamma$ gần bằng bao nhiêu, và điều đó nói gì về hiệu ứng ở tốc độ thấp?", "With $v = 0.1c$, roughly what is $\\gamma$, and what does that say about the effect at low speeds?"⟩,
      a := ⟨"$\\gamma = 1/\\sqrt{0.99} \\approx 1.005$. Hiệu ứng này nhỏ, nhưng không phải bằng không; nó lớn dần khi $v$ tiến gần $c$.", "$\\gamma = 1/\\sqrt{0.99} \\approx 1.005$. The effect is small but not zero; it grows as $v$ approaches $c$."⟩ }]
  scene := {
    alt := ⟨"Đồng hồ ánh sáng 3D: bên trái đứng yên, bên phải đang bay; tia chéo dài hơn. Hai cột đo thời gian giữa hai nhịp.", "A 3D light clock at rest on the left and a moving one on the right; the diagonal beam is longer, with bars showing the time between ticks."⟩
    altLong := ⟨"Bên trái là đồng hồ ánh sáng đứng yên, tia sáng dội thẳng đứng giữa hai gương. Bên phải là đồng hồ đang bay ngang, tia sáng đi theo đường chéo và dài hơn. Cột xanh và cột cam so sánh thời gian giữa hai nhịp khi kéo tỉ lệ v/c từ 0 đến 0.99.", "On the left, a light clock at rest bounces its beam straight between two mirrors. On the right, a clock flying sideways sends its beam along a longer diagonal. Cyan and amber bars compare the time between ticks as v/c runs from 0 to 0.99."⟩
    caption := ⟨"Kéo tỉ lệ $v/c$ từ $0$ đến $0.99$ để thấy hệ số $\\gamma = 1/\\sqrt{1 - (v/c)^2}$ tăng. Tại $v = 0.6c$, $\\gamma = 1.25$. Mô hình chỉ xét chuyển động đều, không có trọng lực; đường đi của tia sáng và độ dài các thanh chỉ là minh họa.", "Drag the ratio $v/c$ from $0$ to $0.99$ to see the factor $\\gamma = 1/\\sqrt{1 - (v/c)^2}$ rise. At $v = 0.6c$, $\\gamma = 1.25$. The model covers only steady motion with no gravity; the beam paths and bar lengths are illustrations."⟩
    labels := [⟨"first", ⟨"v/c", "v/c"⟩⟩, ⟨"result", ⟨"γ", "γ"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ThuyetTuongDoiHep
