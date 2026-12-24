import Knowledge.Basic
namespace Knowledge.Data.QuangHop
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def hoa (lop : Nat) : Source := { subject := .hoa, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }
private def citeTaiz : String := "Taiz, L., Zeiger, E., Moller, I. M. and Murphy, A. (2015). Plant Physiology and Development, 6th ed. Sinauer."

def facts : List Fact := [
  { id := "qh-co2-khong-khi", concept := "yeu-to-quang-hop",
    statement := ⟨"$\\mathrm{CO_2}$ chiếm khoảng $0.04\\,\\%$ thể tích không khí, và tỉ lệ này đã tăng so với trước đây.",
                  "$\\mathrm{CO_2}$ makes up about $0.04\\,\\%$ of air by volume, and this share has risen over time."⟩,
    quantity := some ⟨4, -2, "%"⟩, sources := [sinh 11] },
  { id := "qh-glucozo-mol", concept := "quang-hop",
    statement := ⟨"Khối lượng mol của glucôzơ $\\mathrm{C_6H_{12}O_6}$ là $180\\,\\mathrm{g/mol}$.",
                  "The molar mass of glucose $\\mathrm{C_6H_{12}O_6}$ is $180\\,\\mathrm{g/mol}$."⟩,
    quantity := some ⟨180, 0, "g/mol"⟩, sources := [hoa 8] },
  { id := "qh-diep-luc-do", concept := "quang-hop",
    statement := ⟨"Diệp lục hấp thụ mạnh ánh sáng đỏ, đỉnh gần $662\\,\\mathrm{nm}$.",
                  "Chlorophyll absorbs red light strongly, with a peak near $662\\,\\mathrm{nm}$."⟩,
    quantity := some ⟨662, 0, "nm"⟩, sources := [ext citeTaiz] },
  { id := "qh-diep-luc-xanh", concept := "quang-hop",
    statement := ⟨"Diệp lục cũng hấp thụ mạnh ánh sáng xanh tím, đỉnh gần $430\\,\\mathrm{nm}$.",
                  "Chlorophyll also absorbs blue-violet light strongly, with a peak near $430\\,\\mathrm{nm}$."⟩,
    quantity := some ⟨430, 0, "nm"⟩, sources := [ext citeTaiz] },
  { id := "qh-xanh-luc", concept := "quang-hop",
    statement := ⟨"Lá có màu xanh lục vì diệp lục hấp thụ ánh sáng lục (khoảng $550\\,\\mathrm{nm}$) yếu hơn ánh đỏ và xanh tím, nên ánh sáng lá phản xạ và cho đi qua có nhiều màu lục; dù vậy cả chiếc lá vẫn hấp thụ phần lớn ánh sáng lục.",
                  "Leaves look green because chlorophyll absorbs green light (about $550\\,\\mathrm{nm}$) less strongly than red and blue-violet, so the light a leaf reflects and transmits is rich in green; even so, a whole leaf absorbs most of the green light that hits it."⟩,
    quantity := some ⟨550, 0, "nm"⟩, sources := [sinh 11] },
  { id := "qh-san-pham", concept := "quang-hop",
    statement := ⟨"Quang hợp: $6\\,\\mathrm{CO_2} + 6\\,\\mathrm{H_2O} \\rightarrow \\mathrm{C_6H_{12}O_6} + 6\\,\\mathrm{O_2}$, với ánh sáng làm động lực; mỗi mol glucôzơ tạo thành thì thải ra $6$ mol oxi.",
                  "Photosynthesis: $6\\,\\mathrm{CO_2} + 6\\,\\mathrm{H_2O} \\rightarrow \\mathrm{C_6H_{12}O_6} + 6\\,\\mathrm{O_2}$, powered by light; each mole of glucose formed releases $6$ moles of oxygen."⟩,
    quantity := some ⟨6, 0, ""⟩, sources := [sinh 11] },
  { id := "qh-yeu-to", concept := "yeu-to-quang-hop",
    statement := ⟨"Tốc độ quang hợp bị giới hạn bởi nhân tố ở mức thấp nhất trong ánh sáng, nồng độ $\\mathrm{CO_2}$ và nhiệt độ.",
                  "The rate of photosynthesis is limited by whichever factor is lowest among light, $\\mathrm{CO_2}$ concentration and temperature."⟩,
    sources := [sinh 11] }]

