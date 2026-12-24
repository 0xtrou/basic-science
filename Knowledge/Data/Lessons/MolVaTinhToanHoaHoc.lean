import Knowledge.Basic
namespace Knowledge.Data.MolVaTinhToanHoaHoc
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }
private def hoaB (lop bai : Nat) (vi en : String) : Source := { subject := .hoa, lop, bai := some bai, baiTitle := some ⟨vi, en⟩ }

/-- Facts of lesson `mol-va-tinh-toan-hoa-hoc`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "ml-na", concept := "mol",
    statement := ⟨"Một mol chứa $6.02 \\times 10^{23}$ hạt (hằng số A-vô-ga-đrô $N_A$).",
                  "One mole contains $6.02 \\times 10^{23}$ particles (Avogadro's constant $N_A$)."⟩,
    quantity := some ⟨602, 21, "mol⁻¹"⟩, sources := [hoaB 8 18 "Mol" "The mole"] },
  { id := "ml-the-tich-mol", concept := "mol",
    statement := ⟨"Ở $0\\,^\\circ\\mathrm{C}$ và $1\\,\\mathrm{atm}$ (điều kiện tiêu chuẩn), $1$ mol khí bất kì chiếm $22.4\\,\\mathrm{L}$.",
                  "At $0\\,^\\circ\\mathrm{C}$ and $1\\,\\mathrm{atm}$ (standard conditions), $1$ mol of any gas occupies $22.4\\,\\mathrm{L}$."⟩,
    quantity := some ⟨224, -1, "L/mol"⟩,
    sources := [hoaB 8 19 "Chuyển đổi giữa khối lượng, thể tích và lượng chất" "Converting between mass, volume and amount of substance"] },
  { id := "ml-the-tich-phong", concept := "mol",
    statement := ⟨"Ở $20\\,^\\circ\\mathrm{C}$ và $1\\,\\mathrm{atm}$, $1$ mol khí chiếm khoảng $24\\,\\mathrm{L}$.",
                  "At $20\\,^\\circ\\mathrm{C}$ and $1\\,\\mathrm{atm}$, $1$ mol of gas occupies about $24\\,\\mathrm{L}$."⟩,
    quantity := some ⟨24, 0, "L/mol"⟩,
    sources := [hoaB 8 19 "Chuyển đổi giữa khối lượng, thể tích và lượng chất" "Converting between mass, volume and amount of substance"] },
  { id := "ml-khoi-luong-mol", concept := "mol",
    statement := ⟨"Khối lượng mol của một chất (gam/mol) có số bằng khối lượng phân tử của nó; ví dụ nước có $M = 18\\,\\mathrm{g/mol}$.",
                  "The molar mass of a substance (g/mol) has the same number as its molecular mass; for example water has $M = 18\\,\\mathrm{g/mol}$."⟩,
    quantity := some ⟨18, 0, "g/mol"⟩, sources := [hoaB 8 18 "Mol" "The mole"] },
  { id := "ml-n-hat-nuoc", concept := "mol",
    statement := ⟨"Một cốc nước $18\\,\\mathrm{g}$ (một mol) chứa $6.02 \\times 10^{23}$ phân tử nước.",
                  "A cup of $18\\,\\mathrm{g}$ of water (one mole) holds $6.02 \\times 10^{23}$ water molecules."⟩,
    quantity := some ⟨18, 0, "g"⟩, sources := [hoaB 8 18 "Mol" "The mole"] },
  { id := "ml-ti-le-pthh", concept := "tinh-theo-pthh",
    statement := ⟨"Hệ số trong phương trình cho tỉ lệ số mol: $2\\mathrm{H_2} + \\mathrm{O_2} \\rightarrow 2\\mathrm{H_2O}$ nghĩa là $2$ mol $\\mathrm{H_2}$ phản ứng với $1$ mol $\\mathrm{O_2}$ tạo $2$ mol $\\mathrm{H_2O}$.",
                  "Coefficients give the mole ratio: $2\\mathrm{H_2} + \\mathrm{O_2} \\rightarrow 2\\mathrm{H_2O}$ means $2$ mol of $\\mathrm{H_2}$ react with $1$ mol of $\\mathrm{O_2}$ to give $2$ mol of $\\mathrm{H_2O}$."⟩,
    sources := [hoaB 8 22 "Tính theo phương trình hóa học" "Calculations from chemical equations"] },
  { id := "ml-hieu-suat", concept := "tinh-theo-pthh",
    statement := ⟨"Hiệu suất phản ứng $H = m_{\\mathrm{tt}} / m_{\\mathrm{lt}} \\times 100\\%$, với $m_{\\mathrm{tt}}$ là khối lượng thực tế và $m_{\\mathrm{lt}}$ là khối lượng lí thuyết.",
                  "Reaction yield $H = m_{\\mathrm{tt}} / m_{\\mathrm{lt}} \\times 100\\%$, where $m_{\\mathrm{tt}}$ is the actual mass and $m_{\\mathrm{lt}}$ the theoretical mass."⟩,
    sources := [hoa 9] }]

