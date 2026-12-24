import Knowledge.Basic
namespace Knowledge.Data.LuyThuaLogaritLaiKep
open Knowledge

private def toan (lop : Nat) : Source := { subject := .toan, lop }

def facts : List Fact := [
  { id := "lk-cong-thuc", concept := "lai-kep",
    statement := ⟨"Lãi kép: sau $n$ kì, số tiền là $A = P(1 + r)^n$.", "Compound interest: after $n$ periods the amount is $A = P(1 + r)^n$."⟩,
    sources := [toan 12] },
  { id := "lk-12-nam", concept := "lai-kep",
    statement := ⟨"$100$ triệu đồng lãi $6\\%$ mỗi năm, sau $12$ năm thành khoảng $201.22$ triệu đồng.", "$100$ million VND at $6\\%$ interest a year becomes about $201.22$ million VND after $12$ years."⟩,
    quantity := some ⟨20122, 4, "đ"⟩, sources := [toan 12] },
  { id := "lk-logarit", concept := "lai-kep",
    statement := ⟨"Logarit trả lời câu hỏi cần mũ bao nhiêu: nếu $a^x = b$ thì $x = \\log_a b$.", "A logarithm answers the question which exponent is needed: if $a^x = b$ then $x = \\log_a b$."⟩,
    sources := [toan 12] },
  { id := "lk-gap-doi", concept := "lai-kep",
    statement := ⟨"Thời gian gấp đôi ở $6\\%$ mỗi năm là $\\ln 2/\\ln 1.06 \\approx 11.9$ năm.", "The doubling time at $6\\%$ a year is $\\ln 2/\\ln 1.06 \\approx 11.9$ years."⟩,
    quantity := some ⟨119, -1, "y"⟩, sources := [toan 12] }
]

