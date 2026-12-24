import Knowledge.Basic
namespace Knowledge.Data.CoXuongVaVanDong
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "cx-206", concept := "co-xuong",
    statement := ⟨"Bộ xương người lớn có khoảng $206$ xương.", "An adult skeleton has about $206$ bones."⟩,
    quantity := some ⟨206, 0, ""⟩, sources := [sinh 8] },
  { id := "cx-truot", concept := "co-xuong",
    statement := ⟨"Cơ co khi các sợi actin trượt vào giữa các sợi miôzin, dùng ATP và ion $\\mathrm{Ca^{2+}}$.", "A muscle contracts when actin filaments slide between myosin filaments, using ATP and $\\mathrm{Ca^{2+}}$ ions."⟩,
    sources := [sinh 11] },
  { id := "cx-cap-doi", concept := "co-xuong",
    statement := ⟨"Cơ chỉ kéo, không đẩy, nên hoạt động theo cặp đối kháng như cơ hai đầu và cơ ba đầu.", "Muscles only pull, not push, so they work in opposing pairs such as the biceps and triceps."⟩,
    sources := [sinh 8] },
  { id := "cx-vi-du", concept := "co-xuong",
    statement := ⟨"Giữ vật $5\\,\\mathrm{kg}$ với tay đòn $35\\,\\mathrm{cm}$ và $4\\,\\mathrm{cm}$ cần lực cơ khoảng $429\\,\\mathrm{N}$.", "Holding a $5\\,\\mathrm{kg}$ weight with a $35\\,\\mathrm{cm}$ load arm and a $4\\,\\mathrm{cm}$ tendon arm needs a muscle force of about $429\\,\\mathrm{N}$."⟩,
    quantity := some ⟨429, 0, "N"⟩, sources := [sinh 8] },
  { id := "cx-lactic", concept := "co-xuong",
    statement := ⟨"Lactat tăng trong lúc tập, nhưng mức lactat không tương ứng với đau cơ đến sau đó.", "Lactate rises during exercise, but its level does not match the muscle soreness that comes on later."⟩,
    sources := [ext "Schwane, J. A., Watrous, B. G., Johnson, S. R. and Armstrong, R. B. (1983). Is lactic acid related to delayed-onset muscle soreness? The Physician and Sportsmedicine 11(3), 124-131."] }
]

