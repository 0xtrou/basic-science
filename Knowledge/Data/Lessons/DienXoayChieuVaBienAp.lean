import Knowledge.Basic
namespace Knowledge.Data.DienXoayChieuVaBienAp
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "xc-hieu-dung", concept := "dien-xoay-chieu",
    statement := ⟨"Điện áp hiệu dụng $U = U_0/\\sqrt{2}$; ổ điện $220\\,\\mathrm{V}$ có đỉnh khoảng $311\\,\\mathrm{V}$.", "The effective voltage is $U = U_0/\\sqrt{2}$; a $220\\,\\mathrm{V}$ outlet has a peak of about $311\\,\\mathrm{V}$."⟩,
    quantity := some ⟨311, 0, "V"⟩, sources := [ly 12] },
  { id := "xc-tan-so", concept := "dien-xoay-chieu",
    statement := ⟨"Lưới điện Việt Nam có tần số $50\\,\\mathrm{Hz}$.", "Vietnam's power grid has a frequency of $50\\,\\mathrm{Hz}$."⟩,
    quantity := some ⟨50, 0, "Hz"⟩, sources := [ly 12] },
  { id := "xc-bien-ap", concept := "dien-xoay-chieu",
    statement := ⟨"Máy biến áp lí tưởng: $U_1/U_2 = N_1/N_2$.", "An ideal transformer obeys $U_1/U_2 = N_1/N_2$."⟩,
    sources := [ly 12] },
  { id := "xc-hao-phi", concept := "dien-xoay-chieu",
    statement := ⟨"Công suất hao phí trên dây: $P_{\\mathrm{hp}} = R\\,P^2/U^2$.", "Power lost in a line: $P_{\\mathrm{hp}} = R\\,P^2/U^2$."⟩,
    sources := [ly 12] },
  { id := "xc-vi-du", concept := "dien-xoay-chieu",
    statement := ⟨"Tải $100\\,\\mathrm{kW}$ qua dây $2\\,\\Omega$ ở $10\\,\\mathrm{kV}$ mất $200\\,\\mathrm{W}$.", "A $100\\,\\mathrm{kW}$ load through a $2\\,\\Omega$ line at $10\\,\\mathrm{kV}$ loses $200\\,\\mathrm{W}$."⟩,
    quantity := some ⟨200, 0, "W"⟩, sources := [ly 12] }
]

