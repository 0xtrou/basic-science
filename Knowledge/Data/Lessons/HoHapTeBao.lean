import Knowledge.Basic
namespace Knowledge.Data.HoHapTeBao
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def hoa (lop : Nat) : Source := { subject := .hoa, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }
private def citeBerg : String := "Berg, J. M., Tymoczko, J. L., Gatto, G. J. and Stryer, L. (2019). Biochemistry, 9th ed. W. H. Freeman."

def facts : List Fact := [
  { id := "hh-glucozo-nang-luong", concept := "ho-hap-te-bao",
    statement := ⟨"Oxi hóa hoàn toàn $1\\,\\mathrm{mol}$ glucôzơ giải phóng khoảng $686\\,\\mathrm{kcal}$.",
                  "Fully oxidising $1\\,\\mathrm{mol}$ of glucose releases about $686\\,\\mathrm{kcal}$."⟩,
    quantity := some ⟨686, 0, "kcal/mol"⟩, sources := [sinh 10] },
  { id := "hh-atp-sach", concept := "ho-hap-te-bao",
    statement := ⟨"Con số cũ thường gặp là $38$ ATP cho mỗi glucôzơ khi có oxi; đây là giá trị lý thuyết tối đa.",
                  "The older figure often quoted is $38$ ATP per glucose with oxygen; it is a theoretical maximum."⟩,
    quantity := some ⟨38, 0, ""⟩, sources := [sinh 10] },
  { id := "hh-atp-hien-nay", concept := "ho-hap-te-bao",
    statement := ⟨"Đo đạc hiện nay cho khoảng $30$ đến $32$ ATP mỗi glucôzơ (lấy giá trị giữa là $31$).",
                  "Current measurements give about $30$ to $32$ ATP per glucose (the midpoint $31$ is used)."⟩,
    quantity := some ⟨31, 0, ""⟩, sources := [ext citeBerg] },
  { id := "hh-atp-nang-luong", concept := "ho-hap-te-bao",
    statement := ⟨"Thủy phân $1\\,\\mathrm{mol}$ ATP giải phóng khoảng $7.3\\,\\mathrm{kcal}$.",
                  "Hydrolysing $1\\,\\mathrm{mol}$ of ATP releases about $7.3\\,\\mathrm{kcal}$."⟩,
    quantity := some ⟨73, -1, "kcal/mol"⟩, sources := [sinh 10] },
  { id := "hh-duong-phan", concept := "ho-hap-te-bao",
    statement := ⟨"Đường phân (ở tế bào chất, không cần oxi) tạo $2$ ATP và $2$ axit piruvic từ một glucôzơ.",
                  "Glycolysis (in the cytoplasm, no oxygen needed) makes $2$ ATP and $2$ pyruvic acid from one glucose."⟩,
    quantity := some ⟨2, 0, ""⟩, sources := [sinh 10] },
  { id := "hh-len-men", concept := "len-men",
    statement := ⟨"Lên men (không có oxi) chỉ thu được $2$ ATP từ mỗi glucôzơ.",
                  "Fermentation (without oxygen) yields only $2$ ATP per glucose."⟩,
    quantity := some ⟨2, 0, ""⟩, sources := [sinh 10] },
  { id := "hh-glucozo-mol", concept := "ho-hap-te-bao",
    statement := ⟨"Khối lượng mol của glucôzơ $\\mathrm{C_6H_{12}O_6}$ là $180\\,\\mathrm{g/mol}$.",
                  "The molar mass of glucose $\\mathrm{C_6H_{12}O_6}$ is $180\\,\\mathrm{g/mol}$."⟩,
    quantity := some ⟨180, 0, "g/mol"⟩, sources := [hoa 8] },
  { id := "hh-len-men-ruou", concept := "len-men",
    statement := ⟨"Lên men etilic: $\\mathrm{C_6H_{12}O_6} \\rightarrow 2\\,\\mathrm{C_2H_5OH} + 2\\,\\mathrm{CO_2}$; một mol glucôzơ cho $2$ mol rượu etylic.",
                  "Ethanol fermentation: $\\mathrm{C_6H_{12}O_6} \\rightarrow 2\\,\\mathrm{C_2H_5OH} + 2\\,\\mathrm{CO_2}$; one mole of glucose gives $2$ moles of ethanol."⟩,
    quantity := some ⟨2, 0, ""⟩, sources := [sinh 10] }]

