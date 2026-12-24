import Knowledge.Basic
namespace Knowledge.Data.PhanTramVaTiLe
open Knowledge

private def toan (lop : Nat) : Source := { subject := .toan, lop }

def facts : List Fact := [
  { id := "pt-dinh-nghia", concept := "phan-tram",
    statement := ⟨"$p\\%$ của $A$ là $A\\cdot p/100$; phần trăm luôn có một gốc để so sánh.", "$p\\%$ of $A$ is $A\\cdot p/100$; a percentage always has a base to compare with."⟩,
    sources := [toan 6] },
  { id := "pt-giam-tang", concept := "phan-tram",
    statement := ⟨"Giảm $x\\%$ rồi tăng $x\\%$ nhân giá với $(1 - x/100)(1 + x/100) = 1 - (x/100)^2$; với $x = 20$ thì còn $96\\%$ giá gốc.", "A cut of $x\\%$ then a rise of $x\\%$ multiplies the price by $(1 - x/100)(1 + x/100) = 1 - (x/100)^2$; for $x = 20$ it is $96\\%$ of the original."⟩,
    quantity := some ⟨96, 0, "%"⟩, sources := [toan 6] },
  { id := "pt-hoan-lai", concept := "phan-tram",
    statement := ⟨"Sau khi giảm $20\\%$, phải tăng $25\\%$ mới về giá gốc vì $1/0.8 = 1.25$.", "After a $20\\%$ cut, a rise of $25\\%$ is needed to return to the original price, because $1/0.8 = 1.25$."⟩,
    quantity := some ⟨25, 0, "%"⟩, sources := [toan 6] },
  { id := "pt-diem-phan-tram", concept := "phan-tram",
    statement := ⟨"Từ $4\\%$ lên $6\\%$ là tăng $2$ điểm phần trăm, tức tăng $50\\%$ so với mức cũ.", "From $4\\%$ to $6\\%$ is a rise of $2$ percentage points, which is a $50\\%$ rise on the old level."⟩,
    quantity := some ⟨50, 0, "%"⟩, sources := [toan 6] }
]

