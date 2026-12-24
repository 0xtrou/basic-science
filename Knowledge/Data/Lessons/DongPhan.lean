import Knowledge.Basic
namespace Knowledge.Data.DongPhan
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }

def facts : List Fact := [
  { id := "dp-dinh-nghia", concept := "dong-phan",
    statement := ⟨"Đồng phân là các chất khác nhau có cùng công thức phân tử.", "Isomers are different substances with the same molecular formula."⟩,
    sources := [hoa 11] },
  { id := "dp-c5", concept := "dong-phan",
    statement := ⟨"Pentan $\\mathrm{C_5H_{12}}$ có $3$ đồng phân cấu tạo.", "Pentane $\\mathrm{C_5H_{12}}$ has $3$ structural isomers."⟩,
    quantity := some ⟨3, 0, ""⟩, sources := [hoa 11] },
  { id := "dp-c10", concept := "dong-phan",
    statement := ⟨"Decan $\\mathrm{C_{10}H_{22}}$ có $75$ đồng phân cấu tạo.", "Decane $\\mathrm{C_{10}H_{22}}$ has $75$ structural isomers."⟩,
    quantity := some ⟨75, 0, ""⟩,
    sources := [{ subject := .hoa, lop := 0, ext := some "Henze, H. R. and Blair, C. M. (1931). The number of isomeric hydrocarbons of the methane series. Journal of the American Chemical Society 53(8), 3077-3085." }] },
  { id := "dp-c2h6o", concept := "dong-phan",
    statement := ⟨"Công thức $\\mathrm{C_2H_6O}$ ứng với rượu etylic sôi ở khoảng $78\\,^\\circ\\mathrm{C}$ và đimetyl ete sôi ở khoảng $-24\\,^\\circ\\mathrm{C}$.", "The formula $\\mathrm{C_2H_6O}$ fits ethanol, which boils at about $78\\,^\\circ\\mathrm{C}$, and dimethyl ether, which boils at about $-24\\,^\\circ\\mathrm{C}$."⟩,
    quantity := some ⟨78, 0, "°C"⟩, sources := [hoa 11] }
]

