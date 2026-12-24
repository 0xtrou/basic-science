import Knowledge.Basic
namespace Knowledge.Data.NhomMauVaDiTruyenLienKetGioiTinh
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "nm-abo", concept := "di-truyen-nguoi",
    statement := ⟨"Nhóm máu ABO do ba alen $I^A$, $I^B$ và $i$ quy định: $I^A$ và $I^B$ đồng trội, còn $i$ lặn.", "The ABO blood group is set by three alleles, $I^A$, $I^B$ and $i$: $I^A$ and $I^B$ are codominant, and $i$ is recessive."⟩,
    sources := [sinh 12] },
  { id := "nm-o", concept := "di-truyen-nguoi",
    statement := ⟨"Bố mẹ $I^A i$ và $I^B i$ có thể sinh con nhóm O với xác suất $25\\,\\%$.", "Parents $I^A i$ and $I^B i$ can have an O child with a probability of $25\\,\\%$."⟩,
    quantity := some ⟨25, 0, "%"⟩, sources := [sinh 12] },
  { id := "nm-xy", concept := "di-truyen-nguoi",
    statement := ⟨"Nam có cặp nhiễm sắc thể XY: nhận $X$ từ mẹ và $Y$ từ bố.", "A man has an XY pair: he receives $X$ from his mother and $Y$ from his father."⟩,
    sources := [sinh 9] },
  { id := "nm-mu-mau", concept := "di-truyen-nguoi",
    statement := ⟨"Khoảng $8\\,\\%$ nam giới gốc Âu mù màu đỏ và lục.", "About $8\\,\\%$ of men of European descent are colour-blind for red and green."⟩,
    quantity := some ⟨8, 0, "%"⟩,
    sources := [ext "Neitz, J. and Neitz, M. (2011). The genetics of normal and defective color vision. Vision Research 51, 633-651."] },
  { id := "nm-nu", concept := "di-truyen-nguoi",
    statement := ⟨"Nếu chỉ một gen, tần số ở nữ là bình phương tần số ở nam: $0.64\\,\\%$.", "With one gene only, the frequency in women is the square of that in men: $0.64\\,\\%$."⟩,
    quantity := some ⟨64, -2, "%"⟩, sources := [sinh 12] }
]

