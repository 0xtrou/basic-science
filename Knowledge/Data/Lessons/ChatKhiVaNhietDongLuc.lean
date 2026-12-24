import Knowledge.Basic
namespace Knowledge.Data.ChatKhiVaNhietDongLuc
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }
private def hoa (lop : Nat) : Source := { subject := .hoa, lop }

def facts : List Fact := [
  { id := "ck-r", concept := "chat-khi-ly-tuong",
    statement := ⟨"Hằng số khí $R \\approx 8.314\\,\\mathrm{J/(mol\\cdot K)}$.", "The gas constant is $R \\approx 8.314\\,\\mathrm{J/(mol\\cdot K)}$."⟩,
    quantity := some ⟨8314, -3, "J/(mol·K)"⟩, sources := [ly 10] },
  { id := "ck-v-mol-dktc", concept := "chat-khi-ly-tuong",
    statement := ⟨"Ở $0\\,^\\circ\\mathrm{C}$ và $1\\,\\mathrm{atm}$, một mol khí chiếm khoảng $22.4\\,\\mathrm{L}$.", "At $0\\,^\\circ\\mathrm{C}$ and $1\\,\\mathrm{atm}$, one mole of gas occupies about $22.4\\,\\mathrm{L}$."⟩,
    quantity := some ⟨224, -1, "L"⟩, sources := [hoa 8] },
  { id := "ck-t-dktc", concept := "chat-khi-ly-tuong",
    statement := ⟨"$0\\,^\\circ\\mathrm{C}$ tương ứng $273.15\\,\\mathrm{K}$.", "$0\\,^\\circ\\mathrm{C}$ corresponds to $273.15\\,\\mathrm{K}$."⟩,
    quantity := some ⟨27315, -2, "K"⟩, sources := [ly 10] },
  { id := "ck-boyle", concept := "chat-khi-ly-tuong",
    statement := ⟨"Định luật Bôi-lơ: ở nhiệt độ không đổi, $pV$ không đổi.", "Boyle's law: at constant temperature, $pV$ stays constant."⟩,
    sources := [ly 10] },
  { id := "ck-nguyen-ly-1", concept := "nguyen-ly-nhiet-dong-luc",
    statement := ⟨"Nguyên lí I: $\\Delta U = Q + A$ (nội năng tăng bằng nhiệt nhận vào cộng công nhận được).", "First law: $\\Delta U = Q + A$ (the rise in internal energy equals the heat received plus the work received)."⟩,
    sources := [ly 10] },
  { id := "ck-dong-co-hieu-suat", concept := "nguyen-ly-nhiet-dong-luc",
    statement := ⟨"Hiệu suất tối đa của động cơ nhiệt giữa nguồn nóng $T_{\\mathrm{h}}$ và nguồn lạnh $T_{\\mathrm{c}}$ (Ken-vin) là $H = 1 - T_{\\mathrm{c}}/T_{\\mathrm{h}}$ (chu trình Các-nô).", "The maximum efficiency of a heat engine between a hot source $T_{\\mathrm{h}}$ and a cold source $T_{\\mathrm{c}}$ (in kelvin) is $H = 1 - T_{\\mathrm{c}}/T_{\\mathrm{h}}$ (the Carnot cycle)."⟩,
    quantity := some ⟨1, 0, ""⟩, sources := [ly 10] }
]

