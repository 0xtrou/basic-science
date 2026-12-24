import Knowledge.Basic
namespace Knowledge.Data.LuuHuynhVaMuaAxit
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }

def facts : List Fact := [
  { id := "sf-chay", concept := "luu-huynh",
    statement := ⟨"Lưu huỳnh cháy tạo lưu huỳnh đioxit: $\\mathrm{S} + \\mathrm{O_2} \\rightarrow \\mathrm{SO_2}$.", "Burning sulfur gives sulfur dioxide: $\\mathrm{S} + \\mathrm{O_2} \\rightarrow \\mathrm{SO_2}$."⟩,
    sources := [hoa 9] },
  { id := "sf-h2so4", concept := "luu-huynh",
    statement := ⟨"Trong không khí $\\mathrm{SO_2}$ bị oxi hóa rồi tan vào nước thành axit sunfuric $\\mathrm{H_2SO_4}$; công nghiệp làm qua $\\mathrm{SO_2} \\rightarrow \\mathrm{SO_3} \\rightarrow \\mathrm{H_2SO_4}$.", "In air $\\mathrm{SO_2}$ is oxidised, then dissolves in water to form sulfuric acid $\\mathrm{H_2SO_4}$; industry makes it through $\\mathrm{SO_2} \\rightarrow \\mathrm{SO_3} \\rightarrow \\mathrm{H_2SO_4}$."⟩,
    sources := [hoa 9] },
  { id := "sf-mua-sach", concept := "luu-huynh",
    statement := ⟨"Nước mưa chỉ hòa $\\mathrm{CO_2}$ của không khí có $\\mathrm{pH}$ khoảng $5.6$.", "Rain that only dissolves atmospheric $\\mathrm{CO_2}$ has $\\mathrm{pH}$ of about $5.6$."⟩,
    quantity := some ⟨56, -1, ""⟩,
    sources := [{ subject := .hoa, lop := 0, ext := some "Likens, G. E. and Bormann, F. H. (1974). Acid rain: A serious regional environmental problem. Science 184, 1176-1179." }] },
  { id := "sf-da-voi", concept := "luu-huynh",
    statement := ⟨"Axit sunfuric ăn mòn đá vôi: $\\mathrm{CaCO_3} + \\mathrm{H_2SO_4} \\rightarrow \\mathrm{CaSO_4} + \\mathrm{H_2O} + \\mathrm{CO_2}$.", "Sulfuric acid corrodes limestone: $\\mathrm{CaCO_3} + \\mathrm{H_2SO_4} \\rightarrow \\mathrm{CaSO_4} + \\mathrm{H_2O} + \\mathrm{CO_2}$."⟩,
    sources := [hoa 9] }
]

