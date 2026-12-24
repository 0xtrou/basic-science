import Knowledge.Basic
namespace Knowledge.Data.EnzimVaAtp
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ly (lop : Nat) : Source := { subject := .ly, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }
private def citeBerg : String := "Berg, J. M., Tymoczko, J. L., Gatto, G. J. and Stryer, L. (2019). Biochemistry, 9th ed. W. H. Freeman."

def facts : List Fact := [
  { id := "ez-nhiet-do-toi-uu", concept := "enzim",
    statement := ⟨"Enzim của cơ thể người làm việc tốt nhất ở khoảng $37\\,^\\circ\\mathrm{C}$.",
                  "Human enzymes work best at about $37\\,^\\circ\\mathrm{C}$."⟩,
    quantity := some ⟨37, 0, "°C"⟩, sources := [sinh 10] },
  { id := "ez-ph-pepsin", concept := "enzim",
    statement := ⟨"Pepsin trong dạ dày làm việc tốt nhất ở pH khoảng $2$ (rất axit).",
                  "Pepsin in the stomach works best at a pH of about $2$ (very acidic)."⟩,
    quantity := some ⟨2, 0, ""⟩, sources := [sinh 8] },
  { id := "ez-ph-amilaza", concept := "enzim",
    statement := ⟨"Amilaza trong nước bọt làm việc tốt nhất ở pH khoảng $7$ (trung tính).",
                  "Amylase in saliva works best at a pH of about $7$ (neutral)."⟩,
    quantity := some ⟨7, 0, ""⟩, sources := [sinh 8] },
  { id := "ez-ph-tripsin", concept := "enzim",
    statement := ⟨"Tripsin trong ruột non làm việc tốt nhất ở pH khoảng $8$ (hơi kiềm).",
                  "Trypsin in the small intestine works best at a pH of about $8$ (slightly alkaline)."⟩,
    quantity := some ⟨8, 0, ""⟩, sources := [sinh 8] },
  { id := "ez-q10", concept := "enzim",
    statement := ⟨"Khi chưa bị biến tính, cứ nóng thêm $10\\,^\\circ\\mathrm{C}$ thì phản ứng enzim nhanh lên khoảng $2$ lần.",
                  "While not yet denatured, each $10\\,^\\circ\\mathrm{C}$ rise makes an enzyme reaction about $2$ times faster."⟩,
    quantity := some ⟨2, 0, ""⟩, sources := [ext citeBerg] },
  { id := "ez-nhiet-bien-tinh", concept := "enzim",
    statement := ⟨"Trên khoảng $45$ đến $50\\,^\\circ\\mathrm{C}$, nhiều enzim của người bị biến tính (mất hình dạng) và mất tác dụng.",
                  "Above roughly $45$ to $50\\,^\\circ\\mathrm{C}$, many human enzymes denature (lose their shape) and stop working."⟩,
    quantity := some ⟨47, 0, "°C"⟩, sources := [ext citeBerg] },
  { id := "ez-atp-nang-luong", concept := "atp",
    statement := ⟨"Thủy phân $1\\,\\mathrm{mol}$ ATP thành ADP giải phóng khoảng $7.3\\,\\mathrm{kcal}$.",
                  "Hydrolysing $1\\,\\mathrm{mol}$ of ATP to ADP releases about $7.3\\,\\mathrm{kcal}$."⟩,
    quantity := some ⟨73, -1, "kcal/mol"⟩, sources := [sinh 10] },
  { id := "ez-atp-nhom-photphat", concept := "atp",
    statement := ⟨"ATP có $3$ nhóm photphat; khi nhóm photphat ngoài cùng bị tách ra, phản ứng thủy phân tỏa năng lượng cho tế bào dùng.",
                  "ATP carries $3$ phosphate groups; when the outermost phosphate is split off, the hydrolysis releases energy the cell can use."⟩,
    quantity := some ⟨3, 0, ""⟩, sources := [sinh 10] },
  { id := "ez-kcal-jun", concept := "atp",
    statement := ⟨"$1\\,\\mathrm{kcal}$ bằng $4184\\,\\mathrm{J}$.",
                  "$1\\,\\mathrm{kcal}$ equals $4184\\,\\mathrm{J}$."⟩,
    quantity := some ⟨4184, 0, "J"⟩, sources := [ly 8] }]

