import Knowledge.Basic
namespace Knowledge.Data.NuocVaDungDich
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }
private def sinh (lop : Nat) : Source := { subject := .sinh, lop }

/-- Facts of lesson `nuoc-va-dung-dich`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "nd-ti-le-h-o", concept := "nuoc",
    statement := ⟨"Nước gồm hiđro và oxi hợp theo tỉ lệ khối lượng $1 : 8$ (tức $2 \\times 1 : 16$).",
                  "Water is made of hydrogen and oxygen in a mass ratio of $1 : 8$ (that is $2 \\times 1 : 16$)."⟩,
    quantity := some ⟨8, 0, ""⟩, sources := [hoa 8] },
  { id := "nd-khoi-luong-mol-nuoc", concept := "nuoc",
    statement := ⟨"Khối lượng mol của nước là $18\\,\\mathrm{g/mol}$.",
                  "The molar mass of water is $18\\,\\mathrm{g/mol}$."⟩,
    quantity := some ⟨18, 0, "g/mol"⟩, sources := [hoa 8] },
  { id := "nd-goc-lien-ket", concept := "nuoc",
    statement := ⟨"Góc liên kết H–O–H của phân tử nước khoảng $104.5^\\circ$, nên phân tử có hình chữ V và phân cực.",
                  "The H–O–H bond angle of a water molecule is about $104.5^\\circ$, so the molecule is V-shaped and polar."⟩,
    quantity := some ⟨1045, -1, "°"⟩, sources := [hoa 10] },
  { id := "nd-dien-phan-the-tich", concept := "nuoc",
    statement := ⟨"Khi điện phân nước, thể tích khí $\\mathrm{H_2}$ thu được gấp $2$ lần thể tích khí $\\mathrm{O_2}$.",
                  "When water is electrolysed, the volume of $\\mathrm{H_2}$ gas collected is $2$ times the volume of $\\mathrm{O_2}$."⟩,
    quantity := some ⟨2, 0, ""⟩, sources := [hoa 8] },
  { id := "nd-sol-kno3-20", concept := "dung-dich",
    statement := ⟨"Ở $20\\,^\\circ\\mathrm{C}$, $100\\,\\mathrm{g}$ nước hòa tan tối đa khoảng $31.6\\,\\mathrm{g}$ $\\mathrm{KNO_3}$.",
                  "At $20\\,^\\circ\\mathrm{C}$, $100\\,\\mathrm{g}$ of water dissolves at most about $31.6\\,\\mathrm{g}$ of $\\mathrm{KNO_3}$."⟩,
    quantity := some ⟨316, -1, "g/100 g"⟩, sources := [hoa 8] },
  { id := "nd-sol-kno3-40", concept := "dung-dich",
    statement := ⟨"Ở $40\\,^\\circ\\mathrm{C}$: khoảng $63.9\\,\\mathrm{g}$ $\\mathrm{KNO_3}$ trong $100\\,\\mathrm{g}$ nước.",
                  "At $40\\,^\\circ\\mathrm{C}$: about $63.9\\,\\mathrm{g}$ of $\\mathrm{KNO_3}$ in $100\\,\\mathrm{g}$ of water."⟩,
    quantity := some ⟨639, -1, "g/100 g"⟩, sources := [hoa 8] },
  { id := "nd-sol-kno3-60", concept := "dung-dich",
    statement := ⟨"Ở $60\\,^\\circ\\mathrm{C}$: khoảng $110\\,\\mathrm{g}$ $\\mathrm{KNO_3}$ trong $100\\,\\mathrm{g}$ nước.",
                  "At $60\\,^\\circ\\mathrm{C}$: about $110\\,\\mathrm{g}$ of $\\mathrm{KNO_3}$ in $100\\,\\mathrm{g}$ of water."⟩,
    quantity := some ⟨11, 1, "g/100 g"⟩, sources := [hoa 8] },
  { id := "nd-sol-kno3-80", concept := "dung-dich",
    statement := ⟨"Ở $80\\,^\\circ\\mathrm{C}$: khoảng $169\\,\\mathrm{g}$ $\\mathrm{KNO_3}$ trong $100\\,\\mathrm{g}$ nước.",
                  "At $80\\,^\\circ\\mathrm{C}$: about $169\\,\\mathrm{g}$ of $\\mathrm{KNO_3}$ in $100\\,\\mathrm{g}$ of water."⟩,
    quantity := some ⟨169, 0, "g/100 g"⟩, sources := [hoa 8] },
  { id := "nd-sol-nacl-20", concept := "dung-dich",
    statement := ⟨"Ở $20\\,^\\circ\\mathrm{C}$: khoảng $36\\,\\mathrm{g}$ NaCl trong $100\\,\\mathrm{g}$ nước.",
                  "At $20\\,^\\circ\\mathrm{C}$: about $36\\,\\mathrm{g}$ of NaCl in $100\\,\\mathrm{g}$ of water."⟩,
    quantity := some ⟨36, 0, "g/100 g"⟩, sources := [hoa 8] },
  { id := "nd-sol-nacl-80", concept := "dung-dich",
    statement := ⟨"Ở $80\\,^\\circ\\mathrm{C}$: khoảng $38\\,\\mathrm{g}$ NaCl trong $100\\,\\mathrm{g}$ nước, hầu như không đổi so với $20\\,^\\circ\\mathrm{C}$.",
                  "At $80\\,^\\circ\\mathrm{C}$: about $38\\,\\mathrm{g}$ of NaCl in $100\\,\\mathrm{g}$ of water, almost unchanged from $20\\,^\\circ\\mathrm{C}$."⟩,
    quantity := some ⟨38, 0, "g/100 g"⟩, sources := [hoa 8] },
  { id := "nd-sol-duong-20", concept := "dung-dich",
    statement := ⟨"Ở $20\\,^\\circ\\mathrm{C}$: khoảng $204\\,\\mathrm{g}$ đường (saccarozơ) trong $100\\,\\mathrm{g}$ nước.",
                  "At $20\\,^\\circ\\mathrm{C}$: about $204\\,\\mathrm{g}$ of sugar (sucrose) in $100\\,\\mathrm{g}$ of water."⟩,
    quantity := some ⟨204, 0, "g/100 g"⟩, sources := [hoa 8] },
  { id := "nd-sol-duong-60", concept := "dung-dich",
    statement := ⟨"Ở $60\\,^\\circ\\mathrm{C}$: khoảng $287\\,\\mathrm{g}$ đường trong $100\\,\\mathrm{g}$ nước.",
                  "At $60\\,^\\circ\\mathrm{C}$: about $287\\,\\mathrm{g}$ of sugar in $100\\,\\mathrm{g}$ of water."⟩,
    quantity := some ⟨287, 0, "g/100 g"⟩, sources := [hoa 8] },
  { id := "nd-nong-do-phan-tram", concept := "dung-dich",
    statement := ⟨"Nồng độ phần trăm $C\\% = \\dfrac{m_{\\mathrm{ct}}}{m_{\\mathrm{dd}}} \\times 100\\%$, với $m_{\\mathrm{ct}}$ là khối lượng chất tan và $m_{\\mathrm{dd}}$ là khối lượng dung dịch.",
                  "Percentage concentration $C\\% = \\dfrac{m_{\\mathrm{ct}}}{m_{\\mathrm{dd}}} \\times 100\\%$, where $m_{\\mathrm{ct}}$ is the mass of solute and $m_{\\mathrm{dd}}$ the mass of solution."⟩,
    sources := [hoa 8] },
  { id := "nd-nuoc-muoi-sinh-ly", concept := "dung-dich",
    statement := ⟨"Nước muối sinh lí là dung dịch NaCl $0.9\\%$.",
                  "Physiological saline is a $0.9\\%$ NaCl solution."⟩,
    quantity := some ⟨9, -1, "%"⟩, sources := [sinh 8] }]

