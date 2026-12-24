import Knowledge.Basic
namespace Knowledge.Data.SinhSanNguoi
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "ss-thu-tinh", concept := "sinh-san-nguoi",
    statement := ⟨"Thụ tinh thường xảy ra ở ống dẫn trứng: một tinh trùng ($23$ nhiễm sắc thể) kết hợp với trứng ($23$) thành hợp tử có $46$.", "Fertilisation usually happens in the fallopian tube: one sperm ($23$ chromosomes) joins an egg ($23$) to form a zygote with $46$."⟩,
    quantity := some ⟨46, 0, ""⟩, sources := [sinh 8] },
  { id := "ss-lam-to", concept := "sinh-san-nguoi",
    statement := ⟨"Ở phần lớn thai kì thành công, phôi làm tổ ở tử cung khoảng $8$ đến $10$ ngày sau rụng trứng.", "In most successful pregnancies, the embryo implants in the uterus about $8$ to $10$ days after ovulation."⟩,
    sources := [ext "Wilcox, A. J., Baird, D. D. and Weinberg, C. R. (1999). Time of implantation of the conceptus and loss of pregnancy. New England Journal of Medicine 340, 1796-1799."] },
  { id := "ss-38-tuan", concept := "sinh-san-nguoi",
    statement := ⟨"Thai phát triển khoảng $38$ tuần kể từ thụ tinh, tức $40$ tuần từ kì kinh cuối.", "The pregnancy develops for about $38$ weeks from fertilisation, which is $40$ weeks from the last menstrual period."⟩,
    quantity := some ⟨38, 0, "week"⟩, sources := [sinh 8] },
  { id := "ss-cua-so", concept := "sinh-san-nguoi",
    statement := ⟨"Ngày rụng trứng dao động nhiều giữa các chu kì, không phải lúc nào cũng là ngày $14$.", "The day of ovulation varies a lot between cycles and is not always day $14$."⟩,
    sources := [ext "Wilcox, A. J., Dunson, D. and Baird, D. D. (2000). The timing of the fertile window in the menstrual cycle. BMJ 321, 1259-1262."] }
]

