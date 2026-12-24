import Knowledge.Basic
namespace Knowledge.Data.NuocCungDaVoiHangDong
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }

def facts : List Fact := [
  { id := "ncg-dinh-nghia", concept := "nuoc-cung",
    statement := ⟨"Nước cứng chứa nhiều ion $\\mathrm{Ca^{2+}}$ và $\\mathrm{Mg^{2+}}$.", "Hard water contains many $\\mathrm{Ca^{2+}}$ and $\\mathrm{Mg^{2+}}$ ions."⟩,
    sources := [hoa 12] },
  { id := "ncg-phan-ung", concept := "nuoc-cung",
    statement := ⟨"$\\mathrm{Ca(HCO_3)_2} \\rightarrow \\mathrm{CaCO_3} + \\mathrm{CO_2} + \\mathrm{H_2O}$ khi đun nóng; chiều ngược lại hòa tan đá vôi.", "$\\mathrm{Ca(HCO_3)_2} \\rightarrow \\mathrm{CaCO_3} + \\mathrm{CO_2} + \\mathrm{H_2O}$ on heating; the reverse direction dissolves limestone."⟩,
    sources := [hoa 12] },
  { id := "ncg-tam-thoi", concept := "nuoc-cung",
    statement := ⟨"Độ cứng tạm thời do hiđrocacbonat gây ra và mất khi đun sôi; độ cứng vĩnh cửu do clorua, sunfat gây ra thì không mất.", "Temporary hardness, caused by bicarbonates, is lost on boiling; permanent hardness, caused by chlorides and sulphates, is not."⟩,
    sources := [hoa 12] },
  { id := "ncg-vi-du", concept := "nuoc-cung",
    statement := ⟨"Đun $100\\,\\mathrm{L}$ nước có độ cứng tạm thời $200\\,\\mathrm{mg/L}$ để lại tối đa $20\\,\\mathrm{g}$ cặn.", "Boiling $100\\,\\mathrm{L}$ of water with temporary hardness of $200\\,\\mathrm{mg/L}$ leaves at most $20\\,\\mathrm{g}$ of scale."⟩,
    quantity := some ⟨20, 0, "g"⟩, sources := [hoa 12] }
]