def lesson : Option Lesson := some {
  slug := "nuoc-va-dung-dich"
  description := ⟨"Vì sao nước hòa tan được nhiều chất, độ tan thay đổi theo nhiệt độ thế nào và cách tính nồng độ phần trăm.", "Why water dissolves so much, how solubility changes with temperature, and how to calculate percentage concentration."⟩
  lead := ⟨"Hòa 25 g muối ăn vào 100 g nước thì có tan hết không? Và nước có thể chứa muối vô hạn không? Câu trả lời nằm ở độ tan, một con số thay đổi theo nhiệt độ.", "Will 25 g of table salt dissolve in 100 g of water? Can water hold unlimited salt? The answer lies in solubility, a number that changes with temperature."⟩
  concepts := ["nuoc", "dung-dich"]
  core := [
    ⟨"Nước gồm hiđro và oxi theo tỉ lệ khối lượng $1 : 8$. Phân tử gấp khúc, góc khoảng $104.5^\\circ$, nên có cực và hòa tan được nhiều chất.", "Water is hydrogen and oxygen in a mass ratio of $1 : 8$. The molecule is bent, at about $104.5^\\circ$, so it is polar and dissolves many substances."⟩,
    ⟨"Dung dịch gồm chất tan và dung môi (ở đây là nước). Dung dịch bão hòa là dung dịch đã hòa tan tối đa ở nhiệt độ đó.", "A solution is a solute dissolved in a solvent (here, water). A saturated solution holds the maximum amount of solute at that temperature."⟩,
    ⟨"Độ tan là số gam chất tan trong $100\\,\\mathrm{g}$ nước ở trạng thái bão hòa. Với $\\mathrm{KNO_3}$ và đường, độ tan tăng mạnh theo nhiệt độ; với NaCl thì gần như không đổi.", "Solubility is the grams of solute in $100\\,\\mathrm{g}$ of water when the solution is saturated. For $\\mathrm{KNO_3}$ and sugar it rises strongly with temperature; for NaCl it barely changes."⟩,
    ⟨"Nồng độ phần trăm $C\\% = \\dfrac{m_{\\mathrm{ct}}}{m_{\\mathrm{dd}}} \\times 100\\%$ cho biết có bao nhiêu gam chất tan trong $100\\,\\mathrm{g}$ dung dịch.", "The percentage concentration $C\\% = \\dfrac{m_{\\mathrm{ct}}}{m_{\\mathrm{dd}}} \\times 100\\%$ gives the grams of solute in $100\\,\\mathrm{g}$ of solution."⟩]
  sections := [
    { heading := ⟨"Mô hình: nồng độ phần trăm khi hòa muối vào 100 g nước", "The model: percentage concentration when salt is added to 100 g of water"⟩, paras := [
      ⟨"Mô hình giả định: có $100\\,\\mathrm{g}$ nước ở $20\\,^\\circ\\mathrm{C}$, muối tan hoàn toàn, và khối lượng dung dịch bằng tổng khối lượng muối và nước. Mô hình chỉ đúng khi lượng muối chưa vượt độ tan, tức dưới $36\\,\\mathrm{g}$.", "The model assumes $100\\,\\mathrm{g}$ of water at $20\\,^\\circ\\mathrm{C}$, salt that dissolves completely, and a solution mass equal to salt plus water. It holds only while the salt stays below its solubility, that is under $36\\,\\mathrm{g}$."⟩,
      ⟨"$C\\% = \\dfrac{100\\,m}{m + 100}$", "$C\\% = \\dfrac{100\\,m}{m + 100}$"⟩,
      ⟨"Trong đó $m$ là khối lượng NaCl đã tan ($\\mathrm{g}$), $100$ là khối lượng nước ($\\mathrm{g}$), và $C\\%$ là nồng độ phần trăm (không đơn vị, đọc là phần trăm).", "Here $m$ is the mass of NaCl dissolved ($\\mathrm{g}$), $100$ is the mass of water ($\\mathrm{g}$), and $C\\%$ is the percentage concentration."⟩,
      ⟨"Ví dụ: với $m = 25\\,\\mathrm{g}$, ta có $C\\% = \\dfrac{100 \\cdot 25}{25 + 100} = 20\\%$.", "Worked example: with $m = 25\\,\\mathrm{g}$, $C\\% = \\dfrac{100 \\cdot 25}{25 + 100} = 20\\%$."⟩] },
    { heading := ⟨"Độ tan và nhiệt độ", "Solubility and temperature"⟩, paras := [
      ⟨"Với $\\mathrm{KNO_3}$, độ tan tăng từ khoảng $31.6\\,\\mathrm{g}$ ở $20\\,^\\circ\\mathrm{C}$ lên $63.9\\,\\mathrm{g}$ ở $40\\,^\\circ\\mathrm{C}$ và $110\\,\\mathrm{g}$ ở $60\\,^\\circ\\mathrm{C}$, rồi $169\\,\\mathrm{g}$ ở $80\\,^\\circ\\mathrm{C}$ (trên $100\\,\\mathrm{g}$ nước). Đường tăng từ $204\\,\\mathrm{g}$ lên $287\\,\\mathrm{g}$ khi từ $20\\,^\\circ\\mathrm{C}$ lên $60\\,^\\circ\\mathrm{C}$.", "For $\\mathrm{KNO_3}$, solubility rises from about $31.6\\,\\mathrm{g}$ at $20\\,^\\circ\\mathrm{C}$ to $63.9\\,\\mathrm{g}$ at $40\\,^\\circ\\mathrm{C}$, $110\\,\\mathrm{g}$ at $60\\,^\\circ\\mathrm{C}$ and $169\\,\\mathrm{g}$ at $80\\,^\\circ\\mathrm{C}$ (per $100\\,\\mathrm{g}$ of water). Sugar rises from $204\\,\\mathrm{g}$ to $287\\,\\mathrm{g}$ between $20\\,^\\circ\\mathrm{C}$ and $60\\,^\\circ\\mathrm{C}$."⟩,
      ⟨"NaCl thì khác: $36\\,\\mathrm{g}$ ở $20\\,^\\circ\\mathrm{C}$ và khoảng $38\\,\\mathrm{g}$ ở $80\\,^\\circ\\mathrm{C}$. Các con số khác nhau khoảng $1\\,\\mathrm{g}$ giữa các sách, nên hãy coi đây là giá trị tham khảo. Xem thêm [Axit, bazơ và muối](lesson:axit-bazo-muoi).", "NaCl behaves differently: about $36\\,\\mathrm{g}$ at $20\\,^\\circ\\mathrm{C}$ and about $38\\,\\mathrm{g}$ at $80\\,^\\circ\\mathrm{C}$. Tables differ by about $1\\,\\mathrm{g}$ between books, so treat these as reference values. See also [Acids, bases and salts](lesson:axit-bazo-muoi)."⟩] },
    { heading := ⟨"Kết tinh khi làm lạnh", "Crystallisation on cooling"⟩, paras := [
      ⟨"Hòa $\\mathrm{KNO_3}$ ở $60\\,^\\circ\\mathrm{C}$ đến bão hòa ($110\\,\\mathrm{g}$ trong $100\\,\\mathrm{g}$ nước), rồi làm lạnh về $20\\,^\\circ\\mathrm{C}$: chỉ còn $31.6\\,\\mathrm{g}$ tan được, nên $110 - 31.6 = 78.4\\,\\mathrm{g}$ tinh thể tách ra.", "Dissolve $\\mathrm{KNO_3}$ at $60\\,^\\circ\\mathrm{C}$ until saturated ($110\\,\\mathrm{g}$ in $100\\,\\mathrm{g}$ of water), then cool to $20\\,^\\circ\\mathrm{C}$: only $31.6\\,\\mathrm{g}$ can stay dissolved, so $110 - 31.6 = 78.4\\,\\mathrm{g}$ of crystals separate out."⟩,
      ⟨"Đó là cách làm tinh thể và đường phèn: nấu dung dịch bão hòa rồi để nguội chậm. Trong khi đó, muốn kết tinh NaCl từ nước biển thì làm lạnh không hiệu quả.", "This is how crystals and rock sugar are made: heat a saturated solution and let it cool slowly. Cooling does little for NaCl from sea water."⟩] }]
  confusions := [
    ⟨"Độ tan phụ thuộc vào chất tan và nhiệt độ, không phụ thuộc việc khuấy; khuấy chỉ làm tan nhanh hơn, không làm tăng lượng tối đa.", "Solubility depends on the solute and the temperature, not on stirring; stirring only speeds up dissolving and does not raise the maximum amount."⟩,
    ⟨"Dung dịch loãng và dung dịch bão hòa khác nhau: bão hòa là đã đầy ở nhiệt độ đó, không hòa thêm được nữa.", "A dilute solution and a saturated solution differ: saturated means full at that temperature and cannot take more solute."⟩,
    ⟨"Khối lượng dung dịch bằng khối lượng chất tan cộng khối lượng dung môi, không phải chỉ là khối lượng nước.", "The mass of a solution is the solute plus the solvent, not just the mass of the water."⟩]
  selfCheck := [
    { q := ⟨"Ở $20\\,^\\circ\\mathrm{C}$, hòa $50\\,\\mathrm{g}$ $\\mathrm{KNO_3}$ vào $100\\,\\mathrm{g}$ nước thì còn bao nhiêu gam chưa tan?", "At $20\\,^\\circ\\mathrm{C}$, $50\\,\\mathrm{g}$ of $\\mathrm{KNO_3}$ is added to $100\\,\\mathrm{g}$ of water. How many grams stay undissolved?"⟩, a := ⟨"$50 - 31.6 = 18.4\\,\\mathrm{g}$ chưa tan.", "$50 - 31.6 = 18.4\\,\\mathrm{g}$ stays undissolved."⟩ },
    { q := ⟨"Dung dịch chứa $9\\,\\mathrm{g}$ NaCl trong $991\\,\\mathrm{g}$ nước có nồng độ bao nhiêu phần trăm?", "What is the percentage concentration of a solution holding $9\\,\\mathrm{g}$ of NaCl in $991\\,\\mathrm{g}$ of water?"⟩, a := ⟨"$C\\% = \\dfrac{9}{9 + 991} \\times 100\\% = 0.9\\%$.", "$C\\% = \\dfrac{9}{9 + 991} \\times 100\\% = 0.9\\%$."⟩ },
    { q := ⟨"Vì sao làm muối ăn từ nước biển người ta phơi nắng chứ không làm lạnh?", "Why is salt from sea water made by evaporating in the sun rather than by cooling?"⟩, a := ⟨"Độ tan của NaCl gần như không đổi theo nhiệt độ, nên làm lạnh hầu như không tách được muối. Phơi nắng làm nước bay hơi, nồng độ tăng tới bão hòa rồi muối kết tinh.", "NaCl solubility barely changes with temperature, so cooling hardly separates any salt. Sun evaporation removes water until the solution is saturated and the salt crystallises."⟩ }]
  scene := {
    alt := ⟨"Cốc 100 g nước: chọn muối, đổi nhiệt độ và thêm chất tan để xem tan hết, bão hòa hay kết tinh.", "A beaker of 100 g of water: choose a salt, change the temperature and add solute to see whether it dissolves, saturates or crystallises."⟩
    altLong := ⟨"Mô hình 3D là một cốc nước với các hạt muối trắng tan dần; phần chưa tan nằm đáy thành khối. Đồ thị độ tan theo nhiệt độ có một chấm di chuyển theo nhiệt độ và lượng chất tan đã chọn, kèm nồng độ phần trăm.", "The 3D model is a beaker in which white salt grains dissolve; undissolved salt sits as a heap at the bottom. A solubility-against-temperature graph carries a dot that moves with the chosen temperature and amount of solute, along with the percentage concentration."⟩
    caption := ⟨"Kéo $m(\\mathrm{NaCl})$ từ $0$ đến $36\\,\\mathrm{g}$, điểm bão hòa ở $20\\,^\\circ\\mathrm{C}$. Công thức $C\\% = 100m / (m + 100)$; với $m = 25\\,\\mathrm{g}$ thì $C\\% = 20\\%$. Mỗi hạt trắng là $0.5\\,\\mathrm{g}$ muối; cốc là sơ đồ.", "Drag $m(\\mathrm{NaCl})$ from $0$ to $36\\,\\mathrm{g}$, the saturation point at $20\\,^\\circ\\mathrm{C}$. The formula is $C\\% = 100m / (m + 100)$; with $m = 25\\,\\mathrm{g}$, $C\\% = 20\\%$. Each white grain is $0.5\\,\\mathrm{g}$ of salt; the beaker is schematic."⟩
    labels := [⟨"first", ⟨"m(NaCl) (g)", "m(NaCl) (g)"⟩⟩, ⟨"result", ⟨"C (%)", "C (%)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.NuocVaDungDich
