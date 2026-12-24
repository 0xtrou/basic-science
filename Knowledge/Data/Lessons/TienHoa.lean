import Knowledge.Basic
namespace Knowledge.Data.TienHoa
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

/-- Facts of lesson `tien-hoa`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "tv-hardy-weinberg", concept := "di-truyen-quan-the",
    statement := ⟨"Định luật Hácđi–Vanbéc: với alen có tần số $p$ và $q = 1 - p$, quần thể ngẫu phối có tỉ lệ kiểu gen $p^2 + 2pq + q^2 = 1$, và tỉ lệ này không đổi qua các thế hệ nếu không có chọn lọc, đột biến, di nhập, và quần thể đủ lớn.",
                  "Hardy–Weinberg law: for an allele with frequency $p$ and $q = 1 - p$, a randomly mating population has genotype shares $p^2 + 2pq + q^2 = 1$, which stay constant across generations if there is no selection, mutation or migration and the population is large."⟩,
    sources := [sinh 12] },
  { id := "tv-xo-nang", concept := "di-truyen-quan-the",
    statement := ⟨"Bệnh xơ nang do alen lặn gặp ở khoảng $1$ trong $2500$ trẻ sinh ra ở người châu Âu ($q^2 = 4 \\times 10^{-4}$).",
                  "Cystic fibrosis, caused by a recessive allele, occurs in about $1$ in $2500$ newborns of European ancestry ($q^2 = 4 \\times 10^{-4}$)."⟩,
    quantity := some ⟨4, -4, ""⟩,
    sources := [ext "Strachan, T. and Read, A. P. (2018). Human Molecular Genetics, 5th ed. CRC Press."] },
  { id := "tv-nguoi-tinh-tinh", concept := "bang-chung-tien-hoa",
    statement := ⟨"Ở những đoạn ADN so sánh được từng chữ, người và tinh tinh giống nhau khoảng $98.7\\%$ (tính cả đoạn thêm, mất thì thấp hơn).",
                  "In the DNA stretches that can be compared letter by letter, humans and chimpanzees are about $98.7\\%$ identical (less if insertions and deletions are counted)."⟩,
    quantity := some ⟨987, -1, "%"⟩,
    sources := [sinh 12] },
  { id := "tv-tuoi-trai-dat", concept := "bang-chung-tien-hoa",
    statement := ⟨"Trái Đất hình thành cách đây khoảng $4.54$ tỉ năm.",
                  "Earth formed about $4.54$ billion years ago."⟩,
    quantity := some ⟨454, 7, "y"⟩,
    sources := [sinh 12] },
  { id := "tv-su-song-dau-tien", concept := "bang-chung-tien-hoa",
    statement := ⟨"Những dấu vết sự sống sớm nhất cách đây khoảng $3.5$ tỉ năm.",
                  "The earliest traces of life are about $3.5$ billion years old."⟩,
    quantity := some ⟨35, 8, "y"⟩,
    sources := [sinh 12] },
  { id := "tv-homo-sapiens", concept := "bang-chung-tien-hoa",
    statement := ⟨"Hóa thạch người hiện đại (Homo sapiens) cổ nhất tìm thấy cách đây khoảng $300\\,000$ năm.",
                  "The oldest fossils of anatomically modern humans (Homo sapiens) found so far are about $300\\,000$ years old."⟩,
    quantity := some ⟨3, 5, "y"⟩,
    sources := [ext "Hublin, J.-J. et al. (2017). New fossils from Jebel Irhoud, Morocco and the pan-African origin of Homo sapiens. Nature 546, 289-292."] },
  { id := "tv-chon-loc", concept := "chon-loc-tu-nhien",
    statement := ⟨"Chọn lọc tự nhiên: các cá thể mang biến dị di truyền thích nghi hơn thì sống sót và sinh sản nhiều hơn, nên tần số alen thuận lợi tăng dần qua các thế hệ.",
                  "Natural selection: individuals with heritable traits that suit the environment better survive and reproduce more, so favourable allele frequencies rise over generations."⟩,
    sources := [sinh 12] }]