def lesson : Option Lesson := some {
  slug := "nhom-mau-va-di-truyen-lien-ket-gioi-tinh"
  description := ⟨"Vì sao bố mẹ nhóm A và B vẫn có thể sinh con nhóm O, và vì sao mù màu gặp ở nam nhiều hơn nữ.", "Why parents of groups A and B can still have an O child, and why colour blindness is commoner in men."⟩
  lead := ⟨"Vì sao hai bố mẹ đều nhóm máu A mà vẫn có con nhóm O? Và vì sao mù màu gặp ở nam nhiều hơn hẳn ở nữ? Cả hai câu trả lời đều nằm ở cách gen đi từ bố mẹ sang con.", "Why can two group A parents have a group O child? And why is colour blindness so much commoner in men? Both answers lie in how genes pass from parents to children."⟩
  concepts := ["di-truyen-nguoi"]
  core := [
    ⟨"Nhóm máu ABO do ba alen quy định. Hai alen $I^A$ và $I^B$ đều trội so với $i$, và khi có cả hai thì cùng biểu hiện, nên nhóm AB có cả hai loại dấu hiệu trên hồng cầu.", "The ABO group is set by three alleles. $I^A$ and $I^B$ are both dominant over $i$, and when both are present they are expressed together, so group AB carries both kinds of marker on red cells."⟩,
    ⟨"Mỗi người nhận một alen từ bố và một alen từ mẹ. Hai bố mẹ cùng mang alen $i$ ẩn có thể sinh con nhóm O dù cả hai đều nhóm A hoặc B, với xác suất $25\\,\\%$.", "Each child receives one allele from each parent. Two parents who each hide an $i$ allele can have an O child even though both are group A or B, with a probability of $25\\,\\%$."⟩,
    ⟨"Gen mù màu đỏ và lục nằm trên nhiễm sắc thể $X$. Nam có một $X$ nên một alen lặn là đủ gây mù màu; nữ có hai $X$ nên thường cần cả hai alen đều lặn.", "The red-green colour-blindness gene lies on the $X$ chromosome. A man has one $X$, so one recessive allele is enough; a woman has two, so she usually needs both to be recessive."⟩,
    ⟨"Nếu tần số alen lặn trong quần thể là $q$, khoảng $q$ nam và $q^2$ nữ mù màu. Vì vậy mù màu hiếm ở nữ hơn nhiều so với nam.", "If the recessive allele has frequency $q$ in a population, about $q$ of men and $q^2$ of women are colour-blind. So it is far rarer in women than in men."⟩]
  sections := [
    { heading := ⟨"Ba alen và bảng nhóm máu", "Three alleles and the blood table"⟩, paras := [
      ⟨"Khi hai bố mẹ nhóm A có con nhóm O, lời giải nằm ở chỗ mỗi người mang hai alen và một alen có thể đang ẩn. Bảng dưới liệt kê các kiểu gen thường gặp.",
       "When two group A parents have an O child, the answer lies in each person carrying two alleles, one of which can stay hidden. The table lists the usual genotypes."⟩,
      ⟨"Ví dụ: bố nhóm A mang $I^A i$, mẹ nhóm B mang $I^B i$. Mỗi người truyền một alen một cách ngẫu nhiên, cho bốn tổ hợp đều nhau là $I^A I^B$, $I^A i$, $I^B i$ và $ii$, mỗi tổ hợp $25\\,\\%$. Chỉ $ii$ cho nhóm O, nên xác suất là $25\\,\\%$.",
       "Example: a group A father with $I^A i$ and a group B mother with $I^B i$. Each passes one allele at random, giving four equal combinations, $I^A I^B$, $I^A i$, $I^B i$ and $ii$, each with probability $25\\,\\%$. Only $ii$ gives group O, so the chance is $25\\,\\%$."⟩],
      table := some {
        caption := ⟨"Nhóm máu ABO và kiểu gen", "ABO groups and genotypes"⟩,
        header := [⟨"Nhóm máu", "Blood group"⟩, ⟨"Kiểu gen", "Genotype"⟩, ⟨"Kháng nguyên trên hồng cầu", "Antigen on red cells"⟩],
        rows := [
          [⟨"A", "A"⟩, ⟨"$I^A I^A$ hoặc $I^A i$", "$I^A I^A$ or $I^A i$"⟩, ⟨"A", "A"⟩],
          [⟨"B", "B"⟩, ⟨"$I^B I^B$ hoặc $I^B i$", "$I^B I^B$ or $I^B i$"⟩, ⟨"B", "B"⟩],
          [⟨"AB", "AB"⟩, ⟨"$I^A I^B$", "$I^A I^B$"⟩, ⟨"A và B", "A and B"⟩],
          [⟨"O", "O"⟩, ⟨"$ii$", "$ii$"⟩, ⟨"Không có", "None"⟩]] } },
    { heading := ⟨"Gen mù màu nằm trên nhiễm sắc thể X", "The colour-blindness gene sits on the X chromosome"⟩, paras := [
      ⟨"Nữ có hai nhiễm sắc thể $X$, nam có một $X$ và một $Y$. Gen mù màu nằm trên $X$, nên con trai nhận $X$ từ mẹ, còn con gái nhận một $X$ từ mỗi bố mẹ. Đây là lý do mù màu gặp ở nam nhiều hơn.",
       "A woman has two $X$ chromosomes and a man has one $X$ and one $Y$. The colour-blindness gene is on $X$, so a son gets his $X$ from his mother, while a daughter gets one $X$ from each parent. This is why colour blindness is commoner in men."⟩,
      ⟨"Mô hình giả định quần thể lớn, giao phối ngẫu nhiên và chỉ một gen. Nếu tần số alen lặn là $q$, thì nam mù màu chiếm $q$ và nữ chiếm $q^2$. Viết theo phần trăm, với $M$ là tỉ lệ nam và $W$ là tỉ lệ nữ (đơn vị $\\%$):",
       "The model assumes a large population, random mating and one gene. If the recessive allele has frequency $q$, colour-blind men make up $q$ and women $q^2$. In percent, with $M$ the share of men and $W$ the share of women (unit $\\%$):"⟩,
      ⟨"$W = \\dfrac{M^2}{100}$", "$W = \\dfrac{M^2}{100}$"⟩,
      ⟨"Ví dụ: với $M = 8\\,\\%$, $W = 8^2/100 = 0.64\\,\\%$. Nghĩa là khoảng $8$ trong $100$ nam, nhưng chỉ khoảng $6$ trong $1\\,000$ nữ mù màu.",
       "Example: with $M = 8\\,\\%$, $W = 8^2/100 = 0.64\\,\\%$. That is about $8$ in $100$ men, but only about $6$ in $1\\,000$ women."⟩,
      ⟨"Thực tế, mù màu đỏ và lục liên quan đến hai gen, nên con số thật ở nữ có thể thấp hơn một chút so với $0.64\\,\\%$.",
       "In reality red-green colour blindness involves two genes, so the true figure for women may be somewhat lower than $0.64\\,\\%$."⟩] },
    { heading := ⟨"Vì sao nhóm máu quan trọng, và giới hạn của nó", "Why blood groups matter, and their limits"⟩, paras := [
      ⟨"Hồng cầu của người nhóm A có kháng nguyên A, còn huyết tương chứa kháng thể chống B. Nếu máu không tương hợp, kháng thể có thể phá hồng cầu lạ. Vì vậy nhóm máu luôn được kiểm tra trước khi truyền. Đây chỉ là cơ chế, không phải hướng dẫn truyền máu.",
       "Red cells of group A carry antigen A, and the plasma holds antibodies against B. If the blood is incompatible, these antibodies can destroy the foreign red cells, which is why blood groups are always checked before a transfusion. This explains the mechanism only; it is not transfusion advice."⟩,
      ⟨"Nhóm máu cũng không đủ để chứng minh ai là cha hay mẹ của một đứa trẻ. Nó chỉ có thể loại trừ một số khả năng: theo quy luật thông thường, con nhóm O không thể có cha hoặc mẹ nhóm AB. Xét nghiệm ADN mới cho kết luận chắc chắn hơn.",
       "Blood group alone cannot prove who a child's parents are. It can only sometimes exclude a possibility: under the usual rules, a child of group O cannot have an AB parent. DNA tests give a far firmer answer."⟩,
      ⟨"Mù màu không phải tính trạng duy nhất do gen trên $X$ quy định. Bệnh máu khó đông (hemophilia) cũng do một gen lặn trên $X$ gây ra và theo cùng kiểu di truyền.",
       "Colour blindness is not the only X-linked trait. Haemophilia, a bleeding disorder, is also caused by a recessive gene on $X$ and follows the same pattern."⟩] }
  ]
  confusions := [
    ⟨"Con trai mù màu không phải vì nhận gen từ bố. Con trai nhận $Y$ từ bố và $X$ từ mẹ, nên gen mù màu (nếu có) đến từ mẹ.", "A colour-blind son does not get the gene from his father. He gets $Y$ from his father and $X$ from his mother, so the gene, if present, comes from the mother."⟩,
    ⟨"Bố mẹ nhóm A và B vẫn có thể sinh con nhóm O khi cả hai cùng mang alen $i$ ẩn. Mỗi lần sinh xác suất là $25\\,\\%$, không phải là không bao giờ.", "Parents of groups A and B can have an O child when both hide an $i$ allele. The chance is $25\\,\\%$ for each birth, not zero."⟩,
    ⟨"Nhóm máu không quyết định tính cách. Không có bằng chứng khoa học nào cho thấy nhóm ABO quyết định tính cách của một người.", "Blood group does not decide personality. No scientific evidence shows that the ABO group determines a person's character."⟩]
  selfCheck := [
    { q := ⟨"Bố nhóm A mang $I^A i$ và mẹ nhóm B mang $I^B i$. Xác suất con nhóm O là bao nhiêu?", "A father of group A carries $I^A i$ and a mother of group B carries $I^B i$. What is the probability of an O child?"⟩,
      a := ⟨"Chỉ kiểu gen $ii$ cho nhóm O. Có bốn tổ hợp đều nhau, nên xác suất là $1/4 = 25\\,\\%$.", "Only $ii$ gives group O. There are four equally likely combinations, so the probability is $1/4 = 25\\,\\%$."⟩ },
    { q := ⟨"Bố có mắt nhìn màu bình thường, mẹ mang một alen mù màu đỏ và lục ẩn. Xác suất con trai bị mù màu là bao nhiêu?", "The father sees colour normally and the mother carries one hidden red-green colour-blindness allele. What is the probability that a son is colour-blind?"⟩,
      a := ⟨"Con trai nhận $X$ từ mẹ. Mẹ có một $X$ mang alen lặn và một $X$ bình thường, nên con trai nhận alen lặn với xác suất $1/2 = 50\\,\\%$, và khi đó bị mù màu.", "A son gets his $X$ from his mother. She has one $X$ with the recessive allele and one normal $X$, so a son receives the allele with probability $1/2 = 50\\,\\%$ and is then colour-blind."⟩ },
    { q := ⟨"Nếu tỉ lệ nam mù màu là $M = 5\\,\\%$, thì tỉ lệ nữ mù màu theo mô hình là bao nhiêu?", "If the share of colour-blind men is $M = 5\\,\\%$, what share of women is colour-blind in the model?"⟩,
      a := ⟨"Áp dụng $W = M^2/100 = 5^2/100 = 25/100 = 0.25\\,\\%$.", "Apply $W = M^2/100 = 5^2/100 = 25/100 = 0.25\\,\\%$."⟩ }]
  scene := {
    alt := ⟨"Hai bảng 3D gồm 400 nam và 400 nữ; hạt hồng là người mù màu theo mô hình, số hạt ở bảng nữ ít hơn hẳn.", "Two 3D boards of 400 men and 400 women; pink beads mark colour-blind people in the model, far fewer on the women's board."⟩
    altLong := ⟨"Hai bảng 3D, mỗi bảng 400 người: bảng trái là nam, bảng phải là nữ. Hạt hồng là người mù màu theo mô hình, làm tròn tới người gần nhất. Đồ thị cho thấy tỉ lệ nữ thấp hơn nhiều so với nam.", "Two 3D boards of 400 people each: the left is men, the right is women. Pink beads are colour-blind people in the model, rounded to the nearest person. A graph shows the share of women far below the share of men."⟩
    caption := ⟨"Kéo tỉ lệ nam $M$ từ $0$ đến $20\\,\\%$ để thấy tỉ lệ nữ $W = M^2/100$ tăng chậm hơn nhiều. Với $M = 8\\,\\%$, $W = 0.64\\,\\%$. Mô hình chỉ dùng một gen và giao phối ngẫu nhiên; hai bảng là minh họa.", "Drag the share of men $M$ from $0$ to $20\\,\\%$ to see the share of women $W = M^2/100$ rise much more slowly. At $M = 8\\,\\%$, $W = 0.64\\,\\%$. The model uses one gene and random mating; the boards are an illustration."⟩
    labels := [⟨"first", ⟨"Nam mù màu (%)", "Colour-blind men (%)"⟩⟩, ⟨"result", ⟨"Nữ mù màu (%)", "Colour-blind women (%)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.NhomMauVaDiTruyenLienKetGioiTinh
