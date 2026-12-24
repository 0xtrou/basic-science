import Knowledge.Basic
namespace Knowledge.Data.ChuanDoVaDungDichDem
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }

def facts : List Fact := [
  { id := "cd-trung-hoa", concept := "chuan-do",
    statement := ⟨"Phản ứng trung hòa axit mạnh và bazơ mạnh: $\\mathrm{H^+} + \\mathrm{OH^-} \\rightarrow \\mathrm{H_2O}$.", "Neutralisation of a strong acid by a strong base: $\\mathrm{H^+} + \\mathrm{OH^-} \\rightarrow \\mathrm{H_2O}$."⟩,
    sources := [hoa 11] },
  { id := "cd-20", concept := "chuan-do",
    statement := ⟨"Đã nhỏ $20\\,\\mathrm{mL}$ $\\mathrm{NaOH}$ $0.1\\,\\mathrm{M}$ vào $25\\,\\mathrm{mL}$ $\\mathrm{HCl}$ $0.1\\,\\mathrm{M}$ thì pH khoảng $1.95$.", "After adding $20\\,\\mathrm{mL}$ of $0.1\\,\\mathrm{M}$ $\\mathrm{NaOH}$ to $25\\,\\mathrm{mL}$ of $0.1\\,\\mathrm{M}$ $\\mathrm{HCl}$, the pH is about $1.95$."⟩,
    quantity := some ⟨195, -2, ""⟩, sources := [hoa 12] },
  { id := "cd-tuong-duong", concept := "chuan-do",
    statement := ⟨"Ở điểm tương đương số mol axit và bazơ phản ứng vừa đủ; axit yếu gặp bazơ mạnh thì điểm này có pH lớn hơn $7$.", "At the equivalence point the moles of acid and base react exactly; a weak acid meeting a strong base gives an equivalence point with pH above $7$."⟩,
    sources := [hoa 12] },
  { id := "cd-dem", concept := "chuan-do",
    statement := ⟨"Dung dịch đệm chứa một axit yếu và bazơ liên hợp của nó, nên pH ít đổi khi thêm một ít axit hoặc bazơ.", "A buffer solution contains a weak acid and its conjugate base, so its pH changes little when a small amount of acid or base is added."⟩,
    sources := [hoa 11] }
]

