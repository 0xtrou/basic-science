import Knowledge.Basic
namespace Knowledge.Data.MachDienNoiTiepSongSong
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "mc-dien-ap-nha", concept := "mach-noi-tiep-song-song",
    statement := ⟨"Điện lưới trong nhà ở Việt Nam có hiệu điện thế $220\\,\\mathrm{V}$; mọi thiết bị trong nhà được nối song song để mỗi thiết bị nhận đủ $220\\,\\mathrm{V}$.", "Household mains in Vietnam is $220\\,\\mathrm{V}$; every appliance is connected in parallel so that each one receives the full $220\\,\\mathrm{V}$."⟩,
    quantity := some ⟨22, 1, "V"⟩, sources := [ly 9] },
  { id := "mc-pin", concept := "mach-noi-tiep-song-song",
    statement := ⟨"Một pin tiểu thường có hiệu điện thế khoảng $1.5\\,\\mathrm{V}$.", "A common AA cell has a voltage of about $1.5\\,\\mathrm{V}$."⟩,
    quantity := some ⟨15, -1, "V"⟩, sources := [ly 7] },
  { id := "mc-noi-tiep", concept := "mach-noi-tiep-song-song",
    statement := ⟨"Mạch nối tiếp: cùng một dòng điện qua mọi phần tử; điện trở tương đương $R = R_1 + R_2 + \\dots$; hiệu điện thế chia theo điện trở.", "Series circuit: the same current flows through every element; the equivalent resistance is $R = R_1 + R_2 + \\dots$; the voltage is shared in proportion to resistance."⟩,
    sources := [ly 9] },
  { id := "mc-song-song", concept := "mach-noi-tiep-song-song",
    statement := ⟨"Mạch song song: cùng một hiệu điện thế trên các nhánh; $\\dfrac{1}{R} = \\dfrac{1}{R_1} + \\dfrac{1}{R_2} + \\dots$; dòng điện chia theo nhánh.", "Parallel circuit: every branch has the same voltage; $\\dfrac{1}{R} = \\dfrac{1}{R_1} + \\dfrac{1}{R_2} + \\dots$; the current divides among the branches."⟩,
    sources := [ly 9] },
  { id := "mc-jun", concept := "dinh-luat-jun",
    statement := ⟨"Định luật Jun–Len-xơ: nhiệt tỏa ra trên điện trở là $Q = I^2 R t$.", "Joule's law: the heat released in a resistor is $Q = I^2 R t$."⟩,
    sources := [ly 9] },
  { id := "mc-cong-suat", concept := "dinh-luat-jun",
    statement := ⟨"Công suất điện $P = UI$; bóng đèn ghi $220\\,\\mathrm{V}$–$75\\,\\mathrm{W}$ khi sáng bình thường có dòng điện khoảng $0.34\\,\\mathrm{A}$.", "Electrical power is $P = UI$; a bulb rated $220\\,\\mathrm{V}$–$75\\,\\mathrm{W}$ draws about $0.34\\,\\mathrm{A}$ when it glows at full brightness."⟩,
    quantity := some ⟨75, 0, "W"⟩, sources := [ly 9] }
]

