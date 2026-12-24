import Knowledge.Basic
namespace Knowledge.Data.TrungBinhVaTrungVi
open Knowledge

private def toan (lop : Nat) : Source := { subject := .toan, lop }

def facts : List Fact := [
  { id := "tb-trung-binh", concept := "trung-binh-trung-vi",
    statement := ⟨"Số trung bình cộng bằng tổng các giá trị chia cho số giá trị.", "The arithmetic mean equals the sum of the values divided by the number of values."⟩,
    sources := [toan 7] },
  { id := "tb-trung-vi", concept := "trung-binh-trung-vi",
    statement := ⟨"Số trung vị đứng giữa dãy đã sắp thứ tự; dãy chẵn thì lấy trung bình hai số giữa.", "The median is the middle value of an ordered list; for an even count, take the mean of the two middle values."⟩,
    sources := [toan 10] },
  { id := "tb-vi-du", concept := "trung-binh-trung-vi",
    statement := ⟨"Chín người $10$ triệu và một người $110$ triệu: trung bình là $20$ triệu đồng.", "Nine people earning $10$ million and one earning $110$ million: the mean is $20$ million VND."⟩,
    quantity := some ⟨2, 7, "đ"⟩, sources := [toan 7] },
  { id := "tb-trung-vi-vi-du", concept := "trung-binh-trung-vi",
    statement := ⟨"Cùng nhóm đó, trung vị là $10$ triệu đồng.", "In the same group, the median is $10$ million VND."⟩,
    quantity := some ⟨1, 7, "đ"⟩, sources := [toan 10] }
]

