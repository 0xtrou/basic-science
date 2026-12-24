import Knowledge.Basic
namespace Knowledge.Data.ChuyenDongTronVaVeTinh
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "vt-huong-tam", concept := "ve-tinh",
    statement := ⟨"Chuyển động tròn đều có gia tốc hướng về tâm $a = v^2/r$, với $v$ là tốc độ và $r$ là bán kính quỹ đạo.", "Uniform circular motion has a centripetal acceleration towards the centre, $a = v^2/r$, where $v$ is the speed and $r$ the orbit radius."⟩,
    sources := [ly 10] },
  { id := "vt-hap-dan", concept := "ve-tinh",
    statement := ⟨"Lực hấp dẫn giảm theo bình phương khoảng cách tới tâm Trái Đất: $F = GMm/r^2$.", "Gravity weakens with the square of the distance from Earth's centre: $F = GMm/r^2$."⟩,
    sources := [ly 10] },
  { id := "vt-400", concept := "ve-tinh",
    statement := ⟨"Ở độ cao $400\\,\\mathrm{km}$, vận tốc quỹ đạo khoảng $7.67\\,\\mathrm{km/s}$.", "At an altitude of $400\\,\\mathrm{km}$ the orbital speed is about $7.67\\,\\mathrm{km/s}$."⟩,
    quantity := some ⟨767, -2, "km/s"⟩, sources := [ly 10] },
  { id := "vt-dia-tinh", concept := "ve-tinh",
    statement := ⟨"Vệ tinh địa tĩnh ở độ cao khoảng $35\\,786\\,\\mathrm{km}$, quay một vòng đúng bằng một ngày sao.", "A geostationary satellite sits about $35\\,786\\,\\mathrm{km}$ up and completes one orbit in exactly one sidereal day."⟩,
    quantity := some ⟨35786, 0, "km"⟩, sources := [ly 10] }
]