def lesson : Option Lesson := some {
  slug := "luy-thua-logarit-lai-kep"
  description := ⟨"Hiểu lãi kép A = P(1 + r)ⁿ, logarit là phép tìm số mũ, và vì sao lãi 6 % mỗi năm nhân đôi tiền sau khoảng 12 năm.", "Understand compound interest A = P(1 + r)ⁿ, what a logarithm asks, and why 6 % a year roughly doubles money in about 12 years."⟩
  lead := ⟨"Gửi $100$ triệu đồng vào một khoản có lãi $6\\%$ mỗi năm. Sau mười hai năm, bạn có thể nghĩ tiền chỉ tăng thêm $72\\%$, nhưng số dư thực tế lớn hơn. Vì sao? Vì tiền lãi của mỗi năm cũng bắt đầu sinh lãi.", "Put $100$ million VND into an account that pays $6\\%$ a year. After twelve years you might expect the money to grow by only $72\\%$, yet the real balance is higher. Why? Because each year's interest also starts earning interest."⟩
  concepts := ["lai-kep"]
  core := [
    ⟨"Lãi kép tính lãi trên cả gốc lẫn lãi cũ: sau $n$ năm, $A = P(1 + r)^n$. Với $P = 100$ triệu và $r = 0.06$, ta có $A = 100 \\cdot 1.06^n$.", "Compound interest pays interest on both the principal and earlier interest: after $n$ years, $A = P(1 + r)^n$. With $P = 100$ million and $r = 0.06$, $A = 100 \\cdot 1.06^n$."⟩,
    ⟨"Lãi đơn chỉ tính trên gốc ban đầu, nên sau $12$ năm được $172$ triệu đồng. Lãi kép cho $201.22$ triệu đồng. Phần chênh lệch đến từ lãi của các năm trước.", "Simple interest is paid only on the original sum, so after $12$ years it gives $172$ million VND. Compound interest gives $201.22$ million VND. The difference comes from interest on earlier interest."⟩,
    ⟨"Logarit là phép ngược của lũy thừa: nó trả lời câu hỏi cần mũ bao nhiêu để có một số. Nếu $a^x = b$ thì $x = \\log_a b$.", "A logarithm reverses a power: it answers how large an exponent is needed to get a number. If $a^x = b$, then $x = \\log_a b$."⟩,
    ⟨"Quy tắc $72$ cho ước lượng nhanh: $72/6 = 12$ năm để nhân đôi. Đây chỉ là xấp xỉ, số đúng là khoảng $11.9$ năm.", "The rule of $72$ gives a quick estimate: $72/6 = 12$ years to double. It is only an approximation; the exact figure is about $11.9$ years."⟩]
  sections := [
    { heading := ⟨"Lãi kép và công thức", "Compound interest and the formula"⟩, paras := [
      ⟨"Giả sử gửi $100$ triệu đồng với lãi suất cố định $6\\%$ mỗi năm, và lãi được cộng vào gốc một lần mỗi năm. Gọi $P$ là số tiền gốc (triệu đồng), $r$ là lãi suất mỗi năm tính theo số thập phân, và $n$ là số năm nguyên. Số tiền sau $n$ năm là:",
       "Suppose $100$ million VND is deposited at a fixed interest rate of $6\\%$ a year, with interest added to the principal once a year. Let $P$ be the principal (million VND), $r$ the yearly rate as a decimal, and $n$ a whole number of years. The amount after $n$ years is:"⟩,
      ⟨"$A = P(1 + r)^n$", "$A = P(1 + r)^n$"⟩,
      ⟨"Mô hình bỏ qua lạm phát, thuế và thay đổi lãi suất, và coi lãi được cộng đúng một lần mỗi năm. Với $P = 100$ và $r = 0.06$, ta có $A = 100 \\cdot 1.06^n$ triệu đồng.",
       "The model ignores inflation, tax and changes in the rate, and treats interest as added exactly once a year. With $P = 100$ and $r = 0.06$, $A = 100 \\cdot 1.06^n$ million VND."⟩,
      ⟨"Ví dụ: với $n = 12$, $A = 100 \\times 1.06^{12} \\approx 201.2196$ triệu đồng. Năm đầu được $100 \\times 0.06 = 6$ triệu đồng lãi, còn năm sau lãi được tính trên $106$ triệu, không phải $100$ triệu.",
       "Example: with $n = 12$, $A = 100 \\times 1.06^{12} \\approx 201.2196$ million VND. The first year earns $100 \\times 0.06 = 6$ million VND of interest, and the second year's interest is calculated on $106$ million, not $100$ million."⟩] },
    { heading := ⟨"Lãi đơn và lãi kép", "Simple and compound interest"⟩, paras := [
      ⟨"Bảng dưới đây so sánh hai cách tính. Năm đầu hai cột bằng nhau. Từ năm thứ hai, lãi kép có thêm phần lãi của lãi.",
       "The table compares the two methods. The first year is the same for both. From the second year on, compound interest adds interest on interest."⟩],
      table := some {
        caption := ⟨"Lãi đơn và lãi kép với $100$ triệu đồng, $6\\%$ mỗi năm", "Simple and compound interest on $100$ million VND at $6\\%$ a year"⟩,
        header := [⟨"Số năm", "Years"⟩, ⟨"Lãi đơn (triệu đồng)", "Simple interest (million VND)"⟩, ⟨"Lãi kép (triệu đồng)", "Compound interest (million VND)"⟩],
        rows := [
          [⟨"$1$", "$1$"⟩, ⟨"$106$", "$106$"⟩, ⟨"$106$", "$106$"⟩],
          [⟨"$6$", "$6$"⟩, ⟨"$136$", "$136$"⟩, ⟨"$141.85$", "$141.85$"⟩],
          [⟨"$12$", "$12$"⟩, ⟨"$172$", "$172$"⟩, ⟨"$201.22$", "$201.22$"⟩]] } },
    { heading := ⟨"Logarit: hỏi ngược về số mũ", "Logarithm: asking for the exponent"⟩, paras := [
      ⟨"Để biết cần bao nhiêu năm để số tiền thành $200$ triệu đồng, ta giải $1.06^n = 2$. Đó là phép logarit: $n = \\log_{1.06} 2 = \\dfrac{\\ln 2}{\\ln 1.06} \\approx 11.9$ năm. Thời gian gấp đôi không phụ thuộc vào số tiền gốc, chỉ phụ thuộc vào lãi suất.",
       "To find how many years it takes to reach $200$ million VND, solve $1.06^n = 2$. This is a logarithm: $n = \\log_{1.06} 2 = \\dfrac{\\ln 2}{\\ln 1.06} \\approx 11.9$ years. The doubling time does not depend on the starting sum, only on the rate."⟩] },
    { heading := ⟨"Quy tắc 72 và ước lượng", "The rule of 72 and estimates"⟩, paras := [
      ⟨"Quy tắc $72$ ước lượng số năm để nhân đôi là $72$ chia cho lãi suất tính theo phần trăm. Với $6\\%$, ra $12$ năm. Con số đúng là khoảng $11.9$ năm, nên quy tắc này dùng để tính nhẩm, không thay cho công thức.",
       "The rule of $72$ estimates the years to double as $72$ divided by the rate in percent. At $6\\%$ it gives $12$ years. The exact figure is about $11.9$ years, so the rule is for quick mental estimates and does not replace the formula."⟩] }
  ]
  confusions := [
    ⟨"$6\\%$ trong $12$ năm không phải là lời $72\\%$ theo kiểu lãi kép: số dư là $201.22$ triệu, tức lời khoảng $101.22$ triệu, nhiều hơn $72$ triệu của lãi đơn.", "$6\\%$ over $12$ years is not a $72\\%$ gain under compounding: the balance is $201.22$ million, a gain of about $101.22$ million, more than the $72$ million of simple interest."⟩,
    ⟨"Lãi suất gấp đôi không làm tiền lời gấp đôi: $12\\%$ mỗi năm trong $12$ năm cho khoảng $389.6$ triệu đồng, tức lời khoảng $289.6$ triệu, gần gấp $2.9$ lần chứ không phải gấp đôi $101.22$ triệu.", "Doubling the rate does not double the gain: $12\\%$ a year for $12$ years gives about $389.6$ million VND, a gain of about $289.6$ million, nearly $2.9$ times the $101.22$ million gain, not double it."⟩,
    ⟨"Logarit không phải là phép chia: $\\log_a b$ là số mũ mà $a$ phải được nâng lên để có $b$, không phải thương $b/a$.", "A logarithm is not a division: $\\log_a b$ is the exponent to which $a$ must be raised to give $b$, not the quotient $b/a$."⟩]
  selfCheck := [
    { q := ⟨"Gửi $50$ triệu đồng với lãi kép $10\\%$ mỗi năm. Sau $2$ năm được bao nhiêu triệu đồng?", "$50$ million VND is deposited at $10\\%$ compound interest a year. How many million VND is it after $2$ years?"⟩,
      a := ⟨"$A = 50 \\times 1.1^2 = 50 \\times 1.21 = 60.5$ triệu đồng.", "$A = 50 \\times 1.1^2 = 50 \\times 1.21 = 60.5$ million VND."⟩ },
    { q := ⟨"Theo quy tắc $72$, lãi $8\\%$ mỗi năm nhân đôi tiền sau bao nhiêu năm? Số đúng gần bằng bao nhiêu?", "By the rule of $72$, after how many years does $8\\%$ a year double money? What is the exact figure, approximately?"⟩,
      a := ⟨"$72/8 = 9$ năm. Số đúng là $\\ln 2/\\ln 1.08 \\approx 9.01$ năm, nên ước lượng rất sát.", "$72/8 = 9$ years. The exact figure is $\\ln 2/\\ln 1.08 \\approx 9.01$ years, so the estimate is very close."⟩ },
    { q := ⟨"Tính $\\log_{10} 1000$.", "Compute $\\log_{10} 1000$."⟩,
      a := ⟨"Vì $10^3 = 1000$, nên $\\log_{10} 1000 = 3$.", "Since $10^3 = 1000$, $\\log_{10} 1000 = 3$."⟩ }]
  scene := {
    alt := ⟨"Mỗi năm một cột 3D: phần trắng là gốc 100 triệu, phần cam là lãi cộng dồn, kèm đồ thị số dư theo năm.", "A 3D column for each year: white is the original 100 million, amber the accumulated interest, beside a graph of the balance by year."⟩
    altLong := ⟨"Mỗi cột là số dư cuối một năm: phần trắng là 100 triệu ban đầu, phần cam là lãi cộng dồn. Một vạch xanh nằm ngang làm mốc, và đồ thị số dư theo số năm nằm bên cạnh.", "Each column is the balance at the end of a year: white is the original 100 million, amber the accumulated interest. A horizontal cyan line serves as a reference, and a graph of the balance against years sits beside them."⟩
    caption := ⟨"Kéo số năm $n$ từ $0$ đến $30$ để xem số dư $A = 100 \\cdot 1.06^n$ triệu đồng. Với $n = 12$, $A \\approx 201.2196$ triệu đồng. Mô hình giả định lãi $6\\%$ cố định mỗi năm, bỏ qua lạm phát và thuế, và không phải lời khuyên đầu tư.", "Drag the number of years $n$ from $0$ to $30$ to see the balance $A = 100 \\cdot 1.06^n$ million VND. With $n = 12$, $A \\approx 201.2196$ million VND. The model assumes a fixed $6\\%$ a year, ignores inflation and tax, and is not investment advice."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"Số tiền (triệu đồng)", "Balance (million VND)"⟩⟩]
    data := []
  }
}

end Knowledge.Data.LuyThuaLogaritLaiKep