def lesson : Option Lesson := some {
  slug := "co-xuong-va-van-dong"
  description := ⟨"Vì sao cơ chỉ kéo chứ không đẩy, vì sao vật nhỏ cần lực cơ lớn và vì sao đau cơ hôm sau không do axit lactic.", "Why muscles only pull, why a small load needs a large muscle force, and why next-day soreness is not caused by lactic acid."⟩
  lead := ⟨"Cầm một vật $5\\,\\mathrm{kg}$ ở bàn tay, cẳng tay nằm ngang, bắp tay phải kéo lực lớn hơn trọng lượng vật hơn tám lần. Vì sao cơ thể được thiết kế như vậy, và đổi lại được gì?", "Hold a $5\\,\\mathrm{kg}$ weight in the hand with the forearm level, and the biceps pulls more than eight times the weight of the load. Why is the body built that way, and what does it gain?"⟩
  concepts := ["co-xuong"]
  core := [
    ⟨"Bộ xương người lớn có khoảng $206$ xương. Xương là mô sống: nó dày lên khi chịu tải thường xuyên và mỏng đi khi ít vận động.", "An adult skeleton has about $206$ bones. Bone is living tissue: it thickens under regular load and thins with too little movement."⟩,
    ⟨"Cơ co khi các sợi actin trượt vào giữa các sợi miôzin, dùng năng lượng từ $\\mathrm{ATP}$ và ion $\\mathrm{Ca^{2+}}$. Cơ chỉ kéo chứ không đẩy, nên thường làm việc theo cặp đối kháng.", "A muscle contracts when actin filaments slide between myosin filaments, using energy from $\\mathrm{ATP}$ and $\\mathrm{Ca^{2+}}$ ions. Muscles only pull, so they usually work in opposing pairs."⟩,
    ⟨"Đòn bẩy đổi lực lấy tốc độ: bắp tay bám gần khuỷu nên cơ phải tạo lực lớn, còn bàn tay di chuyển xa hơn gân $8.75$ lần.", "The lever trades force for speed: the biceps attaches close to the elbow, so the muscle must produce a large force, while the hand moves $8.75$ times farther than the tendon."⟩,
    ⟨"Giữ vật $5\\,\\mathrm{kg}$ cần lực cơ khoảng $429\\,\\mathrm{N}$, lớn hơn trọng lượng vật nhiều lần.", "Holding a $5\\,\\mathrm{kg}$ load needs a muscle force of about $429\\,\\mathrm{N}$, many times the load's weight."⟩]
  sections := [
    { heading := ⟨"Đòn bẩy: đổi lực lấy tốc độ", "The lever: trading force for speed"⟩, paras := [
      ⟨"Cẳng tay là một đòn bẩy. Điểm tựa là khuỷu, cơ kéo tại gân bám cách khuỷu $d$, còn vật nặng nằm ở bàn tay, cách khuỷu $L$. Khi cẳng tay nằm ngang và đứng yên, mômen quanh khuỷu cân bằng:",
       "The forearm is a lever. The pivot is the elbow, the muscle pulls at the tendon attachment a distance $d$ from the elbow, and the weight sits in the hand a distance $L$ from the elbow. When the forearm is level and still, the moments about the elbow balance:"⟩,
      ⟨"$F \\cdot d = m\\,g \\cdot L \\quad\\Rightarrow\\quad F = \\dfrac{m\\,g\\,L}{d}$", "$F \\cdot d = m\\,g \\cdot L \\quad\\Rightarrow\\quad F = \\dfrac{m\\,g\\,L}{d}$"⟩,
      ⟨"Trong đó $F$ là lực cơ tính bằng $\\mathrm{N}$, $m$ là khối lượng vật tính bằng $\\mathrm{kg}$, $g = 9.8\\,\\mathrm{m/s^2}$ là gia tốc rơi tự do, $L = 35\\,\\mathrm{cm}$ là khoảng cách từ khuỷu đến vật và $d = 4\\,\\mathrm{cm}$ là khoảng cách từ khuỷu đến gân bám. Mô hình bỏ qua trọng lượng cẳng tay và coi lực cơ thẳng đứng.",
       "Here $F$ is the muscle force in $\\mathrm{N}$, $m$ is the load's mass in $\\mathrm{kg}$, $g = 9.8\\,\\mathrm{m/s^2}$ is gravitational acceleration, $L = 35\\,\\mathrm{cm}$ is the distance from elbow to load and $d = 4\\,\\mathrm{cm}$ is the distance from elbow to tendon. The model ignores the weight of the forearm and treats the muscle force as vertical."⟩,
      ⟨"Ví dụ: với $m = 5\\,\\mathrm{kg}$, $F = 5 \\times 9.8 \\times 35 / 4 = 428.75\\,\\mathrm{N}$, khoảng $429\\,\\mathrm{N}$. Tỉ số $F/(mg) = 35/4 = 8.75$ cho thấy cơ phải tạo lực gấp $8.75$ lần trọng lượng vật.",
       "Example: with $m = 5\\,\\mathrm{kg}$, $F = 5 \\times 9.8 \\times 35 / 4 = 428.75\\,\\mathrm{N}$, about $429\\,\\mathrm{N}$. The ratio $F/(mg) = 35/4 = 8.75$ shows the muscle must produce $8.75$ times the weight of the load."⟩,
      ⟨"Đổi lại, bàn tay di chuyển nhanh và xa hơn gân $8.75$ lần. Đó là lý do tay người linh hoạt và nhanh, nhưng cơ phải làm việc rất nặng.",
       "In return, the hand moves $8.75$ times farther and faster than the tendon. That is why the human hand is quick and agile, but the muscle works very hard."⟩] },
    { heading := ⟨"Cơ chỉ kéo, nên làm việc theo cặp", "Muscles only pull, so they work in pairs"⟩, paras := [
      ⟨"Sợi cơ chỉ co và kéo, không tự đẩy ra. Để duỗi tay, cơ ba đầu co khi cơ hai đầu thả lỏng, và ngược lại. Vì vậy các cơ thường đi thành cặp đối kháng quanh khớp.",
       "A muscle fibre can only contract and pull, not push outward. To straighten the arm, the triceps contracts while the biceps relaxes, and the reverse bends it. So muscles usually come in opposing pairs around a joint."⟩,
      ⟨"Đầu xương ở khớp được bọc sụn, làm giảm ma sát và phân tán lực khi khớp chịu tải. Cơ, gân, xương và sụn cùng làm việc để vận động trơn tru.",
       "The bone ends in a joint are capped with cartilage, which reduces friction and spreads the load across the joint. Muscle, tendon, bone and cartilage work together for smooth movement."⟩] },
    { heading := ⟨"Đau cơ hôm sau và xương thích ứng", "Next-day soreness and bones that adapt"⟩, paras := [
      ⟨"Sau một buổi tập mà cơ thể chưa quen, cơn đau cơ xuất hiện chậm vài giờ đến một ngày và thường liên quan đến các vi tổn thương ở sợi cơ và phản ứng viêm. Nghiên cứu năm $1983$ không tìm thấy mối liên hệ rõ giữa lactat và kiểu đau này.",
       "Soreness that appears hours to a day after unfamiliar exercise is linked to microscopic damage in muscle fibres and an inflammatory response. A $1983$ study found no clear link between lactate and this pain."⟩,
      ⟨"Xương cũng thích ứng: khi chịu tải thường xuyên, xương dày lên; khi nằm lâu không vận động, xương mỏng đi.",
       "Bone adapts too: under regular load it thickens, and after long periods without movement it thins."⟩] }
  ]
  confusions := [
    ⟨"Đau cơ hôm sau không phải do axit lactic đọng lại. Lactat trong máu thường trở về mức nghỉ trước khi đau xuất hiện.", "Next-day soreness is not caused by lactic acid pooling in the muscle. Blood lactate usually returns to resting levels before the pain appears."⟩,
    ⟨"Cơ không đẩy. Nó chỉ co và kéo, nên các cơ thường đi thành cặp đối kháng để đưa xương về hai chiều.", "Muscles do not push. They only contract and pull, so they usually come in opposing pairs that move a bone in two directions."⟩,
    ⟨"Xương là mô sống. Tế bào xương liên tục được tạo mới và tiêu đi, nên xương thích nghi với tải trọng.", "Bone is living tissue. Its cells are continually built and removed, so bone adapts to load."⟩]
  selfCheck := [
    { q := ⟨"Vật $2\\,\\mathrm{kg}$, $L = 30\\,\\mathrm{cm}$, $d = 3\\,\\mathrm{cm}$, cẳng tay nằm ngang và đứng yên. Lực cơ cần là bao nhiêu $\\mathrm{N}$? Lấy $g = 9.8\\,\\mathrm{m/s^2}$.", "A $2\\,\\mathrm{kg}$ load, $L = 30\\,\\mathrm{cm}$, $d = 3\\,\\mathrm{cm}$, forearm level and still. What muscle force in $\\mathrm{N}$ is needed? Take $g = 9.8\\,\\mathrm{m/s^2}$."⟩,
      a := ⟨"$F = 2 \\times 9.8 \\times 30 / 3 = 196\\,\\mathrm{N}$.", "$F = 2 \\times 9.8 \\times 30 / 3 = 196\\,\\mathrm{N}$."⟩ },
    { q := ⟨"Với vật $5\\,\\mathrm{kg}$ và $L = 35\\,\\mathrm{cm}$, nếu gân bám xa khuỷu hơn ($d = 8\\,\\mathrm{cm}$), lực cơ cần là bao nhiêu?", "With a $5\\,\\mathrm{kg}$ load and $L = 35\\,\\mathrm{cm}$, what muscle force is needed if the tendon attaches farther from the elbow ($d = 8\\,\\mathrm{cm}$)?"⟩,
      a := ⟨"$F = 5 \\times 9.8 \\times 35 / 8 \\approx 214\\,\\mathrm{N}$, giảm còn một nửa so với $d = 4\\,\\mathrm{cm}$, vì cánh tay đòn của cơ dài hơn.", "$F = 5 \\times 9.8 \\times 35 / 8 \\approx 214\\,\\mathrm{N}$, half the value for $d = 4\\,\\mathrm{cm}$, because the muscle's lever arm is longer."⟩ },
    { q := ⟨"Vì sao cơ hai đầu và cơ ba đầu thường làm việc theo cặp?", "Why do the biceps and triceps usually work in pairs?"⟩,
      a := ⟨"Cơ chỉ kéo chứ không đẩy. Cơ hai đầu co để gập khuỷu, cơ ba đầu co để duỗi, nên mỗi cơ kéo theo một chiều ngược nhau.", "Muscles only pull. The biceps contracts to bend the elbow and the triceps to straighten it, so each pulls in the opposite direction."⟩ }]
  scene := {
    alt := ⟨"Cẳng tay 3D nằm ngang, quả tạ cam ở bàn tay; bắp tay hồng căng dần khi vật nặng hơn.", "A 3D forearm lies level with an amber weight in the hand; the pink biceps tightens as the load grows."⟩
    altLong := ⟨"Cẳng tay trắng nằm ngang trong không gian 3D, quả tạ cam ở bàn tay và bắp tay hồng bám gần khuỷu. Bắp tay phồng và căng hơn khi vật nặng hơn. Đồ thị bên cạnh vẽ lực cơ F theo khối lượng m.", "A white forearm lies level in 3D, an amber weight in the hand and a pink biceps attached close to the elbow. The biceps bulges and tightens as the load grows. A graph beside it plots muscle force F against load mass m."⟩
    caption := ⟨"Kéo khối lượng vật $m$ từ $0$ đến $20\\,\\mathrm{kg}$ để thấy lực cơ $F = mgL/d$ tăng theo. Với $m = 5\\,\\mathrm{kg}$, $F = 428.75\\,\\mathrm{N}$. Mô hình dùng $L = 35\\,\\mathrm{cm}$, $d = 4\\,\\mathrm{cm}$, $g = 9.8\\,\\mathrm{m/s^2}$, bỏ qua trọng lượng cẳng tay; hình chỉ minh họa.", "Drag the load mass $m$ from $0$ to $20\\,\\mathrm{kg}$ to see the muscle force $F = mgL/d$ rise. At $m = 5\\,\\mathrm{kg}$, $F = 428.75\\,\\mathrm{N}$. The model uses $L = 35\\,\\mathrm{cm}$, $d = 4\\,\\mathrm{cm}$, $g = 9.8\\,\\mathrm{m/s^2}$ and ignores the forearm's weight; the picture is illustrative."⟩
    labels := [⟨"first", ⟨"m (kg)", "m (kg)"⟩⟩, ⟨"result", ⟨"F (N)", "F (N)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.CoXuongVaVanDong
