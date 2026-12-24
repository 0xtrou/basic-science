import Knowledge.Basic
namespace Knowledge.Data.CloIotVaHalogen
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }

def facts : List Fact := [
  { id := "hal-nhom", concept := "halogen",
    statement := ⟨"Các halogen F, Cl, Br, I có $7$ electron lớp ngoài cùng nên dễ nhận thêm $1$ electron; tính oxi hóa giảm dần từ F đến I.", "The halogens F, Cl, Br and I have $7$ outer-shell electrons, so each readily gains $1$ electron; their oxidising power falls from F to I."⟩,
    quantity := some ⟨7, 0, "electron"⟩, sources := [hoa 10] },
  { id := "hal-nuoc-clo", concept := "halogen",
    statement := ⟨"Clo tan trong nước theo phản ứng thuận nghịch: $\\mathrm{Cl_2} + \\mathrm{H_2O} \\rightleftharpoons \\mathrm{HCl} + \\mathrm{HClO}$.", "Chlorine dissolves in water through a reversible reaction: $\\mathrm{Cl_2} + \\mathrm{H_2O} \\rightleftharpoons \\mathrm{HCl} + \\mathrm{HClO}$."⟩,
    sources := [hoa 10] },
  { id := "hal-75", concept := "halogen",
    statement := ⟨"Với $\\mathrm{p}K_\\mathrm{a} = 7.5$, ở $\\mathrm{pH} = 7.5$ một nửa clo tự do ở dạng $\\mathrm{HOCl}$, một nửa ở dạng $\\mathrm{ClO^-}$.", "With $\\mathrm{p}K_\\mathrm{a} = 7.5$, at $\\mathrm{pH} = 7.5$ half of the free chlorine is $\\mathrm{HOCl}$ and half is $\\mathrm{ClO^-}$."⟩,
    quantity := some ⟨50, 0, "%"⟩, sources := [hoa 10] },
  { id := "hal-iot", concept := "halogen",
    statement := ⟨"Hồ tinh bột gặp iot chuyển màu xanh, dùng để nhận ra tinh bột.", "Starch paste turns blue with iodine, which is used to detect starch."⟩,
    sources := [hoa 9] }
]

