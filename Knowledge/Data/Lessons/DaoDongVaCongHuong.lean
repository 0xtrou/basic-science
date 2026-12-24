import Knowledge.Basic
namespace Knowledge.Data.DaoDongVaCongHuong
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "ch-rieng", concept := "cong-huong",
    statement := ⟨"Con lắc đơn dao động nhỏ có chu kì $T = 2\\pi\\sqrt{l/g}$, không phụ thuộc khối lượng quả nặng.", "A simple pendulum with small swings has period $T = 2\\pi\\sqrt{l/g}$, independent of the mass of the bob."⟩,
    sources := [ly 12] },
  { id := "ch-cong-huong", concept := "cong-huong",
    statement := ⟨"Cộng hưởng xảy ra khi tần số lực cưỡng bức gần bằng tần số riêng của hệ.", "Resonance occurs when the driving frequency is close to the system's natural frequency."⟩,
    sources := [ly 12] },
  { id := "ch-khuech-dai", concept := "cong-huong",
    statement := ⟨"Với hệ số tắt $0.1$, đẩy đúng tần số riêng cho biên độ gấp $5$ lần khi đẩy rất chậm.", "With damping ratio $0.1$, pushing at the natural frequency gives an amplitude $5$ times the amplitude from a very slow push."⟩,
    quantity := some ⟨5, 0, ""⟩, sources := [ly 12] },
  { id := "ch-tacoma", concept := "cong-huong",
    statement := ⟨"Cầu Tacoma Narrows sập năm $1940$ do dao động tự kích trong gió, không phải cộng hưởng cưỡng bức đơn giản.", "The Tacoma Narrows bridge collapsed in $1940$ from wind-driven self-excited oscillation, not from simple forced resonance."⟩,
    sources := [{ subject := .ly, lop := 0, ext := some "Green, D. and Unruh, W. G. (2006). The failure of the Tacoma Bridge: A physical model. American Journal of Physics 74(8), 706-716." }] }
]

