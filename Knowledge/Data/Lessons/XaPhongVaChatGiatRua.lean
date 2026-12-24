import Knowledge.Basic
namespace Knowledge.Data.XaPhongVaChatGiatRua
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }
private def ext (c : String) : Source := { subject := .hoa, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "xp-phan-ung", concept := "xa-phong",
    statement := ⟨"Chất béo phản ứng với $3\\,\\mathrm{NaOH}$ tạo ba muối của axit béo (xà phòng) và glixerol.", "Fat reacts with $3\\,\\mathrm{NaOH}$ to give three fatty-acid salts (soap) and glycerol."⟩,
    sources := [hoa 9] },
  { id := "xp-ti-le", concept := "xa-phong",
    statement := ⟨"Một $\\mathrm{kg}$ tristearin ($M = 890\\,\\mathrm{g/mol}$) cần khoảng $135\\,\\mathrm{g}$ NaOH.", "One $\\mathrm{kg}$ of tristearin ($M = 890\\,\\mathrm{g/mol}$) needs about $135\\,\\mathrm{g}$ of NaOH."⟩,
    quantity := some ⟨135, 0, "g"⟩, sources := [hoa 12] },
  { id := "xp-micelle", concept := "xa-phong",
    statement := ⟨"Trong nước, phân tử xà phòng tụ thành mixen: đuôi kị nước quay vào trong, đầu ưa nước quay ra ngoài.", "In water, soap molecules cluster into micelles: water-repelling tails point inward and water-loving heads point outward."⟩,
    sources := [ext "Tanford, C. (1978). The hydrophobic effect and the organization of living matter. Science 200, 1012-1018."] },
  { id := "xp-nuoc-cung", concept := "xa-phong",
    statement := ⟨"Xà phòng tạo kết tủa với $\\mathrm{Ca^{2+}}$ và $\\mathrm{Mg^{2+}}$ trong nước cứng; nhiều chất giặt rửa tổng hợp thì không.", "Soap forms a precipitate with $\\mathrm{Ca^{2+}}$ and $\\mathrm{Mg^{2+}}$ in hard water; many synthetic detergents do not."⟩,
    sources := [hoa 12] }
]

