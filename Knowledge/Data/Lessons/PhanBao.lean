import Knowledge.Basic
namespace Knowledge.Data.PhanBao
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }

def facts : List Fact := [
  { id := "pb-nguoi-2n", concept := "nhiem-sac-the",
    statement := ⟨"Tế bào cơ thể người có $46$ nhiễm sắc thể ($2n = 46$), thành $23$ cặp.",
                  "Human body cells have $46$ chromosomes ($2n = 46$), arranged in $23$ pairs."⟩,
    quantity := some ⟨46, 0, ""⟩, sources := [sinh 9] },
  { id := "pb-nguoi-n", concept := "nhiem-sac-the",
    statement := ⟨"Giao tử người (trứng, tinh trùng) chỉ có $23$ nhiễm sắc thể ($n = 23$).",
                  "Human gametes (eggs and sperm) carry only $23$ chromosomes ($n = 23$)."⟩,
    quantity := some ⟨23, 0, ""⟩, sources := [sinh 9] },
  { id := "pb-ruoi-giam", concept := "nhiem-sac-the",
    statement := ⟨"Ruồi giấm có $2n = 8$.",
                  "Fruit flies have $2n = 8$."⟩,
    quantity := some ⟨8, 0, ""⟩, sources := [sinh 9] },
  { id := "pb-dau-ha-lan", concept := "nhiem-sac-the",
    statement := ⟨"Đậu Hà Lan có $2n = 14$.",
                  "Garden peas have $2n = 14$."⟩,
    quantity := some ⟨14, 0, ""⟩, sources := [sinh 9] },
  { id := "pb-ngo", concept := "nhiem-sac-the",
    statement := ⟨"Ngô có $2n = 20$.",
                  "Maize has $2n = 20$."⟩,
    quantity := some ⟨20, 0, ""⟩, sources := [sinh 9] },
  { id := "pb-tinh-tinh", concept := "nhiem-sac-the",
    statement := ⟨"Tinh tinh có $2n = 48$.",
                  "Chimpanzees have $2n = 48$."⟩,
    quantity := some ⟨48, 0, ""⟩, sources := [sinh 9] },
  { id := "pb-ga", concept := "nhiem-sac-the",
    statement := ⟨"Gà có $2n = 78$.",
                  "Chickens have $2n = 78$."⟩,
    quantity := some ⟨78, 0, ""⟩, sources := [sinh 9] },
  { id := "pb-nguyen-phan", concept := "phan-bao",
    statement := ⟨"Nguyên phân: $1$ tế bào mẹ ($2n$) cho $2$ tế bào con giống hệt nhau ($2n$).",
                  "Mitosis: $1$ parent cell ($2n$) gives $2$ identical daughter cells ($2n$)."⟩,
    quantity := some ⟨2, 0, ""⟩, sources := [sinh 9] },
  { id := "pb-giam-phan", concept := "phan-bao",
    statement := ⟨"Giảm phân: $1$ tế bào mẹ ($2n$) cho $4$ tế bào con, mỗi tế bào chỉ có $n$ nhiễm sắc thể.",
                  "Meiosis: $1$ parent cell ($2n$) gives $4$ daughter cells, each with only $n$ chromosomes."⟩,
    quantity := some ⟨4, 0, ""⟩, sources := [sinh 9] },
  { id := "pb-ky", concept := "phan-bao",
    statement := ⟨"Nguyên phân có bốn kì: kì đầu, kì giữa, kì sau, kì cuối (nhiễm sắc thể nhân đôi trước đó ở kì trung gian).",
                  "Mitosis has four phases: prophase, metaphase, anaphase and telophase (the chromosomes were copied earlier, in interphase)."⟩,
    quantity := some ⟨4, 0, ""⟩, sources := [sinh 9] }]

