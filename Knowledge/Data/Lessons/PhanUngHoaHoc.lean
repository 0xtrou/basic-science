import Knowledge.Basic
namespace Knowledge.Data.PhanUngHoaHoc
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }

/-- Facts of lesson `phan-ung-hoa-hoc`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "pu-lavoazie", concept := "phan-ung-hoa-hoc",
    statement := ⟨"Định luật bảo toàn khối lượng: trong phản ứng hóa học, tổng khối lượng các chất tham gia bằng tổng khối lượng các sản phẩm.",
                  "Conservation of mass: in a chemical reaction the total mass of the reactants equals the total mass of the products."⟩,
    sources := [hoa 8] },
  { id := "pu-dau-hieu", concept := "phan-ung-hoa-hoc",
    statement := ⟨"Dấu hiệu có phản ứng: đổi màu, tạo chất khí, tạo kết tủa, tỏa hay thu nhiệt, phát sáng.",
                  "Signs of a reaction: a colour change, a gas formed, a precipitate, heat released or absorbed, or light emitted."⟩,
    sources := [hoa 8] },
  { id := "pu-tinh-khiet-nuoc-soi", concept := "chat-va-hon-hop",
    statement := ⟨"Nước cất tinh khiết sôi đúng ở $100\\,^\\circ\\mathrm{C}$ dưới áp suất $1\\,\\mathrm{atm}$ và đóng băng đúng ở $0\\,^\\circ\\mathrm{C}$, còn nước muối thì không.",
                  "Pure distilled water boils at exactly $100\\,^\\circ\\mathrm{C}$ at $1\\,\\mathrm{atm}$ and freezes at exactly $0\\,^\\circ\\mathrm{C}$; salt water does not."⟩,
    quantity := some ⟨1, 2, "°C"⟩, sources := [hoa 8] },
  { id := "pu-khong-khi-oxi", concept := "chat-va-hon-hop",
    statement := ⟨"Không khí là hỗn hợp, có khoảng $21\\%$ thể tích là oxi.",
                  "Air is a mixture, about $21\\%$ oxygen by volume."⟩,
    quantity := some ⟨21, 0, "%"⟩, sources := [hoa 8] },
  { id := "pu-khong-khi-nito", concept := "chat-va-hon-hop",
    statement := ⟨"Khoảng $78\\%$ thể tích không khí là nitơ.",
                  "About $78\\%$ of the volume of air is nitrogen."⟩,
    quantity := some ⟨78, 0, "%"⟩, sources := [hoa 8] }]