def lesson : Option Lesson := some {
  slug := "phan-tram-va-ti-le"
  description := ⟨"Vì sao giảm 20 % rồi tăng 20 % không về giá cũ, và cách đọc phần trăm, tỉ lệ trong đời sống hằng ngày.", "Why a 20 % cut followed by a 20 % rise does not return to the old price, and how to read percentages and ratios in daily life."⟩
  lead := ⟨"Một cửa hàng giảm giá $20\\%$ hôm nay, rồi ngày mai tăng lại $20\\%$. Giá có về đúng chỗ cũ không? Nhiều người đoán là có, nhưng câu trả lời là không, và lý do nằm ở chỗ mỗi phần trăm được tính trên một gốc khác nhau.", "A shop cuts a price by $20\\%$ today and raises it by $20\\%$ tomorrow. Is the price back where it started? Many people guess yes, but it is not, because each percentage is taken from a different base."⟩
  concepts := ["phan-tram"]
  core := [
    ⟨"Phần trăm là một phần của một gốc: $p\\%$ của $A$ là $A\\cdot p/100$. Gốc quyết định kết quả, nên cùng một $p$ nhưng gốc khác thì kết quả khác.", "A percentage is a part of a base: $p\\%$ of $A$ is $A\\cdot p/100$. The base decides the result, so the same $p$ on a different base gives a different amount."⟩,
    ⟨"Giảm $x\\%$ rồi tăng $x\\%$ không đưa giá về chỗ cũ. Với giá gốc $100$, sau hai bước giá là $100 - x^2/100$; khi $x = 20$ thì còn $96$, tức $96\\%$ giá gốc.", "A cut of $x\\%$ followed by a rise of $x\\%$ does not restore the price. From a base of $100$, two steps leave $100 - x^2/100$; at $x = 20$ it is $96$, that is $96\\%$ of the original."⟩,
    ⟨"Muốn về giá cũ sau khi giảm $20\\%$ thì phải tăng $25\\%$, vì $1/0.8 = 1.25$. Tăng và giảm theo phần trăm không đối xứng.", "To get back to the old price after a $20\\%$ cut you must rise $25\\%$, because $1/0.8 = 1.25$. Rises and cuts in percent are not symmetric."⟩,
    ⟨"Tỉ lệ thuận giải được bằng quy tắc tam suất: đi từ một đơn vị rồi nhân lên. Ba kilôgam có giá $90$ nghìn đồng thì năm kilôgam có giá $150$ nghìn đồng.", "Proportion is solved by the rule of three: go through one unit, then multiply. If $3$ kg costs $90$ thousand VND, then $5$ kg costs $150$ thousand VND."⟩]
  sections := [
    { heading := ⟨"Phần trăm luôn có gốc", "A percentage always has a base"⟩, paras := [
      ⟨"Khi giá giảm $20\\%$, ta đang nói $20$ phần trăm của một giá gốc nào đó. Mười phần trăm của $200$ nghìn đồng là $20$ nghìn đồng, còn mười phần trăm của $1000$ nghìn đồng là $100$ nghìn đồng. Cùng một tỉ lệ $10\\%$ nhưng gốc khác thì số tiền khác. Công thức là $p\\%$ của $A$ bằng $\\dfrac{p}{100}A$.",
       "When a price falls by $20\\%$, we mean $20$ percent of some original price. $10\\%$ of $200$ thousand VND is $20$ thousand VND, while $10\\%$ of $1000$ thousand VND is $100$ thousand VND. The same $10\\%$ on a different base gives a different amount. The formula is $p\\%$ of $A$ equals $\\dfrac{p}{100}A$."⟩,
      ⟨"Hai đại lượng tỉ lệ thuận khi đại lượng này gấp lên bao nhiêu lần thì đại lượng kia cũng gấp lên bấy nhiêu lần. Nếu $3$ kg có giá $90$ nghìn đồng thì $1$ kg có giá $30$ nghìn đồng, nên $5$ kg có giá $5 \\times 30 = 150$ nghìn đồng. Đó là quy tắc tam suất.",
       "Two quantities are in direct proportion when multiplying one by some factor multiplies the other by the same factor. If $3$ kg costs $90$ thousand VND, then $1$ kg costs $30$ thousand VND, so $5$ kg costs $5 \\times 30 = 150$ thousand VND. This is the rule of three."⟩] },
    { heading := ⟨"Giảm rồi tăng: công thức và ví dụ", "A cut then a rise: the formula and an example"⟩, paras := [
      ⟨"Gọi $x$ là phần trăm giảm (%), với $0 \\le x \\le 100$, và $y$ là giá cuối tính bằng phần trăm giá gốc (%). Bước giảm nhân giá với $1 - x/100$, bước tăng sau đó nhân với $1 + x/100$. Mô hình giả định mỗi bước tính trên giá ngay trước đó và bỏ qua thuế, phí. Khi đó:",
       "Let $x$ be the percentage cut (%), with $0 \\le x \\le 100$, and $y$ the final price as a percentage of the original (%). The cut multiplies the price by $1 - x/100$, and the rise then multiplies it by $1 + x/100$. The model assumes each step is taken on the price just before it and ignores tax and fees. Then:"⟩,
      ⟨"$y = 100\\left(1 - \\dfrac{x}{100}\\right)\\left(1 + \\dfrac{x}{100}\\right) = 100 - \\dfrac{x^2}{100}$",
       "$y = 100\\left(1 - \\dfrac{x}{100}\\right)\\left(1 + \\dfrac{x}{100}\\right) = 100 - \\dfrac{x^2}{100}$"⟩,
      ⟨"Ví dụ: với $x = 20$, $y = 100 - 20^2/100 = 100 - 4 = 96$. Giá cuối là $96\\%$ giá gốc, tức mất $4\\%$ so với ban đầu.",
       "Example: with $x = 20$, $y = 100 - 20^2/100 = 100 - 4 = 96$. The final price is $96\\%$ of the original, a loss of $4\\%$ from the start."⟩] },
    { heading := ⟨"Hai bước giảm không cộng lại", "Two steps do not simply add"⟩, paras := [
      ⟨"Bảng dưới đây so sánh vài trường hợp. Mỗi lần, hệ số nhân của các bước được nhân với nhau, không cộng với nhau.",
       "The table compares a few cases. In each case the multipliers of the steps are multiplied together, not added."⟩],
      table := some {
        caption := ⟨"Vài trường hợp phần trăm nối tiếp", "Some cases of successive percentages"⟩,
        header := [⟨"Tình huống", "Case"⟩, ⟨"Phép tính", "Calculation"⟩, ⟨"Kết quả", "Result"⟩],
        rows := [
          [⟨"Giảm $20\\%$ rồi tăng $20\\%$", "Cut $20\\%$ then rise $20\\%$"⟩, ⟨"$0.8 \\times 1.2$", "$0.8 \\times 1.2$"⟩, ⟨"$96\\%$ giá gốc", "$96\\%$ of original"⟩],
          [⟨"Giảm $20\\%$ rồi tăng $25\\%$", "Cut $20\\%$ then rise $25\\%$"⟩, ⟨"$0.8 \\times 1.25$", "$0.8 \\times 1.25$"⟩, ⟨"$100\\%$ giá gốc", "$100\\%$ of original"⟩],
          [⟨"Giảm $30\\%$ rồi giảm $20\\%$", "Cut $30\\%$ then cut $20\\%$"⟩, ⟨"$0.7 \\times 0.8$", "$0.7 \\times 0.8$"⟩, ⟨"$56\\%$ giá gốc, tức giảm $44\\%$", "$56\\%$ of original, a total cut of $44\\%$"⟩]] } },
    { heading := ⟨"Điểm phần trăm và phần trăm", "Percentage points and percent"⟩, paras := [
      ⟨"Khi lãi suất đi từ $4\\%$ lên $6\\%$, hiệu là $2$ điểm phần trăm. So với mức cũ, con số đó là $\\dfrac{6 - 4}{4} = 0.5$, tức $50\\%$. Hai cách nói đều đúng, chỉ khác gốc so sánh.",
       "When an interest rate moves from $4\\%$ to $6\\%$, the difference is $2$ percentage points. Compared with the old level, the change is $\\dfrac{6 - 4}{4} = 0.5$, that is $50\\%$. Both statements are correct; they differ in the base of comparison."⟩] }
  ]
  confusions := [
    ⟨"Giảm rồi tăng cùng một số phần trăm không về giá cũ: $20\\%$ rồi $20\\%$ còn $96\\%$ giá gốc, không phải $100\\%$.", "A cut and a rise of the same percentage do not return to the old price: $20\\%$ then $20\\%$ leaves $96\\%$ of the original, not $100\\%$."⟩,
    ⟨"Hai lần giảm không cộng lại: giảm $30\\%$ rồi giảm $20\\%$ là giảm $44\\%$, không phải $50\\%$, vì lần sau tính trên giá đã giảm.", "Two cuts do not add: a $30\\%$ cut then a $20\\%$ cut is a $44\\%$ cut, not $50\\%$, because the second cut applies to the already lower price."⟩,
    ⟨"Điểm phần trăm và phần trăm là hai thứ khác nhau: từ $4\\%$ lên $6\\%$ là tăng $2$ điểm phần trăm, nhưng là tăng $50\\%$ so với mức cũ.", "Percentage points and percent are different: a move from $4\\%$ to $6\\%$ is a rise of $2$ percentage points, but a $50\\%$ rise on the old level."⟩]
  selfCheck := [
    { q := ⟨"Một món đồ giá $250$ nghìn đồng được giảm $20\\%$, sau đó tăng lại $20\\%$ trên giá vừa giảm. Giá cuối là bao nhiêu nghìn đồng?", "An item priced at $250$ thousand VND is cut by $20\\%$, then raised by $20\\%$ on the lower price. What is the final price in thousand VND?"⟩,
      a := ⟨"Sau khi giảm: $250 \\times 0.8 = 200$. Sau khi tăng: $200 \\times 1.2 = 240$ nghìn đồng, tức $240/250 = 96\\%$ giá gốc, không về $250$.", "After the cut: $250 \\times 0.8 = 200$. After the rise: $200 \\times 1.2 = 240$ thousand VND, that is $240/250 = 96\\%$ of the original, not back to $250$."⟩ },
    { q := ⟨"Giá một món đồ giảm $30\\%$ rồi giảm tiếp $20\\%$. Tổng cộng giá giảm bao nhiêu phần trăm so với giá gốc?", "The price of an item falls by $30\\%$ and then by a further $20\\%$. By what percentage in total does it fall from the original?"⟩,
      a := ⟨"Giá còn lại $0.7 \\times 0.8 = 0.56$ giá gốc, nên giảm $44\\%$, không phải $50\\%$.", "The remaining price is $0.7 \\times 0.8 = 0.56$ of the original, so it falls by $44\\%$, not $50\\%$."⟩ },
    { q := ⟨"Ba kilôgam táo giá $90$ nghìn đồng. Năm kilôgam cùng loại giá bao nhiêu nghìn đồng?", "Three kilograms of apples cost $90$ thousand VND. How much do five kilograms of the same apples cost, in thousand VND?"⟩,
      a := ⟨"Giá $1$ kg là $90/3 = 30$ nghìn đồng, nên $5$ kg giá $5 \\times 30 = 150$ nghìn đồng.", "The price of $1$ kg is $90/3 = 30$ thousand VND, so $5$ kg costs $5 \\times 30 = 150$ thousand VND."⟩ }]
  scene := {
    alt := ⟨"Ba cột 3D: cột trắng là giá gốc, cột hồng là giá sau khi giảm, cột cam là giá sau khi tăng lại; cột cam vẫn thấp hơn cột trắng.", "Three 3D columns: white is the original price, pink the price after the cut, amber the price after the rise; amber stays below white."⟩
    altLong := ⟨"Ba cột 3D: cột trắng là giá gốc, cột hồng là giá sau khi giảm x %, cột cam là giá sau khi tăng lại cùng số phần trăm. Đồ thị giá cuối theo x nằm bên cạnh và đi xuống khi x tăng.", "Three 3D columns: white is the original price, pink the price after a cut of x %, amber the price after raising it by the same percentage. A graph of the final price against x sits beside them and falls as x rises."⟩
    caption := ⟨"Kéo $x$ từ $0$ đến $100\\%$ để xem giá cuối $y = 100 - x^2/100$, tính bằng phần trăm giá gốc. Ví dụ: $x = 20$ cho $y = 96\\%$. Mô hình giả định hai bước đều tính trên giá ngay trước đó và bỏ qua thuế, phí.", "Drag $x$ from $0$ to $100\\%$ to see the final price $y = 100 - x^2/100$, in percent of the original. Example: $x = 20$ gives $y = 96\\%$. The model assumes both steps are taken on the price just before them and ignores tax and fees."⟩
    labels := [⟨"first", ⟨"x (%)", "x (%)"⟩⟩, ⟨"result", ⟨"Giá cuối (% giá gốc)", "Final price (% of original)"⟩⟩]
    data := []
  }
}

end Knowledge.Data.PhanTramVaTiLe
