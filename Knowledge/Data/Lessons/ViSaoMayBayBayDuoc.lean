import Knowledge.Basic
namespace Knowledge.Data.ViSaoMayBayBayDuoc
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "bay-cong-thuc", concept := "luc-nang",
    statement := ⟨"Lực nâng $L = \\frac{1}{2}\\rho v^2 S C$ tăng theo bình phương tốc độ: nhanh gấp đôi thì lực nâng gấp bốn.", "Lift $L = \\frac{1}{2}\\rho v^2 S C$ grows with the square of speed: twice as fast gives four times the lift."⟩,
    sources := [ly 10] },
  { id := "bay-70", concept := "luc-nang",
    statement := ⟨"Với $S = 120\\,\\mathrm{m^2}$, $C = 1.5$ và không khí mực nước biển, ở $70\\,\\mathrm{m/s}$ lực nâng khoảng $540\\,\\mathrm{kN}$.", "With $S = 120\\,\\mathrm{m^2}$, $C = 1.5$ and sea-level air, at $70\\,\\mathrm{m/s}$ the lift is about $540\\,\\mathrm{kN}$."⟩,
    quantity := some ⟨540, 3, "N"⟩, sources := [ly 10] },
  { id := "bay-lech-khi", concept := "luc-nang",
    statement := ⟨"Cánh làm lệch luồng khí đi xuống phía sau; theo định luật III Niu-tơn, không khí bị đẩy xuống thì đẩy cánh đi lên.", "The wing turns the airflow downward behind it; by Newton's third law, air pushed down pushes the wing up."⟩,
    sources := [ly 10] },
  { id := "bay-khong-cung-luc", concept := "luc-nang",
    statement := ⟨"Khí đi phía trên cánh tới mép sau sớm hơn khí đi phía dưới, chứ không gặp lại cùng lúc.", "Air over the top of the wing reaches the trailing edge earlier than air below it; the two streams do not meet again at the same time."⟩,
    sources := [{ subject := .ly, lop := 0, ext := some "Babinsky, H. (2003). How do wings work? Physics Education 38(6), 497-503." }] }
]

