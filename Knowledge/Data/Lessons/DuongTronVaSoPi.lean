import Knowledge.Basic
namespace Knowledge.Data.DuongTronVaSoPi
open Knowledge

private def toan (lop : Nat) : Source := { subject := .toan, lop }

def facts : List Fact := [
  { id := "pi-dinh-nghia", concept := "so-pi",
    statement := ⟨"$\\pi$ là tỉ số giữa chu vi và đường kính của mọi đường tròn: $C = \\pi d$.", "$\\pi$ is the ratio of the circumference to the diameter of every circle: $C = \\pi d$."⟩,
    sources := [toan 9] },
  { id := "pi-gia-tri", concept := "so-pi",
    statement := ⟨"$\\pi \\approx 3.14159$.", "$\\pi \\approx 3.14159$."⟩,
    quantity := some ⟨314159, -5, ""⟩, sources := [toan 9] },
  { id := "pi-luc-giac", concept := "so-pi",
    statement := ⟨"Lục giác đều nội tiếp có chu vi bằng đúng $3$ lần đường kính.", "A regular hexagon inscribed in a circle has a perimeter exactly $3$ times the diameter."⟩,
    quantity := some ⟨3, 0, ""⟩, sources := [toan 9] },
  { id := "pi-22-7", concept := "so-pi",
    statement := ⟨"$22/7 \\approx 3.142857$, lớn hơn $\\pi$ khoảng $0.0013$.", "$22/7 \\approx 3.142857$, which is larger than $\\pi$ by about $0.0013$."⟩,
    quantity := some ⟨3142857, -6, ""⟩,
    sources := [{ subject := .toan, lop := 0, ext := some "Archimedes, Measurement of a Circle, in Heath, T. L. (1897), The Works of Archimedes, Cambridge University Press." }] }
]

