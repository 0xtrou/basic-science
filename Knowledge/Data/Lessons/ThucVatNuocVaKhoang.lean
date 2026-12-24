import Knowledge.Basic
namespace Knowledge.Data.ThucVatNuocVaKhoang
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

/-- Facts of lesson `thuc-vat-nuoc-va-khoang`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "tn-long-hut", concept := "re-hut-nuoc",
    statement := ⟨"Lông hút của rễ là tế bào kéo dài, làm tăng diện tích hút nước; nước vào theo thẩm thấu vì dịch tế bào lông hút đậm đặc hơn đất.",
                  "Root hairs are elongated cells that enlarge the surface for water uptake; water enters by osmosis because the root-hair sap is more concentrated than the soil water."⟩,
    sources := [sinh 6] },
  { id := "tn-mach-go", concept := "re-hut-nuoc",
    statement := ⟨"Nước và muối khoáng đi lên theo mạch gỗ; đường đi xuống theo mạch rây.",
                  "Water and minerals travel up the xylem; sugars travel down the phloem."⟩,
    sources := [sinh 6] },
  { id := "tn-thoat-hoi", concept := "thoat-hoi-nuoc",
    statement := ⟨"Khoảng $98\\%$ lượng nước cây hút vào bị thoát ra ngoài qua lá (chủ yếu qua khí khổng); chỉ khoảng $2\\%$ được giữ lại.",
                  "About $98\\%$ of the water a plant takes up is lost from its leaves, mainly through the stomata; only about $2\\%$ is kept."⟩,
    quantity := some ⟨98, 0, "%"⟩,
    sources := [sinh 11] },
  { id := "tn-khi-khong", concept := "thoat-hoi-nuoc",
    statement := ⟨"Khí khổng mở cho $\\mathrm{CO_2}$ vào để quang hợp và hơi nước thoát ra; đóng lại khi thiếu nước hoặc ban đêm.",
                  "Stomata open to let $\\mathrm{CO_2}$ in for photosynthesis and let water vapour out; they close when water is short or at night."⟩,
    sources := [sinh 11] },
  { id := "tn-cay-cao", concept := "thoat-hoi-nuoc",
    statement := ⟨"Cây cao nhất được đo trong nghiên cứu năm 2004 cao khoảng $112\\,\\mathrm{m}$; nước phải lên tới ngọn từ rễ.",
                  "The tallest tree measured in a 2004 study stood about $112\\,\\mathrm{m}$ tall; water must reach the top from the roots."⟩,
    quantity := some ⟨112, 0, "m"⟩,
    sources := [ext "Koch, G. W., Sillett, S. C., Jennings, G. M. and Davis, S. D. (2004). The limits to tree height. Nature 428, 851-854."] },
  { id := "tn-hoi-nuoc-tetens", concept := "thoat-hoi-nuoc",
    statement := ⟨"Áp suất hơi nước bão hòa ở $t\\,^\\circ\\mathrm{C}$ (kPa) xấp xỉ $0.6108\\,e^{17.27\\,t/(t+237.3)}$.",
                  "Saturation vapour pressure at $t\\,^\\circ\\mathrm{C}$ (kPa) is approximately $0.6108\\,e^{17.27\\,t/(t+237.3)}$."⟩,
    quantity := some ⟨6108, -4, "kPa"⟩,
    sources := [ext "Tetens, O. (1930). Ueber einige meteorologische Begriffe. Zeitschrift fuer Geophysik 6, 297-309."] }]