def lesson : Option Lesson := some {
  slug := "chat-khi-va-nhiet-dong-luc"
  description := ⟨"Khí lí tưởng pV = nRT với nhiệt độ Ken-vin, vì sao nén khí làm khí nóng lên và giới hạn hiệu suất của động cơ nhiệt.", "The ideal gas law pV = nRT with Kelvin temperature, why compressing gas heats it, and the limit on heat-engine efficiency."⟩
  lead := ⟨"Bơm xe đạp càng nhanh thì ống bơm càng nóng, còn bình xịt để dưới nắng gắt có thể nổ. Vì sao khí bị nén lại nóng lên, và áp suất của khí phụ thuộc vào những gì?", "Pumping a bicycle tyre quickly makes the pump barrel hot, and an aerosol can left in strong sun can burst. Why does compressed gas heat up, and what sets a gas's pressure?"⟩
  concepts := ["chat-khi-ly-tuong", "nguyen-ly-nhiet-dong-luc"]
  core := [
    ⟨"Khí lí tưởng tuân theo $pV = nRT$, với $T$ tính bằng Ken-vin; áp suất là kết quả của vô số phân tử va vào thành bình.", "An ideal gas obeys $pV = nRT$ with $T$ in kelvin; pressure is the result of countless molecules striking the container walls."⟩,
    ⟨"Nhiệt độ cao thì phân tử chuyển động nhanh hơn, va vào thành bình mạnh và thường xuyên hơn, nên áp suất tăng.", "At higher temperature molecules move faster and strike the walls harder and more often, so pressure rises."⟩,
    ⟨"Nén khí nhanh làm khí nóng lên, giãn khí làm nó lạnh đi. Theo nguyên lí I, $\\Delta U = Q + A$: công nhận vào làm nội năng tăng.", "Compressing a gas quickly warms it, and letting it expand cools it. By the first law, $\\Delta U = Q + A$: work done on the gas raises its internal energy."⟩,
    ⟨"Không thể biến toàn bộ nhiệt thành công: hiệu suất tối đa của động cơ nhiệt là $H = 1 - T_{\\mathrm{c}}/T_{\\mathrm{h}}$.", "Not all heat can become work: the maximum efficiency of a heat engine is $H = 1 - T_{\\mathrm{c}}/T_{\\mathrm{h}}$."⟩,
    ⟨"Từ $pV = nRT$, một mol khí ở $0\\,^\\circ\\mathrm{C}$ và $1\\,\\mathrm{atm}$ chiếm khoảng $22.4\\,\\mathrm{L}$, và thể tích này phụ thuộc vào nhiệt độ tuyệt đối.", "From $pV = nRT$, one mole at $0\\,^\\circ\\mathrm{C}$ and $1\\,\\mathrm{atm}$ occupies about $22.4\\,\\mathrm{L}$, and this volume depends on absolute temperature."⟩]
  sections := [
    { heading := ⟨"Mô hình: khí lí tưởng $p = nRT/V$", "Model: the ideal gas $p = nRT/V$"⟩, paras := [
      ⟨"Mô hình khí lí tưởng coi các phân tử là những hạt nhỏ, chuyển động hỗn loạn, chỉ tương tác khi va chạm, và áp suất đủ thấp để kích thước phân tử không đáng kể. Khi đó:",
       "The ideal-gas model treats molecules as tiny particles moving at random that interact only by collisions, at pressures low enough that molecular size is negligible. Then:"⟩,
      ⟨"$p = \\dfrac{nRT}{V}$", "$p = \\dfrac{nRT}{V}$"⟩,
      ⟨"Trong đó $p$ là áp suất (Pa), $V$ là thể tích (m³), $n$ là số mol khí, $R = 8.314\\,\\mathrm{J/(mol\\cdot K)}$ là hằng số khí và $T$ là nhiệt độ Ken-vin (K). Ví dụ: với $n = 1$, $T = 300\\,\\mathrm{K}$ và $V = 25\\,\\mathrm{L} = 0.025\\,\\mathrm{m^3}$, $p = \\dfrac{8.314 \\times 300}{0.025} \\approx 99\\,768\\,\\mathrm{Pa} = 99.77\\,\\mathrm{kPa}$. Vì $1\\,\\mathrm{J/L} = 1\\,\\mathrm{kPa}$, ta cũng có thể tính trực tiếp bằng lít.",
       "Here $p$ is pressure (Pa), $V$ volume (m³), $n$ the amount of gas (mol), $R = 8.314\\,\\mathrm{J/(mol\\cdot K)}$ the gas constant and $T$ the absolute temperature (K). Example: with $n = 1$, $T = 300\\,\\mathrm{K}$ and $V = 25\\,\\mathrm{L} = 0.025\\,\\mathrm{m^3}$, $p = \\dfrac{8.314 \\times 300}{0.025} \\approx 99\\,768\\,\\mathrm{Pa} = 99.77\\,\\mathrm{kPa}$. Since $1\\,\\mathrm{J/L} = 1\\,\\mathrm{kPa}$, the same result follows directly in litres."⟩] },
    { heading := ⟨"Vì sao khí tạo áp suất và định luật Bôi-lơ", "Why gases exert pressure, and Boyle's law"⟩, paras := [
      ⟨"Mỗi lần một phân tử bật khỏi thành bình, nó truyền một xung lượng nhỏ. Hàng tỉ phân tử làm điều này mỗi giây tạo ra một lực đều đặn trên mỗi đơn vị diện tích, đó là áp suất. Khi $T$ không đổi, nén $V$ xuống một nửa thì $p$ tăng gấp đôi: đây là định luật Bôi-lơ, $pV$ không đổi.",
       "Each time a molecule rebounds off a wall it delivers a small impulse. Billions of impacts each second add up to a steady force per unit area, which is pressure. At constant $T$, halving $V$ doubles $p$: this is Boyle's law, $pV$ constant."⟩] },
    { heading := ⟨"Nén khí thì nóng: nguyên lí I", "Compression heats the gas: the first law"⟩, paras := [
      ⟨"Bơm xe đạp nhanh làm ống bơm nóng vì khí bị nén nhanh, không kịp trao nhiệt ra ngoài. Theo nguyên lí I, $\\Delta U = Q + A$, với $Q$ là nhiệt khí nhận vào và $A$ là công nhận vào. Nén nhanh có $Q \\approx 0$ và $A > 0$, nên nội năng và nhiệt độ tăng. Với không khí (hai nguyên tử), mô hình đoạn nhiệt dùng $\\gamma = 1.4$.",
       "Pumping a tyre fast warms the barrel because the gas is compressed faster than it can shed heat. By the first law, $\\Delta U = Q + A$, where $Q$ is heat received and $A$ is work received. Fast compression gives $Q \\approx 0$ and $A > 0$, so internal energy and temperature rise. For air (diatomic gas), the adiabatic model uses $\\gamma = 1.4$."⟩] },
    { heading := ⟨"Động cơ nhiệt và giới hạn của nó", "Heat engines and their limit"⟩, paras := [
      ⟨"Động cơ nhiệt lấy nhiệt từ nguồn nóng $T_{\\mathrm{h}}$ và nhả một phần cho nguồn lạnh $T_{\\mathrm{c}}$ (đều tính bằng K). Giới hạn lí tưởng là $H = 1 - T_{\\mathrm{c}}/T_{\\mathrm{h}}$. Ví dụ: với $T_{\\mathrm{h}} = 600\\,\\mathrm{K}$ và $T_{\\mathrm{c}} = 300\\,\\mathrm{K}$, $H = 1 - 300/600 = 0.5$, tức tối đa $50\\%$ nhiệt biến thành công.",
       "A heat engine takes heat from a hot source at $T_{\\mathrm{h}}$ and releases part of it to a cold source at $T_{\\mathrm{c}}$ (both in K). The ideal limit is $H = 1 - T_{\\mathrm{c}}/T_{\\mathrm{h}}$. Example: with $T_{\\mathrm{h}} = 600\\,\\mathrm{K}$ and $T_{\\mathrm{c}} = 300\\,\\mathrm{K}$, $H = 1 - 300/600 = 0.5$, so at most $50\\%$ of the heat becomes work."⟩] } ]
  confusions := [
    ⟨"Trong $pV = nRT$ phải dùng Ken-vin. Nếu dùng độ Xen-xi-út, $0\\,^\\circ\\mathrm{C}$ sẽ cho áp suất bằng $0$, điều này sai.", "In $pV = nRT$ you must use kelvin. With Celsius, $0\\,^\\circ\\mathrm{C}$ would give zero pressure, which is wrong."⟩,
    ⟨"Nhiệt và công đều là năng lượng đang truyền đi, không phải thứ chứa sẵn trong vật.", "Heat and work are both energy in transit; neither is something stored inside an object."⟩,
    ⟨"Động cơ có hiệu suất $100\\%$ là không thể, không phải vì kỹ thuật kém: với $T_{\\mathrm{c}} > 0\\,\\mathrm{K}$ thì $H = 1 - T_{\\mathrm{c}}/T_{\\mathrm{h}} < 1$.", "A $100\\%$ efficient engine is impossible, and not because of poor engineering: with $T_{\\mathrm{c}} > 0\\,\\mathrm{K}$, $H = 1 - T_{\\mathrm{c}}/T_{\\mathrm{h}} < 1$."⟩]
  selfCheck := [
    { q := ⟨"Một mol khí ở $273.15\\,\\mathrm{K}$ và $101\\,325\\,\\mathrm{Pa}$ chiếm thể tích bao nhiêu?", "What volume does one mole of gas occupy at $273.15\\,\\mathrm{K}$ and $101\\,325\\,\\mathrm{Pa}$?"⟩,
      a := ⟨"$V = nRT/p = 8.314 \\times 273.15 / 101\\,325 \\approx 0.0224\\,\\mathrm{m^3} = 22.4\\,\\mathrm{L}$.", "$V = nRT/p = 8.314 \\times 273.15 / 101\\,325 \\approx 0.0224\\,\\mathrm{m^3} = 22.4\\,\\mathrm{L}$."⟩ },
    { q := ⟨"Ở thể tích không đổi, nếu nhiệt độ Ken-vin tăng gấp đôi thì áp suất thay đổi thế nào?", "At constant volume, if the kelvin temperature doubles, how does the pressure change?"⟩,
      a := ⟨"Vì $p = nRT/V$ tỉ lệ thuận với $T$, áp suất cũng tăng gấp đôi.", "Since $p = nRT/V$ is proportional to $T$, the pressure also doubles."⟩ },
    { q := ⟨"Hiệu suất tối đa của động cơ làm việc giữa nguồn $500\\,\\mathrm{K}$ và nguồn $300\\,\\mathrm{K}$ là bao nhiêu?", "What is the maximum efficiency of an engine running between a $500\\,\\mathrm{K}$ source and a $300\\,\\mathrm{K}$ sink?"⟩,
      a := ⟨"$H = 1 - 300/500 = 0.4$, tức $40\\%$.", "$H = 1 - 300/500 = 0.4$, that is $40\\%$."⟩ }]
  scene := {
    alt := ⟨"Khí trong xi lanh: đổi nhiệt độ và thể tích để thấy áp suất; nén nhanh làm khí nóng lên.", "Gas in a cylinder: change temperature and volume to see the pressure; fast compression heats the gas."⟩
    altLong := ⟨"Xi lanh 3D trong suốt với các hạt khí và pít tông; đồ thị áp suất p theo thể tích V ở nhiệt độ đã chọn, kèm thanh áp suất và thanh hiệu suất Các-nô.", "A transparent 3D cylinder with gas particles and a piston; a graph of pressure p against volume V at the chosen temperature, with a pressure bar and a Carnot efficiency bar."⟩
    caption := ⟨"Kéo thể tích $V$ từ $10$ đến $60\\,\\mathrm{L}$ để xem $p = nRT/V$ với $n = 1\\,\\mathrm{mol}$ và $T = 300\\,\\mathrm{K}$; tại $V = 25\\,\\mathrm{L}$ thì $p = 99.77\\,\\mathrm{kPa}$. Số hạt, tốc độ hạt và nhiệt độ hiển thị là lựa chọn minh họa, còn áp suất, thể tích và hiệu suất Các-nô được tính đúng theo công thức.", "Drag the volume $V$ from $10$ to $60\\,\\mathrm{L}$ to see $p = nRT/V$ with $n = 1\\,\\mathrm{mol}$ and $T = 300\\,\\mathrm{K}$; at $V = 25\\,\\mathrm{L}$, $p = 99.77\\,\\mathrm{kPa}$. The particle count, particle speed and temperature shown are display choices; pressure, volume and Carnot efficiency are computed exactly from the formulas."⟩
    labels := [⟨"first", ⟨"V (L)", "V (L)"⟩⟩, ⟨"result", ⟨"p (kPa)", "p (kPa)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ChatKhiVaNhietDongLuc