def lesson : Option Lesson := some {
  slug := "duong-tron-va-so-pi"
  description := ⟨"Chu vi đường tròn bằng π nhân đường kính, với π ≈ 3.14159; đa giác nội tiếp càng nhiều cạnh càng sát π.", "The circumference is π times the diameter, with π ≈ 3.14159, and inscribed polygons with more sides come closer to π."⟩
  lead := ⟨"Bánh xe đạp đường kính $0.65$ m lăn đúng một vòng thì đi được bao xa? Bạn không cần thước dây dài. Chỉ cần nhân đường kính với một hằng số mà mọi đường tròn đều có.", "How far does a bicycle wheel $0.65$ m across travel in one full turn? You need no long tape. Multiply the diameter by one constant that every circle shares."⟩
  concepts := ["so-pi"]
  core := [
    ⟨"Với mọi đường tròn, chu vi $C$ chia cho đường kính $d$ luôn ra cùng một số $\\pi \\approx 3.14159$: $C = \\pi d$.", "For every circle, the circumference $C$ divided by the diameter $d$ always gives the same number $\\pi \\approx 3.14159$: $C = \\pi d$."⟩,
    ⟨"Lục giác đều nội tiếp có chu vi đúng bằng $3$ lần đường kính, nên $\\pi$ lớn hơn $3$ một chút. Đa giác có nhiều cạnh hơn sẽ sát đường tròn hơn.", "A regular hexagon inscribed in a circle has a perimeter of exactly $3$ diameters, so $\\pi$ is a little larger than $3$. Polygons with more sides hug the circle more closely."⟩,
    ⟨"Diện tích hình tròn bằng $\\pi r^2$, với $r$ là bán kính. Có thể hình dung đĩa tròn được cắt thành những hình quạt rất mỏng rồi xếp lại.", "The area of a circle is $\\pi r^2$, with $r$ the radius. Picture the disc cut into very thin sectors and rearranged."⟩,
    ⟨"$\\pi$ là số vô tỉ, không viết được dưới dạng phân số đúng, nên trong thực tế ta chỉ dùng giá trị xấp xỉ.", "$\\pi$ is irrational, so it cannot be written as an exact fraction, and in practice we use an approximation."⟩]
  sections := [
    { heading := ⟨"Chu vi và số π", "Circumference and π"⟩, paras := [
      ⟨"Đường kính $d$ là đoạn thẳng đi qua tâm và nối hai điểm trên đường tròn. Chu vi $C$ là độ dài quanh đường tròn, cùng đơn vị với $d$. Nếu đo nhiều đường tròn khác nhau, tỉ số $C/d$ luôn cho cùng một số, gọi là $\\pi$:",
       "The diameter $d$ is the segment through the centre joining two points of the circle. The circumference $C$ is the length around the circle, in the same unit as $d$. For circles of any size, the ratio $C/d$ is always the same number, called $\\pi$:"⟩,
      ⟨"$\\pi = \\dfrac{C}{d}, \\qquad C = \\pi d$", "$\\pi = \\dfrac{C}{d}, \\qquad C = \\pi d$"⟩,
      ⟨"Mô hình trong bài này xét đa giác đều $n$ cạnh nội tiếp trong đường tròn. Tỉ số chu vi trên đường kính là $n\\sin(180^\\circ/n)$, và con số này tiến dần tới $\\pi$ khi $n$ tăng. Mô hình giả định đa giác đều và nội tiếp đúng đường tròn.",
       "The model in this lesson uses a regular $n$-sided polygon inscribed in the circle. Its perimeter divided by the diameter is $n\\sin(180^\\circ/n)$, which approaches $\\pi$ as $n$ grows. The model assumes a regular polygon whose vertices lie exactly on the circle."⟩,
      ⟨"Ví dụ: với $n = 6$, $6\\sin 30^\\circ = 6 \\times 0.5 = 3$. Với $n = 60$, giá trị là khoảng $3.1402$.",
       "Example: with $n = 6$, $6\\sin 30^\\circ = 6 \\times 0.5 = 3$. With $n = 60$, the value is about $3.1402$."⟩] },
    { heading := ⟨"Lục giác và Ác-si-mét", "The hexagon and Archimedes"⟩, paras := [
      ⟨"Một lục giác đều nội tiếp có cạnh bằng bán kính, nên chu vi bằng $6r = 3d$. Đó là lý do tỉ số này bằng $3$ và $\\pi$ lớn hơn $3$. Ác-si-mét dùng đa giác $96$ cạnh và chứng minh $3 + \\dfrac{10}{71} < \\pi < 3 + \\dfrac{1}{7}$.",
       "A regular hexagon inscribed in a circle has sides equal to the radius, so its perimeter is $6r = 3d$. That is why this ratio is $3$ and $\\pi$ is larger than $3$. Archimedes used a $96$-sided polygon to show $3 + \\dfrac{10}{71} < \\pi < 3 + \\dfrac{1}{7}$."⟩,
      ⟨"Phân số $22/7 \\approx 3.142857$ quen thuộc, nhưng nó chỉ là xấp xỉ, lớn hơn $\\pi$ khoảng $0.0013$.",
       "The familiar fraction $22/7 \\approx 3.142857$ is only an approximation, larger than $\\pi$ by about $0.0013$."⟩] },
    { heading := ⟨"Diện tích và bán kính", "Area and radius"⟩, paras := [
      ⟨"Diện tích hình tròn là $S = \\pi r^2$, với $r$ là bán kính (cm hoặc m). Nếu cắt đĩa thành nhiều hình quạt rất mỏng rồi xếp xen kẽ, hình thu được gần như một hình chữ nhật có chiều rộng $r$ và chiều dài là nửa chu vi $\\pi r$. Diện tích là $\\pi r \\times r = \\pi r^2$.",
       "The area of a circle is $S = \\pi r^2$, with $r$ the radius (cm or m). Cut the disc into many very thin sectors and rearrange them alternately, and the shape becomes nearly a rectangle with width $r$ and length half the circumference, $\\pi r$. The area is $\\pi r \\times r = \\pi r^2$."⟩] },
    { heading := ⟨"Bánh xe lăn một vòng", "A wheel rolling one turn"⟩, paras := [
      ⟨"Bánh xe đường kính $0.65$ m có chu vi $\\pi \\times 0.65 \\approx 2.04$ m. Lăn đúng một vòng, bánh đi được khoảng $2.04$ m. Đây chỉ là $C = \\pi d$ với một số đo cụ thể.",
       "A wheel $0.65$ m across has a circumference of $\\pi \\times 0.65 \\approx 2.04$ m. Rolling exactly one turn, it travels about $2.04$ m. This is simply $C = \\pi d$ with a specific measurement."⟩] }
  ]
  confusions := [
    ⟨"$\\pi$ không bằng đúng $22/7$ hay $3.14$: đó là các số xấp xỉ. $22/7$ lớn hơn $\\pi$ khoảng $0.0013$, còn $3.14$ nhỏ hơn $\\pi$ khoảng $0.0016$.", "$\\pi$ is not exactly $22/7$ or $3.14$: both are approximations. $22/7$ is larger than $\\pi$ by about $0.0013$, while $3.14$ is smaller than $\\pi$ by about $0.0016$."⟩,
    ⟨"Đường tròn lớn không có $\\pi$ lớn hơn: mọi đường tròn đều có cùng $\\pi$, chỉ khác nhau ở đường kính và chu vi.", "A large circle does not have a larger $\\pi$: every circle has the same $\\pi$, and only its diameter and circumference differ."⟩,
    ⟨"Chu vi và diện tích khác nhau về đơn vị và công thức: chu vi tính bằng $\\mathrm{m}$ hoặc $\\mathrm{cm}$, còn diện tích tính bằng $\\mathrm{m^2}$ hoặc $\\mathrm{cm^2}$.", "Circumference and area differ in unit and formula: circumference is in $\\mathrm{m}$ or $\\mathrm{cm}$, while area is in $\\mathrm{m^2}$ or $\\mathrm{cm^2}$."⟩]
  selfCheck := [
    { q := ⟨"Một bánh xe có đường kính $0.5$ m. Lăn một vòng thì đi được bao xa, làm tròn đến hai chữ số thập phân?", "A wheel is $0.5$ m across. How far does it travel in one turn, rounded to two decimal places?"⟩,
      a := ⟨"$C = \\pi \\times 0.5 \\approx 1.57$ m.", "$C = \\pi \\times 0.5 \\approx 1.57$ m."⟩ },
    { q := ⟨"Một đường tròn có bán kính $2$ cm. Diện tích của nó bằng bao nhiêu, làm tròn đến hai chữ số thập phân?", "A circle has radius $2$ cm. What is its area, rounded to two decimal places?"⟩,
      a := ⟨"$S = \\pi r^2 = \\pi \\times 4 \\approx 12.57\\,\\mathrm{cm^2}$.", "$S = \\pi r^2 = \\pi \\times 4 \\approx 12.57\\,\\mathrm{cm^2}$."⟩ },
    { q := ⟨"Một đường tròn có chu vi $31.4$ cm. Đường kính dài bao nhiêu cm, làm tròn đến hai chữ số thập phân?", "A circle has circumference $31.4$ cm. How long is its diameter in cm, rounded to two decimal places?"⟩,
      a := ⟨"$d = C/\\pi = 31.4/3.14159 \\approx 9.9949$, làm tròn là $9.99$ cm.", "$d = C/\\pi = 31.4/3.14159 \\approx 9.9949$, which rounds to $9.99$ cm."⟩ }]
  scene := {
    alt := ⟨"Vòng tròn trắng với đa giác cam nội tiếp bên trong; số cạnh tăng thì khe hở giữa hai hình nhỏ đi.", "A white ring with an amber polygon inscribed inside; as the number of sides grows, the gap between the two shrinks."⟩
    altLong := ⟨"Vòng tròn trắng và đa giác cam nội tiếp, số cạnh n chạy từ 3 đến 60. Các chấm xanh đánh dấu đỉnh, vạch hồng là đường kính. Đồ thị tỉ số chu vi trên đường kính theo n tiến dần về số π nằm bên cạnh.", "A white circle and an amber inscribed polygon, with the number of sides n running from 3 to 60. Cyan dots mark the corners and a pink line is the diameter. A graph of the perimeter-to-diameter ratio against n, approaching π, sits beside them."⟩
    caption := ⟨"Kéo số cạnh $n$ từ $3$ đến $60$ để thấy đa giác sát đường tròn hơn và tỉ số chu vi trên đường kính tiến tới $\\pi$. Với $n = 6$, tỉ số là $3$. Mô hình dùng đa giác đều nội tiếp, không phải đường tròn thật.", "Drag the number of sides $n$ from $3$ to $60$ to see the polygon hug the circle more closely and the perimeter-to-diameter ratio approach $\\pi$. With $n = 6$ the ratio is $3$. The model uses a regular inscribed polygon, not a true circle."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"Chu vi / đường kính", "Perimeter / diameter"⟩⟩]
    data := []
  }
}

end Knowledge.Data.DuongTronVaSoPi
