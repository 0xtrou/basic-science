import Knowledge.Basic
namespace Knowledge.Data.NhietVaNhietDo
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "nh-nuoc-dong", concept := "nhiet-do",
    statement := ⟨"Nước đóng băng ở $0\\,^\\circ\\mathrm{C}$.", "Water freezes at $0\\,^\\circ\\mathrm{C}$."⟩,
    quantity := some ⟨0, 0, "°C"⟩, sources := [ly 6] },
  { id := "nh-nuoc-soi", concept := "nhiet-do",
    statement := ⟨"Nước sôi ở $100\\,^\\circ\\mathrm{C}$ khi áp suất bằng một atm.", "Water boils at $100\\,^\\circ\\mathrm{C}$ at one atmosphere."⟩,
    quantity := some ⟨1, 2, "°C"⟩, sources := [ly 6] },
  { id := "nh-khong-tuyet-doi", concept := "nhiet-do",
    statement := ⟨"Độ không tuyệt đối là $-273.15\\,^\\circ\\mathrm{C}$ (tức $0\\,\\mathrm{K}$); thang Ken-vin: $T = t + 273.15$.", "Absolute zero is $-273.15\\,^\\circ\\mathrm{C}$ ($0\\,\\mathrm{K}$); on the Kelvin scale $T = t + 273.15$."⟩,
    quantity := some ⟨-27315, -2, "°C"⟩, sources := [ly 10] },
  { id := "nh-nhiet-nong-chay-nuoc-da", concept := "nhiet-luong",
    statement := ⟨"Để làm tan $1\\,\\mathrm{kg}$ nước đá ở $0\\,^\\circ\\mathrm{C}$ cần khoảng $3.34 \\times 10^5\\,\\mathrm{J}$ (nhiệt nóng chảy).", "Melting $1\\,\\mathrm{kg}$ of ice at $0\\,^\\circ\\mathrm{C}$ takes about $3.34 \\times 10^5\\,\\mathrm{J}$ (latent heat of fusion)."⟩,
    quantity := some ⟨334, 3, "J/kg"⟩, sources := [ly 8] },
  { id := "nh-nhiet-hoa-hoi-nuoc", concept := "nhiet-luong",
    statement := ⟨"Để làm hóa hơi $1\\,\\mathrm{kg}$ nước ở $100\\,^\\circ\\mathrm{C}$ cần khoảng $2.26 \\times 10^6\\,\\mathrm{J}$.", "Boiling $1\\,\\mathrm{kg}$ of water at $100\\,^\\circ\\mathrm{C}$ takes about $2.26 \\times 10^6\\,\\mathrm{J}$."⟩,
    quantity := some ⟨226, 4, "J/kg"⟩, sources := [ly 8] },
  { id := "nh-no-nhiet-thep", concept := "nhiet-do",
    statement := ⟨"Hệ số nở dài của thép khoảng $12 \\times 10^{-6}$ trên mỗi độ: $1\\,\\mathrm{m}$ thép nở thêm khoảng $0.012\\,\\mathrm{mm}$ khi nóng thêm $1\\,^\\circ\\mathrm{C}$.", "The linear expansion coefficient of steel is about $12 \\times 10^{-6}$ per degree: $1\\,\\mathrm{m}$ of steel grows about $0.012\\,\\mathrm{mm}$ when heated by $1\\,^\\circ\\mathrm{C}$."⟩,
    quantity := some ⟨12, -6, ""⟩, sources := [ly 6] }
]