def lesson : Option Lesson := some {
  slug := "sinh-san-nguoi"
  description := ⟨"Trứng, tinh trùng, thụ tinh và thai kì, cùng lý do thụ thai là chuyện của xác suất qua nhiều chu kì.", "Eggs, sperm, fertilisation and pregnancy, and why conception is a matter of chance across many cycles."⟩
  lead := ⟨"Vì sao có thai thường cần nhiều chu kì, và vì sao không thể cộng xác suất của mỗi chu kì một cách đơn giản?", "Why does conception often take several cycles, and why can the chance of each cycle not simply be added up?"⟩
  concepts := ["sinh-san-nguoi"]
  core := [
    ⟨"Thụ tinh thường xảy ra ở ống dẫn trứng. Một tinh trùng mang $23$ nhiễm sắc thể kết hợp với trứng mang $23$, thành hợp tử có $46$.", "Fertilisation usually happens in the fallopian tube. One sperm carrying $23$ chromosomes joins an egg carrying $23$, forming a zygote with $46$."⟩,
    ⟨"Phôi làm tổ ở tử cung khoảng $8$ đến $10$ ngày sau rụng trứng. Thai phát triển khoảng $38$ tuần kể từ thụ tinh, tương đương $40$ tuần tính từ kì kinh cuối.", "The embryo implants in the uterus about $8$ to $10$ days after ovulation. The pregnancy develops for about $38$ weeks from fertilisation, which is $40$ weeks counted from the last period."⟩,
    ⟨"FSH giúp nang trứng phát triển, LH kích thích rụng trứng, còn estrogen và progesterone làm niêm mạc tử cung dày lên để đón phôi.", "FSH helps the egg follicle develop, LH triggers ovulation, and oestrogen and progesterone thicken the uterine lining to receive an embryo."⟩,
    ⟨"Ngày rụng trứng thay đổi nhiều giữa các chu kì, nên thụ thai là chuyện của xác suất trong một khoảng thời gian, không phải một ngày cố định.", "The day of ovulation changes a lot between cycles, so conception is a matter of probability over a span of time, not a fixed day."⟩]
  sections := [
    { heading := ⟨"Từ tế bào sinh sản đến thai", "From reproductive cells to a pregnancy"⟩, paras := [
      ⟨"Nhau thai là nơi trao đổi khí và chất dinh dưỡng giữa mẹ và con. Máu mẹ và máu con thường không trộn lẫn; các chất đi qua một lớp màng mỏng của nhau thai.",
       "The placenta is where gases and nutrients pass between mother and baby. The mother's blood and the baby's blood do not normally mix; substances cross a thin membrane in the placenta."⟩,
      ⟨"Song thai có hai dạng. Song thai cùng trứng đến từ một hợp tử chia đôi, nên giống nhau về gen. Song thai khác trứng đến từ hai trứng được thụ tinh riêng.",
       "Twins come in two kinds. Identical twins come from one zygote that splits, so they share nearly identical genes. Fraternal twins come from two eggs fertilised separately."⟩] },
    { heading := ⟨"Xác suất qua nhiều chu kì", "Chance over many cycles"⟩, paras := [
      ⟨"Mô hình giả định mỗi chu kì có khả năng có thai $20\\,\\%$, cố định và độc lập giữa các chu kì. Mỗi chu kì không có thai với xác suất $0.8$. Sau $n$ chu kì, khả năng có thai ít nhất một lần là:",
       "The model assumes each cycle has a $20\\,\\%$ chance of conception, fixed and independent between cycles. Each cycle has a $0.8$ chance of no conception. After $n$ cycles, the chance of at least one conception is:"⟩,
      ⟨"$P = 100\\,(1 - 0.8^{\\,n})$", "$P = 100\\,(1 - 0.8^{\\,n})$"⟩,
      ⟨"Trong đó $P$ là khả năng cộng dồn tính bằng phần trăm, $n$ là số chu kì. Con số $20\\,\\%$ chỉ là giả định minh họa; xác suất thật thay đổi theo tuổi, sức khỏe và từng cặp vợ chồng.",
       "Here $P$ is the cumulative chance in percent and $n$ is the number of cycles. The $20\\,\\%$ is an illustrative assumption; the real chance varies with age, health and each couple."⟩,
      ⟨"Ví dụ: với $n = 12$, $P = 100(1 - 0.8^{12}) \\approx 93.13\\,\\%$. Không phải $12 \\times 20 = 240\\,\\%$, vì xác suất không cộng đơn giản như vậy.",
       "Example: with $n = 12$, $P = 100(1 - 0.8^{12}) \\approx 93.13\\,\\%$. It is not $12 \\times 20 = 240\\,\\%$, because chances do not add up that way."⟩],
      table := some {
        caption := ⟨"Khả năng cộng dồn theo số chu kì trong mô hình", "Cumulative chance by number of cycles in the model"⟩,
        header := [⟨"Số chu kì $n$", "Cycles $n$"⟩, ⟨"Khả năng cộng dồn $P$ (%)", "Cumulative chance $P$ (%)"⟩],
        rows := [
          [⟨"$1$", "$1$"⟩, ⟨"$20$", "$20$"⟩],
          [⟨"$5$", "$5$"⟩, ⟨"$67.2$", "$67.2$"⟩],
          [⟨"$12$", "$12$"⟩, ⟨"$93.13$", "$93.13$"⟩]] } },
    { heading := ⟨"Điều nên hỏi bác sĩ", "What to ask a doctor"⟩, paras := [
      ⟨"Nếu có câu hỏi về chu kì, thụ thai hoặc biện pháp tránh thai, bác sĩ hoặc nhân viên y tế là người có thể đánh giá đúng hoàn cảnh của từng người. Bài này chỉ giải thích cơ chế và xác suất.",
       "For questions about cycles, conception or contraception, a doctor or health professional can assess each person's own situation. This lesson explains mechanisms and probabilities only."⟩] }
  ]
  confusions := [
    ⟨"Trứng không phải lúc nào cũng rụng vào ngày $14$. Ngày rụng trứng dao động nhiều giữa các chu kì và giữa những người phụ nữ.", "An egg does not always release on day $14$. The day varies a lot between cycles and between women."⟩,
    ⟨"Năm chu kì với mỗi chu kì $20\\,\\%$ cho khoảng $67.2\\,\\%$, không phải $100\\,\\%$. Xác suất không cộng đơn giản.", "Five cycles at $20\\,\\%$ each give about $67.2\\,\\%$, not $100\\,\\%$. Chances do not simply add."⟩,
    ⟨"Máu mẹ và máu con thường không trộn lẫn. Chất dinh dưỡng và khí đi qua nhau thai qua màng, không phải nhờ hai dòng máu hòa vào nhau.", "The mother's blood and the baby's blood do not normally mix. Nutrients and gases cross the placenta through a membrane, not by the two bloods joining."⟩]
  selfCheck := [
    { q := ⟨"Theo mô hình, khả năng cộng dồn có thai sau $3$ chu kì là bao nhiêu phần trăm?", "In the model, what is the cumulative chance of conception after $3$ cycles, in percent?"⟩,
      a := ⟨"$P = 100(1 - 0.8^3) = 100(1 - 0.512) = 48.8\\,\\%$.", "$P = 100(1 - 0.8^3) = 100(1 - 0.512) = 48.8\\,\\%$."⟩ },
    { q := ⟨"Với $n = 24$ chu kì, $P$ là bao nhiêu? Vì sao không nên đọc con số này như một lời hứa?", "With $n = 24$ cycles, what is $P$? Why should this number not be read as a promise?"⟩,
      a := ⟨"$0.8^{24} \\approx 0.0047$, nên $P \\approx 99.53\\,\\%$. Đây là kết quả của mô hình với xác suất $20\\,\\%$ giả định cố định; xác suất thật không cố định nên không phải lời hứa.", "$0.8^{24} \\approx 0.0047$, so $P \\approx 99.53\\,\\%$. This is the output of a model with an assumed fixed $20\\,\\%$ chance; real chances are not fixed, so it is not a promise."⟩ },
    { q := ⟨"Vì sao song thai cùng trứng và song thai khác trứng khác nhau về nguồn gốc?", "Why do identical and fraternal twins differ in origin?"⟩,
      a := ⟨"Song thai cùng trứng đến từ một hợp tử chia đôi, nên giống nhau về gen. Song thai khác trứng đến từ hai trứng rụng và được thụ tinh riêng, nên giống nhau như anh chị em ruột thông thường.", "Identical twins come from one zygote that splits, so they share nearly identical genes. Fraternal twins come from two eggs fertilised separately, so they are no more alike than ordinary siblings."⟩ }]
  scene := {
    alt := ⟨"Một trăm cặp 3D: hạt cam là các cặp đã có thai sau n chu kì, số hạt cam tăng khi n tăng.", "A hundred 3D couples: amber beads mark those who conceived after n cycles, and more turn amber as n rises."⟩
    altLong := ⟨"Lưới 10 nhân 10 gồm 100 hạt, mỗi hạt là một cặp trong mô hình. Hạt cam là các cặp đã có thai sau n chu kì, làm tròn tới cặp gần nhất. Đồ thị bên cạnh vẽ khả năng cộng dồn P theo n.", "A 10 by 10 grid of 100 beads, each one a couple in the model. Amber beads are couples who have conceived after n cycles, rounded to the nearest couple. A graph beside it plots the cumulative chance P against n."⟩
    caption := ⟨"Kéo số chu kì $n$ từ $0$ đến $24$ để thấy $P = 100(1 - 0.8^n)$ tăng dần. Với $n = 12$, $P \\approx 93.13\\,\\%$. Mô hình giả định $20\\,\\%$ mỗi chu kì là cố định và độc lập; con số thật thay đổi theo từng người.", "Drag the number of cycles $n$ from $0$ to $24$ to see $P = 100(1 - 0.8^n)$ rise. At $n = 12$, $P \\approx 93.13\\,\\%$. The model assumes a fixed and independent $20\\,\\%$ per cycle; real numbers vary from person to person."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"Khả năng cộng dồn (%)", "Cumulative chance (%)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.SinhSanNguoi
