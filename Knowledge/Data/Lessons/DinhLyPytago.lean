import Knowledge.Basic
namespace Knowledge.Data.DinhLyPytago
open Knowledge

private def toan (lop : Nat) : Source := { subject := .toan, lop }

def facts : List Fact := [
  { id := "pyt-dinh-ly", concept := "dinh-ly-pytago",
    statement := ⟨"Trong tam giác vuông, bình phương cạnh huyền bằng tổng bình phương hai cạnh góc vuông: $c^2 = a^2 + b^2$.", "In a right triangle, the square of the hypotenuse equals the sum of the squares of the two legs: $c^2 = a^2 + b^2$."⟩,
    sources := [toan 7] },
  { id := "pyt-dao", concept := "dinh-ly-pytago",
    statement := ⟨"Định lý đảo: nếu ba cạnh thỏa $c^2 = a^2 + b^2$ thì tam giác đó vuông.", "Converse: if three sides satisfy $c^2 = a^2 + b^2$, the triangle is right-angled."⟩,
    sources := [toan 7] },
  { id := "pyt-345", concept := "dinh-ly-pytago",
    statement := ⟨"Bộ ba $3$, $4$, $5$ thỏa $9 + 16 = 25$.", "The triple $3$, $4$, $5$ satisfies $9 + 16 = 25$."⟩,
    quantity := some ⟨5, 0, ""⟩, sources := [toan 7] },
  { id := "pyt-can-2", concept := "dinh-ly-pytago",
    statement := ⟨"Đường chéo hình vuông cạnh $1$ dài $\\sqrt{2} \\approx 1.4142$, là số vô tỉ.", "The diagonal of a unit square is $\\sqrt{2} \\approx 1.4142$, an irrational number."⟩,
    quantity := some ⟨14142, -4, ""⟩, sources := [toan 7] }
]

