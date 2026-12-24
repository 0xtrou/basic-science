import Knowledge.Basic
namespace Knowledge.Data.HinhDangPhanTuVaLienKetHidro
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }
private def ly (lop : Nat) : Source := { subject := .ly, lop }
private def ext (c : String) : Source := { subject := .hoa, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "lh-goc", concept := "lien-ket-hidro",
    statement := ⟨"Góc $\\mathrm{H{-}O{-}H}$ trong phân tử nước khoảng $104.5^\\circ$.", "The $\\mathrm{H{-}O{-}H}$ angle in a water molecule is about $104.5^\\circ$."⟩,
    quantity := some ⟨1045, -1, "°"⟩, sources := [hoa 10] },
  { id := "lh-luong-cuc", concept := "lien-ket-hidro",
    statement := ⟨"Momen lưỡng cực đo được của phân tử nước khoảng $1.85\\,\\mathrm{D}$.", "The measured dipole moment of a water molecule is about $1.85\\,\\mathrm{D}$."⟩,
    quantity := some ⟨185, -2, "D"⟩,
    sources := [ext "Flowers, P., Theopold, K., Langley, R. and Robinson, W. R. (2019). Chemistry 2e, sections 7.6 and 10.1. OpenStax."] },
  { id := "lh-da-noi", concept := "lien-ket-hidro",
    statement := ⟨"Khối lượng riêng nước đá ở $0\\,^\\circ\\mathrm{C}$ khoảng $917\\,\\mathrm{kg/m^3}$, nhỏ hơn nước lỏng khoảng $1000\\,\\mathrm{kg/m^3}$.", "Ice at $0\\,^\\circ\\mathrm{C}$ has a density of about $917\\,\\mathrm{kg/m^3}$, less than liquid water at about $1000\\,\\mathrm{kg/m^3}$."⟩,
    quantity := some ⟨917, 0, "kg/m³"⟩, sources := [ly 6] },
  { id := "lh-co2", concept := "lien-ket-hidro",
    statement := ⟨"$\\mathrm{CO_2}$ có dạng thẳng, hai liên kết phân cực triệt tiêu nhau nên phân tử không phân cực.", "$\\mathrm{CO_2}$ is linear, so its two polar bonds cancel and the molecule is nonpolar."⟩,
    sources := [hoa 10] },
  { id := "lh-h2s", concept := "lien-ket-hidro",
    statement := ⟨"$\\mathrm{H_2S}$ sôi khoảng $-60\\,^\\circ\\mathrm{C}$ dù nặng hơn $\\mathrm{H_2O}$, vì liên kết hiđro của nước mạnh hơn nhiều.", "$\\mathrm{H_2S}$ boils at about $-60\\,^\\circ\\mathrm{C}$ although it is heavier than $\\mathrm{H_2O}$, because water's hydrogen bonds are much stronger."⟩,
    quantity := some ⟨-60, 0, "°C"⟩, sources := [hoa 10] }
]

