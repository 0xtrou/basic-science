import Knowledge.Basic
namespace Knowledge.Data.TachChat
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }
private def ext (c : String) : Source := { subject := .hoa, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "tc-chung-cat", concept := "tach-chat",
    statement := ⟨"Chưng cất tách các chất lỏng có nhiệt độ sôi khác nhau.", "Distillation separates liquids whose boiling points differ."⟩,
    sources := [hoa 11] },
  { id := "tc-chiet", concept := "tach-chat",
    statement := ⟨"Chiết tách chất nhờ độ tan khác nhau trong hai chất lỏng không trộn lẫn.", "Extraction separates a substance by its different solubility in two immiscible liquids."⟩,
    sources := [hoa 11] },
  { id := "tc-sac-ky", concept := "tach-chat",
    statement := ⟨"Sắc ký tách chất nhờ mức bám khác nhau vào pha tĩnh khi dung môi chảy qua.", "Chromatography separates substances by their different degrees of sticking to a stationary phase as a solvent flows past."⟩,
    sources := [hoa 11] },
  { id := "tc-etanol", concept := "tach-chat",
    statement := ⟨"Etanol sôi ở $78.3\\,^\\circ\\mathrm{C}$ ở áp suất $1\\,\\mathrm{atm}$.", "Ethanol boils at $78.3\\,^\\circ\\mathrm{C}$ at a pressure of $1\\,\\mathrm{atm}$."⟩,
    quantity := some ⟨783, -1, "°C"⟩, sources := [hoa 11] },
  { id := "tc-chiet-2", concept := "tach-chat",
    statement := ⟨"Với $K = 3$ và hai lần chiết, mỗi lần dùng dung môi bằng thể tích nước, phần còn lại trong nước là $6.25\\%$.", "With $K = 3$ and two extractions, each using solvent equal in volume to the water, the amount left in the water is $6.25\\%$."⟩,
    quantity := some ⟨625, -2, "%"⟩,
    sources := [hoa 11] }
]

