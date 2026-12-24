import Knowledge.Basic
namespace Knowledge.Data.TiSoLuongGiac
open Knowledge

private def toan (lop : Nat) : Source := { subject := .toan, lop }

def facts : List Fact := [
  { id := "lg-dinh-nghia", concept := "ti-so-luong-giac",
    statement := ⟨"Với góc nhọn $\\alpha$: $\\sin\\alpha$ là cạnh đối chia cạnh huyền, $\\cos\\alpha$ là cạnh kề chia cạnh huyền, $\\tan\\alpha$ là cạnh đối chia cạnh kề.", "For an acute angle $\\alpha$: $\\sin\\alpha$ is the opposite side over the hypotenuse, $\\cos\\alpha$ the adjacent side over the hypotenuse, and $\\tan\\alpha$ the opposite side over the adjacent side."⟩,
    sources := [toan 9] },
  { id := "lg-45", concept := "ti-so-luong-giac",
    statement := ⟨"$\\tan 45^\\circ = 1$.", "$\\tan 45^\\circ = 1$."⟩,
    quantity := some ⟨1, 0, ""⟩, sources := [toan 9] },
  { id := "lg-60", concept := "ti-so-luong-giac",
    statement := ⟨"$\\tan 60^\\circ = \\sqrt{3} \\approx 1.7321$.", "$\\tan 60^\\circ = \\sqrt{3} \\approx 1.7321$."⟩,
    quantity := some ⟨17321, -4, ""⟩, sources := [toan 9] },
  { id := "lg-30", concept := "ti-so-luong-giac",
    statement := ⟨"$\\sin 30^\\circ = 0.5$.", "$\\sin 30^\\circ = 0.5$."⟩,
    quantity := some ⟨5, -1, ""⟩, sources := [toan 9] },
  { id := "lg-binh-phuong", concept := "ti-so-luong-giac",
    statement := ⟨"Với mọi góc nhọn $\\alpha$: $\\sin^2\\alpha + \\cos^2\\alpha = 1$.", "For every acute angle $\\alpha$: $\\sin^2\\alpha + \\cos^2\\alpha = 1$."⟩,
    sources := [toan 9] }
]