def lesson : Option Lesson := some {
  slug := "chuyen-dong-tron-va-ve-tinh"
  description := ⟨"Giải thích vì sao vệ tinh không rơi xuống đất, công thức vận tốc quỹ đạo theo độ cao và vì sao phi hành gia lơ lửng.", "Explain why a satellite never lands, the orbital speed at each height, and why astronauts seem weightless."⟩
  lead := ⟨"Vì sao trạm vũ trụ bay trên đầu bạn mà không rơi, trong khi quả bóng ném lên thì rơi ngay? Câu trả lời là vệ tinh đang rơi liên tục, chỉ là nó chuyển động ngang đủ nhanh để mặt đất cong đi dưới chân nó.", "Why does a space station overhead never fall, while a ball you throw always does? The satellite is falling all the time; it simply moves sideways fast enough that the ground curves away beneath it."⟩
  concepts := ["ve-tinh"]
  core := [
    ⟨"Vệ tinh đang rơi tự do. Không có lực nào đẩy nó lên; trọng lực luôn kéo nó về tâm Trái Đất, và nó rơi mãi mà không chạm đất.", "A satellite is in free fall. Nothing pushes it up; gravity pulls it toward Earth's centre all the time, and it never lands."⟩,
    ⟨"Muốn đi vòng tròn ở độ cao $h$, vận tốc phải đúng $v = \\sqrt{GM/(R + h)}$. Chậm hơn thì nó rơi sâu vào trong, nhanh hơn một chút thì quỹ đạo thành hình elip, vươn ra xa rồi quay lại.", "To circle at height $h$, the speed must be exactly $v = \\sqrt{GM/(R + h)}$. Slower, and it sinks inward; a little faster, and the orbit becomes an ellipse that swings out and comes back."⟩,
    ⟨"Càng cao thì vận tốc càng nhỏ: ở $400\\,\\mathrm{km}$ vệ tinh đi khoảng $7.67\\,\\mathrm{km/s}$, còn ở độ cao địa tĩnh chỉ cần khoảng $3.07\\,\\mathrm{km/s}$.", "Higher means slower: at $400\\,\\mathrm{km}$ a satellite moves at about $7.67\\,\\mathrm{km/s}$, while at geostationary height it needs only about $3.07\\,\\mathrm{km/s}$."⟩,
    ⟨"Lực hấp dẫn đóng vai trò lực hướng tâm. Không cần thêm lực nào đẩy ra ngoài để giải thích vệ tinh hay chiếc xe đang rẽ.", "Gravity itself acts as the centripetal force. No extra force pushing outward is needed to explain a satellite or a car turning a corner."⟩]
  sections := [
    { heading := ⟨"Vệ tinh đang rơi, không phải lơ lửng", "A satellite is falling, not hovering"⟩, paras := [
      ⟨"Hãy tưởng tượng một khẩu pháo đặt trên đỉnh núi rất cao, bắn viên đạn đi ngang. Bắn càng nhanh thì đạn rơi càng xa trước khi chạm đất. Nếu bắn đủ nhanh, mặt đất cong đi bên dưới với đúng tốc độ đạn rơi, và viên đạn sẽ rơi mãi quanh Trái Đất. Vệ tinh chính là viên đạn như vậy.",
       "Picture a cannon on a very high mountain firing sideways. The faster it fires, the farther the shell travels before landing. If it is fast enough, the ground curves away below at the same rate the shell falls, and the shell keeps falling around the Earth. A satellite is that shell."⟩,
      ⟨"Ở đây lực hấp dẫn là lực đáng kể duy nhất và luôn hướng về tâm, nên nó đóng vai trò lực hướng tâm. Gia tốc hướng tâm là $a = v^2/r$, với $r = R + h$ là khoảng cách từ vệ tinh tới tâm Trái Đất.",
       "Here gravity is the only significant force, and it always points to Earth's centre, so it acts as the centripetal force. The centripetal acceleration is $a = v^2/r$, where $r = R + h$ is the distance from the satellite to the centre."⟩] },
    { heading := ⟨"Công thức vận tốc và ví dụ $400\\,\\mathrm{km}$", "The speed formula and an example at $400\\,\\mathrm{km}$"⟩, paras := [
      ⟨"Khi lực hấp dẫn đóng vai trò lực hướng tâm, ta có $GMm/r^2 = mv^2/r$. Khối lượng vệ tinh $m$ triệt tiêu, nên vận tốc quỹ đạo không phụ thuộc vào khối lượng vệ tinh:",
       "When gravity supplies the centripetal force, $GMm/r^2 = mv^2/r$. The satellite's mass $m$ cancels, so the orbital speed does not depend on the satellite's mass:"⟩,
      ⟨"$v = \\sqrt{\\dfrac{GM}{R + h}}$", "$v = \\sqrt{\\dfrac{GM}{R + h}}$"⟩,
      ⟨"Trong đó $v$ là vận tốc quỹ đạo ($\\mathrm{km/s}$), $h$ là độ cao trên mặt đất ($\\mathrm{km}$), $R = 6371\\,\\mathrm{km}$ là bán kính Trái Đất và $GM = 398\\,600\\,\\mathrm{km^3/s^2}$ là tích của hằng số hấp dẫn với khối lượng Trái Đất. Mô hình giả định quỹ đạo tròn, không có lực cản của không khí, và bỏ qua sức hút của Mặt Trăng và Mặt Trời.",
       "Here $v$ is the orbital speed ($\\mathrm{km/s}$), $h$ is the height above the ground ($\\mathrm{km}$), $R = 6371\\,\\mathrm{km}$ is Earth's radius, and $GM = 398\\,600\\,\\mathrm{km^3/s^2}$ is the product of the gravitational constant and Earth's mass. The model assumes a circular orbit, no air drag, and ignores the Moon and the Sun."⟩,
      ⟨"Ví dụ: với $h = 400\\,\\mathrm{km}$, $R + h = 6771\\,\\mathrm{km}$ nên $v = \\sqrt{398\\,600/6771} \\approx 7.6726\\,\\mathrm{km/s}$. Một vòng quanh Trái Đất dài $2\\pi \\times 6771 \\approx 42\\,543\\,\\mathrm{km}$, nên mất $42\\,543/7.6726 \\approx 5545\\,\\mathrm{s}$, tức khoảng $92$ phút.",
       "Example: at $h = 400\\,\\mathrm{km}$, $R + h = 6771\\,\\mathrm{km}$, so $v = \\sqrt{398\\,600/6771} \\approx 7.6726\\,\\mathrm{km/s}$. One lap is $2\\pi \\times 6771 \\approx 42\\,543\\,\\mathrm{km}$ long, so it takes $42\\,543/7.6726 \\approx 5545\\,\\mathrm{s}$, about $92$ minutes."⟩] },
    { heading := ⟨"Cao hơn thì chậm hơn", "Higher orbits are slower"⟩, paras := [
      ⟨"Vì $v$ giảm khi $R + h$ tăng, vệ tinh càng xa tâm thì đi càng chậm. Bảng dưới so sánh vài độ cao; chu kì là thời gian đi hết một vòng.",
       "Because $v$ falls as $R + h$ grows, a satellite farther from the centre moves more slowly. The table compares a few heights; the period is the time for one full lap."⟩],
      table := some {
        caption := ⟨"Vận tốc và chu kì ở vài độ cao", "Speed and period at a few heights"⟩,
        header := [⟨"Độ cao $h$ ($\\mathrm{km}$)", "Height $h$ ($\\mathrm{km}$)"⟩, ⟨"Vận tốc $v$ ($\\mathrm{km/s}$)", "Speed $v$ ($\\mathrm{km/s}$)"⟩, ⟨"Chu kì $T$", "Period $T$"⟩],
        rows := [
          [⟨"$200$", "$200$"⟩, ⟨"$7.79$", "$7.79$"⟩, ⟨"khoảng $88$ phút", "about $88\\,\\mathrm{min}$"⟩],
          [⟨"$400$", "$400$"⟩, ⟨"$7.67$", "$7.67$"⟩, ⟨"khoảng $92$ phút", "about $92\\,\\mathrm{min}$"⟩],
          [⟨"$35\\,786$", "$35\\,786$"⟩, ⟨"$3.07$", "$3.07$"⟩, ⟨"khoảng $23.9\\,\\mathrm{h}$, một ngày sao", "about $23.9\\,\\mathrm{h}$, one sidereal day"⟩]] } },
    { heading := ⟨"Không cần lực đẩy ra ngoài", "No outward push is needed"⟩, paras := [
      ⟨"Khi ô tô rẽ, người trong xe nghiêng sang phía ngoài khúc cua. Đó là quán tính: cơ thể muốn đi thẳng, còn lực ma sát giữa lốp và mặt đường hướng vào tâm vòng rẽ giữ xe đi cong. Không có lực thứ hai đẩy ra ngoài. Vệ tinh cũng vậy: chỉ cần một lực hướng vào tâm là đủ để giữ nó trên quỹ đạo.",
       "When a car turns, its passengers lean toward the outside of the bend. That is inertia: the body wants to go straight, while friction between the tyres and the road points into the bend and keeps the car curving. No second force pushes outward. A satellite works the same way: one force toward the centre is enough to keep it on its path."⟩,
      ⟨"Trong trạm vũ trụ, phi hành gia lơ lửng vì họ và trạm cùng rơi theo một quỹ đạo, nên không có gì ép họ xuống sàn. Trọng lực vẫn còn: ở $400\\,\\mathrm{km}$ nó bằng khoảng $89\\%$ trên mặt đất.",
       "Inside the station, astronauts float because they and the station fall along the same path, so nothing presses them to the floor. Gravity is still there: at $400\\,\\mathrm{km}$ it is about $89\\%$ of its value on the ground."⟩] }
  ]
  confusions := [
    ⟨"Phi hành gia lơ lửng không phải vì hết trọng lực. Ở $400\\,\\mathrm{km}$ trọng lực vẫn còn khoảng $89\\%$ so với mặt đất; họ lơ lửng vì cùng rơi với trạm.", "Astronauts do not float because gravity has gone. At $400\\,\\mathrm{km}$ gravity is still about $89\\%$ of its ground value; they float because they fall together with the station."⟩,
    ⟨"Vệ tinh không cần động cơ chạy liên tục để giữ quỹ đạo tròn. Ở độ cao thấp, lực cản của khí quyển còn rất nhỏ nhưng đủ làm quỹ đạo giảm dần, nên trạm vũ trụ phải được đẩy lên định kỳ.", "A satellite does not need an engine running all the time to keep its circle. At low height, air drag is very small but enough to shrink the orbit slowly, so stations are boosted from time to time."⟩,
    ⟨"Vệ tinh càng cao không có nghĩa là bay càng nhanh. Vận tốc tỉ lệ nghịch với căn bậc hai của bán kính quỹ đạo, nên quỹ đạo càng xa thì vận tốc càng nhỏ.", "A higher satellite does not fly faster. Speed is inversely proportional to the square root of the orbit radius, so a wider orbit needs a smaller speed."⟩]
  selfCheck := [
    { q := ⟨"Một vệ tinh bay ở độ cao $800\\,\\mathrm{km}$. Hãy tính vận tốc quỹ đạo gần đúng theo $v = \\sqrt{GM/(R + h)}$.", "A satellite flies at $800\\,\\mathrm{km}$. Estimate its orbital speed using $v = \\sqrt{GM/(R + h)}$."⟩,
      a := ⟨"Ta có $R + h = 6371 + 800 = 7171\\,\\mathrm{km}$, nên $v = \\sqrt{398\\,600/7171} \\approx 7.46\\,\\mathrm{km/s}$, chậm hơn một chút so với ở $400\\,\\mathrm{km}$.", "We have $R + h = 6371 + 800 = 7171\\,\\mathrm{km}$, so $v = \\sqrt{398\\,600/7171} \\approx 7.46\\,\\mathrm{km/s}$, a little slower than at $400\\,\\mathrm{km}$."⟩ },
    { q := ⟨"Vì sao phi hành gia trong trạm vũ trụ lơ lửng, trong khi ở độ cao $400\\,\\mathrm{km}$ trọng lực vẫn còn khoảng $89\\%$ mặt đất?", "Why do astronauts inside a space station float, when gravity at $400\\,\\mathrm{km}$ is still about $89\\%$ of the ground value?"⟩,
      a := ⟨"Vì họ và trạm cùng rơi tự do theo một quỹ đạo, nên không có gì ép họ xuống sàn. Trọng lực vẫn giữ họ trên quỹ đạo; nó không biến mất.", "Because they and the station are in free fall along the same orbit, nothing presses them to the floor. Gravity still holds them on the orbit; it has not disappeared."⟩ },
    { q := ⟨"Vệ tinh ở $35\\,786\\,\\mathrm{km}$ bay chậm hơn vệ tinh ở $400\\,\\mathrm{km}$ khoảng bao nhiêu lần?", "About how many times slower is a satellite at $35\\,786\\,\\mathrm{km}$ than one at $400\\,\\mathrm{km}$?"⟩,
      a := ⟨"Tỉ số là $7.6726/3.0749 \\approx 2.5$. Vệ tinh cao hơn chậm hơn khoảng $2.5$ lần.", "The ratio is $7.6726/3.0749 \\approx 2.5$. The higher satellite is about $2.5$ times slower."⟩ }]
  scene := {
    alt := ⟨"Trái Đất 3D với vòng quỹ đạo trắng, mũi tên hồng chỉ vận tốc, mũi tên cam chỉ lực hấp dẫn; đồ thị v theo h bên cạnh.", "A 3D Earth with a white orbit ring, a pink arrow for velocity and an amber arrow for gravity, beside a graph of v against h."⟩
    altLong := ⟨"Quả cầu xanh là Trái Đất, vòng trắng là quỹ đạo, quả cầu trắng là vệ tinh. Mũi tên hồng hướng theo tiếp tuyến và dài thêm khi vận tốc tăng; mũi tên cam chỉ về tâm và ngắn dần khi vệ tinh bay cao hơn. Đồ thị bên cạnh vẽ v theo h từ 200 đến 36 000 km.", "A blue Earth with a white circular orbit and a white satellite marker. The pink velocity arrow points along the tangent and grows with speed; the amber gravity arrow points to the centre and shortens as the satellite rises. A graph beside shows v against h from 200 to 36 000 km."⟩
    caption := ⟨"Kéo độ cao $h$ từ $200$ đến $36\\,000\\,\\mathrm{km}$ để thấy vận tốc giảm. Tại $h = 400\\,\\mathrm{km}$, $v = \\sqrt{398\\,600/6771} \\approx 7.6726\\,\\mathrm{km/s}$. Mô hình bỏ qua lực cản của không khí và sức hút của Mặt Trăng; độ dài mũi tên chỉ minh họa.", "Drag the height $h$ from $200$ to $36\\,000\\,\\mathrm{km}$ to see the speed fall. At $h = 400\\,\\mathrm{km}$, $v = \\sqrt{398\\,600/6771} \\approx 7.6726\\,\\mathrm{km/s}$. The model ignores air drag and the Moon; the arrow lengths only illustrate."⟩
    labels := [⟨"first", ⟨"h (km)", "h (km)"⟩⟩, ⟨"result", ⟨"v (km/s)", "v (km/s)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ChuyenDongTronVaVeTinh
