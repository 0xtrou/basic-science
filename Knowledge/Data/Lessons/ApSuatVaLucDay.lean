import Knowledge.Basic
namespace Knowledge.Data.ApSuatVaLucDay
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "as-p-khi-quyen", concept := "ap-suat",
    statement := ⟨"Áp suất khí quyển ở mực nước biển khoảng $101\\,325\\,\\mathrm{Pa}$, gọi là $1\\,\\mathrm{atm}$.", "Atmospheric pressure at sea level is about $101\\,325\\,\\mathrm{Pa}$, called $1\\,\\mathrm{atm}$."⟩,
    quantity := some ⟨101325, 0, "Pa"⟩, sources := [ly 8] },
  { id := "as-ap-suat-dinh-nghia", concept := "ap-suat",
    statement := ⟨"Áp suất $p = F/S$ là lực ép vuông góc lên mỗi mét vuông; đơn vị paxcan, $1\\,\\mathrm{Pa} = 1\\,\\mathrm{N/m^2}$.", "Pressure $p = F/S$ is the perpendicular force per square metre; the pascal is $1\\,\\mathrm{Pa} = 1\\,\\mathrm{N/m^2}$."⟩,
    quantity := some ⟨1, 0, "Pa"⟩, sources := [ly 8] },
  { id := "as-rho-nuoc", concept := "luc-day-acsimet",
    statement := ⟨"Khối lượng riêng của nước là $1000\\,\\mathrm{kg/m^3}$.", "The density of water is $1000\\,\\mathrm{kg/m^3}$."⟩,
    quantity := some ⟨1, 3, "kg/m³"⟩, sources := [ly 6] },
  { id := "as-rho-thuy-ngan", concept := "luc-day-acsimet",
    statement := ⟨"Khối lượng riêng của thủy ngân là $13\\,600\\,\\mathrm{kg/m^3}$.", "The density of mercury is $13\\,600\\,\\mathrm{kg/m^3}$."⟩,
    quantity := some ⟨136, 2, "kg/m³"⟩, sources := [ly 6] },
  { id := "as-rho-dau-an", concept := "luc-day-acsimet",
    statement := ⟨"Khối lượng riêng của dầu ăn khoảng $800\\,\\mathrm{kg/m^3}$, nên dầu nổi trên nước.", "The density of cooking oil is about $800\\,\\mathrm{kg/m^3}$, so oil floats on water."⟩,
    quantity := some ⟨8, 2, "kg/m³"⟩, sources := [ly 6] },
  { id := "as-rho-go", concept := "luc-day-acsimet",
    statement := ⟨"Khối lượng riêng của gỗ tốt khoảng $800\\,\\mathrm{kg/m^3}$.", "The density of good timber is about $800\\,\\mathrm{kg/m^3}$."⟩,
    quantity := some ⟨8, 2, "kg/m³"⟩, sources := [ly 6] },
  { id := "as-rho-nhom", concept := "luc-day-acsimet",
    statement := ⟨"Khối lượng riêng của nhôm là $2700\\,\\mathrm{kg/m^3}$.", "The density of aluminium is $2700\\,\\mathrm{kg/m^3}$."⟩,
    quantity := some ⟨27, 2, "kg/m³"⟩, sources := [ly 6] },
  { id := "as-rho-sat", concept := "luc-day-acsimet",
    statement := ⟨"Khối lượng riêng của sắt là $7800\\,\\mathrm{kg/m^3}$.", "The density of iron is $7800\\,\\mathrm{kg/m^3}$."⟩,
    quantity := some ⟨78, 2, "kg/m³"⟩, sources := [ly 6] }
]