def lesson : Option Lesson := some {
  slug := "trung-binh-va-trung-vi"
  description := ⟨"Trung bình, trung vị và mốt: một thu nhập rất cao kéo trung bình lên, còn trung vị vẫn ở giữa dãy số.", "Mean, median and mode: one very high income lifts the mean, while the median stays in the middle of the list."⟩
  lead := ⟨"Trong một nhóm mười người, chín người kiếm $10$ triệu đồng mỗi tháng. Nếu người thứ mười kiếm $110$ triệu, thu nhập trung bình là bao nhiêu? Con số đó có mô tả đúng nhóm này không?", "In a group of ten, nine people earn $10$ million VND a month. If the tenth earns $110$ million, what is the average income? Does that number describe the group well?"⟩
  concepts := ["trung-binh-trung-vi"]
  core := [
    ⟨"Số trung bình cộng là tổng chia cho số lượng, nhưng một giá trị rất lớn kéo nó lên. Với chín người $10$ và một người $110$, trung bình là $20$ triệu đồng.", "The mean is the total divided by the count, but one very large value pulls it up. With nine values of $10$ and one of $110$, the mean is $20$ million VND."⟩,
    ⟨"Số trung vị là giá trị đứng giữa khi xếp dãy theo thứ tự. Trong nhóm trên, trung vị là $10$ triệu đồng, và nó không đổi dù người thứ mười kiếm bao nhiêu.", "The median is the value in the middle once the list is sorted. In the group above the median is $10$ million VND, and it does not change however much the tenth person earns."⟩,
    ⟨"Mốt là giá trị xuất hiện nhiều nhất. Nhóm trên có mốt là $10$ triệu đồng.", "The mode is the value that appears most often. The group above has mode $10$ million VND."⟩,
    ⟨"Chọn số đặc trưng tùy câu hỏi: muốn biết tổng chia đều thì dùng trung bình; muốn biết người ở giữa thì dùng trung vị.", "Choose the summary to fit the question: use the mean to see the total shared evenly, and the median to see the person in the middle."⟩]
  sections := [
    { heading := ⟨"Trung bình bị kéo bởi một giá trị lớn", "The mean is pulled by one large value"⟩, paras := [
      ⟨"Gọi $x$ là thu nhập của người thứ mười (triệu đồng mỗi tháng). Chín người kia đều $10$ triệu, nên tổng là $90 + x$, và trung bình là:",
       "Let $x$ be the income of the tenth person (million VND a month). The other nine each earn $10$ million, so the total is $90 + x$ and the mean is:"⟩,
      ⟨"$\\bar{x} = \\dfrac{90 + x}{10}$", "$\\bar{x} = \\dfrac{90 + x}{10}$"⟩,
      ⟨"Mỗi triệu đồng thêm của người thứ mười chỉ làm trung bình tăng $0.1$ triệu đồng. Ví dụ với $x = 110$, $\\bar{x} = 200/10 = 20$ triệu đồng, gấp đôi mức $10$ triệu của chín người. Mô hình giả định chỉ có một người khác biệt.",
       "Each extra million of the tenth person's income raises the mean by only $0.1$ million VND. For example, with $x = 110$, $\\bar{x} = 200/10 = 20$ million VND, twice the $10$ million of the other nine. The model assumes only one person differs."⟩] },
    { heading := ⟨"Trung vị gần như đứng yên", "The median stays put"⟩, paras := [
      ⟨"Khi sắp mười số theo thứ tự, số thứ năm và số thứ sáu luôn là $10$ triệu, vì chín số $10$ chiếm hầu hết vị trí giữa. Trung vị là trung bình của hai số đó, nên bằng $10$ triệu, dù người thứ mười kiếm $10$ hay $210$ triệu.",
       "When the ten numbers are sorted, the fifth and sixth are always $10$ million, because the nine values of $10$ fill the middle positions. The median is the mean of those two, so it is $10$ million whether the tenth person earns $10$ or $210$ million."⟩],
      table := some {
        caption := ⟨"Trung bình và trung vị khi người thứ mười kiếm nhiều hơn", "Mean and median as the tenth person earns more"⟩,
        header := [⟨"Người thứ mười (triệu đồng)", "Tenth person (million VND)"⟩, ⟨"Trung bình (triệu đồng)", "Mean (million VND)"⟩, ⟨"Trung vị (triệu đồng)", "Median (million VND)"⟩],
        rows := [
          [⟨"$10$", "$10$"⟩, ⟨"$10$", "$10$"⟩, ⟨"$10$", "$10$"⟩],
          [⟨"$60$", "$60$"⟩, ⟨"$15$", "$15$"⟩, ⟨"$10$", "$10$"⟩],
          [⟨"$110$", "$110$"⟩, ⟨"$20$", "$20$"⟩, ⟨"$10$", "$10$"⟩],
          [⟨"$210$", "$210$"⟩, ⟨"$30$", "$30$"⟩, ⟨"$10$", "$10$"⟩]] } },
    { heading := ⟨"Đọc số liệu cẩn thận", "Reading figures carefully"⟩, paras := [
      ⟨"Hai nhóm có thể cùng trung bình nhưng khác nhau về độ phân tán. Dãy $5, 5, 5, 5$ và dãy $0, 0, 10, 10$ đều có trung bình $5$, nhưng dãy sau cách xa nhau hơn nhiều. Khi lấy trung bình của các trung bình, cần nhân trọng số theo số người của mỗi nhóm.",
       "Two groups can share a mean and still differ in spread. The lists $5, 5, 5, 5$ and $0, 0, 10, 10$ both have mean $5$, but the second is far more spread out. When averaging group means, weight each by the number of people in that group."⟩] }
  ]
  confusions := [
    ⟨"Thu nhập trung bình không phải là thu nhập của người ở giữa: người ở giữa được mô tả bằng trung vị. Ở nhóm trên, trung bình là $20$ triệu nhưng người ở giữa chỉ $10$ triệu.", "The mean income is not the income of the person in the middle: that person is described by the median. In the group above the mean is $20$ million, but the middle person earns $10$ million."⟩,
    ⟨"Không phải lúc nào cũng có một nửa số người dưới trung bình: ở đây có $9$ trên $10$ người dưới $20$ triệu. Trung bình và trung vị đứng ở vị trí khác nhau khi dữ liệu lệch.", "It is not always true that half the people are below the mean: here $9$ of the $10$ people are below $20$ million. The mean and the median sit in different places when the data is skewed."⟩,
    ⟨"Bỏ mọi giá trị ngoại lệ không phải lúc nào cũng đúng: có khi giá trị lạ là có thật và cần giữ. Hãy hỏi vì sao nó lạ trước khi bỏ.", "Dropping every outlier is not always right: an unusual value may be real and worth keeping. Ask why it is unusual before removing it."⟩]
  selfCheck := [
    { q := ⟨"Tìm trung bình và trung vị của năm số $2, 4, 6, 8, 100$.", "Find the mean and the median of the five numbers $2, 4, 6, 8, 100$."⟩,
      a := ⟨"Trung bình $= (2 + 4 + 6 + 8 + 100)/5 = 120/5 = 24$. Trung vị là số đứng giữa, tức $6$.", "The mean is $(2 + 4 + 6 + 8 + 100)/5 = 120/5 = 24$. The median is the middle number, $6$."⟩ },
    { q := ⟨"Dãy $3, 7, 8, 12$ có trung vị là bao nhiêu?", "What is the median of the list $3, 7, 8, 12$?"⟩,
      a := ⟨"Dãy có bốn số, hai số giữa là $7$ và $8$, nên trung vị là $(7 + 8)/2 = 7.5$.", "The list has four numbers, the two middle ones are $7$ and $8$, so the median is $(7 + 8)/2 = 7.5$."⟩ },
    { q := ⟨"Nhóm A có $2$ người, trung bình $10$ triệu. Nhóm B có $8$ người, trung bình $20$ triệu. Trung bình chung của cả $10$ người là bao nhiêu triệu đồng?", "Group A has $2$ people with mean $10$ million. Group B has $8$ people with mean $20$ million. What is the overall mean of all $10$ people, in million VND?"⟩,
      a := ⟨"Tổng là $2 \\times 10 + 8 \\times 20 = 20 + 160 = 180$, chia cho $10$ người được $18$ triệu đồng. Không phải $(10 + 20)/2 = 15$.", "The total is $2 \\times 10 + 8 \\times 20 = 20 + 160 = 180$, and dividing by $10$ people gives $18$ million VND. It is not $(10 + 20)/2 = 15$."⟩ }]
  scene := {
    alt := ⟨"Mười cột 3D: chín cột trắng bằng nhau và cột cam là người thứ mười, kèm vạch trung bình hồng và vạch trung vị xanh.", "Ten 3D columns: nine equal white ones and an amber tenth, with a pink mean line and a cyan median line."⟩
    altLong := ⟨"Mười cột là thu nhập mười người. Cột cam là người thứ mười, vạch hồng là trung bình, vạch xanh là trung vị. Đồ thị trung bình theo thu nhập của người thứ mười nằm bên cạnh.", "Ten columns are the incomes of ten people. Amber is the tenth person, the pink line is the mean and the cyan line is the median. A graph of the mean against the tenth person's income sits beside them."⟩
    caption := ⟨"Kéo thu nhập người thứ mười $x$ từ $10$ đến $210$ triệu đồng để thấy trung bình $(90 + x)/10$ tăng theo, còn trung vị vẫn là $10$. Với $x = 110$, trung bình là $20$ triệu đồng. Mô hình giả định chín người còn lại đều kiếm $10$ triệu đồng.", "Drag the tenth person's income $x$ from $10$ to $210$ million VND to see the mean $(90 + x)/10$ rise, while the median stays at $10$. With $x = 110$ the mean is $20$ million VND. The model assumes the other nine each earn $10$ million VND."⟩
    labels := [⟨"first", ⟨"x (triệu đồng)", "x (million VND)"⟩⟩, ⟨"result", ⟨"Trung bình (triệu đồng)", "Mean (million VND)"⟩⟩]
    data := []
  }
}

end Knowledge.Data.TrungBinhVaTrungVi