def lesson : Option Lesson := some {
  slug := "dien-xoay-chieu-va-bien-ap"
  description := ⟨"Giải thích dòng xoay chiều 50 Hz, máy biến áp và vì sao truyền điện ở điện áp cao làm hao phí trên dây giảm nhiều lần.", "Explain 50 Hz alternating current, the transformer and why transmitting at high voltage cuts the power lost in the line many times over."⟩
  lead := ⟨"Vì sao điện từ nhà máy phải được tăng lên hàng trăm nghìn vôn trước khi đi trên đường dây cao thế, rồi lại hạ xuống $220\\,\\mathrm{V}$ ở ổ cắm trong nhà?", "Why is electricity from a power plant raised to hundreds of thousands of volts before it travels on high-voltage lines, then lowered to $220\\,\\mathrm{V}$ at the socket in your home?"⟩
  concepts := ["dien-xoay-chieu"]
  core := [
    ⟨"Dòng xoay chiều đổi chiều $100$ lần mỗi giây khi tần số là $50\\,\\mathrm{Hz}$. Điện áp hiệu dụng $U = U_0/\\sqrt{2}$ là giá trị tương đương một chiều khi tính công suất.", "Alternating current reverses $100$ times a second at $50\\,\\mathrm{Hz}$. The effective voltage $U = U_0/\\sqrt{2}$ is the DC value that gives the same power."⟩,
    ⟨"Máy biến áp đổi điện áp theo tỉ số số vòng dây, $U_1/U_2 = N_1/N_2$, và chỉ làm việc với dòng xoay chiều hoặc dòng biến thiên.", "A transformer changes voltage by the ratio of turns, $U_1/U_2 = N_1/N_2$, and works only with alternating or changing current."⟩,
    ⟨"Với cùng công suất $P$ truyền đi, điện áp $U$ càng cao thì dòng $I = P/U$ càng nhỏ, nên hao phí $RI^2$ giảm rất nhanh.", "For the same power $P$, a higher voltage $U$ means a smaller current $I = P/U$, so the loss $RI^2$ falls very fast."⟩,
    ⟨"Hao phí trên dây là $P_{\\mathrm{hp}} = R\\,P^2/U^2$: tăng điện áp $10$ lần thì hao phí giảm $100$ lần.", "The loss in the line is $P_{\\mathrm{hp}} = R\\,P^2/U^2$: raising the voltage tenfold cuts the loss a hundredfold."⟩]
  sections := [
    { heading := ⟨"Dòng xoay chiều và điện áp hiệu dụng", "Alternating current and effective voltage"⟩, paras := [
      ⟨"Điện trong ổ cắm không có chiều cố định. Điện áp đổi dấu liên tục và đạt đỉnh nhiều lần mỗi giây. Với tần số $50\\,\\mathrm{Hz}$, mỗi giây có $50$ chu kỳ, tức $100$ lần đổi chiều. Để nói về mức điện áp, người ta dùng giá trị hiệu dụng $U = U_0/\\sqrt{2}$, với $U_0$ là điện áp đỉnh. Ổ $220\\,\\mathrm{V}$ có đỉnh khoảng $220 \\times \\sqrt{2} \\approx 311\\,\\mathrm{V}$.",
       "The electricity in a wall socket has no fixed direction. The voltage keeps reversing and reaches its peak many times a second. At $50\\,\\mathrm{Hz}$ there are $50$ cycles each second, so $100$ reversals. To describe the voltage level, we use the effective value $U = U_0/\\sqrt{2}$, where $U_0$ is the peak voltage. A $220\\,\\mathrm{V}$ outlet has a peak of about $220 \\times \\sqrt{2} \\approx 311\\,\\mathrm{V}$."⟩] },
    { heading := ⟨"Máy biến áp", "The transformer"⟩, paras := [
      ⟨"Một lõi sắt có hai cuộn dây, với số vòng $N_1$ và $N_2$. Dòng biến thiên ở cuộn sơ cấp tạo từ trường biến thiên trong lõi, và từ trường này cảm ứng điện áp ở cuộn thứ cấp. Vì vậy điện áp ra tỉ lệ với số vòng: $U_2 = U_1 N_2/N_1$. Ở nhà máy điện, máy biến áp tăng áp để truyền đi xa; gần khu dân cư, máy biến áp hạ áp xuống mức dùng được trong nhà. Mô hình giả định máy biến áp lí tưởng, không có mất mát, nên công suất vào bằng công suất ra.",
       "An iron core carries two coils with $N_1$ and $N_2$ turns. The changing current in the primary coil creates a changing magnetic field in the core, and this field induces a voltage in the secondary coil. So the output voltage is proportional to the turns: $U_2 = U_1 N_2/N_1$. At a power plant, a transformer steps the voltage up for long-distance transmission; near homes, a transformer steps it down to the level homes use. The model assumes an ideal transformer with no losses, so input power equals output power."⟩] },
    { heading := ⟨"Vì sao truyền đi ở điện áp cao?", "Why transmit at high voltage"⟩, paras := [
      ⟨"Dây dẫn có điện trở $R$, nên một phần điện bị đốt nóng trên đường đi: $P_{\\mathrm{hp}} = R\\,I^2$, với dòng $I = P/U$. Ví dụ: tải $100\\,\\mathrm{kW}$ qua dây $2\\,\\Omega$. Ở $10\\,\\mathrm{kV}$: $I = 100\\,000/10\\,000 = 10\\,\\mathrm{A}$ và hao phí $2 \\times 10^2 = 200\\,\\mathrm{W}$. Tăng điện áp lên $20\\,\\mathrm{kV}$ làm hao phí giảm còn $50\\,\\mathrm{W}$. Mô hình giả định hệ số công suất bằng $1$ và điện trở dây không đổi.",
       "A wire has resistance $R$, so part of the power turns into heat along the way: $P_{\\mathrm{hp}} = R\\,I^2$, with current $I = P/U$. Example: a $100\\,\\mathrm{kW}$ load through a $2\\,\\Omega$ line. At $10\\,\\mathrm{kV}$: $I = 100\\,000/10\\,000 = 10\\,\\mathrm{A}$ and the loss is $2 \\times 10^2 = 200\\,\\mathrm{W}$. Raising the voltage to $20\\,\\mathrm{kV}$ cuts the loss to $50\\,\\mathrm{W}$. The model assumes a power factor of $1$ and a constant wire resistance."⟩],
      table := some {
        caption := ⟨"Cùng tải $100\\,\\mathrm{kW}$ qua dây $2\\,\\Omega$ ở các điện áp khác nhau", "The same $100\\,\\mathrm{kW}$ load through a $2\\,\\Omega$ line at different voltages"⟩,
        header := [⟨"Điện áp U (kV)", "Voltage U (kV)"⟩, ⟨"Dòng I (A)", "Current I (A)"⟩, ⟨"Hao phí (W)", "Loss (W)"⟩],
        rows := [
          [⟨"$2$", "$2$"⟩, ⟨"$50$", "$50$"⟩, ⟨"$5\\,000$", "$5\\,000$"⟩],
          [⟨"$5$", "$5$"⟩, ⟨"$20$", "$20$"⟩, ⟨"$800$", "$800$"⟩],
          [⟨"$10$", "$10$"⟩, ⟨"$10$", "$10$"⟩, ⟨"$200$", "$200$"⟩],
          [⟨"$20$", "$20$"⟩, ⟨"$5$", "$5$"⟩, ⟨"$50$", "$50$"⟩],
          [⟨"$40$", "$40$"⟩, ⟨"$2.5$", "$2.5$"⟩, ⟨"$12.5$", "$12.5$"⟩]] } }
  ]
  confusions := [
    ⟨"Truyền điện ở điện áp cao làm hao điện ít hơn, không phải nhiều hơn. Dòng nhỏ đi thì nhiệt tỏa trên dây cũng nhỏ.", "Transmitting at high voltage loses less power, not more. A smaller current produces less heat in the wire."⟩,
    ⟨"Máy biến áp không tạo thêm công suất. Điện áp tăng thì dòng giảm tương ứng, nên công suất ra gần bằng công suất vào.", "A transformer does not add power. When the voltage rises, the current falls by the same factor, so output power is close to input power."⟩,
    ⟨"Máy biến áp không chạy được với dòng một chiều không đổi, vì khi đó từ trường không biến thiên và không cảm ứng điện áp sang cuộn thứ cấp.", "A transformer does not work with steady direct current, because the magnetic field does not change and no voltage is induced in the secondary coil."⟩]
  selfCheck := [
    { q := ⟨"Một điện áp hiệu dụng $110\\,\\mathrm{V}$ có đỉnh khoảng bao nhiêu? Lấy $\\sqrt{2} \\approx 1.414$.", "A $110\\,\\mathrm{V}$ effective voltage has a peak of about how much? Take $\\sqrt{2} \\approx 1.414$."⟩,
      a := ⟨"$U_0 = U\\sqrt{2} \\approx 110 \\times 1.414 \\approx 155.5\\,\\mathrm{V}$.", "$U_0 = U\\sqrt{2} \\approx 110 \\times 1.414 \\approx 155.5\\,\\mathrm{V}$."⟩ },
    { q := ⟨"Máy biến áp có $N_1 = 50$ vòng, $N_2 = 500$ vòng và $U_1 = 20\\,\\mathrm{V}$. Điện áp ra $U_2$ là bao nhiêu?", "A transformer has $N_1 = 50$ turns, $N_2 = 500$ turns and $U_1 = 20\\,\\mathrm{V}$. What is the output voltage $U_2$?"⟩,
      a := ⟨"$U_2 = U_1 N_2/N_1 = 20 \\times 500/50 = 200\\,\\mathrm{V}$.", "$U_2 = U_1 N_2/N_1 = 20 \\times 500/50 = 200\\,\\mathrm{V}$."⟩ },
    { q := ⟨"Với cùng tải $100\\,\\mathrm{kW}$ và dây $2\\,\\Omega$, nếu điện áp truyền tải tăng từ $10\\,\\mathrm{kV}$ lên $20\\,\\mathrm{kV}$, hao phí giảm đi bao nhiêu lần?", "With the same $100\\,\\mathrm{kW}$ load and $2\\,\\Omega$ line, if the transmission voltage rises from $10\\,\\mathrm{kV}$ to $20\\,\\mathrm{kV}$, by how many times does the loss fall?"⟩,
      a := ⟨"Hao phí tỉ lệ với $1/U^2$, nên giảm $4$ lần: từ $200\\,\\mathrm{W}$ xuống $50\\,\\mathrm{W}$.", "The loss is proportional to $1/U^2$, so it falls $4$ times: from $200\\,\\mathrm{W}$ to $50\\,\\mathrm{W}$."⟩ }]
  scene := {
    alt := ⟨"Phần 3D: hai cột điện cao dần theo điện áp, dây hồng dày là dòng lớn, các hạt cam là nhiệt hao phí; kèm đồ thị hao phí theo điện áp.", "3D view: two pylons rising with voltage, a thicker pink wire for more current, amber beads for lost heat; a loss graph beside."⟩
    altLong := ⟨"Hai cột điện cao dần theo điện áp, nối bằng dây hồng. Dây càng dày thì dòng càng lớn. Số hạt cam là phần nhiệt hao phí trên dây, và đồ thị hao phí theo điện áp đi xuống nhanh.", "Two pylons rise with voltage, joined by pink wires. Thicker wire means more current. Amber beads count the heat lost along the line, and a graph of loss against voltage falls steeply."⟩
    caption := ⟨"Kéo điện áp $U$ từ $2$ đến $40\\,\\mathrm{kV}$ để thấy hao phí giảm. Với $U = 10\\,\\mathrm{kV}$, hao phí là $200\\,\\mathrm{W}$. Công thức $P_{\\mathrm{hp}} = 2\\,(100/U)^2$, với $U$ tính bằng $\\mathrm{kV}$, dùng $P = 100\\,\\mathrm{kW}$, $R = 2\\,\\Omega$ và hệ số công suất bằng $1$. Cột điện và dây là minh họa; dây vẽ dày hơn khi dòng lớn hơn.", "Drag the voltage $U$ from $2$ to $40\\,\\mathrm{kV}$ to see the loss fall. At $U = 10\\,\\mathrm{kV}$ the loss is $200\\,\\mathrm{W}$. The formula $P_{\\mathrm{hp}} = 2\\,(100/U)^2$, with $U$ in $\\mathrm{kV}$, uses $P = 100\\,\\mathrm{kW}$, $R = 2\\,\\Omega$ and power factor $1$. The pylons and wires are illustrations; wires are drawn thicker when the current is larger."⟩
    labels := [⟨"first", ⟨"U (kV)", "U (kV)"⟩⟩, ⟨"result", ⟨"Hao phí (W)", "Loss (W)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.DienXoayChieuVaBienAp