def lesson : Option Lesson := some {
  slug := "clo-iot-va-halogen"
  description := ⟨"Vì sao clo diệt khuẩn trong bể bơi mà vẫn có mùi hắc, và vì sao pH nước quyết định dạng clo nào hoạt động.", "Why chlorine kills germs in a pool yet still smells sharp, and why pH decides which form of chlorine works."⟩
  lead := ⟨"Vì sao bể bơi đã thêm clo để diệt khuẩn mà người bơi vẫn cay mắt và ngửi thấy mùi hắc? Câu trả lời nằm ở pH của nước và ở những phản ứng mà clo gây ra với chất bẩn từ người bơi.", "Why does a pool get chlorine to kill germs, yet swimmers still have stinging eyes and a sharp smell? The answer lies in the water's pH and in the reactions chlorine sets off with what swimmers bring into the water."⟩
  concepts := ["halogen"]
  core := [
    ⟨"Clo tan trong nước và tạo axit hipoclorơ $\\mathrm{HClO}$, chất diệt khuẩn mạnh hơn hẳn ion $\\mathrm{ClO^-}$ đi kèm.", "Chlorine dissolves in water and forms hypochlorous acid $\\mathrm{HClO}$, a far stronger germ-killer than the accompanying ion $\\mathrm{ClO^-}$."⟩,
    ⟨"Tỉ lệ $\\mathrm{HClO}$ phụ thuộc vào pH: pH càng cao thì ion $\\mathrm{ClO^-}$ càng nhiều và khả năng diệt khuẩn càng kém.", "The share of $\\mathrm{HClO}$ depends on pH: the higher the pH, the more $\\mathrm{ClO^-}$ and the weaker the disinfection."⟩,
    ⟨"Mùi hắc không phải mùi của clo sạch mà đến từ cloramin, sinh ra khi clo gặp mồ hôi và nước tiểu.", "The sharp smell is not clean chlorine; it comes from chloramines, formed when chlorine meets sweat and urine."⟩,
    ⟨"Nước tẩy chứa $\\mathrm{ClO^-}$ không được trộn với axit, vì tạo khí clo độc, hoặc với amoniac, vì tạo cloramin độc.", "Bleach, which contains $\\mathrm{ClO^-}$, must never be mixed with acid, which releases toxic chlorine gas, or with ammonia, which forms toxic chloramines."⟩,
    ⟨"Iot cũng thuộc nhóm halogen; cơ thể cần iot để tạo hoocmôn tuyến giáp.", "Iodine is also a halogen; the body needs iodine to make thyroid hormone."⟩]
  sections := [
    { heading := ⟨"Clo tan trong nước và tạo $\\mathrm{HOCl}$", "Chlorine in water makes $\\mathrm{HOCl}$"⟩, paras := [
      ⟨"Khi clo đưa vào nước, phản ứng thuận nghịch $\\mathrm{Cl_2} + \\mathrm{H_2O} \\rightleftharpoons \\mathrm{HCl} + \\mathrm{HClO}$ xảy ra và hai chiều cùng tồn tại. $\\mathrm{HClO}$ là axit yếu, phân li một phần thành $\\mathrm{H^+}$ và $\\mathrm{ClO^-}$. Với cùng một lượng clo tự do, pH quyết định tỉ lệ giữa hai dạng này.",
       "When chlorine enters water, the reversible reaction $\\mathrm{Cl_2} + \\mathrm{H_2O} \\rightleftharpoons \\mathrm{HCl} + \\mathrm{HClO}$ runs in both directions. $\\mathrm{HClO}$ is a weak acid that partly splits into $\\mathrm{H^+}$ and $\\mathrm{ClO^-}$. For a given amount of free chlorine, pH sets the ratio between these two forms."⟩,
      ⟨"Mô hình tính phần trăm clo tự do ở dạng $\\mathrm{HOCl}$ theo công thức $f = \\dfrac{100}{1 + 10^{\\mathrm{pH} - 7.5}}$, trong đó $f$ là phần trăm ($\\%$), $\\mathrm{pH}$ không có đơn vị, và $7.5$ là $\\mathrm{p}K_\\mathrm{a}$ của $\\mathrm{HOCl}$ ở gần nhiệt độ phòng. Mô hình giả định nước loãng, nhiệt độ gần phòng, và chỉ xét hai dạng $\\mathrm{HOCl}$ và $\\mathrm{ClO^-}$.",
       "The model gives the percentage of free chlorine present as $\\mathrm{HOCl}$ by $f = \\dfrac{100}{1 + 10^{\\mathrm{pH} - 7.5}}$, where $f$ is the percentage ($\\%$), $\\mathrm{pH}$ has no unit, and $7.5$ is the $\\mathrm{p}K_\\mathrm{a}$ of $\\mathrm{HOCl}$ near room temperature. The model assumes dilute water, a temperature near room temperature, and only the two forms $\\mathrm{HOCl}$ and $\\mathrm{ClO^-}$."⟩,
      ⟨"Ví dụ: với $\\mathrm{pH} = 7.5$ thì $10^{0} = 1$, nên $f = 100/(1+1) = 50\\%$. Một nửa clo tự do là $\\mathrm{HOCl}$, một nửa là $\\mathrm{ClO^-}$.",
       "Example: at $\\mathrm{pH} = 7.5$, $10^{0} = 1$, so $f = 100/(1+1) = 50\\%$. Half the free chlorine is $\\mathrm{HOCl}$ and half is $\\mathrm{ClO^-}$."⟩] },
    { heading := ⟨"Vì sao giữ pH quanh 7.2 đến 7.8", "Why pH is kept near 7.2 to 7.8"⟩, paras := [
      ⟨"Thay vài giá trị pH vào công thức ta thấy $\\mathrm{HOCl}$ giảm nhanh khi nước kiềm dần. Ở pH $7.2$ khoảng $67\\%$ clo là $\\mathrm{HOCl}$, còn ở pH $8.5$ chỉ khoảng $9\\%$. Vì $\\mathrm{HOCl}$ diệt khuẩn tốt hơn hẳn $\\mathrm{ClO^-}$, nước bể bơi thường được giữ quanh pH $7.2$ đến $7.8$.",
       "Putting a few pH values into the formula shows that $\\mathrm{HOCl}$ drops fast as the water becomes more alkaline. At pH $7.2$ about $67\\%$ of the chlorine is $\\mathrm{HOCl}$, while at pH $8.5$ only about $9\\%$ is. Because $\\mathrm{HOCl}$ kills germs far better than $\\mathrm{ClO^-}$, pool water is usually kept near pH $7.2$ to $7.8$."⟩],
      table := some {
        caption := ⟨"Tỉ lệ $\\mathrm{HOCl}$ theo pH, tính từ công thức", "Share of $\\mathrm{HOCl}$ by pH, from the formula"⟩
        header := [⟨"pH", "pH"⟩, ⟨"$\\mathrm{HOCl}$ (%)", "$\\mathrm{HOCl}$ (%)"⟩]
        rows := [
          [⟨"$7.2$", "$7.2$"⟩, ⟨"khoảng $67$", "about $67$"⟩],
          [⟨"$7.5$", "$7.5$"⟩, ⟨"$50$", "$50$"⟩],
          [⟨"$7.8$", "$7.8$"⟩, ⟨"khoảng $33$", "about $33$"⟩],
          [⟨"$8.5$", "$8.5$"⟩, ⟨"khoảng $9$", "about $9$"⟩]] } },
    { heading := ⟨"Mùi hắc đến từ đâu", "Where the sharp smell comes from"⟩, paras := [
      ⟨"Clo dư phản ứng với chất hữu cơ như mồ hôi và nước tiểu, tạo ra cloramin, chủ yếu là tricloramin. Chất này bay hơi, kích thích mắt và mũi, và chính là mùi người ta gọi là mùi clo. Vậy mùi hồ bơi là dấu hiệu clo đã phản ứng với chất bẩn từ người bơi, chứ không phải mùi của clo sạch.",
       "Free chlorine reacts with organic matter such as sweat and urine, forming chloramines, mainly trichloramine. This compound evaporates and irritates the eyes and nose, and it is the smell people call chlorine. So the pool smell marks chlorine that has already reacted with the swimmers' waste, not clean chlorine."⟩] },
    { heading := ⟨"Nhóm halogen: tính oxi hóa giảm từ F đến I", "The halogen group: oxidising power falls from F to I"⟩, paras := [
      ⟨"Các halogen đều có $7$ electron lớp ngoài cùng, nên chỉ cần thêm $1$ electron để đủ $8$. Clo oxi hóa mạnh hơn brom, nên khí clo đẩy brom ra khỏi muối bromua: $\\mathrm{Cl_2} + 2\\mathrm{NaBr} \\rightarrow 2\\mathrm{NaCl} + \\mathrm{Br_2}$. Phản ứng ngược lại không xảy ra, vì brom yếu hơn clo. Xem thêm [bảng tuần hoàn](lesson:bang-tuan-hoan) để biết vị trí các nhóm.",
       "Each halogen has $7$ outer electrons and needs only $1$ more to reach $8$. Chlorine is a stronger oxidiser than bromine, so chlorine gas displaces bromine from bromide salts: $\\mathrm{Cl_2} + 2\\mathrm{NaBr} \\rightarrow 2\\mathrm{NaCl} + \\mathrm{Br_2}$. The reverse reaction does not happen, because bromine is the weaker oxidiser. See also the [periodic table](lesson:bang-tuan-hoan) for where the groups sit."⟩,
      ⟨"Iot có một ứng dụng quen thuộc: hồ tinh bột gặp iot chuyển màu xanh, nên dùng để nhận ra tinh bột.",
       "Iodine has a familiar use too: starch paste turns blue with it, so iodine is used to detect starch."⟩] }
  ]
  confusions := [
    ⟨"Mùi hồ bơi là mùi clo sạch: thực ra mùi đến từ cloramin, sản phẩm của clo đã phản ứng với mồ hôi và nước tiểu.", "The pool smell is clean chlorine: in fact it comes from chloramines, products of chlorine that has reacted with sweat and urine."⟩,
    ⟨"Muối ăn độc vì có clo: thực ra natri clorua $\\mathrm{NaCl}$ là hợp chất bền, không giống khí clo $\\mathrm{Cl_2}$ độc.", "Table salt is toxic because it contains chlorine: in fact sodium chloride $\\mathrm{NaCl}$ is a stable compound, unlike toxic chlorine gas $\\mathrm{Cl_2}$."⟩,
    ⟨"Trộn nước tẩy với axit thì tẩy mạnh hơn: thực ra phản ứng sinh khí clo độc, và đó là điều không bao giờ được làm.", "Mixing bleach with acid cleans harder: in fact it releases toxic chlorine gas, and this must never be done."⟩]
  selfCheck := [
    { q := ⟨"Nước bể bơi có $\\mathrm{pH} = 7.8$. Khoảng bao nhiêu phần trăm clo tự do ở dạng $\\mathrm{HOCl}$?", "Pool water has $\\mathrm{pH} = 7.8$. About what percentage of the free chlorine is $\\mathrm{HOCl}$?"⟩,
      a := ⟨"$f = 100/(1 + 10^{7.8 - 7.5}) = 100/(1 + 10^{0.3}) \\approx 100/2.995 \\approx 33.4$, nên khoảng $33\\%$ clo là $\\mathrm{HOCl}$.", "$f = 100/(1 + 10^{7.8 - 7.5}) = 100/(1 + 10^{0.3}) \\approx 100/2.995 \\approx 33.4$, so about $33\\%$ of the chlorine is $\\mathrm{HOCl}$."⟩ },
    { q := ⟨"Vì sao nước tẩy không được trộn với axit? Viết phương trình tạo khí độc.", "Why must bleach never be mixed with acid? Write the equation that makes the toxic gas."⟩,
      a := ⟨"Trong môi trường axit, ion $\\mathrm{ClO^-}$ gặp ion $\\mathrm{Cl^-}$ và $\\mathrm{H^+}$ tạo khí clo: $\\mathrm{ClO^-} + \\mathrm{Cl^-} + 2\\mathrm{H^+} \\rightarrow \\mathrm{Cl_2} + \\mathrm{H_2O}$. Khí $\\mathrm{Cl_2}$ độc, nên hai loại này không được trộn.", "In acid, the ions $\\mathrm{ClO^-}$ and $\\mathrm{Cl^-}$ meet $\\mathrm{H^+}$ and form chlorine gas: $\\mathrm{ClO^-} + \\mathrm{Cl^-} + 2\\mathrm{H^+} \\rightarrow \\mathrm{Cl_2} + \\mathrm{H_2O}$. The gas $\\mathrm{Cl_2}$ is toxic, so the two must not be mixed."⟩ },
    { q := ⟨"Khi cho khí clo vào dung dịch natri bromua, điều gì xảy ra? Vì sao phản ứng chỉ chạy một chiều?", "What happens when chlorine gas is added to sodium bromide solution? Why does the reaction run in one direction only?"⟩,
      a := ⟨"Clo đẩy brom ra: $\\mathrm{Cl_2} + 2\\mathrm{NaBr} \\rightarrow 2\\mathrm{NaCl} + \\mathrm{Br_2}$. Clo lấy electron của ion bromua vì oxi hóa mạnh hơn; brom yếu hơn nên không đẩy được clo ra khỏi muối clorua.", "Chlorine displaces bromine: $\\mathrm{Cl_2} + 2\\mathrm{NaBr} \\rightarrow 2\\mathrm{NaCl} + \\mathrm{Br_2}$. Chlorine takes electrons from the bromide ion because it is the stronger oxidiser; bromine is weaker and cannot displace chlorine from chloride."⟩ }]
  scene := {
    alt := ⟨"Trong nước hồ, hạt cam là HOCl, hạt xanh là ClO⁻; đồ thị cho thấy HOCl giảm khi pH tăng.", "In pool water, amber beads are HOCl and blue beads ClO⁻; the graph shows HOCl falling as pH rises."⟩
    altLong := ⟨"Hồ nước với 200 hạt, hạt cam là HOCl và hạt xanh là ClO⁻. Kéo pH từ 5 đến 10 để thấy số hạt cam giảm dần và đường đồ thị phần trăm HOCl đi xuống.", "A pool of water with 200 beads: amber beads are HOCl and blue beads ClO⁻. Drag pH from 5 to 10 to see the amber beads fall and the percentage curve of HOCl go down."⟩
    caption := ⟨"Kéo $\\mathrm{pH}$ từ $5$ đến $10$ để xem phần trăm $\\mathrm{HOCl}$ đổi theo công thức $f = 100/(1 + 10^{\\mathrm{pH} - 7.5})$. Ví dụ: tại $\\mathrm{pH} = 7.5$ thì $f = 50\\%$. Hạt và đồ thị là minh họa; mô hình giả định nhiệt độ gần phòng và bỏ qua các dạng clo khác.", "Drag $\\mathrm{pH}$ from $5$ to $10$ to see the $\\mathrm{HOCl}$ share change with $f = 100/(1 + 10^{\\mathrm{pH} - 7.5})$. Example: at $\\mathrm{pH} = 7.5$, $f = 50\\%$. The beads and graph are illustrations; the model assumes near-room temperature and ignores other chlorine forms."⟩
    labels := [⟨"first", ⟨"pH", "pH"⟩⟩, ⟨"result", ⟨"HOCl (%)", "HOCl (%)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.CloIotVaHalogen