def lesson : Option Lesson := some {
  slug := "ho-hap-te-bao"
  description := ⟨"Tế bào đốt glucôzơ tạo ATP: có oxi thu khoảng 31 ATP, không có oxi chỉ 2; hiệu quả phụ thuộc tỉ lệ hiếu khí.", "Cells burn glucose to make ATP: about 31 with oxygen, only 2 without; the yield depends on the aerobic share."⟩
  lead := ⟨"Bạn thở để làm gì? Không chỉ để đưa oxi vào phổi: oxi giúp tế bào đốt glucôzơ đến cùng và thu được nhiều ATP nhất. Thiếu oxi, cơ bắp chuyển sang một đường kém hiệu quả hơn rất nhiều.", "Why do you breathe? Not only to bring oxygen into the lungs: oxygen lets cells burn glucose to the end and harvest the most ATP. Without it, muscles switch to a route that is far less efficient."⟩
  concepts := ["ho-hap-te-bao", "len-men"]
  core := [
    ⟨"Hô hấp tế bào đốt glucôzơ với oxi: $\\mathrm{C_6H_{12}O_6} + 6\\,\\mathrm{O_2} \\rightarrow 6\\,\\mathrm{CO_2} + 6\\,\\mathrm{H_2O}$, và một phần năng lượng được chuyển sang ATP.", "Cellular respiration burns glucose with oxygen: $\\mathrm{C_6H_{12}O_6} + 6\\,\\mathrm{O_2} \\rightarrow 6\\,\\mathrm{CO_2} + 6\\,\\mathrm{H_2O}$, and part of the energy goes into ATP."⟩,
    ⟨"Có ba chặng: đường phân ở tế bào chất (2 ATP, không cần oxi), chu trình Crep và chuỗi chuyền electron ở ti thể; phần lớn ATP đến từ chuỗi chuyền electron và cần oxi.", "There are three stages: glycolysis in the cytoplasm ($2$ ATP, no oxygen), the Krebs cycle and the electron transport chain in mitochondria; most ATP comes from the chain, which needs oxygen."⟩,
    ⟨"Hiệu suất chỉ khoảng một phần ba: $31$ ATP giữ khoảng $33\\,\\%$ năng lượng của $686\\,\\mathrm{kcal}$, phần còn lại thành nhiệt giữ ấm cơ thể.", "Efficiency is only about one-third: $31$ ATP capture about $33\\,\\%$ of the $686\\,\\mathrm{kcal}$, and the rest becomes heat that keeps the body warm."⟩,
    ⟨"Không có oxi, lên men chỉ thu $2$ ATP mỗi glucôzơ, ít hơn khoảng $15.5$ lần; vì vậy thiếu oxi làm năng lượng tụt mạnh.", "Without oxygen, fermentation yields only $2$ ATP per glucose, about $15.5$ times fewer, so a lack of oxygen cuts energy sharply."⟩]
  sections := [
    { heading := ⟨"Tế bào đốt đường", "Cells burn sugar"⟩, paras := [
      ⟨"Glucôzơ là nhiên liệu. Nếu đốt cháy $1\\,\\mathrm{mol}$ glucôzơ bằng lửa, khoảng $686\\,\\mathrm{kcal}$ thoát ra dưới dạng nhiệt trong một lần. Tế bào không làm vậy: nó lấy năng lượng qua nhiều bước nhỏ và giữ một phần trong ATP.", "Glucose is the fuel. Burning $1\\,\\mathrm{mol}$ of glucose in one flash releases about $686\\,\\mathrm{kcal}$ as heat. Cells do not do that: they take the energy in many small steps and keep part of it in ATP."⟩] },
    { heading := ⟨"Hiệu suất: bao nhiêu thành ATP", "Yield: how much becomes ATP"⟩, paras := [
      ⟨"Giả sử tỉ lệ $p\\,\\%$ glucôzơ được hô hấp hoàn toàn cho $31$ ATP, phần còn lại lên men cho $2$ ATP. Số ATP trung bình mỗi glucôzơ là:", "Suppose a share $p\\,\\%$ of glucose is fully respired for $31$ ATP and the rest is fermented for $2$ ATP. The average ATP per glucose is:"⟩,
      ⟨"$\\mathrm{ATP} = 31 \\times \\dfrac{p}{100} + 2 \\times \\left(1 - \\dfrac{p}{100}\\right) = 2 + \\dfrac{29\\,p}{100}$", "$\\mathrm{ATP} = 31 \\times \\dfrac{p}{100} + 2 \\times \\left(1 - \\dfrac{p}{100}\\right) = 2 + \\dfrac{29\\,p}{100}$"⟩,
      ⟨"Trong đó $p$ là tỉ lệ hiếu khí (phần trăm), $31$ và $2$ là số ATP mỗi glucôzơ theo hai đường. Mô hình giả định mỗi glucôzơ chỉ đi theo một trong hai đường. Ví dụ với $p = 50$: $2 + 29 \\times 50 / 100 = 16.5$ ATP mỗi glucôzơ. Con số $38$ cũ là giá trị lý thuyết tối đa, nên không dùng để tính thực tế.", "Here $p$ is the aerobic share in percent, and $31$ and $2$ are the ATP per glucose on each route. The model assumes each glucose takes only one route. Example with $p = 50$: $2 + 29 \\times 50 / 100 = 16.5$ ATP per glucose. The old figure $38$ is a theoretical maximum and is not used for real yields."⟩] },
    { heading := ⟨"Ba chặng của hô hấp", "The three stages of respiration"⟩, paras := [
      ⟨"Đường phân không cần oxi. Chu trình Crep và chuỗi chuyền electron chỉ chạy đầy đủ khi có oxi.", "Glycolysis needs no oxygen. The Krebs cycle and the electron transport chain run fully only when oxygen is present."⟩],
      table := some {
        caption := ⟨"Ba chặng hô hấp tế bào", "The three stages of cellular respiration"⟩
        header := [⟨"Chặng", "Stage"⟩, ⟨"Ở đâu", "Where"⟩, ⟨"Cần oxi", "Needs oxygen"⟩, ⟨"ATP mỗi glucôzơ", "ATP per glucose"⟩]
        rows := [
          [⟨"Đường phân", "Glycolysis"⟩, ⟨"Tế bào chất", "Cytoplasm"⟩, ⟨"Không", "No"⟩, .both "$2$"],
          [⟨"Chu trình Crep", "Krebs cycle"⟩, ⟨"Chất nền ti thể", "Mitochondrial matrix"⟩, ⟨"Gián tiếp", "Indirectly"⟩, .both "$2$"],
          [⟨"Chuỗi chuyền electron", "Electron transport chain"⟩, ⟨"Màng trong ti thể", "Inner mitochondrial membrane"⟩, ⟨"Có", "Yes"⟩, ⟨"Phần lớn trong tổng $31$", "Most of the total $31$"⟩]
        ]
      } },
    { heading := ⟨"Không có oxi: lên men", "Without oxygen: fermentation"⟩, paras := [
      ⟨"Lên men sinh ATP khi thiếu oxi, nhưng chỉ $2$ ATP mỗi glucôzơ. Men rượu biến glucôzơ thành rượu etylic và $\\mathrm{CO_2}$, còn cơ bắp làm việc mạnh tạo axit lactic. Làm bánh mì, ủ rượu và làm sữa chua đều dựa vào lên men.", "Fermentation makes ATP when oxygen is short, but only $2$ ATP per glucose. Yeast turns glucose into ethanol and $\\mathrm{CO_2}$, and hard-working muscle makes lactic acid. Bread-making, wine and yogurt all rely on fermentation."⟩] }]
  confusions := [
    ⟨"Hô hấp tế bào khác với thở: thở là đưa khí vào và ra phổi, còn hô hấp tế bào là chuỗi phản ứng bên trong tế bào.", "Cellular respiration is not breathing: breathing moves air in and out of the lungs, while cellular respiration is a chain of reactions inside cells."⟩,
    ⟨"Hô hấp tế bào xảy ra ở mọi tế bào sống, cả ban ngày lẫn ban đêm, không chỉ ở động vật.", "Cellular respiration happens in every living cell, by day and by night, not only in animals."⟩,
    ⟨"Con số $38$ ATP từng được dạy phổ biến là giá trị tối đa lý thuyết; số đo gần đây khoảng $30$ đến $32$.", "The $38$ ATP once widely taught is a theoretical maximum; recent measurements give about $30$ to $32$."⟩]
  selfCheck := [
    { q := ⟨"Một glucôzơ cho bao nhiêu ATP khi có oxi và khi không có oxi, theo số đo hiện nay?", "By current measurements, how many ATP does one glucose give with oxygen and without it?"⟩, a := ⟨"Khoảng $31$ ATP khi có oxi và $2$ ATP khi không có oxi; tỉ số khoảng $15.5$.", "About $31$ ATP with oxygen and $2$ without; the ratio is about $15.5$."⟩ },
    { q := ⟨"Hô hấp hoàn toàn $180\\,\\mathrm{g}$ glucôzơ tiêu thụ bao nhiêu gam oxi?", "How many grams of oxygen does full respiration of $180\\,\\mathrm{g}$ of glucose use?"⟩, a := ⟨"Theo phương trình, $6$ mol $\\mathrm{O_2}$ tương ứng $6 \\times 32 = 192\\,\\mathrm{g}$.", "From the equation, $6$ moles of $\\mathrm{O_2}$ is $6 \\times 32 = 192\\,\\mathrm{g}$."⟩ },
    { q := ⟨"Nếu tỉ lệ hiếu khí $p = 0$ và $p = 100$, số ATP trung bình mỗi glucôzơ là bao nhiêu?", "If the aerobic share is $p = 0$ and $p = 100$, what is the average ATP per glucose?"⟩, a := ⟨"$2 + 29 \\times 0 / 100 = 2$ khi $p = 0$, và $2 + 29 \\times 100 / 100 = 31$ khi $p = 100$.", "$2 + 29 \\times 0 / 100 = 2$ at $p = 0$, and $2 + 29 \\times 100 / 100 = 31$ at $p = 100$."⟩ }]
  scene := {
    alt := ⟨"Các khối ATP xếp trên bảng, khối cam không cần oxi; đồ thị ATP mỗi glucôzơ theo tỉ lệ hiếu khí.", "Rows of ATP blocks, amber ones need no oxygen; a graph of ATP per glucose against aerobic share."⟩
    altLong := ⟨"Mỗi khối là một ATP thu được từ một glucôzơ. Hai khối cam có được mà không cần oxi, các khối xanh cần oxi. Đồ thị ATP = 2 + 29p/100 từ 0 đến 100 % chỉ điểm đang chọn.", "Each block is one ATP gained per glucose. The two amber blocks need no oxygen; the cyan ones do. A graph of ATP = 2 + 29p/100 from 0 to 100 % marks the chosen point."⟩
    caption := ⟨"Kéo tỉ lệ hiếu khí $p$ từ $0$ đến $100\\,\\%$; ví dụ $p = 50\\,\\%$ cho $16.5$ ATP mỗi glucôzơ. Công thức $\\mathrm{ATP} = 2 + 29p/100$ dùng giá trị $31$ và $2$; chiều cao khối và màu chỉ minh họa.", "Drag the aerobic share $p$ from $0$ to $100\\,\\%$; example $p = 50\\,\\%$ gives $16.5$ ATP per glucose. The formula $\\mathrm{ATP} = 2 + 29p/100$ uses $31$ and $2$; block heights and colours are illustrative."⟩
    labels := [⟨"first", ⟨"Hiếu khí (%)", "Aerobic (%)"⟩⟩, ⟨"result", ⟨"ATP / glucôzơ", "ATP / glucose"⟩⟩]
  }
}
end Knowledge.Data.HoHapTeBao