def lesson : Option Lesson := some {
  slug := "phan-bao"
  description := ⟨"Sau n lần nguyên phân, một tế bào thành 2ⁿ tế bào; giảm phân tạo giao tử chỉ mang một nửa nhiễm sắc thể.", "After n rounds of mitosis one cell becomes 2ⁿ cells; meiosis makes gametes with half the chromosomes."⟩
  lead := ⟨"Cơ thể bắt đầu từ một hợp tử duy nhất và lớn lên nhờ nguyên phân. Nhưng vì sao con cái không bao giờ giống hệt bố mẹ, dù đều được tạo nên bằng cách tế bào chia đôi?", "A body starts as one fertilised cell and grows by mitosis. Why are children never exact copies of their parents, when both are made by cell division?"⟩
  concepts := ["nhiem-sac-the", "phan-bao"]
  core := [
    ⟨"Nhiễm sắc thể là ADN cuộn cùng prôtêin; mỗi loài có bộ $2n$ riêng, như người $2n = 46$ và ruồi giấm $2n = 8$. Số nhiễm sắc thể không cho biết loài nào tiến hóa hơn.", "Chromosomes are DNA wound around protein; each species has its own $2n$, such as $2n = 46$ in humans and $2n = 8$ in fruit flies. The chromosome count does not show which species is more evolved."⟩,
    ⟨"**Nguyên phân**: $1$ tế bào $2n$ cho $2$ tế bào $2n$ giống hệt, dùng để lớn lên và thay thế tế bào cũ. Sau $n$ lần, số tế bào là $2^n$.", "**Mitosis**: $1$ cell ($2n$) gives $2$ identical cells ($2n$), used for growth and replacement. After $n$ rounds the count is $2^n$."⟩,
    ⟨"**Giảm phân**: $1$ tế bào $2n$ cho $4$ tế bào con $n$ (ở nam thành $4$ tinh trùng; ở nữ chỉ $1$ thành trứng); thụ tinh ghép hai giao tử $n$ lại thành $2n$.", "**Meiosis**: $1$ cell ($2n$) gives $4$ cells with $n$ (in males four sperm; in females only one becomes an egg); fertilisation joins two gametes ($n$) back into $2n$."⟩,
    ⟨"Mỗi cặp nhiễm sắc thể phân li độc lập, nên một người có thể tạo khoảng $2^{23} \\approx 8.4$ triệu loại giao tử, chưa kể trao đổi chéo.", "Each chromosome pair segregates independently, so one person can make about $2^{23} \\approx 8.4$ million kinds of gamete, before counting crossing over."⟩]
  sections := [
    { heading := ⟨"Nguyên phân: từ một thành hai, rồi thành nhiều", "Mitosis: one becomes two, then many"⟩, paras := [
      ⟨"Nguyên phân chia một tế bào thành hai tế bào giống hệt. Nếu mọi tế bào đều chia đều đặn và không chết, số tế bào sau $n$ lần nguyên phân từ một tế bào là:", "Mitosis splits one cell into two identical cells. If every cell divides on schedule and none die, the number of cells after $n$ rounds of mitosis from one cell is:"⟩,
      ⟨"$N = 2^{n}$", "$N = 2^{n}$"⟩,
      ⟨"Trong đó $N$ là số tế bào, $n$ là số lần nguyên phân (số nguyên không âm). Mô hình giả định không có tế bào nào chết và mọi tế bào chia cùng nhịp; thực tế tế bào lớn lên giữa các lần chia và có lúc ngừng chia. Ví dụ: với $n = 5$, $N = 2^5 = 32$ tế bào.", "Here $N$ is the number of cells and $n$ the number of mitotic rounds (a non-negative whole number). The model assumes no cell dies and all cells divide in step; real cells grow between divisions and sometimes stop dividing. Example: with $n = 5$, $N = 2^5 = 32$ cells."⟩] },
    { heading := ⟨"Bộ nhiễm sắc thể của các loài", "Chromosome sets of different species"⟩, paras := [
      ⟨"Số nhiễm sắc thể trong tế bào cơ thể (bộ $2n$) khác nhau giữa các loài. Gà có nhiều nhiễm sắc thể hơn người, nhưng điều đó không có nghĩa gà tiến hóa hơn.", "The chromosome count in body cells ($2n$) differs between species. Chickens have more chromosomes than humans, but that does not make chickens more evolved."⟩],
      table := some {
        caption := ⟨"Bộ nhiễm sắc thể $2n$ của một số loài", "Diploid chromosome number $2n$ of some species"⟩
        header := [⟨"Loài", "Species"⟩, ⟨"$2n$", "$2n$"⟩]
        rows := [
          [⟨"Ruồi giấm", "Fruit fly"⟩, .both "$8$"],
          [⟨"Đậu Hà Lan", "Garden pea"⟩, .both "$14$"],
          [⟨"Ngô", "Maize"⟩, .both "$20$"],
          [⟨"Người", "Human"⟩, .both "$46$"],
          [⟨"Tinh tinh", "Chimpanzee"⟩, .both "$48$"],
          [⟨"Gà", "Chicken"⟩, .both "$78$"]
        ]
      } },
    { heading := ⟨"Giảm phân: giảm một nửa", "Meiosis: halving the set"⟩, paras := [
      ⟨"Giảm phân tạo giao tử mang bộ $n$. Các cặp nhiễm sắc thể tương đồng, một từ bố và một từ mẹ, xếp cạnh nhau rồi tách ra, mỗi giao tử nhận một chiếc từ mỗi cặp. Khi thụ tinh, hai giao tử $n$ ghép thành $2n$.", "Meiosis makes gametes with one set, $n$. Homologous pairs, one from each parent, line up and separate, so each gamete gets one chromosome from every pair. At fertilisation two sets of $n$ join to make $2n$."⟩] },
    { heading := ⟨"Vì sao con không giống hệt bố mẹ", "Why children are not exact copies"⟩, paras := [
      ⟨"Với $23$ cặp nhiễm sắc thể, mỗi cặp phân li độc lập và có hai khả năng, nên số tổ hợp giao tử là $2^{23} = 8\\,388\\,608$, khoảng $8.4$ triệu. Đó là một nguồn của sự đa dạng, bên cạnh trao đổi chéo và đột biến.", "With $23$ chromosome pairs, each assorting independently in two ways, the number of gamete combinations is $2^{23} = 8\\,388\\,608$, about $8.4$ million. That is one source of variety, alongside crossing over and mutation."⟩] }]
  confusions := [
    ⟨"$n$ và $2n$ khác nhau: $n$ là số nhiễm sắc thể trong một bộ, còn $2n$ là hai bộ, một từ bố và một từ mẹ.", "$n$ and $2n$ differ: $n$ is one set of chromosomes, while $2n$ is two sets, one from each parent."⟩,
    ⟨"Giảm phân không làm mất gen: nó chia các cặp nhiễm sắc thể ngẫu nhiên, nên mỗi giao tử vẫn nhận một chiếc từ mỗi cặp.", "Meiosis does not lose genes: it separates chromosome pairs at random, so each gamete still gets one chromosome from every pair."⟩,
    ⟨"Nhiễm sắc thể giới tính XX hay XY chỉ là một cặp trong $23$ cặp của người.", "The sex chromosomes, XX or XY, are only one pair among the $23$ pairs in humans."⟩]
  selfCheck := [
    { q := ⟨"Tế bào da người có bao nhiêu nhiễm sắc thể, và tinh trùng có bao nhiêu?", "How many chromosomes does a human skin cell have, and how many does a sperm cell have?"⟩, a := ⟨"Tế bào da là tế bào $2n$ nên có $46$; tinh trùng là giao tử $n$ nên có $23$.", "A skin cell is $2n$, so $46$; a sperm cell is a gamete with $n$, so $23$."⟩ },
    { q := ⟨"Đậu Hà Lan có $2n = 14$. Nếu chỉ tính sự phân li độc lập của các cặp nhiễm sắc thể, cây tạo được bao nhiêu loại giao tử?", "Garden peas have $2n = 14$. Counting only independent assortment of the chromosome pairs, how many kinds of gamete can a plant make?"⟩, a := ⟨"Có $7$ cặp, mỗi cặp cho $2$ khả năng, nên $2^7 = 128$ loại giao tử.", "There are $7$ pairs, each with $2$ options, so $2^7 = 128$ kinds of gamete."⟩ },
    { q := ⟨"Sau hai lần nguyên phân liên tiếp từ một tế bào, có bao nhiêu tế bào?", "After two rounds of mitosis in a row from one cell, how many cells are there?"⟩, a := ⟨"$N = 2^2 = 4$ tế bào.", "$N = 2^2 = 4$ cells."⟩ }]
  scene := {
    alt := ⟨"Các hạt xen kẽ cam và xanh là tế bào; số hạt tăng gấp đôi sau mỗi lần nguyên phân, cạnh đồ thị 2ⁿ.", "Amber and cyan beads are cells; the count doubles with each mitosis, beside a graph of 2ⁿ."⟩
    altLong := ⟨"Mỗi hạt là một tế bào, xếp thành khối cầu; số hạt tăng gấp đôi theo n từ 0 đến 10. Đồ thị 2ⁿ theo n chỉ điểm đang chọn.", "Each bead is one cell in a ball; the count doubles with n from 0 to 10. A graph of 2ⁿ against n marks the chosen point."⟩
    caption := ⟨"Kéo $n$ từ $0$ đến $10$ để xem số tế bào tăng gấp đôi; ví dụ $n = 5$ cho $N = 32$ tế bào. Mô hình không tính tế bào chết và kích thước tế bào; khối cầu chỉ minh họa.", "Drag $n$ from $0$ to $10$ to watch the cell count double; example $n = 5$ gives $N = 32$ cells. The model ignores cell death and cell size; the sphere is illustrative."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"Số tế bào", "Cells"⟩⟩]
  }
}
end Knowledge.Data.PhanBao