def lesson : Option Lesson := some {
  slug := "chuan-do-va-dung-dich-dem"
  description := ⟨"Vì sao khi chuẩn độ pH nhảy vọt quanh điểm tương đương, và vì sao dung dịch đệm giữ pH gần như không đổi.", "Why pH leaps near the equivalence point during titration, and why a buffer keeps its pH almost constant."⟩
  lead := ⟨"Muốn biết nồng độ axit trong một chai giấm, người ta nhỏ từng giọt bazơ vào và theo dõi pH. Vì sao pH gần như đứng yên rồi bỗng nhảy vọt?", "To find the acid concentration in a bottle of vinegar, people add base drop by drop and track the pH. Why does the pH barely move and then suddenly leap?"⟩
  concepts := ["chuan-do"]
  core := [
    ⟨"Khi nhỏ bazơ mạnh vào axit mạnh, $\\mathrm{H^+}$ bị trung hòa dần: pH tăng chậm lúc đầu rồi nhảy vọt quanh điểm tương đương.", "When a strong base is added to a strong acid, $\\mathrm{H^+}$ is neutralised bit by bit: the pH rises slowly, then leaps near the equivalence point."⟩,
    ⟨"Điểm tương đương là lúc số mol $\\mathrm{H^+}$ và $\\mathrm{OH^-}$ bằng nhau; với axit mạnh và bazơ mạnh, pH ở đó bằng $7$.", "The equivalence point is where the moles of $\\mathrm{H^+}$ and $\\mathrm{OH^-}$ are equal; for a strong acid and strong base, the pH there is $7$."⟩,
    ⟨"Chất chỉ thị đổi màu trong khoảng nhảy vọt của pH, nên chọn đúng chỉ thị giúp nhận ra điểm kết thúc.", "An indicator changes colour inside the pH jump, so choosing the right one shows the end point."⟩,
    ⟨"Với axit yếu như axit axetic, điểm tương đương có $\\mathrm{pH}$ lớn hơn $7$, khoảng $8.7$ khi hai dung dịch ban đầu đều $0.1\\,\\mathrm{M}$.", "With a weak acid such as acetic acid, the equivalence point has $\\mathrm{pH}$ above $7$, about $8.7$ when both solutions start at $0.1\\,\\mathrm{M}$."⟩,
    ⟨"Dung dịch đệm, như hệ hiđrocacbonat trong máu, giữ pH gần như không đổi nhờ cặp axit yếu với bazơ liên hợp; máu người giữ pH khoảng $7.35$ đến $7.45$.", "A buffer, such as the hydrogencarbonate system in blood, keeps pH almost constant through a weak acid and its conjugate base; human blood stays at pH $7.35$ to $7.45$."⟩]
  sections := [
    { heading := ⟨"Đường chuẩn độ: đọc pH theo lượng bazơ", "The titration curve: pH against base added"⟩, paras := [
      ⟨"Ta chuẩn độ $25\\,\\mathrm{mL}$ $\\mathrm{HCl}$ $0.1\\,\\mathrm{M}$ bằng $\\mathrm{NaOH}$ $0.1\\,\\mathrm{M}$. Gọi $V$ là thể tích $\\mathrm{NaOH}$ đã nhỏ, tính bằng $\\mathrm{mL}$. Ban đầu có $2.5\\,\\mathrm{mmol}$ $\\mathrm{H^+}$, mỗi $\\mathrm{mL}$ $\\mathrm{NaOH}$ thêm vào trung hòa $0.1\\,\\mathrm{mmol}$. Trước điểm tương đương, nồng độ $\\mathrm{H^+}$ còn dư là:",
       "We titrate $25\\,\\mathrm{mL}$ of $0.1\\,\\mathrm{M}$ $\\mathrm{HCl}$ with $0.1\\,\\mathrm{M}$ $\\mathrm{NaOH}$. Let $V$ be the volume of $\\mathrm{NaOH}$ added, in $\\mathrm{mL}$. At the start there are $2.5\\,\\mathrm{mmol}$ of $\\mathrm{H^+}$, and each $\\mathrm{mL}$ of $\\mathrm{NaOH}$ neutralises $0.1\\,\\mathrm{mmol}$. Before the equivalence point, the leftover $\\mathrm{H^+}$ concentration is:"⟩,
      ⟨"$[\\mathrm{H^+}] = \\dfrac{2.5 - 0.1\\,V}{25 + V}$", "$[\\mathrm{H^+}] = \\dfrac{2.5 - 0.1\\,V}{25 + V}$"⟩,
      ⟨"Trong đó $[\\mathrm{H^+}]$ tính bằng $\\mathrm{mol/L}$; $2.5 - 0.1\\,V$ là số $\\mathrm{mmol}$ $\\mathrm{H^+}$ còn dư, và $25 + V$ là thể tích dung dịch tính bằng $\\mathrm{mL}$. Mô hình giả định $25\\,^\\circ\\mathrm{C}$, cả hai chất điện li hoàn toàn và thể tích cộng lại. Sau điểm tương đương, $\\mathrm{OH^-}$ dư quyết định pH.",
       "Here $[\\mathrm{H^+}]$ is in $\\mathrm{mol/L}$; $2.5 - 0.1\\,V$ is the leftover $\\mathrm{mmol}$ of $\\mathrm{H^+}$, and $25 + V$ is the solution volume in $\\mathrm{mL}$. The model assumes $25\\,^\\circ\\mathrm{C}$, both substances fully ionised, and volumes that add. Past the equivalence point, the leftover $\\mathrm{OH^-}$ sets the pH."⟩,
      ⟨"Ví dụ: với $V = 20\\,\\mathrm{mL}$, $[\\mathrm{H^+}] = (2.5 - 2.0)/45 = 0.0111\\,\\mathrm{mol/L}$, nên $\\mathrm{pH} = 1.9542$, tức khoảng $1.95$.",
       "Example: with $V = 20\\,\\mathrm{mL}$, $[\\mathrm{H^+}] = (2.5 - 2.0)/45 = 0.0111\\,\\mathrm{mol/L}$, so $\\mathrm{pH} = 1.9542$, about $1.95$."⟩] },
    { heading := ⟨"Cú nhảy pH quanh điểm tương đương", "The pH jump near the equivalence point"⟩, paras := [
      ⟨"Thay các thể tích quanh điểm tương đương vào công thức ta được bảng dưới. Chỉ trong khoảng $1\\,\\mathrm{mL}$ từ $24.5$ đến $25.5\\,\\mathrm{mL}$, pH đổi gần $8$ đơn vị. Đó là lý do chất chỉ thị được chọn theo khoảng đổi màu của nó.",
       "Putting the volumes around the equivalence point into the formulas gives the table below. Within just $1\\,\\mathrm{mL}$, from $24.5$ to $25.5\\,\\mathrm{mL}$, the pH changes by almost $8$ units. That is why an indicator is chosen by its colour-change range."⟩],
      table := some {
        caption := ⟨"pH theo thể tích $\\mathrm{NaOH}$ 0.1 M nhỏ vào 25 mL $\\mathrm{HCl}$ 0.1 M", "pH against the volume of 0.1 M $\\mathrm{NaOH}$ added to 25 mL of 0.1 M $\\mathrm{HCl}$"⟩
        header := [⟨"V $\\mathrm{NaOH}$ (mL)", "V $\\mathrm{NaOH}$ (mL)"⟩, ⟨"pH", "pH"⟩]
        rows := [
          [⟨"$0$", "$0$"⟩, ⟨"$1.00$", "$1.00$"⟩],
          [⟨"$20$", "$20$"⟩, ⟨"$1.95$", "$1.95$"⟩],
          [⟨"$24.5$", "$24.5$"⟩, ⟨"$3.00$", "$3.00$"⟩],
          [⟨"$25$", "$25$"⟩, ⟨"$7.00$", "$7.00$"⟩],
          [⟨"$25.5$", "$25.5$"⟩, ⟨"$11.00$", "$11.00$"⟩],
          [⟨"$30$", "$30$"⟩, ⟨"$11.96$", "$11.96$"⟩]] } },
    { heading := ⟨"Axit yếu: điểm tương đương không ở pH 7", "Weak acid: the equivalence point is not at pH 7"⟩, paras := [
      ⟨"Khi chuẩn độ axit axetic bằng $\\mathrm{NaOH}$, tại điểm tương đương có ion axetat, một bazơ yếu, làm dung dịch hơi kiềm. Với hằng số axit khoảng $1.8 \\times 10^{-5}$ khi axit và $\\mathrm{NaOH}$ ban đầu đều $0.1\\,\\mathrm{M}$, pH khoảng $8.7$. Vì vậy chất chỉ thị cần đổi màu trong vùng pH lớn hơn $7$.",
       "When acetic acid is titrated with $\\mathrm{NaOH}$, the equivalence point holds acetate ions, a weak base, which make the solution slightly alkaline. With an acid constant of about $1.8 \\times 10^{-5}$ and both solutions starting at $0.1\\,\\mathrm{M}$, the pH is about $8.7$. So the indicator must change colour in the range above $7$."⟩,
      ⟨"Với dung dịch đệm, khi nồng độ axit yếu bằng nồng độ bazơ liên hợp thì $\\mathrm{pH} = \\mathrm{p}K_a$:",
       "For a buffer, when the weak acid and its conjugate base have equal concentrations, $\\mathrm{pH} = \\mathrm{p}K_a$:"⟩,
      ⟨"$\\mathrm{pH} = \\mathrm{p}K_a + \\lg\\dfrac{[\\mathrm{A^-}]}{[\\mathrm{HA}]}$", "$\\mathrm{pH} = \\mathrm{p}K_a + \\lg\\dfrac{[\\mathrm{A^-}]}{[\\mathrm{HA}]}$"⟩,
      ⟨"Trong đó $[\\mathrm{HA}]$ là nồng độ axit yếu, $[\\mathrm{A^-}]$ là nồng độ bazơ liên hợp, và $\\mathrm{p}K_a = -\\lg K_a$. Công thức chỉ đúng khi hai nồng độ này đủ lớn so với $\\mathrm{H^+}$ và $\\mathrm{OH^-}$.",
       "Here $[\\mathrm{HA}]$ is the weak acid concentration, $[\\mathrm{A^-}]$ is the conjugate base concentration, and $\\mathrm{p}K_a = -\\lg K_a$. The formula holds only when both concentrations are large compared with $\\mathrm{H^+}$ and $\\mathrm{OH^-}$."⟩] },
    { heading := ⟨"Máu giữ pH như thế nào", "How blood keeps its pH"⟩, paras := [
      ⟨"Trong máu có hệ đệm hiđrocacbonat, gồm axit cacbonic và ion hiđrocacbonat $\\mathrm{HCO_3^-}$. Khi axit sinh thêm, $\\mathrm{HCO_3^-}$ nhận bớt $\\mathrm{H^+}$; phổi và thận điều chỉnh lượng $\\mathrm{CO_2}$ và axit thải ra, nên pH giữ trong khoảng $7.35$ đến $7.45$.",
       "Blood contains a hydrogencarbonate buffer made of carbonic acid and the hydrogencarbonate ion $\\mathrm{HCO_3^-}$. When extra acid forms, $\\mathrm{HCO_3^-}$ takes up some $\\mathrm{H^+}$; the lungs and kidneys adjust how much $\\mathrm{CO_2}$ and acid are removed, so the pH stays between $7.35$ and $7.45$."⟩,
      ⟨"Đây là cơ chế sinh lí của cơ thể, không phải hướng dẫn điều trị.", "This is the body's own physiology, not treatment advice."⟩] }
  ]
  confusions := [
    ⟨"Trung hòa xong thì pH luôn bằng $7$: điều đó chỉ đúng với axit mạnh và bazơ mạnh; axit yếu cho điểm tương đương có pH lớn hơn $7$.", "After neutralisation the pH is always $7$: that holds only for a strong acid and strong base; a weak acid gives an equivalence point above $7$."⟩,
    ⟨"pH đổi đều theo lượng bazơ nhỏ vào: thực ra pH gần như đứng yên rồi nhảy vọt quanh điểm tương đương.", "The pH changes evenly as base is added: in fact it barely moves, then leaps near the equivalence point."⟩,
    ⟨"Dung dịch đệm giữ pH không đổi dù thêm bao nhiêu axit hoặc bazơ: đệm chỉ chịu được lượng vừa phải, quá nhiều sẽ làm pH đổi mạnh.", "A buffer keeps pH fixed however much acid or base is added: a buffer only copes with moderate amounts, and too much shifts the pH strongly."⟩]
  selfCheck := [
    { q := ⟨"Nhỏ $25\\,\\mathrm{mL}$ $\\mathrm{NaOH}$ $0.1\\,\\mathrm{M}$ vào $25\\,\\mathrm{mL}$ $\\mathrm{HCl}$ $0.1\\,\\mathrm{M}$. Dung dịch thu được có pH bằng bao nhiêu?", "Adding $25\\,\\mathrm{mL}$ of $0.1\\,\\mathrm{M}$ $\\mathrm{NaOH}$ to $25\\,\\mathrm{mL}$ of $0.1\\,\\mathrm{M}$ $\\mathrm{HCl}$, what is the pH of the result?"⟩,
      a := ⟨"Hai bên đều có $2.5\\,\\mathrm{mmol}$ nên trung hòa vừa đủ. Đây là axit mạnh và bazơ mạnh nên $\\mathrm{pH} = 7$.", "Both sides hold $2.5\\,\\mathrm{mmol}$, so the neutralisation is exact. This is a strong acid and strong base, so $\\mathrm{pH} = 7$."⟩ },
    { q := ⟨"Vì sao chuẩn độ axit axetic bằng $\\mathrm{NaOH}$ không cho điểm tương đương ở pH $7$?", "Why does titrating acetic acid with $\\mathrm{NaOH}$ not give an equivalence point at pH $7$?"⟩,
      a := ⟨"Tại điểm tương đương, dung dịch chứa ion axetat, một bazơ yếu, làm tăng $\\mathrm{OH^-}$, nên pH khoảng $8.7$ khi hai dung dịch ban đầu đều $0.1\\,\\mathrm{M}$.", "At the equivalence point the solution holds acetate ions, a weak base that raises $\\mathrm{OH^-}$, so the pH is about $8.7$ when both solutions start at $0.1\\,\\mathrm{M}$."⟩ },
    { q := ⟨"Vì sao pH máu giữ gần $7.4$ dù cơ thể liên tục sinh axit?", "Why does blood stay near pH $7.4$ even though the body keeps producing acid?"⟩,
      a := ⟨"Hệ đệm hiđrocacbonat nhận $\\mathrm{H^+}$ dư, còn phổi và thận loại bớt $\\mathrm{CO_2}$ và axit, nên pH chỉ dao động trong khoảng $7.35$ đến $7.45$.", "The hydrogencarbonate buffer takes up extra $\\mathrm{H^+}$, while the lungs and kidneys remove some $\\mathrm{CO_2}$ and acid, so the pH varies only between $7.35$ and $7.45$."⟩ }]
  scene := {
    alt := ⟨"Ống nhỏ giọt NaOH nhỏ vào cốc HCl; hạt hồng là H⁺ dư, hạt xanh là OH⁻ dư; đồ thị pH theo thể tích.", "A dropper adds NaOH to a beaker of HCl; pink beads are spare H⁺, blue beads spare OH⁻; a graph shows pH against volume."⟩
    altLong := ⟨"Ống nhỏ giọt chứa NaOH đặt trên cốc HCl; hạt hồng là H⁺ còn dư, hạt xanh là OH⁻ dư, mỗi hạt 0.05 mmol. Kéo V từ 0 đến 50 mL để thấy cú nhảy pH quanh 25 mL.", "A burette of NaOH stands over a beaker of HCl; pink beads are leftover H⁺ and blue beads leftover OH⁻, each 0.05 mmol. Drag V from 0 to 50 mL to see the pH jump near 25 mL."⟩
    caption := ⟨"Kéo thể tích $V$ từ $0$ đến $50\\,\\mathrm{mL}$ để thấy pH đổi. Tại $V = 20\\,\\mathrm{mL}$, $\\mathrm{pH} = 1.9542$. Trước điểm tương đương, công thức $[\\mathrm{H^+}] = (2.5 - 0.1V)/(25 + V)$ được dùng; mô hình giả định $25\\,^\\circ\\mathrm{C}$ và thể tích cộng lại. Hình vẽ là minh họa.", "Drag the volume $V$ from $0$ to $50\\,\\mathrm{mL}$ to see the pH change. At $V = 20\\,\\mathrm{mL}$, $\\mathrm{pH} = 1.9542$. Before the equivalence point, $[\\mathrm{H^+}] = (2.5 - 0.1V)/(25 + V)$ is used; the model assumes $25\\,^\\circ\\mathrm{C}$ and volumes that add. The drawing is an illustration."⟩
    labels := [⟨"first", ⟨"V NaOH (mL)", "V NaOH (mL)"⟩⟩, ⟨"result", ⟨"pH", "pH"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ChuanDoVaDungDichDem