def lesson : Option Lesson := some {
  slug := "ti-so-luong-giac"
  description := ⟨"Dùng tan α trong tam giác vuông để tính chiều cao cây từ một góc đo được, và đọc sin, cos, tan trên hình.", "Use tan α in a right triangle to find a tree's height from one measured angle, and read sine, cosine and tangent on a figure."⟩
  lead := ⟨"Bạn đứng cách gốc cây $20$ m và nhìn lên ngọn. Chỉ cần đo một góc, bạn có thể biết cây cao bao nhiêu mà không cần trèo. Đó là việc của các tỉ số lượng giác.", "You stand $20$ m from a tree and look up at its top. By measuring one angle, you can find how tall the tree is without climbing it. That is the job of trigonometric ratios."⟩
  concepts := ["ti-so-luong-giac"]
  core := [
    ⟨"Với góc nhọn $\\alpha$ trong tam giác vuông: $\\sin\\alpha$ là cạnh đối chia cạnh huyền, $\\cos\\alpha$ là cạnh kề chia cạnh huyền, $\\tan\\alpha$ là cạnh đối chia cạnh kề.", "For an acute angle $\\alpha$ in a right triangle: $\\sin\\alpha$ is the opposite side over the hypotenuse, $\\cos\\alpha$ the adjacent side over the hypotenuse, and $\\tan\\alpha$ the opposite side over the adjacent side."⟩,
    ⟨"Ba tỉ số chỉ phụ thuộc vào góc, không phụ thuộc vào kích thước tam giác, vì hai tam giác vuông có cùng góc nhọn thì đồng dạng.", "The three ratios depend only on the angle, not on the size of the triangle, because two right triangles with the same acute angle are similar."⟩,
    ⟨"Khi đứng cách gốc cây $20$ m, chiều cao phần cây trên tầm mắt là $h = 20\\tan\\alpha$.", "Standing $20$ m from the tree, the height of the part above eye level is $h = 20\\tan\\alpha$."⟩,
    ⟨"Vài giá trị nên nhớ: $\\tan 45^\\circ = 1$, $\\sin 30^\\circ = 0.5$, $\\tan 60^\\circ = \\sqrt{3} \\approx 1.7321$.", "Some values worth knowing: $\\tan 45^\\circ = 1$, $\\sin 30^\\circ = 0.5$, $\\tan 60^\\circ = \\sqrt{3} \\approx 1.7321$."⟩]
  sections := [
    { heading := ⟨"Ba tỉ số và một góc", "Three ratios and one angle"⟩, paras := [
      ⟨"Trong tam giác vuông, chọn một góc nhọn $\\alpha$. Cạnh đối là cạnh nằm đối diện với $\\alpha$, cạnh kề là cạnh bên cạnh $\\alpha$ không phải cạnh huyền, còn cạnh huyền là cạnh dài nhất. Gọi $a$ là cạnh đối, $b$ là cạnh kề và $c$ là cạnh huyền, ta có:",
       "In a right triangle, pick an acute angle $\\alpha$. The opposite side lies across from $\\alpha$, the adjacent side is the other leg next to $\\alpha$, and the hypotenuse is the longest side. Let $a$ be the opposite side, $b$ the adjacent side and $c$ the hypotenuse. Then:"⟩,
      ⟨"$\\sin\\alpha = \\dfrac{a}{c}, \\qquad \\cos\\alpha = \\dfrac{b}{c}, \\qquad \\tan\\alpha = \\dfrac{a}{b}$",
       "$\\sin\\alpha = \\dfrac{a}{c}, \\qquad \\cos\\alpha = \\dfrac{b}{c}, \\qquad \\tan\\alpha = \\dfrac{a}{b}$"⟩,
      ⟨"Mô hình giả định tam giác phẳng có một góc vuông. Vì cạnh đối và cạnh kề cùng đơn vị đo, các tỉ số không có đơn vị.",
       "The model assumes a flat triangle with one right angle. Because the opposite and adjacent sides share one unit, the ratios have no unit."⟩] },
    { heading := ⟨"Tính chiều cao của cây", "Finding a tree's height"⟩, paras := [
      ⟨"Đứng cách gốc cây $20$ m trên mặt đất phẳng, đo góc nâng $\\alpha$ từ tầm mắt tới ngọn. Gọi $h$ là chiều cao của ngọn so với tầm mắt (m). Ta có:",
       "Stand $20$ m from the foot of a tree on flat ground and measure the elevation angle $\\alpha$ from eye level up to the top. Let $h$ be the height of the top above eye level (m). Then:"⟩,
      ⟨"$h = 20\\tan\\alpha$", "$h = 20\\tan\\alpha$"⟩,
      ⟨"Mô hình bỏ qua chiều cao của mắt. Nếu mắt cao $1.6$ m thì chiều cao cả cây là $h + 1.6$ m. Ví dụ: với $\\alpha = 45^\\circ$, $h = 20 \\times 1 = 20$ m. Với $\\alpha = 30^\\circ$, $h = 20 \\times \\dfrac{1}{\\sqrt{3}} \\approx 11.55$ m.",
       "The model ignores eye height. If the eye is $1.6$ m above the ground, the whole tree is $h + 1.6$ m tall. Example: with $\\alpha = 45^\\circ$, $h = 20 \\times 1 = 20$ m. With $\\alpha = 30^\\circ$, $h = 20 \\times \\dfrac{1}{\\sqrt{3}} \\approx 11.55$ m."⟩] },
    { heading := ⟨"Góc tăng thì chiều cao không tăng đều", "Height does not grow evenly with the angle"⟩, paras := [
      ⟨"Bảng dưới đây cho ba góc. Từ $30^\\circ$ lên $60^\\circ$, góc chỉ gấp đôi, nhưng chiều cao gấp $3$ lần, vì $\\tan 60^\\circ / \\tan 30^\\circ = 3$. Không nên nhân góc với một số để suy ra chiều cao.",
       "The table gives three angles. Going from $30^\\circ$ to $60^\\circ$ doubles the angle, but the height grows $3$ times, because $\\tan 60^\\circ / \\tan 30^\\circ = 3$. Do not multiply the angle by a number to get the height."⟩],
      table := some {
        caption := ⟨"Chiều cao theo góc khi đứng cách gốc cây $20$ m", "Height by angle when standing $20$ m from the tree"⟩,
        header := [⟨"α (°)", "α (°)"⟩, ⟨"tan α", "tan α"⟩, ⟨"h = 20 tan α (m)", "h = 20 tan α (m)"⟩],
        rows := [
          [⟨"$30$", "$30$"⟩, ⟨"$\\dfrac{1}{\\sqrt{3}} \\approx 0.5774$", "$\\dfrac{1}{\\sqrt{3}} \\approx 0.5774$"⟩, ⟨"$11.55$", "$11.55$"⟩],
          [⟨"$45$", "$45$"⟩, ⟨"$1$", "$1$"⟩, ⟨"$20$", "$20$"⟩],
          [⟨"$60$", "$60$"⟩, ⟨"$\\sqrt{3} \\approx 1.7321$", "$\\sqrt{3} \\approx 1.7321$"⟩, ⟨"$34.64$", "$34.64$"⟩]] } },
    { heading := ⟨"Đường dốc và góc", "Slope and angle"⟩, paras := [
      ⟨"Đường dốc thường cho bằng tỉ số. Độ dốc $1 : 12$ nghĩa là cứ đi ngang $12$ đơn vị thì lên $1$ đơn vị. Góc dốc tương ứng là $\\arctan(1/12) \\approx 4.8^\\circ$, tìm bằng hàm tan ngược.",
       "A slope is often given as a ratio. A slope of $1 : 12$ means a rise of $1$ unit for every $12$ units across. The matching angle is $\\arctan(1/12) \\approx 4.8^\\circ$, found by going back from the ratio to the angle with the inverse tangent."⟩] }
  ]
  confusions := [
    ⟨"Góc gấp đôi không làm chiều cao gấp đôi: $30^\\circ$ cho khoảng $11.55$ m, $60^\\circ$ cho khoảng $34.64$ m, gấp $3$ lần chứ không phải $2$ lần.", "Doubling the angle does not double the height: $30^\\circ$ gives about $11.55$ m and $60^\\circ$ about $34.64$ m, three times as much, not twice."⟩,
    ⟨"$\\sin 60^\\circ$ không gấp đôi $\\sin 30^\\circ$: $\\sin 30^\\circ = 0.5$, còn $\\sin 60^\\circ = \\sqrt{3}/2 \\approx 0.866$, chỉ gấp khoảng $1.73$ lần.", "$\\sin 60^\\circ$ is not double $\\sin 30^\\circ$: $\\sin 30^\\circ = 0.5$, while $\\sin 60^\\circ = \\sqrt{3}/2 \\approx 0.866$, only about $1.73$ times as large."⟩,
    ⟨"Quên cộng chiều cao của mắt: $h$ chỉ là phần cây trên tầm mắt, nên chiều cao cả cây bằng $h$ cộng với chiều cao của mắt, ví dụ $1.6$ m.", "Forgetting to add eye height: $h$ is only the part above eye level, so the full height is $h$ plus the eye height, for example $1.6$ m."⟩]
  selfCheck := [
    { q := ⟨"Một người đứng cách gốc cây $20$ m và đo góc nâng $45^\\circ$ tới ngọn. Mắt cao $1.6$ m. Cây cao bao nhiêu mét?", "A person stands $20$ m from a tree and measures an elevation angle of $45^\\circ$ to the top. The eye is $1.6$ m above the ground. How tall is the tree, in metres?"⟩,
      a := ⟨"$h = 20\\tan 45^\\circ = 20 \\times 1 = 20$ m. Cây cao $20 + 1.6 = 21.6$ m.", "$h = 20\\tan 45^\\circ = 20 \\times 1 = 20$ m. The tree is $20 + 1.6 = 21.6$ m tall."⟩ },
    { q := ⟨"Tính $\\sin 30^\\circ$ và $\\sin 60^\\circ$, rồi cho biết $\\sin 60^\\circ$ có gấp đôi $\\sin 30^\\circ$ không.", "Compute $\\sin 30^\\circ$ and $\\sin 60^\\circ$, then say whether $\\sin 60^\\circ$ is double $\\sin 30^\\circ$."⟩,
      a := ⟨"$\\sin 30^\\circ = 0.5$ và $\\sin 60^\\circ = \\sqrt{3}/2 \\approx 0.8660$. Tỉ số là $1.732$, không phải $2$, nên không gấp đôi.", "$\\sin 30^\\circ = 0.5$ and $\\sin 60^\\circ = \\sqrt{3}/2 \\approx 0.8660$. The ratio is $1.732$, not $2$, so it is not double."⟩ },
    { q := ⟨"Nếu $\\cos\\alpha = 0.6$ với $\\alpha$ là góc nhọn, tìm $\\sin\\alpha$.", "If $\\cos\\alpha = 0.6$ for an acute angle $\\alpha$, find $\\sin\\alpha$."⟩,
      a := ⟨"Từ $\\sin^2\\alpha = 1 - \\cos^2\\alpha = 1 - 0.36 = 0.64$, nên $\\sin\\alpha = 0.8$.", "From $\\sin^2\\alpha = 1 - \\cos^2\\alpha = 1 - 0.36 = 0.64$, so $\\sin\\alpha = 0.8$."⟩ }]
  scene := {
    alt := ⟨"Cọc xanh là cây, tia nhìn cam từ mắt lên ngọn, đường trắng ngang tầm mắt, kèm đồ thị chiều cao theo góc nâng.", "A green post for the tree, an amber sight line from the eye to its top, a white eye-level line, and a graph of height against angle."⟩
    altLong := ⟨"Người quan sát hồng đứng cách gốc cây 20 m. Cọc xanh là chiều cao cây tính từ tầm mắt, tia cam là hướng nhìn lên ngọn, và cung cyan đánh dấu góc nâng. Đồ thị h theo góc α nằm bên cạnh.", "A pink observer stands 20 m from the tree. A green column is the height above eye level, an amber ray the line of sight to the top, and a cyan arc marks the elevation angle. A graph of h against the angle α sits beside them."⟩
    caption := ⟨"Kéo góc $\\alpha$ từ $0^\\circ$ đến $75^\\circ$ để thấy $h = 20\\tan\\alpha$ (m) thay đổi. Với $\\alpha = 45^\\circ$, $h = 20$ m. Mô hình giả định mặt đất phẳng và bỏ qua chiều cao của mắt, nên $h$ đo từ tầm mắt.", "Drag the angle $\\alpha$ from $0^\\circ$ to $75^\\circ$ to see $h = 20\\tan\\alpha$ (m) change. With $\\alpha = 45^\\circ$, $h = 20$ m. The model assumes flat ground and ignores eye height, so $h$ is measured from eye level."⟩
    labels := [⟨"first", ⟨"α (°)", "α (°)"⟩⟩, ⟨"result", ⟨"h (m)", "h (m)"⟩⟩]
    data := []
  }
}

end Knowledge.Data.TiSoLuongGiac