def lesson : Option Lesson := some {
  slug := "tach-chat"
  description := ⟨"Giải thích chưng cất, chiết và sắc ký tách hỗn hợp dựa vào khác biệt nào, vì sao chiết nhiều lần sạch hơn và giới hạn của chưng cất.", "Explain which difference distillation, extraction and chromatography use, why several extractions work better, and the limit of distillation."⟩
  lead := ⟨"Làm sao tách muối ra khỏi nước biển, tách dầu khỏi nước, hay tách các màu trong một nét mực? Mỗi cách đều dựa vào một khác biệt giữa các chất, và chọn đúng khác biệt là chìa khóa.", "How do you separate salt from sea water, oil from water, or the colours in one ink stroke? Each method uses one difference between substances, and choosing the right one is the key."⟩
  concepts := ["tach-chat"]
  core := [
    ⟨"Mỗi cách tách dựa vào một khác biệt: chưng cất dựa vào nhiệt độ sôi, chiết dựa vào độ tan trong hai chất lỏng không trộn lẫn, sắc ký dựa vào mức bám khác nhau vào pha tĩnh khi dung môi chảy qua.", "Each method uses one difference: distillation uses boiling points, extraction uses solubility in two immiscible liquids, and chromatography uses different sticking to a stationary phase as a solvent flows past."⟩,
    ⟨"Chiết nhiều lần bằng lượng dung môi nhỏ lấy được nhiều chất hơn một lần bằng lượng dung môi lớn: mỗi lần lấy đi một phần chất tan, nên lượng còn lại giảm theo cấp số nhân.", "Several extractions with small volumes remove more than one extraction with a large volume: each pass takes out part of the dissolved substance, so the amount left falls geometrically."⟩,
    ⟨"Chưng cất tách được các chất có nhiệt độ sôi khác nhau. Etanol sôi ở $78.3\\,^\\circ\\mathrm{C}$ dưới $1\\,\\mathrm{atm}$, thấp hơn nước, nên hơi bốc lên giàu etanol hơn chất lỏng.", "Distillation separates substances with different boiling points. Ethanol boils at $78.3\\,^\\circ\\mathrm{C}$ at $1\\,\\mathrm{atm}$, below water, so the vapour is richer in ethanol than the liquid."⟩,
    ⟨"Lọc chỉ tách được chất rắn không tan trong chất lỏng. Muốn lấy muối ăn từ nước biển phải làm bay hơi nước, còn chất tan ở lại.", "Filtration separates only solids that do not dissolve. To recover salt from sea water the water must evaporate, while the dissolved salt stays behind."⟩]
  sections := [
    { heading := ⟨"Chiết nhiều lần sạch hơn", "Several extractions beat one"⟩, paras := [
      ⟨"Chiết là đưa hỗn hợp vào một dung môi không trộn lẫn với nước, rồi tách lớp. Với hệ số phân bố $K$ (tỉ số nồng độ chất trong dung môi chiết so với trong nước) và số lần chiết $n$, nếu mỗi lần dùng dung môi mới có thể tích bằng nước, phần còn lại trong nước là $C_n = 100 \\times \\left(\\dfrac{1}{1+K}\\right)^{n}$, và với $K = 3$ thì $C_n = \\dfrac{100}{4^{n}}\\,\\%$. Trong đó $n$ là số lần chiết, $K$ là hệ số phân bố (không đơn vị) và $C_n$ là phần trăm chất còn lại trong nước.",
       "Extraction moves a mixture into a solvent that does not mix with water, then separates the layers. With partition coefficient $K$ (the ratio of its concentration in the solvent to that in water) and $n$ extractions, if each pass uses fresh solvent equal in volume to the water, the percentage left in the water is $C_n = 100 \\times \\left(\\dfrac{1}{1+K}\\right)^{n}$, which for $K = 3$ is $C_n = \\dfrac{100}{4^{n}}\\,\\%$. Here $n$ is the number of extractions, $K$ is the partition coefficient (dimensionless) and $C_n$ is the percentage left in the water."⟩,
      ⟨"Mô hình giả định $K = 3$ chỉ để minh họa, dung môi mới ở mỗi lần và không có hao hụt khi tách lớp. Với cùng tổng lượng dung môi $2V$, hai lần chiết cho kết quả tốt hơn hẳn một lần:",
       "The model takes $K = 3$ as an illustration, fresh solvent each time and no loss when separating the layers. With the same total solvent $2V$, two extractions do far better than one:"⟩],
      table := some {
        caption := ⟨"Cùng tổng dung môi $2V$, hai cách làm khác nhau", "Same total solvent $2V$, two different ways"⟩,
        header := [⟨"Cách làm", "Method"⟩, ⟨"Phần còn lại trong nước", "Left in the water"⟩],
        rows := [
          [⟨"Một lần, dung môi gấp đôi thể tích nước", "One extraction, solvent twice the water volume"⟩, ⟨"$\\dfrac{1}{1+6} \\approx 14.29\\%$", "$\\dfrac{1}{1+6} \\approx 14.29\\%$"⟩],
          [⟨"Hai lần, mỗi lần bằng thể tích nước", "Two extractions, each equal to the water volume"⟩, ⟨"$6.25\\%$", "$6.25\\%$"⟩]] } },
    { heading := ⟨"Chưng cất: dựa vào nhiệt độ sôi", "Distillation: boiling points"⟩, paras := [
      ⟨"Khi đun hỗn hợp, cả hai chất cùng bay hơi, nhưng hơi giàu chất dễ bay hơi hơn. Hơi được làm lạnh và ngưng tụ thành chất lỏng giàu chất đó hơn. Etanol sôi ở $78.3\\,^\\circ\\mathrm{C}$, còn nước sôi ở $100\\,^\\circ\\mathrm{C}$ ở $1\\,\\mathrm{atm}$, nên hơi đầu tiên giàu etanol hơn.",
       "When a mixture is heated, both substances evaporate, but the vapour is richer in the more volatile one. The vapour is cooled and condensed into a liquid richer in that substance. Ethanol boils at $78.3\\,^\\circ\\mathrm{C}$ and water at $100\\,^\\circ\\mathrm{C}$ at $1\\,\\mathrm{atm}$, so the first vapour is richer in ethanol."⟩,
      ⟨"Tuy vậy, chưng cất thông thường không cho cồn tinh khiết, dù lặp lại nhiều lần, vì hỗn hợp etanol và nước có điểm đẳng phí khoảng $95.6\\%$ etanol theo khối lượng. Bài này chỉ nêu giới hạn đó, không hướng dẫn chưng cất tại nhà.",
       "Still, ordinary distillation does not give pure ethanol, however often repeated, because ethanol and water form an azeotrope near $95.6\\%$ ethanol by mass. This lesson only states that limit and gives no home distillation instructions."⟩],
      table := some {
        caption := ⟨"Nhiệt độ sôi ở $1\\,\\mathrm{atm}$", "Boiling points at $1\\,\\mathrm{atm}$"⟩,
        header := [⟨"Chất", "Substance"⟩, ⟨"Nhiệt độ sôi (°C)", "Boiling point (°C)"⟩],
        rows := [
          [⟨"Etanol", "Ethanol"⟩, ⟨"$78.3$", "$78.3$"⟩],
          [⟨"Nước", "Water"⟩, ⟨"$100$", "$100$"⟩]] } },
    { heading := ⟨"Sắc ký: mực trên giấy", "Chromatography: ink on paper"⟩, paras := [
      ⟨"Khi dung môi chảy qua pha tĩnh như giấy, mỗi thành phần bám vào giấy ở một mức khác nhau, nên đi xa khác nhau và tách thành các vệt riêng. Chấm mực bút nhiều màu lên giấy thấm rồi nhúng mép giấy vào nước là một thí nghiệm sắc ký đơn giản.",
       "As a solvent moves through a stationary phase such as paper, each component sticks to it to a different degree, so the components travel different distances and separate into bands. Dotting multicolour ink on absorbent paper and dipping its edge in water is a simple chromatography demonstration."⟩] }
  ]
  confusions := [
    ⟨"Với cùng tổng lượng dung môi, chia thành nhiều lần ít thì tốt hơn một lần nhiều. Hai lần, mỗi lần bằng thể tích nước, còn $6.25\\%$; một lần với dung môi gấp đôi còn $14.29\\%$.", "With the same total solvent, several small extractions beat one large one. Two extractions, each equal to the water volume, leave $6.25\\%$; one extraction with twice the solvent leaves $14.29\\%$."⟩,
    ⟨"Lọc không tách được muối tan: muối ăn tan trong nước đi qua giấy lọc cùng nước. Muốn giữ lại muối phải làm bay hơi nước.", "Filtering cannot separate dissolved salt: table salt passes through the filter paper with the water. To keep the salt, the water must evaporate."⟩,
    ⟨"Chưng cất thông thường không cho cồn tinh khiết: hỗn hợp etanol và nước có điểm đẳng phí khoảng $95.6\\%$ etanol, tính theo khối lượng, nên dù lặp lại nhiều lần cũng không loại hết được nước.", "Ordinary distillation does not give pure ethanol: ethanol and water form an azeotrope near $95.6\\%$ ethanol, by mass, so repeating it any number of times cannot remove all the water."⟩]
  selfCheck := [
    { q := ⟨"Chiết $3$ lần, mỗi lần bằng thể tích nước, với $K = 3$. Còn lại bao nhiêu phần trăm chất trong nước?", "Three extractions, each equal in volume to the water, with $K = 3$. What percentage of the substance remains in the water?"⟩,
      a := ⟨"$100/4^3 = 1.5625\\%$.", "$100/4^3 = 1.5625\\%$."⟩ },
    { q := ⟨"Một lần chiết với dung môi bằng $3$ lần thể tích nước, $K = 3$. Còn lại bao nhiêu phần trăm chất trong nước?", "One extraction with solvent three times the water volume, $K = 3$. What percentage remains in the water?"⟩,
      a := ⟨"$\\dfrac{1}{1+9} = 10\\%$, vì $K \\times 3 = 9$.", "$\\dfrac{1}{1+9} = 10\\%$, because $K \\times 3 = 9$."⟩ },
    { q := ⟨"Vì sao khi chưng cất hỗn hợp etanol và nước, hơi đầu tiên giàu etanol hơn?", "Why is the first vapour richer in ethanol when an ethanol and water mixture is distilled?"⟩,
      a := ⟨"Etanol sôi ở $78.3\\,^\\circ\\mathrm{C}$, thấp hơn $100\\,^\\circ\\mathrm{C}$ của nước ở $1\\,\\mathrm{atm}$, nên dễ bay hơi hơn. Cả hai cùng bay hơi, nhưng tỉ lệ etanol trong hơi cao hơn trong chất lỏng.", "Ethanol boils at $78.3\\,^\\circ\\mathrm{C}$, below water's $100\\,^\\circ\\mathrm{C}$ at $1\\,\\mathrm{atm}$, so it is more volatile. Both evaporate, but the share of ethanol is higher in the vapour than in the liquid."⟩ }]
  scene := {
    alt := ⟨"Phễu xanh chứa 256 hạt: hạt cam còn trong nước, hạt hồng đã lấy ra; đồ thị phần trăm còn lại theo số lần chiết.", "A blue funnel with 256 beads: amber ones stay in the water, pink ones were removed; a graph shows percent left."⟩
    altLong := ⟨"Mô hình 3D có phễu xanh và 256 hạt. Khi tăng số lần chiết, số hạt cam (phần còn lại) giảm còn một phần tư sau mỗi lần; hạt hồng là phần đã lấy ra. Bên cạnh là đồ thị phần trăm còn lại theo n.", "The 3D model has a blue funnel and 256 beads. As extractions increase, the amber beads (what remains) fall to a quarter after each one; pink beads are what was removed. Beside it is a graph of percent left against n."⟩
    caption := ⟨"Kéo số lần chiết $n$ từ $0$ đến $6$ để thấy phần còn lại giảm $4$ lần sau mỗi lần; tại $n = 2$, $100/4^2 = 6.25\\%$. Mô hình minh họa với $K = 3$ và thể tích dung môi bằng thể tích nước; phễu và hạt chỉ là hình minh họa.", "Drag the number of extractions $n$ from $0$ to $6$ to see the amount left fall fourfold each time; at $n = 2$, $100/4^2 = 6.25\\%$. The model is illustrative, with $K = 3$ and solvent volume equal to the water volume; the funnel and beads are illustrations."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"Còn lại (%)", "Left behind (%)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.TachChat
