import Knowledge.Basic
namespace Knowledge.Data.TocDoPhanUngVaCanBang
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }
private def ext (subject : Subject) (cite : String) : Source := { subject, lop := 0, ext := some cite }
private def citeAtkins : String := "Atkins, P. and de Paula, J. Atkins' Physical Chemistry. Oxford University Press."

/-- Facts of lesson `toc-do-phan-ung-va-can-bang`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "tc-van-hoff-min", concept := "toc-do-phan-ung",
    statement := ⟨"Khi tăng nhiệt độ thêm $10\\,^\\circ\\mathrm{C}$, tốc độ của nhiều phản ứng thường tăng khoảng $2$ lần; đây là giới hạn dưới của khoảng $2$ đến $4$ lần.",
                  "When the temperature rises by $10\\,^\\circ\\mathrm{C}$, the rate of many reactions roughly doubles; this is the lower end of the range of $2$ to $4$ times."⟩,
    quantity := some ⟨2, 0, ""⟩, sources := [hoa 10] },
  { id := "tc-van-hoff-max", concept := "toc-do-phan-ung",
    statement := ⟨"Cận trên của hệ số nhiệt độ thường gặp là $4$ lần cho mỗi $10\\,^\\circ\\mathrm{C}$.",
                  "The upper end of the usual temperature coefficient is $4$ times per $10\\,^\\circ\\mathrm{C}$."⟩,
    quantity := some ⟨4, 0, ""⟩, sources := [hoa 10] },
  { id := "tc-nhiet-do-phong", concept := "toc-do-phan-ung",
    statement := ⟨"Nhiệt độ phòng khoảng $25\\,^\\circ\\mathrm{C}$, tương ứng $298\\,\\mathrm{K}$.",
                  "Room temperature is about $25\\,^\\circ\\mathrm{C}$, which is $298\\,\\mathrm{K}$."⟩,
    quantity := some ⟨298, 0, "K"⟩, sources := [hoa 10] },
  { id := "tc-ea", concept := "toc-do-phan-ung",
    statement := ⟨"Năng lượng hoạt hóa $E_a$ là năng lượng tối thiểu để va chạm gây phản ứng; chất xúc tác làm giảm $E_a$ nên phản ứng nhanh hơn mà không bị tiêu hao.",
                  "The activation energy $E_a$ is the minimum energy for a collision to cause a reaction; a catalyst lowers $E_a$, so the reaction speeds up without being used up."⟩,
    sources := [hoa 10] },
  { id := "tc-k-hi", concept := "can-bang-hoa-hoc",
    statement := ⟨"Ở khoảng $448\\,^\\circ\\mathrm{C}$, phản ứng $\\mathrm{H_2 + I_2 \\rightleftharpoons 2HI}$ có hằng số cân bằng $K_c \\approx 50$.",
                  "At about $448\\,^\\circ\\mathrm{C}$, the reaction $\\mathrm{H_2 + I_2 \\rightleftharpoons 2HI}$ has an equilibrium constant $K_c \\approx 50$."⟩,
    quantity := some ⟨5, 1, ""⟩, sources := [ext .hoa citeAtkins] },
  { id := "tc-can-bang-dong", concept := "can-bang-hoa-hoc",
    statement := ⟨"Ở cân bằng, tốc độ phản ứng thuận bằng tốc độ phản ứng nghịch; nồng độ các chất không đổi nhưng phản ứng không dừng.",
                  "At equilibrium the forward and reverse rates are equal; the concentrations stay constant, but the reactions do not stop."⟩,
    sources := [hoa 10] },
  { id := "tc-le-satelier", concept := "can-bang-hoa-hoc",
    statement := ⟨"Nguyên lí Lơ Sa-tơ-li-ê: khi thay đổi nồng độ, nhiệt độ hay áp suất, cân bằng chuyển dịch theo chiều chống lại sự thay đổi đó.",
                  "Le Chatelier's principle: when the concentration, temperature or pressure changes, the equilibrium shifts in the direction that opposes the change."⟩,
    sources := [hoa 10] }]

