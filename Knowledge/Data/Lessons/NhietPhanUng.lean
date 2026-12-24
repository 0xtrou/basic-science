import Knowledge.Basic
namespace Knowledge.Data.NhietPhanUng
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }
private def ly (lop : Nat) : Source := { subject := .ly, lop }
private def ext (c : String) : Source := { subject := .hoa, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "npu-metan", concept := "nhiet-phan-ung",
    statement := ⟨"Đốt cháy hoàn toàn $1\\,\\mathrm{mol}$ $\\mathrm{CH_4}$ (tạo nước lỏng) tỏa khoảng $890\\,\\mathrm{kJ}$.", "Complete combustion of $1\\,\\mathrm{mol}$ of $\\mathrm{CH_4}$ (liquid water formed) releases about $890\\,\\mathrm{kJ}$."⟩,
    quantity := some ⟨890, 0, "kJ/mol"⟩,
    sources := [ext "Flowers, P., Theopold, K., Langley, R. and Robinson, W. R. (2019). Chemistry 2e, section 5.3. OpenStax."] },
  { id := "npu-toa-thu", concept := "nhiet-phan-ung",
    statement := ⟨"Phản ứng tỏa nhiệt có $\\Delta H < 0$, phản ứng thu nhiệt có $\\Delta H > 0$.", "An exothermic reaction has $\\Delta H < 0$, an endothermic reaction has $\\Delta H > 0$."⟩,
    sources := [hoa 10] },
  { id := "npu-lien-ket", concept := "nhiet-phan-ung",
    statement := ⟨"Phá vỡ liên kết luôn thu năng lượng, tạo thành liên kết luôn tỏa năng lượng.", "Breaking a bond always takes in energy, and forming a bond always releases energy."⟩,
    sources := [hoa 10] },
  { id := "npu-nuoc", concept := "nhiet-phan-ung",
    statement := ⟨"Nhiệt dung riêng của nước là $4.2\\,\\mathrm{kJ/(kg\\cdot K)}$.", "The specific heat capacity of water is $4.2\\,\\mathrm{kJ/(kg\\cdot K)}$."⟩,
    quantity := some ⟨42, -1, "kJ/(kg·K)"⟩, sources := [ly 8] }
]