def lesson : Option Lesson := some {
  slug := "quang-hop"
  description := ⟨"Lá biến CO₂ và nước thành glucôzơ và oxi nhờ ánh sáng; mô hình A = 30I/(I + 200) − 2 cho tốc độ quang hợp ròng.", "Leaves turn CO₂ and water into glucose and oxygen using light; the model A = 30I/(I + 200) − 2 gives net photosynthesis."⟩
  lead := ⟨"Cây mọc trong bóng râm thường còi cọc, còn lá thì xanh lục. Vì sao vậy? Quang hợp là nhà máy biến ánh sáng, khí CO₂ và nước thành đường và oxi, nền của hầu hết chuỗi thức ăn.", "Plants grown in deep shade often look weak, and their leaves are green. Why? Photosynthesis is the factory that turns light, CO₂ and water into sugar and oxygen, the base of most food chains."⟩
  concepts := ["quang-hop", "yeu-to-quang-hop"]
  core := [
    ⟨"Lục lạp trong lá dùng ánh sáng để biến $\\mathrm{CO_2}$ và $\\mathrm{H_2O}$ thành glucôzơ và oxi: $6\\,\\mathrm{CO_2} + 6\\,\\mathrm{H_2O} \\rightarrow \\mathrm{C_6H_{12}O_6} + 6\\,\\mathrm{O_2}$.", "Chloroplasts in leaves use light to turn $\\mathrm{CO_2}$ and $\\mathrm{H_2O}$ into glucose and oxygen: $6\\,\\mathrm{CO_2} + 6\\,\\mathrm{H_2O} \\rightarrow \\mathrm{C_6H_{12}O_6} + 6\\,\\mathrm{O_2}$."⟩,
    ⟨"Cân khối lượng: $264\\,\\mathrm{g}$ $\\mathrm{CO_2}$ và $108\\,\\mathrm{g}$ nước tạo ra $180\\,\\mathrm{g}$ glucôzơ và $192\\,\\mathrm{g}$ oxi.", "Mass balance: $264\\,\\mathrm{g}$ of $\\mathrm{CO_2}$ and $108\\,\\mathrm{g}$ of water give $180\\,\\mathrm{g}$ of glucose and $192\\,\\mathrm{g}$ of oxygen."⟩,
    ⟨"**Diệp lục** hấp thụ mạnh ánh sáng đỏ và xanh tím, ít hấp thụ ánh sáng lục, nên lá có màu xanh lục.", "**Chlorophyll** absorbs red and blue-violet light strongly but little green, which is why leaves look green."⟩,
    ⟨"Tốc độ quang hợp bị giới hạn bởi nhân tố thiếu nhất trong ánh sáng, $\\mathrm{CO_2}$ và nhiệt độ; đó là nguyên tắc nhân tố giới hạn.", "Photosynthesis is capped by the scarcest factor among light, $\\mathrm{CO_2}$ and temperature; this is the limiting-factor principle."⟩]
  sections := [
    { heading := ⟨"Nhà máy xanh trong lá", "The green factory in the leaf"⟩, paras := [
      ⟨"Lục lạp là bào quan chứa diệp lục. Ánh sáng cung cấp năng lượng, nước bị tách và giải phóng oxi, còn $\\mathrm{CO_2}$ được cố định thành đường.", "Chloroplasts hold chlorophyll. Light supplies energy, water is split and releases oxygen, and $\\mathrm{CO_2}$ is fixed into sugar."⟩] },
    { heading := ⟨"Mô hình theo cường độ ánh sáng", "A model of light intensity"⟩, paras := [
      ⟨"Tốc độ quang hợp ròng $A$ theo cường độ ánh sáng $I$ được mô hình hóa đơn giản bằng:", "Net photosynthesis rate $A$ against light intensity $I$ is modelled simply by:"⟩,
      ⟨"$A = \\dfrac{30\\,I}{I + 200} - 2$", "$A = \\dfrac{30\\,I}{I + 200} - 2$"⟩,
      ⟨"Trong đó $A$ là tốc độ quang hợp ròng ($\\mu\\mathrm{mol}\\cdot\\mathrm{m}^{-2}\\cdot\\mathrm{s}^{-1}$), $I$ là cường độ ánh sáng ($\\mu\\mathrm{mol}\\cdot\\mathrm{m}^{-2}\\cdot\\mathrm{s}^{-1}$), $30$ là tốc độ tối đa ước lượng, $200$ là cường độ cho nửa tốc độ tối đa, và $-2$ là phần hô hấp của lá. Mô hình giả định $\\mathrm{CO_2}$ và nhiệt độ giữ cố định; các tham số là minh họa, không phải số đo của một loài cây cụ thể.", "Here $A$ is net photosynthesis ($\\mu\\mathrm{mol}\\cdot\\mathrm{m}^{-2}\\cdot\\mathrm{s}^{-1}$), $I$ is light intensity ($\\mu\\mathrm{mol}\\cdot\\mathrm{m}^{-2}\\cdot\\mathrm{s}^{-1}$), $30$ is the estimated maximum rate, $200$ is the intensity giving half that maximum, and $-2$ is the leaf's respiration. The model holds $\\mathrm{CO_2}$ and temperature fixed; its parameters are illustrative, not measured for one species."⟩,
      ⟨"Ví dụ: với $I = 200$, $A = \\dfrac{30 \\times 200}{400} - 2 = 15 - 2 = 13\\,\\mu\\mathrm{mol}\\cdot\\mathrm{m}^{-2}\\cdot\\mathrm{s}^{-1}$. Khi $I = 0$, $A = -2$: lá chỉ hô hấp và thải $\\mathrm{CO_2}$. Điểm bù ánh sáng, nơi $A = 0$, nằm ở $I \\approx 14.3$.", "Example: with $I = 200$, $A = \\dfrac{30 \\times 200}{400} - 2 = 15 - 2 = 13\\,\\mu\\mathrm{mol}\\cdot\\mathrm{m}^{-2}\\cdot\\mathrm{s}^{-1}$. At $I = 0$, $A = -2$: the leaf only respires and gives off $\\mathrm{CO_2}$. The light compensation point, where $A = 0$, sits near $I \\approx 14.3$."⟩] },
    { heading := ⟨"Vì sao lá màu xanh", "Why leaves are green"⟩, paras := [
      ⟨"Diệp lục hấp thụ mạnh ở khoảng $662\\,\\mathrm{nm}$ (đỏ) và $430\\,\\mathrm{nm}$ (xanh tím), nhưng ít hấp thụ quanh $550\\,\\mathrm{nm}$ (xanh lục). Ánh sáng lá phản xạ và cho đi qua vì thế có nhiều màu lục, nên mắt ta thấy lá xanh.", "Chlorophyll absorbs strongly near $662\\,\\mathrm{nm}$ (red) and $430\\,\\mathrm{nm}$ (blue-violet), but little near $550\\,\\mathrm{nm}$ (green). The light the leaf reflects and transmits is therefore rich in green, so it looks green to us."⟩] },
    { heading := ⟨"Nhân tố nào đang thiếu nhất", "Which factor is scarcest"⟩, paras := [
      ⟨"Tăng ánh sáng mãi cũng không làm tốc độ tăng mãi, vì khi một nhân tố khác như $\\mathrm{CO_2}$ hoặc nhiệt độ thiếu, nó trở thành nhân tố giới hạn. Tốc độ quang hợp bị kẹp bởi nhân tố thiếu nhất.", "Raising light forever does not keep raising the rate: when another factor such as $\\mathrm{CO_2}$ or temperature runs short, it becomes the limit. The rate is capped by the scarcest factor."⟩] }]
  confusions := [
    ⟨"Cây thải oxi ban ngày, nhưng cả ngày lẫn đêm cây vẫn hô hấp và hút oxi.", "Plants release oxygen by day, but they respire and take in oxygen both day and night."⟩,
    ⟨"Khối lượng khô của cây tăng chủ yếu từ $\\mathrm{CO_2}$ và nước qua quang hợp, không phải từ đất.", "Most of a plant's dry mass comes from $\\mathrm{CO_2}$ and water through photosynthesis, not from the soil."⟩,
    ⟨"Ánh sáng xanh lục không vô dụng với cây: lá vẫn hấp thụ phần lớn và dùng nó để quang hợp, nhất là ở các lớp sâu trong lá.", "Green light is not useless to plants: leaves still absorb most of it and use it for photosynthesis, especially deeper inside the leaf."⟩]
  selfCheck := [
    { q := ⟨"Cây tạo ra $180\\,\\mathrm{g}$ glucôzơ thì thải ra bao nhiêu gam oxi?", "How many grams of oxygen does a plant release while making $180\\,\\mathrm{g}$ of glucose?"⟩, a := ⟨"Mỗi mol glucôzơ thải $6$ mol $\\mathrm{O_2}$, tức $6 \\times 32 = 192\\,\\mathrm{g}$.", "Each mole of glucose releases $6$ moles of $\\mathrm{O_2}$, so $6 \\times 32 = 192\\,\\mathrm{g}$."⟩ },
    { q := ⟨"Đèn đỏ hay đèn xanh lục, loại nào giúp cây quang hợp tốt hơn?", "Red light or green light: which helps a plant photosynthesize better?"⟩, a := ⟨"Ở cùng mức yếu, đèn đỏ thường hiệu quả hơn, vì diệp lục hấp thụ mạnh ánh đỏ; nhưng ánh xanh lục vẫn dùng được.", "In weak light, red is usually more effective, since chlorophyll absorbs it strongly; green light still works."⟩ },
    { q := ⟨"Tăng ánh sáng mãi mà tốc độ quang hợp không tăng nữa, thì thiếu nhân tố nào?", "If raising light no longer speeds photosynthesis, which factor is short?"⟩, a := ⟨"Một nhân tố khác đang giới hạn, chẳng hạn $\\mathrm{CO_2}$ hoặc nhiệt độ; ánh sáng không còn là nhân tố thiếu nhất.", "Another factor is limiting, such as $\\mathrm{CO_2}$ or temperature; light is no longer the scarcest factor."⟩ }]
  scene := {
    alt := ⟨"Lá 3D nhận các tia vàng cam theo cường độ sáng, và đồ thị tốc độ quang hợp ròng A theo I bên cạnh.", "A 3D leaf receives amber rays scaled to light intensity, with a graph of net photosynthesis A against I beside it."⟩
    altLong := ⟨"Số tia vàng cam chiếu lên lá tăng theo I. Hạt trắng là oxi thoát ra; khi quá tối, hạt hồng CO₂ thoát ra. Đồ thị A(I) = 30I/(I + 200) − 2 từ 0 đến 2000 chỉ điểm đang chọn.", "The number of amber rays on the leaf rises with I. White beads are oxygen leaving; when it is too dark, pink CO₂ beads leave instead. A graph of A(I) = 30I/(I + 200) − 2 from 0 to 2000 marks the chosen point."⟩
    caption := ⟨"Kéo $I$ từ $0$ đến $2000$ để xem tốc độ đổi; ví dụ $I = 200$ cho $A = 13$. Công thức $A = 30I/(I+200) - 2$ dùng tham số minh họa; $\\mathrm{CO_2}$ và nhiệt độ được giữ cố định.", "Drag $I$ from $0$ to $2000$ to watch the rate change; example $I = 200$ gives $A = 13$. The formula $A = 30I/(I+200) - 2$ uses illustrative parameters, with $\\mathrm{CO_2}$ and temperature held fixed."⟩
    labels := [⟨"first", ⟨"I (µmol·m⁻²·s⁻¹)", "I (µmol·m⁻²·s⁻¹)"⟩⟩, ⟨"result", ⟨"A (µmol·m⁻²·s⁻¹)", "A (µmol·m⁻²·s⁻¹)"⟩⟩]
  }
}
end Knowledge.Data.QuangHop