def lesson : Option Lesson := some {
  slug := "hinh-dang-phan-tu-va-lien-ket-hidro"
  description := ⟨"Giải thích vì sao phân tử nước gấp khúc và phân cực, và liên kết hiđro làm nước đá nổi và nước sôi ở nhiệt độ cao.", "Explain why the bent water molecule is polar, and how hydrogen bonds make ice float and water boil at a high temperature."⟩
  lead := ⟨"Vì sao cục đá thả vào ly nước lại nổi, trong khi hầu hết chất rắn chìm trong chính chất lỏng của nó? Và vì sao nước sôi ở $100\\,^\\circ\\mathrm{C}$, còn khí $\\mathrm{H_2S}$ nặng hơn lại sôi ở khoảng $-60\\,^\\circ\\mathrm{C}$?", "Why does an ice cube float in a glass when most solids sink in their own liquid? And why does water boil at $100\\,^\\circ\\mathrm{C}$ while the heavier gas $\\mathrm{H_2S}$ boils at about $-60\\,^\\circ\\mathrm{C}$?"⟩
  concepts := ["lien-ket-hidro"]
  core := [
    ⟨"Phân tử nước gấp khúc, góc $\\mathrm{H{-}O{-}H}$ khoảng $104.5^\\circ$, nên điện tích không đều: phía oxi mang điện âm một phần ($\\delta^-$), hai hiđro mang điện dương một phần ($\\delta^+$).", "The water molecule is bent, with an $\\mathrm{H{-}O{-}H}$ angle of about $104.5^\\circ$, so its charge is uneven: the oxygen end carries a partial negative charge ($\\delta^-$) and the hydrogens a partial positive charge ($\\delta^+$)."⟩,
    ⟨"Các phân tử nước hút nhau bằng liên kết hiđro: hiđro mang điện dương của phân tử này hướng về oxi mang điện âm của phân tử bên cạnh. Liên kết này yếu hơn nhiều so với liên kết cộng hóa trị $\\mathrm{O{-}H}$ bên trong phân tử.", "Water molecules attract each other through hydrogen bonds: a positive hydrogen of one molecule points at a negative oxygen of its neighbour. These bonds are much weaker than the covalent $\\mathrm{O{-}H}$ bonds inside each molecule."⟩,
    ⟨"Ở $0\\,^\\circ\\mathrm{C}$, các phân tử nước đá xếp thành mạng mở có nhiều khoảng trống, nên nước đá có khối lượng riêng $917\\,\\mathrm{kg/m^3}$, nhỏ hơn nước lỏng $1000\\,\\mathrm{kg/m^3}$.", "At $0\\,^\\circ\\mathrm{C}$, ice molecules form an open lattice with many gaps, so ice has a density of $917\\,\\mathrm{kg/m^3}$, below the $1000\\,\\mathrm{kg/m^3}$ of liquid water."⟩,
    ⟨"Nước phân cực nên hòa tan tốt các muối ion như $\\mathrm{NaCl}$, còn dầu không phân cực thì không trộn lẫn với nước: “giống tan trong giống”.", "Water is polar, so it dissolves ionic salts such as $\\mathrm{NaCl}$, while nonpolar oil does not mix with it: “like dissolves like”."⟩,
    ⟨"Phân tử thẳng như $\\mathrm{CO_2}$ có hai liên kết phân cực triệt tiêu nhau nên không phân cực, và không có hiđro nên không tạo được liên kết hiđro.", "A straight molecule such as $\\mathrm{CO_2}$ has two polar bonds that cancel, so it is nonpolar, and it has no hydrogen to form hydrogen bonds."⟩]
  sections := [
    { heading := ⟨"Hình dạng do các cặp electron quyết định", "Shape is set by electron pairs"⟩, paras := [
      ⟨"Quanh nguyên tử oxi trong nước có hai cặp electron tham gia liên kết và hai cặp electron không tham gia liên kết. Các cặp electron đẩy nhau, nên phân tử gấp khúc thay vì thẳng. Độ phân cực tổng của phân tử phụ thuộc vào góc. Với hai liên kết $\\mathrm{O{-}H}$ giống nhau: $\\mu = 2 \\times 1.51 \\times \\cos(\\theta/2)$, trong đó $\\mu$ là momen lưỡng cực tổng ($\\mathrm{D}$), $\\theta$ là góc $\\mathrm{H{-}O{-}H}$ ($^\\circ$), $2$ là số liên kết $\\mathrm{O{-}H}$ và $1.51\\,\\mathrm{D}$ là momen của một liên kết $\\mathrm{O{-}H}$.",
       "Around the oxygen atom in water, two electron pairs form bonds and two do not. The pairs repel each other, so the molecule is bent rather than straight. Its total polarity depends on the angle. For two identical $\\mathrm{O{-}H}$ bonds: $\\mu = 2 \\times 1.51 \\times \\cos(\\theta/2)$, where $\\mu$ is the total dipole moment ($\\mathrm{D}$), $\\theta$ is the $\\mathrm{H{-}O{-}H}$ angle ($^\\circ$), $2$ is the number of $\\mathrm{O{-}H}$ bonds and $1.51\\,\\mathrm{D}$ is the moment of one $\\mathrm{O{-}H}$ bond."⟩,
      ⟨"Mô hình giả định mỗi liên kết $\\mathrm{O{-}H}$ là một vectơ lưỡng cực giống hệt nhau, bỏ qua cặp electron không liên kết và tương tác giữa các phân tử. Giá trị $1.51\\,\\mathrm{D}$ được chọn để khớp với momen đo được khoảng $1.85\\,\\mathrm{D}$.",
       "The model assumes each $\\mathrm{O{-}H}$ bond is an identical dipole vector and ignores lone pairs and interactions between molecules. The value $1.51\\,\\mathrm{D}$ is chosen to match the measured moment of about $1.85\\,\\mathrm{D}$."⟩,
      ⟨"Ví dụ với $\\theta = 104.5^\\circ$: $\\cos 52.25^\\circ \\approx 0.61222$, nên $\\mu = 2 \\times 1.51 \\times 0.61222 \\approx 1.8489\\,\\mathrm{D}$.",
       "Worked example with $\\theta = 104.5^\\circ$: $\\cos 52.25^\\circ \\approx 0.61222$, so $\\mu = 2 \\times 1.51 \\times 0.61222 \\approx 1.8489\\,\\mathrm{D}$."⟩] },
    { heading := ⟨"Liên kết hiđro yếu hơn liên kết trong phân tử", "Hydrogen bonds are weaker than bonds inside the molecule"⟩, paras := [
      ⟨"Liên kết hiđro là lực hút giữa hai phân tử khác nhau, không nằm bên trong một phân tử. Nó yếu hơn hẳn liên kết cộng hóa trị $\\mathrm{O{-}H}$ trong cùng phân tử. Các phân tử nước được giữ với nhau nhờ mạng liên kết hiđro, nên nước sôi ở $100\\,^\\circ\\mathrm{C}$. Còn $\\mathrm{H_2S}$ nặng hơn nhưng không tạo liên kết hiđro đáng kể nên sôi ở khoảng $-60\\,^\\circ\\mathrm{C}$.",
       "A hydrogen bond acts between two different molecules, not inside one. It is far weaker than the covalent $\\mathrm{O{-}H}$ bond within the same molecule. Water molecules are held together by a network of hydrogen bonds, so water boils at $100\\,^\\circ\\mathrm{C}$. The heavier $\\mathrm{H_2S}$ forms no significant hydrogen bonds and boils at about $-60\\,^\\circ\\mathrm{C}$."⟩],
      table := some {
        caption := ⟨"Nước và hiđro sunfua", "Water and hydrogen sulfide"⟩,
        header := [⟨"Chất", "Substance"⟩, ⟨"Liên kết hiđro giữa các phân tử", "Hydrogen bonds between molecules"⟩, ⟨"Nhiệt độ sôi (°C)", "Boiling point (°C)"⟩],
        rows := [
          [⟨"$\\mathrm{H_2O}$", "$\\mathrm{H_2O}$"⟩, ⟨"Mạnh, tạo thành mạng", "Strong, forms a network"⟩, ⟨"$100$", "$100$"⟩],
          [⟨"$\\mathrm{H_2S}$", "$\\mathrm{H_2S}$"⟩, ⟨"Không đáng kể", "Negligible"⟩, ⟨"khoảng $-60$", "about $-60$"⟩]] } },
    { heading := ⟨"Nước đá nổi và muối tan", "Why ice floats and salt dissolves"⟩, paras := [
      ⟨"Khối lượng riêng nước đá $917\\,\\mathrm{kg/m^3}$ chia cho $1000\\,\\mathrm{kg/m^3}$ của nước được $0.917$. Khi nổi cân bằng, phần thể tích chìm bằng tỉ lệ này, nên khoảng $91.7\\%$ tảng đá nằm dưới mặt nước và chỉ khoảng $8.3\\%$ nhô lên.",
       "Ice density $917\\,\\mathrm{kg/m^3}$ divided by $1000\\,\\mathrm{kg/m^3}$ gives $0.917$. At equilibrium that fraction of the volume is submerged, so about $91.7\\%$ of the ice lies under water and about $8.3\\%$ sticks out."⟩,
      ⟨"Muối ăn là hợp chất ion. Mỗi ion được các đầu phân cực của nước bao quanh và tách ra khỏi tinh thể, nên muối tan. Dầu ăn không phân cực nên nằm riêng thành lớp trên mặt nước.",
       "Table salt is an ionic compound. Each ion is surrounded by the polar ends of water molecules and leaves the crystal, so the salt dissolves. Cooking oil is nonpolar and forms a separate layer on top."⟩] }
  ]
  confusions := [
    ⟨"Nước đá nổi không phải vì có bọt khí: một khối nước đá không có bọt khí vẫn nổi, vì khối lượng riêng của nước đá nhỏ hơn nước lỏng.", "Ice does not float because of air bubbles: a bubble-free block of ice still floats, because its density is lower than that of liquid water."⟩,
    ⟨"Đun sôi nước không bẻ gãy liên kết $\\mathrm{O{-}H}$: khi sôi, lực hút giữa các phân tử bị vượt qua để nước thành hơi, còn mỗi phân tử $\\mathrm{H_2O}$ vẫn nguyên vẹn.", "Boiling water does not break the $\\mathrm{O{-}H}$ bonds: at the boil, the attractions between molecules are overcome so the liquid becomes vapour, while each $\\mathrm{H_2O}$ stays intact."⟩,
    ⟨"Liên kết hiđro là lực hút giữa các phân tử, không nằm bên trong phân tử nước. Các liên kết bên trong phân tử là liên kết $\\mathrm{O{-}H}$, mạnh hơn nhiều.", "A hydrogen bond acts between molecules, not inside a water molecule. The bonds inside the molecule are the much stronger $\\mathrm{O{-}H}$ bonds."⟩]
  selfCheck := [
    { q := ⟨"Theo mô hình $\\mu = 2 \\times 1.51 \\times \\cos(\\theta/2)$, một phân tử có góc $\\mathrm{H{-}O{-}H}$ bằng $180^\\circ$ có momen lưỡng cực bằng bao nhiêu?", "Using $\\mu = 2 \\times 1.51 \\times \\cos(\\theta/2)$, what dipole moment does a molecule with an $\\mathrm{H{-}O{-}H}$ angle of $180^\\circ$ have?"⟩,
      a := ⟨"Với $\\theta = 180^\\circ$, $\\cos 90^\\circ = 0$, nên $\\mu = 0\\,\\mathrm{D}$: phân tử thẳng không phân cực.", "With $\\theta = 180^\\circ$, $\\cos 90^\\circ = 0$, so $\\mu = 0\\,\\mathrm{D}$: a straight molecule is nonpolar."⟩ },
    { q := ⟨"Nước đá có khối lượng riêng $917\\,\\mathrm{kg/m^3}$ và nước lỏng $1000\\,\\mathrm{kg/m^3}$. Khi tảng đá nổi cân bằng, bao nhiêu phần trăm thể tích của nó nằm dưới mặt nước?", "Ice has a density of $917\\,\\mathrm{kg/m^3}$ and liquid water $1000\\,\\mathrm{kg/m^3}$. When the ice floats at equilibrium, what percentage of its volume lies under the water?"⟩,
      a := ⟨"Tỉ lệ chìm là $917/1000 = 0.917$, tức khoảng $91.7\\%$ thể tích nằm dưới mặt nước.", "The submerged fraction is $917/1000 = 0.917$, so about $91.7\\%$ of the volume lies under the water."⟩ },
    { q := ⟨"Vì sao muối ăn tan trong nước nhưng dầu ăn thì không?", "Why does table salt dissolve in water while cooking oil does not?"⟩,
      a := ⟨"Nước là phân tử phân cực nên hút và tách được các ion của muối. Dầu ăn không phân cực, không có lực hút đáng kể với nước, nên không tan và nằm riêng thành lớp.", "Water is a polar molecule, so it attracts and separates the ions of the salt. Cooking oil is nonpolar with no significant attraction to water, so it does not dissolve and forms its own layer."⟩ }]
  scene := {
    alt := ⟨"Phân tử nước 3D gấp khúc với hai quả cầu là nguyên tử hiđro, mũi tên cam là momen lưỡng cực; đồ thị μ theo góc H-O-H.", "A bent 3D water molecule with two hydrogen spheres and an amber dipole arrow, beside a graph of μ against the H-O-H angle."⟩
    altLong := ⟨"Mô hình 3D có cầu hồng là oxi ở giữa và hai cầu trắng là hiđro, nối bằng thanh xanh. Khi kéo góc, phân tử mở ra hoặc khép lại; góc càng rộng thì mũi tên cam càng ngắn và biến mất khi phân tử thẳng, bên cạnh là đồ thị μ theo góc.", "The 3D model shows a pink oxygen sphere in the middle and two white hydrogen spheres joined by cyan sticks. As the angle changes the molecule opens or closes; the amber arrow shortens as the angle widens and vanishes when the molecule is straight, beside a graph of μ against the angle."⟩
    caption := ⟨"Kéo góc H-O-H từ $90^\\circ$ đến $180^\\circ$ để thấy $\\mu$ giảm về $0$ khi phân tử thẳng. Công thức $\\mu = 2 \\times 1.51 \\times \\cos(\\theta/2)$; tại $104.5^\\circ$, $\\mu \\approx 1.8489\\,\\mathrm{D}$. Mô hình đơn giản hóa: bỏ qua cặp electron không liên kết và tương tác giữa các phân tử.", "Drag the H-O-H angle from $90^\\circ$ to $180^\\circ$ to see $\\mu$ fall to $0$ when the molecule is straight. Formula $\\mu = 2 \\times 1.51 \\times \\cos(\\theta/2)$; at $104.5^\\circ$, $\\mu \\approx 1.8489\\,\\mathrm{D}$. The model is simplified: it ignores lone pairs and interactions between molecules."⟩
    labels := [⟨"first", ⟨"Góc H–O–H (°)", "H–O–H angle (°)"⟩⟩, ⟨"result", ⟨"μ (D)", "μ (D)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.HinhDangPhanTuVaLienKetHidro