def lesson : Option Lesson := some {
  slug := "tien-hoa"
  description := ⟨"Tần số alen lặn gây chết giảm qua các thế hệ theo công thức q_n = q_0/(1 + n·q_0) khi chọn lọc loại bỏ kiểu gen đồng hợp.", "How the frequency of a lethal recessive allele falls over generations as q_n = q_0/(1 + n·q_0) when selection removes homozygotes."⟩
  lead := ⟨"Một bệnh do gen lặn gây tử vong khi người mang hai bản sao vẫn còn tồn tại trong dân cư qua nhiều thế hệ. Vì sao chọn lọc loại bỏ nó chậm đến vậy?", "A recessive disease that kills people carrying two copies still persists in human populations for many generations. Why does selection remove it so slowly?"⟩
  concepts := ["chon-loc-tu-nhien", "di-truyen-quan-the", "bang-chung-tien-hoa"]
  core := [
    ⟨"Biến dị di truyền do đột biến và tổ hợp gen cung cấp nguyên liệu; chọn lọc tự nhiên giữ lại kiểu hình thích nghi hơn và làm thay đổi tần số alen.", "Heritable variation from mutation and gene shuffling supplies raw material; natural selection keeps better-adapted types and shifts allele frequencies."⟩,
    ⟨"Tiến hóa là sự thay đổi tần số alen trong quần thể qua các thế hệ, không phải sự biến đổi của từng cá thể.", "Evolution is a change in allele frequencies in a population over generations, not a change within one individual."⟩,
    ⟨"Nếu không có lực tác động, định luật Hácđi–Vanbéc giữ tần số alen không đổi, nên đó là mốc để đo tiến hóa.", "With no forces acting, Hardy–Weinberg keeps allele frequencies constant, which makes it a baseline for measuring evolution."⟩,
    ⟨"Bằng chứng tiến hóa gồm hóa thạch, so sánh ADN (người và tinh tinh giống nhau khoảng $98.7\\%$ ở những đoạn so sánh được từng chữ) và thang thời gian: Trái Đất khoảng $4.54$ tỉ năm, sự sống khoảng $3.5$ tỉ năm.", "Evidence includes fossils, DNA comparison (humans and chimpanzees are about $98.7\\%$ identical in stretches comparable letter by letter) and a timescale: Earth about $4.54$ billion years, life about $3.5$ billion years."⟩]
  sections := [
    { heading := ⟨"Alen lặn gây chết và công thức", "A lethal recessive allele and the formula"⟩, paras := [
      ⟨"Xét một alen lặn $a$ gây chết khi ở dạng đồng hợp $aa$, trong một quần thể rất lớn giao phối ngẫu nhiên, với tần số alen lặn ban đầu $q_0 = 0.5$. Mỗi thế hệ, mọi cá thể $aa$ (chiếm $q^2$) chết trước khi sinh sản, nên tần số alen lặn còn lại là $q' = q/(1 + q)$. Sau $n$ thế hệ:", "Consider a recessive allele $a$ that kills homozygotes $aa$, in a very large randomly mating population with starting recessive frequency $q_0 = 0.5$. Each generation all $aa$ individuals (a share $q^2$) die before reproducing, so the recessive frequency left is $q' = q/(1 + q)$. After $n$ generations:"⟩,
      ⟨"$q_n = \\dfrac{q_0}{1 + n\\,q_0}$", "$q_n = \\dfrac{q_0}{1 + n\\,q_0}$"⟩,
      ⟨"Trong đó $q_n$ là tần số alen lặn sau $n$ thế hệ (không có đơn vị), $n$ là số thế hệ (số nguyên) và $q_0$ là tần số ban đầu. Mô hình giả định không có đột biến, không di nhập, không có chọn lọc nào khác, các thế hệ không chồng lấn, và quần thể đủ lớn để không có phiêu bạt di truyền.", "Here $q_n$ is the recessive frequency after $n$ generations (no unit), $n$ is the number of generations (a whole number) and $q_0$ is the starting frequency. The model assumes no mutation, no migration, no other selection, non-overlapping generations, and a population large enough to avoid genetic drift."⟩,
      ⟨"Ví dụ: với $q_0 = 0.5$ và $n = 2$, $q_2 = \\dfrac{0.5}{1 + 2 \\times 0.5} = \\dfrac{0.5}{2} = 0.25$. Chỉ trong hai thế hệ, tần số alen gây chết đã giảm một nửa.", "Example: with $q_0 = 0.5$ and $n = 2$, $q_2 = \\dfrac{0.5}{1 + 2 \\times 0.5} = \\dfrac{0.5}{2} = 0.25$. In just two generations, the lethal allele's frequency has halved."⟩] },
    { heading := ⟨"Tần số giảm chậm dần", "The decline slows down"⟩, paras := [
      ⟨"Tần số không giảm đều. Khi $q$ còn lớn, nhiều cá thể $aa$ bị loại; khi $q$ đã nhỏ, $q^2$ càng nhỏ nên việc loại bỏ chậm lại. Với $n$ lớn, $q_n \\approx 1/n$: một alen gây chết hiếm vẫn có thể tồn tại rất lâu trong quần thể.", "The frequency does not fall at a steady rate. While $q$ is large, many $aa$ individuals are removed; once $q$ is small, $q^2$ is tiny and removal slows. For large $n$, $q_n \\approx 1/n$, so a rare lethal allele can persist for a very long time."⟩] },
    { heading := ⟨"Hácđi–Vanbéc và người mang gen", "Hardy–Weinberg and carriers"⟩, paras := [
      ⟨"Nếu không có chọn lọc, đột biến hay di nhập, tần số alen và kiểu gen giữ nguyên qua các thế hệ, với tỉ lệ $p^2 + 2pq + q^2 = 1$. Với bệnh xơ nang, $q^2 = 4 \\times 10^{-4}$ nên $q = 0.02$. Tỉ lệ người mang một alen (dị hợp) là $2pq = 2 \\times 0.98 \\times 0.02 \\approx 0.039$, tức khoảng $1$ trong $25$ người. Cách alen được truyền từ bố mẹ sang con, xem [ADN và quy luật di truyền](lesson:adn-di-truyen).", "Without selection, mutation or migration, allele and genotype frequencies stay fixed across generations, with $p^2 + 2pq + q^2 = 1$. For cystic fibrosis, $q^2 = 4 \\times 10^{-4}$, so $q = 0.02$. The share of carriers (heterozygotes) is $2pq = 2 \\times 0.98 \\times 0.02 \\approx 0.039$, about $1$ in $25$ people. For how alleles are passed on, see [DNA and heredity](lesson:adn-di-truyen)."⟩] },
    { heading := ⟨"Phiêu bạt di truyền và bằng chứng", "Genetic drift and the evidence"⟩, paras := [
      ⟨"Trong quần thể nhỏ, tần số alen còn thay đổi ngẫu nhiên giữa các thế hệ, gọi là phiêu bạt di truyền. Alen có thể mất hẳn hoặc cố định mà không cần lợi hay hại. Bằng chứng về nguồn gốc chung đến từ hóa thạch, ADN và thang thời gian: hóa thạch người hiện đại cổ nhất tìm được có tuổi khoảng $300\\,000$ năm.", "In a small population, allele frequencies also change by chance from one generation to the next; this is genetic drift. An allele can disappear or become fixed without any advantage or harm. Evidence of common ancestry comes from fossils, DNA and a timescale: the oldest modern human fossils found so far are about $300\\,000$ years old."⟩] }]
  confusions := [
    ⟨"Chọn lọc không có mục đích: nó chỉ giữ lại những gì đang hợp với môi trường lúc đó.", "Selection has no goal: it simply keeps what suits the environment at the time."⟩,
    ⟨"Cá thể không tiến hóa trong đời mình; quần thể mới thay đổi tần số alen qua các thế hệ.", "An individual does not evolve during its lifetime; populations change allele frequencies across generations."⟩,
    ⟨"Người không “từ khỉ mà ra”: người và tinh tinh có chung tổ tiên sống cách đây khoảng vài triệu năm.", "Humans did not come “from monkeys”: humans and chimpanzees share an ancestor who lived a few million years ago."⟩]
  selfCheck := [
    { q := ⟨"Nếu $q = 0.1$, tỉ lệ người mang gen dị hợp $2pq$ bằng bao nhiêu?", "If $q = 0.1$, what is the carrier share $2pq$?"⟩,
      a := ⟨"$p = 0.9$, nên $2pq = 2 \\times 0.9 \\times 0.1 = 0.18$, tức $18\\%$.", "$p = 0.9$, so $2pq = 2 \\times 0.9 \\times 0.1 = 0.18$, that is $18\\%$."⟩ },
    { q := ⟨"Với $q_0 = 0.5$, tần số alen lặn gây chết sau $10$ thế hệ là bao nhiêu?", "With $q_0 = 0.5$, what is the lethal recessive frequency after $10$ generations?"⟩,
      a := ⟨"$q_{10} = \\dfrac{0.5}{1 + 10 \\times 0.5} = \\dfrac{0.5}{6} \\approx 0.083$.", "$q_{10} = \\dfrac{0.5}{1 + 10 \\times 0.5} = \\dfrac{0.5}{6} \\approx 0.083$."⟩ },
    { q := ⟨"Trong quần thể nhỏ, tần số alen thay đổi mạnh hay yếu giữa các thế hệ, và vì sao?", "In a small population, do allele frequencies change strongly or weakly between generations, and why?"⟩,
      a := ⟨"Mạnh hơn, vì phiêu bạt di truyền phụ thuộc số cá thể: trong quần thể nhỏ, may rủi đóng vai trò lớn hơn.", "More strongly, because drift depends on population size: in a small population chance plays a bigger role."⟩ }]
  scene := {
    alt := ⟨"Một trăm hạt, hạt cam là alen lặn; đồ thị q giảm theo số thế hệ n, lúc đầu nhanh rồi chậm dần.", "A hundred beads, amber for the recessive allele, with a graph of q falling over generations n, fast at first then slower."⟩
    altLong := ⟨"Trên bàn là lưới 10 × 10 hạt, mỗi hạt là một bản sao của gen: cam là alen lặn q, xanh là alen trội p. Số hạt cam thay đổi theo giá trị hiện tại. Đồ thị đường cong vẽ q theo số thế hệ n từ 0 đến 20, với điểm đánh dấu tại thế hệ đang chọn.", "A 10 by 10 grid of beads sits on the table, each bead a copy of the gene: amber is the recessive allele q, blue the dominant allele p. The number of amber beads follows the current value. A curve plots q against generation n from 0 to 20, with a marker at the chosen generation."⟩
    caption := ⟨"Kéo $n$ từ $0$ đến $20$ thế hệ để thấy $q_n = 0.5/(1 + 0.5\\,n)$ giảm; ví dụ $n = 2$ cho $q = 0.25$. Mô hình giả định alen lặn gây chết khi đồng hợp, quần thể rất lớn và giao phối ngẫu nhiên. Lưới hạt chỉ là mẫu minh họa, không theo tỉ lệ.", "Drag $n$ from $0$ to $20$ generations to watch $q_n = 0.5/(1 + 0.5\\,n)$ fall; for example $n = 2$ gives $q = 0.25$. The model assumes the recessive allele kills homozygotes and the population is very large and randomly mating. The bead grid is a sample for illustration, not to scale."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"q", "q"⟩⟩]
    data := []
  }
}
end Knowledge.Data.TienHoa