def lesson : Option Lesson := some {
  slug := "vi-sao-may-bay-bay-duoc"
  description := ⟨"Giải thích vì sao cánh bẻ không khí đi xuống, vì sao tốc độ quyết định lực nâng và vì sao máy bay cần đường băng dài.", "Explain how a wing turns air downward, why speed decides the lift and why aircraft need long runways to take off."⟩
  lead := ⟨"Một chiếc máy bay chở hàng trăm người, nặng hàng chục tấn, vì sao lại giữ được trên không trong khi viên gạch rơi thẳng xuống? Câu trả lời nằm ở không khí: cánh máy bay đẩy không khí đi xuống, và không khí đẩy lại cánh đi lên.", "How can an airliner carrying hundreds of people and weighing tens of tonnes stay in the air when a brick falls straight down? The answer is air: the wing pushes air downward, and the air pushes the wing back up."⟩
  concepts := ["luc-nang"]
  core := [
    ⟨"Cánh máy bay làm lệch luồng khí đi xuống phía sau. Theo định luật III Niu-tơn, không khí bị đẩy xuống thì đẩy cánh đi lên.", "The wing bends the airflow downward behind it. By Newton's third law, air pushed down pushes the wing up."⟩,
    ⟨"Lực nâng $L = \\frac{1}{2}\\rho v^2 S C$ tăng theo bình phương tốc độ $v$: nhanh gấp đôi thì lực nâng gấp bốn.", "Lift $L = \\frac{1}{2}\\rho v^2 S C$ grows with the square of the speed $v$: twice as fast gives four times the lift."⟩,
    ⟨"Với cánh $120\\,\\mathrm{m^2}$, hệ số nâng $1.5$ và không khí mực nước biển, máy bay ở $70\\,\\mathrm{m/s}$ có lực nâng khoảng $540\\,\\mathrm{kN}$, đủ đỡ khoảng $55$ tấn.", "With a $120\\,\\mathrm{m^2}$ wing, lift coefficient $1.5$ and sea-level air, an aircraft at $70\\,\\mathrm{m/s}$ has about $540\\,\\mathrm{kN}$ of lift, enough to hold up about $55$ tonnes."⟩,
    ⟨"Lực nâng phụ thuộc vào tốc độ, nên máy bay phải đạt đủ tốc độ mới cất cánh được; đó là lý do đường băng phải dài.", "Lift depends on speed, so an aircraft must reach enough speed before it can leave the ground; that is why runways are long."⟩]
  sections := [
    { heading := ⟨"Cánh đẩy không khí đi xuống", "The wing pushes air downward"⟩, paras := [
      ⟨"Hãy đưa tay ra cửa sổ xe đang chạy, nghiêng nhẹ lòng bàn tay sao cho mép trước hơi chếch lên: tay sẽ bị đẩy lên. Cánh máy bay làm việc theo cách đó, chỉ lớn hơn và mạnh hơn rất nhiều. Cả mặt trên lẫn mặt dưới cánh đều bẻ luồng khí đi xuống phía sau. Ở mặt trên, dòng khí bị uốn cong theo cánh nên áp suất ở đó thấp hơn ở mặt dưới. Chênh lệch áp suất và việc khí bị đẩy xuống là hai cách nhìn cùng một lực.",
       "Put your hand out of a moving car's window and tilt the palm slightly, leading edge up: the hand is pushed upward. A wing works the same way, only far larger. Both the upper and lower surfaces turn the air downward behind the wing. Over the top the flow curves along the wing, so the pressure there is lower than underneath. The pressure difference and the downward push on the air are two views of the same force."⟩,
      ⟨"Không khí bị bẻ xuống thì đẩy ngược lại cánh đi lên. Lực đó gọi là lực nâng: phần lực của không khí tác dụng lên cánh theo phương vuông góc với luồng khí tới.",
       "Air bent downward pushes the wing upward. That push is lift: the part of the air's force on the wing that is perpendicular to the oncoming flow."⟩] },
    { heading := ⟨"Công thức lực nâng và ví dụ $70\\,\\mathrm{m/s}$", "The lift formula and an example at $70\\,\\mathrm{m/s}$"⟩, paras := [
      ⟨"Độ lớn lực nâng được ước lượng bằng:", "The size of the lift is estimated by:"⟩,
      ⟨"$L = \\frac{1}{2}\\rho v^2 S C$", "$L = \\frac{1}{2}\\rho v^2 S C$"⟩,
      ⟨"Trong đó $L$ là lực nâng ($\\mathrm{N}$), $\\rho$ là khối lượng riêng của không khí ($\\mathrm{kg/m^3}$), $v$ là tốc độ của máy bay so với không khí ($\\mathrm{m/s}$), $S$ là diện tích cánh ($\\mathrm{m^2}$) và $C$ là hệ số nâng, không có đơn vị, phụ thuộc vào hình dạng cánh và góc tấn. Mô hình giả định không khí đứng yên, $\\rho = 1.225\\,\\mathrm{kg/m^3}$ ở mực nước biển và $15\\,^\\circ\\mathrm{C}$, còn $S = 120\\,\\mathrm{m^2}$ và $C = 1.5$ là giá trị minh họa cho một máy bay chở khách nhỏ với cánh tà đã hạ.",
       "Here $L$ is lift ($\\mathrm{N}$), $\\rho$ is air density ($\\mathrm{kg/m^3}$), $v$ is the aircraft's speed relative to the air ($\\mathrm{m/s}$), $S$ is wing area ($\\mathrm{m^2}$), and $C$ is the dimensionless lift coefficient, which depends on wing shape and angle of attack. The model assumes still air, $\\rho = 1.225\\,\\mathrm{kg/m^3}$ at sea level and $15\\,^\\circ\\mathrm{C}$, and takes $S = 120\\,\\mathrm{m^2}$ and $C = 1.5$ as illustrative values for a small airliner with flaps out."⟩,
      ⟨"Ví dụ: với $v = 70\\,\\mathrm{m/s}$, $L = \\frac{1}{2} \\times 1.225 \\times 70^2 \\times 120 \\times 1.5 = 540\\,225\\,\\mathrm{N} \\approx 540\\,\\mathrm{kN}$. Chia cho $g = 9.8\\,\\mathrm{m/s^2}$ ta được $540\\,225/9.8 \\approx 55\\,125\\,\\mathrm{kg}$, tức lực nâng này đỡ được khoảng $55$ tấn.",
       "Example: with $v = 70\\,\\mathrm{m/s}$, $L = \\frac{1}{2} \\times 1.225 \\times 70^2 \\times 120 \\times 1.5 = 540\\,225\\,\\mathrm{N} \\approx 540\\,\\mathrm{kN}$. Dividing by $g = 9.8\\,\\mathrm{m/s^2}$ gives $540\\,225/9.8 \\approx 55\\,125\\,\\mathrm{kg}$, so this lift holds up about $55$ tonnes."⟩] },
    { heading := ⟨"Vì sao tốc độ quyết định và vì sao cần đường băng dài", "Why speed decides it, and why runways are long"⟩, paras := [
      ⟨"Vì $v$ nằm trong bình phương, lực nâng tăng rất nhanh khi máy bay tăng tốc. Với cùng một chiếc máy bay, nếu tốc độ tăng từ $70\\,\\mathrm{m/s}$ lên $140\\,\\mathrm{m/s}$ thì lực nâng gấp bốn, tức khoảng $2\\,161\\,\\mathrm{kN}$.",
       "Because $v$ is squared, lift rises quickly as the aircraft speeds up. With the same aircraft, doubling the speed from $70\\,\\mathrm{m/s}$ to $140\\,\\mathrm{m/s}$ quadruples the lift to about $2\\,161\\,\\mathrm{kN}$."⟩,
      ⟨"Máy bay phải đạt đủ tốc độ để lực nâng lớn hơn trọng lượng trước khi rời đất. Vì vậy nó cần đường băng dài để tăng tốc từ đứng yên tới tốc độ cất cánh.",
       "An aircraft must reach enough speed for lift to exceed its weight before it leaves the ground. So it needs a long runway to build that speed from rest."⟩] },
    { heading := ⟨"Góc tấn và thất tốc", "Angle of attack and stall"⟩, paras := [
      ⟨"Góc giữa cánh và luồng khí gọi là góc tấn. Hệ số nâng $C$ không tăng mãi theo góc tấn: khi góc quá lớn, luồng khí không còn bám theo mặt trên cánh và lực nâng giảm mạnh. Đó là thất tốc.",
       "The angle between the wing and the airflow is the angle of attack. The lift coefficient $C$ does not keep rising with it: when the angle is too large, the air stops following the upper surface and lift drops sharply. This is a stall."⟩,
      ⟨"Máy bay nhào lộn vẫn bay ngửa được nhờ đổi góc tấn: khi đó cánh vẫn tạo lực nâng hướng lên, dù máy bay đã lật.",
       "Aerobatic aircraft can fly inverted by changing the angle of attack, so that the wing still makes lift upward even though the aircraft is upside down."⟩] }
  ]
  confusions := [
    ⟨"Khí phía trên cánh không phải đi nhanh để kịp gặp khí phía dưới: hai luồng khí không gặp lại cùng lúc ở mép sau.", "Air above the wing does not speed up to meet the air below: the two streams do not rejoin at the trailing edge at the same time."⟩,
    ⟨"Máy bay không bay vì nhẹ hơn không khí. Một máy bay chở khách nặng hàng chục tấn; nó bay được vì cánh tạo đủ lực nâng nhờ tốc độ và hình dạng cánh.", "An aeroplane does not fly because it is lighter than air. A passenger jet weighs tens of tonnes; it flies because its wings make enough lift at speed."⟩,
    ⟨"Tắt động cơ không có nghĩa là rơi thẳng xuống. Cánh vẫn tạo lực nâng khi máy bay còn tốc độ, nên nó lướt xuống theo đường chéo và có thể tìm chỗ hạ cánh.", "Shutting off the engines does not mean dropping straight down. The wings still make lift while the aircraft has speed, so it glides on a slanting path and can seek a landing site."⟩]
  selfCheck := [
    { q := ⟨"Cùng một chiếc máy bay, nếu tốc độ tăng từ $70\\,\\mathrm{m/s}$ lên $105\\,\\mathrm{m/s}$ thì lực nâng tăng gấp mấy lần?", "For the same aircraft, if the speed rises from $70\\,\\mathrm{m/s}$ to $105\\,\\mathrm{m/s}$, how many times does the lift increase?"⟩,
      a := ⟨"Lực nâng tỉ lệ với $v^2$, nên tăng gấp $(105/70)^2 = 2.25$ lần, tức khoảng $1\\,216\\,\\mathrm{kN}$.", "Lift scales with $v^2$, so it increases by $(105/70)^2 = 2.25$ times, to about $1\\,216\\,\\mathrm{kN}$."⟩ },
    { q := ⟨"Một máy bay có lực nâng $540\\,\\mathrm{kN}$ ở $70\\,\\mathrm{m/s}$. Nếu muốn lực nâng gấp đôi, với các yếu tố khác giữ nguyên, tốc độ phải là bao nhiêu?", "An aircraft has $540\\,\\mathrm{kN}$ of lift at $70\\,\\mathrm{m/s}$. To double the lift with everything else fixed, what speed is needed?"⟩,
      a := ⟨"Cần lực nâng khoảng $1\\,080\\,\\mathrm{kN}$, nên $v = 70\\sqrt{2} \\approx 99\\,\\mathrm{m/s}$, vì $v$ tỉ lệ với căn bậc hai của lực nâng.", "The lift must be about $1\\,080\\,\\mathrm{kN}$, so $v = 70\\sqrt{2} \\approx 99\\,\\mathrm{m/s}$, because $v$ is proportional to the square root of the lift."⟩ },
    { q := ⟨"Vì sao một máy bay đang đứng yên trên đường băng không cất cánh được, dù động cơ đang chạy?", "Why can an aircraft standing still on the runway not take off, even with its engines running?"⟩,
      a := ⟨"Khi đứng yên, $v = 0$ nên lực nâng bằng $0$, không đủ thắng trọng lượng. Máy bay phải tăng tốc để lực nâng lớn hơn trọng lượng.", "At rest, $v = 0$, so the lift is $0$ and cannot overcome the weight. The aircraft must speed up until the lift exceeds its weight."⟩ }]
  scene := {
    alt := ⟨"Mặt cắt cánh 3D với các luồng khí xanh bị bẻ xuống, mũi tên cam là lực nâng, và đồ thị lực nâng theo tốc độ.", "A 3D wing section with cyan airflow bent downward, an amber lift arrow, and a graph of lift against speed."⟩
    altLong := ⟨"Mặt cắt cánh màu trắng nghiêng một góc nhỏ trong dòng khí. Các đường xanh lam cong xuống phía sau cánh, nên không khí bị đẩy xuống. Mũi tên cam là lực nâng, mũi tên hồng là khí bị đẩy xuống; cả hai dài thêm khi tốc độ tăng, cạnh đồ thị L theo v từ 0 đến 100 m/s.", "A white wing section tilted slightly in the airflow. Cyan lines bend downward behind it, so air is pushed down. The amber arrow is lift and the pink arrow shows air pushed down; both grow with speed, beside a graph of L against v from 0 to 100 m/s."⟩
    caption := ⟨"Kéo tốc độ $v$ từ $0$ đến $100\\,\\mathrm{m/s}$ để thấy lực nâng tăng theo $v^2$. Tại $v = 70\\,\\mathrm{m/s}$, $L = \\frac{1}{2} \\times 1.225 \\times 70^2 \\times 120 \\times 1.5 = 540.225\\,\\mathrm{kN}$. Mô hình giữ $S = 120\\,\\mathrm{m^2}$, $C = 1.5$ và không khí đứng yên; luồng khí và cánh chỉ là minh họa.", "Drag the speed $v$ from $0$ to $100\\,\\mathrm{m/s}$ to see lift grow with $v^2$. At $v = 70\\,\\mathrm{m/s}$, $L = \\frac{1}{2} \\times 1.225 \\times 70^2 \\times 120 \\times 1.5 = 540.225\\,\\mathrm{kN}$. The model keeps $S = 120\\,\\mathrm{m^2}$, $C = 1.5$ and still air; the airflow and wing are illustrations."⟩
    labels := [⟨"first", ⟨"v (m/s)", "v (m/s)"⟩⟩, ⟨"result", ⟨"L (kN)", "L (kN)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ViSaoMayBayBayDuoc
