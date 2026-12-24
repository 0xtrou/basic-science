import Knowledge.Basic
namespace Knowledge.Data.DongCoNhietVaTuLanh
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "dn-hieu-suat", concept := "dong-co-nhiet",
    statement := ⟨"Hiệu suất của động cơ nhiệt là phần công có ích chia cho nhiệt nhận từ nguồn nóng: $\\eta = A/Q_1$.", "The efficiency of a heat engine is the useful work divided by the heat taken from the hot source: $\\eta = A/Q_1$."⟩,
    sources := [ly 8] },
  { id := "dn-carnot", concept := "dong-co-nhiet",
    statement := ⟨"Không động cơ nào làm việc giữa hai nguồn $T_1$ và $T_2$ vượt được hiệu suất $1 - T_2/T_1$, với nhiệt độ tính bằng kelvin.", "No engine working between sources at $T_1$ and $T_2$ can exceed the efficiency $1 - T_2/T_1$, with temperatures in kelvin."⟩,
    sources := [ly 10] },
  { id := "dn-600", concept := "dong-co-nhiet",
    statement := ⟨"Nguồn lạnh $300\\,\\mathrm{K}$, nguồn nóng $600\\,\\mathrm{K}$: hiệu suất tối đa $50\\%$.", "Cold source at $300\\,\\mathrm{K}$, hot source at $600\\,\\mathrm{K}$: maximum efficiency $50\\%$."⟩,
    quantity := some ⟨50, 0, "%"⟩, sources := [ly 10] },
  { id := "dn-tu-lanh", concept := "dong-co-nhiet",
    statement := ⟨"Tủ lạnh dùng công để chuyển nhiệt từ chỗ lạnh sang chỗ nóng và thải ra phòng nhiều nhiệt hơn lượng lấy từ trong tủ.", "A refrigerator uses work to move heat from the cold inside to the warmer room, releasing more heat into the room than it takes from inside."⟩,
    sources := [ly 10] }
]

