import Knowledge.Basic
namespace Knowledge.Data.SatThepVaSuGi
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }

def facts : List Fact := [
  { id := "st-khu", concept := "sat-thep",
    statement := ⟨"Trong lò cao, khí $\\mathrm{CO}$ khử quặng: $\\mathrm{Fe_2O_3} + 3\\mathrm{CO} \\rightarrow 2\\mathrm{Fe} + 3\\mathrm{CO_2}$.", "In a blast furnace, $\\mathrm{CO}$ reduces the ore: $\\mathrm{Fe_2O_3} + 3\\mathrm{CO} \\rightarrow 2\\mathrm{Fe} + 3\\mathrm{CO_2}$."⟩,
    sources := [hoa 9] },
  { id := "st-gang", concept := "sat-thep",
    statement := ⟨"Gang là hợp kim sắt chứa từ $2$ đến $5\\%$ cacbon.", "Cast iron is an iron alloy containing $2$ to $5\\%$ carbon."⟩,
    sources := [hoa 9] },
  { id := "st-thep", concept := "sat-thep",
    statement := ⟨"Thép chứa dưới $2\\%$ cacbon.", "Steel contains less than $2\\%$ carbon."⟩,
    quantity := some ⟨2, 0, "%"⟩, sources := [hoa 9] },
  { id := "st-gi", concept := "sat-thep",
    statement := ⟨"Sắt gỉ khi có cả nước và oxi; muối làm gỉ nhanh hơn.", "Iron rusts when both water and oxygen are present; salt makes it rust faster."⟩,
    sources := [hoa 12] },
  { id := "st-ti-le", concept := "sat-thep",
    statement := ⟨"Sắt chiếm $70\\%$ khối lượng $\\mathrm{Fe_2O_3}$.", "Iron makes up $70\\%$ of the mass of $\\mathrm{Fe_2O_3}$."⟩,
    quantity := some ⟨70, 0, "%"⟩, sources := [hoa 9] }
]