def lesson : Option Lesson := some {
  slug := "toc-do-phan-ung-va-can-bang"
  description := ⟨"Vì sao phản ứng nhanh hay chậm, quy tắc tốc độ tăng khoảng gấp đôi mỗi 10 độ C và vì sao nhiều phản ứng dừng ở cân bằng.", "Why reactions are fast or slow, the rough rule that the rate doubles every 10 degrees C, and why many reactions stop at equilibrium."⟩
  lead := ⟨"Viên sủi tan nhanh hơn trong cốc nước ấm, còn đinh sắt gỉ thì chậm hơn nhiều. Vì sao? Và vì sao có những phản ứng không bao giờ đi hết, mà dừng ở một trạng thái cân bằng?", "A fizzing tablet dissolves faster in warm water, while an iron nail rusts very slowly. Why? And why do some reactions never run to completion, stopping instead at an equilibrium?"⟩
  concepts := ["toc-do-phan-ung", "can-bang-hoa-hoc"]
  core := [
    ⟨"Phản ứng xảy ra khi các hạt va chạm **đủ mạnh** (đạt năng lượng hoạt hóa $E_a$) và **đúng hướng**. Tốc độ phụ thuộc số va chạm hiệu quả trong mỗi giây.", "A reaction happens when particles collide **hard enough** (reaching the activation energy $E_a$) and **in the right orientation**. The rate depends on the number of effective collisions per second."⟩,
    ⟨"Nồng độ cao, diện tích bề mặt lớn, nhiệt độ cao và chất xúc tác đều làm tăng số va chạm hiệu quả, nên phản ứng nhanh hơn.", "High concentration, large surface area, high temperature and a catalyst all raise the number of effective collisions, so the reaction goes faster."⟩,
    ⟨"Quy tắc gần đúng: mỗi $10\\,^\\circ\\mathrm{C}$ tăng, tốc độ tăng khoảng $2$ đến $4$ lần. Đây chỉ là ước lượng, vì hệ số thật phụ thuộc năng lượng hoạt hóa.", "A rough rule: for each $10\\,^\\circ\\mathrm{C}$ rise, the rate increases by about $2$ to $4$ times. This is only an estimate, because the true factor depends on the activation energy."⟩,
    ⟨"Nhiều phản ứng là thuận nghịch ($\\rightleftharpoons$). Khi tốc độ thuận bằng tốc độ nghịch thì nồng độ không đổi nhưng phản ứng không dừng; đó là **cân bằng động**.", "Many reactions are reversible ($\\rightleftharpoons$). When the forward and reverse rates are equal, concentrations stop changing but the reactions do not stop; this is a **dynamic equilibrium**."⟩]
  sections := [
    { heading := ⟨"Mô hình: tốc độ tăng theo nhiệt độ", "The model: the rate rises with temperature"⟩, paras := [
      ⟨"Mô hình giả định: cứ tăng $10\\,^\\circ\\mathrm{C}$ thì tốc độ nhân với $2$, và công thức này chỉ gần đúng quanh nhiệt độ phòng. Ở đây $v$ là tốc độ ở nhiệt độ $t$ (đơn vị $^\\circ\\mathrm{C}$), còn $v_{20}$ là tốc độ ở $20\\,^\\circ\\mathrm{C}$:", "The model assumes each $10\\,^\\circ\\mathrm{C}$ rise doubles the rate, and this is only approximate near room temperature. Here $v$ is the rate at temperature $t$ ($^\\circ\\mathrm{C}$), and $v_{20}$ is the rate at $20\\,^\\circ\\mathrm{C}$:"⟩,
      ⟨"$\\dfrac{v}{v_{20}} = 2^{(t - 20)/10}$", "$\\dfrac{v}{v_{20}} = 2^{(t - 20)/10}$"⟩,
      ⟨"Ví dụ: ở $t = 50\\,^\\circ\\mathrm{C}$, $\\dfrac{v}{v_{20}} = 2^{3} = 8$, tức phản ứng nhanh gấp $8$ lần so với $20\\,^\\circ\\mathrm{C}$. Hệ số thật phụ thuộc năng lượng hoạt hóa $E_a$, nên hãy xem đây là ước lượng.", "Worked example: at $t = 50\\,^\\circ\\mathrm{C}$, $\\dfrac{v}{v_{20}} = 2^{3} = 8$, so the reaction is $8$ times faster than at $20\\,^\\circ\\mathrm{C}$. The true factor depends on the activation energy $E_a$, so treat this as an estimate."⟩] },
    { heading := ⟨"Cân bằng và hằng số K", "Equilibrium and the constant K"⟩, paras := [
      ⟨"Với phản ứng thuận nghịch $\\mathrm{H_2 + I_2 \\rightleftharpoons 2HI}$, hằng số cân bằng là $K_c = \\dfrac{[\\mathrm{HI}]^2}{[\\mathrm{H_2}][\\mathrm{I_2}]}$, trong đó $[\\,]$ là nồng độ tính bằng $\\mathrm{mol/L}$ lúc đạt cân bằng. Ở một nhiệt độ, $K_c$ không đổi.", "For the reversible reaction $\\mathrm{H_2 + I_2 \\rightleftharpoons 2HI}$, the equilibrium constant is $K_c = \\dfrac{[\\mathrm{HI}]^2}{[\\mathrm{H_2}][\\mathrm{I_2}]}$, where $[\\,]$ is the equilibrium concentration in $\\mathrm{mol/L}$. At a fixed temperature, $K_c$ does not change."⟩,
      ⟨"Ví dụ: ban đầu $[\\mathrm{H_2}] = [\\mathrm{I_2}] = 1\\,\\mathrm{mol/L}$, chưa có HI. Gọi $x$ là nồng độ $\\mathrm{H_2}$ đã phản ứng, thì $[\\mathrm{HI}] = 2x$ và $\\dfrac{(2x)^2}{(1 - x)^2} = 50$, cho $x \\approx 0.78$. Vậy $[\\mathrm{HI}] \\approx 1.56\\,\\mathrm{mol/L}$ và $[\\mathrm{H_2}] = [\\mathrm{I_2}] \\approx 0.22\\,\\mathrm{mol/L}$. Xem thêm [Ancol, axit hữu cơ và este](lesson:ancol-axit-este), nơi cân bằng este hóa có cách tính tương tự.", "Worked example: initially $[\\mathrm{H_2}] = [\\mathrm{I_2}] = 1\\,\\mathrm{mol/L}$ with no HI. Let $x$ be the $\\mathrm{H_2}$ concentration that reacted, so $[\\mathrm{HI}] = 2x$ and $\\dfrac{(2x)^2}{(1 - x)^2} = 50$, giving $x \\approx 0.78$. Then $[\\mathrm{HI}] \\approx 1.56\\,\\mathrm{mol/L}$ and $[\\mathrm{H_2}] = [\\mathrm{I_2}] \\approx 0.22\\,\\mathrm{mol/L}$. See also [Alcohols, organic acids and esters](lesson:ancol-axit-este), where the ester equilibrium is worked the same way."⟩] },
    { heading := ⟨"Nguyên lí Lơ Sa-tơ-li-ê và chất xúc tác", "Le Chatelier's principle and catalysts"⟩, paras := [
      ⟨"Khi thêm $\\mathrm{H_2}$ vào hệ đang cân bằng, $[\\mathrm{H_2}]$ tăng, tích số $\\dfrac{[\\mathrm{HI}]^2}{[\\mathrm{H_2}][\\mathrm{I_2}]}$ nhỏ hơn $K_c$, nên cân bằng dịch sang phải và tạo thêm HI. Ngược lại, bớt HI cũng làm cân bằng dịch sang phải.", "Adding $\\mathrm{H_2}$ to a system at equilibrium raises $[\\mathrm{H_2}]$, so the quotient $\\dfrac{[\\mathrm{HI}]^2}{[\\mathrm{H_2}][\\mathrm{I_2}]}$ drops below $K_c$ and the equilibrium shifts right, making more HI. Removing HI also shifts it right."⟩,
      ⟨"Chất xúc tác không làm dịch chuyển cân bằng và không đổi $K_c$; nó chỉ giúp hệ đạt tới cân bằng nhanh hơn, vì tốc độ thuận và nghịch cùng tăng.", "A catalyst does not shift the equilibrium and does not change $K_c$; it only lets the system reach equilibrium faster, because the forward and reverse rates both increase."⟩] }]
  confusions := [
    ⟨"Cân bằng không có nghĩa là nồng độ hai bên bằng nhau, mà là tốc độ thuận và nghịch bằng nhau.", "Equilibrium does not mean the two sides have equal concentrations; it means the forward and reverse rates are equal."⟩,
    ⟨"Chất xúc tác không đổi hiệu suất cân bằng, chỉ đổi thời gian để đạt tới cân bằng.", "A catalyst does not change the equilibrium yield, only the time needed to reach equilibrium."⟩,
    ⟨"Phản ứng tỏa nhiệt vẫn cần đun nóng để bắt đầu, vì các hạt phải vượt năng lượng hoạt hóa $E_a$ trước đã.", "An exothermic reaction still needs heating to start, because the particles must first overcome the activation energy $E_a$."⟩]
  selfCheck := [
    { q := ⟨"Trong hệ cân bằng $\\mathrm{H_2 + I_2 \\rightleftharpoons 2HI}$, thêm $\\mathrm{H_2}$ vào thì nồng độ HI tăng hay giảm?", "In the equilibrium $\\mathrm{H_2 + I_2 \\rightleftharpoons 2HI}$, if $\\mathrm{H_2}$ is added, does the HI concentration rise or fall?"⟩, a := ⟨"Tăng. Cân bằng dịch sang phải để chống lại việc thêm $\\mathrm{H_2}$, nên tạo thêm HI.", "It rises. The equilibrium shifts right to oppose the added $\\mathrm{H_2}$, producing more HI."⟩ },
    { q := ⟨"Vì sao nghiền nhỏ viên vitamin sủi làm tan nhanh hơn?", "Why does crushing a fizzing vitamin tablet make it dissolve faster?"⟩, a := ⟨"Nghiền nhỏ làm tăng diện tích bề mặt tiếp xúc với nước, nhiều hạt va chạm hơn trong cùng thời gian, nên tốc độ tăng.", "Crushing increases the surface area in contact with water, so more particles collide per unit time and the rate goes up."⟩ },
    { q := ⟨"Thêm chất xúc tác có làm đổi hằng số cân bằng $K$ không?", "Does adding a catalyst change the equilibrium constant $K$?"⟩, a := ⟨"Không. Xúc tác chỉ làm đạt cân bằng nhanh hơn; $K$ chỉ phụ thuộc nhiệt độ.", "No. A catalyst only speeds up reaching equilibrium; $K$ depends only on temperature."⟩ }]
  scene := {
    alt := ⟨"Các hạt va chạm nhanh hơn khi nóng lên, và cân bằng H₂ + I₂ dịch chuyển khi thêm chất tham gia.", "Particles collide faster as the system heats up, and the H₂ + I₂ equilibrium shifts when a reactant is added."⟩
    altLong := ⟨"Mô hình 3D là một hộp chứa khoảng 160 hạt cam và xanh; số hạt cam, tức va chạm hiệu quả, tăng theo nhiệt độ, và vệt chuyển động dài hơn khi hạt nhanh hơn. Đồ thị bên cạnh vẽ nồng độ H₂, I₂ và HI theo thời gian tiến về cân bằng.", "The 3D scene is a box of about 160 amber and cyan particles; the number of amber ones, meaning effective collisions, grows with temperature, and trails lengthen as particles speed up. A graph beside it plots the H₂, I₂ and HI concentrations over time as they approach equilibrium."⟩
    caption := ⟨"Kéo $t$ từ $0$ đến $80\\,^\\circ\\mathrm{C}$ để xem $v / v_{20} = 2^{(t-20)/10}$; ở $50\\,^\\circ\\mathrm{C}$ tốc độ gấp $8$ lần ở $20\\,^\\circ\\mathrm{C}$. Đây là quy tắc gần đúng; hệ số thật phụ thuộc năng lượng hoạt hóa. Vệt và hạt là sơ đồ.", "Drag $t$ from $0$ to $80\\,^\\circ\\mathrm{C}$ to see $v / v_{20} = 2^{(t-20)/10}$; at $50\\,^\\circ\\mathrm{C}$ the rate is $8$ times that at $20\\,^\\circ\\mathrm{C}$. This is a rough rule; the true factor depends on the activation energy. Trails and particles are schematic."⟩
    labels := [⟨"first", ⟨"t (°C)", "t (°C)"⟩⟩, ⟨"result", ⟨"v / v₂₀", "v / v₂₀"⟩⟩]
    data := []
  }
}
end Knowledge.Data.TocDoPhanUngVaCanBang