def lesson : Option Lesson := some {
  slug := "mach-dien-noi-tiep-song-song"
  description := ⟨"Tính điện trở tương đương của mạch nối tiếp và song song, vì sao đồ dùng trong nhà được mắc song song và cách tính công suất, nhiệt Jun.", "Find equivalent resistance in series and parallel circuits, why household appliances are wired in parallel, and how power and Joule heating follow."⟩
  lead := ⟨"Vì sao tắt một bóng đèn trong nhà thì các bóng khác vẫn sáng, còn chuỗi đèn trang trí mắc nối tiếp thì hỏng một bóng là cả chuỗi tối? Câu trả lời nằm ở cách dòng điện và hiệu điện thế được chia.", "Why do the other lamps stay on when you switch one off at home, yet one dead bulb in a string of decorative lights darkens the whole string? The answer lies in how current and voltage are shared."⟩
  concepts := ["mach-noi-tiep-song-song", "dinh-luat-jun"]
  core := [
    ⟨"Mạch nối tiếp là một đường đi duy nhất: cùng một dòng điện qua mọi phần tử và $R = R_1 + R_2$. Hỏng một chỗ là cả mạch tắt.", "A series circuit is one path: the same current flows through every element and $R = R_1 + R_2$. A break anywhere switches the whole circuit off."⟩,
    ⟨"Mạch song song có các nhánh cùng hiệu điện thế; $\\dfrac{1}{R} = \\dfrac{1}{R_1} + \\dfrac{1}{R_2}$, nên điện trở tương đương luôn nhỏ hơn điện trở nhỏ nhất trong các nhánh.", "A parallel circuit has branches at the same voltage; $\\dfrac{1}{R} = \\dfrac{1}{R_1} + \\dfrac{1}{R_2}$, so the equivalent resistance is always smaller than the smallest branch."⟩,
    ⟨"Nhà ta mắc song song vì mỗi đồ dùng cần đủ $220\\,\\mathrm{V}$ và hoạt động độc lập: tắt một bóng không làm các bóng khác tắt.", "Homes wire appliances in parallel because each needs the full $220\\,\\mathrm{V}$ and must work independently: switching one bulb off does not switch the others off."⟩,
    ⟨"Công suất điện là $P = UI = I^2 R = U^2/R$. Trên cùng hiệu điện thế $220\\,\\mathrm{V}$, thiết bị công suất lớn có điện trở nhỏ.", "Electrical power is $P = UI = I^2 R = U^2/R$. At the same $220\\,\\mathrm{V}$, a higher-power appliance has a lower resistance."⟩,
    ⟨"Dòng điện qua điện trở tỏa nhiệt $Q = I^2 R t$. Dây quá nhỏ gặp tải lớn sẽ nóng và có thể cháy, nên cầu chì và aptomat được đặt để ngắt mạch.", "Current through a resistor releases heat $Q = I^2 R t$. A wire too thin for a large load overheats and may catch fire, which is why fuses and circuit breakers cut the circuit."⟩]
  sections := [
    { heading := ⟨"Điện trở tương đương: $R_1 = 60\\,\\Omega$ mắc với $R_2$", "Equivalent resistance: $R_1 = 60\\,\\Omega$ with $R_2$"⟩, paras := [
      ⟨"Xét hai điện trở $R_1 = 60\\,\\Omega$ và $R_2$ (đơn vị $\\Omega$). Khi mắc song song, điện trở tương đương là $R_{\\parallel} = \\dfrac{R_1 R_2}{R_1 + R_2}$. Mô hình giả định điện trở là lí tưởng, không đổi theo nhiệt độ, và dây nối không có điện trở.",
       "Take two resistors, $R_1 = 60\\,\\Omega$ and $R_2$ (in $\\Omega$). In parallel, the equivalent resistance is $R_{\\parallel} = \\dfrac{R_1 R_2}{R_1 + R_2}$. The model assumes ideal resistors whose values do not change with temperature, and wires with no resistance."⟩,
      ⟨"Ví dụ: với $R_2 = 30\\,\\Omega$, $R_{\\parallel} = \\dfrac{60 \\times 30}{60 + 30} = \\dfrac{1800}{90} = 20\\,\\Omega$. Cùng cặp điện trở đó mắc nối tiếp cho $R = 60 + 30 = 90\\,\\Omega$, lớn hơn nhiều.",
       "Example: with $R_2 = 30\\,\\Omega$, $R_{\\parallel} = \\dfrac{60 \\times 30}{60 + 30} = \\dfrac{1800}{90} = 20\\,\\Omega$. The same pair in series gives $R = 60 + 30 = 90\\,\\Omega$, much larger."⟩] },
    { heading := ⟨"Nối tiếp và song song với nguồn $6\\,\\mathrm{V}$", "Series and parallel with a $6\\,\\mathrm{V}$ source"⟩, paras := [
      ⟨"Nối tiếp hai điện trở $10\\,\\Omega$ và $20\\,\\Omega$ vào pin $6\\,\\mathrm{V}$: $R = 30\\,\\Omega$, $I = 6/30 = 0.2\\,\\mathrm{A}$, và hiệu điện thế chia thành $U_1 = 0.2 \\times 10 = 2\\,\\mathrm{V}$, $U_2 = 0.2 \\times 20 = 4\\,\\mathrm{V}$, tổng đúng bằng $6\\,\\mathrm{V}$.",
       "Two resistors, $10\\,\\Omega$ and $20\\,\\Omega$, in series across a $6\\,\\mathrm{V}$ cell: $R = 30\\,\\Omega$, $I = 6/30 = 0.2\\,\\mathrm{A}$, and the voltage splits into $U_1 = 0.2 \\times 10 = 2\\,\\mathrm{V}$ and $U_2 = 0.2 \\times 20 = 4\\,\\mathrm{V}$, which add to $6\\,\\mathrm{V}$."⟩,
      ⟨"Song song hai điện trở đó: $R = \\dfrac{10 \\times 20}{30} \\approx 6.67\\,\\Omega$. Mỗi nhánh đều có $6\\,\\mathrm{V}$, nên dòng qua $10\\,\\Omega$ là $0.6\\,\\mathrm{A}$, qua $20\\,\\Omega$ là $0.3\\,\\mathrm{A}$, tổng $0.9\\,\\mathrm{A}$.",
       "The same two resistors in parallel: $R = \\dfrac{10 \\times 20}{30} \\approx 6.67\\,\\Omega$. Each branch sees $6\\,\\mathrm{V}$, so the current through $10\\,\\Omega$ is $0.6\\,\\mathrm{A}$, through $20\\,\\Omega$ is $0.3\\,\\mathrm{A}$, and the total is $0.9\\,\\mathrm{A}$."⟩] },
    { heading := ⟨"Công suất điện và định luật Jun–Len-xơ", "Electrical power and Joule's law"⟩, paras := [
      ⟨"Bóng đèn $220\\,\\mathrm{V}$–$75\\,\\mathrm{W}$ có dòng điện $I = P/U = 75/220 \\approx 0.34\\,\\mathrm{A}$ khi sáng bình thường. Nếu dòng $I$ chạy qua điện trở $R$ trong thời gian $t$, nhiệt tỏa ra là $Q = I^2 R t$ (đơn vị J khi $I$ tính bằng A, $R$ bằng $\\Omega$, $t$ bằng s).",
       "A $220\\,\\mathrm{V}$–$75\\,\\mathrm{W}$ bulb draws $I = P/U = 75/220 \\approx 0.34\\,\\mathrm{A}$ when it glows normally. If current $I$ flows through resistance $R$ for time $t$, the heat is $Q = I^2 R t$ (in J when $I$ is in A, $R$ in $\\Omega$, $t$ in s)."⟩,
      ⟨"Điện năng tiêu thụ bằng công suất nhân thời gian, xem [bài Năng lượng](lesson:nang-luong). Điện trở và dây dẫn đều phải được chọn để không nóng quá mức khi tải tăng, xem [bài Dòng điện và điện trở](lesson:dong-dien-va-dien-tro).",
       "Electrical energy used is power times time; see [the Energy lesson](lesson:nang-luong). Wires and resistors must be chosen so they do not overheat as the load grows; see [the Current and resistance lesson](lesson:dong-dien-va-dien-tro)."⟩] } ]
  confusions := [
    ⟨"Điện trở song song nhỏ đi chứ không lớn lên: thêm một nhánh làm tổng dòng điện tăng và điện trở tương đương giảm.", "Parallel resistance gets smaller, not larger: adding a branch raises the total current and lowers the equivalent resistance."⟩,
    ⟨"Mắc nối tiếp thì bóng có điện trở lớn hơn sẽ sáng hơn. Bóng $40\\,\\mathrm{W}$ có điện trở lớn hơn bóng $100\\,\\mathrm{W}$ nên sáng hơn khi nối tiếp, dù bóng $100\\,\\mathrm{W}$ có công suất định mức lớn hơn.", "In series, the bulb with the larger resistance glows brighter. A $40\\,\\mathrm{W}$ bulb has more resistance than a $100\\,\\mathrm{W}$ one, so it is brighter in series, even though the $100\\,\\mathrm{W}$ bulb has the larger rated power."⟩,
    ⟨"Aptomat không bảo vệ người khỏi giật điện nếu không có chức năng chống rò: nó chỉ ngắt khi dòng quá lớn.", "A circuit breaker does not protect a person from electric shock unless it has leakage protection: it only trips when the current is too high."⟩]
  selfCheck := [
    { q := ⟨"Ba điện trở $30\\,\\Omega$ mắc song song có điện trở tương đương bao nhiêu?", "What is the equivalent resistance of three $30\\,\\Omega$ resistors in parallel?"⟩,
      a := ⟨"Từ $1/R = 3/30$ suy ra $R = 10\\,\\Omega$.", "From $1/R = 3/30$ we get $R = 10\\,\\Omega$."⟩ },
    { q := ⟨"Đèn $75\\,\\mathrm{W}$ chạy liên tục $4$ giờ tiêu thụ bao nhiêu kilôoat giờ?", "How many kilowatt-hours does a $75\\,\\mathrm{W}$ lamp use in $4$ hours of continuous running?"⟩,
      a := ⟨"$A = P t = 0.075\\,\\mathrm{kW} \\times 4\\,\\mathrm{h} = 0.3\\,\\mathrm{kWh}$.", "$A = P t = 0.075\\,\\mathrm{kW} \\times 4\\,\\mathrm{h} = 0.3\\,\\mathrm{kWh}$."⟩ },
    { q := ⟨"Vì sao cắm nhiều thiết bị công suất lớn vào một dây điện nhỏ lại nguy hiểm?", "Why is plugging many high-power appliances into one thin cable dangerous?"⟩,
      a := ⟨"Các thiết bị mắc song song nên tổng dòng $I$ tăng. Dây nhỏ có điện trở $R$ lớn, mà nhiệt $Q = I^2 R t$ tăng theo bình phương của $I$, nên dây nóng lên và có thể cháy.", "Appliances in parallel raise the total current $I$. A thin cable has a large resistance $R$, and the heat $Q = I^2 R t$ grows with the square of $I$, so the cable overheats and can catch fire."⟩ }]
  scene := {
    alt := ⟨"Ba bóng đèn nối tiếp, song song hoặc hỗn hợp: đổi điện trở, cho một bóng cháy và xem các bóng khác ra sao.", "Three bulbs in series, parallel or mixed: change resistances, burn one out and watch how the others respond."⟩
    altLong := ⟨"Bộ nguồn 3D với ba bóng đèn và dây dẫn; người xem chọn cách nối, kéo hiệu điện thế và điện trở từng bóng, rồi đọc dòng điện, công suất và điện trở tương đương.", "A 3D bench with a battery, three bulbs and wires; the viewer picks the wiring, drags the source voltage and each bulb's resistance, and reads current, power and equivalent resistance."⟩
    caption := ⟨"Kéo hiệu điện thế nguồn và điện trở để xem dòng điện, công suất. Công thức dùng là $R_{\\parallel} = R_1 R_2/(R_1 + R_2)$ và $P = UI$; ở đồ thị, $R_2$ từ $5$ đến $120\\,\\Omega$ và $R_1 = 60\\,\\Omega$. Độ sáng tương đối so với bóng sáng nhất chỉ là cách hiển thị, không phải đo quang; điện trở được coi là không đổi.", "Drag the source voltage and resistances to read current and power. The formulas are $R_{\\parallel} = R_1 R_2/(R_1 + R_2)$ and $P = UI$; on the graph $R_2$ runs from $5$ to $120\\,\\Omega$ with $R_1 = 60\\,\\Omega$. Relative brightness against the brightest bulb is a display choice, not a photometric measure; resistances are treated as constant."⟩
    labels := [⟨"first", ⟨"R₂ (Ω)", "R₂ (Ω)"⟩⟩, ⟨"result", ⟨"R∥ (Ω)", "R∥ (Ω)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.MachDienNoiTiepSongSong