def lesson : Option Lesson := some {
  slug := "sat-thep-va-su-gi"
  description := ⟨"Giải thích vì sao sắt gỉ khi có nước và oxi, vì sao inox và mạ kẽm chống gỉ, và tính khối lượng sắt thu được từ quặng.", "Explain why iron rusts with water and oxygen, why stainless steel and zinc coating resist rust, and how much iron a tonne of ore gives."⟩
  lead := ⟨"Vì sao chiếc xe đạp thép để ngoài mưa lâu ngày bị gỉ, còn nồi inox thì bền hơn nhiều dù cũng chứa sắt? Câu trả lời nằm ở việc sắt kết hợp với oxi và ở lớp màng bảo vệ bề mặt.", "Why does a steel bicycle left out in the rain rust, while a stainless steel pot lasts far longer even though it also contains iron? The answer lies in how iron combines with oxygen and in the surface film that protects it."⟩
  concepts := ["sat-thep"]
  core := [
    ⟨"Quặng sắt chứa $\\mathrm{Fe_2O_3}$. Trong lò cao, khí $\\mathrm{CO}$ lấy oxi ra khỏi sắt: $\\mathrm{Fe_2O_3} + 3\\mathrm{CO} \\rightarrow 2\\mathrm{Fe} + 3\\mathrm{CO_2}$.", "Iron ore contains $\\mathrm{Fe_2O_3}$. In the blast furnace, $\\mathrm{CO}$ gas takes the oxygen away from the iron: $\\mathrm{Fe_2O_3} + 3\\mathrm{CO} \\rightarrow 2\\mathrm{Fe} + 3\\mathrm{CO_2}$."⟩,
    ⟨"Gang là hợp kim sắt chứa từ $2$ đến $5\\%$ cacbon; thép chứa dưới $2\\%$ cacbon. Hàm lượng cacbon quyết định tính chất: gang cứng nhưng giòn, thép dẻo hơn.", "Cast iron is an iron alloy with $2$ to $5\\%$ carbon; steel has less than $2\\%$ carbon. The carbon content decides the properties: cast iron is hard but brittle, steel is more ductile."⟩,
    ⟨"Sắt gỉ khi có cả nước và oxi, và muối làm gỉ nhanh hơn. Gỉ sắt là oxit xốp, bong ra và để lộ sắt mới bên dưới, nên không bảo vệ được sắt.", "Iron rusts when both water and oxygen are present, and salt makes it faster. Rust is a porous oxide that flakes off and exposes fresh iron beneath, so it does not protect the metal."⟩,
    ⟨"Muốn chống gỉ, ta cắt nước hoặc oxi: sơn và dầu mỡ tạo màng ngăn, mạ kẽm dùng kẽm hoạt động hơn để bảo vệ sắt, còn inox có crom tạo màng oxit mỏng bền.", "To stop rust, cut off water or oxygen: paint and grease form a barrier, zinc plating uses a more active metal to protect the iron, and stainless steel with chromium forms a thin, durable oxide film."⟩]
  sections := [
    { heading := ⟨"Từ quặng đến sắt", "From ore to iron"⟩, paras := [
      ⟨"Nếu quặng chứa $p\\%$ khối lượng $\\mathrm{Fe_2O_3}$ và toàn bộ sắt được thu hồi, khối lượng sắt trong $1000\\,\\mathrm{kg}$ quặng là $m = 1000 \\times \\dfrac{p}{100} \\times \\dfrac{112}{160} = 7p\\,\\mathrm{kg}$. Trong đó $p$ là phần trăm $\\mathrm{Fe_2O_3}$ (%), $112$ là khối lượng mol của $2\\mathrm{Fe}$ và $160$ là khối lượng mol của $\\mathrm{Fe_2O_3}$, với $\\mathrm{Fe} = 56$ và $\\mathrm{O} = 16$ ($\\mathrm{g/mol}$).",
       "If the ore contains $p\\%$ $\\mathrm{Fe_2O_3}$ by mass and all of the iron is recovered, the iron in $1000\\,\\mathrm{kg}$ of ore is $m = 1000 \\times \\dfrac{p}{100} \\times \\dfrac{112}{160} = 7p\\,\\mathrm{kg}$. Here $p$ is the percentage of $\\mathrm{Fe_2O_3}$, $112$ is the molar mass of $2\\mathrm{Fe}$ and $160$ that of $\\mathrm{Fe_2O_3}$, with $\\mathrm{Fe} = 56$ and $\\mathrm{O} = 16$ ($\\mathrm{g/mol}$)."⟩,
      ⟨"Mô hình giả định toàn bộ sắt được thu hồi và $\\mathrm{Fe_2O_3}$ là nguồn sắt duy nhất, bỏ qua tạp chất. Với $p = 60$: $m = 7 \\times 60 = 420\\,\\mathrm{kg}$.",
       "The model assumes all the iron is recovered and that $\\mathrm{Fe_2O_3}$ is the only source of iron, ignoring impurities. With $p = 60$: $m = 7 \\times 60 = 420\\,\\mathrm{kg}$."⟩] },
    { heading := ⟨"Vì sao sắt gỉ còn inox thì bền hơn", "Why iron rusts while stainless steel lasts"⟩, paras := [
      ⟨"Lớp gỉ của sắt xốp và bong ra nên nước và oxi tiếp tục thấm tới sắt mới. Nhôm khác: oxit nhôm đặc và bám chặt, nên ngăn được kim loại bên dưới. Inox có ít nhất khoảng $10.5\\%$ crom, tạo màng oxit crom rất mỏng, bền và tự phục hồi khi bề mặt còn đủ crom.",
       "Rust on iron is porous and flakes off, so water and oxygen keep reaching fresh metal. Aluminium differs: its oxide is dense and clings tightly, shielding the metal below. Stainless steel has at least about $10.5\\%$ chromium, which forms a very thin, durable chromium oxide film that repairs itself while enough chromium remains at the surface."⟩],
      table := some {
        caption := ⟨"Lớp oxit bảo vệ kim loại", "Oxide layer and protection"⟩,
        header := [⟨"Kim loại", "Metal"⟩, ⟨"Lớp oxit", "Oxide layer"⟩, ⟨"Có bảo vệ không?", "Protective?"⟩],
        rows := [
          [⟨"Sắt", "Iron"⟩, ⟨"Gỉ xốp, bong ra", "Porous, flakes off"⟩, ⟨"Không", "No"⟩],
          [⟨"Nhôm", "Aluminium"⟩, ⟨"Oxit đặc, bám chặt", "Dense, clings tightly"⟩, ⟨"Có", "Yes"⟩],
          [⟨"Inox (có ít nhất khoảng $10.5\\%$ crom)", "Stainless steel (at least about $10.5\\%$ chromium)"⟩, ⟨"Màng crom oxit rất mỏng", "Very thin chromium oxide film"⟩, ⟨"Có, khi màng còn nguyên", "Yes, while the film is intact"⟩]] } },
    { heading := ⟨"Mạ kẽm và kim loại hy sinh", "Zinc coating and sacrificial metal"⟩, paras := [
      ⟨"Mạ kẽm phủ kẽm lên thép. Kẽm hoạt động hơn sắt nên bị ăn mòn trước, hy sinh để bảo vệ sắt bên dưới. Khi lớp mạ bị trầy xước, thép lộ ra vẫn được bảo vệ một thời gian vì kẽm xung quanh bị ăn mòn trước.",
       "Zinc coating covers steel with zinc. Zinc is more active than iron, so it corrodes first and sacrifices itself to protect the iron beneath. Even when the coating is scratched, the exposed steel stays protected for a time because the surrounding zinc corrodes first."⟩] }
  ]
  confusions := [
    ⟨"Inox vẫn có thể gỉ, nhất là trong nước muối hoặc khi bề mặt bị trầy xước làm mất màng bảo vệ.", "Stainless steel can still rust, especially in salt water or when a scratch removes the protective film."⟩,
    ⟨"Sắt cần cả nước và oxi để gỉ. Trong nước đã đun sôi để đuổi hết khí và đậy kín, hoặc trong không khí khô, sắt hầu như không gỉ.", "Iron needs both water and oxygen to rust. In water that has been boiled to drive out dissolved air and then sealed, or in dry air, iron barely rusts."⟩,
    ⟨"Gang không phải sắt nguyên chất. Gang là hợp kim sắt có nhiều cacbon hơn thép.", "Cast iron is not pure iron. It is an iron alloy with more carbon than steel."⟩]
  selfCheck := [
    { q := ⟨"Quặng chứa $50\\%$ $\\mathrm{Fe_2O_3}$. Nếu thu hồi hết sắt từ $1$ tấn quặng, được bao nhiêu $\\mathrm{kg}$ sắt?", "The ore contains $50\\%$ $\\mathrm{Fe_2O_3}$. If all the iron is recovered from $1$ tonne of ore, how many $\\mathrm{kg}$ of iron do you get?"⟩,
      a := ⟨"$m = 7 \\times 50 = 350\\,\\mathrm{kg}$.", "$m = 7 \\times 50 = 350\\,\\mathrm{kg}$."⟩ },
    { q := ⟨"Lớp kẽm trên thép bị trầy để lộ thép ra. Vì sao thép tại chỗ đó vẫn ít bị gỉ hơn so với thép không mạ?", "A zinc coating is scratched and exposes steel. Why does the exposed steel still rust less than unplated steel?"⟩,
      a := ⟨"Kẽm hoạt động hơn sắt nên bị ăn mòn trước, hy sinh để bảo vệ sắt xung quanh. Kẽm dần hao mòn, nhưng sắt vẫn được bảo vệ một thời gian.", "Zinc is more active than iron, so it corrodes first and sacrifices itself to protect the surrounding iron. The zinc slowly wears away, but the iron stays protected for a while."⟩ },
    { q := ⟨"Gang có $3\\%$ cacbon thì được gọi là gang hay thép?", "Is a metal with $3\\%$ carbon called cast iron or steel?"⟩,
      a := ⟨"Gang, vì gang chứa từ $2$ đến $5\\%$ cacbon, còn thép chứa dưới $2\\%$.", "Cast iron, because cast iron contains $2$ to $5\\%$ carbon while steel contains less than $2\\%$."⟩ }]
  scene := {
    alt := ⟨"100 khối quặng, hồng là Fe₂O₃, xanh là đá tạp; thỏi trắng là sắt thu được, kèm đồ thị khối lượng sắt.", "100 blocks of ore, pink Fe₂O₃ and blue waste rock; the white bar is the iron recovered, beside a graph of iron mass."⟩
    altLong := ⟨"Mô hình 3D có 100 khối quặng; phần khối hồng tăng theo phần trăm Fe₂O₃, còn lại là đá tạp xanh. Thỏi trắng cao dần theo lượng sắt thu được, bên cạnh là đồ thị khối lượng sắt theo phần trăm.", "The 3D model has 100 ore blocks; the pink share grows with the Fe₂O₃ percentage and the rest is blue waste rock. The white bar rises with the iron recovered, beside a graph of iron mass against percentage."⟩
    caption := ⟨"Kéo phần trăm $\\mathrm{Fe_2O_3}$ từ $0$ đến $100\\%$ để thấy khối lượng sắt tăng; tại $60\\%$, $m = 7 \\times 60 = 420\\,\\mathrm{kg}$ cho mỗi tấn quặng. Giả định thu hồi hết sắt và chỉ có $\\mathrm{Fe_2O_3}$ là nguồn sắt; các khối chỉ là minh họa.", "Drag the $\\mathrm{Fe_2O_3}$ percentage from $0$ to $100\\%$ to see the iron mass rise; at $60\\%$, $m = 7 \\times 60 = 420\\,\\mathrm{kg}$ per tonne of ore. The model assumes all the iron is recovered and $\\mathrm{Fe_2O_3}$ is the only source; the blocks are illustrations."⟩
    labels := [⟨"first", ⟨"Fe₂O₃ trong quặng (%)", "Fe₂O₃ in ore (%)"⟩⟩, ⟨"result", ⟨"m(Fe) (kg)", "m(Fe) (kg)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.SatThepVaSuGi
