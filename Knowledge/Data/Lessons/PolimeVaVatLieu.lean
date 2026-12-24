import Knowledge.Basic
namespace Knowledge.Data.PolimeVaVatLieu
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }
private def ext (subject : Subject) (cite : String) : Source := { subject, lop := 0, ext := some cite }
private def citeGeyer : String := "Geyer, R., Jambeck, J. R. and Law, K. L. (2017). Production, use, and fate of all plastics ever made. Science Advances 3, e1700782."

/-- Facts of lesson `polime-va-vat-lieu`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "pl-ptu-khoi", concept := "polime",
    statement := ⟨"Khối lượng phân tử polime $M = n \\times M_{\\mathrm{mx}}$, với $M_{\\mathrm{mx}}$ là khối lượng mắt xích và $n$ là hệ số polime hóa.",
                  "The molecular mass of a polymer is $M = n \\times M_{\\mathrm{mx}}$, where $M_{\\mathrm{mx}}$ is the mass of a repeat unit and $n$ is the degree of polymerisation."⟩,
    sources := [hoa 12] },
  { id := "pl-pe", concept := "polime",
    statement := ⟨"Polietilen (PE) tạo từ etilen $\\mathrm{CH_2{=}CH_2}$: $n\\,\\mathrm{CH_2{=}CH_2} \\rightarrow (\\mathrm{-CH_2-CH_2-})_n$; mắt xích $\\mathrm{CH_2CH_2}$ nặng $28\\,\\mathrm{g/mol}$.",
                  "Polyethylene (PE) is made from ethylene $\\mathrm{CH_2{=}CH_2}$: $n\\,\\mathrm{CH_2{=}CH_2} \\rightarrow (\\mathrm{-CH_2-CH_2-})_n$; the $\\mathrm{CH_2CH_2}$ unit weighs $28\\,\\mathrm{g/mol}$."⟩,
    quantity := some ⟨28, 0, "g/mol"⟩, sources := [hoa 9] },
  { id := "pl-pp", concept := "polime",
    statement := ⟨"Polipropilen (PP) tạo từ propilen $\\mathrm{C_3H_6}$: mắt xích nặng $42\\,\\mathrm{g/mol}$.",
                  "Polypropylene (PP) is made from propylene $\\mathrm{C_3H_6}$: the repeat unit weighs $42\\,\\mathrm{g/mol}$."⟩,
    quantity := some ⟨42, 0, "g/mol"⟩, sources := [hoa 12] },
  { id := "pl-ps", concept := "polime",
    statement := ⟨"Polistiren (PS) tạo từ stiren $\\mathrm{C_8H_8}$: mắt xích nặng $104\\,\\mathrm{g/mol}$.",
                  "Polystyrene (PS) is made from styrene $\\mathrm{C_8H_8}$: the repeat unit weighs $104\\,\\mathrm{g/mol}$."⟩,
    quantity := some ⟨104, 0, "g/mol"⟩, sources := [hoa 12] },
  { id := "pl-cao-su", concept := "vat-lieu-polime",
    statement := ⟨"Cao su thiên nhiên là polime của isopren $\\mathrm{C_5H_8}$ (mắt xích $68\\,\\mathrm{g/mol}$); lưu hóa bằng lưu huỳnh nối ngang các mạch làm cao su bền và đàn hồi hơn.",
                  "Natural rubber is a polymer of isoprene $\\mathrm{C_5H_8}$ (repeat unit $68\\,\\mathrm{g/mol}$); vulcanising with sulfur cross-links the chains, making the rubber stronger and more elastic."⟩,
    quantity := some ⟨68, 0, "g/mol"⟩, sources := [hoa 12] },
  { id := "pl-chat-deo", concept := "vat-lieu-polime",
    statement := ⟨"Chất dẻo là vật liệu polime có tính dẻo; tơ là polime dạng sợi dài mảnh; cao su có tính đàn hồi.",
                  "Plastics are polymer materials that can be shaped; fibres are long thin polymers; rubber is elastic."⟩,
    sources := [hoa 9] },
  { id := "pl-san-xuat", concept := "vat-lieu-polime",
    statement := ⟨"Năm 2015 thế giới sản xuất khoảng $381 \\times 10^{9}\\,\\mathrm{kg}$ nhựa, tức khoảng $381$ triệu tấn.",
                  "In 2015 the world produced about $381 \\times 10^{9}\\,\\mathrm{kg}$ of plastic, about $381$ million tonnes."⟩,
    quantity := some ⟨381, 9, "kg"⟩, sources := [ext .hoa citeGeyer] },
  { id := "pl-tai-che", concept := "vat-lieu-polime",
    statement := ⟨"Tính đến năm $2015$, trong toàn bộ rác nhựa đã thải ra, chỉ khoảng $9\\%$ được tái chế.",
                  "Of all the plastic waste generated up to $2015$, only about $9\\%$ had been recycled."⟩,
    quantity := some ⟨9, 0, "%"⟩, sources := [ext .hoa citeGeyer] }]