def lesson : Option Lesson := some {
  slug := "dao-dong-va-cong-huong"
  description := ⟨"Vì sao đẩy đúng nhịp thì biên độ tăng mạnh, cộng hưởng không tự sinh năng lượng và vì sao lực cản làm đỉnh cộng hưởng thấp hơn.", "Why pushing in step makes a swing rise, why resonance creates no energy of its own, and why damping flattens the resonance peak."⟩
  lead := ⟨"Vì sao cùng một cú đẩy nhẹ, đẩy đúng nhịp thì xích đu bay rất cao, còn đẩy sai nhịp thì gần như không nhúc nhích? Lý do nằm ở thời điểm: mỗi cú đẩy có đến đúng lúc hay không.", "Why does the same gentle push send a swing high when it arrives in time, yet barely move it when it arrives out of step? The reason is timing: whether each push lands at the right moment."⟩
  concepts := ["cong-huong"]
  core := [
    ⟨"Mọi hệ dao động có một tần số riêng $f_0$, do cấu tạo của nó quyết định. Con lắc đơn có $T = 2\\pi\\sqrt{l/g}$ và chu kì không phụ thuộc khối lượng.", "Every oscillating system has a natural frequency $f_0$ set by its structure. A simple pendulum has period $T = 2\\pi\\sqrt{l/g}$, independent of its mass."⟩,
    ⟨"Khi lực cưỡng bức có tần số $f$ gần $f_0$, mỗi cú đẩy đến đúng lúc và cộng dồn năng lượng, nên biên độ tăng mạnh. Đó là cộng hưởng.", "When the driving frequency $f$ is near $f_0$, each push arrives in step and adds to the motion, so the amplitude grows sharply. That is resonance."⟩,
    ⟨"Cộng hưởng không tự sinh năng lượng: năng lượng đến từ người hoặc máy đang đẩy, và chỉ tích lũy khi nhịp đẩy đúng.", "Resonance creates no energy of its own: the energy comes from whatever pushes, and it accumulates only when the timing is right."⟩,
    ⟨"Lực cản làm đỉnh cộng hưởng thấp hơn và rộng hơn. Với hệ số tắt $0.1$, biên độ khi đẩy đúng $f_0$ gấp $5$ lần biên độ khi đẩy rất chậm.", "Damping lowers and widens the resonance peak. With damping ratio $0.1$, the amplitude at $f_0$ is $5$ times the amplitude from a very slow push."⟩]
  sections := [
    { heading := ⟨"Nhịp riêng và tần số riêng", "Natural rhythm and natural frequency"⟩, paras := [
      ⟨"Đẩy một chiếc đu đang đứng yên, đu chỉ nhúc nhích. Nhưng nếu đẩy đúng lúc nó đang đi lên, mỗi lần một ít, đu sẽ bay cao dần. Mỗi hệ có nhịp riêng: đu dài thì đi chậm, đu ngắn thì đi nhanh.",
       "Push a resting swing and it barely moves. But push it at the right moment on each swing, a little each time, and it climbs higher. Every system has its own rhythm: a longer swing goes more slowly than a shorter one."⟩,
      ⟨"Con lắc đơn dao động nhỏ có chu kì $T = 2\\pi\\sqrt{l/g}$, với $l$ là chiều dài dây ($\\mathrm{m}$) và $g = 9.8\\,\\mathrm{m/s^2}$. Chu kì không phụ thuộc khối lượng quả nặng, nên hai con lắc cùng chiều dài dây thì cùng nhịp dù quả nặng khác nhau.",
       "A simple pendulum with small swings has period $T = 2\\pi\\sqrt{l/g}$, where $l$ is the string length ($\\mathrm{m}$) and $g = 9.8\\,\\mathrm{m/s^2}$. The period does not depend on the bob's mass, so two pendulums of equal length keep the same rhythm even with different bobs."⟩,
      ⟨"Ví dụ: con lắc dài $1\\,\\mathrm{m}$ có $T = 2\\pi\\sqrt{1/9.8} \\approx 2.01\\,\\mathrm{s}$, tức tần số riêng $f_0 = 1/T \\approx 0.50\\,\\mathrm{Hz}$.",
       "Example: a $1\\,\\mathrm{m}$ pendulum has $T = 2\\pi\\sqrt{1/9.8} \\approx 2.01\\,\\mathrm{s}$, so its natural frequency is $f_0 = 1/T \\approx 0.50\\,\\mathrm{Hz}$."⟩] },
    { heading := ⟨"Đường cong cộng hưởng", "The resonance curve"⟩, paras := [
      ⟨"Khi một lực tuần hoàn có tần số $f$ tác dụng lên hệ có tần số riêng $f_0$, độ khuếch đại $G$ là biên độ dao động chia cho độ lệch mà cùng lực đó gây ra nếu đặt chậm. Với $r = f/f_0$:",
       "When a periodic force of frequency $f$ acts on a system with natural frequency $f_0$, the amplification $G$ is the steady amplitude divided by the displacement the same force would cause if applied slowly. With $r = f/f_0$:"⟩,
      ⟨"$G(r) = \\dfrac{1}{\\sqrt{(1 - r^2)^2 + (0.2\\,r)^2}}$", "$G(r) = \\dfrac{1}{\\sqrt{(1 - r^2)^2 + (0.2\\,r)^2}}$"⟩,
      ⟨"Trong đó $r$ là tỉ số tần số và $G$ là độ khuếch đại, cả hai đều không có đơn vị. Số $0.2$ là $2\\zeta$ với hệ số tắt $\\zeta = 0.1$. Mô hình giả định lực cưỡng bức đều, hệ tuyến tính và lực cản tỉ lệ với vận tốc.",
       "Here $r$ is the frequency ratio and $G$ the amplification, both dimensionless. The $0.2$ is $2\\zeta$ with damping ratio $\\zeta = 0.1$. The model assumes steady driving, a linear system and drag proportional to velocity."⟩,
      ⟨"Ví dụ: khi $r = 1$, $G = 1/\\sqrt{0 + 0.04} = 1/0.2 = 5$. Khi $r = 2$, $G = 1/\\sqrt{9 + 0.16} \\approx 0.33$: đẩy quá nhanh cho biên độ nhỏ hơn cả khi đẩy rất chậm.",
       "Example: at $r = 1$, $G = 1/\\sqrt{0 + 0.04} = 1/0.2 = 5$. At $r = 2$, $G = 1/\\sqrt{9 + 0.16} \\approx 0.33$, so pushing too fast gives a smaller amplitude than pushing very slowly."⟩],
      table := some {
        caption := ⟨"Độ khuếch đại $G$ ở vài tỉ số tần số", "Amplification $G$ at a few frequency ratios"⟩,
        header := [⟨"Tỉ số $r = f/f_0$", "Ratio $r = f/f_0$"⟩, ⟨"Độ khuếch đại $G$", "Amplification $G$"⟩],
        rows := [
          [⟨"$0.5$", "$0.5$"⟩, ⟨"$1.32$", "$1.32$"⟩],
          [⟨"$0.9$", "$0.9$"⟩, ⟨"$3.82$", "$3.82$"⟩],
          [⟨"$1$", "$1$"⟩, ⟨"$5.00$", "$5.00$"⟩],
          [⟨"$1.1$", "$1.1$"⟩, ⟨"$3.29$", "$3.29$"⟩],
          [⟨"$2$", "$2$"⟩, ⟨"$0.33$", "$0.33$"⟩]] } },
    { heading := ⟨"Cộng hưởng có mặt ở đâu trong đời sống", "Where resonance shows up"⟩, paras := [
      ⟨"Nhiều tòa nhà cao có bộ giảm chấn khối lượng, được chỉnh để có tần số riêng gần tần số dao động của tòa nhà, nhằm tiêu tán năng lượng khi rung. Lính đi đều bước qua cầu có thể làm cầu dao động mạnh nếu nhịp bước trùng tần số riêng của cầu, nên người ta thường yêu cầu họ phá nhịp khi qua cầu. Khi dò đài, mạch điện trong máy thu được chỉnh để cộng hưởng với sóng của đài bạn chọn.",
       "Many tall buildings carry tuned mass dampers, adjusted to a natural frequency close to the building's own, to soak up energy when it sways. Soldiers marching in step over a bridge can set it swinging strongly if their beat matches the bridge's natural frequency, so they are usually told to break step. When you tune a radio, an electric circuit is adjusted to resonate with the station you choose."⟩] }
  ]
  confusions := [
    ⟨"Cộng hưởng không tự sinh năng lượng. Biên độ lớn lên vì năng lượng được đưa vào đúng nhịp, không phải vì hệ tự có thêm sức.", "Resonance does not generate energy. The amplitude grows because energy enters at the right rhythm, not because the system gains strength."⟩,
    ⟨"Đẩy mạnh hơn hay nhanh hơn không luôn cho biên độ lớn hơn. Cùng một lực đẩy, sai nhịp thì cho biên độ nhỏ hơn hẳn; với $r = 2$, biên độ chỉ khoảng $0.33$ lần so với khi đẩy rất chậm.", "Pushing harder or faster does not always give a bigger swing. The same force applied out of step gives a much smaller swing; at $r = 2$ the amplitude is only about $0.33$ times the slow-push value."⟩,
    ⟨"Không phải cây cầu rung nào cũng sập vì cộng hưởng đơn giản. Cầu Tacoma Narrows sập năm $1940$ vì dao động tự kích do gió, một cơ chế khác về bản chất.", "Not every bridge that shakes collapses from simple resonance. The Tacoma Narrows bridge fell in $1940$ from wind-driven self-excited oscillation, a different mechanism."⟩]
  selfCheck := [
    { q := ⟨"Một con lắc đơn dài $0.25\\,\\mathrm{m}$, lấy $g = 9.8\\,\\mathrm{m/s^2}$. Chu kì dao động nhỏ của nó khoảng bao nhiêu giây?", "A simple pendulum is $0.25\\,\\mathrm{m}$ long, with $g = 9.8\\,\\mathrm{m/s^2}$. Roughly how many seconds is its small-swing period?"⟩,
      a := ⟨"$T = 2\\pi\\sqrt{0.25/9.8} \\approx 2\\pi \\times 0.1597 \\approx 1.00\\,\\mathrm{s}$.", "$T = 2\\pi\\sqrt{0.25/9.8} \\approx 2\\pi \\times 0.1597 \\approx 1.00\\,\\mathrm{s}$."⟩ },
    { q := ⟨"Nếu hệ số tắt giảm còn $0.05$ thay vì $0.1$, độ khuếch đại tại $r = 1$ là bao nhiêu? Dùng $G = 1/\\sqrt{(1 - r^2)^2 + (2\\zeta r)^2}$.", "If the damping ratio drops to $0.05$ instead of $0.1$, what is the amplification at $r = 1$? Use $G = 1/\\sqrt{(1 - r^2)^2 + (2\\zeta r)^2}$."⟩,
      a := ⟨"Tại $r = 1$, $G = 1/\\sqrt{(2\\zeta)^2} = 1/(2\\zeta) = 1/0.1 = 10$. Đỉnh cộng hưởng cao gấp đôi so với $\\zeta = 0.1$, vì lực cản nhỏ hơn.", "At $r = 1$, $G = 1/\\sqrt{(2\\zeta)^2} = 1/(2\\zeta) = 1/0.1 = 10$. The peak is twice as high as with $\\zeta = 0.1$, because there is less damping."⟩ },
    { q := ⟨"Vì sao cùng một cú đẩy mạnh, nếu đặt sai nhịp, lại làm xích đu gần như không đi cao hơn?", "Why does a strong push, applied out of step, barely make a swing go higher?"⟩,
      a := ⟨"Vì năng lượng chỉ cộng dồn khi mỗi cú đẩy đến đúng pha của dao động. Đẩy sai pha thì năng lượng vừa đưa vào lại bị triệt tiêu ở nửa chu kì sau.", "Because energy adds up only when each push arrives in phase with the motion. Out of phase, the energy put in is cancelled during the next half-cycle."⟩ }]
  scene := {
    alt := ⟨"Chiếc đu 3D vẽ ở hai biên, hạt xanh đánh dấu các nhịp đẩy, đồ thị độ khuếch đại theo tỉ số tần số.", "A 3D swing shown at its two ends, cyan beads marking the pushes, beside a graph of amplification against frequency ratio."⟩
    altLong := ⟨"Chiếc đu dài nhìn từ bên hông, hai quả cầu cam đặt ở hai biên, nối bằng cung màu hồng; các hạt xanh dọc đáy đánh dấu nhịp đẩy, càng nhanh càng dày. Đồ thị bên cạnh vẽ G theo f/f₀ từ 0 đến 3, đỉnh tại f/f₀ = 1.", "A long swing seen from the side, with amber bobs at the two ends joined by a pink arc; cyan beads along the bottom mark pushes, denser when faster. A graph beside shows G against f/f₀ from 0 to 3, peaking at f/f₀ = 1."⟩
    caption := ⟨"Kéo tỉ số $f/f_0$ từ $0$ đến $3$ để thấy đỉnh cộng hưởng gần $f/f_0 = 1$, nơi $G = 5$. Công thức là $G = 1/\\sqrt{(1 - r^2)^2 + (0.2\\,r)^2}$; tại $r = 2$, $G \\approx 0.33$. Mô hình dùng hệ số tắt $\\zeta = 0.1$ và lực cưỡng bức đều; chiếc đu và các hạt chỉ minh họa.", "Drag the ratio $f/f_0$ from $0$ to $3$ to see the resonance peak near $f/f_0 = 1$, where $G = 5$. The formula is $G = 1/\\sqrt{(1 - r^2)^2 + (0.2\\,r)^2}$; at $r = 2$, $G \\approx 0.33$. The model uses damping ratio $\\zeta = 0.1$ and steady driving; the swing and beads are illustrations."⟩
    labels := [⟨"first", ⟨"f/f₀", "f/f₀"⟩⟩, ⟨"result", ⟨"Độ khuếch đại", "Amplification"⟩⟩]
    data := []
  }
}
end Knowledge.Data.DaoDongVaCongHuong