def lesson : Option Lesson := some {
  slug := "nhiet-va-nhiet-do"
  description := ⟨"Giải thích nhiệt, nhiệt độ và Q = m·c·Δt; vì sao nước đá tan và nước sôi ở nhiệt độ đứng yên, còn vật rắn nở ra khi nóng.", "Explain heat, temperature and Q = m·c·Δt, why ice melts and water boils at fixed temperatures, and why solids expand when heated."⟩
  lead := ⟨"Bạn bỏ viên đá vào ly nước thì bao lâu đá mới tan hết? Và vì sao nồi nước đang sôi mãi vẫn ở $100\\,^\\circ\\mathrm{C}$ dù bếp đang mở to?", "How long does an ice cube take to melt in your drink? And why does a pot of boiling water stay at $100\\,^\\circ\\mathrm{C}$ even with the stove on high?"⟩
  concepts := ["nhiet-do", "nhiet-luong"]
  core := [
    ⟨"Nhiệt độ đo mức chuyển động trung bình của các phân tử; nhiệt là năng lượng truyền từ vật nóng sang vật lạnh cho đến khi hai vật cân bằng nhiệt.", "Temperature measures the average motion of molecules; heat is energy that flows from a hotter object to a colder one until they reach thermal equilibrium."⟩,
    ⟨"Nhiệt lượng làm thay đổi nhiệt độ một vật là $Q = m\\,c\\,\\Delta t$; nước có $c = 4.2\\,\\mathrm{kJ/(kg\\cdot K)}$, lớn nên nước nóng lên chậm và giữ nhiệt lâu.", "The heat that changes an object's temperature is $Q = m\\,c\\,\\Delta t$; water has $c = 4.2\\,\\mathrm{kJ/(kg\\cdot K)}$, which is large, so water heats slowly and holds heat well."⟩,
    ⟨"Khi nước đá tan hay nước sôi, nhiệt được dùng để đổi trạng thái: $1\\,\\mathrm{kg}$ nước đá tan cần $334\\,\\mathrm{kJ}$ mà nhiệt độ vẫn đứng yên ở $0\\,^\\circ\\mathrm{C}$.", "When ice melts or water boils, heat changes the state instead of the temperature: melting $1\\,\\mathrm{kg}$ of ice takes $334\\,\\mathrm{kJ}$ with the temperature held at $0\\,^\\circ\\mathrm{C}$."⟩,
    ⟨"Hóa hơi cần nhiều nhiệt hơn nóng chảy: $1\\,\\mathrm{kg}$ nước sôi thành hơi cần $2260\\,\\mathrm{kJ}$, gần gấp bảy lần lượng để tan.", "Boiling needs far more heat than melting: turning $1\\,\\mathrm{kg}$ of boiling water into steam takes $2260\\,\\mathrm{kJ}$, nearly seven times the melting heat."⟩,
    ⟨"Vật rắn nở ra khi nóng lên: thanh thép dài $1\\,\\mathrm{m}$ nở thêm khoảng $0.012\\,\\mathrm{mm}$ khi tăng $1\\,^\\circ\\mathrm{C}$.", "Solids expand when heated: a $1\\,\\mathrm{m}$ steel bar grows about $0.012\\,\\mathrm{mm}$ for each $1\\,^\\circ\\mathrm{C}$ rise."⟩]
  sections := [
    { heading := ⟨"Mô hình: đun $1\\,\\mathrm{kg}$ nước đá từ $-10\\,^\\circ\\mathrm{C}$", "Model: heating $1\\,\\mathrm{kg}$ of ice from $-10\\,^\\circ\\mathrm{C}$"⟩, paras := [
      ⟨"Ta đun $m = 1\\,\\mathrm{kg}$ nước đá ở $-10\\,^\\circ\\mathrm{C}$ dưới áp suất $1\\,\\mathrm{atm}$, và bỏ qua nhiệt tỏa ra môi trường. Nhiệt lượng $Q$ tích lũy qua ba kiểu đoạn: khi nhiệt độ đổi, $Q = m\\,c\\,\\Delta t$; khi đổi trạng thái ở $0\\,^\\circ\\mathrm{C}$ hay $100\\,^\\circ\\mathrm{C}$, $Q = m\\,L$.",
       "We heat $m = 1\\,\\mathrm{kg}$ of ice at $-10\\,^\\circ\\mathrm{C}$ at $1\\,\\mathrm{atm}$ and ignore heat lost to the room. The accumulated heat $Q$ follows two rules: while the temperature changes, $Q = m\\,c\\,\\Delta t$; while the state changes at $0\\,^\\circ\\mathrm{C}$ or $100\\,^\\circ\\mathrm{C}$, $Q = m\\,L$."⟩,
      ⟨"Ở đây $c_1 = 2.1$ và $c_2 = 4.2\\,\\mathrm{kJ/(kg\\cdot K)}$ lần lượt là nhiệt dung riêng của nước đá và nước, $L_{\\mathrm{nc}} = 334\\,\\mathrm{kJ/kg}$ là nhiệt nóng chảy, $L_{\\mathrm{hh}} = 2260\\,\\mathrm{kJ/kg}$ là nhiệt hóa hơi, và $\\Delta t$ là độ tăng nhiệt độ (đo bằng $^\\circ\\mathrm{C}$ hoặc $\\mathrm{K}$ đều cho cùng số).",
       "Here $c_{\\mathrm{ice}} = 2.1$ and $c_{\\mathrm{water}} = 4.2\\,\\mathrm{kJ/(kg\\cdot K)}$ are specific heats, $L_{\\mathrm{f}} = 334\\,\\mathrm{kJ/kg}$ is the latent heat of fusion, $L_{\\mathrm{v}} = 2260\\,\\mathrm{kJ/kg}$ is the latent heat of vaporisation, and $\\Delta t$ is the temperature rise (a change of $1\\,^\\circ\\mathrm{C}$ equals $1\\,\\mathrm{K}$)."⟩,
      ⟨"Ví dụ: với $Q = 565\\,\\mathrm{kJ}$, đá nóng lên đến $0\\,^\\circ\\mathrm{C}$ tốn $1 \\times 2.1 \\times 10 = 21\\,\\mathrm{kJ}$, rồi tan hết tốn $334\\,\\mathrm{kJ}$, tổng $355\\,\\mathrm{kJ}$. Phần còn lại $565 - 355 = 210\\,\\mathrm{kJ}$ làm nước nóng lên: $\\Delta t = 210/(1 \\times 4.2) = 50$, nên $t = 0 + 50 = 50\\,^\\circ\\mathrm{C}$.",
       "Example: with $Q = 565\\,\\mathrm{kJ}$, warming the ice to $0\\,^\\circ\\mathrm{C}$ takes $1 \\times 2.1 \\times 10 = 21\\,\\mathrm{kJ}$, and melting it takes $334\\,\\mathrm{kJ}$, a total of $355\\,\\mathrm{kJ}$. The remaining $565 - 355 = 210\\,\\mathrm{kJ}$ warms the water: $\\Delta t = 210/(1 \\times 4.2) = 50$, so $t = 0 + 50 = 50\\,^\\circ\\mathrm{C}$."⟩] },
    { heading := ⟨"Đường đun: nhiệt độ đứng yên khi đổi trạng thái", "The heating curve: flat stretches during phase changes"⟩, paras := [
      ⟨"Nhiệt độ không tăng đều theo nhiệt đã đưa vào. Khi nước đá tan, các lực hút giữa phân tử bị yếu đi và phá vỡ, nên nhiệt đi vào lúc này làm thay đổi cấu trúc, không làm các phân tử chuyển động nhanh hơn.",
       "Temperature does not rise evenly with heat added. While ice melts, the attractions between molecules are weakened and broken, so heat goes into rearranging the structure rather than speeding the molecules up."⟩],
      table := some {
        caption := ⟨"Các mốc của đường đun $1\\,\\mathrm{kg}$ nước đá từ $-10\\,^\\circ\\mathrm{C}$", "Breakpoints for heating $1\\,\\mathrm{kg}$ of ice from $-10\\,^\\circ\\mathrm{C}$"⟩,
        header := [⟨"Mốc", "Milestone"⟩, ⟨"$Q$ tích lũy ($\\mathrm{kJ}$)", "Cumulative $Q$ ($\\mathrm{kJ}$)"⟩, ⟨"Nhiệt độ $t$ ($^\\circ\\mathrm{C}$)", "Temperature $t$ ($^\\circ\\mathrm{C}$)"⟩],
        rows := [
          [⟨"Đá nóng đến $0\\,^\\circ\\mathrm{C}$", "Ice reaches $0\\,^\\circ\\mathrm{C}$"⟩, ⟨"$21$", "$21$"⟩, ⟨"$-10 \\to 0$", "$-10 \\to 0$"⟩],
          [⟨"Tan hết", "Fully melted"⟩, ⟨"$355$", "$355$"⟩, ⟨"$0$", "$0$"⟩],
          [⟨"Nước nóng đến $100\\,^\\circ\\mathrm{C}$", "Water reaches $100\\,^\\circ\\mathrm{C}$"⟩, ⟨"$775$", "$775$"⟩, ⟨"$0 \\to 100$", "$0 \\to 100$"⟩],
          [⟨"Hóa hơi hết", "Fully vaporised"⟩, ⟨"$3035$", "$3035$"⟩, ⟨"$100$", "$100$"⟩]] } },
    { heading := ⟨"Nhiệt dung riêng: vì sao nước giữ nhiệt lâu", "Specific heat: why water holds heat"⟩, paras := [
      ⟨"Nhiệt dung riêng $c$ cho biết cần bao nhiêu nhiệt để $1\\,\\mathrm{kg}$ chất nóng thêm $1\\,\\mathrm{K}$. Nước có $c = 4.2\\,\\mathrm{kJ/(kg\\cdot K)}$, còn đồng chỉ có $0.38\\,\\mathrm{kJ/(kg\\cdot K)}$: cùng một nhiệt lượng, đồng nóng lên nhiều hơn nước khoảng mười lần. Đây cũng là lí do mặt biển đổi nhiệt độ chậm hơn đất liền. Nhiệt là một dạng năng lượng, xem [bài Năng lượng](lesson:nang-luong).",
       "The specific heat $c$ tells how much heat raises $1\\,\\mathrm{kg}$ of a substance by $1\\,\\mathrm{K}$. Water has $c = 4.2\\,\\mathrm{kJ/(kg\\cdot K)}$, while copper has only $0.38\\,\\mathrm{kJ/(kg\\cdot K)}$: for the same heat, copper warms about ten times more. This is also why the sea changes temperature more slowly than land. Heat is a form of energy; see [the Energy lesson](lesson:nang-luong)."⟩] },
    { heading := ⟨"Vật nở khi nóng", "Expansion when heated"⟩, paras := [
      ⟨"Khi nhiệt độ tăng, dao động của các nguyên tử mạnh hơn nên khoảng cách trung bình giữa chúng lớn lên. Với thép, hệ số nở dài $12 \\times 10^{-6}$ trên mỗi độ nghĩa là đường ray dài $10\\,\\mathrm{m}$ nóng thêm $10\\,^\\circ\\mathrm{C}$ sẽ dài thêm $10 \\times 12 \\times 10^{-6} \\times 10 = 1.2\\,\\mathrm{mm}$. Vì vậy đường ray có khe nối.",
       "When temperature rises, atoms vibrate more strongly and their average spacing grows. For steel, a coefficient of $12 \\times 10^{-6}$ per degree means a $10\\,\\mathrm{m}$ rail heated by $10\\,^\\circ\\mathrm{C}$ grows by $10 \\times 12 \\times 10^{-6} \\times 10 = 1.2\\,\\mathrm{mm}$, which is why rails have expansion gaps."⟩] } ]
  confusions := [
    ⟨"Nhiệt độ và nhiệt lượng khác nhau: nhiệt độ là mức nóng lạnh, còn nhiệt lượng là năng lượng đã truyền đi. Một chậu nước lớn và một cốc nhỏ cùng $80\\,^\\circ\\mathrm{C}$ nhưng chứa nhiệt lượng khác nhau.", "Temperature and heat are different: temperature is how hot something is, heat is the energy transferred. A large basin and a small cup both at $80\\,^\\circ\\mathrm{C}$ hold different amounts of heat."⟩,
    ⟨"Nước sôi rồi đun tiếp nhiệt độ không tăng: nhiệt đưa vào dùng để hóa hơi, nên nồi nước sôi cần thêm nhiệt chứ không nóng hơn.", "Once water boils, adding heat does not raise its temperature: the heat drives vaporisation, so a boiling pot needs more heat, not a higher temperature."⟩,
    ⟨"Kim loại sờ lạnh hơn gỗ không phải vì nó lạnh hơn: cả hai cùng nhiệt độ, nhưng kim loại dẫn nhiệt tốt nên lấy nhiệt từ tay bạn nhanh hơn.", "Metal feels colder than wood not because it is colder: both are at the same temperature, but metal conducts heat well and draws heat from your hand faster."⟩]
  selfCheck := [
    { q := ⟨"Đun $1\\,\\mathrm{kg}$ nước từ $20\\,^\\circ\\mathrm{C}$ lên $30\\,^\\circ\\mathrm{C}$ cần bao nhiêu nhiệt lượng?", "How much heat is needed to warm $1\\,\\mathrm{kg}$ of water from $20\\,^\\circ\\mathrm{C}$ to $30\\,^\\circ\\mathrm{C}$?"⟩,
      a := ⟨"$Q = m\\,c\\,\\Delta t = 1 \\times 4.2 \\times 10 = 42\\,\\mathrm{kJ} = 42\\,000\\,\\mathrm{J}$.", "$Q = m\\,c\\,\\Delta t = 1 \\times 4.2 \\times 10 = 42\\,\\mathrm{kJ} = 42\\,000\\,\\mathrm{J}$."⟩ },
    { q := ⟨"Cùng nhiệt lượng $42\\,\\mathrm{kJ}$ đó đưa vào $1\\,\\mathrm{kg}$ đồng ($c = 0.38\\,\\mathrm{kJ/(kg\\cdot K)}$) thì đồng nóng thêm bao nhiêu độ?", "The same $42\\,\\mathrm{kJ}$ is put into $1\\,\\mathrm{kg}$ of copper ($c = 0.38\\,\\mathrm{kJ/(kg\\cdot K)}$). By how many degrees does the copper rise?"⟩,
      a := ⟨"$\\Delta t = Q/(m\\,c) = 42/(1 \\times 0.38) \\approx 110.5$, tức đồng nóng thêm khoảng $110.5\\,^\\circ\\mathrm{C}$.", "$\\Delta t = Q/(m\\,c) = 42/(1 \\times 0.38) \\approx 110.5$, so the copper rises by about $110.5\\,^\\circ\\mathrm{C}$."⟩ },
    { q := ⟨"Vì sao ban ngày bãi cát nóng hơn mặt biển ngay cạnh?", "Why is a sand beach hotter than the nearby sea on a sunny day?"⟩,
      a := ⟨"Cát có nhiệt dung riêng nhỏ hơn nước nhiều nên cùng nhận một nhiệt lượng thì cát nóng lên nhanh hơn nhiều. Ban đêm cát cũng nguội nhanh hơn, nên lúc đó thường lạnh hơn biển.", "Sand has a much smaller specific heat than water, so for the same heat input it warms much faster. At night sand also cools faster, so it is usually colder than the sea then."⟩ }]
  scene := {
    alt := ⟨"Đun 1 kg nước đá: nhiệt độ tăng, đứng yên khi tan và khi sôi; cột nhiệt kế và đồ thị theo nhiệt lượng.", "Heating 1 kg of ice: temperature rises, then stays flat while melting and boiling; a thermometer column and a graph against heat."⟩
    altLong := ⟨"Ly nước đá 3D trên bếp, cột hồng là nhiệt kế; đồ thị nhiệt độ t theo nhiệt lượng Q có hai đoạn nằm ngang khi nước đá tan và khi nước sôi.", "A 3D cup of ice on a hotplate with a pink thermometer column; a graph of temperature t against heat Q has two flat stretches, one while ice melts and one while water boils."⟩
    caption := ⟨"Kéo nhiệt lượng $Q$ từ $0$ đến $3000\\,\\mathrm{kJ}$ để xem nhiệt độ $t$; tại $Q = 565\\,\\mathrm{kJ}$ thì $t = 50\\,^\\circ\\mathrm{C}$. Đoạn nóng dùng $Q = m\\,c\\,\\Delta t$, đoạn đổi trạng thái dùng $Q = m\\,L$, với $m = 1\\,\\mathrm{kg}$ và áp suất $1\\,\\mathrm{atm}$. Chuyển động của hạt chỉ minh họa, và không tính nhiệt tỏa ra môi trường.", "Drag the heat $Q$ from $0$ to $3000\\,\\mathrm{kJ}$ to read temperature $t$; at $Q = 565\\,\\mathrm{kJ}$, $t = 50\\,^\\circ\\mathrm{C}$. Warming uses $Q = m\\,c\\,\\Delta t$ and phase changes use $Q = m\\,L$, with $m = 1\\,\\mathrm{kg}$ at $1\\,\\mathrm{atm}$. Particle motion is schematic and heat loss to the room is ignored."⟩
    labels := [⟨"first", ⟨"Q (kJ)", "Q (kJ)"⟩⟩, ⟨"result", ⟨"t (°C)", "t (°C)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.NhietVaNhietDo
