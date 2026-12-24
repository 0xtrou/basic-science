import Knowledge.Basic
namespace Knowledge.Data.DaDangSinhHoc
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "dd-ba-muc", concept := "da-dang-sinh-hoc",
    statement := ⟨"Đa dạng sinh học gồm đa dạng nguồn gen, đa dạng loài và đa dạng hệ sinh thái.", "Biodiversity includes genetic diversity, species diversity and ecosystem diversity."⟩,
    quantity := some ⟨3, 0, ""⟩,
    sources := [sinh 9] },
  { id := "dd-loai-dien-tich", concept := "da-dang-sinh-hoc",
    statement := ⟨"Số loài tăng theo diện tích gần với quy luật $S = cA^z$.", "The number of species rises with area close to the law $S = cA^z$."⟩,
    sources := [ext "Arrhenius, O. (1921). Species and area. Journal of Ecology 9(1), 95-99."] },
  { id := "dd-10", concept := "da-dang-sinh-hoc",
    statement := ⟨"Với $z = 0.25$, còn $10\\%$ diện tích thì còn khoảng $56\\%$ số loài.", "With $z = 0.25$, $10\\%$ of the area keeps about $56\\%$ of the species."⟩,
    quantity := some ⟨56, 0, "%"⟩,
    sources := [ext "Arrhenius, O. (1921). Species and area. Journal of Ecology 9(1), 95-99."] },
  { id := "dd-tranh-luan", concept := "da-dang-sinh-hoc",
    statement := ⟨"Một nghiên cứu năm 2011 lập luận rằng cách suy ngược từ quan hệ loài và diện tích ước lượng quá cao tốc độ tuyệt chủng do mất nơi sống.", "A 2011 study argued that inferring extinction from the species-area relationship overestimates extinction rates from habitat loss."⟩,
    sources := [ext "He, F. and Hubbell, S. P. (2011). Species-area relationships always overestimate extinction rates from habitat loss. Nature 473, 368-371."] },
  { id := "dd-nguyen-nhan", concept := "da-dang-sinh-hoc",
    statement := ⟨"Trên đất liền, thay đổi cách sử dụng đất là tác động trực tiếp lớn nhất lên thiên nhiên từ năm 1970.", "On land, changes in how land is used have been the largest direct pressure on nature since 1970."⟩,
    sources := [ext "IPBES (2019). Global Assessment Report on Biodiversity and Ecosystem Services."] }
]