def lesson : Option Lesson := some {
  slug := "ap-suat-va-luc-day"
  description := ⟨"Giải thích áp suất p = F/S, công thức p = p₀ + ρgh và lực đẩy Ác-si-mét: vì sao lặn sâu thì áp suất tăng và vật nổi hay chìm.", "Explain pressure p = F/S, the depth formula p = p₀ + ρgh and Archimedes' buoyant force: why pressure grows underwater and why things float or sink."⟩
  lead := ⟨"Vì sao lặn xuống bể bơi sâu thêm vài mét là tai bạn ê ẩm, còn con tàu thép nặng cả nghìn tấn lại nổi được trên mặt biển? Hai câu trả lời đều nằm ở áp suất và khối lượng riêng.", "Why do your ears ache after a few extra metres in a deep pool, while a steel ship weighing thousands of tonnes floats on the sea? Both answers lie in pressure and density."⟩
  concepts := ["ap-suat", "luc-day-acsimet"]
  core := [
    ⟨"Áp suất là lực ép vuông góc lên mỗi đơn vị diện tích: $p = F/S$. Cùng một lực, diện tích càng nhỏ thì áp suất càng lớn, nên lưỡi dao sắc cắt dễ hơn.", "Pressure is the perpendicular force on each unit of area: $p = F/S$. For the same force, a smaller area gives a larger pressure, so a sharp blade cuts more easily."⟩,
    ⟨"Trong chất lỏng đứng yên, áp suất tại độ sâu $h$ là $p = p_0 + \\rho g h$, và tại cùng một độ sâu thì áp suất như nhau theo mọi hướng.", "In still liquid, pressure at depth $h$ is $p = p_0 + \\rho g h$, and at a given depth it is the same in every direction."⟩,
    ⟨"Khí quyển cũng có trọng lượng: ở mực nước biển $p_0 = 101\\,325\\,\\mathrm{Pa}$ ($1\\,\\mathrm{atm}$). Xuống thêm $10\\,\\mathrm{m}$ nước, áp suất tăng thêm $98\\,000\\,\\mathrm{Pa}$, gần bằng một atm.", "The air above has weight too: at sea level $p_0 = 101\\,325\\,\\mathrm{Pa}$ ($1\\,\\mathrm{atm}$). Each extra $10\\,\\mathrm{m}$ of water adds $98\\,000\\,\\mathrm{Pa}$, nearly one atmosphere."⟩,
    ⟨"Lực đẩy Ác-si-mét hướng lên và bằng trọng lượng phần chất lỏng bị vật chiếm chỗ: $F_A = \\rho_{\\mathrm{l}}\\, g\\, V_{\\mathrm{c}}$.", "Archimedes' buoyant force points up and equals the weight of the liquid the object displaces: $F_A = \\rho_{\\mathrm{l}}\\, g\\, V_{\\mathrm{c}}$."⟩,
    ⟨"Vật đặc nổi khi khối lượng riêng nhỏ hơn của chất lỏng; khi nổi cân bằng, phần chìm chiếm tỉ lệ $\\rho_{\\mathrm{v}}/\\rho_{\\mathrm{l}}$ thể tích vật.", "A solid floats when its density is less than the liquid's; at equilibrium the submerged fraction of its volume is $\\rho_{\\mathrm{v}}/\\rho_{\\mathrm{l}}$."⟩]
  sections := [
    { heading := ⟨"Áp suất là lực trên mỗi mét vuông", "Pressure is force per square metre"⟩, paras := [
      ⟨"Khi bạn đứng trên sàn, trọng lượng của bạn ép xuống một diện tích nào đó. Áp suất là lực ép vuông góc lên mỗi đơn vị diện tích: $p = F/S$, với $F$ là lực tính bằng $\\mathrm{N}$, $S$ là diện tích bị ép tính bằng $\\mathrm{m^2}$, và $p$ tính bằng paxcan $\\mathrm{Pa}$ với $1\\,\\mathrm{Pa} = 1\\,\\mathrm{N/m^2}$. Cùng lực $F$, diện tích càng nhỏ thì áp suất càng lớn.",
       "When you stand on a floor, your weight presses on a certain area. Pressure is the perpendicular force on each unit of area: $p = F/S$, where $F$ is force in $\\mathrm{N}$, $S$ is the area in $\\mathrm{m^2}$, and $p$ is in pascals, $1\\,\\mathrm{Pa} = 1\\,\\mathrm{N/m^2}$. For the same $F$, a smaller area gives a larger pressure."⟩] },
    { heading := ⟨"Lặn sâu thì áp suất tăng", "Pressure grows with depth"⟩, paras := [
      ⟨"Trong chất lỏng đứng yên, áp suất tại độ sâu $h$ gồm áp suất khí quyển $p_0$ trên mặt thoáng cộng với áp suất do cột chất lỏng phía trên đè xuống:",
       "In still liquid, the pressure at depth $h$ is the air pressure $p_0$ on the surface plus the pressure of the liquid column above:"⟩,
      ⟨"$p = p_0 + \\rho g h$", "$p = p_0 + \\rho g h$"⟩,
      ⟨"Trong đó $p_0 = 101\\,325\\,\\mathrm{Pa}$ là áp suất khí quyển, $\\rho$ là khối lượng riêng chất lỏng ($\\mathrm{kg/m^3}$), $g = 9.8\\,\\mathrm{m/s^2}$ là gia tốc rơi tự do và $h$ là độ sâu so với mặt thoáng ($\\mathrm{m}$). Mô hình giả định chất lỏng đứng yên, khối lượng riêng đồng nhất và $g$ không đổi trong khoảng độ sâu đang xét.",
       "Here $p_0 = 101\\,325\\,\\mathrm{Pa}$ is atmospheric pressure, $\\rho$ is the liquid's density ($\\mathrm{kg/m^3}$), $g = 9.8\\,\\mathrm{m/s^2}$ is gravitational acceleration and $h$ is depth below the surface ($\\mathrm{m}$). The model assumes still liquid, uniform density and constant $g$ over the depths considered."⟩,
      ⟨"Ví dụ: ở độ sâu $h = 10\\,\\mathrm{m}$ trong nước, $p = 101\\,325 + 1000 \\times 9.8 \\times 10 = 101\\,325 + 98\\,000 = 199\\,325\\,\\mathrm{Pa} = 199.325\\,\\mathrm{kPa}$.",
       "Example: at $h = 10\\,\\mathrm{m}$ in water, $p = 101\\,325 + 1000 \\times 9.8 \\times 10 = 101\\,325 + 98\\,000 = 199\\,325\\,\\mathrm{Pa} = 199.325\\,\\mathrm{kPa}$."⟩] },
    { heading := ⟨"Lực đẩy Ác-si-mét", "Archimedes' buoyant force"⟩, paras := [
      ⟨"Phần dưới của vật chịu áp suất lớn hơn phần trên nên hợp lực của áp suất đẩy vật lên. Độ lớn của lực đẩy là $F_A = \\rho_{\\mathrm{l}}\\, g\\, V_{\\mathrm{c}}$, với $\\rho_{\\mathrm{l}}$ là khối lượng riêng chất lỏng ($\\mathrm{kg/m^3}$) và $V_{\\mathrm{c}}$ là thể tích phần vật chìm ($\\mathrm{m^3}$).",
       "The bottom of an object feels more pressure than its top, so the net pressure force pushes it upward. Its size is $F_A = \\rho_{\\mathrm{l}}\\, g\\, V_{\\mathrm{c}}$, where $\\rho_{\\mathrm{l}}$ is the liquid's density ($\\mathrm{kg/m^3}$) and $V_{\\mathrm{c}}$ is the submerged volume ($\\mathrm{m^3}$)."⟩,
      ⟨"Con tàu thép nổi vì vỏ của nó bao một khoang rỗng đầy không khí, nên khối lượng riêng trung bình của cả con tàu nhỏ hơn nước.",
       "A steel ship floats because its hull encloses a hollow full of air, so the average density of the whole ship is below that of water."⟩] },
    { heading := ⟨"Khối lượng riêng quyết định nổi hay chìm", "Density decides whether it floats"⟩, paras := [
      ⟨"Một vật đặc, đồng chất thả tự do trong chất lỏng sẽ nổi khi $\\rho_{\\mathrm{v}} < \\rho_{\\mathrm{l}}$. Khi nổi cân bằng, trọng lượng bằng lực đẩy, nên phần chìm chiếm tỉ lệ $\\rho_{\\mathrm{v}}/\\rho_{\\mathrm{l}}$ thể tích. Khối gỗ $800\\,\\mathrm{kg/m^3}$ trong nước có $800/1000 = 0.8$, tức $80\\%$ thể tích chìm.",
       "A solid, uniform object released in a liquid floats when $\\rho_{\\mathrm{v}} < \\rho_{\\mathrm{l}}$. At equilibrium the weight equals the buoyant force, so the submerged fraction is $\\rho_{\\mathrm{v}}/\\rho_{\\mathrm{l}}$. A $800\\,\\mathrm{kg/m^3}$ block in water gives $800/1000 = 0.8$, so $80\\%$ of its volume is under water."⟩],
      table := some {
        caption := ⟨"Khối lượng riêng của vài chất và trạng thái trong nước", "Densities of some materials and their state in water"⟩,
        header := [⟨"Chất", "Material"⟩,⟨"Khối lượng riêng (kg/m³)", "Density (kg/m³)"⟩, ⟨"Trong nước", "In water"⟩],
        rows := [
          [⟨"Nước", "Water"⟩, ⟨"$1000$", "$1000$"⟩, ⟨"Lơ lửng", "Neutral"⟩],
          [⟨"Thủy ngân", "Mercury"⟩, ⟨"$13\\,600$", "$13\\,600$"⟩, ⟨"Chìm", "Sinks"⟩],
          [⟨"Dầu ăn", "Cooking oil"⟩, ⟨"khoảng $800$", "about $800$"⟩, ⟨"Nổi", "Floats"⟩],
          [⟨"Gỗ tốt", "Good timber"⟩, ⟨"khoảng $800$", "about $800$"⟩, ⟨"Nổi", "Floats"⟩],
          [⟨"Nhôm", "Aluminium"⟩, ⟨"$2700$", "$2700$"⟩, ⟨"Chìm", "Sinks"⟩],
          [⟨"Sắt", "Iron"⟩, ⟨"$7800$", "$7800$"⟩, ⟨"Chìm", "Sinks"⟩]] } }
  ]
  confusions := [
    ⟨"Áp suất không phải là lực: cùng một lực nhưng diện tích khác thì áp suất khác nhau rất nhiều.", "Pressure is not force: the same force on a different area gives a very different pressure."⟩,
    ⟨"Vật nặng không nhất định chìm: tàu thép nổi vì khối lượng riêng trung bình nhỏ hơn nước, còn đinh thép chìm vì là khối đặc. Điều quyết định là khối lượng riêng trung bình, không phải khối lượng tổng.", "A heavy object does not always sink: a steel ship floats because its average density is below water's, while a solid steel nail sinks. What matters is average density, not total mass."⟩,
    ⟨"Lực đẩy không tăng khi lặn sâu hơn: hai vật có cùng thể tích chìm nhận cùng lực đẩy ở độ sâu $1\\,\\mathrm{m}$ và $10\\,\\mathrm{m}$. Áp suất tăng theo độ sâu, còn lực đẩy thì không.", "Buoyancy does not grow with depth: two objects with the same submerged volume feel the same buoyant force at $1\\,\\mathrm{m}$ and at $10\\,\\mathrm{m}$. Pressure grows with depth; buoyancy does not."⟩]
  selfCheck := [
    { q := ⟨"Một người nặng $600\\,\\mathrm{N}$ đứng bằng hai chân, mỗi bàn chân có diện tích $0.02\\,\\mathrm{m^2}$. Áp suất của người đó lên sàn là bao nhiêu?", "A person weighing $600\\,\\mathrm{N}$ stands on two feet, each with area $0.02\\,\\mathrm{m^2}$. What pressure does the person exert on the floor?"⟩,
      a := ⟨"Diện tích tiếp xúc là $S = 2 \\times 0.02 = 0.04\\,\\mathrm{m^2}$, nên $p = F/S = 600/0.04 = 15\\,000\\,\\mathrm{Pa}$.", "The contact area is $S = 2 \\times 0.02 = 0.04\\,\\mathrm{m^2}$, so $p = F/S = 600/0.04 = 15\\,000\\,\\mathrm{Pa}$."⟩ },
    { q := ⟨"Khối gỗ tốt có khối lượng riêng $800\\,\\mathrm{kg/m^3}$ được thả vào nước. Bao nhiêu phần trăm thể tích khối gỗ chìm trong nước?", "A block of good timber with density $800\\,\\mathrm{kg/m^3}$ is released in water. What percentage of its volume is submerged?"⟩,
      a := ⟨"Vì $\\rho_{\\mathrm{v}}/\\rho_{\\mathrm{l}} = 800/1000 = 0.8$, nên $80\\%$ thể tích khối gỗ chìm và $20\\%$ nổi trên mặt nước.", "Since $\\rho_{\\mathrm{v}}/\\rho_{\\mathrm{l}} = 800/1000 = 0.8$, $80\\%$ of the block is submerged and $20\\%$ stays above the surface."⟩ },
    { q := ⟨"Vì sao tàu thép nổi trên mặt nước, còn một đinh thép lại chìm?", "Why does a steel ship float on the water while a steel nail sinks?"⟩,
      a := ⟨"Tàu có khoang rỗng chứa không khí, nên khối lượng riêng trung bình của cả tàu nhỏ hơn $1000\\,\\mathrm{kg/m^3}$ của nước, và lực đẩy Ác-si-mét cân bằng trọng lượng khi phần chìm đủ lớn. Đinh là khối đặc có $\\rho = 7800\\,\\mathrm{kg/m^3}$ nên chìm.", "The ship has hollow compartments full of air, so its average density is below the $1000\\,\\mathrm{kg/m^3}$ of water, and buoyancy balances its weight once enough of it is submerged. The nail is solid with $\\rho = 7800\\,\\mathrm{kg/m^3}$, so it sinks."⟩ }]
  scene := {
    alt := ⟨"Bể nước 3D: đầu dò lặn xuống, mũi tên hồng dài thêm khi sâu hơn, và đồ thị áp suất theo độ sâu.", "3D water tank: a probe dives, pink arrows lengthen with depth, and a graph shows pressure against depth."⟩
    altLong := ⟨"Bể nước trong suốt với đầu dò cam lặn từ 0 đến 40 m; các mũi tên hồng dài thêm theo áp suất và ép đều từ mọi phía, kèm đồ thị p theo độ sâu h.", "A transparent tank with an amber probe diving from 0 to 40 m; pink arrows lengthen with pressure and push equally from every side, beside a graph of p against depth h."⟩
    caption := ⟨"Kéo độ sâu $h$ từ $0$ đến $40\\,\\mathrm{m}$ để thấy áp suất tăng theo $p = p_0 + \\rho g h$; tại $h = 10\\,\\mathrm{m}$, $p = 199.325\\,\\mathrm{kPa}$. Bể và mũi tên là minh họa. Công thức dùng $p_0 = 101.325\\,\\mathrm{kPa}$, $\\rho = 1000\\,\\mathrm{kg/m^3}$, $g = 9.8\\,\\mathrm{m/s^2}$ và coi nước đứng yên.", "Drag the depth $h$ from $0$ to $40\\,\\mathrm{m}$ to see pressure grow with $p = p_0 + \\rho g h$; at $h = 10\\,\\mathrm{m}$, $p = 199.325\\,\\mathrm{kPa}$. The tank and arrows are illustrations. The formula uses $p_0 = 101.325\\,\\mathrm{kPa}$, $\\rho = 1000\\,\\mathrm{kg/m^3}$, $g = 9.8\\,\\mathrm{m/s^2}$ and treats the water as still."⟩
    labels := [⟨"first", ⟨"h (m)", "h (m)"⟩⟩, ⟨"result", ⟨"p (kPa)", "p (kPa)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ApSuatVaLucDay