def lesson : Option Lesson := some {
  slug := "phan-ung-hoa-hoc"
  description := ⟨"Vì sao khối lượng trước và sau phản ứng luôn bằng nhau, và cách cân bằng phương trình hóa học bằng hệ số.", "Why the total mass before and after a reaction stays equal, and how coefficients balance a chemical equation."⟩
  lead := ⟨"Đốt một dải magie, phần tro trắng thu được lại nặng hơn dải ban đầu. Khối lượng có tự sinh ra không? Không: oxi từ không khí đã kết hợp vào magie, và tổng khối lượng vẫn được giữ nguyên.", "Burn a strip of magnesium and the white ash weighs more than the metal you started with. Did mass appear from nowhere? No: oxygen from the air joined the magnesium, and the total mass stayed the same."⟩
  concepts := ["chat-va-hon-hop", "phan-ung-hoa-hoc"]
  core := [
    ⟨"Trong phản ứng hóa học, nguyên tử không mất đi mà chỉ được sắp xếp lại thành chất mới; vì vậy **tổng khối lượng được bảo toàn**: khối lượng chất tham gia bằng khối lượng sản phẩm.", "In a chemical reaction atoms are not lost; they are rearranged into new substances, so **total mass is conserved**: the mass of the reactants equals the mass of the products."⟩,
    ⟨"Phương trình hóa học được cân bằng bằng **hệ số** đặt trước công thức, sao cho số nguyên tử mỗi nguyên tố hai vế bằng nhau; **chỉ số** dưới nguyên tố thì không bao giờ đổi.", "A chemical equation is balanced with **coefficients** placed in front of formulas so that each element has equal atom counts on both sides; the **subscripts** never change."⟩,
    ⟨"Dấu hiệu nhận biết phản ứng là đổi màu, tạo chất khí, tạo kết tủa, tỏa hay thu nhiệt, hoặc phát sáng.", "A reaction shows itself by a colour change, a gas, a precipitate, heat released or absorbed, or light."⟩,
    ⟨"Chất tinh khiết có tính chất xác định, còn hỗn hợp như không khí (khoảng $21\\%$ oxi và $78\\%$ nitơ theo thể tích) có thành phần thay đổi được.", "A pure substance has fixed properties, while a mixture such as air (about $21\\%$ oxygen and $78\\%$ nitrogen by volume) has a composition that can vary."⟩]
  sections := [
    { heading := ⟨"Định luật bảo toàn khối lượng và mô hình", "Conservation of mass and the model"⟩, paras := [
      ⟨"Mô hình giả định: magie cháy hết, oxi có dư, và không có chất nào thoát ra ngoài. Khi đó mỗi nguyên tử $\\mathrm{Mg}$ tạo đúng một đơn vị $\\mathrm{MgO}$, nên số mol hai chất bằng nhau:", "The model assumes the magnesium burns completely, oxygen is in excess, and nothing escapes. Then each $\\mathrm{Mg}$ atom makes exactly one $\\mathrm{MgO}$ unit, so the two substances have equal moles:"⟩,
      ⟨"$m(\\mathrm{MgO}) = m(\\mathrm{Mg}) \\cdot \\dfrac{M(\\mathrm{MgO})}{M(\\mathrm{Mg})} = m(\\mathrm{Mg}) \\cdot \\dfrac{40}{24}$", "$m(\\mathrm{MgO}) = m(\\mathrm{Mg}) \\cdot \\dfrac{M(\\mathrm{MgO})}{M(\\mathrm{Mg})} = m(\\mathrm{Mg}) \\cdot \\dfrac{40}{24}$"⟩,
      ⟨"Trong đó $m$ là khối lượng tính bằng $\\mathrm{g}$, $M$ là khối lượng mol tính bằng $\\mathrm{g/mol}$: $M(\\mathrm{Mg}) = 24\\,\\mathrm{g/mol}$, $M(\\mathrm{O}) = 16\\,\\mathrm{g/mol}$ và $M(\\mathrm{MgO}) = 40\\,\\mathrm{g/mol}$.", "Here $m$ is mass in $\\mathrm{g}$ and $M$ is molar mass in $\\mathrm{g/mol}$: $M(\\mathrm{Mg}) = 24\\,\\mathrm{g/mol}$, $M(\\mathrm{O}) = 16\\,\\mathrm{g/mol}$ and $M(\\mathrm{MgO}) = 40\\,\\mathrm{g/mol}$."⟩,
      ⟨"Ví dụ: với $m(\\mathrm{Mg}) = 24\\,\\mathrm{g}$, ta có $m(\\mathrm{MgO}) = 24 \\cdot \\dfrac{40}{24} = 40\\,\\mathrm{g}$. Phần oxi đã lấy vào là $40 - 24 = 16\\,\\mathrm{g}$.", "Worked example: with $m(\\mathrm{Mg}) = 24\\,\\mathrm{g}$, $m(\\mathrm{MgO}) = 24 \\cdot \\dfrac{40}{24} = 40\\,\\mathrm{g}$. The oxygen taken in is $40 - 24 = 16\\,\\mathrm{g}$."⟩] },
    { heading := ⟨"Cân bằng phương trình hóa học", "Balancing a chemical equation"⟩, paras := [
      ⟨"Phương trình chưa cân bằng $\\mathrm{Mg + O_2 \\rightarrow MgO}$ có $2$ nguyên tử oxi ở vế trái nhưng chỉ $1$ ở vế phải. Đặt hệ số $2$ trước $\\mathrm{MgO}$ thì oxi hai vế bằng nhau, nhưng magie vế phải thành $2$. Đặt hệ số $2$ trước $\\mathrm{Mg}$ là xong:", "The unbalanced equation $\\mathrm{Mg + O_2 \\rightarrow MgO}$ has $2$ oxygen atoms on the left but only $1$ on the right. Putting $2$ in front of $\\mathrm{MgO}$ balances the oxygen, but then magnesium on the right becomes $2$. Putting $2$ in front of $\\mathrm{Mg}$ finishes the job:"⟩,
      ⟨"$2\\mathrm{Mg} + \\mathrm{O_2} \\rightarrow 2\\mathrm{MgO}$", "$2\\mathrm{Mg} + \\mathrm{O_2} \\rightarrow 2\\mathrm{MgO}$"⟩,
      ⟨"Mỗi vế đều có $2$ nguyên tử $\\mathrm{Mg}$ và $2$ nguyên tử $\\mathrm{O}$. Chỉ được đổi hệ số, không được đổi chỉ số dưới.", "Each side now has $2$ atoms of $\\mathrm{Mg}$ and $2$ atoms of $\\mathrm{O}$. Only coefficients may change, never subscripts."⟩] },
    { heading := ⟨"Nhận ra phản ứng và vì sao khối lượng không mất", "Spotting a reaction and why mass is kept"⟩, paras := [
      ⟨"Phản ứng để lại dấu vết: đổi màu, tạo chất khí, tạo kết tủa, tỏa hay thu nhiệt, hoặc phát sáng. Nước cất sôi đúng ở $100\\,^\\circ\\mathrm{C}$ dưới áp suất $1\\,\\mathrm{atm}$, còn không khí là hỗn hợp, nên không phải chất tinh khiết.", "A reaction leaves traces: a colour change, a gas, a precipitate, heat absorbed or released, or light. Distilled water boils at exactly $100\\,^\\circ\\mathrm{C}$ at $1\\,\\mathrm{atm}$, while air is a mixture and not a pure substance."⟩,
      ⟨"Số nguyên tử mỗi nguyên tố không đổi trong phản ứng, và mỗi nguyên tử giữ nguyên khối lượng, nên tổng khối lượng không đổi. Đây là lí do ta cân bằng bằng số nguyên tử. Xem thêm [Nguyên tử](lesson:nguyen-tu-electron).", "The number of atoms of each element does not change in a reaction, and each atom keeps its mass, so the total mass does not change. This is why we balance by counting atoms. See also [Atom](lesson:nguyen-tu-electron)."⟩] }]
  confusions := [
    ⟨"Hệ số đứng trước công thức, còn chỉ số nằm trong công thức. Cân bằng chỉ đổi hệ số: đổi chỉ số thì đã tạo ra chất khác, nên $\\mathrm{H_2O}$ không thể thành $\\mathrm{H_2O_2}$ để cân bằng.", "Coefficients stand in front of formulas, subscripts sit inside them. Balancing changes only coefficients; changing a subscript makes a different substance, so $\\mathrm{H_2O}$ never becomes $\\mathrm{H_2O_2}$ to balance an equation."⟩,
    ⟨"Nước muối là hỗn hợp, còn nước cất là chất tinh khiết, dù cả hai đều trong suốt.", "Salt water is a mixture and distilled water is a pure substance, even though both are clear."⟩,
    ⟨"Nến cháy hết thì nhẹ đi không phải vì khối lượng biến mất: khí $\\mathrm{CO_2}$ và hơi nước đã bay vào không khí.", "A candle gets lighter as it burns not because mass vanishes: the $\\mathrm{CO_2}$ gas and water vapour drift into the air."⟩]
  selfCheck := [
    { q := ⟨"Cân bằng phương trình $\\mathrm{Al + O_2 \\rightarrow Al_2O_3}$.", "Balance the equation $\\mathrm{Al + O_2 \\rightarrow Al_2O_3}$."⟩, a := ⟨"$4\\mathrm{Al} + 3\\mathrm{O_2} \\rightarrow 2\\mathrm{Al_2O_3}$: mỗi vế có $4$ nguyên tử $\\mathrm{Al}$ và $6$ nguyên tử $\\mathrm{O}$.", "$4\\mathrm{Al} + 3\\mathrm{O_2} \\rightarrow 2\\mathrm{Al_2O_3}$: each side has $4$ atoms of $\\mathrm{Al}$ and $6$ atoms of $\\mathrm{O}$."⟩ },
    { q := ⟨"Đốt $12\\,\\mathrm{g}$ cacbon với đủ oxi tạo ra $44\\,\\mathrm{g}$ khí $\\mathrm{CO_2}$. Oxi đã tham gia bao nhiêu gam?", "Burning $12\\,\\mathrm{g}$ of carbon with enough oxygen gives $44\\,\\mathrm{g}$ of $\\mathrm{CO_2}$. How many grams of oxygen took part?"⟩, a := ⟨"Theo bảo toàn khối lượng: $m(\\mathrm{O_2}) = 44 - 12 = 32\\,\\mathrm{g}$.", "By conservation of mass: $m(\\mathrm{O_2}) = 44 - 12 = 32\\,\\mathrm{g}$."⟩ },
    { q := ⟨"Nước biển là chất tinh khiết hay hỗn hợp? Vì sao?", "Is sea water a pure substance or a mixture? Why?"⟩, a := ⟨"Hỗn hợp: nước biển chứa muối và nhiều chất khác hòa tan trong nước.", "A mixture: sea water contains salts and many other substances dissolved in water."⟩ }]
  scene := {
    alt := ⟨"Dải magie cháy trong oxi: kéo khối lượng magie để thấy magie oxit nặng thêm đúng bằng oxi lấy vào.", "A magnesium strip burns in oxygen: drag the magnesium mass to see the oxide grow by exactly the oxygen taken in."⟩
    altLong := ⟨"Mô hình 3D vẽ hạt trắng là magie và hạt hồng là oxi lấy vào, mỗi cặp hạt ứng với 2 g magie; bên phải là magie oxit chứa cả hai loại hạt, cùng đồ thị khối lượng magie oxit theo khối lượng magie từ 0 đến 48 g.", "The 3D model draws white spheres for magnesium and pink ones for the oxygen taken in, each pair standing for 2 g of magnesium; on the right, magnesium oxide holds both kinds, with a graph of oxide mass against magnesium mass from 0 to 48 g."⟩
    caption := ⟨"Kéo $m(\\mathrm{Mg})$ từ $0$ đến $48\\,\\mathrm{g}$: $m(\\mathrm{MgO}) = m(\\mathrm{Mg}) \\cdot \\dfrac{40}{24}$. Với $24\\,\\mathrm{g}$ magie, oxit nặng $40\\,\\mathrm{g}$ và $16\\,\\mathrm{g}$ oxi đã tham gia. Các hạt là sơ đồ, không theo tỉ lệ kích thước.", "Drag $m(\\mathrm{Mg})$ from $0$ to $48\\,\\mathrm{g}$: $m(\\mathrm{MgO}) = m(\\mathrm{Mg}) \\cdot \\dfrac{40}{24}$. With $24\\,\\mathrm{g}$ of magnesium the oxide weighs $40\\,\\mathrm{g}$, and $16\\,\\mathrm{g}$ of oxygen has joined. The spheres are schematic, not to scale."⟩
    labels := [⟨"first", ⟨"m(Mg) (g)", "m(Mg) (g)"⟩⟩, ⟨"result", ⟨"m(MgO) (g)", "m(MgO) (g)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.PhanUngHoaHoc
