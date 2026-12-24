import Knowledge.Basic
namespace Knowledge.Data.ChuyenDongNem
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "nem-doc-lap", concept := "chuyen-dong-nem",
    statement := ⟨"Chuyển động ném phân tích thành hai chuyển động độc lập: ngang thẳng đều, dọc rơi với gia tốc $g$.", "Projectile motion splits into two independent motions: uniform horizontal motion and vertical fall with acceleration $g$."⟩,
    sources := [ly 10] },
  { id := "nem-g", concept := "chuyen-dong-nem",
    statement := ⟨"Gia tốc rơi tự do gần mặt đất khoảng $9.8\\,\\mathrm{m/s^2}$.", "Free-fall acceleration near the ground is about $9.8\\,\\mathrm{m/s^2}$."⟩,
    quantity := some ⟨98, -1, "m/s²"⟩, sources := [ly 10] },
  { id := "nem-tam-xa", concept := "chuyen-dong-nem",
    statement := ⟨"Tầm xa khi bỏ qua sức cản và điểm rơi ngang điểm ném: $d = v^2\\sin 2\\theta/g$.", "Range when air drag is ignored and landing is at the launch height: $d = v^2\\sin 2\\theta/g$."⟩,
    sources := [ly 10] },
  { id := "nem-45", concept := "chuyen-dong-nem",
    statement := ⟨"Với $v = 10\\,\\mathrm{m/s}$, tầm xa lớn nhất ở $45^\\circ$ là khoảng $10.2\\,\\mathrm{m}$.", "With $v = 10\\,\\mathrm{m/s}$, the longest range at $45^\\circ$ is about $10.2\\,\\mathrm{m}$."⟩,
    quantity := some ⟨102, -1, "m"⟩, sources := [ly 10] }
]

