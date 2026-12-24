import Knowledge.Basic
namespace Knowledge.Data.HamSoBacNhatVaDoThi
open Knowledge

private def toan (lop : Nat) : Source := { subject := .toan, lop }

def facts : List Fact := [
  { id := "hb-dinh-nghia", concept := "ham-so-bac-nhat",
    statement := ⟨"Hàm số bậc nhất có dạng $y = ax + b$ với $a \\ne 0$; đồ thị của nó là một đường thẳng.", "A linear function has the form $y = ax + b$ with $a \\ne 0$; its graph is a straight line."⟩,
    sources := [toan 9] },
  { id := "hb-he-so-goc", concept := "ham-so-bac-nhat",
    statement := ⟨"Hệ số góc $a$ cho biết $y$ đổi bao nhiêu khi $x$ tăng $1$; $a = (y_2 - y_1)/(x_2 - x_1)$.", "The slope $a$ tells how much $y$ changes when $x$ increases by $1$; $a = (y_2 - y_1)/(x_2 - x_1)$."⟩,
    sources := [toan 9] },
  { id := "hb-ti-le-thuan", concept := "ham-so-bac-nhat",
    statement := ⟨"Khi $b = 0$, $y = ax$: $y$ tỉ lệ thuận với $x$ và đường thẳng đi qua gốc tọa độ.", "When $b = 0$, $y = ax$: $y$ is proportional to $x$ and the line passes through the origin."⟩,
    sources := [toan 7] },
  { id := "hb-cuoc-10km", concept := "ham-so-bac-nhat",
    statement := ⟨"Với $y = 12 + 15x$ (nghìn đồng), $10$ km là $162$ nghìn đồng.", "With $y = 12 + 15x$ (thousand VND), $10$ km costs $162$ thousand VND."⟩,
    quantity := some ⟨162, 3, "đ"⟩, sources := [toan 9] }
]