def lesson : Option Lesson := some {
  slug := "thuc-vat-nuoc-va-khoang"
  description := ⟨"Giải thích vì sao lá thoát hơi nước nhanh hơn khi không khí khô, và cách mô hình E = g·VPD/P ước lượng tốc độ đó.", "Explain why leaves lose water faster in dry air, and how the model E = g·VPD/P estimates that rate."⟩
  lead := ⟨"Hai chậu cây được tưới đủ nước như nhau, nhưng chậu trong phòng máy lạnh khô lại héo nhanh hơn chậu ngoài trời mát. Vì sao không khí khô hút nước từ lá nhanh đến vậy?", "Two pots get the same watering, yet the one in a dry air-conditioned room wilts faster than the one outside on a cool day. Why does dry air pull water out of leaves so quickly?"⟩
  concepts := ["re-hut-nuoc", "thoat-hoi-nuoc"]
  core := [
    ⟨"Rễ hút nước nhờ lông hút theo thẩm thấu; từ rễ, nước và muối khoáng đi lên theo mạch gỗ.", "Root hairs take up water by osmosis, and water with dissolved minerals climbs the xylem."⟩,
    ⟨"Phần lớn nước bị mất qua lá: khoảng $98\\%$ lượng nước cây hút vào thoát ra, chỉ khoảng $2\\%$ được giữ lại.", "Most of the water is lost through leaves: about $98\\%$ of what the roots take up escapes, and only about $2\\%$ stays."⟩,
    ⟨"Tốc độ thoát hơi tăng theo độ thiếu hụt hơi nước $\\mathrm{VPD}$: không khí càng khô thì chênh lệch hơi nước giữa lá và không khí càng lớn.", "Transpiration rises with the vapour pressure deficit $\\mathrm{VPD}$: the drier the air, the larger the gap between leaf and air."⟩,
    ⟨"Khí khổng mở để $\\mathrm{CO_2}$ vào quang hợp, nhưng đồng thời để hơi nước thoát ra; cây đóng khí khổng khi thiếu nước hoặc ban đêm.", "Stomata open to let $\\mathrm{CO_2}$ in for photosynthesis, but they also let water out; plants close them when water is short or at night."⟩]
  sections := [
    { heading := ⟨"Thoát hơi nước và độ khô của không khí", "Transpiration and how dry the air is"⟩, paras := [
      ⟨"Mô hình tính tốc độ thoát hơi nước $E$ của một lá theo công thức:", "The model gives the transpiration rate $E$ of one leaf as:"⟩,
      ⟨"$E = 1000\\,\\dfrac{g\\,\\mathrm{VPD}}{P}$", "$E = 1000\\,\\dfrac{g\\,\\mathrm{VPD}}{P}$"⟩,
      ⟨"Trong đó $E$ là tốc độ thoát hơi ($\\mathrm{mmol\\,m^{-2}\\,s^{-1}}$), $g$ là độ dẫn khí khổng ($\\mathrm{mol\\,m^{-2}\\,s^{-1}}$), $\\mathrm{VPD}$ là độ thiếu hụt hơi nước ($\\mathrm{kPa}$), $P$ là áp suất khí quyển ($\\mathrm{kPa}$); số $1000$ đổi mol thành mmol. Mô hình giả định khí khổng luôn mở với $g = 0.2\\,\\mathrm{mol\\,m^{-2}\\,s^{-1}}$, $P = 100\\,\\mathrm{kPa}$ và đất không bao giờ thiếu nước.", "Here $E$ is the transpiration rate ($\\mathrm{mmol\\,m^{-2}\\,s^{-1}}$), $g$ the stomatal conductance ($\\mathrm{mol\\,m^{-2}\\,s^{-1}}$), $\\mathrm{VPD}$ the vapour pressure deficit ($\\mathrm{kPa}$) and $P$ the air pressure ($\\mathrm{kPa}$); the factor $1000$ converts mol to mmol. The model assumes stomata stay open with $g = 0.2\\,\\mathrm{mol\\,m^{-2}\\,s^{-1}}$, $P = 100\\,\\mathrm{kPa}$, and soil that never runs dry."⟩,
      ⟨"$\\mathrm{VPD}$ là chênh lệch giữa áp suất hơi nước bão hòa $e_s$ (lượng hơi tối đa không khí chứa được) và áp suất hơi nước thực tế $e$. Ở $30\\,^\\circ\\mathrm{C}$ và độ ẩm $50\\%$, ta có $e_s \\approx 4.2\\,\\mathrm{kPa}$ và $\\mathrm{VPD} \\approx 2.1\\,\\mathrm{kPa}$.", "$\\mathrm{VPD}$ is the gap between the saturation vapour pressure $e_s$ (the most vapour the air can hold) and the actual vapour pressure $e$. At $30\\,^\\circ\\mathrm{C}$ and $50\\%$ humidity, $e_s \\approx 4.2\\,\\mathrm{kPa}$ and $\\mathrm{VPD} \\approx 2.1\\,\\mathrm{kPa}$."⟩,
      ⟨"Ví dụ: với $\\mathrm{VPD} = 1.5\\,\\mathrm{kPa}$, $E = 1000 \\times 0.2 \\times 1.5 / 100 = 3\\,\\mathrm{mmol\\,m^{-2}\\,s^{-1}}$.", "Example: with $\\mathrm{VPD} = 1.5\\,\\mathrm{kPa}$, $E = 1000 \\times 0.2 \\times 1.5 / 100 = 3\\,\\mathrm{mmol\\,m^{-2}\\,s^{-1}}$."⟩] },
    { heading := ⟨"Rễ, mạch gỗ và cột nước", "Roots, xylem and the water column"⟩, paras := [
      ⟨"Lông hút làm tăng diện tích tiếp xúc với đất. Nước vào rễ bằng thẩm thấu qua [màng tế bào](lesson:te-bao) rồi lên cao trong mạch gỗ. Lực đẩy từ rễ chỉ đóng vai trò phụ; phần lớn lực kéo đến từ lá đang thoát hơi, nhờ lực dính giữa các phân tử nước.", "Root hairs increase the contact area with soil. Water enters the root by osmosis across the [cell membrane](lesson:te-bao) and rises in the xylem. Root pressure plays a minor part; most of the pull comes from leaves losing water, held together by cohesion between water molecules."⟩,
      ⟨"Áp suất khí quyển chỉ đẩy được cột nước cao khoảng $10.3\\,\\mathrm{m}$ (từ $p_0 = 101.3\\,\\mathrm{kPa}$, $\\rho = 1000\\,\\mathrm{kg\\,m^{-3}}$, $g = 9.8\\,\\mathrm{m\\,s^{-2}}$). Cây cao $112\\,\\mathrm{m}$ cần lực căng khoảng $1.1\\,\\mathrm{MPa}$ (tức $\\rho g h$), nên nước phải được kéo lên, không phải đẩy.", "Atmospheric pressure can push a water column only about $10.3\\,\\mathrm{m}$ high (from $p_0 = 101.3\\,\\mathrm{kPa}$, $\\rho = 1000\\,\\mathrm{kg\\,m^{-3}}$, $g = 9.8\\,\\mathrm{m\\,s^{-2}}$). A $112\\,\\mathrm{m}$ tree needs a tension of about $1.1\\,\\mathrm{MPa}$ ($\\rho g h$), so the water must be pulled up, not pushed."⟩] },
    { heading := ⟨"Khí khổng: mở để lấy CO₂, đóng để giữ nước", "Stomata: open for CO₂, closed to save water"⟩, paras := [
      ⟨"Mỗi khí khổng là một khe nhỏ giữa hai tế bào hình hạt đậu. Khi khe mở, $\\mathrm{CO_2}$ đi vào để quang hợp, còn hơi nước thoát ra qua cùng một khe. Cây không thể lấy $\\mathrm{CO_2}$ mà không mất nước, nên phải cân bằng hai việc đó bằng mức mở của khe.", "Each stoma is a pore between two bean-shaped guard cells. When it opens, $\\mathrm{CO_2}$ enters for photosynthesis and water vapour leaves through the same pore. A plant cannot take in $\\mathrm{CO_2}$ without losing water, so it balances the two by how far the pore opens."⟩,
      ⟨"Khi thiếu nước hoặc ban đêm, tế bào khí khổng mất nước làm khe đóng lại. Cây giảm thoát hơi, nhưng cũng nhận ít $\\mathrm{CO_2}$ hơn và quang hợp chậm lại.", "When water is short or at night, the guard cells lose water and the pore closes. Transpiration drops, but less $\\mathrm{CO_2}$ enters and photosynthesis slows."⟩] }]
  confusions := [
    ⟨"Nước lên cây không chủ yếu do rễ đẩy: phần lớn là lá đang thoát hơi kéo cả cột nước lên.", "Water does not climb mainly because roots push it: leaves losing water pull the whole column up."⟩,
    ⟨"Thoát hơi không phải lãng phí: nó làm mát lá và đưa khoáng từ rễ lên cùng dòng nước.", "Transpiration is not waste: it cools the leaf and carries minerals up from the roots with the water."⟩,
    ⟨"Tưới nước lên lá không thay được tưới gốc: nước vào cây chủ yếu qua rễ.", "Spraying leaves does not replace watering the roots: water enters the plant mainly through the roots."⟩]
  selfCheck := [
    { q := ⟨"Với $\\mathrm{VPD} = 2.5\\,\\mathrm{kPa}$ và các giả định như trên, mô hình cho $E$ bằng bao nhiêu?", "With $\\mathrm{VPD} = 2.5\\,\\mathrm{kPa}$ and the same assumptions, what does the model give for $E$?"⟩,
      a := ⟨"$E = 1000 \\times 0.2 \\times 2.5 / 100 = 5\\,\\mathrm{mmol\\,m^{-2}\\,s^{-1}}$.", "$E = 1000 \\times 0.2 \\times 2.5 / 100 = 5\\,\\mathrm{mmol\\,m^{-2}\\,s^{-1}}$."⟩ },
    { q := ⟨"Trong không khí bão hòa hơi nước ($\\mathrm{VPD} = 0$), mô hình cho $E$ bằng bao nhiêu, và vì sao?", "In air saturated with vapour ($\\mathrm{VPD} = 0$), what does the model give for $E$, and why?"⟩,
      a := ⟨"$E = 0$, vì không còn chênh lệch hơi nước nào để đẩy hơi ra khỏi lá.", "$E = 0$, because no vapour gap is left to draw water out of the leaf."⟩ },
    { q := ⟨"Vì sao cây cao $112\\,\\mathrm{m}$ không thể chỉ dựa vào áp suất khí quyển để đưa nước lên ngọn?", "Why can a $112\\,\\mathrm{m}$ tree not rely on atmospheric pressure alone to lift water to its top?"⟩,
      a := ⟨"Áp suất khí quyển chỉ đẩy được cột nước cao khoảng $10.3\\,\\mathrm{m}$, còn ngọn cây cần lực căng khoảng $1.1\\,\\mathrm{MPa}$. Vì vậy nước phải được kéo lên từ lá đang thoát hơi.", "Atmospheric pressure lifts a water column only about $10.3\\,\\mathrm{m}$, while the crown needs a tension of about $1.1\\,\\mathrm{MPa}$. So water must be pulled up by the leaves losing it."⟩ }]
  scene := {
    alt := ⟨"Cây 3D với mạch gỗ có hạt nước đi lên, hai tế bào hình hạt đậu mở khe khí khổng, và đồ thị E theo VPD.", "A 3D plant with water beads rising in the xylem, two guard cells opening a stoma, and a graph of E against VPD."⟩
    altLong := ⟨"Mô hình 3D vẽ một cây với mạch gỗ trong suốt; các hạt nước đi lên theo tốc độ thoát hơi. Một khí khổng nằm giữa hai tế bào hình hạt đậu, và các hạt nước thoát ra qua khe đó. Đồ thị đường thẳng cho E theo VPD từ 0 đến 4 kPa, với điểm đánh dấu tại giá trị đang chọn.", "The 3D scene draws a plant with a see-through xylem tube whose water beads climb at the transpiration rate, and a stoma between two bean-shaped guard cells releasing beads through its gap. A straight graph plots E against VPD from 0 to 4 kPa, with a marker at the current value."⟩
    caption := ⟨"Kéo $\\mathrm{VPD}$ từ $0$ đến $4\\,\\mathrm{kPa}$ để thấy $E$ tăng theo đường thẳng; tại $1.5\\,\\mathrm{kPa}$, $E = 3\\,\\mathrm{mmol\\,m^{-2}\\,s^{-1}}$. Công thức là $E = 1000\\,g\\,\\mathrm{VPD}/P$ với $g = 0.2$ và $P = 100\\,\\mathrm{kPa}$. Mô hình giữ khí khổng mở cố định và bỏ qua thiếu nước, nên ngày rất khô thực tế thấp hơn. Hình không theo tỉ lệ.", "Drag $\\mathrm{VPD}$ from $0$ to $4\\,\\mathrm{kPa}$ to see $E$ rise in a straight line; at $1.5\\,\\mathrm{kPa}$, $E = 3\\,\\mathrm{mmol\\,m^{-2}\\,s^{-1}}$. The formula is $E = 1000\\,g\\,\\mathrm{VPD}/P$ with $g = 0.2$ and $P = 100\\,\\mathrm{kPa}$. The model holds stomata fixed open and ignores water shortage, so on very dry days real rates are lower. The drawing is not to scale."⟩
    labels := [⟨"first", ⟨"VPD (kPa)", "VPD (kPa)"⟩⟩, ⟨"result", ⟨"E (mmol·m⁻²·s⁻¹)", "E (mmol·m⁻²·s⁻¹)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ThucVatNuocVaKhoang
