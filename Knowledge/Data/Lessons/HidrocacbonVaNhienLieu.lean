import Knowledge.Basic
namespace Knowledge.Data.HidrocacbonVaNhienLieu
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }
private def ext (subject : Subject) (cite : String) : Source := { subject, lop := 0, ext := some cite }
private def citeNist : String := "NIST Chemistry WebBook, SRD 69, National Institute of Standards and Technology, https://webbook.nist.gov"

/-- Facts of lesson `hidrocacbon-va-nhien-lieu`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "hc-hoa-tri-c", concept := "hop-chat-huu-co",
    statement := ⟨"Trong hợp chất hữu cơ, cacbon luôn có hóa trị $\\mathrm{IV}$, tức tạo được bốn liên kết.",
                  "In organic compounds carbon always has valence $\\mathrm{IV}$, forming four bonds."⟩,
    quantity := some ⟨4, 0, ""⟩, sources := [hoa 9] },
  { id := "hc-kk-mol", concept := "hidrocacbon",
    statement := ⟨"Khối lượng mol trung bình của không khí là $29\\,\\mathrm{g/mol}$, nên khí nào nhẹ hơn $29\\,\\mathrm{g/mol}$ thì nổi lên trên không khí.",
                  "The average molar mass of air is $29\\,\\mathrm{g/mol}$, so a gas lighter than $29\\,\\mathrm{g/mol}$ rises above air."⟩,
    quantity := some ⟨29, 0, "g/mol"⟩, sources := [hoa 8] },
  { id := "hc-goc-metan", concept := "hidrocacbon",
    statement := ⟨"Metan $\\mathrm{CH_4}$ có hình tứ diện, các góc $\\mathrm{H–C–H}$ khoảng $109.5^\\circ$.",
                  "Methane $\\mathrm{CH_4}$ is tetrahedral, with $\\mathrm{H–C–H}$ angles of about $109.5^\\circ$."⟩,
    quantity := some ⟨1095, -1, "°"⟩, sources := [hoa 11] },
  { id := "hc-goc-etilen", concept := "hidrocacbon",
    statement := ⟨"Etilen $\\mathrm{C_2H_4}$ có phân tử phẳng, các góc khoảng $120^\\circ$; giữa hai cacbon có liên kết đôi.",
                  "Ethylene $\\mathrm{C_2H_4}$ is planar, with angles of about $120^\\circ$; there is a double bond between the two carbons."⟩,
    quantity := some ⟨120, 0, "°"⟩, sources := [hoa 11] },
  { id := "hc-goc-axetilen", concept := "hidrocacbon",
    statement := ⟨"Axetilen $\\mathrm{C_2H_2}$ có phân tử thẳng, góc $180^\\circ$; giữa hai cacbon có liên kết ba.",
                  "Acetylene $\\mathrm{C_2H_2}$ is linear, with an angle of $180^\\circ$; there is a triple bond between the two carbons."⟩,
    quantity := some ⟨180, 0, "°"⟩, sources := [hoa 11] },
  { id := "hc-dh-metan", concept := "nhien-lieu",
    statement := ⟨"Đốt cháy hoàn toàn $1\\,\\mathrm{mol}$ metan tỏa khoảng $890\\,\\mathrm{kJ}$.",
                  "Complete combustion of $1\\,\\mathrm{mol}$ of methane releases about $890\\,\\mathrm{kJ}$."⟩,
    quantity := some ⟨8903, -1, "kJ/mol"⟩, sources := [ext .hoa citeNist] },
  { id := "hc-dh-etanol", concept := "nhien-lieu",
    statement := ⟨"Đốt cháy hoàn toàn $1\\,\\mathrm{mol}$ etanol (rượu etylic) tỏa khoảng $1367\\,\\mathrm{kJ}$.",
                  "Complete combustion of $1\\,\\mathrm{mol}$ of ethanol releases about $1367\\,\\mathrm{kJ}$."⟩,
    quantity := some ⟨1367, 0, "kJ/mol"⟩, sources := [ext .hoa citeNist] },
  { id := "hc-dh-octan", concept := "nhien-lieu",
    statement := ⟨"Đốt cháy hoàn toàn $1\\,\\mathrm{mol}$ octan (thành phần chính của xăng) tỏa khoảng $5470\\,\\mathrm{kJ}$.",
                  "Complete combustion of $1\\,\\mathrm{mol}$ of octane (the main component of petrol) releases about $5470\\,\\mathrm{kJ}$."⟩,
    quantity := some ⟨547, 1, "kJ/mol"⟩, sources := [ext .hoa citeNist] },
  { id := "hc-dh-hidro", concept := "nhien-lieu",
    statement := ⟨"Đốt cháy $1\\,\\mathrm{mol}$ hiđro (tạo nước lỏng) tỏa khoảng $286\\,\\mathrm{kJ}$.",
                  "Burning $1\\,\\mathrm{mol}$ of hydrogen (to liquid water) releases about $286\\,\\mathrm{kJ}$."⟩,
    quantity := some ⟨2858, -1, "kJ/mol"⟩, sources := [ext .hoa citeNist] },
  { id := "hc-dh-cacbon", concept := "nhien-lieu",
    statement := ⟨"Đốt cháy $1\\,\\mathrm{mol}$ cacbon (than chì) tỏa khoảng $394\\,\\mathrm{kJ}$.",
                  "Burning $1\\,\\mathrm{mol}$ of carbon (graphite) releases about $394\\,\\mathrm{kJ}$."⟩,
    quantity := some ⟨3935, -1, "kJ/mol"⟩, sources := [ext .hoa citeNist] }]

