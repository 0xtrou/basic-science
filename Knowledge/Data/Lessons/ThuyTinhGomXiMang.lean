import Knowledge.Basic
namespace Knowledge.Data.ThuyTinhGomXiMang
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }

def facts : List Fact := [
  { id := "tx-nung-voi", concept := "thuy-tinh-xi-mang",
    statement := ⟨"Nung đá vôi: $\\mathrm{CaCO_3} \\rightarrow \\mathrm{CaO} + \\mathrm{CO_2}$; $1000\\,\\mathrm{kg}$ đá vôi nguyên chất cho tối đa $440\\,\\mathrm{kg}$ $\\mathrm{CO_2}$.", "Heating limestone: $\\mathrm{CaCO_3} \\rightarrow \\mathrm{CaO} + \\mathrm{CO_2}$; $1000\\,\\mathrm{kg}$ of pure limestone gives at most $440\\,\\mathrm{kg}$ of $\\mathrm{CO_2}$."⟩,
    quantity := some ⟨440, 0, "kg"⟩, sources := [hoa 9] },
  { id := "tx-thuy-tinh", concept := "thuy-tinh-xi-mang",
    statement := ⟨"Thủy tinh thường làm từ cát thạch anh, sôđa và đá vôi, thành phần gần đúng $\\mathrm{Na_2O \\cdot CaO \\cdot 6SiO_2}$.", "Common glass is made from quartz sand, soda and limestone, with an approximate composition of $\\mathrm{Na_2O \\cdot CaO \\cdot 6SiO_2}$."⟩,
    sources := [hoa 11] },
  { id := "tx-vo-dinh-hinh", concept := "thuy-tinh-xi-mang",
    statement := ⟨"Thủy tinh là chất rắn vô định hình. Tính toán cho thấy ở nhiệt độ phòng nó chảy chậm đến mức không thể giải thích việc kính nhà thờ cổ dày ở đáy bằng sự chảy.", "Glass is an amorphous solid. Calculations show that at room temperature it flows so slowly that flow cannot explain why old cathedral glass is thicker at the bottom."⟩,
    sources := [{ subject := .hoa, lop := 0, ext := some "Zanotto, E. D. (1998). Do cathedral glasses flow? American Journal of Physics 66(5), 392-395." }] },
  { id := "tx-phat-thai", concept := "thuy-tinh-xi-mang",
    statement := ⟨"Riêng phản ứng phân hủy đá vôi khi làm xi măng thải khoảng $1.45\\times10^{9}$ tấn $\\mathrm{CO_2}$ trong năm 2016, khoảng $4\\%$ lượng thải từ nhiên liệu hóa thạch.", "The limestone decomposition reaction alone in cement making released about $1.45\\times10^{9}$ tonnes of $\\mathrm{CO_2}$ in 2016, about $4\\%$ of emissions from fossil fuels."⟩,
    quantity := some ⟨145, 7, "tấn"⟩,
    sources := [{ subject := .hoa, lop := 0, ext := some "Andrew, R. M. (2018). Global CO2 emissions from cement production. Earth System Science Data 10, 195-217." }] }
]

