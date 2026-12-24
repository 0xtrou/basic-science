import Knowledge.Basic
namespace Knowledge.Data.AncolAxitEste
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }

/-- Facts of lesson `ancol-axit-este`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "ae-etanol-soi", concept := "ancol",
    statement := ⟨"Etanol (rượu etylic) $\\mathrm{C_2H_5OH}$ sôi ở khoảng $78.3\\,^\\circ\\mathrm{C}$, thấp hơn nước ($100\\,^\\circ\\mathrm{C}$).",
                  "Ethanol (ethyl alcohol) $\\mathrm{C_2H_5OH}$ boils at about $78.3\\,^\\circ\\mathrm{C}$, lower than water ($100\\,^\\circ\\mathrm{C}$)."⟩,
    quantity := some ⟨783, -1, "°C"⟩, sources := [hoa 9] },
  { id := "ae-etanol-ti-khoi", concept := "ancol",
    statement := ⟨"Etanol có khối lượng riêng khoảng $0.789\\,\\mathrm{g/mL}$ ở $20\\,^\\circ\\mathrm{C}$, nhẹ hơn nước.",
                  "Ethanol has a density of about $0.789\\,\\mathrm{g/mL}$ at $20\\,^\\circ\\mathrm{C}$, lighter than water."⟩,
    quantity := some ⟨789, -3, "g/mL"⟩, sources := [hoa 9] },
  { id := "ae-do-ruou", concept := "ancol",
    statement := ⟨"Độ rượu là số mL etanol nguyên chất có trong $100\\,\\mathrm{mL}$ dung dịch: rượu $40^\\circ$ nghĩa là $40\\,\\mathrm{mL}$ etanol trong $100\\,\\mathrm{mL}$.",
                  "Alcohol by volume is the number of mL of pure ethanol in $100\\,\\mathrm{mL}$ of solution: $40^\\circ$ means $40\\,\\mathrm{mL}$ of ethanol in $100\\,\\mathrm{mL}$."⟩,
    quantity := some ⟨40, 0, "%"⟩, sources := [hoa 9] },
  { id := "ae-giam", concept := "axit-cacboxylic",
    statement := ⟨"Giấm ăn là dung dịch axit axetic $\\mathrm{CH_3COOH}$ loãng, nồng độ khoảng $5\\%$.",
                  "Vinegar is a dilute solution of acetic acid $\\mathrm{CH_3COOH}$, at about $5\\%$."⟩,
    quantity := some ⟨5, 0, "%"⟩, sources := [hoa 9] },
  { id := "ae-axit-nhom", concept := "axit-cacboxylic",
    statement := ⟨"Axit cacboxylic có nhóm $-\\mathrm{COOH}$; axit axetic là axit yếu, chỉ điện li một phần.",
                  "Carboxylic acids contain the $-\\mathrm{COOH}$ group; acetic acid is a weak acid that ionises only partly."⟩,
    sources := [hoa 9] },
  { id := "ae-este-hoa", concept := "este-lipit",
    statement := ⟨"Phản ứng este hóa: axit + ancol $\\rightleftharpoons$ este + nước, là phản ứng thuận nghịch; với $1$ mol axit axetic và $1$ mol etanol, hằng số cân bằng $K_c = 4$.",
                  "Esterification: acid + alcohol $\\rightleftharpoons$ ester + water, a reversible reaction; with $1$ mol of acetic acid and $1$ mol of ethanol the equilibrium constant is $K_c = 4$."⟩,
    quantity := some ⟨4, 0, ""⟩, sources := [hoa 11] },
  { id := "ae-hieu-suat", concept := "este-lipit",
    statement := ⟨"Với $K_c = 4$ và lượng mol bằng nhau, hiệu suất este hóa tối đa là khoảng $66.7\\%$ (tức $2/3$).",
                  "With $K_c = 4$ and equal moles, the maximum esterification yield is about $66.7\\%$ (that is $2/3$)."⟩,
    quantity := some ⟨667, -1, "%"⟩, sources := [hoa 11] },
  { id := "ae-chat-beo", concept := "este-lipit",
    statement := ⟨"Chất béo là este của glixerol với ba axit béo; xà phòng hóa chất béo bằng kiềm tạo glixerol và xà phòng.",
                  "Fats are esters of glycerol with three fatty acids; saponifying a fat with alkali gives glycerol and soap."⟩,
    sources := [hoa 12] },
  { id := "ae-mui-thom", concept := "este-lipit",
    statement := ⟨"Nhiều este có mùi thơm của hoa quả: etyl axetat có mùi như dung môi sơn móng tay, isoamyl axetat có mùi chuối.",
                  "Many esters smell fruity: ethyl acetate smells like nail-polish remover, isoamyl acetate like banana."⟩,
    sources := [hoa 12] }]