def lesson : Option Lesson := some {
  slug := "chuyen-dong-nem"
  description := ⟨"Giải thích vì sao vật ném xiên bay theo đường cong, vì sao góc 45° cho tầm xa lớn nhất và vì sao vật ném ngang chạm đất cùng lúc với vật thả rơi.", "Explain why a thrown object follows a curve, why 45° gives the longest range and why a sideways throw lands together with a dropped object."⟩
  lead := ⟨"Ném đá ở góc nào thì đá bay xa nhất? Và vì sao một viên bi được ném ngang lại chạm đất cùng lúc với viên bi chỉ thả rơi từ cùng độ cao?", "At what angle should you throw a stone to make it land farthest? And why does a ball thrown sideways hit the ground at the same moment as one simply dropped from the same height?"⟩
  concepts := ["chuyen-dong-nem"]
  core := [
    ⟨"Chuyển động ném là tổng hợp của chuyển động ngang đều và chuyển động rơi tự do theo phương thẳng đứng. Hai phần này không ảnh hưởng nhau, nên có thể tính riêng từng phần.", "Projectile motion combines uniform horizontal motion with free fall in the vertical direction. The two parts do not affect each other, so each can be calculated alone."⟩,
    ⟨"Vật ném ngang và vật thả rơi từ cùng một độ cao chạm đất cùng lúc, vì theo phương thẳng đứng cả hai đều rơi với cùng gia tốc $g$.", "A sideways-thrown object and a dropped one from the same height land together, because both fall vertically with the same acceleration $g$."⟩,
    ⟨"Với tốc độ ném $v$ và góc ném $\\theta$, tầm xa khi bỏ qua sức cản là $d = v^2\\sin 2\\theta/g$. Góc $45^\\circ$ cho tầm xa lớn nhất vì $\\sin 90^\\circ = 1$.", "With launch speed $v$ and angle $\\theta$, the range without drag is $d = v^2\\sin 2\\theta/g$. The $45^\\circ$ angle gives the longest range because $\\sin 90^\\circ = 1$."⟩,
    ⟨"Hai góc phụ nhau, ví dụ $30^\\circ$ và $60^\\circ$, cho cùng tầm xa vì $\\sin 60^\\circ = \\sin 120^\\circ$.", "Complementary angles such as $30^\\circ$ and $60^\\circ$ give the same range, since $\\sin 60^\\circ = \\sin 120^\\circ$."⟩,
    ⟨"Ở điểm cao nhất, vận tốc vẫn khác không: thành phần thẳng đứng bằng $0$, còn thành phần ngang $v\\cos\\theta$ vẫn còn.", "At the top of the path the speed is not zero: the vertical part is $0$, but the horizontal part $v\\cos\\theta$ remains."⟩]
  sections := [
    { heading := ⟨"Hai chuyển động độc lập", "Two independent motions"⟩, paras := [
      ⟨"Khi bạn ném một hòn đá, nó vừa trôi ngang vừa rơi xuống. Hãy tách hai việc này ra. Theo phương ngang không có lực nào nếu bỏ qua sức cản, nên vận tốc ngang $v_x = v\\cos\\theta$ không đổi. Theo phương thẳng đứng chỉ có trọng lực, nên hòn đá rơi với gia tốc $g = 9.8\\,\\mathrm{m/s^2}$. Vì hai việc độc lập, thời gian bay chỉ do chuyển động thẳng đứng quyết định.",
       "When you throw a stone, it moves sideways while it falls. Split the two: horizontally no force acts if drag is ignored, so $v_x = v\\cos\\theta$ stays constant. Vertically only gravity acts, so the stone falls with $g = 9.8\\,\\mathrm{m/s^2}$. Because the two motions are independent, the flight time is set by the vertical motion alone."⟩,
      ⟨"Thả một viên bi từ độ cao $1.8\\,\\mathrm{m}$ và ném ngang chính viên bi đó, cả hai đều mất khoảng $t = \\sqrt{2h/g} = \\sqrt{2 \\times 1.8/9.8} \\approx 0.61\\,\\mathrm{s}$ để chạm đất. Nếu chưa nhớ định luật II Newton, xem lại [chuyển động, lực và ma sát](lesson:chuyen-dong-va-luc).",
       "Drop a ball from $1.8\\,\\mathrm{m}$ and throw the same ball sideways from that height, and both take about $t = \\sqrt{2h/g} = \\sqrt{2 \\times 1.8/9.8} \\approx 0.61\\,\\mathrm{s}$ to land. If Newton's second law is rusty, see [motion, force and friction](lesson:chuyen-dong-va-luc)."⟩] },
    { heading := ⟨"Công thức tầm xa và một ví dụ", "The range formula and an example"⟩, paras := [
      ⟨"Tầm xa là khoảng cách ngang từ chỗ ném đến chỗ chạm đất, khi điểm rơi ở cùng độ cao với điểm ném. Mô hình giả định không có sức cản không khí, mặt đất phẳng và $g$ không đổi:",
       "The range is the horizontal distance from launch to landing, when landing happens at the launch height. The model assumes no air drag, flat ground and constant $g$:"⟩,
      ⟨"$d = \\dfrac{v^2 \\sin 2\\theta}{g}$", "$d = \\dfrac{v^2 \\sin 2\\theta}{g}$"⟩,
      ⟨"Trong đó $d$ là tầm xa tính bằng $\\mathrm{m}$, $v$ là tốc độ ném ($\\mathrm{m/s}$), $\\theta$ là góc ném so với phương ngang và $g = 9.8\\,\\mathrm{m/s^2}$. Với $v = 10\\,\\mathrm{m/s}$ và $\\theta = 45^\\circ$: $d = 10^2 \\times \\sin 90^\\circ / 9.8 = 100/9.8 \\approx 10.2\\,\\mathrm{m}$.",
       "Here $d$ is the range in $\\mathrm{m}$, $v$ is launch speed ($\\mathrm{m/s}$), $\\theta$ is the launch angle above the horizontal and $g = 9.8\\,\\mathrm{m/s^2}$. With $v = 10\\,\\mathrm{m/s}$ and $\\theta = 45^\\circ$: $d = 10^2 \\times \\sin 90^\\circ / 9.8 = 100/9.8 \\approx 10.2\\,\\mathrm{m}$."⟩],
      table := some {
        caption := ⟨"Tầm xa khi $v = 10\\,\\mathrm{m/s}$ ở vài góc ném", "Range for $v = 10\\,\\mathrm{m/s}$ at some launch angles"⟩,
        header := [⟨"Góc θ (°)", "Angle θ (°)"⟩, ⟨"$\\sin 2\\theta$", "$\\sin 2\\theta$"⟩, ⟨"Tầm xa d (m)", "Range d (m)"⟩],
        rows := [
          [⟨"$30$", "$30$"⟩, ⟨"$0.866$", "$0.866$"⟩, ⟨"$8.84$", "$8.84$"⟩],
          [⟨"$45$", "$45$"⟩, ⟨"$1$", "$1$"⟩, ⟨"$10.20$", "$10.20$"⟩],
          [⟨"$60$", "$60$"⟩, ⟨"$0.866$", "$0.866$"⟩, ⟨"$8.84$", "$8.84$"⟩]] } },
    { heading := ⟨"Vì sao bóng thật bay ngắn hơn?", "Why real balls fly shorter"⟩, paras := [
      ⟨"Không khí cản chuyển động, nên bóng thật bay ngắn hơn công thức trên và góc tốt nhất thường nhỏ hơn $45^\\circ$. Công thức này là mô hình lí tưởng để thấy quy luật chung. Muốn tính đường bay thật, phải thêm lực cản vào phương trình.",
       "Air drag slows a real ball, so it flies shorter than the formula predicts and the best angle is often below $45^\\circ$. The formula is an ideal model that shows the general pattern. To predict a real path, drag must be added to the equations."⟩] }
  ]
  confusions := [
    ⟨"Vật ném ngang không rơi chậm hơn vật thả. Cả hai có cùng gia tốc $g$ theo phương thẳng đứng, nên chạm đất cùng lúc nếu xuất phát cùng độ cao.", "A sideways-thrown object does not fall more slowly than a dropped one. Both have the same vertical acceleration $g$, so they land together from the same height."⟩,
    ⟨"Ở điểm cao nhất, vận tốc không bằng $0$. Chỉ thành phần thẳng đứng bằng $0$, còn thành phần ngang vẫn giữ nguyên.", "At the top, the speed is not zero. Only the vertical part is zero; the horizontal part stays the same."⟩,
    ⟨"Sau khi rời tay, vật không cần lực đẩy để bay tới trước. Chỉ có trọng lực tác dụng (bỏ qua sức cản), nên vật bay theo quán tính.", "After leaving the hand, the object needs no push to keep moving forward. Only gravity acts (drag ignored), so the object keeps moving by inertia."⟩]
  selfCheck := [
    { q := ⟨"Một viên đá được ném với $v = 10\\,\\mathrm{m/s}$ ở góc $30^\\circ$, bỏ qua sức cản. Tầm xa là bao nhiêu?", "A stone is thrown at $v = 10\\,\\mathrm{m/s}$ and $30^\\circ$, ignoring drag. What is its range?"⟩,
      a := ⟨"$d = 10^2 \\sin 60^\\circ / 9.8 = 86.6/9.8 \\approx 8.84\\,\\mathrm{m}$.", "$d = 10^2 \\sin 60^\\circ / 9.8 = 86.6/9.8 \\approx 8.84\\,\\mathrm{m}$."⟩ },
    { q := ⟨"Một viên bi được ném ngang từ độ cao $1.8\\,\\mathrm{m}$. Mất bao lâu để chạm đất, nếu bỏ qua sức cản?", "A ball is thrown horizontally from $1.8\\,\\mathrm{m}$ high. How long until it lands, ignoring drag?"⟩,
      a := ⟨"Thời gian rơi là $t = \\sqrt{2h/g} = \\sqrt{2 \\times 1.8/9.8} \\approx 0.61\\,\\mathrm{s}$, giống hệt viên bi chỉ thả rơi từ cùng độ cao.", "The fall time is $t = \\sqrt{2h/g} = \\sqrt{2 \\times 1.8/9.8} \\approx 0.61\\,\\mathrm{s}$, exactly the same as a ball simply dropped from that height."⟩ },
    { q := ⟨"Một vật được ném với $v = 10\\,\\mathrm{m/s}$ và $\\theta = 45^\\circ$. Ở điểm cao nhất của quỹ đạo, vận tốc có bằng $0$ không?", "An object is launched at $v = 10\\,\\mathrm{m/s}$ and $\\theta = 45^\\circ$. At the highest point of its path, is the speed zero?"⟩,
      a := ⟨"Không. Vận tốc ngang vẫn là $v\\cos 45^\\circ = 10 \\times 0.707 \\approx 7.07\\,\\mathrm{m/s}$; chỉ thành phần thẳng đứng bằng $0$.", "No. The horizontal speed is still $v\\cos 45^\\circ = 10 \\times 0.707 \\approx 7.07\\,\\mathrm{m/s}$; only the vertical part is zero."⟩ }]
  scene := {
    alt := ⟨"Phần 3D: quả bóng cam bay theo đường cong, mũi tên hồng chỉ hướng ném, các hạt cách đều theo thời gian; kèm đồ thị tầm xa.", "3D view: an amber ball on a curved path, a pink arrow for the launch direction, beads at equal time steps, and a range graph."⟩
    altLong := ⟨"Quả bóng cam bay theo đường cong từ trái sang phải, mũi tên hồng chỉ hướng ném theo góc θ, các hạt xanh đánh dấu những khoảng thời gian bằng nhau. Đồ thị tầm xa theo θ cao nhất ở 45°.", "An amber ball follows a curve from left to right, a pink arrow shows the launch direction at angle θ, and blue beads mark equal time intervals. The range graph against θ peaks at 45°."⟩
    caption := ⟨"Kéo góc $\\theta$ từ $0^\\circ$ đến $90^\\circ$ để thấy tầm xa đổi. Tại $\\theta = 45^\\circ$, $d = 100/9.8 \\approx 10.2\\,\\mathrm{m}$, với $v = 10\\,\\mathrm{m/s}$ và $g = 9.8\\,\\mathrm{m/s^2}$. Công thức bỏ qua sức cản và coi điểm rơi ngang điểm ném. Quả bóng và các hạt là minh họa.", "Drag the angle $\\theta$ from $0^\\circ$ to $90^\\circ$ to see the range change. At $\\theta = 45^\\circ$, $d = 100/9.8 \\approx 10.2\\,\\mathrm{m}$, with $v = 10\\,\\mathrm{m/s}$ and $g = 9.8\\,\\mathrm{m/s^2}$. The formula ignores drag and assumes landing at launch height. The ball and beads are illustrations."⟩
    labels := [⟨"first", ⟨"θ (°)", "θ (°)"⟩⟩, ⟨"result", ⟨"d (m)", "d (m)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ChuyenDongNem
