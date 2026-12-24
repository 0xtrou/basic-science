import Knowledge.Basic
namespace Knowledge.Data.ThanKinhVaGiacQuan
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

/-- Facts of lesson `than-kinh-va-giac-quan`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "nk-dien-the-nghi", concept := "no-ron",
    statement := ⟨"Khi nghỉ, mặt trong màng nơron âm hơn mặt ngoài khoảng $70\\,\\mathrm{mV}$ (điện thế nghỉ $-70\\,\\mathrm{mV}$).",
                  "At rest, the inside of a neuron's membrane is about $70\\,\\mathrm{mV}$ more negative than the outside (resting potential $-70\\,\\mathrm{mV}$)."⟩,
    quantity := some ⟨-70, -3, "V"⟩,
    sources := [sinh 11] },
  { id := "nk-dien-the-dong", concept := "no-ron",
    statement := ⟨"Khi bị kích thích đủ mạnh, điện thế đảo cực lên khoảng $+30\\,\\mathrm{mV}$ rồi trở lại: đó là xung thần kinh (điện thế hoạt động).",
                  "When stimulated strongly enough, the potential reverses to about $+30\\,\\mathrm{mV}$ and then returns: this is the nerve impulse (action potential)."⟩,
    quantity := some ⟨30, -3, "V"⟩,
    sources := [sinh 11] },
  { id := "nk-nguong", concept := "no-ron",
    statement := ⟨"Xung chỉ xuất hiện khi kích thích đưa điện thế lên quá một ngưỡng, khoảng $-55\\,\\mathrm{mV}$ (quy luật “tất cả hoặc không có gì”).",
                  "An impulse appears only when the stimulus pushes the potential past a threshold of about $-55\\,\\mathrm{mV}$ (the “all or none” rule)."⟩,
    quantity := some ⟨-55, -3, "V"⟩,
    sources := [ext "Kandel, E. R., Schwartz, J. H., Jessell, T. M., Siegelbaum, S. A. and Hudspeth, A. J. (2013). Principles of Neural Science, 5th ed. McGraw-Hill."] },
  { id := "nk-toc-do-bao-myelin", concept := "no-ron",
    statement := ⟨"Sợi thần kinh có bao miêlin dẫn xung với tốc độ khoảng $100\\,\\mathrm{m/s}$.",
                  "A nerve fibre with a myelin sheath conducts impulses at about $100\\,\\mathrm{m/s}$."⟩,
    quantity := some ⟨100, 0, "m/s"⟩,
    sources := [sinh 8] },
  { id := "nk-toc-do-khong-bao", concept := "no-ron",
    statement := ⟨"Sợi không có bao miêlin dẫn xung chậm, chỉ khoảng $1\\,\\mathrm{m/s}$.",
                  "A fibre without a myelin sheath conducts impulses slowly, only about $1\\,\\mathrm{m/s}$."⟩,
    quantity := some ⟨1, 0, "m/s"⟩,
    sources := [ext "Kandel, E. R., Schwartz, J. H., Jessell, T. M., Siegelbaum, S. A. and Hudspeth, A. J. (2013). Principles of Neural Science, 5th ed. McGraw-Hill."] },
  { id := "nk-cung-phan-xa", concept := "he-than-kinh",
    statement := ⟨"Một phản xạ đi qua cung phản xạ có $5$ bộ phận: thụ quan, nơron hướng tâm, trung ương thần kinh, nơron li tâm, cơ quan phản ứng.",
                  "A reflex passes through a reflex arc with $5$ parts: receptor, afferent neuron, central nervous system, efferent neuron and effector."⟩,
    quantity := some ⟨5, 0, ""⟩,
    sources := [sinh 8] },
  { id := "nk-mo-hinh", concept := "no-ron",
    statement := ⟨"Mô hình Hô-giơ-kin – Hắc-xli (1952) mô tả xung bằng dòng ion $\\mathrm{Na^+}$ đi vào và $\\mathrm{K^+}$ đi ra qua màng; các bản cài đặt hiện nay thường lấy điện thế nghỉ $-65\\,\\mathrm{mV}$ của sợi trục mực.",
                  "The Hodgkin–Huxley model (1952) describes the impulse by $\\mathrm{Na^+}$ ions entering and $\\mathrm{K^+}$ ions leaving through the membrane; modern implementations usually take a resting potential of $-65\\,\\mathrm{mV}$ for the squid axon."⟩,
    quantity := some ⟨-65, -3, "V"⟩,
    sources := [ext "Hodgkin, A. L. and Huxley, A. F. (1952). A quantitative description of membrane current and its application to conduction and excitation in nerve. Journal of Physiology 117, 500-544."] }]