def lesson : Option Lesson := some {
  slug := "nuoc-cung-da-voi-hang-dong"
  description := ⟨"Giải thích vì sao nước cứng để lại cặn trong ấm, vì sao đá vôi tạo hang động và nhũ đá, và tính lượng cặn tối đa từ độ cứng.", "Explain why hard water leaves scale in a kettle, why limestone forms caves and stalactites, and how to estimate the maximum scale from hardness."⟩
  lead := ⟨"Vì sao ấm đun nước lâu ngày có lớp cặn trắng dưới đáy, còn trong các hang đá vôi lại có nhũ đá buông từ trần? Hai hiện tượng đều đến từ canxi cacbonat, chất có trong đá vôi.", "Why does a kettle used for years grow a white crust on its base, while limestone caves hang stalactites from the ceiling? Both come from calcium carbonate, the stuff of limestone."⟩
  concepts := ["nuoc-cung"]
  core := [
    ⟨"Nước cứng là nước chứa nhiều ion $\\mathrm{Ca^{2+}}$ và $\\mathrm{Mg^{2+}}$, lấy từ đá vôi và các lớp đất đá mà nước chảy qua.", "Hard water contains many $\\mathrm{Ca^{2+}}$ and $\\mathrm{Mg^{2+}}$ ions, picked up from limestone and the rock layers the water flows through."⟩,
    ⟨"Nước mưa hấp thụ $\\mathrm{CO_2}$ nên hòa tan đá vôi thành canxi hiđrocacbonat tan trong nước. Khi đun nóng, hoặc khi nước nhỏ giọt trong hang và mất bớt $\\mathrm{CO_2}$, canxi cacbonat kết tủa lại.", "Rainwater takes up $\\mathrm{CO_2}$ and dissolves limestone into calcium bicarbonate, which stays in solution. On heating, or when water drips in a cave and loses $\\mathrm{CO_2}$, calcium carbonate precipitates again."⟩,
    ⟨"Độ cứng tạm thời do hiđrocacbonat gây ra, mất khi đun sôi. Độ cứng vĩnh cửu do clorua hoặc sunfat gây ra, đun sôi không bỏ được.", "Temporary hardness comes from bicarbonates and disappears on boiling. Permanent hardness comes from chlorides or sulphates and boiling does not remove it."⟩,
    ⟨"Giấm (axit axetic) hòa tan cặn trong ấm vì cặn là $\\mathrm{CaCO_3}$ và axit phản ứng với nó tạo muối tan, $\\mathrm{CO_2}$ và nước.", "Vinegar (acetic acid) dissolves kettle scale because the scale is $\\mathrm{CaCO_3}$, and the acid reacts with it to form a soluble salt, $\\mathrm{CO_2}$ and water."⟩]
  sections := [
    { heading := ⟨"Đá vôi, hang động và ấm nước", "Limestone, caves and the kettle"⟩, paras := [
      ⟨"Nước mưa có $\\mathrm{CO_2}$ hòa tan nên hơi có tính axit, nó từ từ ăn mòn đá vôi và tạo thành canxi hiđrocacbonat tan trong nước. Khi nước nhỏ giọt và mất bớt $\\mathrm{CO_2}$, canxi cacbonat kết tủa thành nhũ đá treo trên trần hang, còn măng đá mọc từ nền. Các hang đá vôi như Phong Nha hay Hạ Long hình thành theo cách này qua một thời gian rất dài.",
       "Rainwater containing dissolved $\\mathrm{CO_2}$ is slightly acidic, so it slowly eats into limestone and forms calcium bicarbonate, which stays dissolved. When that water drips and loses $\\mathrm{CO_2}$, calcium carbonate deposits as stalactites hanging from the ceiling, while stalagmites grow from the floor. Limestone caves such as Phong Nha and Hạ Long form this way over very long periods."⟩,
      ⟨"Trong ấm, đun nóng đẩy phản ứng theo chiều ngược lại. Hiđrocacbonat chuyển thành kết tủa, nên lớp cặn trắng dày dần dưới đáy và thành ấm:",
       "In a kettle, heating drives the reaction the other way. The bicarbonate turns into a precipitate, so a white scale builds up on the base and walls:"⟩,
      ⟨"$\\mathrm{Ca(HCO_3)_2} \\rightarrow \\mathrm{CaCO_3} + \\mathrm{CO_2} + \\mathrm{H_2O}$",
       "$\\mathrm{Ca(HCO_3)_2} \\rightarrow \\mathrm{CaCO_3} + \\mathrm{CO_2} + \\mathrm{H_2O}$"⟩] },
    { heading := ⟨"Lượng cặn tối đa", "The most scale that can form"⟩, paras := [
      ⟨"Độ cứng tạm thời $200\\,\\mathrm{mg/L}$ quy ra $\\mathrm{CaCO_3}$ nghĩa là mỗi lít nước chứa tương đương $200\\,\\mathrm{mg}$ canxi cacbonat. Nếu toàn bộ kết tủa khi đun, mỗi lít cho tối đa $0.2\\,\\mathrm{g}$ cặn:",
       "Temporary hardness of $200\\,\\mathrm{mg/L}$ expressed as $\\mathrm{CaCO_3}$ means each litre holds the equivalent of $200\\,\\mathrm{mg}$ of calcium carbonate. If all of it precipitates on heating, each litre gives at most $0.2\\,\\mathrm{g}$ of scale:"⟩,
      ⟨"$m = 0.2\\,V$, trong đó $m$ là khối lượng cặn $\\mathrm{CaCO_3}$ ($\\mathrm{g}$) và $V$ là thể tích nước ($\\mathrm{L}$). Mô hình giả định toàn bộ độ cứng tạm thời kết tủa, nên đây là cận trên. Với $V = 100\\,\\mathrm{L}$: $m = 0.2 \\times 100 = 20\\,\\mathrm{g}$.",
       "$m = 0.2\\,V$, where $m$ is the mass of $\\mathrm{CaCO_3}$ scale ($\\mathrm{g}$) and $V$ is the water volume ($\\mathrm{L}$). The model assumes all the temporary hardness precipitates, so this is an upper limit. With $V = 100\\,\\mathrm{L}$: $m = 0.2 \\times 100 = 20\\,\\mathrm{g}$."⟩] },
    { heading := ⟨"Vì sao có hai loại độ cứng", "Why there are two kinds of hardness"⟩, paras := [
      ⟨"Hai loại độ cứng khác nhau ở gốc axit đi kèm ion canxi và magie. Gốc hiđrocacbonat tạo kết tủa khi đun, còn gốc clorua và sunfat thì không, nên đun sôi không giải quyết được loại vĩnh cửu.",
       "The two kinds differ in the anion that comes with the calcium and magnesium ions. Bicarbonate forms a precipitate on heating, while chloride and sulphate do not, so boiling cannot remove permanent hardness."⟩,
      ⟨"Làm mềm nước bằng trao đổi ion: hạt nhựa đặc biệt giữ lại $\\mathrm{Ca^{2+}}$ và $\\mathrm{Mg^{2+}}$, đồng thời nhả ion natri ra nước, nên cặn không còn kết tủa.",
       "Water can be softened by ion exchange: special resin beads hold $\\mathrm{Ca^{2+}}$ and $\\mathrm{Mg^{2+}}$ and release sodium ions into the water, so scale no longer forms."⟩],
      table := some {
        caption := ⟨"Hai loại độ cứng", "Two kinds of hardness"⟩,
        header := [⟨"Loại", "Type"⟩, ⟨"Gốc đi kèm", "Anion involved"⟩, ⟨"Đun sôi có bỏ được không?", "Removed by boiling?"⟩],
        rows := [
          [⟨"Tạm thời", "Temporary"⟩, ⟨"Hiđrocacbonat", "Bicarbonate"⟩, ⟨"Có", "Yes"⟩],
          [⟨"Vĩnh cửu", "Permanent"⟩, ⟨"Clorua hoặc sunfat", "Chloride or sulphate"⟩, ⟨"Không", "No"⟩]] } }
  ]
  confusions := [
    ⟨"Nước cứng không phải nước độc. Chủ yếu nó gây phiền: tốn xà phòng, bám cặn trong ấm và đường ống.", "Hard water is not poisonous. Its main effects are nuisance ones: it uses up soap and leaves scale in kettles and pipes."⟩,
    ⟨"Đun sôi chỉ bỏ được độ cứng tạm thời. Độ cứng vĩnh cửu do clorua hoặc sunfat không mất khi đun sôi.", "Boiling removes only temporary hardness. Permanent hardness from chlorides or sulphates is not removed by boiling."⟩,
    ⟨"Cặn trắng trong ấm không phải bụi bẩn. Đó là canxi cacbonat kết tủa từ chính các ion hòa tan trong nước, và một axit yếu như giấm hòa tan được nó.", "White scale in a kettle is not dirt. It is calcium carbonate precipitated from the ions dissolved in the water, and a weak acid such as vinegar dissolves it."⟩]
  selfCheck := [
    { q := ⟨"Đun $250\\,\\mathrm{L}$ nước có độ cứng tạm thời $200\\,\\mathrm{mg/L}$ quy ra $\\mathrm{CaCO_3}$. Cặn tối đa là bao nhiêu gam?", "Water with temporary hardness of $200\\,\\mathrm{mg/L}$ as $\\mathrm{CaCO_3}$ is boiled, $250\\,\\mathrm{L}$ in all. What is the maximum scale in grams?"⟩,
      a := ⟨"$m = 0.2 \\times 250 = 50\\,\\mathrm{g}$.", "$m = 0.2 \\times 250 = 50\\,\\mathrm{g}$."⟩ },
    { q := ⟨"Một cốc nước có độ cứng tạm thời $200\\,\\mathrm{mg/L}$ được đun sôi. Nước sau đó còn giữ độ cứng tạm thời không?", "A cup of water with temporary hardness of $200\\,\\mathrm{mg/L}$ is boiled. Does the water still keep its temporary hardness?"⟩,
      a := ⟨"Gần như không: đun sôi chuyển hiđrocacbonat thành kết tủa $\\mathrm{CaCO_3}$, nên độ cứng tạm thời mất đi. Theo mô hình, cặn tối đa là $0.2\\,\\mathrm{g}$ mỗi lít.", "Almost not: boiling turns the bicarbonate into $\\mathrm{CaCO_3}$ precipitate, so the temporary hardness is gone. In the model the maximum scale is $0.2\\,\\mathrm{g}$ per litre."⟩ },
    { q := ⟨"Vì sao giấm làm sạch được cặn trong ấm?", "Why does vinegar clean scale from a kettle?"⟩,
      a := ⟨"Cặn là $\\mathrm{CaCO_3}$. Axit trong giấm phản ứng với nó tạo muối tan, $\\mathrm{CO_2}$ và nước, nên cặn bị hòa tan và trôi đi.", "The scale is $\\mathrm{CaCO_3}$. The acid in vinegar reacts with it to form a soluble salt, $\\mathrm{CO_2}$ and water, so the scale dissolves and washes away."⟩ }]
  scene := {
    alt := ⟨"Ấm có lớp cặn trắng dày dần; nhũ đá và măng đá cùng từ một chất, kèm đồ thị cặn theo thể tích nước.", "A kettle with a growing white scale; stalactites and stalagmites form from the same substance, beside a graph of scale against volume."⟩
    altLong := ⟨"Ấm nước xanh bên trái, lớp cặn trắng dưới đáy dày theo khối lượng cặn. Bên phải, nhũ đá và măng đá mọc từ cùng chất ấy, và đồ thị cặn theo thể tích nước nằm bên cạnh.", "The kettle outline is on the left with white scale thickening at its base. On the right, stalagmite and stalactite are built from the same substance, beside a graph of scale against water volume."⟩
    caption := ⟨"Kéo thể tích nước $V$ từ $0$ đến $500\\,\\mathrm{L}$ để thấy cặn tăng theo $m = 0.2\\,V$; tại $V = 100\\,\\mathrm{L}$, $m = 20\\,\\mathrm{g}$. Đây là cận trên, giả định toàn bộ độ cứng tạm thời kết tủa hết. Ấm và hang chỉ minh họa.", "Drag the water volume $V$ from $0$ to $500\\,\\mathrm{L}$ to see scale grow as $m = 0.2\\,V$; at $V = 100\\,\\mathrm{L}$, $m = 20\\,\\mathrm{g}$. This is an upper limit, assuming all the temporary hardness precipitates. The kettle and cave are illustrations."⟩
    labels := [⟨"first", ⟨"V (L)", "V (L)"⟩⟩, ⟨"result", ⟨"Cặn CaCO₃ (g)", "CaCO₃ scale (g)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.NuocCungDaVoiHangDong