def lesson : Option Lesson := some {
  slug := "polime-va-vat-lieu"
  description := ⟨"Vì sao polime nặng hàng chục nghìn đơn vị, cách tính khối lượng từ số mắt xích và vì sao cao su khác chất dẻo.", "Why polymers weigh tens of thousands of units, how to get their mass from the repeat-unit count, and why rubber differs from plastic."⟩
  lead := ⟨"Túi nilon, chai nhựa và lốp xe đều làm từ polime, nhưng chúng mềm, cứng hay đàn hồi khác nhau. Điều gì tạo nên khác biệt đó? Câu trả lời bắt đầu từ việc nối hàng nghìn mắt xích giống nhau thành một sợi dài.", "Plastic bags, bottles and tyres are all made from polymers, yet they feel soft, hard or springy. What makes the difference? It starts with joining thousands of identical units into one long chain."⟩
  concepts := ["polime", "vat-lieu-polime"]
  core := [
    ⟨"Polime là phân tử khổng lồ gồm $n$ mắt xích giống nhau nối lại, nên khối lượng phân tử $M = n \\times M_{\\mathrm{mx}}$.", "A polymer is a giant molecule of $n$ identical repeat units joined together, so its molecular mass is $M = n \\times M_{\\mathrm{mx}}$."⟩,
    ⟨"Polietilen (PE) có mắt xích $\\mathrm{CH_2CH_2}$ nặng $28\\,\\mathrm{g/mol}$. Với $n$ cỡ vài nghìn, $M$ đã lên tới cỡ chục nghìn $\\mathrm{g/mol}$.", "Polyethylene (PE) has a $\\mathrm{CH_2CH_2}$ unit of $28\\,\\mathrm{g/mol}$. With $n$ in the thousands, $M$ reaches tens of thousands of $\\mathrm{g/mol}$."⟩,
    ⟨"Mạch thẳng cho **nhựa nhiệt dẻo** (nóng chảy được, tái chế được). Mạch **nối ngang** cho cao su đàn hồi; nối ngang càng nhiều thì vật liệu càng cứng và không nóng chảy.", "Straight chains give **thermoplastics** (they melt and can be recycled). **Cross-linked** chains give elastic rubber; more cross-links make the material harder and unable to melt."⟩,
    ⟨"Tính đến năm $2015$, trong toàn bộ rác nhựa đã thải ra, chỉ khoảng $9\\%$ được tái chế. Năm $2015$ thế giới sản xuất khoảng $381$ triệu tấn nhựa.", "Of all the plastic waste generated up to $2015$, only about $9\\%$ had been recycled. In $2015$ the world produced about $381$ million tonnes of plastic."⟩]
  sections := [
    { heading := ⟨"Mắt xích và khối lượng phân tử", "Repeat units and molecular mass"⟩, paras := [
      ⟨"Mô hình giả định: mọi mắt xích giống nhau, và $n$ là một số trung bình, vì các mạch trong cùng một mẫu có độ dài khác nhau. Khi đó:", "The model assumes all repeat units are identical, and $n$ is an average, because chains in one sample differ in length. Then:"⟩,
      ⟨"$M = n \\cdot M_{\\mathrm{mx}} = 28\\,n\\,\\mathrm{g/mol}$ với PE, còn $M = 28\\,n\\,\\mathrm{kg/mol}$ khi $n$ tính bằng nghìn.", "$M = n \\cdot M_{\\mathrm{mx}} = 28\\,n\\,\\mathrm{g/mol}$ for PE, and $M = 28\\,n\\,\\mathrm{kg/mol}$ when $n$ is counted in thousands."⟩,
      ⟨"Trong đó $M$ là khối lượng phân tử ($\\mathrm{g/mol}$), $n$ là số mắt xích, và $M_{\\mathrm{mx}}$ là khối lượng một mắt xích ($\\mathrm{g/mol}$). Với PE, $M_{\\mathrm{mx}} = 28\\,\\mathrm{g/mol}$.", "Here $M$ is the molecular mass ($\\mathrm{g/mol}$), $n$ the number of repeat units, and $M_{\\mathrm{mx}}$ the mass of one unit ($\\mathrm{g/mol}$). For PE, $M_{\\mathrm{mx}} = 28\\,\\mathrm{g/mol}$."⟩,
      ⟨"Ví dụ: với $n = 10\\,000$, $M = 28 \\times 10\\,000 = 280\\,000\\,\\mathrm{g/mol}$, tức $280\\,\\mathrm{kg/mol}$. Đây là cách viết $M = 28n\\,\\mathrm{kg/mol}$ với $n$ tính bằng nghìn, cho $n = 10$.", "Worked example: with $n = 10\\,000$, $M = 28 \\times 10\\,000 = 280\\,000\\,\\mathrm{g/mol}$, which is $280\\,\\mathrm{kg/mol}$. In the form $M = 28n\\,\\mathrm{kg/mol}$ with $n$ in thousands, this is $n = 10$."⟩] },
    { heading := ⟨"Chất dẻo, cao su và tơ", "Plastics, rubber and fibres"⟩, paras := [
      ⟨"Các loại polime quen thuộc khác nhau ở mắt xích: PP ($42\\,\\mathrm{g/mol}$) làm đồ nhựa và túi, PS ($104\\,\\mathrm{g/mol}$) làm xốp, còn cao su thiên nhiên là polime của isopren $\\mathrm{C_5H_8}$ ($68\\,\\mathrm{g/mol}$). Tơ là polime dạng sợi dài mảnh.", "Familiar polymers differ in their repeat units: PP ($42\\,\\mathrm{g/mol}$) makes containers and bags, PS ($104\\,\\mathrm{g/mol}$) makes foam, and natural rubber is a polymer of isoprene $\\mathrm{C_5H_8}$ ($68\\,\\mathrm{g/mol}$). Fibres are long thin polymer strands."⟩,
      ⟨"Etilen là hiđrocacbon đơn giản nên PE được tạo ra từ nguồn hiđrocacbon; xem thêm [Hiđrocacbon và nhiên liệu](lesson:hidrocacbon-va-nhien-lieu).", "Ethylene is a simple hydrocarbon, so PE is made from hydrocarbon feedstock. See also [Hydrocarbons and fuels](lesson:hidrocacbon-va-nhien-lieu)."⟩] },
    { heading := ⟨"Nối ngang, độ cứng và rác nhựa", "Cross-links, stiffness and plastic waste"⟩, paras := [
      ⟨"Lưu hóa cao su bằng lưu huỳnh tạo các cầu nối giữa các mạch. Khi kéo, mạch không trượt tự do; khi thôi kéo, mạch trở về hình dạng cũ, nên cao su đàn hồi và bền hơn.", "Vulcanising rubber with sulfur builds bridges between chains. When stretched, the chains cannot slide freely; when released, they return to shape, so rubber is elastic and tougher."⟩,
      ⟨"Polime bền nên tồn tại rất lâu trong môi trường. Giảm rác nhựa bắt đầu từ tiết kiệm, tái sử dụng và phân loại trước khi tái chế.", "Polymers are durable, so they persist in the environment for a very long time. Cutting plastic waste starts with using less, reusing and sorting before recycling."⟩] }]
  confusions := [
    ⟨"Polime không phải một chất đồng nhất: các mạch có độ dài khác nhau, nên $M$ là giá trị trung bình.", "A polymer is not a uniform substance: chains differ in length, so $M$ is an average value."⟩,
    ⟨"Nhựa 'phân hủy sinh học' không có nghĩa là tự mất ở mọi nơi; nhiều loại chỉ phân hủy trong điều kiện riêng.", "A 'biodegradable' plastic does not vanish everywhere; many break down only under specific conditions."⟩,
    ⟨"Tái chế khác tái sử dụng: tái chế nấu lại thành vật liệu mới, còn tái sử dụng dùng lại nguyên vật dụng.", "Recycling differs from reuse: recycling melts material into something new, while reuse uses the item again as it is."⟩]
  selfCheck := [
    { q := ⟨"PP có $M = 84\\,000\\,\\mathrm{g/mol}$, vậy $n$ bằng bao nhiêu?", "A PP chain has $M = 84\\,000\\,\\mathrm{g/mol}$. What is $n$?"⟩, a := ⟨"$n = 84\\,000 / 42 = 2\\,000$ mắt xích.", "$n = 84\\,000 / 42 = 2\\,000$ repeat units."⟩ },
    { q := ⟨"Polime nào được tạo từ etilen?", "Which polymer is made from ethylene?"⟩, a := ⟨"Polietilen (PE).", "Polyethylene (PE)."⟩ },
    { q := ⟨"Vì sao lưu hóa làm cao su bền và đàn hồi hơn?", "Why does vulcanisation make rubber stronger and more elastic?"⟩, a := ⟨"Lưu huỳnh tạo các cầu nối giữa các mạch, nên mạch không trượt tự do khi kéo và trở về hình dạng khi thôi kéo.", "Sulfur forms bridges between chains, so they cannot slide freely when stretched and return to shape when released."⟩ }]
  scene := {
    alt := ⟨"Mạch polime cuộn rối với n mắt xích; kéo n để thấy khối lượng phân tử tăng theo tỉ lệ 28n kg/mol.", "A tangled polymer chain of n repeat units: drag n to see the molecular mass grow as 28n kg/mol."⟩
    altLong := ⟨"Mô hình 3D là một mạch polime cuộn rối gồm các hạt cam và xanh xen kẽ, với số hạt tăng theo n. Đồ thị bên cạnh vẽ khối lượng phân tử theo số mắt xích, tính bằng nghìn, từ 1 đến 50.", "The 3D model is a tangled polymer chain of alternating amber and cyan beads, with more beads as n grows. A graph beside it plots molecular mass against the repeat-unit count, in thousands, from 1 to 50."⟩
    caption := ⟨"Kéo $n$ từ $1$ đến $50$ nghìn mắt xích. Công thức $M = 28n\\,\\mathrm{kg/mol}$ với $n$ tính bằng nghìn; $n = 10$ cho $M = 280\\,\\mathrm{kg/mol}$. Mỗi hạt là $250$ mắt xích, và hình cuộn chỉ minh họa.", "Drag $n$ from $1$ to $50$ thousand repeat units. The formula is $M = 28n\\,\\mathrm{kg/mol}$ with $n$ in thousands; $n = 10$ gives $M = 280\\,\\mathrm{kg/mol}$. Each bead stands for $250$ units, and the coil shape is illustrative."⟩
    labels := [⟨"first", ⟨"n (nghìn)", "n (thousand)"⟩⟩, ⟨"result", ⟨"M (kg/mol)", "M (kg/mol)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.PolimeVaVatLieu