def lesson : Option Lesson := some {
  slug := "thuy-tinh-gom-xi-mang"
  description := ⟨"Vì sao thủy tinh không có điểm nóng chảy rõ, vì sao bê tông cần giữ ẩm, và vì sao nung đá vôi thải CO₂.", "Why glass has no sharp melting point, why concrete must stay wet, and why burning limestone releases CO₂."⟩
  lead := ⟨"Vì sao kính cửa sổ trong nhà thờ cổ vẫn trông rắn chắc sau nhiều thế kỷ, còn xi măng xây nhà lại thải $\\mathrm{CO_2}$ ngay trong lò nung?", "Why do church windows still look solid after centuries, while the cement that builds our homes releases $\\mathrm{CO_2}$ inside the kiln?"⟩
  concepts := ["thuy-tinh-xi-mang"]
  core := [
    ⟨"Thủy tinh là chất rắn vô định hình: các nguyên tử không xếp thành mạng tinh thể, nên nó mềm dần qua một khoảng nhiệt độ thay vì nóng chảy ở một điểm.", "Glass is an amorphous solid: its atoms do not form a crystal lattice, so it softens across a range of temperatures instead of melting at one point."⟩,
    ⟨"Gốm là đất sét nung: khi đủ nóng, các hạt đất dính lại với nhau, tạo vật liệu cứng và bền.", "Ceramics are fired clay: when hot enough, the grains fuse together into a hard, durable material."⟩,
    ⟨"Xi măng cứng lại nhờ phản ứng với nước, không phải do khô đi; vì vậy bê tông tươi phải được giữ ẩm.", "Cement hardens by reacting with water, not by drying, so fresh concrete must be kept wet."⟩,
    ⟨"Nung đá vôi tạo vôi sống và $\\mathrm{CO_2}$: mỗi $1000\\,\\mathrm{kg}$ đá vôi nguyên chất cho tối đa $440\\,\\mathrm{kg}$ $\\mathrm{CO_2}$.", "Burning limestone gives quicklime and $\\mathrm{CO_2}$: each $1000\\,\\mathrm{kg}$ of pure limestone gives at most $440\\,\\mathrm{kg}$ of $\\mathrm{CO_2}$."⟩,
    ⟨"Vôi sống gặp nước tạo vôi tôi và tỏa nhiệt mạnh.", "Quicklime with water makes slaked lime and gives off a lot of heat."⟩]
  sections := [
    { heading := ⟨"Thủy tinh chảy hay không chảy", "Does glass flow or not"⟩, paras := [
      ⟨"Thủy tinh trông rắn nhưng cấu trúc của nó không có trật tự như tinh thể, giống một chất lỏng đã đông cứng lại. Nhiều người tin kính cũ dày ở đáy vì nó chảy xuống theo thời gian. Tính toán của Zanotto cho thấy ở nhiệt độ phòng thủy tinh chảy chậm đến mức không đủ để tạo hiện tượng đó.",
       "Glass looks solid, but its structure has no crystal-like order, much like a liquid that has frozen in place. Many people believe old glass is thicker at the bottom because it has flowed down over time. Zanotto's calculation shows that at room temperature glass flows too slowly to produce that effect."⟩] },
    { heading := ⟨"Nung đá vôi: 0.44 kg $\\mathrm{CO_2}$ cho mỗi kg đá", "Burning limestone: 0.44 kg of $\\mathrm{CO_2}$ per kg of rock"⟩, paras := [
      ⟨"Đá vôi $\\mathrm{CaCO_3}$ khi nung phân hủy thành vôi sống $\\mathrm{CaO}$ và khí $\\mathrm{CO_2}$. Lấy khối lượng mol làm tròn $100\\,\\mathrm{g/mol}$ cho $\\mathrm{CaCO_3}$ và $44\\,\\mathrm{g/mol}$ cho $\\mathrm{CO_2}$, mô hình là:",
       "Limestone $\\mathrm{CaCO_3}$ decomposes on heating into quicklime $\\mathrm{CaO}$ and $\\mathrm{CO_2}$ gas. Using rounded molar masses of $100\\,\\mathrm{g/mol}$ for $\\mathrm{CaCO_3}$ and $44\\,\\mathrm{g/mol}$ for $\\mathrm{CO_2}$, the model is:"⟩,
      ⟨"$m_{\\mathrm{CO_2}} = 0.44\\,m$", "$m_{\\mathrm{CO_2}} = 0.44\\,m$"⟩,
      ⟨"Trong đó $m$ là khối lượng đá vôi nguyên chất tính bằng $\\mathrm{kg}$, $m_{\\mathrm{CO_2}}$ là khối lượng $\\mathrm{CO_2}$ thoát ra tính bằng $\\mathrm{kg}$, và $0.44 = 44/100$. Mô hình giả định đá vôi phân hủy hoàn toàn và không tính nhiên liệu đốt lò.",
       "Here $m$ is the mass of pure limestone in $\\mathrm{kg}$, $m_{\\mathrm{CO_2}}$ is the mass of $\\mathrm{CO_2}$ released in $\\mathrm{kg}$, and $0.44 = 44/100$. The model assumes the limestone decomposes completely and leaves out the fuel burnt to heat the kiln."⟩,
      ⟨"Ví dụ: với $m = 1000\\,\\mathrm{kg}$, $m_{\\mathrm{CO_2}} = 0.44 \\times 1000 = 440\\,\\mathrm{kg}$.",
       "Example: with $m = 1000\\,\\mathrm{kg}$, $m_{\\mathrm{CO_2}} = 0.44 \\times 1000 = 440\\,\\mathrm{kg}$."⟩],
      table := some {
        caption := ⟨"$\\mathrm{CO_2}$ thoát ra theo khối lượng đá vôi, theo mô hình", "$\\mathrm{CO_2}$ released by limestone mass, from the model"⟩
        header := [⟨"m (kg)", "m (kg)"⟩, ⟨"$\\mathrm{CO_2}$ (kg)", "$\\mathrm{CO_2}$ (kg)"⟩]
        rows := [
          [⟨"$500$", "$500$"⟩, ⟨"$220$", "$220$"⟩],
          [⟨"$1000$", "$1000$"⟩, ⟨"$440$", "$440$"⟩],
          [⟨"$2000$", "$2000$"⟩, ⟨"$880$", "$880$"⟩]] } },
    { heading := ⟨"Gốm, xi măng và vôi", "Ceramics, cement and lime"⟩, paras := [
      ⟨"Gốm được nung ở nhiệt độ cao để các hạt đất dính lại. Xi măng cứng nhờ phản ứng với nước, nên sau khi đổ bê tông phải giữ ẩm để phản ứng diễn ra đầy đủ.",
       "Ceramics are fired at high temperature so that the clay grains fuse. Cement hardens by reacting with water, so after concrete is poured it must be kept moist for the reaction to finish."⟩,
      ⟨"Vôi sống $\\mathrm{CaO}$ gặp nước tạo vôi tôi $\\mathrm{Ca(OH)_2}$ và tỏa nhiệt: $\\mathrm{CaO} + \\mathrm{H_2O} \\rightarrow \\mathrm{Ca(OH)_2}$.",
       "Quicklime $\\mathrm{CaO}$ meets water to form slaked lime $\\mathrm{Ca(OH)_2}$ and releases heat: $\\mathrm{CaO} + \\mathrm{H_2O} \\rightarrow \\mathrm{Ca(OH)_2}$."⟩] },
    { heading := ⟨"Năm 2016, đá vôi thải bao nhiêu $\\mathrm{CO_2}$ khi làm xi măng", "How much $\\mathrm{CO_2}$ cement's limestone released in 2016"⟩, paras := [
      ⟨"Riêng phân hủy đá vôi khi làm xi măng thải khoảng $1.45\\times10^{9}$ tấn $\\mathrm{CO_2}$ trong năm 2016, tức khoảng $4\\%$ lượng thải từ nhiên liệu hóa thạch. Đây là $\\mathrm{CO_2}$ đến từ hóa học, không từ lò đốt, nên đốt nhiên liệu sạch hơn vẫn không loại bỏ được phần này.",
       "The limestone decomposition in cement making alone released about $1.45\\times10^{9}$ tonnes of $\\mathrm{CO_2}$ in 2016, about $4\\%$ of emissions from fossil fuels. This $\\mathrm{CO_2}$ comes from the chemistry, not the kiln fuel, so burning cleaner fuel still does not remove it."⟩] }
  ]
  confusions := [
    ⟨"Thủy tinh là chất lỏng chảy rất chậm: thực ra nó là chất rắn vô định hình, và tính toán cho thấy nó không chảy đủ nhanh để làm kính cổ dày ở đáy.", "Glass is a very slow liquid: in fact it is an amorphous solid, and calculations show it does not flow fast enough to make old glass thicker at the bottom."⟩,
    ⟨"Bê tông cứng lại vì khô đi: thực ra nó cứng nhờ phản ứng với nước, nên khô quá sớm sẽ làm bê tông yếu.", "Concrete hardens by drying: in fact it hardens by reacting with water, so drying too early leaves it weak."⟩,
    ⟨"Chỉ nhiên liệu đốt lò mới thải $\\mathrm{CO_2}$: phản ứng phân hủy đá vôi cũng thải $\\mathrm{CO_2}$, dù khí này không sinh ra từ nhiên liệu cháy.", "Only the fuel burnt in the kiln releases $\\mathrm{CO_2}$: the limestone decomposition releases $\\mathrm{CO_2}$ too, although this gas does not come from burning fuel."⟩]
  selfCheck := [
    { q := ⟨"Một nhà máy nung $2000\\,\\mathrm{kg}$ đá vôi nguyên chất. Phản ứng phân hủy thải tối đa bao nhiêu kg $\\mathrm{CO_2}$?", "A plant heats $2000\\,\\mathrm{kg}$ of pure limestone. At most how many kg of $\\mathrm{CO_2}$ does the decomposition release?"⟩,
      a := ⟨"$m_{\\mathrm{CO_2}} = 0.44 \\times 2000 = 880\\,\\mathrm{kg}$, nên tối đa $880\\,\\mathrm{kg}$ $\\mathrm{CO_2}$.", "$m_{\\mathrm{CO_2}} = 0.44 \\times 2000 = 880\\,\\mathrm{kg}$, so at most $880\\,\\mathrm{kg}$ of $\\mathrm{CO_2}$."⟩ },
    { q := ⟨"Vì sao bê tông tươi cần được giữ ẩm sau khi đổ?", "Why must fresh concrete be kept moist after it is poured?"⟩,
      a := ⟨"Xi măng cứng nhờ phản ứng với nước. Nếu bề mặt khô quá sớm, phản ứng dừng trước khi hoàn tất và bê tông không đạt độ bền tối đa.", "Cement hardens by reacting with water. If the surface dries too early, the reaction stops before it finishes and the concrete does not reach its full strength."⟩ },
    { q := ⟨"Khi cho nước vào vôi sống $\\mathrm{CaO}$, điều gì xảy ra?", "What happens when water is added to quicklime $\\mathrm{CaO}$?"⟩,
      a := ⟨"$\\mathrm{CaO} + \\mathrm{H_2O} \\rightarrow \\mathrm{Ca(OH)_2}$: tạo vôi tôi và tỏa nhiệt mạnh.", "$\\mathrm{CaO} + \\mathrm{H_2O} \\rightarrow \\mathrm{Ca(OH)_2}$: slaked lime forms and a lot of heat is released."⟩ }]
  scene := {
    alt := ⟨"Bên trái đá vôi đưa vào lò; bên phải vôi sống cam và khí CO₂ hồng, cùng thang khối lượng.", "Left, limestone enters the kiln; right, amber quicklime and pink CO₂ gas, on the same mass scale."⟩
    altLong := ⟨"Đá vôi đi vào lò; bên phải khối cam là vôi sống còn lại và khối hồng là khí CO₂ bay đi, cùng một thang khối lượng. Kéo m từ 0 đến 2000 kg để thấy lượng CO₂ tăng theo.", "Limestone goes into the kiln; on the right the amber block is the quicklime left behind and the pink block is the CO₂ that escapes, on one mass scale. Drag m from 0 to 2000 kg to see the CO₂ rise with it."⟩
    caption := ⟨"Kéo khối lượng đá vôi $m$ từ $0$ đến $2000\\,\\mathrm{kg}$ để thấy $\\mathrm{CO_2}$ tăng theo $m_{\\mathrm{CO_2}} = 0.44\\,m$; với $m = 1000\\,\\mathrm{kg}$, $\\mathrm{CO_2}$ là $440\\,\\mathrm{kg}$. Mô hình giả định đá vôi nguyên chất phân hủy hoàn toàn và không tính nhiên liệu đốt lò.", "Drag the limestone mass $m$ from $0$ to $2000\\,\\mathrm{kg}$ to see $\\mathrm{CO_2}$ rise with $m_{\\mathrm{CO_2}} = 0.44\\,m$; with $m = 1000\\,\\mathrm{kg}$, $\\mathrm{CO_2}$ is $440\\,\\mathrm{kg}$. The model assumes pure limestone decomposes completely and leaves out the kiln fuel."⟩
    labels := [⟨"first", ⟨"m (kg)", "m (kg)"⟩⟩, ⟨"result", ⟨"CO₂ (kg)", "CO₂ (kg)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ThuyTinhGomXiMang