def lesson : Option Lesson := some {
  slug := "dinh-ly-pytago"
  description := ⟨"Tính cạnh huyền của tam giác vuông bằng c² = a² + b², và vì sao bộ ba 3, 4, 5 giúp kiểm tra góc vuông.", "Find the hypotenuse with c² = a² + b², and see why the 3, 4, 5 triple checks a right angle."⟩
  lead := ⟨"Thợ xây muốn biết một góc tường có thật sự vuông hay không. Họ đo ba đoạn $3$ m, $4$ m và $5$ m, rồi kiểm tra bằng một quy tắc rất cũ. Vì sao ba con số đó lại đủ để kết luận?", "A builder wants to know whether a wall corner is truly square. They measure $3$ m, $4$ m and $5$ m and check with a very old rule. Why are those three numbers enough to decide?"⟩
  concepts := ["dinh-ly-pytago"]
  core := [
    ⟨"Trong tam giác vuông, bình phương cạnh huyền bằng tổng bình phương hai cạnh góc vuông: $c^2 = a^2 + b^2$.", "In a right triangle, the square of the hypotenuse equals the sum of the squares of the two legs: $c^2 = a^2 + b^2$."⟩,
    ⟨"Định lý đảo cũng đúng: nếu ba cạnh thỏa $c^2 = a^2 + b^2$ thì góc đối diện cạnh $c$ là góc vuông. Nhờ vậy ba số đo đủ để kiểm tra một góc.", "The converse also holds: if three sides satisfy $c^2 = a^2 + b^2$, the angle opposite $c$ is a right angle. So three measurements are enough to test a corner."⟩,
    ⟨"Bộ ba $3$, $4$, $5$ thỏa $3^2 + 4^2 = 5^2$, nên góc giữa hai cạnh $3$ và $4$ là góc vuông.", "The triple $3$, $4$, $5$ satisfies $3^2 + 4^2 = 5^2$, so the angle between the sides $3$ and $4$ is a right angle."⟩,
    ⟨"Cạnh huyền luôn là cạnh dài nhất, đối diện góc vuông. Không cạnh nào được chọn làm $c$ tùy ý.", "The hypotenuse is always the longest side, opposite the right angle. The letter $c$ cannot be assigned to any side at will."⟩]
  sections := [
    { heading := ⟨"Từ hình vuông đến cạnh huyền", "From the square to the hypotenuse"⟩, paras := [
      ⟨"Vẽ một hình vuông có cạnh $a + b$ và đặt bốn tam giác vuông bằng nhau vào bốn góc. Phần còn lại ở giữa là một hình vuông cạnh $c$. Tính diện tích theo hai cách, ta có $(a + b)^2 = 4 \\cdot \\dfrac{ab}{2} + c^2$, tức $a^2 + 2ab + b^2 = 2ab + c^2$. Suy ra $c^2 = a^2 + b^2$.",
       "Draw a square of side $a + b$ and place four equal right triangles in its corners. The part left in the middle is a square of side $c$. Computing the area in two ways gives $(a + b)^2 = 4 \\cdot \\dfrac{ab}{2} + c^2$, that is $a^2 + 2ab + b^2 = 2ab + c^2$. Hence $c^2 = a^2 + b^2$."⟩,
      ⟨"Ở đây $a$ và $b$ là hai cạnh góc vuông, $c$ là cạnh huyền, và ba cạnh đo cùng một đơn vị. Mô hình giả định tam giác có một góc vuông, còn cạnh có thể là bất kỳ độ dài dương nào.",
       "Here $a$ and $b$ are the two legs, $c$ is the hypotenuse, and all three are measured in the same unit. The model assumes a triangle with one right angle, and the sides can be any positive lengths."⟩] },
    { heading := ⟨"Tính một cạnh khi biết hai cạnh", "Finding one side from two"⟩, paras := [
      ⟨"Trong mô hình của bài này, một cạnh góc vuông cố định bằng $b = 4$, còn cạnh kia là $a$. Cạnh huyền là:",
       "In this lesson's model, one leg is fixed at $b = 4$ and the other leg is $a$. The hypotenuse is:"⟩,
      ⟨"$c = \\sqrt{a^2 + 16}$", "$c = \\sqrt{a^2 + 16}$"⟩,
      ⟨"Ví dụ: với $a = 3$, $c = \\sqrt{9 + 16} = \\sqrt{25} = 5$. Đó chính là bộ ba $3$, $4$, $5$.",
       "Example: with $a = 3$, $c = \\sqrt{9 + 16} = \\sqrt{25} = 5$. That is exactly the triple $3$, $4$, $5$."⟩],
      table := some {
        caption := ⟨"Cạnh huyền khi cạnh đáy thay đổi", "Hypotenuse as the base changes"⟩,
        header := [⟨"a", "a"⟩, ⟨"c = √(a² + 16)", "c = √(a² + 16)"⟩],
        rows := [
          [⟨"$3$", "$3$"⟩, ⟨"$5$", "$5$"⟩],
          [⟨"$6$", "$6$"⟩, ⟨"$\\sqrt{52} \\approx 7.2111$", "$\\sqrt{52} \\approx 7.2111$"⟩],
          [⟨"$8$", "$8$"⟩, ⟨"$\\sqrt{80} \\approx 8.9443$", "$\\sqrt{80} \\approx 8.9443$"⟩]] } },
    { heading := ⟨"Kiểm tra góc vuông ngoài công trình", "Checking a corner on site"⟩, paras := [
      ⟨"Thợ xây đánh dấu từ góc tường một đoạn $3$ m trên cạnh này và $4$ m trên cạnh kia. Nếu đường chéo nối hai điểm đánh dấu đo đúng $5$ m, góc đó vuông. Nếu đo lệch, góc chưa vuông và cần chỉnh lại.",
       "A builder marks $3$ m along one wall from the corner and $4$ m along the other. If the diagonal between the two marks measures exactly $5$ m, the corner is square. If it is off, the corner is not square and needs adjusting."⟩] },
    { heading := ⟨"Đường chéo và đường đi tắt", "Diagonals and shortcuts"⟩, paras := [
      ⟨"Hình vuông cạnh $1$ có đường chéo $\\sqrt{2} \\approx 1.4142$. Đây là số vô tỉ, không viết được thành phân số của hai số nguyên. Đi tắt qua công viên là đi theo đường thẳng, nên ngắn hơn đi theo hai cạnh của lối đi, và độ dài đường thẳng đó cũng tính bằng định lý này.",
       "A unit square has a diagonal of $\\sqrt{2} \\approx 1.4142$. This is an irrational number and cannot be written as a ratio of two whole numbers. Cutting across a park follows a straight line, so it is shorter than walking the two sides of the path, and that straight distance is also given by this theorem."⟩] }
  ]
  confusions := [
    ⟨"$c = a + b$ là sai: với $3$ và $4$ thì $c = 5$, còn $a + b = 7$. Cạnh huyền luôn ngắn hơn tổng hai cạnh góc vuông.", "$c = a + b$ is wrong: with $3$ and $4$, $c = 5$, while $a + b = 7$. The hypotenuse is always shorter than the sum of the two legs."⟩,
    ⟨"Định lý chỉ dùng cho tam giác vuông. Với tam giác thường, $a^2 + b^2 = c^2$ nói chung không đúng.", "The theorem applies only to right triangles. For an ordinary triangle, $a^2 + b^2 = c^2$ is generally false."⟩,
    ⟨"Không phải cạnh nào cũng có thể là $c$: cạnh huyền dài nhất, nên không tồn tại tam giác vuông có $a = 3$ mà $c = 2$.", "Not every side can be $c$: the hypotenuse is the longest, so there is no right triangle with $a = 3$ and $c = 2$."⟩]
  selfCheck := [
    { q := ⟨"Một tam giác vuông có hai cạnh góc vuông $6$ cm và $8$ cm. Cạnh huyền dài bao nhiêu xăng-ti-mét?", "A right triangle has legs $6$ cm and $8$ cm. How long is the hypotenuse, in centimetres?"⟩,
      a := ⟨"$c^2 = 36 + 64 = 100$, nên $c = 10$ cm.", "$c^2 = 36 + 64 = 100$, so $c = 10$ cm."⟩ },
    { q := ⟨"Một tam giác có ba cạnh $5$, $6$, $7$. Đó có phải tam giác vuông không?", "A triangle has sides $5$, $6$, $7$. Is it a right triangle?"⟩,
      a := ⟨"Cạnh dài nhất là $7$, còn $5^2 + 6^2 = 25 + 36 = 61$, khác $7^2 = 49$. Vì vậy không phải tam giác vuông.", "The longest side is $7$, and $5^2 + 6^2 = 25 + 36 = 61$, which differs from $7^2 = 49$. So it is not a right triangle."⟩ },
    { q := ⟨"Hình vuông cạnh $1$ có đường chéo bằng bao nhiêu, làm tròn đến bốn chữ số thập phân?", "What is the diagonal of a unit square, rounded to four decimal places?"⟩,
      a := ⟨"$\\sqrt{1^2 + 1^2} = \\sqrt{2} \\approx 1.4142$.", "$\\sqrt{1^2 + 1^2} = \\sqrt{2} \\approx 1.4142$."⟩ }]
  scene := {
    alt := ⟨"Tam giác vuông 3D có cạnh đứng cố định bằng 4, cạnh đáy hồng là a, cạnh huyền cam là c, kèm đồ thị c theo a.", "A 3D right triangle with a fixed upright leg of 4, a pink base a and an amber hypotenuse c, beside a graph of c against a."⟩
    altLong := ⟨"Tam giác vuông có cạnh đứng cố định bằng 4 đơn vị, cạnh đáy hồng là a và cạnh huyền cam là c, cả hai đổi khi a thay đổi. Đồ thị bên cạnh cho thấy c tăng khi a tăng.", "A right triangle with a fixed upright leg of 4 units, a pink base a and an amber hypotenuse c, which change as a changes. A graph beside it shows c rising as a rises."⟩
    caption := ⟨"Kéo $a$ từ $0$ đến $8$ để thấy cạnh huyền $c = \\sqrt{a^2 + 16}$ thay đổi. Với $a = 3$, $c = 5$. Hình là minh họa, còn mô hình giữ góc vuông cố định giữa hai cạnh góc vuông.", "Drag $a$ from $0$ to $8$ to see the hypotenuse $c = \\sqrt{a^2 + 16}$ change. With $a = 3$, $c = 5$. The figure is an illustration, and the model keeps the right angle between the two legs."⟩
    labels := [⟨"first", ⟨"a", "a"⟩⟩, ⟨"result", ⟨"c", "c"⟩⟩]
    data := []
  }
}

end Knowledge.Data.DinhLyPytago