def lesson : Option Lesson := some {
  slug := "dong-co-nhiet-va-tu-lanh"
  description := ⟨"Vì sao không động cơ nhiệt nào đổi hết nhiệt thành công, giới hạn Các-nô là gì và vì sao mở cửa tủ lạnh không làm mát phòng.", "Why no heat engine turns all its heat into work, what the Carnot limit is, and why an open fridge does not cool a room."⟩
  lead := ⟨"Vì sao phía sau tủ lạnh luôn ấm lên khi nó chạy, và vì sao động cơ xe máy cũng phải nhả nhiệt ra không khí? Cả hai đều là chuyện nhiệt chỉ chảy theo một chiều và không phải nhiệt nào cũng biến thành việc.", "Why does the back of a fridge always get warm while it runs, and why must a motorbike engine also release heat into the air? Both come from one rule: heat flows one way, and not all heat can be turned into work."⟩
  concepts := ["dong-co-nhiet"]
  core := [
    ⟨"Động cơ nhiệt lấy nhiệt $Q_1$ từ nguồn nóng, sinh công $A$ và thải nhiệt $Q_2$ sang nguồn lạnh. Hiệu suất $\\eta = A/Q_1$ luôn nhỏ hơn $1$.", "A heat engine takes heat $Q_1$ from a hot source, makes work $A$, and dumps heat $Q_2$ into a cold source. Its efficiency $\\eta = A/Q_1$ is always below $1$."⟩,
    ⟨"Giới hạn Các-nô: $\\eta_{\\max} = 1 - T_2/T_1$, với $T$ tính bằng kelvin. Đây là trần lý thuyết cho mọi động cơ chạy giữa hai nhiệt độ đó.", "The Carnot limit is $\\eta_{\\max} = 1 - T_2/T_1$, with $T$ in kelvin. It is the theoretical ceiling for any engine running between those two temperatures."⟩,
    ⟨"Tủ lạnh và máy bơm nhiệt là động cơ chạy ngược: chúng dùng công để chuyển nhiệt từ chỗ lạnh sang chỗ nóng, nên nhiệt thải ra luôn lớn hơn nhiệt lấy từ trong ra.", "A refrigerator or heat pump is an engine run backwards: it uses work to move heat from cold to hot, so the heat it releases is always more than the heat it removes."⟩,
    ⟨"Phải đổi nhiệt độ sang kelvin trước khi tính. Dùng độ C có thể cho kết quả vô nghĩa: nguồn lạnh $0\\,^\\circ\\mathrm{C}$ sẽ cho hiệu suất $100\\%$, điều không thể có.", "Convert temperatures to kelvin before calculating. Using Celsius can give meaningless results: a cold source at $0\\,^\\circ\\mathrm{C}$ would give $100\\%$, which is impossible."⟩]
  sections := [
    { heading := ⟨"Vì sao không có động cơ nào đạt $100\\%$", "Why no engine reaches $100\\%$"⟩, paras := [
      ⟨"Hãy nghĩ tới ngọn lửa của một lò đốt làm nóng nồi hơi. Nhiệt từ lửa truyền sang nước, hơi nước đẩy piston và một phần nhiệt thành công. Phần còn lại buộc phải được thải sang nguồn lạnh.",
       "Think of a flame heating a boiler. Heat flows from the fire into water, the steam pushes a piston, and part of that heat becomes work. The rest must be dumped into a cold source."⟩,
      ⟨"Định luật thứ hai của nhiệt động lực học cho biết nhiệt không tự chảy từ lạnh sang nóng. Vì vậy luôn có một phần nhiệt phải đi tới nguồn lạnh.",
       "The second law of thermodynamics says heat does not flow from cold to hot by itself. So some heat always has to reach the cold side."⟩] },
    { heading := ⟨"Công thức giới hạn và ví dụ $T_1 = 600\\,\\mathrm{K}$", "The limit formula and an example at $T_1 = 600\\,\\mathrm{K}$"⟩, paras := [
      ⟨"Nếu động cơ làm việc giữa nguồn nóng ở nhiệt độ $T_1$ và nguồn lạnh ở $T_2$, hiệu suất cao nhất có thể là:", "If an engine works between a hot source at $T_1$ and a cold source at $T_2$, its highest possible efficiency is:"⟩,
      ⟨"$\\eta_{\\max} = 100\\left(1 - \\dfrac{T_2}{T_1}\\right)$", "$\\eta_{\\max} = 100\\left(1 - \\dfrac{T_2}{T_1}\\right)$"⟩,
      ⟨"Trong đó $T_1$ và $T_2$ là nhiệt độ tuyệt đối của nguồn nóng và nguồn lạnh ($\\mathrm{K}$), còn $\\eta_{\\max}$ là hiệu suất tối đa tính bằng phần trăm. Mô hình lấy nguồn lạnh ở $T_2 = 300\\,\\mathrm{K}$ (khoảng $27\\,^\\circ\\mathrm{C}$), động cơ lý tưởng thuận nghịch, không có ma sát. Khi đó $\\eta_{\\max} = 100(1 - 300/T_1)$.",
       "Here $T_1$ and $T_2$ are the absolute temperatures of the hot and cold sources ($\\mathrm{K}$), and $\\eta_{\\max}$ is the maximum efficiency in percent. The model takes the cold source at $T_2 = 300\\,\\mathrm{K}$ (about $27\\,^\\circ\\mathrm{C}$) and an ideal reversible engine with no friction, so $\\eta_{\\max} = 100(1 - 300/T_1)$."⟩,
      ⟨"Ví dụ: với $T_1 = 600\\,\\mathrm{K}$, $\\eta_{\\max} = 100(1 - 300/600) = 100 \\times 0.5 = 50\\%$. Muốn đạt $75\\%$ thì $T_1$ phải là $1\\,200\\,\\mathrm{K}$, vì $1 - 300/1200 = 0.75$.",
       "Example: with $T_1 = 600\\,\\mathrm{K}$, $\\eta_{\\max} = 100(1 - 300/600) = 100 \\times 0.5 = 50\\%$. To reach $75\\%$, $T_1$ would have to be $1\\,200\\,\\mathrm{K}$, since $1 - 300/1200 = 0.75$."⟩],
      table := some {
        caption := ⟨"Hiệu suất tối đa với nguồn lạnh $300\\,\\mathrm{K}$", "Maximum efficiency with the cold source at $300\\,\\mathrm{K}$"⟩,
        header := [⟨"Nguồn nóng $T_1$ ($\\mathrm{K}$)", "Hot source $T_1$ ($\\mathrm{K}$)"⟩, ⟨"$\\eta_{\\max}$ ($\\%$)", "$\\eta_{\\max}$ ($\\%$)"⟩],
        rows := [
          [⟨"$400$", "$400$"⟩, ⟨"$25$", "$25$"⟩],
          [⟨"$600$", "$600$"⟩, ⟨"$50$", "$50$"⟩],
          [⟨"$1\\,000$", "$1\\,000$"⟩, ⟨"$70$", "$70$"⟩],
          [⟨"$1\\,500$", "$1\\,500$"⟩, ⟨"$80$", "$80$"⟩]] } },
    { heading := ⟨"Tủ lạnh đẩy nhiệt ngược chiều", "A refrigerator pushes heat uphill"⟩, paras := [
      ⟨"Tủ lạnh lấy nhiệt từ trong tủ, nơi lạnh, và thải ra phòng, nơi nóng hơn. Nó làm được việc đó nhờ tiêu tốn điện, tức là công $A$. Theo định luật bảo toàn năng lượng, $Q_{\\mathrm{h}} = Q_{\\mathrm{c}} + A$, trong đó $Q_{\\mathrm{h}}$ là nhiệt thải ra phòng và $Q_{\\mathrm{c}}$ là nhiệt lấy từ trong tủ.",
       "A refrigerator takes heat from the cold inside and releases it into the warmer room, using electrical work $A$ to do so. Energy conservation gives $Q_{\\mathrm{h}} = Q_{\\mathrm{c}} + A$, where $Q_{\\mathrm{h}}$ is the heat released to the room and $Q_{\\mathrm{c}}$ the heat taken from inside."⟩,
      ⟨"Vì vậy mở cửa tủ lạnh không làm mát phòng: phía sau tủ thải ra nhiều nhiệt hơn lượng nó hút ở phía trước, phần dư đúng bằng điện đã tiêu thụ, nên phòng ấm lên dần. Máy bơm nhiệt dùng cùng nguyên lý để sưởi nhà, và có thể cho nhiều nhiệt hơn lượng điện nó tiêu thụ, vì nó chuyển nhiệt từ ngoài vào chứ không tạo nhiệt từ điện.",
       "So an open fridge does not cool the room: the back gives out more heat than the front takes in, by exactly the electrical energy used, so the room slowly warms. A heat pump uses the same principle to heat a house, and it can deliver more heat than the electricity it uses, because it moves heat in from outside rather than creating it from electricity."⟩] }
  ]
  confusions := [
    ⟨"Mở cửa tủ lạnh không làm mát phòng. Tủ lạnh thải ra phòng nhiều nhiệt hơn lượng lấy từ trong tủ, nên phòng ấm lên dần.", "Leaving a fridge door open does not cool the room. The fridge releases more heat into the room than it takes from inside, so the room slowly warms."⟩,
    ⟨"Không có động cơ nào đạt $100\\%$. Ngay động cơ rất tốt cũng bị giới hạn bởi định luật thứ hai; ma sát và việc truyền nhiệt vội vàng làm hiệu suất thực thấp hơn giới hạn Các-nô.", "No engine reaches $100\\%$. Even a very good engine is bound by the second law; friction and hurried heat flow keep real efficiency below the Carnot limit."⟩,
    ⟨"Công thức không dùng được với độ C. Ví dụ, nguồn lạnh $0\\,^\\circ\\mathrm{C}$ cho ra $100\\%$, một hiệu suất không thể có. Hãy đổi sang kelvin trước.", "The formula fails with Celsius. For example, a cold source at $0\\,^\\circ\\mathrm{C}$ would give $100\\%$, which is impossible. Always convert to kelvin first."⟩]
  selfCheck := [
    { q := ⟨"Một động cơ nhận $1\\,000\\,\\mathrm{J}$ nhiệt từ nguồn nóng và sinh ra $300\\,\\mathrm{J}$ công. Hiệu suất của nó là bao nhiêu phần trăm, và nó có vượt giới hạn Các-nô khi $T_1 = 600\\,\\mathrm{K}$, $T_2 = 300\\,\\mathrm{K}$ không?", "An engine takes in $1\\,000\\,\\mathrm{J}$ of heat from the hot source and produces $300\\,\\mathrm{J}$ of work. What is its efficiency in percent, and does it exceed the Carnot limit for $T_1 = 600\\,\\mathrm{K}$, $T_2 = 300\\,\\mathrm{K}$?"⟩,
      a := ⟨"$\\eta = 300/1000 = 30\\%$. Giới hạn Các-nô là $50\\%$, nên động cơ này không vượt giới hạn.", "$\\eta = 300/1000 = 30\\%$. The Carnot limit is $50\\%$, so this engine does not exceed it."⟩ },
    { q := ⟨"Nếu hiệu suất tối đa của một động cơ là $50\\%$ với nguồn lạnh $300\\,\\mathrm{K}$, nguồn nóng phải ở bao nhiêu kelvin?", "If the maximum efficiency of an engine is $50\\%$ with a cold source at $300\\,\\mathrm{K}$, what must the hot source temperature be in kelvin?"⟩,
      a := ⟨"Từ $0.5 = 1 - 300/T_1$ ta có $300/T_1 = 0.5$, nên $T_1 = 600\\,\\mathrm{K}$.", "From $0.5 = 1 - 300/T_1$ we get $300/T_1 = 0.5$, so $T_1 = 600\\,\\mathrm{K}$."⟩ },
    { q := ⟨"Tủ lạnh lấy $200\\,\\mathrm{J}$ nhiệt từ trong tủ và tiêu thụ $50\\,\\mathrm{J}$ điện năng. Nhiệt thải ra phòng là bao nhiêu?", "A fridge takes $200\\,\\mathrm{J}$ of heat from inside and uses $50\\,\\mathrm{J}$ of electrical work. How much heat does it release into the room?"⟩,
      a := ⟨"$Q_{\\mathrm{h}} = Q_{\\mathrm{c}} + A = 200 + 50 = 250\\,\\mathrm{J}$.", "$Q_{\\mathrm{h}} = Q_{\\mathrm{c}} + A = 200 + 50 = 250\\,\\mathrm{J}$."⟩ }]
  scene := {
    alt := ⟨"Hai khối nóng và lạnh 3D, dải cam là phần công có ích; đồ thị hiệu suất tối đa theo nhiệt độ nguồn nóng.", "Two 3D blocks for hot and cold sources, with an amber strip for useful work, beside a graph of maximum efficiency against hot temperature."⟩
    altLong := ⟨"Khối hồng là nguồn nóng, khối xanh là nguồn lạnh, giữa hai khối là một vòng tròn làm động cơ. Dòng nhiệt chia làm hai: phần cam đi ra làm công, phần xanh còn lại phải chuyển sang nguồn lạnh. Đồ thị bên cạnh vẽ hiệu suất tối đa theo T₁ từ 300 đến 1500 K.", "A pink block marks the hot source and a blue block the cold source, with a ring between them as the engine. Heat splits in two: the amber part leaves as work, the blue part must go to the cold source. A graph beside plots maximum efficiency against T₁ from 300 to 1500 K."⟩
    caption := ⟨"Kéo nhiệt độ nguồn nóng $T_1$ từ $300$ đến $1\\,500\\,\\mathrm{K}$ để thấy hiệu suất tối đa tăng. Tại $T_1 = 600\\,\\mathrm{K}$, $\\eta_{\\max} = 100(1 - 300/600) = 50\\%$. Công thức $\\eta_{\\max} = 100(1 - T_2/T_1)$ với $T_2 = 300\\,\\mathrm{K}$ là giới hạn lý tưởng; động cơ thật luôn thấp hơn, còn các khối chỉ là minh họa.", "Drag the hot-source temperature $T_1$ from $300$ to $1\\,500\\,\\mathrm{K}$ to see the maximum efficiency rise. At $T_1 = 600\\,\\mathrm{K}$, $\\eta_{\\max} = 100(1 - 300/600) = 50\\%$. The formula $\\eta_{\\max} = 100(1 - T_2/T_1)$ with $T_2 = 300\\,\\mathrm{K}$ is the ideal limit; real engines are always lower, and the blocks are illustrations."⟩
    labels := [⟨"first", ⟨"T₁ (K)", "T₁ (K)"⟩⟩, ⟨"result", ⟨"Hiệu suất tối đa (%)", "Maximum efficiency (%)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.DongCoNhietVaTuLanh