def lesson : Option Lesson := some {
  slug := "mol-va-tinh-toan-hoa-hoc"
  description := ⟨"Mol là cách đếm hạt bằng cân: đổi khối lượng, thể tích và số hạt, rồi tính sản phẩm theo hệ số phương trình.", "The mole counts particles by weighing: convert mass, volume and particle number, then work out products from equation coefficients."⟩
  lead := ⟨"Một bình khí hiđro chứa bao nhiêu phân tử? Không ai đếm nổi, nên nhà hóa học đếm bằng cân: cân một lượng vừa đủ rồi đổi sang mol. Từ đó biết đốt bao nhiêu hiđro thì tạo ra bao nhiêu nước.", "How many molecules are in a cylinder of hydrogen? Nobody can count them, so chemists count by weighing: weigh an amount and convert it to moles. From that you can tell how much water a given amount of hydrogen makes when it burns."⟩
  concepts := ["mol", "tinh-theo-pthh"]
  core := [
    ⟨"**Mol** là một lượng hạt: $1\\,\\mathrm{mol}$ chứa $6.02 \\times 10^{23}$ hạt (số A-vô-ga-đrô $N_A$), giống như một tá chứa $12$ cái.", "A **mole** is an amount of particles: $1\\,\\mathrm{mol}$ holds $6.02 \\times 10^{23}$ particles (Avogadro's number $N_A$), just as a dozen holds $12$ things."⟩,
    ⟨"Khối lượng mol $M$ tính bằng $\\mathrm{g/mol}$ có số bằng khối lượng phân tử; ví dụ $M(\\mathrm{H_2O}) = 18\\,\\mathrm{g/mol}$.", "The molar mass $M$, in $\\mathrm{g/mol}$, has the same number as the molecular mass; for example $M(\\mathrm{H_2O}) = 18\\,\\mathrm{g/mol}$."⟩,
    ⟨"Ba cách đổi: $n = m / M$; $n = V / 22.4$ với $V$ tính bằng lít ở điều kiện tiêu chuẩn; và $n = N / N_A$.", "Three conversions: $n = m / M$; $n = V / 22.4$ with $V$ in litres at standard conditions; and $n = N / N_A$."⟩,
    ⟨"Hệ số trong phương trình là tỉ lệ **số mol**. Chất **hết trước** quyết định lượng sản phẩm, còn chất dư thì không tham gia.", "Coefficients give the ratio of **moles**. The reactant that runs out first sets the amount of product; the leftover reactant does not take part."⟩]
  sections := [
    { heading := ⟨"Mô hình: hiđro và oxi với lượng oxi cố định", "The model: hydrogen with a fixed amount of oxygen"⟩, paras := [
      ⟨"Mô hình có $1\\,\\mathrm{mol}$ oxi $\\mathrm{O_2}$ sẵn có. Giả định phản ứng $2\\mathrm{H_2} + \\mathrm{O_2} \\rightarrow 2\\mathrm{H_2O}$ xảy ra hoàn toàn theo tỉ lệ đã cân bằng.", "The model has $1\\,\\mathrm{mol}$ of oxygen $\\mathrm{O_2}$ available. It assumes $2\\mathrm{H_2} + \\mathrm{O_2} \\rightarrow 2\\mathrm{H_2O}$ runs to completion in the balanced ratio."⟩,
      ⟨"$n(\\mathrm{H_2O}) = \\min\\bigl(n(\\mathrm{H_2}),\\, 2\\bigr)$", "$n(\\mathrm{H_2O}) = \\min\\bigl(n(\\mathrm{H_2}),\\, 2\\bigr)$"⟩,
      ⟨"Trong đó $n(\\mathrm{H_2})$ là số mol hiđro đưa vào, $n(\\mathrm{H_2O})$ là số mol nước tạo thành (đơn vị đều là $\\mathrm{mol}$), còn số $2$ đến từ $1\\,\\mathrm{mol}$ oxi nhân với tỉ lệ $2 : 1$. Nếu hiđro ít hơn $2\\,\\mathrm{mol}$ thì hiđro hết trước.", "Here $n(\\mathrm{H_2})$ is the moles of hydrogen supplied and $n(\\mathrm{H_2O})$ the moles of water made (both in $\\mathrm{mol}$). The $2$ comes from $1\\,\\mathrm{mol}$ of oxygen times the $2 : 1$ ratio. If there is less than $2\\,\\mathrm{mol}$ of hydrogen, the hydrogen runs out first."⟩,
      ⟨"Ví dụ: đưa vào $n(\\mathrm{H_2}) = 3\\,\\mathrm{mol}$, ta có $n(\\mathrm{H_2O}) = \\min(3, 2) = 2\\,\\mathrm{mol}$. Oxi hết trước, và $3 - 2 = 1\\,\\mathrm{mol}$ hiđro còn dư.", "Worked example: with $n(\\mathrm{H_2}) = 3\\,\\mathrm{mol}$, $n(\\mathrm{H_2O}) = \\min(3, 2) = 2\\,\\mathrm{mol}$. The oxygen runs out first, and $3 - 2 = 1\\,\\mathrm{mol}$ of hydrogen is left over."⟩] },
    { heading := ⟨"Mol: đếm bằng cân", "The mole: counting by weighing"⟩, paras := [
      ⟨"Một mol là $6.02 \\times 10^{23}$ hạt. Khối lượng mol có số bằng khối lượng phân tử: $M(\\mathrm{H_2O}) = 2 \\times 1 + 16 = 18\\,\\mathrm{g/mol}$, nên $18\\,\\mathrm{g}$ nước đúng bằng $1\\,\\mathrm{mol}$ phân tử.", "One mole is $6.02 \\times 10^{23}$ particles. The molar mass has the same number as the molecular mass: $M(\\mathrm{H_2O}) = 2 \\times 1 + 16 = 18\\,\\mathrm{g/mol}$, so $18\\,\\mathrm{g}$ of water is exactly $1\\,\\mathrm{mol}$ of molecules."⟩,
      ⟨"$n = \\dfrac{m}{M} \\qquad n = \\dfrac{V}{22.4} \\qquad n = \\dfrac{N}{N_A}$", "$n = \\dfrac{m}{M} \\qquad n = \\dfrac{V}{22.4} \\qquad n = \\dfrac{N}{N_A}$"⟩,
      ⟨"Với $n$ là số mol ($\\mathrm{mol}$), $m$ là khối lượng ($\\mathrm{g}$), $M$ là khối lượng mol ($\\mathrm{g/mol}$), $V$ là thể tích khí ở điều kiện tiêu chuẩn ($\\mathrm{L}$), $N$ là số hạt, và $N_A = 6.02 \\times 10^{23}\\,\\mathrm{mol^{-1}}$.", "Where $n$ is moles ($\\mathrm{mol}$), $m$ is mass ($\\mathrm{g}$), $M$ is molar mass ($\\mathrm{g/mol}$), $V$ is the gas volume at standard conditions ($\\mathrm{L}$), $N$ is a particle count and $N_A = 6.02 \\times 10^{23}\\,\\mathrm{mol^{-1}}$."⟩] },
    { heading := ⟨"Tính theo phương trình và hiệu suất", "Calculations from an equation, and yield"⟩, paras := [
      ⟨"Ví dụ: đốt $4\\,\\mathrm{g}$ hiđro, với $M(\\mathrm{H_2}) = 2\\,\\mathrm{g/mol}$ thì $n(\\mathrm{H_2}) = 4 / 2 = 2\\,\\mathrm{mol}$. Theo tỉ lệ $2 : 2$ tạo $2\\,\\mathrm{mol}$ nước, tức $2 \\times 18 = 36\\,\\mathrm{g}$ nếu phản ứng đi hết.", "Worked example: burning $4\\,\\mathrm{g}$ of hydrogen, with $M(\\mathrm{H_2}) = 2\\,\\mathrm{g/mol}$, gives $n(\\mathrm{H_2}) = 4 / 2 = 2\\,\\mathrm{mol}$. In the $2 : 2$ ratio this makes $2\\,\\mathrm{mol}$ of water, that is $2 \\times 18 = 36\\,\\mathrm{g}$ if the reaction goes to completion."⟩,
      ⟨"Trong thực tế, lượng thu được thường nhỏ hơn lí thuyết. Hiệu suất $H$ là tỉ số giữa khối lượng thực tế và khối lượng lí thuyết, nhân $100\\%$. Xem thêm [Phản ứng hóa học và bảo toàn khối lượng](lesson:phan-ung-hoa-hoc).", "In practice the yield is often below the theoretical value. The yield $H$ is the actual mass divided by the theoretical mass, times $100\\%$. See also [Chemical reactions and conservation of mass](lesson:phan-ung-hoa-hoc)."⟩] }]
  confusions := [
    ⟨"Mol là một lượng hạt, tức một con số, không phải một khối lượng: $1\\,\\mathrm{mol}$ hiđro nhẹ hơn $1\\,\\mathrm{mol}$ oxi.", "A mole is an amount of particles, a count, not a mass: $1\\,\\mathrm{mol}$ of hydrogen is lighter than $1\\,\\mathrm{mol}$ of oxygen."⟩,
    ⟨"$22.4\\,\\mathrm{L/mol}$ chỉ đúng ở điều kiện tiêu chuẩn ($0\\,^\\circ\\mathrm{C}$, $1\\,\\mathrm{atm}$). Ở $20\\,^\\circ\\mathrm{C}$ thì khoảng $24\\,\\mathrm{L/mol}$.", "$22.4\\,\\mathrm{L/mol}$ holds only at standard conditions ($0\\,^\\circ\\mathrm{C}$, $1\\,\\mathrm{atm}$). At $20\\,^\\circ\\mathrm{C}$ it is about $24\\,\\mathrm{L/mol}$."⟩,
    ⟨"Hệ số trong phương trình là tỉ lệ **mol**, không phải tỉ lệ gam: $2\\,\\mathrm{mol}$ $\\mathrm{H_2}$ nặng $4\\,\\mathrm{g}$, còn $1\\,\\mathrm{mol}$ $\\mathrm{O_2}$ nặng $32\\,\\mathrm{g}$.", "Coefficients give a ratio of **moles**, not of grams: $2\\,\\mathrm{mol}$ of $\\mathrm{H_2}$ weighs $4\\,\\mathrm{g}$, while $1\\,\\mathrm{mol}$ of $\\mathrm{O_2}$ weighs $32\\,\\mathrm{g}$."⟩]
  selfCheck := [
    { q := ⟨"$36\\,\\mathrm{g}$ nước là bao nhiêu mol?", "How many moles are in $36\\,\\mathrm{g}$ of water?"⟩, a := ⟨"$n = 36 / 18 = 2\\,\\mathrm{mol}$.", "$n = 36 / 18 = 2\\,\\mathrm{mol}$."⟩ },
    { q := ⟨"$5.6\\,\\mathrm{L}$ khí ở điều kiện tiêu chuẩn là bao nhiêu mol?", "How many moles are $5.6\\,\\mathrm{L}$ of gas at standard conditions?"⟩, a := ⟨"$n = 5.6 / 22.4 = 0.25\\,\\mathrm{mol}$.", "$n = 5.6 / 22.4 = 0.25\\,\\mathrm{mol}$."⟩ },
    { q := ⟨"Đốt $12\\,\\mathrm{g}$ magie ($M = 24\\,\\mathrm{g/mol}$) theo $2\\mathrm{Mg} + \\mathrm{O_2} \\rightarrow 2\\mathrm{MgO}$. Cần bao nhiêu gam oxi?", "Burning $12\\,\\mathrm{g}$ of magnesium ($M = 24\\,\\mathrm{g/mol}$) by $2\\mathrm{Mg} + \\mathrm{O_2} \\rightarrow 2\\mathrm{MgO}$. How many grams of oxygen are needed?"⟩, a := ⟨"$n(\\mathrm{Mg}) = 12 / 24 = 0.5\\,\\mathrm{mol}$, nên $n(\\mathrm{O_2}) = 0.5 / 2 = 0.25\\,\\mathrm{mol}$; $m(\\mathrm{O_2}) = 0.25 \\times 32 = 8\\,\\mathrm{g}$.", "$n(\\mathrm{Mg}) = 12 / 24 = 0.5\\,\\mathrm{mol}$, so $n(\\mathrm{O_2}) = 0.5 / 2 = 0.25\\,\\mathrm{mol}$; $m(\\mathrm{O_2}) = 0.25 \\times 32 = 8\\,\\mathrm{g}$."⟩ }]
  scene := {
    alt := ⟨"Cân các chất theo mol: xem hiđro nào hết trước, và lượng nước tạo thành khi đưa vào nhiều hay ít hiđro.", "Weigh the reactants in moles: see which runs out first, and how much water forms as the hydrogen amount changes."⟩
    altLong := ⟨"Mô hình 3D là các cột cạnh nhau: cột trắng là hiđro đưa vào, cột hồng là một mol oxi có sẵn, cột xanh là nước tạo thành. Phần cam là hiđro còn dư khi oxi đã hết, kèm đồ thị n(H₂O) theo n(H₂) từ 0 đến 4 mol.", "The 3D model shows bars side by side: a white bar for the hydrogen supplied, a pink bar for the fixed 1 mol of oxygen, and a cyan bar for the water made. An amber part marks hydrogen left over once the oxygen is gone, with a graph of n(H₂O) against n(H₂) from 0 to 4 mol."⟩
    caption := ⟨"Kéo $n(\\mathrm{H_2})$ từ $0$ đến $4\\,\\mathrm{mol}$. Công thức $n(\\mathrm{H_2O}) = \\min(n(\\mathrm{H_2}), 2)$; với $3\\,\\mathrm{mol}$ hiđro thì được $2\\,\\mathrm{mol}$ nước và còn $1\\,\\mathrm{mol}$ $\\mathrm{H_2}$ dư. Các cột là sơ đồ, không theo tỉ lệ.", "Drag $n(\\mathrm{H_2})$ from $0$ to $4\\,\\mathrm{mol}$. The formula is $n(\\mathrm{H_2O}) = \\min(n(\\mathrm{H_2}), 2)$; with $3\\,\\mathrm{mol}$ of hydrogen you get $2\\,\\mathrm{mol}$ of water and $1\\,\\mathrm{mol}$ of $\\mathrm{H_2}$ left over. The bars are schematic, not to scale."⟩
    labels := [⟨"first", ⟨"n(H₂) (mol)", "n(H₂) (mol)"⟩⟩, ⟨"result", ⟨"n(H₂O) (mol)", "n(H₂O) (mol)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.MolVaTinhToanHoaHoc