def lesson : Option Lesson := some {
  slug := "ham-so-bac-nhat-va-do-thi"
  description := ⟨"Đọc y = ax + b như một đường thẳng: b là phần cố định, a là phần thay đổi khi x tăng 1, và đồ thị cho thấy cả hai.", "Read y = ax + b as a straight line: b is the fixed part, a the change when x grows by 1, and the graph shows both at once."⟩
  lead := ⟨"Bạn bắt một chiếc taxi. Đồng hồ hiện mức mở cửa rồi tăng dần theo từng kilômét. Nếu biết hai con số đó, bạn đoán được giá cho bất kỳ quãng đường nào mà không cần hỏi lại.", "You get into a taxi. The meter starts with a base fare and climbs with every kilometre. If you know those two numbers, you can predict the fare for any distance without asking again."⟩
  concepts := ["ham-so-bac-nhat"]
  core := [
    ⟨"Hàm số bậc nhất có dạng $y = ax + b$ với $a \\ne 0$, và đồ thị là một đường thẳng. Mỗi giá trị $x$ cho đúng một giá trị $y$.", "A linear function has the form $y = ax + b$ with $a \\ne 0$, and its graph is a straight line. Each value of $x$ gives exactly one value of $y$."⟩,
    ⟨"Hệ số $b$ là giá trị của $y$ khi $x = 0$, tức phần cố định. Hệ số $a$ là độ dốc: khi $x$ tăng $1$ thì $y$ tăng $a$.", "The coefficient $b$ is the value of $y$ when $x = 0$, the fixed part. The coefficient $a$ is the slope: when $x$ rises by $1$, $y$ rises by $a$."⟩,
    ⟨"Hai đường thẳng cắt nhau tại điểm mà cả hai công thức cho cùng một $y$. Đó là câu trả lời cho câu hỏi hãng nào rẻ hơn ở quãng đường nào.", "Two lines cross where both formulas give the same $y$. That answers the question of which company is cheaper at which distance."⟩,
    ⟨"Khi $b = 0$, $y = ax$ là trường hợp tỉ lệ thuận, đường thẳng đi qua gốc tọa độ.", "When $b = 0$, $y = ax$ is the proportional case, and the line passes through the origin."⟩]
  sections := [
    { heading := ⟨"Công thức và đồ thị", "The formula and its graph"⟩, paras := [
      ⟨"Giả sử cước taxi minh họa có mức mở cửa $12$ nghìn đồng và mỗi kilômét thêm $15$ nghìn đồng. Gọi $x$ là số kilômét (km) và $y$ là số tiền (nghìn đồng). Ta có công thức:",
       "Suppose an illustrative taxi fare has a base charge of $12$ thousand VND and adds $15$ thousand VND per kilometre. Let $x$ be the distance in kilometres (km) and $y$ the fare in thousand VND. The formula is:"⟩,
      ⟨"$y = 12 + 15x$", "$y = 12 + 15x$"⟩,
      ⟨"Mô hình giả định giá chỉ theo đúng công thức này, không có phụ phí và không tính thời gian chờ. Số liệu chỉ để minh họa, không phải biểu giá thật. Đồ thị là đường thẳng đi qua điểm $(0, 12)$ với độ dốc $15$.",
       "The model assumes the price follows only this rule, with no surcharges and no waiting time. The numbers only illustrate the idea and are not a real tariff. The graph is a straight line through $(0, 12)$ with slope $15$."⟩,
      ⟨"Ví dụ: với $x = 10$ km, $y = 12 + 15 \\times 10 = 12 + 150 = 162$ nghìn đồng, tức $162\\,000$ đồng.",
       "Example: with $x = 10$ km, $y = 12 + 15 \\times 10 = 12 + 150 = 162$ thousand VND, that is $162\\,000$ VND."⟩] },
    { heading := ⟨"Hệ số góc là tốc độ thay đổi", "The slope is the rate of change"⟩, paras := [
      ⟨"Hệ số góc $a = 15$ cho biết mỗi kilômét thêm làm tiền tăng $15$ nghìn đồng. Với hai điểm bất kỳ trên đường thẳng, $a = (y_2 - y_1)/(x_2 - x_1)$. Khi $x$ đi từ $10$ km đến $20$ km, $y$ đi từ $162$ lên $312$, nên $a = (312 - 162)/(20 - 10) = 150/10 = 15$.",
       "The slope $a = 15$ says each extra kilometre adds $15$ thousand VND. For any two points on the line, $a = (y_2 - y_1)/(x_2 - x_1)$. When $x$ goes from $10$ km to $20$ km, $y$ goes from $162$ up to $312$, so $a = (312 - 162)/(20 - 10) = 150/10 = 15$."⟩] },
    { heading := ⟨"Hai đường thẳng gặp nhau khi nào", "When two lines meet"⟩, paras := [
      ⟨"Hãng B là một hãng minh họa khác, không mở cửa nhưng tính $18$ nghìn đồng mỗi km, tức $y = 18x$. Hai công thức bằng nhau khi $12 + 15x = 18x$, suy ra $3x = 12$ và $x = 4$ km. Tại $4$ km, cả hai đều $72$ nghìn đồng. Quãng đường ngắn hơn $4$ km thì hãng B rẻ hơn, dài hơn thì hãng A rẻ hơn.",
       "Company B is another illustrative operator. It has no base fare but charges $18$ thousand VND per km, so $y = 18x$. The two formulas are equal when $12 + 15x = 18x$, so $3x = 12$ and $x = 4$ km. At $4$ km both cost $72$ thousand VND. For shorter trips company B is cheaper, and for longer trips company A is cheaper."⟩],
      table := some {
        caption := ⟨"So sánh hai hãng theo quãng đường", "Comparing two companies by distance"⟩,
        header := [⟨"x (km)", "x (km)"⟩, ⟨"Hãng A: $12 + 15x$ (nghìn đồng)", "Company A: $12 + 15x$ (thousand VND)"⟩, ⟨"Hãng B: $18x$ (nghìn đồng)", "Company B: $18x$ (thousand VND)"⟩],
        rows := [
          [⟨"$2$", "$2$"⟩, ⟨"$42$", "$42$"⟩, ⟨"$36$", "$36$"⟩],
          [⟨"$4$", "$4$"⟩, ⟨"$72$", "$72$"⟩, ⟨"$72$", "$72$"⟩],
          [⟨"$10$", "$10$"⟩, ⟨"$162$", "$162$"⟩, ⟨"$180$", "$180$"⟩]] } },
    { heading := ⟨"Khi hệ số góc âm", "When the slope is negative"⟩, paras := [
      ⟨"Nếu $a < 0$, đường thẳng đi xuống: $y$ giảm khi $x$ tăng. Một ví dụ quen thuộc là pin điện thoại cạn dần theo thời gian. Công thức vẫn là $y = ax + b$, chỉ có dấu của $a$ đổi.",
       "If $a < 0$, the line goes downward: $y$ falls as $x$ grows. A familiar example is a phone battery that drains over time. The formula is still $y = ax + b$; only the sign of $a$ changes."⟩] }
  ]
  confusions := [
    ⟨"Cứ tăng đều không có nghĩa là tỉ lệ thuận: giá taxi $y = 12 + 15x$ không tỉ lệ thuận, vì có phần mở cửa $12$. Với $20$ km, giá là $312$ nghìn đồng, không phải gấp đôi $162$.", "Steady growth does not mean proportional: the fare $y = 12 + 15x$ is not proportional, because of the $12$ base. At $20$ km the fare is $312$ thousand VND, not double $162$."⟩,
    ⟨"Đường dốc hơn không phải lúc nào cũng nằm trên: đường dốc hơn chỉ vượt lên sau điểm giao nhau. Hãng B dốc hơn nhưng chỉ rẻ hơn khi đi dưới $4$ km.", "A steeper line is not always higher: it only overtakes after the crossing point. Company B is steeper, but it is cheaper only for trips under $4$ km."⟩,
    ⟨"$b$ không phải là giá của $1$ km đầu: $b$ là giá khi $x = 0$. Đi $1$ km thì tổng là $27$ nghìn đồng, trong đó $12$ là mở cửa và $15$ là phần của quãng đường.", "$b$ is not the price of the first kilometre: $b$ is the price at $x = 0$. A $1$ km trip totals $27$ thousand VND, of which $12$ is the base and $15$ is the distance charge."⟩]
  selfCheck := [
    { q := ⟨"Với $y = 12 + 15x$, đi $7$ km thì trả bao nhiêu nghìn đồng?", "With $y = 12 + 15x$, how many thousand VND does a $7$ km trip cost?"⟩,
      a := ⟨"$y = 12 + 15 \\times 7 = 12 + 105 = 117$ nghìn đồng.", "$y = 12 + 15 \\times 7 = 12 + 105 = 117$ thousand VND."⟩ },
    { q := ⟨"Hai điểm $(2, 42)$ và $(6, 102)$ cùng thuộc một đường thẳng $y = ax + b$. Tìm hệ số góc $a$.", "The points $(2, 42)$ and $(6, 102)$ lie on one line $y = ax + b$. Find the slope $a$."⟩,
      a := ⟨"$a = (102 - 42)/(6 - 2) = 60/4 = 15$. Kiểm tra: $12 + 15 \\times 6 = 102$.", "$a = (102 - 42)/(6 - 2) = 60/4 = 15$. Check: $12 + 15 \\times 6 = 102$."⟩ },
    { q := ⟨"Hãng B tính $18$ nghìn đồng mỗi km và không mở cửa. Với quãng đường nào thì giá của hãng B và hãng A bằng nhau?", "Company B charges $18$ thousand VND per km with no base fare. At what distance are the fares of company B and company A equal?"⟩,
      a := ⟨"Giải $12 + 15x = 18x$ được $x = 4$ km. Khi đó cả hai đều $72$ nghìn đồng.", "Solving $12 + 15x = 18x$ gives $x = 4$ km. At that distance both cost $72$ thousand VND."⟩ }]
  scene := {
    alt := ⟨"Khối trắng là mức mở cửa, khối cam là tiền theo quãng đường, và đường xanh là đồ thị cước theo kilômét.", "White block is the base fare, the amber stack the cost of distance, and the cyan line the fare graph against kilometres."⟩
    altLong := ⟨"Cột trắng là mức mở cửa cố định, chồng cam là tiền theo quãng đường đã chạy, và đường xanh là đồ thị y theo x. Kéo x để thấy cột cam cao lên khi đi xa hơn.", "A white column is the fixed base fare, an amber stack is the cost of the distance driven, and a cyan line is the graph of y against x. Drag x to see the amber stack grow with distance."⟩
    caption := ⟨"Kéo quãng đường $x$ từ $0$ đến $20$ km để thấy $y = 12 + 15x$ (nghìn đồng) thay đổi. Tại $x = 10$ km, $y = 162$ nghìn đồng. Giá là minh họa, không phải biểu giá thật, và chỉ gồm một mức mở cửa cùng một mức giá theo km.", "Drag the distance $x$ from $0$ to $20$ km to see $y = 12 + 15x$ (thousand VND) change. At $x = 10$ km, $y = 162$ thousand VND. The fare is illustrative, not a real tariff, and has only one base charge and one rate per km."⟩
    labels := [⟨"first", ⟨"x (km)", "x (km)"⟩⟩, ⟨"result", ⟨"y (nghìn đồng)", "y (thousand VND)"⟩⟩]
    data := []
  }
}

end Knowledge.Data.HamSoBacNhatVaDoThi