def lesson : Option Lesson := some {
  slug := "luu-huynh-va-mua-axit"
  description := ⟨"Vì sao nước mưa sạch đã hơi axit, lưu huỳnh đốt than kéo pH mưa xuống rất thấp, và vì sao CO₂ chỉ đẩy pH đi ít.", "Why clean rain is already slightly acidic, why sulfur from burnt coal pulls rain pH far lower, and why CO₂ moves it only a little."⟩
  lead := ⟨"Vì sao mưa axit làm hại rừng, hồ và đá cẩm thạch, trong khi nước mưa sạch cũng hơi axit? Câu trả lời là pH là thang logarit, và lưu huỳnh đẩy pH xuống thấp hơn hẳn.", "Why does acid rain damage forests, lakes and marble, when clean rain is also slightly acidic? The answer is that pH is a logarithmic scale, and sulfur pushes it far lower."⟩
  concepts := ["luu-huynh"]
  core := [
    ⟨"Nước mưa sạch có $\\mathrm{pH}$ khoảng $5.6$ vì hòa tan $\\mathrm{CO_2}$ trong không khí. Đó là mức nền tự nhiên, chưa phải mưa axit.", "Clean rain has $\\mathrm{pH}$ about $5.6$ because it dissolves $\\mathrm{CO_2}$ from air. That is the natural baseline, not acid rain."⟩,
    ⟨"Đốt than và dầu có lưu huỳnh tạo $\\mathrm{SO_2}$; trong không khí $\\mathrm{SO_2}$ thành axit sunfuric và đẩy pH mưa thấp hơn nhiều.", "Burning coal and oil that contain sulfur makes $\\mathrm{SO_2}$; in air it becomes sulfuric acid, which pushes rain pH far lower."⟩,
    ⟨"Một đơn vị pH là một bậc mười: mưa có $\\mathrm{pH}$ $4.6$ có nồng độ $\\mathrm{H^+}$ gấp $10$ lần mưa có $\\mathrm{pH}$ $5.6$.", "One pH unit is a factor of ten: rain at $\\mathrm{pH}$ $4.6$ has ten times the $\\mathrm{H^+}$ of rain at $\\mathrm{pH}$ $5.6$."⟩,
    ⟨"Axit làm hại hồ, đất rừng và đá vôi, vì $\\mathrm{CaCO_3}$ trong đá vôi và cẩm thạch phản ứng với axit.", "Acid harms lakes, forest soil and limestone, because $\\mathrm{CaCO_3}$ in limestone and marble reacts with acid."⟩,
    ⟨"Khói từ lò có thể qua máy lọc dùng đá vôi để giữ lại $\\mathrm{SO_2}$ trước khi thải ra.", "Flue gas can pass through a scrubber that uses limestone to remove $\\mathrm{SO_2}$ before release."⟩]
  sections := [
    { heading := ⟨"Lưu huỳnh đi từ than đến mưa", "From coal's sulfur to rain"⟩, paras := [
      ⟨"Than và dầu chứa lưu huỳnh. Khi cháy, lưu huỳnh tạo $\\mathrm{SO_2}$; trong không khí $\\mathrm{SO_2}$ bị oxi hóa rồi kết hợp với hơi nước thành axit sunfuric $\\mathrm{H_2SO_4}$. Giọt mưa rơi xuống mang axit này về mặt đất. Động cơ đốt trong cũng thải oxit nitơ $\\mathrm{NO_x}$, tạo thêm axit nitric trong mưa.",
       "Coal and oil contain sulfur. When they burn, sulfur forms $\\mathrm{SO_2}$; in air the $\\mathrm{SO_2}$ is oxidised and combines with water vapour to form sulfuric acid $\\mathrm{H_2SO_4}$. Raindrops carry this acid down to the ground. Combustion engines also release nitrogen oxides $\\mathrm{NO_x}$, which add nitric acid to the rain."⟩] },
    { heading := ⟨"Vì sao mưa sạch có pH khoảng 5.6", "Why clean rain has pH about 5.6"⟩, paras := [
      ⟨"Mô hình cân bằng nước với $\\mathrm{CO_2}$ trong không khí ở mực nước biển và $25\\,^\\circ\\mathrm{C}$, chỉ tính lần phân li thứ nhất:",
       "The model balances pure water with $\\mathrm{CO_2}$ in the air at sea level and $25\\,^\\circ\\mathrm{C}$, counting only the first ionisation:"⟩,
      ⟨"$[\\mathrm{H^+}]^2 = 0.034 \\times 4.3 \\times 10^{-7} \\times p$", "$[\\mathrm{H^+}]^2 = 0.034 \\times 4.3 \\times 10^{-7} \\times p$"⟩,
      ⟨"$\\mathrm{pH} = -\\log_{10}[\\mathrm{H^+}]$", "$\\mathrm{pH} = -\\log_{10}[\\mathrm{H^+}]$"⟩,
      ⟨"Trong đó $[\\mathrm{H^+}]$ là nồng độ ion hiđro tính bằng $\\mathrm{mol/L}$, $0.034$ là hằng số Henry của $\\mathrm{CO_2}$ tính bằng $\\mathrm{mol/(L\\cdot atm)}$, $4.3 \\times 10^{-7}$ là hằng số phân li thứ nhất của axit cacbonic, và $p$ là áp suất riêng của $\\mathrm{CO_2}$ tính bằng $\\mathrm{atm}$, bằng nồng độ ppm nhân $10^{-6}$. Mô hình giả định nước nguyên chất cân bằng với không khí.",
       "Here $[\\mathrm{H^+}]$ is the hydrogen ion concentration in $\\mathrm{mol/L}$, $0.034$ is the Henry constant of $\\mathrm{CO_2}$ in $\\mathrm{mol/(L\\cdot atm)}$, $4.3 \\times 10^{-7}$ is the first ionisation constant of carbonic acid, and $p$ is the partial pressure of $\\mathrm{CO_2}$ in $\\mathrm{atm}$, equal to the ppm value times $10^{-6}$. The model assumes pure water in balance with the air."⟩,
      ⟨"Ví dụ: với $420\\,\\mathrm{ppm}$ thì $p = 420 \\times 10^{-6} = 4.2 \\times 10^{-4}\\,\\mathrm{atm}$. Khi đó $[\\mathrm{H^+}]^2 = 0.034 \\times 4.3 \\times 10^{-7} \\times 4.2 \\times 10^{-4} = 6.14 \\times 10^{-12}$, nên $[\\mathrm{H^+}] = 2.48 \\times 10^{-6}\\,\\mathrm{mol/L}$ và $\\mathrm{pH} = 5.6059$, tức khoảng $5.6$.",
       "Example: at $420\\,\\mathrm{ppm}$, $p = 420 \\times 10^{-6} = 4.2 \\times 10^{-4}\\,\\mathrm{atm}$. Then $[\\mathrm{H^+}]^2 = 0.034 \\times 4.3 \\times 10^{-7} \\times 4.2 \\times 10^{-4} = 6.14 \\times 10^{-12}$, so $[\\mathrm{H^+}] = 2.48 \\times 10^{-6}\\,\\mathrm{mol/L}$ and $\\mathrm{pH} = 5.6059$, about $5.6$."⟩] },
    { heading := ⟨"$\\mathrm{CO_2}$ đổi pH ít, lưu huỳnh đổi pH nhiều", "$\\mathrm{CO_2}$ moves pH little, sulfur moves it a lot"⟩, paras := [
      ⟨"Bảng dưới lấy từ công thức trên. Tăng $\\mathrm{CO_2}$ từ $280$ lên $420\\,\\mathrm{ppm}$ chỉ hạ pH dưới $0.1$ đơn vị. Tác động chính của $\\mathrm{CO_2}$ là làm nóng khí hậu, còn pH mưa axit do $\\mathrm{SO_2}$ và $\\mathrm{NO_x}$ quyết định phần lớn.",
       "The table below comes from the formula above. Raising $\\mathrm{CO_2}$ from $280$ to $420\\,\\mathrm{ppm}$ lowers pH by less than $0.1$ units. The main effect of $\\mathrm{CO_2}$ is warming the climate, while acid rain is driven mostly by $\\mathrm{SO_2}$ and $\\mathrm{NO_x}$."⟩],
      table := some {
        caption := ⟨"pH của nước mưa sạch theo nồng độ $\\mathrm{CO_2}$, theo mô hình", "pH of clean rain by $\\mathrm{CO_2}$ level, from the model"⟩
        header := [⟨"$\\mathrm{CO_2}$ (ppm)", "$\\mathrm{CO_2}$ (ppm)"⟩, ⟨"pH", "pH"⟩]
        rows := [
          [⟨"$280$", "$280$"⟩, ⟨"$5.69$", "$5.69$"⟩],
          [⟨"$420$", "$420$"⟩, ⟨"$5.61$", "$5.61$"⟩]] } }
  ]
  confusions := [
    ⟨"Mưa sạch có $\\mathrm{pH}$ bằng $7$: thực ra mưa sạch đã hơi axit, khoảng $5.6$, vì hòa tan $\\mathrm{CO_2}$.", "Clean rain has $\\mathrm{pH}$ 7: in fact it is slightly acidic, about $5.6$, because it dissolves $\\mathrm{CO_2}$."⟩,
    ⟨"Mưa axit đốt cháy da: nước mưa axit có độ axit nhẹ, không đủ mạnh để gây bỏng như axit đặc. Tác hại chính nằm ở hồ, rừng và công trình bằng đá.", "Acid rain burns skin: acid rain is only mildly acidic, far too weak to burn skin like concentrated acid. Its main harm is to lakes, forests and stone structures."⟩,
    ⟨"$\\mathrm{CO_2}$ là nguyên nhân chính của mưa axit: thực ra $\\mathrm{CO_2}$ chỉ đẩy pH đi ít; $\\mathrm{SO_2}$ và $\\mathrm{NO_x}$ mới là nguyên nhân chính.", "$\\mathrm{CO_2}$ is the main cause of acid rain: in fact $\\mathrm{CO_2}$ moves pH only a little; $\\mathrm{SO_2}$ and $\\mathrm{NO_x}$ are the main causes."⟩]
  selfCheck := [
    { q := ⟨"Mưa có $\\mathrm{pH}$ $4.6$ có nồng độ $\\mathrm{H^+}$ gấp bao nhiêu lần mưa có $\\mathrm{pH}$ $5.6$?", "Rain at $\\mathrm{pH}$ $4.6$ has how many times the $\\mathrm{H^+}$ of rain at $\\mathrm{pH}$ $5.6$?"⟩,
      a := ⟨"Hiệu pH là $5.6 - 4.6 = 1$, nên tỉ lệ nồng độ $\\mathrm{H^+}$ là $10^{1} = 10$. Mưa pH $4.6$ có $\\mathrm{H^+}$ gấp $10$ lần.", "The pH difference is $5.6 - 4.6 = 1$, so the ratio of $\\mathrm{H^+}$ concentrations is $10^{1} = 10$. Rain at pH $4.6$ has ten times the $\\mathrm{H^+}$."⟩ },
    { q := ⟨"Với $420\\,\\mathrm{ppm}$ $\\mathrm{CO_2}$, mô hình cho pH nước mưa sạch là bao nhiêu? Dùng công thức ở phần giải thích.", "With $420\\,\\mathrm{ppm}$ of $\\mathrm{CO_2}$, what pH does the model give for clean rain? Use the formula from the explanation."⟩,
      a := ⟨"$p = 4.2 \\times 10^{-4}\\,\\mathrm{atm}$, $[\\mathrm{H^+}]^2 = 0.034 \\times 4.3 \\times 10^{-7} \\times 4.2 \\times 10^{-4} = 6.14 \\times 10^{-12}$, $[\\mathrm{H^+}] = 2.48 \\times 10^{-6}\\,\\mathrm{mol/L}$, nên $\\mathrm{pH} = 5.6059$, làm tròn $5.61$.", "$p = 4.2 \\times 10^{-4}\\,\\mathrm{atm}$, $[\\mathrm{H^+}]^2 = 0.034 \\times 4.3 \\times 10^{-7} \\times 4.2 \\times 10^{-4} = 6.14 \\times 10^{-12}$, $[\\mathrm{H^+}] = 2.48 \\times 10^{-6}\\,\\mathrm{mol/L}$, so $\\mathrm{pH} = 5.6059$, rounded to $5.61$."⟩ },
    { q := ⟨"Vì sao đá vôi trên tượng bị mờ dần khi có mưa axit?", "Why does limestone on a statue dull over time under acid rain?"⟩,
      a := ⟨"Axit sunfuric phản ứng với $\\mathrm{CaCO_3}$ theo $\\mathrm{CaCO_3} + \\mathrm{H_2SO_4} \\rightarrow \\mathrm{CaSO_4} + \\mathrm{H_2O} + \\mathrm{CO_2}$, nên bề mặt đá bị ăn mòn dần theo thời gian.", "Sulfuric acid reacts with $\\mathrm{CaCO_3}$ by $\\mathrm{CaCO_3} + \\mathrm{H_2SO_4} \\rightarrow \\mathrm{CaSO_4} + \\mathrm{H_2O} + \\mathrm{CO_2}$, so the stone surface is eroded slowly over time."⟩ }]
  scene := {
    alt := ⟨"Giọt mưa đi qua không khí có hạt trắng CO₂ và hạt hồng H⁺; đồ thị pH giảm nhẹ khi CO₂ tăng.", "Raindrops fall through air with white CO₂ beads and pink H⁺ beads; the pH graph dips slightly as CO₂ rises."⟩
    altLong := ⟨"Giọt mưa rơi qua cột không khí; mỗi hạt trắng là 5 ppm CO₂, hạt hồng trong giọt là H⁺. Kéo CO₂ từ 180 đến 1000 ppm để thấy pH trên đồ thị giảm rất nhẹ.", "Raindrops fall through a column of air; each white bead is 5 ppm of CO₂ and the pink beads in the drops are H⁺. Drag CO₂ from 180 to 1000 ppm to see the pH on the graph drop only slightly."⟩
    caption := ⟨"Kéo $\\mathrm{CO_2}$ từ $180$ đến $1000\\,\\mathrm{ppm}$ để xem pH đổi theo mô hình. Tại $420\\,\\mathrm{ppm}$, $\\mathrm{pH} = 5.6059$. Mô hình chỉ tính nước với $\\mathrm{CO_2}$ ở mực nước biển và $25\\,^\\circ\\mathrm{C}$; bỏ qua $\\mathrm{SO_2}$ và $\\mathrm{NO_x}$, nên không phải dự báo mưa thật.", "Drag $\\mathrm{CO_2}$ from $180$ to $1000\\,\\mathrm{ppm}$ to see how pH changes in the model. At $420\\,\\mathrm{ppm}$, $\\mathrm{pH} = 5.6059$. The model covers only water with $\\mathrm{CO_2}$ at sea level and $25\\,^\\circ\\mathrm{C}$; it leaves out $\\mathrm{SO_2}$ and $\\mathrm{NO_x}$, so it is not a forecast of real rain."⟩
    labels := [⟨"first", ⟨"CO₂ (ppm)", "CO₂ (ppm)"⟩⟩, ⟨"result", ⟨"pH", "pH"⟩⟩]
    data := []
  }
}
end Knowledge.Data.LuuHuynhVaMuaAxit