def lesson : Option Lesson := some {
  slug := "hidrocacbon-va-nhien-lieu"
  description := ⟨"Vì sao metan, etilen và axetilen có hình dạng khác nhau, và đốt một kilôgam nhiên liệu thải ra bao nhiêu CO₂.", "Why methane, ethylene and acetylene differ in shape, and how much CO₂ one kilogram of fuel releases when burned."⟩
  lead := ⟨"Gas, xăng và than đều cháy tỏa nhiệt, nhưng cùng một kilôgam thì loại nào cho nhiều nhiệt hơn, loại nào thải nhiều khí $\\mathrm{CO_2}$ hơn? Muốn trả lời, phải hiểu hiđrocacbon, những phân tử chỉ gồm cacbon và hiđro.", "Gas, petrol and charcoal all burn and release heat, but per kilogram which gives the most heat, and which releases the most $\\mathrm{CO_2}$? Answering needs hydrocarbons, molecules made only of carbon and hydrogen."⟩
  concepts := ["hop-chat-huu-co", "hidrocacbon", "nhien-lieu"]
  core := [
    ⟨"**Cacbon hóa trị IV**, tạo được bốn liên kết, nên các nguyên tử cacbon nối thành mạch dài hoặc mạch vòng. Hiđrocacbon chỉ gồm $\\mathrm{C}$ và $\\mathrm{H}$.", "**Carbon has valence IV** and forms four bonds, so carbon atoms link into long chains or rings. Hydrocarbons contain only $\\mathrm{C}$ and $\\mathrm{H}$."⟩,
    ⟨"Metan $\\mathrm{CH_4}$ có liên kết đơn và góc $109.5^\\circ$; etilen $\\mathrm{C_2H_4}$ có liên kết đôi và góc $120^\\circ$; axetilen $\\mathrm{C_2H_2}$ có liên kết ba và góc $180^\\circ$.", "Methane $\\mathrm{CH_4}$ has single bonds and angles of $109.5^\\circ$; ethylene $\\mathrm{C_2H_4}$ has a double bond and $120^\\circ$ angles; acetylene $\\mathrm{C_2H_2}$ has a triple bond and $180^\\circ$ angles."⟩,
    ⟨"Đốt hiđrocacbon hoàn toàn tạo $\\mathrm{CO_2}$, $\\mathrm{H_2O}$ và tỏa nhiệt. Thiếu oxi thì sinh khí $\\mathrm{CO}$ rất độc và muội than.", "Complete combustion of a hydrocarbon gives $\\mathrm{CO_2}$, $\\mathrm{H_2O}$ and heat. Too little oxygen gives toxic $\\mathrm{CO}$ and soot."⟩,
    ⟨"Ankan $\\mathrm{C_nH_{2n+2}}$ thải $\\dfrac{44n}{14n + 2}\\,\\mathrm{kg}$ $\\mathrm{CO_2}$ cho mỗi kilôgam nhiên liệu đốt hết; năng lượng trên mỗi kilôgam bằng nhiệt đốt mol chia cho khối lượng mol.", "An alkane $\\mathrm{C_nH_{2n+2}}$ releases $\\dfrac{44n}{14n + 2}\\,\\mathrm{kg}$ of $\\mathrm{CO_2}$ per kilogram of fuel burned; energy per kilogram is the molar heat of combustion divided by the molar mass."⟩]
  sections := [
    { heading := ⟨"Mô hình: đốt ankan và khối lượng khí thải", "The model: burning alkanes and the mass of exhaust gas"⟩, paras := [
      ⟨"Mô hình giả định: ankan $\\mathrm{C_nH_{2n+2}}$ cháy hoàn toàn, với $n$ là số nguyên tử cacbon (số nguyên $n \\geq 1$):", "The model assumes an alkane $\\mathrm{C_nH_{2n+2}}$ burns completely, with $n$ the number of carbon atoms (a whole number, $n \\geq 1$):"⟩,
      ⟨"$\\mathrm{C_nH_{2n+2}} + \\dfrac{3n+1}{2}\\,\\mathrm{O_2} \\rightarrow n\\,\\mathrm{CO_2} + (n+1)\\,\\mathrm{H_2O}$", "$\\mathrm{C_nH_{2n+2}} + \\dfrac{3n+1}{2}\\,\\mathrm{O_2} \\rightarrow n\\,\\mathrm{CO_2} + (n+1)\\,\\mathrm{H_2O}$"⟩,
      ⟨"Vì mỗi mol nhiên liệu tạo $n$ mol $\\mathrm{CO_2}$, khối lượng mol nhiên liệu là $14n + 2\\,\\mathrm{g/mol}$ và của $\\mathrm{CO_2}$ là $44\\,\\mathrm{g/mol}$, nên:", "Each mole of fuel gives $n$ moles of $\\mathrm{CO_2}$, the fuel's molar mass is $14n + 2\\,\\mathrm{g/mol}$ and that of $\\mathrm{CO_2}$ is $44\\,\\mathrm{g/mol}$, so:"⟩,
      ⟨"$\\dfrac{m(\\mathrm{CO_2})}{m(\\mathrm{C_nH_{2n+2}})} = \\dfrac{44n}{14n + 2}$", "$\\dfrac{m(\\mathrm{CO_2})}{m(\\mathrm{C_nH_{2n+2}})} = \\dfrac{44n}{14n + 2}$"⟩,
      ⟨"Ví dụ với metan ($n = 1$): $\\dfrac{44}{16} = 2.75$, tức đốt $1\\,\\mathrm{kg}$ metan thải khoảng $2.75\\,\\mathrm{kg}$ $\\mathrm{CO_2}$.", "Worked example with methane ($n = 1$): $\\dfrac{44}{16} = 2.75$, so burning $1\\,\\mathrm{kg}$ of methane releases about $2.75\\,\\mathrm{kg}$ of $\\mathrm{CO_2}$."⟩] },
    { heading := ⟨"Bốn hiđrocacbon quen thuộc", "Four familiar hydrocarbons"⟩, paras := [
      ⟨"Metan có liên kết đơn và hình tứ diện. Etilen có liên kết đôi, phân tử phẳng. Axetilen có liên kết ba và thẳng. Benzen $\\mathrm{C_6H_6}$ là vòng sáu cạnh đều, với mọi góc $120^\\circ$ và các liên kết nằm trong vòng.", "Methane has single bonds and a tetrahedral shape. Ethylene has a double bond and a flat molecule. Acetylene has a triple bond and is linear. Benzene $\\mathrm{C_6H_6}$ is a regular six-sided ring with $120^\\circ$ angles throughout."⟩,
      ⟨"Hình dạng này quyết định tính chất: liên kết đôi và ba dễ tham gia phản ứng hơn liên kết đơn. Xem thêm [Oxi, không khí và sự cháy](lesson:oxi-khong-khi-su-chay) để biết vì sao đốt cần oxi.", "The shape sets the behaviour: double and triple bonds react more readily than single bonds. See also [Oxygen, air and combustion](lesson:oxi-khong-khi-su-chay) for why burning needs oxygen."⟩] },
    { heading := ⟨"Cân nhiên liệu: năng lượng và khí thải", "Weighing fuels: energy and exhaust gas"⟩, paras := [
      ⟨"Năng lượng trên mỗi kilôgam là nhiệt đốt mol chia cho khối lượng mol: hiđro $\\dfrac{285.8}{2} \\approx 142.9\\,\\mathrm{MJ/kg}$; metan $\\dfrac{890.3}{16} \\approx 55.6\\,\\mathrm{MJ/kg}$; octan $\\dfrac{5470}{114} \\approx 48.0\\,\\mathrm{MJ/kg}$; etanol $\\dfrac{1367}{46} \\approx 29.7\\,\\mathrm{MJ/kg}$; cacbon $\\dfrac{393.5}{12} \\approx 32.8\\,\\mathrm{MJ/kg}$.", "Energy per kilogram is the molar heat divided by the molar mass: hydrogen $\\dfrac{285.8}{2} \\approx 142.9\\,\\mathrm{MJ/kg}$; methane $\\dfrac{890.3}{16} \\approx 55.6\\,\\mathrm{MJ/kg}$; octane $\\dfrac{5470}{114} \\approx 48.0\\,\\mathrm{MJ/kg}$; ethanol $\\dfrac{1367}{46} \\approx 29.7\\,\\mathrm{MJ/kg}$; carbon $\\dfrac{393.5}{12} \\approx 32.8\\,\\mathrm{MJ/kg}$."⟩,
      ⟨"Tính theo mỗi MJ, metan thải khoảng $49\\,\\mathrm{g}$ $\\mathrm{CO_2}$, than chì khoảng $112\\,\\mathrm{g}$, còn hiđro không thải $\\mathrm{CO_2}$ vì không có cacbon. Hiđro nhiều năng lượng nhất nhưng khó chứa; etanol có oxi trong phân tử nên ít năng lượng hơn trên mỗi kilôgam.", "Per MJ, methane releases about $49\\,\\mathrm{g}$ of $\\mathrm{CO_2}$ and graphite about $112\\,\\mathrm{g}$, while hydrogen releases no $\\mathrm{CO_2}$ because it has no carbon. Hydrogen holds the most energy per kilogram but is hard to store; ethanol carries oxygen in its molecule, so it gives less energy per kilogram."⟩] }]
  confusions := [
    ⟨"Hữu cơ không có nghĩa là an toàn hay sạch. Xăng là chất hữu cơ, và đốt nó vẫn thải $\\mathrm{CO_2}$.", "Organic does not mean safe or clean. Petrol is an organic substance, and burning it still releases $\\mathrm{CO_2}$."⟩,
    ⟨"Metan nhẹ hơn không khí, nhưng khí gas nấu ăn như propan và butan nặng hơn không khí, nên tụ ở sàn khi rò rỉ.", "Methane is lighter than air, but cooking gas such as propane and butane is heavier, so it pools at floor level when it leaks."⟩,
    ⟨"Nhiên liệu cần oxi để cháy hết. Bếp gas thiếu oxi sinh khí $\\mathrm{CO}$ độc, không phải $\\mathrm{CO_2}$.", "Fuel needs oxygen to burn completely. A gas stove short of oxygen makes toxic $\\mathrm{CO}$, not $\\mathrm{CO_2}$."⟩]
  selfCheck := [
    { q := ⟨"Etilen có công thức gì, và liên kết đôi nghĩa là gì?", "What is the formula of ethylene, and what does a double bond mean?"⟩, a := ⟨"Công thức $\\mathrm{C_2H_4}$. Liên kết đôi là hai cặp electron dùng chung giữa hai nguyên tử cacbon, khiến phân tử phẳng với góc khoảng $120^\\circ$.", "The formula is $\\mathrm{C_2H_4}$. A double bond is two shared electron pairs between the two carbon atoms, which makes the molecule flat with angles of about $120^\\circ$."⟩ },
    { q := ⟨"$16\\,\\mathrm{g}$ metan cháy hoàn toàn tỏa bao nhiêu kJ?", "How many kJ does $16\\,\\mathrm{g}$ of methane release on complete combustion?"⟩, a := ⟨"$16\\,\\mathrm{g}$ metan là $1\\,\\mathrm{mol}$, và theo bảng tỏa khoảng $890\\,\\mathrm{kJ}$.", "$16\\,\\mathrm{g}$ of methane is $1\\,\\mathrm{mol}$, which releases about $890\\,\\mathrm{kJ}$ according to the table."⟩ },
    { q := ⟨"Metan có nổi trên không khí không?", "Does methane rise above air?"⟩, a := ⟨"Có, vì $M(\\mathrm{CH_4}) = 16\\,\\mathrm{g/mol}$ nhỏ hơn $29\\,\\mathrm{g/mol}$ của không khí.", "Yes, because $M(\\mathrm{CH_4}) = 16\\,\\mathrm{g/mol}$ is less than the $29\\,\\mathrm{g/mol}$ of air."⟩ }]
  scene := {
    alt := ⟨"Mô hình ba chiều của các hiđrocacbon, và so sánh năng lượng cùng khí thải khi đốt năm nhiên liệu.", "A 3D model of the hydrocarbons, and a comparison of energy and exhaust gas from burning five fuels."⟩
    altLong := ⟨"Mô hình 3D của mạch ankan vẽ phẳng, với các hạt cacbon xám và hiđro trắng, cùng đồ thị tỉ lệ khối lượng CO₂ trên nhiên liệu theo số nguyên tử cacbon n từ 1 đến 10.", "The 3D scene draws an alkane chain flat, with grey carbon spheres and white hydrogen spheres, plus a graph of the CO₂ mass per fuel mass against the carbon count n from 1 to 10."⟩
    caption := ⟨"Kéo $n$ từ $1$ đến $10$ (chỉ giá trị nguyên có nghĩa vật lí) để xem tỉ lệ $\\dfrac{44n}{14n + 2}$. Với $n = 1$ (metan) được $2.75\\,\\mathrm{kg}$ $\\mathrm{CO_2}$ trên $1\\,\\mathrm{kg}$ nhiên liệu. Mạch vẽ phẳng là sơ đồ; phân tử thật gấp khúc.", "Drag $n$ from $1$ to $10$ (only whole values have physical meaning) to see the ratio $\\dfrac{44n}{14n + 2}$. At $n = 1$ (methane) you get $2.75\\,\\mathrm{kg}$ of $\\mathrm{CO_2}$ per $1\\,\\mathrm{kg}$ of fuel. The flat chain is schematic; a real molecule zigzags."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"kg CO₂ / kg", "kg CO₂ / kg"⟩⟩]
    data := []
  }
}
end Knowledge.Data.HidrocacbonVaNhienLieu