def lesson : Option Lesson := some {
  slug := "enzim-va-atp"
  description := ⟨"Enzim là chất xúc tác, làm việc tốt nhất ở nhiệt độ và pH nhất định; thủy phân ATP giải phóng năng lượng cho tế bào dùng.", "Enzymes are catalysts that work best at set temperature and pH; hydrolysing ATP releases energy the cell spends."⟩
  lead := ⟨"Nhai cơm lâu, bạn sẽ thấy vị ngọt dần lên: amilaza trong nước bọt cắt tinh bột thành đường ngay trong miệng. Vì sao phản ứng ấy nhanh đến vậy, và vì sao sốt quá cao lại nguy hiểm? Câu trả lời nằm ở enzim và ATP.", "Chew rice for a while and it turns sweeter: amylase in saliva cuts starch into sugar right in your mouth. Why is that so fast, and why is a very high fever dangerous? The answer lies in enzymes and ATP."⟩
  concepts := ["enzim", "atp"]
  core := [
    ⟨"**Enzim** là prôtêin xúc tác: làm phản ứng nhanh hơn rất nhiều lần mà bản thân enzim không bị tiêu hao.", "**Enzymes** are protein catalysts: they speed a reaction up many times over without being used up."⟩,
    ⟨"Mỗi enzim chỉ vừa với một loại cơ chất, như khóa và chìa; khi hình dạng bị hỏng (biến tính) thì mất tác dụng.", "Each enzim fits one kind of substrate, like a lock and key; once its shape is damaged (denatured), it stops working."⟩,
    ⟨"Nhiệt độ và pH có mức làm việc tốt nhất; khi tăng cơ chất, tốc độ tăng rồi bão hòa vì các enzim đã kín chỗ.", "Temperature and pH each have an optimum; adding substrate raises the rate until it levels off, because all enzyme sites are full."⟩,
    ⟨"**ATP** là đồng tiền năng lượng: thủy phân $1\\,\\mathrm{mol}$ ATP thành ADP giải phóng khoảng $7.3\\,\\mathrm{kcal}$, rồi tế bào nạp lại ADP thành ATP liên tục.", "**ATP** is the energy currency: hydrolysing $1\\,\\mathrm{mol}$ ATP to ADP releases about $7.3\\,\\mathrm{kcal}$, and the cell keeps recharging ADP back into ATP."⟩]
  sections := [
    { heading := ⟨"Enzim: chất xúc tác của cơ thể", "Enzymes: the body's catalysts"⟩, paras := [
      ⟨"Chất xúc tác làm phản ứng nhanh hơn mà không bị tiêu hao. Phần lớn enzim là prôtêin. Nhờ enzim, nhiều phản ứng hóa học đủ nhanh ở nhiệt độ $37\\,^\\circ\\mathrm{C}$ của cơ thể người.", "A catalyst speeds a reaction without being used up. Most enzymes are proteins. Thanks to them, many chemical reactions run fast enough at the body's $37\\,^\\circ\\mathrm{C}$."⟩] },
    { heading := ⟨"Cơ chất nhiều đến mức nào thì đủ", "How much substrate is enough"⟩, paras := [
      ⟨"Tốc độ phản ứng $v$ theo nồng độ cơ chất $[S]$ được mô tả gần đúng bằng phương trình Michaelis–Menten:", "The reaction rate $v$ against substrate concentration $[S]$ is approximated by the Michaelis–Menten equation:"⟩,
      ⟨"$v = \\dfrac{V_{\\max}\\,[S]}{K_m + [S]}$", "$v = \\dfrac{V_{\\max}\\,[S]}{K_m + [S]}$"⟩,
      ⟨"Trong đó $v$ là tốc độ phản ứng, $V_{\\max}$ là tốc độ tối đa khi enzim đã bão hòa, $[S]$ là nồng độ cơ chất ($\\mathrm{mM}$), còn $K_m$ là nồng độ cơ chất cho nửa tốc độ tối đa ($\\mathrm{mM}$). Mô hình giả định chỉ có một cơ chất, lượng enzim cố định và phản ứng đã ổn định. Giá trị $K_m = 2\\,\\mathrm{mM}$ dùng ở đây là số minh họa, không phải số đo của một enzim cụ thể.", "Here $v$ is the reaction rate, $V_{\\max}$ the maximum rate when the enzyme is saturated, $[S]$ the substrate concentration ($\\mathrm{mM}$) and $K_m$ the substrate concentration giving half of $V_{\\max}$ ($\\mathrm{mM}$). The model assumes one substrate, a fixed amount of enzyme and a steady reaction. The value $K_m = 2\\,\\mathrm{mM}$ used here is illustrative, not measured for any particular enzyme."⟩,
      ⟨"Ví dụ: với $[S] = 2\\,\\mathrm{mM}$, $\\dfrac{v}{V_{\\max}} = \\dfrac{2}{2 + 2} = 50\\,\\%$. Enzim đang bận một nửa.", "Example: with $[S] = 2\\,\\mathrm{mM}$, $\\dfrac{v}{V_{\\max}} = \\dfrac{2}{2 + 2} = 50\\,\\%$. Half the enzymes are busy."⟩] },
    { heading := ⟨"Nhiệt độ và pH: vùng làm việc tốt nhất", "Temperature and pH: the best working zone"⟩, paras := [
      ⟨"Nếu không bị biến tính, cứ nóng thêm $10\\,^\\circ\\mathrm{C}$ thì phản ứng enzim nhanh lên khoảng $2$ lần. Nhưng trên khoảng $45$ đến $50\\,^\\circ\\mathrm{C}$, nhiều enzim của người bị biến tính và mất tác dụng. Mỗi enzim có một pH tối ưu riêng:", "If it is not denatured, each $10\\,^\\circ\\mathrm{C}$ rise speeds an enzyme reaction about $2$ times. Above roughly $45$ to $50\\,^\\circ\\mathrm{C}$, many human enzymes denature and stop working. Each enzyme has its own best pH:"⟩],
      table := some {
        caption := ⟨"Ba enzim tiêu hóa và pH tối ưu", "Three digestive enzymes and their optimum pH"⟩
        header := [⟨"Enzim", "Enzyme"⟩, ⟨"Nơi làm việc", "Where it works"⟩, ⟨"pH tối ưu", "Optimum pH"⟩]
        rows := [
          [⟨"Pepsin", "Pepsin"⟩, ⟨"Dạ dày", "Stomach"⟩, .both "$2$"],
          [⟨"Amilaza", "Amylase"⟩, ⟨"Nước bọt", "Saliva"⟩, .both "$7$"],
          [⟨"Tripsin", "Trypsin"⟩, ⟨"Ruột non", "Small intestine"⟩, .both "$8$"]
        ]
      } },
    { heading := ⟨"ATP: đồng tiền năng lượng", "ATP: the energy currency"⟩, paras := [
      ⟨"ATP có $3$ nhóm photphat. Thủy phân $1\\,\\mathrm{mol}$ ATP giải phóng khoảng $7.3\\,\\mathrm{kcal}$, tức $7.3 \\times 4184 \\approx 30\\,500\\,\\mathrm{J}$. Năng lượng không nằm sẵn trong một liên kết chờ được bung ra: tách liên kết tự nó tốn năng lượng, còn cả phản ứng thủy phân lại tỏa năng lượng vì sản phẩm chứa ít năng lượng hơn ATP.", "ATP carries $3$ phosphate groups. Hydrolysing $1\\,\\mathrm{mol}$ releases about $7.3\\,\\mathrm{kcal}$, or $7.3 \\times 4184 \\approx 30\\,500\\,\\mathrm{J}$. The energy is not stored in a bond waiting to pop out: breaking a bond itself costs energy, but the whole hydrolysis releases energy because its products hold less energy than ATP."⟩,
      ⟨"Hai phân tử ATP thủy phân giải phóng $2 \\times 7.3 = 14.6\\,\\mathrm{kcal}$. Tế bào không dự trữ nhiều ATP; nó nạp lại ADP thành ATP liên tục.", "Two ATP molecules release $2 \\times 7.3 = 14.6\\,\\mathrm{kcal}$. Cells hold little ATP; they keep recharging ADP into ATP."⟩] }]
  confusions := [
    ⟨"Enzim không phải sinh vật nên không 'chết', nhưng khi bị biến tính thì hình dạng hỏng và mất tác dụng.", "Enzymes are not organisms and cannot 'die', but when denatured their shape breaks and they stop working."⟩,
    ⟨"Nóng hơn không luôn nhanh hơn: đến một mức, enzim bị biến tính và tốc độ phản ứng rơi xuống.", "Hotter is not always faster: past a point the enzymes denature and the reaction rate falls."⟩,
    ⟨"ATP không phải kho dự trữ lâu dài: cơ thể chỉ giữ một lượng nhỏ ATP và nạp lại liên tục từ ADP.", "ATP is not a long-term store: the body holds only a small amount and keeps recharging it from ADP."⟩]
  selfCheck := [
    { q := ⟨"Vì sao pepsin không hoạt động tốt trong ruột non?", "Why does pepsin not work well in the small intestine?"⟩, a := ⟨"Pepsin cần pH khoảng $2$, rất axit, còn ruột non trung tính đến hơi kiềm, nên pepsin mất hiệu quả.", "Pepsin needs a pH near $2$, very acidic, while the small intestine is neutral to slightly alkaline, so pepsin loses its effect."⟩ },
    { q := ⟨"Thêm cơ chất mãi thì tốc độ có tăng mãi không?", "Does the rate keep rising forever as substrate is added?"⟩, a := ⟨"Không. Với $[S] = 20\\,\\mathrm{mM}$, $\\dfrac{v}{V_{\\max}} = \\dfrac{20}{22} \\approx 91\\,\\%$; tốc độ gần đạt tối đa và tăng rất chậm.", "No. With $[S] = 20\\,\\mathrm{mM}$, $\\dfrac{v}{V_{\\max}} = \\dfrac{20}{22} \\approx 91\\,\\%$: the rate is near its maximum and barely rises."⟩ },
    { q := ⟨"Hai phân tử ATP thủy phân giải phóng bao nhiêu kcal?", "How many kcal do two ATP molecules release on hydrolysis?"⟩, a := ⟨"$2 \\times 7.3 = 14.6\\,\\mathrm{kcal}$.", "$2 \\times 7.3 = 14.6\\,\\mathrm{kcal}$."⟩ }]
  scene := {
    alt := ⟨"Hai mươi enzim xanh, khối cam là cơ chất đang bị giữ; đồ thị v/Vmax theo [S] bên cạnh.", "Twenty blue enzymes, amber beads are substrate being held; a graph of v/Vmax against [S] sits beside them."⟩
    altLong := ⟨"Mỗi enzim xanh có khối cam khi đang giữ cơ chất; số enzim bận tăng theo [S] rồi bão hòa. Đồ thị v/Vmax = 100[S]/([S] + 2) từ 0 đến 20 mM chỉ điểm đang chọn.", "Each blue enzyme shows an amber bead while holding substrate; the busy share rises with [S] and levels off. A graph of v/Vmax = 100[S]/([S] + 2) from 0 to 20 mM marks the chosen point."⟩
    caption := ⟨"Kéo $[S]$ từ $0$ đến $20\\,\\mathrm{mM}$ và xem tốc độ tiến tới bão hòa; ví dụ $[S] = 2\\,\\mathrm{mM}$ cho $50\\,\\%$. Công thức $v/V_{\\max} = [S]/(K_m + [S])$ với $K_m = 2\\,\\mathrm{mM}$ minh họa; số enzim và tốc độ hiển thị chỉ mang tính minh họa.", "Drag $[S]$ from $0$ to $20\\,\\mathrm{mM}$ and watch the rate approach saturation; example $[S] = 2\\,\\mathrm{mM}$ gives $50\\,\\%$. The formula $v/V_{\\max} = [S]/(K_m + [S])$ uses the illustrative $K_m = 2\\,\\mathrm{mM}$; enzyme counts and speed are illustrative."⟩
    labels := [⟨"first", ⟨"[S] (mM)", "[S] (mM)"⟩⟩, ⟨"result", ⟨"v / Vmax (%)", "v / Vmax (%)"⟩⟩]
  }
}
end Knowledge.Data.EnzimVaAtp