def lesson : Option Lesson := some {
  slug := "xa-phong-va-chat-giat-rua"
  description := ⟨"Giải thích phân tử xà phòng có đầu ưa nước và đuôi ưa dầu, cách chúng cuốn dầu đi, và tính lượng NaOH cho một lượng chất béo.", "Explain why soap molecules have a water-loving head and an oil-loving tail, how they lift grease away, and how much NaOH a given fat needs."⟩
  lead := ⟨"Vì sao nước lã không cuốn hết được dầu mỡ trên chén, còn thêm xà phòng thì làm được? Phân tử xà phòng có một đầu ưa nước và một đuôi ưa dầu, nên làm cầu nối giữa hai thứ không trộn lẫn.", "Why does plain water fail to lift greasy residue from a dish, while adding soap works? A soap molecule has a water-loving head and an oil-loving tail, so it bridges two things that do not mix."⟩
  concepts := ["xa-phong"]
  core := [
    ⟨"Phân tử xà phòng có đầu ưa nước, hòa được với nước, và đuôi ưa dầu, không tan trong nước. Đuôi bám vào dầu, đầu hướng ra nước, nên dầu mỡ bị bọc thành giọt nhỏ mà nước cuốn đi được.", "A soap molecule has a water-loving head that dissolves in water and an oil-loving tail that does not. The tail grips the grease and the head faces the water, so the grease is wrapped into droplets that water can carry away."⟩,
    ⟨"Trong nước, các phân tử xà phòng tụ thành mixen: đuôi kị nước quay vào trong, đầu ưa nước quay ra ngoài.", "In water, soap molecules cluster into micelles: the water-repelling tails point inward and the water-loving heads point outward."⟩,
    ⟨"Xà phòng được làm từ phản ứng chất béo với natri hiđroxit: chất béo phản ứng với $3\\,\\mathrm{NaOH}$ tạo ba muối của axit béo và glixerol.", "Soap is made by reacting fat with sodium hydroxide: the fat reacts with $3\\,\\mathrm{NaOH}$ to give three fatty-acid salts and glycerol."⟩,
    ⟨"Xà phòng kết tủa với $\\mathrm{Ca^{2+}}$ và $\\mathrm{Mg^{2+}}$ trong nước cứng nên tốn xà phòng hơn và để lại váng. Nhiều chất giặt rửa tổng hợp không kết tủa như vậy.", "Soap precipitates with $\\mathrm{Ca^{2+}}$ and $\\mathrm{Mg^{2+}}$ in hard water, so it is used up faster and leaves scum. Many synthetic detergents do not precipitate this way."⟩]
  sections := [
    { heading := ⟨"Đầu ưa nước, đuôi ưa dầu", "Water-loving head, oil-loving tail"⟩, paras := [
      ⟨"Mỗi phân tử xà phòng gồm một đầu ưa nước, hòa được với nước, và một đuôi dài ưa dầu, không tan trong nước. Khi đặt vào nước có dầu, đuôi cắm vào giọt dầu và đầu quay ra nước. Các phân tử tụ lại thành mixen, bọc dầu thành giọt rất nhỏ để nước cuốn đi được.",
       "Each soap molecule has a water-loving head that dissolves in water and a long oil-loving tail that does not. In water with grease, the tails enter the oil drop and the heads face outward. The molecules cluster into micelles that wrap the grease into tiny droplets water can carry away. Soap also lowers the surface tension of water, so the water spreads and wets dirty surfaces more easily."⟩] },
    { heading := ⟨"Tính lượng NaOH cần dùng", "Working out the NaOH needed"⟩, paras := [
      ⟨"Lượng NaOH để làm xà phòng từ một lượng chất béo tinh khiết là $m_{\\mathrm{NaOH}} = 1000 \\times m \\times \\dfrac{120}{890}\\,\\mathrm{g}$. Trong đó $m$ là khối lượng chất béo ($\\mathrm{kg}$), $890\\,\\mathrm{g/mol}$ là khối lượng mol của tristearin, và $120\\,\\mathrm{g/mol}$ là $3 \\times 40$ cho ba phân tử $\\mathrm{NaOH}$ ($40\\,\\mathrm{g/mol}$ mỗi phân tử).",
       "The NaOH needed to make soap from a pure fat is $m_{\\mathrm{NaOH}} = 1000 \\times m \\times \\dfrac{120}{890}\\,\\mathrm{g}$. Here $m$ is the fat mass ($\\mathrm{kg}$), $890\\,\\mathrm{g/mol}$ is the molar mass of tristearin, and $120\\,\\mathrm{g/mol}$ is $3 \\times 40$ for three $\\mathrm{NaOH}$ molecules ($40\\,\\mathrm{g/mol}$ each)."⟩,
      ⟨"Mô hình giả định chất béo là tristearin tinh khiết và phản ứng xảy ra hoàn toàn. Với $m = 1\\,\\mathrm{kg}$: $m_{\\mathrm{NaOH}} = 1000 \\times 1 \\times 120 / 890 \\approx 134.8315\\,\\mathrm{g}$, tức khoảng $135\\,\\mathrm{g}$.",
       "The model assumes pure tristearin and complete reaction. With $m = 1\\,\\mathrm{kg}$: $m_{\\mathrm{NaOH}} = 1000 \\times 1 \\times 120 / 890 \\approx 134.8315\\,\\mathrm{g}$, about $135\\,\\mathrm{g}$."⟩,
      ⟨"NaOH là chất ăn mòn mạnh. Bài này chỉ tính toán, không có công thức làm xà phòng tại nhà.",
       "NaOH is strongly corrosive. This lesson only does the calculation and gives no recipe for making soap at home."⟩] },
    { heading := ⟨"Xà phòng và nước cứng", "Soap and hard water"⟩, paras := [
      ⟨"Trong nước cứng, ion canxi và magie gặp xà phòng và tạo váng không tan. Vì vậy phải dùng nhiều xà phòng hơn để có bọt, và váng bám lại trên vải hoặc bồn rửa. Nhiều chất giặt rửa tổng hợp ít bị ảnh hưởng hơn.",
       "In hard water, calcium and magnesium ions meet soap and form an insoluble scum. So more soap is needed to make lather, and scum sticks to fabric and sinks. Many synthetic detergents are less affected."⟩],
      table := some {
        caption := ⟨"Xà phòng và chất giặt rửa trong nước cứng", "Soap and detergents in hard water"⟩,
        header := [⟨"Loại", "Type"⟩, ⟨"Với $\\mathrm{Ca^{2+}}$, $\\mathrm{Mg^{2+}}$", "With $\\mathrm{Ca^{2+}}$, $\\mathrm{Mg^{2+}}$"⟩, ⟨"Hệ quả", "Result"⟩],
        rows := [
          [⟨"Xà phòng", "Soap"⟩, ⟨"Kết tủa", "Precipitates"⟩, ⟨"Tốn xà phòng, để lại váng", "Uses up soap, leaves scum"⟩],
          [⟨"Nhiều chất giặt rửa tổng hợp", "Many synthetic detergents"⟩, ⟨"Không kết tủa", "Does not precipitate"⟩, ⟨"Ít bị ảnh hưởng hơn", "Less affected"⟩]] } }
  ]
  confusions := [
    ⟨"Bọt không đo được độ sạch. Lượng bọt phụ thuộc loại chất tạo bọt và độ cứng của nước; khả năng cuốn dầu mỡ mới quyết định làm sạch. Nước cứng làm giảm bọt của xà phòng.", "Foam does not measure cleanliness. Lather depends on the foaming agent and water hardness; the ability to lift grease is what cleans. Hard water reduces soap lather."⟩,
    ⟨"Khi rửa tay, xà phòng chủ yếu cuốn vi khuẩn và dầu bẩn khỏi da để nước trôi đi. Nó cũng phá được lớp màng béo của một số virus, nhưng không phải thuốc diệt khuẩn.", "When you wash your hands, soap mainly lifts bacteria and grime off the skin so that water carries them away. It also breaks the fatty envelope of some viruses, but it is not a disinfectant."⟩,
    ⟨"Xà phòng rửa được nhờ cấu trúc phân tử có đầu ưa nước và đuôi ưa dầu, không nhờ NaOH còn dư. NaOH là chất ăn mòn mạnh, không nên tự làm xà phòng tại nhà.", "Soap cleans because of its molecular structure, not because of leftover NaOH. NaOH is strongly corrosive, so do not make soap at home."⟩]
  selfCheck := [
    { q := ⟨"Tính lượng NaOH cần để xà phòng hóa $2\\,\\mathrm{kg}$ tristearin tinh khiết ($M = 890\\,\\mathrm{g/mol}$).", "Calculate the NaOH needed to saponify $2\\,\\mathrm{kg}$ of pure tristearin ($M = 890\\,\\mathrm{g/mol}$)."⟩,
      a := ⟨"$m_{\\mathrm{NaOH}} = 1000 \\times 2 \\times 120 / 890 \\approx 269.66\\,\\mathrm{g}$.", "$m_{\\mathrm{NaOH}} = 1000 \\times 2 \\times 120 / 890 \\approx 269.66\\,\\mathrm{g}$."⟩ },
    { q := ⟨"Vì sao công thức trong bài chỉ là ước lượng khi áp dụng cho dầu ăn hay mỡ động vật thật?", "Why is the formula only an estimate when applied to real cooking oil or animal fat?"⟩,
      a := ⟨"Chất béo thật là hỗn hợp nhiều loại có khối lượng mol khác $890\\,\\mathrm{g/mol}$, nên lượng NaOH cần cũng khác. Công thức dùng tristearin tinh khiết làm chuẩn.", "Real fats are mixtures of several kinds with molar masses different from $890\\,\\mathrm{g/mol}$, so the NaOH needed differs too. The formula uses pure tristearin as the reference."⟩ },
    { q := ⟨"Vì sao xà phòng tạo váng khi giặt bằng nước cứng?", "Why does soap form scum when washing in hard water?"⟩,
      a := ⟨"Xà phòng kết tủa với $\\mathrm{Ca^{2+}}$ và $\\mathrm{Mg^{2+}}$ trong nước cứng, tạo váng không tan và làm giảm bọt.", "Soap precipitates with $\\mathrm{Ca^{2+}}$ and $\\mathrm{Mg^{2+}}$ in hard water, forming insoluble scum and reducing lather."⟩ }]
  scene := {
    alt := ⟨"Giọt dầu cam được phân tử xà phòng bao quanh, đầu xanh quay ra nước; cột hồng là NaOH theo khối lượng chất béo.", "An amber oil drop wrapped by soap molecules with cyan heads facing out; the pink column is the NaOH needed for the fat mass."⟩
    altLong := ⟨"Mô hình 3D có giọt dầu cam ở giữa, bao quanh bởi 70 phân tử xà phòng: đuôi trắng cắm vào dầu, đầu xanh quay ra ngoài. Cột hồng cao dần theo khối lượng chất béo, bên cạnh là đồ thị NaOH theo khối lượng.", "The 3D model shows an amber oil drop surrounded by 70 soap molecules, white tails in the oil and cyan heads outward. The pink column rises with fat mass, beside a graph of NaOH against mass."⟩
    caption := ⟨"Kéo khối lượng chất béo $m$ từ $0$ đến $5\\,\\mathrm{kg}$ để thấy NaOH tăng theo $m_{\\mathrm{NaOH}} = 1000 \\times m \\times 120/890$; tại $m = 1\\,\\mathrm{kg}$, $m_{\\mathrm{NaOH}} \\approx 134.8315\\,\\mathrm{g}$. Giả định chất béo là tristearin tinh khiết; giọt dầu và phân tử chỉ minh họa.", "Drag the fat mass $m$ from $0$ to $5\\,\\mathrm{kg}$ to see NaOH rise as $m_{\\mathrm{NaOH}} = 1000 \\times m \\times 120/890$; at $m = 1\\,\\mathrm{kg}$, $m_{\\mathrm{NaOH}} \\approx 134.8315\\,\\mathrm{g}$. The model assumes pure tristearin; the drop and molecules are illustrations."⟩
    labels := [⟨"first", ⟨"m chất béo (kg)", "m fat (kg)"⟩⟩, ⟨"result", ⟨"m(NaOH) (g)", "m(NaOH) (g)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.XaPhongVaChatGiatRua