def lesson : Option Lesson := some {
  slug := "da-dang-sinh-hoc"
  description := ⟨"Giải thích quy luật loài và diện tích, vì sao mất rừng không làm mất ngay tỉ lệ loài tương ứng và vì sao bảo tồn còn cần đa dạng gen.", "Explain the species-area rule, why losing forest does not at once remove a matching share of species, and why conservation also needs genetic diversity."⟩
  lead := ⟨"Nếu một khu rừng bị mất chín phần mười diện tích, có phải chín phần mười số loài cũng biến mất theo không? Mô hình đơn giản cho một câu trả lời khác, và cũng cho thấy vì sao câu trả lời đó còn gây tranh cãi.", "If a forest loses nine-tenths of its area, do nine-tenths of its species disappear too? A simple model gives a different answer, and that answer is still debated."⟩
  concepts := ["da-dang-sinh-hoc"]
  core := [
    ⟨"Đa dạng sinh học có ba tầng: đa dạng nguồn gen, đa dạng loài và đa dạng hệ sinh thái.", "Biodiversity has three levels: genetic diversity, species diversity and ecosystem diversity."⟩,
    ⟨"Số loài tăng theo diện tích theo quy luật gần đúng $S = cA^z$, nên khi diện tích giảm, số loài giảm chậm hơn tỉ lệ diện tích.", "Species number rises with area by the approximate law $S = cA^z$, so when area shrinks, species fall more slowly than the area does."⟩,
    ⟨"Với $z = 0.25$, còn $10\\%$ diện tích thì còn khoảng $56\\%$ số loài; còn một nửa diện tích thì còn khoảng $84\\%$ số loài.", "With $z = 0.25$, $10\\%$ of the area keeps about $56\\%$ of the species, and half the area keeps about $84\\%$."⟩,
    ⟨"Mất môi trường sống có thể để lại nợ tuyệt chủng: nhiều loài còn sống nhưng quần thể quá nhỏ để tồn tại lâu dài. Món nợ này lớn đến đâu vẫn còn tranh luận.", "Habitat loss can leave an extinction debt: many species are still alive, but their populations are too small to last. How large this debt is remains debated."⟩]
  sections := [
    { heading := ⟨"Quy luật loài và diện tích", "The species-area rule"⟩, paras := [
      ⟨"Số loài ở một vùng thường tăng khi diện tích tăng, theo dạng gần đúng của quy luật lũy thừa. Khi rừng còn lại một phần, mô hình dùng dạng sau, với phần trăm diện tích và phần trăm số loài:",
       "The number of species in an area usually rises with the area, roughly following a power law. When only part of a forest remains, the model uses this form, with percentages of area and species:"⟩,
      ⟨"$S = 100\\left(\\dfrac{A}{100}\\right)^{0.25}$", "$S = 100\\left(\\dfrac{A}{100}\\right)^{0.25}$"⟩,
      ⟨"Trong đó $A$ là phần trăm diện tích rừng còn lại, $S$ là phần trăm số loài còn giữ được trong dài hạn, và $0.25$ là số mũ $z$ chọn để minh họa. Mô hình giả định quy luật lũy thừa đúng trong khoảng diện tích đang xét. Giá trị $z$ thay đổi theo nơi chốn, và phương pháp này còn gây tranh cãi.",
       "Here $A$ is the percentage of forest area left, $S$ is the percentage of species expected to remain in the long run, and $0.25$ is an illustrative exponent $z$. The model assumes the power law holds across the range of areas considered. The value of $z$ varies from place to place, and the method is disputed."⟩,
      ⟨"Ví dụ: với $A = 10$, $S = 100 \\times (0.1)^{0.25} \\approx 56.2341$, tức khoảng $56\\%$ số loài còn lại.",
       "Example: with $A = 10$, $S = 100 \\times (0.1)^{0.25} \\approx 56.2341$, about $56\\%$ of species remaining."⟩] },
    { heading := ⟨"Mảnh rừng cuối cùng quan trọng hơn", "The last patches matter most"⟩, paras := [
      ⟨"Bảng dưới đây cho thấy mỗi mức diện tích còn lại tương ứng với bao nhiêu số loài trong mô hình. Mất một nửa diện tích chỉ kéo theo khoảng $16\\%$ số loài biến mất, nhưng khi diện tích còn lại giảm từ $10\\%$ xuống $1\\%$, số loài còn giữ được giảm từ khoảng $56\\%$ xuống khoảng $32\\%$.",
       "The table shows how many species the model keeps at each remaining area. Losing half the area costs about $16\\%$ of species, but going from $10\\%$ down to $1\\%$ of the area drops the species kept from about $56\\%$ to about $32\\%$."⟩],
      table := some {
        caption := ⟨"Số loài còn lại theo diện tích rừng còn lại, với $z = 0.25$", "Species kept against forest area left, with $z = 0.25$"⟩,
        header := [⟨"A (% rừng còn lại)", "A (% forest left)"⟩, ⟨"S (% số loài)", "S (% of species)"⟩],
        rows := [
          [⟨"$100$", "$100$"⟩, ⟨"$100$", "$100$"⟩],
          [⟨"$50$", "$50$"⟩, ⟨"$84$", "$84$"⟩],
          [⟨"$25$", "$25$"⟩, ⟨"$71$", "$71$"⟩],
          [⟨"$10$", "$10$"⟩, ⟨"$56$", "$56$"⟩],
          [⟨"$1$", "$1$"⟩, ⟨"$32$", "$32$"⟩]] } },
    { heading := ⟨"Nợ tuyệt chủng và cách bảo tồn", "Extinction debt and how to conserve"⟩, paras := [
      ⟨"Khi rừng bị cắt, nhiều loài chưa mất ngay. Quần thể còn lại có thể quá nhỏ hoặc bị cô lập nên dần biến mất; đó là nợ tuyệt chủng. Các nhà bảo tồn còn tranh luận giữa một khu bảo tồn lớn và nhiều mảnh nhỏ được nối bằng hành lang; mỗi cách có lợi riêng.",
       "When forest is cut, many species do not vanish at once. The remaining populations may be too small or isolated and slowly disappear; this is extinction debt. Conservationists still debate one large reserve versus several small patches linked by corridors; each has its own merits."⟩,
      ⟨"Đa dạng loài còn nâng đỡ nhiều dịch vụ: thụ phấn, nguồn nước sạch và nhiều loại thuốc lấy từ thiên nhiên đều phụ thuộc vào các hệ sinh thái giàu loài.",
       "Species also provide services: pollination, clean water and many medicines from nature depend on ecosystems rich in species."⟩] },
    { heading := ⟨"Không chỉ đếm loài", "Counting species is not enough"⟩, paras := [
      ⟨"Giữ một loài còn cần đủ đa dạng gen để nó thích nghi khi môi trường đổi. Trồng rừng bằng một loài cây không khôi phục được đa dạng hệ sinh thái. Theo IPBES, trên đất liền thay đổi cách sử dụng đất là tác động trực tiếp lớn nhất lên thiên nhiên từ năm 1970.",
       "Saving a species also means keeping enough genetic variety for it to adapt as conditions change. Planting a forest of one tree species does not restore ecosystem diversity. According to IPBES, on land, changes in land use have been the largest direct pressure on nature since 1970."⟩] }
  ]
  confusions := [
    ⟨"Mất $90\\%$ rừng là mất $90\\%$ số loài: không theo mô hình này. Còn $10\\%$ diện tích vẫn giữ khoảng $56\\%$ số loài, nhưng phần còn lại có thể đang trên đà biến mất dần.", "Losing $90\\%$ of a forest means losing $90\\%$ of its species: not under this model. With $10\\%$ of the area left it still keeps about $56\\%$ of species, but the survivors may be living on borrowed time."⟩,
    ⟨"Loài còn sót lại là đã an toàn: không, quần thể nhỏ có thể đang trên đường biến mất.", "Species still surviving are safe: no, small populations may be on their way to disappearing."⟩,
    ⟨"Trồng rừng một loài cây là khôi phục được đa dạng: không, cần nhiều loài, môi trường sống và đa dạng gen.", "Planting one tree species restores diversity: no, it needs many species, habitat and genetic variety."⟩]
  selfCheck := [
    { q := ⟨"Theo mô hình với $z = 0.25$, nếu còn $50\\%$ diện tích thì còn bao nhiêu phần trăm số loài?", "In the model with $z = 0.25$, if $50\\%$ of the area remains, what percentage of species remains?"⟩,
      a := ⟨"$S = 100 \\times 0.5^{0.25} \\approx 84.09$, tức khoảng $84\\%$ số loài.", "$S = 100 \\times 0.5^{0.25} \\approx 84.09$, about $84\\%$ of species."⟩ },
    { q := ⟨"Đúng hay sai: nếu còn $10\\%$ diện tích rừng thì còn đúng $10\\%$ số loài.", "True or false: if $10\\%$ of the forest area remains, exactly $10\\%$ of the species remain."⟩,
      a := ⟨"Sai. Mô hình cho khoảng $56\\%$ số loài, vì số loài giảm chậm hơn diện tích khi số mũ nhỏ hơn $1$.", "False. The model gives about $56\\%$ of species, because species fall more slowly than area when the exponent is below $1$."⟩ },
    { q := ⟨"Vì sao không nên dùng một con số $z$ cho mọi nơi?", "Why should one value of $z$ not be used everywhere?"⟩,
      a := ⟨"Vì $z$ thay đổi theo nơi chốn và điều kiện sống; một con số chung có thể ước lượng sai cho một khu rừng cụ thể.", "Because $z$ varies with place and conditions; a single value can misjudge a particular forest."⟩ }]
  scene := {
    alt := ⟨"Lưới 100 ô xanh là rừng còn lại, hạt cam là loài còn giữ được, cạnh đồ thị số loài theo diện tích rừng.", "A grid of 100 green tiles is forest left, amber beads are species kept, beside a graph of species against forest area."⟩
    altLong := ⟨"Lưới 100 ô xanh biểu diễn rừng còn lại; số ô xanh thay đổi theo A, hạt cam sáng là loài còn lại, hạt tối là loài mất, cạnh đồ thị S theo A từ 0 đến 100.", "A grid of 100 green tiles shows forest left; the number of green tiles changes with A, bright amber beads are species kept, dim ones lost, beside a graph of S against A from 0 to 100."⟩
    caption := ⟨"Kéo diện tích rừng còn lại $A$ từ $0$ đến $100\\%$ để thấy $S = 100\\,(A/100)^{0.25}$; tại $A = 10$, $S \\approx 56.2341$. Ô và hạt chỉ là minh họa. Mô hình đơn giản, còn tranh cãi, và số mũ $z$ thay đổi theo nơi chốn.", "Drag the forest area left, $A$, from $0$ to $100\\%$ to see $S = 100\\,(A/100)^{0.25}$; at $A = 10$, $S \\approx 56.2341$. Tiles and beads are illustrations. The model is simple, disputed, and the exponent $z$ varies from place to place."⟩
    labels := [⟨"first", ⟨"A (% rừng còn lại)", "A (% forest left)"⟩⟩, ⟨"result", ⟨"S (% số loài)", "S (% of species)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.DaDangSinhHoc