def lesson : Option Lesson := some {
  slug := "dong-phan"
  description := ⟨"Vì sao cùng một công thức phân tử vẫn cho nhiều chất khác nhau: cách nối nguyên tử quyết định tính chất và số đồng phân.", "Why one molecular formula can give several substances: how the atoms are joined sets the properties and the number of isomers."⟩
  lead := ⟨"Vì sao rượu etylic trong ly và đimetyl ete trong bình khí có cùng công thức $\\mathrm{C_2H_6O}$ mà lại khác hẳn nhau?", "Why do ethanol in a glass and dimethyl ether in a gas can, both $\\mathrm{C_2H_6O}$, behave so differently?"⟩
  concepts := ["dong-phan"]
  core := [
    ⟨"Đồng phân là các chất có cùng số nguyên tử mỗi loại nhưng khác cách nối hoặc cách sắp xếp trong không gian.", "Isomers have the same numbers of each kind of atom but differ in how the atoms are joined or arranged in space."⟩,
    ⟨"Số đồng phân tăng rất nhanh theo số cacbon: ankan $\\mathrm{C_nH_{2n+2}}$ có $1$ đồng phân khi $n \\le 3$, $3$ khi $n = 5$ và $75$ khi $n = 10$.", "The count rises fast with carbon number: alkanes $\\mathrm{C_nH_{2n+2}}$ have $1$ isomer for $n \\le 3$, $3$ for $n = 5$ and $75$ for $n = 10$."⟩,
    ⟨"Cách nối khác nhau đổi nhiệt độ sôi: ba pentan sôi ở khoảng $36\\,^\\circ\\mathrm{C}$, $28\\,^\\circ\\mathrm{C}$ và $9.5\\,^\\circ\\mathrm{C}$.", "Different joins change the boiling point: the three pentanes boil at about $36\\,^\\circ\\mathrm{C}$, $28\\,^\\circ\\mathrm{C}$ and $9.5\\,^\\circ\\mathrm{C}$."⟩,
    ⟨"Xoay một liên kết đơn không tạo đồng phân mới. Đổi thứ tự nối nguyên tử thì được đồng phân cấu tạo khác.", "Rotating a single bond creates no new isomer. Changing the order in which atoms are joined gives a different structural isomer."⟩,
    ⟨"Hai dạng ảnh gương của một phân tử, như hai dạng của axit amin, không chồng khít lên nhau và cơ thể vẫn phân biệt được chúng.", "Mirror-image molecules, such as the two forms of an amino acid, do not overlap, and the body tells them apart."⟩]
  sections := [
    { heading := ⟨"Cùng công thức, khác cấu tạo", "Same formula, different structure"⟩, paras := [
      ⟨"Công thức phân tử chỉ cho biết số nguyên tử mỗi loại; công thức cấu tạo cho biết các nguyên tử nối với nhau thế nào. Rượu etylic là $\\mathrm{CH_3CH_2OH}$, còn đimetyl ete là $\\mathrm{CH_3OCH_3}$. Cả hai đều có $2$ cacbon, $6$ hiđro và $1$ oxi, nhưng oxi nằm ở chỗ khác, nên là hai chất riêng.",
       "A molecular formula only says how many atoms of each kind there are; a structural formula shows how they are joined. Ethanol is $\\mathrm{CH_3CH_2OH}$ and dimethyl ether is $\\mathrm{CH_3OCH_3}$. Both have $2$ carbons, $6$ hydrogens and $1$ oxygen, but the oxygen sits in a different place, so they are two separate substances."⟩] },
    { heading := ⟨"Đếm đồng phân của ankan", "Counting alkane isomers"⟩, paras := [
      ⟨"Với ankan $\\mathrm{C_nH_{2n+2}}$, số đồng phân cấu tạo là số khung cacbon khác nhau có $n$ nguyên tử cacbon. Mô hình đếm khung cacbon và không đếm ảnh gương; với $n$ từ $1$ đến $10$, các giá trị là $1, 1, 1, 2, 3, 5, 9, 18, 35, 75$.",
       "For alkanes $\\mathrm{C_nH_{2n+2}}$, the number of structural isomers is the number of different carbon skeletons with $n$ carbon atoms. The model counts carbon skeletons and leaves out mirror images; for $n$ from $1$ to $10$ the values are $1, 1, 1, 2, 3, 5, 9, 18, 35, 75$."⟩,
      ⟨"Ví dụ: với $n = 5$, số đồng phân là $3$.", "Example: with $n = 5$, the number of isomers is $3$."⟩],
      table := some {
        caption := ⟨"Số đồng phân cấu tạo của một số ankan", "Structural isomers of some alkanes"⟩
        header := [⟨"n", "n"⟩, ⟨"Công thức", "Formula"⟩, ⟨"Số đồng phân", "Number of isomers"⟩]
        rows := [
          [⟨"$4$", "$4$"⟩, ⟨"$\\mathrm{C_4H_{10}}$", "$\\mathrm{C_4H_{10}}$"⟩, ⟨"$2$", "$2$"⟩],
          [⟨"$5$", "$5$"⟩, ⟨"$\\mathrm{C_5H_{12}}$", "$\\mathrm{C_5H_{12}}$"⟩, ⟨"$3$", "$3$"⟩],
          [⟨"$6$", "$6$"⟩, ⟨"$\\mathrm{C_6H_{14}}$", "$\\mathrm{C_6H_{14}}$"⟩, ⟨"$5$", "$5$"⟩],
          [⟨"$10$", "$10$"⟩, ⟨"$\\mathrm{C_{10}H_{22}}$", "$\\mathrm{C_{10}H_{22}}$"⟩, ⟨"$75$", "$75$"⟩]] } },
    { heading := ⟨"Đồng phân khác nhau ở tính chất", "Isomers differ in their properties"⟩, paras := [
      ⟨"Ba pentan $\\mathrm{C_5H_{12}}$ gồm một mạch thẳng và hai dạng nhánh. Dạng càng tròn, các phân tử tiếp xúc với nhau càng ít nên sôi ở nhiệt độ thấp hơn; vì vậy mạch thẳng sôi cao nhất và dạng tròn nhất sôi thấp nhất.",
       "The three pentanes $\\mathrm{C_5H_{12}}$ are one straight chain and two branched forms. The rounder the shape, the fewer contacts between molecules and the lower the boiling point; so the straight chain boils highest and the roundest form lowest."⟩,
      ⟨"Glucozơ và fructozơ đều là $\\mathrm{C_6H_{12}O_6}$ nhưng là hai chất khác nhau, vì cấu tạo khác nhau.", "Glucose and fructose are both $\\mathrm{C_6H_{12}O_6}$ but are two different substances, because their structures differ."⟩] }
  ]
  confusions := [
    ⟨"Cùng công thức phân tử là cùng một chất: thực ra một công thức có thể ứng với nhiều chất, như rượu etylic và đimetyl ete.", "Same molecular formula means same substance: in fact one formula can name several substances, such as ethanol and dimethyl ether."⟩,
    ⟨"Xoay hay vẽ gập mạch cacbon ra đồng phân mới: xoay một liên kết đơn không đổi chất; chỉ đổi thứ tự nối nguyên tử mới tạo đồng phân cấu tạo.", "Turning or redrawing a carbon chain makes a new isomer: rotating a single bond keeps the same substance; only changing the order of joins gives a structural isomer."⟩,
    ⟨"Số đồng phân tăng đều theo số cacbon: thực ra con số tăng rất nhanh, từ $1$ ở $n = 3$ đến $75$ ở $n = 10$.", "The number of isomers rises steadily with carbon: in fact it climbs fast, from $1$ at $n = 3$ to $75$ at $n = 10$."⟩]
  selfCheck := [
    { q := ⟨"Ankan $\\mathrm{C_5H_{12}}$ và $\\mathrm{C_6H_{14}}$ lần lượt có bao nhiêu đồng phân cấu tạo?", "How many structural isomers do the alkanes $\\mathrm{C_5H_{12}}$ and $\\mathrm{C_6H_{14}}$ have?"⟩,
      a := ⟨"$\\mathrm{C_5H_{12}}$ có $3$ và $\\mathrm{C_6H_{14}}$ có $5$ đồng phân cấu tạo, theo bảng số đồng phân theo $n$.", "$\\mathrm{C_5H_{12}}$ has $3$ and $\\mathrm{C_6H_{14}}$ has $5$ structural isomers, according to the table of counts by $n$."⟩ },
    { q := ⟨"Vì sao rượu etylic và đimetyl ete là hai chất khác nhau dù cùng $\\mathrm{C_2H_6O}$?", "Why are ethanol and dimethyl ether two different substances although both are $\\mathrm{C_2H_6O}$?"⟩,
      a := ⟨"Rượu etylic $\\mathrm{CH_3CH_2OH}$ có nhóm $\\mathrm{OH}$ gắn vào cacbon, còn đimetyl ete $\\mathrm{CH_3OCH_3}$ có oxi nằm giữa hai nhóm $\\mathrm{CH_3}$. Cách nối khác nhau cho nhiệt độ sôi khác nhau, khoảng $78\\,^\\circ\\mathrm{C}$ và $-24\\,^\\circ\\mathrm{C}$.", "Ethanol $\\mathrm{CH_3CH_2OH}$ has an $\\mathrm{OH}$ group bonded to carbon, while dimethyl ether $\\mathrm{CH_3OCH_3}$ has the oxygen between two $\\mathrm{CH_3}$ groups. The different joins give different boiling points, about $78\\,^\\circ\\mathrm{C}$ and $-24\\,^\\circ\\mathrm{C}$."⟩ },
    { q := ⟨"Glucozơ và fructozơ có phải là một chất không? Vì sao?", "Are glucose and fructose one substance? Why?"⟩,
      a := ⟨"Không. Cả hai đều là $\\mathrm{C_6H_{12}O_6}$ nhưng cấu tạo khác nhau, nên là hai đồng phân.", "No. Both are $\\mathrm{C_6H_{12}O_6}$ but their structures differ, so they are two isomers."⟩ }]
  scene := {
    alt := ⟨"Mạch cacbon thẳng ở trên, mạch nhánh ở dưới; mỗi hạt hồng là một đồng phân, số hạt tăng theo n.", "A straight carbon chain above and a branched one below; each pink bead is one isomer, and the count grows with n."⟩
    altLong := ⟨"Trên là mạch cacbon thẳng, dưới là một mạch nhánh khi có thể. Mỗi hạt hồng ở dưới cùng là một đồng phân. Kéo n từ 1 đến 10 để thấy số đồng phân tăng rất nhanh.", "A straight carbon chain sits above and a branched chain below where possible. Each pink bead at the bottom is one isomer. Drag n from 1 to 10 to see the number of isomers climb quickly."⟩
    caption := ⟨"Kéo $n$ từ $1$ đến $10$ để xem số đồng phân cấu tạo của ankan $\\mathrm{C_nH_{2n+2}}$ tăng nhanh. Ví dụ: với $n = 5$ thì số đồng phân là $3$. Hình là minh họa; mô hình đếm khung cacbon và không đếm ảnh gương.", "Drag $n$ from $1$ to $10$ to see the number of structural isomers of $\\mathrm{C_nH_{2n+2}}$ climb fast. Example: with $n = 5$ the count is $3$. The drawing is an illustration; the model counts carbon skeletons and leaves out mirror images."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"Số đồng phân", "Number of isomers"⟩⟩]
    data := []
  }
}
end Knowledge.Data.DongPhan