def lesson : Option Lesson := some {
  slug := "nhiet-phan-ung"
  description := ⟨"Giải thích vì sao đốt khí metan tỏa nhiệt, ý nghĩa dấu của nhiệt phản ứng và cách tính nhiệt tỏa ra từ khối lượng khí.", "Explain why burning methane releases heat, what the sign of the heat of reaction means, and how to work out the heat from the gas mass."⟩
  lead := ⟨"Vì sao bếp ga đun sôi được nồi nước, còn túi sưởi tay không cần lửa vẫn nóng lên? Cả hai đều đổi năng lượng hóa học thành nhiệt, nhưng bếp ga cần tia lửa để khởi động.", "Why does a gas stove heat a pot of water, while a hand warmer gets hot with no flame at all? Both turn chemical energy into heat, but the stove needs a spark to start."⟩
  concepts := ["nhiet-phan-ung"]
  core := [
    ⟨"Nhiệt phản ứng $\\Delta H$ là nhiệt trao đổi ở áp suất không đổi: $\\Delta H < 0$ với phản ứng tỏa nhiệt, $\\Delta H > 0$ với phản ứng thu nhiệt.", "The heat of reaction $\\Delta H$ is the heat exchanged at constant pressure: $\\Delta H < 0$ for an exothermic reaction and $\\Delta H > 0$ for an endothermic one."⟩,
    ⟨"Phá liên kết luôn tốn năng lượng, còn tạo thành liên kết luôn giải phóng năng lượng. Nhiệt của phản ứng là hiệu của hai phần này: năng lượng để phá trừ đi năng lượng giải phóng khi tạo mới.", "Breaking a bond always takes energy, and forming a bond always releases energy. The heat of reaction is the difference: energy to break minus energy released on forming."⟩,
    ⟨"Đốt cháy hoàn toàn $1\\,\\mathrm{mol}$ metan tạo nước lỏng tỏa khoảng $890\\,\\mathrm{kJ}$, nên $16\\,\\mathrm{g}$ metan cho $890\\,\\mathrm{kJ}$.", "Burning $1\\,\\mathrm{mol}$ of methane completely, with liquid water formed, releases about $890\\,\\mathrm{kJ}$, so $16\\,\\mathrm{g}$ of methane gives $890\\,\\mathrm{kJ}$."⟩,
    ⟨"Nhiệt tỏa ra có thể đun nước theo công thức $Q = m\\,c\\,\\Delta t$, với nhiệt dung riêng $c = 4.2\\,\\mathrm{kJ/(kg\\cdot K)}$: cần $4.2\\,\\mathrm{kJ}$ để nâng $1\\,\\mathrm{kg}$ nước thêm $1\\,\\mathrm{K}$.", "The heat released can warm water by $Q = m\\,c\\,\\Delta t$, with specific heat $c = 4.2\\,\\mathrm{kJ/(kg\\cdot K)}$: it takes $4.2\\,\\mathrm{kJ}$ to raise $1\\,\\mathrm{kg}$ of water by $1\\,\\mathrm{K}$."⟩]
  sections := [
    { heading := ⟨"Mô hình đốt metan", "The methane combustion model"⟩, paras := [
      ⟨"Đốt cháy hoàn toàn $1\\,\\mathrm{mol}$ metan $\\mathrm{CH_4}$ tạo nước lỏng tỏa khoảng $890\\,\\mathrm{kJ}$. Metan có khối lượng mol $M = 16\\,\\mathrm{g/mol}$, nên đốt khối lượng $m$ gam tỏa ra $Q = \\dfrac{890\\,m}{16}\\,\\mathrm{kJ}$, trong đó $m$ là khối lượng metan ($\\mathrm{g}$) và $Q$ là nhiệt tỏa ra ($\\mathrm{kJ}$).",
       "Complete combustion of $1\\,\\mathrm{mol}$ of methane $\\mathrm{CH_4}$ with liquid water formed releases about $890\\,\\mathrm{kJ}$. Methane has molar mass $M = 16\\,\\mathrm{g/mol}$, so burning a mass $m$ in grams releases $Q = \\dfrac{890\\,m}{16}\\,\\mathrm{kJ}$, where $m$ is the methane mass ($\\mathrm{g}$) and $Q$ is the heat released ($\\mathrm{kJ}$)."⟩,
      ⟨"Mô hình giả định đốt cháy hoàn toàn, nước sinh ra ở thể lỏng và không có nhiệt nào thất thoát ra môi trường. Với $m = 16\\,\\mathrm{g}$: $Q = 890 \\times 16 / 16 = 890\\,\\mathrm{kJ}$.",
       "The model assumes complete combustion, liquid water formed and no heat lost to the surroundings. With $m = 16\\,\\mathrm{g}$: $Q = 890 \\times 16 / 16 = 890\\,\\mathrm{kJ}$."⟩] },
    { heading := ⟨"Vì sao cần tia lửa, vì sao túi sưởi nóng", "Why a spark is needed, and why a hand warmer heats"⟩, paras := [
      ⟨"Metan không tự cháy trong không khí nguội, cần tia lửa để cung cấp năng lượng khởi đầu, gọi là năng lượng hoạt hóa. Khi phản ứng đã bắt đầu, nhiệt tỏa ra giữ cho phản ứng tiếp tục. Túi sưởi tay hoạt động khác: bột sắt bị oxi hóa chậm trong không khí và tỏa nhiệt mà không cần lửa. Túi chườm lạnh thì ngược lại: amoni nitrat hòa tan trong nước và thu nhiệt, nên túi trở nên lạnh.",
       "Methane does not ignite by itself in cool air; a spark supplies the starting energy, called the activation energy. Once it starts, the heat released keeps it going. A hand warmer works differently: iron powder oxidises slowly in air and releases heat without a flame. A cold pack works the other way: ammonium nitrate dissolving in water absorbs heat, so the pack turns cold."⟩],
      table := some {
        caption := ⟨"Tỏa nhiệt và thu nhiệt", "Exothermic and endothermic"⟩,
        header := [⟨"Loại", "Type"⟩, ⟨"Dấu của $\\Delta H$", "Sign of $\\Delta H$"⟩, ⟨"Ví dụ trong bài", "Example in this lesson"⟩],
        rows := [
          [⟨"Tỏa nhiệt", "Exothermic"⟩, ⟨"$\\Delta H < 0$", "$\\Delta H < 0$"⟩, ⟨"Đốt metan, túi sưởi tay", "Burning methane, hand warmer"⟩],
          [⟨"Thu nhiệt", "Endothermic"⟩, ⟨"$\\Delta H > 0$", "$\\Delta H > 0$"⟩, ⟨"Hòa tan amoni nitrat, túi chườm lạnh", "Dissolving ammonium nitrate, cold pack"⟩]] } },
    { heading := ⟨"Năng lượng đến từ đâu", "Where the energy comes from"⟩, paras := [
      ⟨"Đốt metan trước hết phá các liên kết $\\mathrm{C{-}H}$ và $\\mathrm{O{=}O}$, việc này tốn năng lượng. Nhưng khi tạo thành $\\mathrm{CO_2}$ và nước, các liên kết $\\mathrm{C{=}O}$ và $\\mathrm{O{-}H}$ được hình thành, và việc tạo liên kết giải phóng nhiều năng lượng hơn phần đã tốn. Phần chênh lệch đó là nhiệt tỏa ra.",
       "Burning methane first breaks $\\mathrm{C{-}H}$ and $\\mathrm{O{=}O}$ bonds, which costs energy. Forming $\\mathrm{CO_2}$ and water then creates $\\mathrm{C{=}O}$ and $\\mathrm{O{-}H}$ bonds, which release more energy than was spent. The difference is the heat released."⟩] }
  ]
  confusions := [
    ⟨"Phá liên kết không tỏa năng lượng mà tốn năng lượng. Năng lượng được giải phóng khi tạo liên kết mới.", "Breaking bonds does not release energy; it costs energy. Energy is released when new bonds form."⟩,
    ⟨"Tỏa nhiệt không có nghĩa là xảy ra ngay: metan cần tia lửa để bắt đầu. Dấu của $\\Delta H$ cho biết năng lượng đi theo hướng nào, không cho biết phản ứng nhanh hay chậm.", "Releasing heat does not mean happening instantly: methane needs a spark to start. The sign of $\\Delta H$ shows which way the energy flows, not how fast the reaction goes."⟩,
    ⟨"Phản ứng thu nhiệt vẫn có thể tự xảy ra: hòa tan amoni nitrat trong nước diễn ra tự nhiên và làm túi chườm lạnh thấy lạnh.", "An endothermic process can still happen by itself: dissolving ammonium nitrate in water proceeds on its own and makes a cold pack feel cold."⟩]
  selfCheck := [
    { q := ⟨"Đốt cháy $8\\,\\mathrm{g}$ metan theo mô hình trong bài thì tỏa ra bao nhiêu $\\mathrm{kJ}$?", "How many $\\mathrm{kJ}$ are released by burning $8\\,\\mathrm{g}$ of methane in the model?"⟩,
      a := ⟨"$Q = 890 \\times 8 / 16 = 445\\,\\mathrm{kJ}$.", "$Q = 890 \\times 8 / 16 = 445\\,\\mathrm{kJ}$."⟩ },
    { q := ⟨"Một phản ứng có $\\Delta H = +50\\,\\mathrm{kJ}$. Phản ứng này tỏa nhiệt hay thu nhiệt?", "A reaction has $\\Delta H = +50\\,\\mathrm{kJ}$. Is it exothermic or endothermic?"⟩,
      a := ⟨"Vì $\\Delta H > 0$ nên phản ứng thu nhiệt: nó lấy nhiệt từ môi trường xung quanh.", "Since $\\Delta H > 0$, the reaction is endothermic: it takes heat from its surroundings."⟩ },
    { q := ⟨"Nếu toàn bộ $890\\,\\mathrm{kJ}$ từ $16\\,\\mathrm{g}$ metan dùng để đun nước từ $20$ lên $100\\,^\\circ\\mathrm{C}$ không thất thoát, thì được khoảng bao nhiêu $\\mathrm{kg}$ nước?", "If all $890\\,\\mathrm{kJ}$ from $16\\,\\mathrm{g}$ of methane warms water from $20$ to $100\\,^\\circ\\mathrm{C}$ with no loss, about how many $\\mathrm{kg}$ of water can it heat?"⟩,
      a := ⟨"Nước tăng $80\\,\\mathrm{K}$: $m = 890 / (4.2 \\times 80) \\approx 2.65\\,\\mathrm{kg}$ (làm tròn).", "The water rises by $80\\,\\mathrm{K}$: $m = 890 / (4.2 \\times 80) \\approx 2.65\\,\\mathrm{kg}$ (rounded)."⟩ }]
  scene := {
    alt := ⟨"Hạt trắng là metan, cột cam là nhiệt tỏa ra, mỗi vạch là 890 kJ; đồ thị Q theo khối lượng metan m.", "White beads are methane and the amber column is heat released, one mark per 890 kJ, beside a graph of Q against methane mass m."⟩
    altLong := ⟨"Mô hình 3D xếp các hạt trắng thành lưới, mỗi hạt là 1 g metan. Khi khối lượng tăng, số hạt nhiều thêm và cột cam cao dần theo nhiệt tỏa ra; bên cạnh là đồ thị Q theo m.", "The 3D model arranges white beads in a grid, each one 1 g of methane. As the mass increases, more beads appear and the amber column rises with the heat released, beside a graph of Q against m."⟩
    caption := ⟨"Kéo khối lượng metan $m$ từ $0$ đến $64\\,\\mathrm{g}$ để thấy nhiệt tỏa ra tăng theo $Q = 890\\,m/16$; tại $m = 16\\,\\mathrm{g}$, $Q = 890\\,\\mathrm{kJ}$. Mô hình giả định đốt cháy hoàn toàn và không mất nhiệt; hạt và cột chỉ minh họa.", "Drag the methane mass $m$ from $0$ to $64\\,\\mathrm{g}$ to see the heat released grow as $Q = 890\\,m/16$; at $m = 16\\,\\mathrm{g}$, $Q = 890\\,\\mathrm{kJ}$. The model assumes complete combustion and no heat loss; beads and column are illustrations."⟩
    labels := [⟨"first", ⟨"m(CH₄) (g)", "m(CH₄) (g)"⟩⟩, ⟨"result", ⟨"Q (kJ)", "Q (kJ)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.NhietPhanUng