def lesson : Option Lesson := some {
  slug := "ancol-axit-este"
  description := ⟨"Vì sao độ rượu không phải khối lượng, cách đổi sang gam etanol và vì sao este hóa dừng ở cân bằng với hiệu suất 2/3.", "Why alcohol by volume is not a mass, how to convert it to grams of ethanol, and why esterification stops at equilibrium with a 2/3 yield."⟩
  lead := ⟨"Một ly rượu 100 mL ghi $40^\\circ$ thì có bao nhiêu gam etanol? Con số trên nhãn là phần thể tích, không phải khối lượng. Còn mùi chuối, mùi dứa thường đến từ một nhóm chất khác: este.", "A 100 mL glass of spirits labelled $40^\\circ$ holds how many grams of ethanol? The label gives a volume share, not a mass. The smell of banana or pineapple usually comes from another family of compounds: esters."⟩
  concepts := ["ancol", "axit-cacboxylic", "este-lipit"]
  core := [
    ⟨"Nhóm chức quyết định tính chất: ancol có nhóm $-\\mathrm{OH}$, axit cacboxylic có nhóm $-\\mathrm{COOH}$, este có nhóm $-\\mathrm{COO}-$.", "Functional groups set the behaviour: alcohols have the $-\\mathrm{OH}$ group, carboxylic acids the $-\\mathrm{COOH}$ group, and esters the $-\\mathrm{COO}-$ group."⟩,
    ⟨"Etanol $\\mathrm{C_2H_5OH}$ sôi ở khoảng $78.3\\,^\\circ\\mathrm{C}$, tan tốt trong nước và cháy tỏa nhiệt. Đó là thành phần chính của rượu bia.", "Ethanol $\\mathrm{C_2H_5OH}$ boils at about $78.3\\,^\\circ\\mathrm{C}$, mixes well with water and burns with heat. It is the main component of alcoholic drinks."⟩,
    ⟨"Độ rượu là **phần thể tích**: $40^\\circ$ nghĩa là $40\\,\\mathrm{mL}$ etanol trong $100\\,\\mathrm{mL}$ dung dịch. Đổi sang gam cần khối lượng riêng $0.789\\,\\mathrm{g/mL}$.", "Alcohol by volume is a **volume share**: $40^\\circ$ means $40\\,\\mathrm{mL}$ of ethanol in $100\\,\\mathrm{mL}$ of solution. Converting to grams needs the density $0.789\\,\\mathrm{g/mL}$."⟩,
    ⟨"Axit $+$ ancol $\\rightleftharpoons$ este $+$ nước là phản ứng thuận nghịch. Với $1$ mol axit và $1$ mol ancol, cân bằng cho tối đa $66.7\\%$ este.", "Acid $+$ alcohol $\\rightleftharpoons$ ester $+$ water is reversible. With $1$ mol of acid and $1$ mol of alcohol, equilibrium gives at most $66.7\\%$ ester."⟩]
  sections := [
    { heading := ⟨"Độ rượu và rượu bia", "Alcohol by volume and drinks"⟩, paras := [
      ⟨"Mô hình giả định: thể tích của hỗn hợp bằng tổng thể tích etanol và nước (bỏ qua sự co nhẹ khi pha), và etanol có khối lượng riêng $\\rho = 0.789\\,\\mathrm{g/mL}$ ở $20\\,^\\circ\\mathrm{C}$. Khi đó:", "The model assumes the volume of the mixture equals the ethanol and water volumes added together (ignoring the slight contraction on mixing), and ethanol has density $\\rho = 0.789\\,\\mathrm{g/mL}$ at $20\\,^\\circ\\mathrm{C}$. Then:"⟩,
      ⟨"$m(\\mathrm{C_2H_5OH}) = \\rho \\cdot V \\cdot \\dfrac{p}{100}$", "$m(\\mathrm{C_2H_5OH}) = \\rho \\cdot V \\cdot \\dfrac{p}{100}$"⟩,
      ⟨"Trong đó $m$ là khối lượng etanol ($\\mathrm{g}$), $V$ là thể tích dung dịch ($\\mathrm{mL}$), và $p$ là độ rượu ($\\%$ thể tích). Với $V = 100\\,\\mathrm{mL}$ thì $m = 0.789 \\cdot p$.", "Here $m$ is the mass of ethanol ($\\mathrm{g}$), $V$ the volume of solution ($\\mathrm{mL}$), and $p$ the alcohol by volume ($\\%$). With $V = 100\\,\\mathrm{mL}$, $m = 0.789 \\cdot p$."⟩,
      ⟨"Ví dụ: với $p = 40$, ta có $m = 0.789 \\times 40 = 31.56\\,\\mathrm{g}$ etanol trong $100\\,\\mathrm{mL}$. Nói thẳng: không có lượng rượu nào là tốt cho sức khỏe.", "Worked example: with $p = 40$, $m = 0.789 \\times 40 = 31.56\\,\\mathrm{g}$ of ethanol in $100\\,\\mathrm{mL}$. To be plain: no amount of alcohol is good for your health."⟩] },
    { heading := ⟨"Giấm và axit axetic", "Vinegar and acetic acid"⟩, paras := [
      ⟨"Axit cacboxylic có nhóm $-\\mathrm{COOH}$. Axit axetic $\\mathrm{CH_3COOH}$ là thành phần của giấm ăn, với nồng độ khoảng $5\\%$. Đây là axit yếu: chỉ một phần phân tử điện li trong nước, nên giấm có vị chua nhưng không ăn mòn như axit mạnh.", "Carboxylic acids contain the $-\\mathrm{COOH}$ group. Acetic acid $\\mathrm{CH_3COOH}$ is the component of vinegar, at about $5\\%$. It is a weak acid: only part of it ionises in water, so vinegar is sour but is not as harsh as a strong acid."⟩] },
    { heading := ⟨"Este hóa và cân bằng", "Esterification and equilibrium"⟩, paras := [
      ⟨"Với $1$ mol axit axetic và $1$ mol etanol, gọi $x$ là số mol este tạo ra tại cân bằng. Hằng số $K_c = \\dfrac{x \\cdot x}{(1 - x)(1 - x)} = 4$ cho $\\dfrac{x}{1 - x} = 2$, nên $x = \\dfrac{2}{3} \\approx 66.7\\%$. Xem thêm [Tốc độ phản ứng và cân bằng hóa học](lesson:toc-do-phan-ung-va-can-bang).", "With $1$ mol of acetic acid and $1$ mol of ethanol, let $x$ be the moles of ester formed at equilibrium. The constant $K_c = \\dfrac{x \\cdot x}{(1 - x)(1 - x)} = 4$ gives $\\dfrac{x}{1 - x} = 2$, so $x = \\dfrac{2}{3} \\approx 66.7\\%$. See also [Reaction rate and chemical equilibrium](lesson:toc-do-phan-ung-va-can-bang)."⟩,
      ⟨"Dư ancol làm cân bằng dịch sang phải. Với $3$ mol etanol và $1$ mol axit, hiệu suất vượt $90\\%$; rút nước ra cũng làm tăng hiệu suất.", "Excess alcohol pushes the equilibrium to the right. With $3$ mol of ethanol and $1$ mol of acid, the yield exceeds $90\\%$; removing water also raises it."⟩] },
    { heading := ⟨"Chất béo và mùi thơm", "Fats and fragrant esters"⟩, paras := [
      ⟨"Chất béo là este của glixerol với ba axit béo. Khi xà phòng hóa bằng kiềm, chất béo tạo glixerol và xà phòng. Nhiều este khác có mùi thơm của trái cây, nên được dùng làm hương liệu.", "Fats are esters of glycerol with three fatty acids. Saponification with alkali gives glycerol and soap. Many other esters smell fruity and are used as flavourings."⟩] }]
  confusions := [
    ⟨"Giấm 5 % vẫn là axit yếu: nồng độ thấp và chỉ điện li một phần. Vị chua không đồng nghĩa với axit mạnh.", "Vinegar at 5 % is still a weak acid: the concentration is low and only part of it ionises. Sourness does not mean a strong acid."⟩,
    ⟨"Este hóa không đi hết: đến cân bằng thì vẫn còn axit và ancol, dù chờ thêm thời gian.", "Esterification does not go to completion: at equilibrium acid and alcohol are still present, however long you wait."⟩,
    ⟨"Độ rượu tính theo thể tích, không theo khối lượng: $40^\\circ$ không có nghĩa là $40\\%$ khối lượng.", "Alcohol by volume is measured in volume, not mass: $40^\\circ$ does not mean $40\\%$ by mass."⟩]
  selfCheck := [
    { q := ⟨"$500\\,\\mathrm{mL}$ rượu $20^\\circ$ chứa bao nhiêu mL etanol?", "How many mL of ethanol are in $500\\,\\mathrm{mL}$ of $20^\\circ$ spirits?"⟩, a := ⟨"$500 \\times 20 / 100 = 100\\,\\mathrm{mL}$.", "$500 \\times 20 / 100 = 100\\,\\mathrm{mL}$."⟩ },
    { q := ⟨"Trong $750\\,\\mathrm{mL}$ rượu $40^\\circ$ có bao nhiêu gam etanol?", "How many grams of ethanol are in $750\\,\\mathrm{mL}$ of $40^\\circ$ spirits?"⟩, a := ⟨"Thể tích etanol là $750 \\times 40 / 100 = 300\\,\\mathrm{mL}$, nên khối lượng là $300 \\times 0.789 \\approx 237\\,\\mathrm{g}$.", "The ethanol volume is $750 \\times 40 / 100 = 300\\,\\mathrm{mL}$, so the mass is $300 \\times 0.789 \\approx 237\\,\\mathrm{g}$."⟩ },
    { q := ⟨"Khi đun cùng một cốc ở áp suất thường, etanol hay nước sôi trước?", "At normal pressure, which boils first when heating a cup of ethanol or water?"⟩, a := ⟨"Etanol sôi trước, ở khoảng $78.3\\,^\\circ\\mathrm{C}$; nước sôi ở $100\\,^\\circ\\mathrm{C}$.", "Ethanol boils first, at about $78.3\\,^\\circ\\mathrm{C}$; water boils at $100\\,^\\circ\\mathrm{C}$."⟩ }]
  scene := {
    alt := ⟨"Chai 100 mL rượu với phần etanol và nước, và cân bằng este hóa đạt hiệu suất khoảng 66.7 %.", "A 100 mL bottle of spirits with its ethanol and water shares, and an esterification equilibrium reaching a yield of about 66.7 %."⟩
    altLong := ⟨"Mô hình 3D là một chai rượu với các hạt cam là etanol và các hạt xanh là nước, số hạt cam tăng theo độ rượu từ 0 đến 100. Đồ thị bên cạnh vẽ khối lượng etanol theo độ rượu, với một điểm đánh dấu tại 40 độ.", "The 3D model shows a bottle of spirits with amber particles for ethanol and blue ones for water; the number of amber particles rises with the alcohol by volume from 0 to 100. A graph beside it plots the ethanol mass against alcohol by volume, with a marker at 40."⟩
    caption := ⟨"Kéo độ rượu $p$ từ $0$ đến $100\\%$ cho $100\\,\\mathrm{mL}$ rượu. Công thức $m = 0.789 \\cdot p$ gam etanol; với $p = 40$ thì $m = 31.56\\,\\mathrm{g}$. Các hạt là sơ đồ, bỏ qua sự co thể tích khi pha.", "Drag the alcohol by volume $p$ from $0$ to $100\\%$ for $100\\,\\mathrm{mL}$ of spirits. The formula is $m = 0.789 \\cdot p$ grams of ethanol; with $p = 40$, $m = 31.56\\,\\mathrm{g}$. The beads are schematic and the small volume contraction on mixing is ignored."⟩
    labels := [⟨"first", ⟨"Độ rượu (%)", "ABV (%)"⟩⟩, ⟨"result", ⟨"m(C₂H₅OH) (g)", "m(C₂H₅OH) (g)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.AncolAxitEste