def lesson : Option Lesson := some {
  slug := "than-kinh-va-giac-quan"
  description := ⟨"Vì sao xung thần kinh chạy nhanh hay chậm trên sợi trục, và cách tính thời gian đi 1 m từ tốc độ v.", "Why nerve impulses run fast or slow along an axon, and how the time to cross 1 m follows from the speed v."⟩
  lead := ⟨"Chạm vào bếp nóng, bạn rụt tay gần như ngay lập tức. Tín hiệu chạy dọc các sợi thần kinh nhanh đến mức nào, và vì sao có sợi nhanh hơn hàng chục lần?", "Touch a hot stove and your hand pulls back almost at once. How fast does a signal travel along nerve fibres, and why do some run tens of times faster?"⟩
  concepts := ["no-ron", "he-than-kinh"]
  core := [
    ⟨"Nơron là tế bào dài truyền tín hiệu điện: thân và sợi nhánh nhận tin, sợi trục dẫn xung đi, và sợi trục có thể được bọc bao miêlin.", "A neuron is a long cell that carries electrical signals: the cell body and dendrites receive them, and the axon carries them on, often wrapped in myelin."⟩,
    ⟨"Khi nghỉ, điện thế màng khoảng $-70\\,\\mathrm{mV}$; kích thích đủ mạnh vượt ngưỡng $-55\\,\\mathrm{mV}$ làm điện thế vọt lên khoảng $+30\\,\\mathrm{mV}$ rồi trở về, thành một xung dài khoảng $1\\,\\mathrm{ms}$.", "At rest the membrane sits near $-70\\,\\mathrm{mV}$; a strong enough stimulus pushes it past the threshold near $-55\\,\\mathrm{mV}$, the voltage spikes to about $+30\\,\\mathrm{mV}$ and returns, forming an impulse about $1\\,\\mathrm{ms}$ long."⟩,
    ⟨"Xung theo quy luật “tất cả hoặc không có gì”: kích thích yếu không tạo xung; kích thích mạnh hơn không làm xung to hơn mà làm xung phát ra dồn dập hơn.", "Impulses follow an all-or-none rule: a weak stimulus makes none, and a stronger one does not make a bigger spike but more spikes per second."⟩,
    ⟨"Bao miêlin làm xung nhảy giữa các đoạn hở của bao, nên nhanh hơn: khoảng $100\\,\\mathrm{m/s}$, so với khoảng $1\\,\\mathrm{m/s}$ ở sợi không có bao.", "Myelin lets the impulse jump between the gaps in the sheath, so it moves at about $100\\,\\mathrm{m/s}$, compared with about $1\\,\\mathrm{m/s}$ in a fibre without myelin."⟩]
  sections := [
    { heading := ⟨"Thời gian đi hết một đoạn sợi trục", "Time to cross a length of axon"⟩, paras := [
      ⟨"Với một đoạn sợi trục dài $L$, xung đi với tốc độ không đổi $v$ thì thời gian đi hết đoạn đó là:", "For an axon segment of length $L$, with an impulse moving at a steady speed $v$, the time to cross the segment is:"⟩,
      ⟨"$t = \\dfrac{1000\\,L}{v}$", "$t = \\dfrac{1000\\,L}{v}$"⟩,
      ⟨"Trong đó $t$ là thời gian ($\\mathrm{ms}$), $L$ là chiều dài ($\\mathrm{m}$) và $v$ là tốc độ xung ($\\mathrm{m/s}$); số $1000$ đổi giây thành mili giây. Mô hình lấy $L = 1\\,\\mathrm{m}$, nên $t = 1000 / v$, và giả định tốc độ không đổi dọc sợi. Thời gian qua thân tế bào và khớp thần kinh bị bỏ qua.", "Here $t$ is time ($\\mathrm{ms}$), $L$ is length ($\\mathrm{m}$) and $v$ is the impulse speed ($\\mathrm{m/s}$); the factor $1000$ converts seconds to milliseconds. The model takes $L = 1\\,\\mathrm{m}$, so $t = 1000 / v$, and assumes a constant speed along the fibre. Time in the cell body and at synapses is ignored."⟩,
      ⟨"Ví dụ: với $v = 100\\,\\mathrm{m/s}$ (sợi có bao miêlin), $t = 1000 / 100 = 10\\,\\mathrm{ms}$. Cùng đoạn $1\\,\\mathrm{m}$ đó ở sợi không có bao, $v = 1\\,\\mathrm{m/s}$ cho $t = 1000\\,\\mathrm{ms} = 1\\,\\mathrm{s}$.", "Example: with $v = 100\\,\\mathrm{m/s}$ (a myelinated fibre), $t = 1000 / 100 = 10\\,\\mathrm{ms}$. The same $1\\,\\mathrm{m}$ in an unmyelinated fibre, with $v = 1\\,\\mathrm{m/s}$, gives $t = 1000\\,\\mathrm{ms} = 1\\,\\mathrm{s}$."⟩] },
    { heading := ⟨"Điện thế nghỉ và một xung", "Resting potential and one impulse"⟩, paras := [
      ⟨"Ở trạng thái nghỉ, mặt trong màng âm hơn mặt ngoài khoảng $70\\,\\mathrm{mV}$. Bơm natri–kali và sự rò rỉ ion kali giữ hiệu điện thế này. Khi kích thích đưa điện thế qua ngưỡng, kênh natri mở để $\\mathrm{Na^+}$ đi vào và điện thế vọt lên khoảng $+30\\,\\mathrm{mV}$; sau đó kênh kali mở để $\\mathrm{K^+}$ đi ra và kéo điện thế về mức nghỉ.", "At rest, the inside of the membrane is about $70\\,\\mathrm{mV}$ more negative than the outside. A sodium–potassium pump and a slow leak of potassium ions maintain this. When a stimulus pushes the potential past threshold, sodium channels open, $\\mathrm{Na^+}$ enters and the potential spikes to about $+30\\,\\mathrm{mV}$; then potassium channels open, $\\mathrm{K^+}$ leaves and pulls the potential back toward rest."⟩,
      ⟨"Mô hình Hô-giơ-kin – Hắc-xli (1952) mô tả đúng cơ chế này trên sợi trục của mực. Các bản cài đặt hiện nay thường dùng điện thế nghỉ $-65\\,\\mathrm{mV}$ thay vì $-70\\,\\mathrm{mV}$, nên các con số có khác nhau chút ít.", "The Hodgkin–Huxley model (1952) describes this mechanism in a squid axon. Modern implementations usually use a resting potential of $-65\\,\\mathrm{mV}$ instead of $-70\\,\\mathrm{mV}$, so its numbers differ slightly."⟩] },
    { heading := ⟨"Nhanh hay chậm: bao miêlin", "Fast or slow: myelin"⟩, paras := [
      ⟨"Bao miêlin là lớp chất béo cách điện quấn quanh sợi trục, chỉ chừa các đoạn hở ngắn. Xung nhảy từ đoạn hở này sang đoạn hở kế tiếp nên đi nhanh hơn nhiều so với lan dọc theo màng trơn. Với $100\\,\\mathrm{m/s}$, một sợi dài $1.2\\,\\mathrm{m}$ dẫn xung trong $12\\,\\mathrm{ms}$; nếu không có bao, cùng đoạn đó mất khoảng $1.2\\,\\mathrm{s}$.", "Myelin is an insulating fatty sheath wrapped around the axon, leaving only short gaps. The impulse jumps from one gap to the next, so it travels much faster than it would spreading along a bare membrane. At $100\\,\\mathrm{m/s}$, a $1.2\\,\\mathrm{m}$ fibre conducts in $12\\,\\mathrm{ms}$; without a sheath, the same length takes about $1.2\\,\\mathrm{s}$."⟩] },
    { heading := ⟨"Cung phản xạ", "The reflex arc"⟩, paras := [
      ⟨"Phản xạ là đáp ứng tự động qua cung phản xạ gồm năm bộ phận: thụ quan nhận kích thích, nơron hướng tâm đưa tín hiệu vào, trung ương thần kinh (tủy sống) xử lí, nơron li tâm đưa lệnh ra, và cơ quan phản ứng (cơ) co lại. Vì tín hiệu không cần lên não, phản xạ nhanh hơn nhiều so với đáp ứng có ý thức.", "A reflex is an automatic response through a reflex arc of five parts: a receptor detects the stimulus, an afferent neuron carries the signal in, the central nervous system (the spinal cord here) processes it, an efferent neuron sends the command out, and an effector (a muscle) contracts. Because the signal need not reach the brain, the reflex is far faster than a conscious response."⟩,
      ⟨"Thời gian phản xạ là tổng thời gian đi qua các đoạn dây dẫn và các khớp thần kinh trên đường đi.", "The reflex time is the sum of the times spent along each conducting segment and at each synapse on the path."⟩] },
    { heading := ⟨"Mắt và tai: cửa ngõ", "Eyes and ears: the gateways"⟩, paras := [
      ⟨"Các giác quan biến ánh sáng và âm thanh thành xung thần kinh. Mắt hội tụ ánh sáng lên võng mạc, còn tai biến dao động của không khí thành rung động ở ốc tai. Phần vật lí của mắt và tai được học ở các bài về thấu kính và sóng âm.", "Sense organs turn light and sound into nerve impulses. The eye focuses light onto the retina, and the ear turns air vibrations into motion inside the cochlea. The physics of the eye and ear is covered in the lessons on lenses and sound waves."⟩] }]
  confusions := [
    ⟨"Xung thần kinh không phải dòng electron chạy trong dây như điện: đó là sóng thay đổi điện thế do ion đi qua màng.", "A nerve impulse is not electrons flowing through a wire like current: it is a wave of voltage change caused by ions crossing the membrane."⟩,
    ⟨"Phản xạ không cần não ra quyết định: rụt tay khi nóng là do tủy sống xử lí.", "A reflex does not wait for the brain to decide: pulling your hand from heat is handled by the spinal cord."⟩,
    ⟨"Xung không to lên khi kích thích mạnh hơn: thứ tăng là tần số xung.", "An impulse does not grow bigger when the stimulus is stronger; it is the firing rate that rises."⟩]
  selfCheck := [
    { q := ⟨"Sợi dài $1.2\\,\\mathrm{m}$ có bao miêlin, với $v = 100\\,\\mathrm{m/s}$, dẫn xung trong bao lâu?", "How long does a $1.2\\,\\mathrm{m}$ myelinated fibre with $v = 100\\,\\mathrm{m/s}$ take to conduct an impulse?"⟩,
      a := ⟨"$t = 1000 \\times 1.2 / 100 = 12\\,\\mathrm{ms}$.", "$t = 1000 \\times 1.2 / 100 = 12\\,\\mathrm{ms}$."⟩ },
    { q := ⟨"Nếu thiếu bao miêlin và tốc độ giảm còn $1\\,\\mathrm{m/s}$, đoạn $1.2\\,\\mathrm{m}$ đó mất bao lâu, và chậm gấp bao nhiêu lần?", "If the sheath is missing and speed falls to $1\\,\\mathrm{m/s}$, how long does the $1.2\\,\\mathrm{m}$ segment take, and how many times slower is it?"⟩,
      a := ⟨"$t = 1000 \\times 1.2 / 1 = 1200\\,\\mathrm{ms} = 1.2\\,\\mathrm{s}$, chậm gấp $100$ lần.", "$t = 1000 \\times 1.2 / 1 = 1200\\,\\mathrm{ms} = 1.2\\,\\mathrm{s}$, which is $100$ times slower."⟩ },
    { q := ⟨"Vì sao bạn vẫn rụt chân kịp khi bị đau, dù tín hiệu phải đi qua một đường thần kinh dài?", "Why can you still pull your foot away in time when it hurts, even though the signal travels a long nerve path?"⟩,
      a := ⟨"Đường đi chỉ khoảng một đến hai mét, và tín hiệu được tủy sống xử lí ngay gần đó mà không cần lên não. Với các sợi có bao miêlin, cả vòng đi chỉ mất vài chục mili giây.", "The path is only a metre or two, and the spinal cord handles the signal nearby without sending it up to the brain. With myelinated fibres the whole loop takes only a few tens of milliseconds."⟩ }]
  scene := {
    alt := ⟨"Sợi trục 3D dài 1 mét có các đốt bao miêlin; quả cầu cam đánh dấu xung sau 8 ms, và đồ thị t theo v.", "A 3D axon 1 metre long with myelin segments; an amber ball marks the impulse after 8 ms, with a graph of t against v."⟩
    altLong := ⟨"Một sợi trục thẳng dài 1 mét nối thân nơron bên trái với ba đầu mút bên phải; các đốt trắng là bao miêlin. Quả cầu cam trên sợi trục đánh dấu xung đã đi được bao xa sau 8 ms. Đồ thị đường cong cho t (ms) theo v (m/s) từ 1 đến 120, với điểm đánh dấu tại tốc độ đang chọn.", "A straight axon 1 metre long runs from a cell body on the left to three terminals on the right; the white segments are myelin. The amber ball on the axon marks how far the impulse has travelled after 8 ms. A curved graph plots t (ms) against v (m/s) from 1 to 120, with a marker at the chosen speed."⟩
    caption := ⟨"Kéo tốc độ $v$ từ $1$ đến $120\\,\\mathrm{m/s}$ để thấy $t = 1000 / v$ giảm; ở $v = 100\\,\\mathrm{m/s}$ thì $t = 10\\,\\mathrm{ms}$ cho $1\\,\\mathrm{m}$ sợi trục. Quả cầu cam là vị trí xung sau $8\\,\\mathrm{ms}$. Mô hình chỉ tính đoạn sợi trục và bỏ qua khớp thần kinh; hình không theo tỉ lệ.", "Drag the speed $v$ from $1$ to $120\\,\\mathrm{m/s}$ to see $t = 1000 / v$ fall; at $v = 100\\,\\mathrm{m/s}$, $t = 10\\,\\mathrm{ms}$ for $1\\,\\mathrm{m}$ of axon. The amber ball marks the impulse position after $8\\,\\mathrm{ms}$. The model covers only the axon and ignores synapses; the drawing is not to scale."⟩
    labels := [⟨"first", ⟨"v (m/s)", "v (m/s)"⟩⟩, ⟨"result", ⟨"t (ms)", "t (ms)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ThanKinhVaGiacQuan
