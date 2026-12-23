import Knowledge.Basic
namespace Knowledge.Data.NguyenTuElectron
open Knowledge

/-- Facts of lesson `nguyen-tu-electron`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "nt-cau-tao", concept := "nguyen-tu",
    statement := ⟨"Nguyên tử gồm hạt nhân (proton mang điện dương; phần lớn hạt nhân còn có nơtron không mang điện) và các electron mang điện âm ở lớp vỏ.",
                  "An atom has a nucleus (protons are positive; most nuclei also contain neutrons, which have no charge) and negatively charged electrons around it."⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "nt-trung-hoa", concept := "nguyen-tu",
    statement := ⟨"Nguyên tử trung hòa về điện: số proton bằng số electron.",
                  "An atom is electrically neutral: it has as many protons as electrons."⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "nt-so-hieu", concept := "nguyen-tu",
    statement := ⟨"Số proton chính là số hiệu nguyên tử Z và quyết định nguyên tố: Z = 11 là natri, Z = 17 là clo.",
                  "The number of protons is the atomic number Z and decides the element: Z = 11 is sodium, Z = 17 is chlorine."⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "nt-ti-so-khoi-luong", concept := "nguyen-tu",
    statement := ⟨"Một proton hay một nơtron nặng hơn một electron khoảng 1836 lần, nên khối lượng nguyên tử gần như nằm hết ở hạt nhân.",
                  "A proton or neutron is about 1836 times heavier than an electron, so almost all of an atom's mass sits in the nucleus."⟩,
    quantity := some ⟨1836, 0, ""⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "nt-duong-kinh", concept := "nguyen-tu",
    statement := ⟨"Đường kính nguyên tử cỡ 10⁻¹⁰ m; hạt nhân nhỏ hơn nguyên tử từ chục nghìn đến trăm nghìn lần, nên phần lớn nguyên tử là khoảng trống.",
                  "An atom is about 10⁻¹⁰ m across; the nucleus is tens of thousands of times smaller, so most of an atom is empty space."⟩,
    quantity := some ⟨1, -10, "m"⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "el-xep-lop", concept := "electron-lop",
    statement := ⟨"Electron xếp thành từng lớp có sức chứa tối đa 2n² (lớp 1 tối đa 2, lớp 2 tối đa 8, lớp 3 tối đa 18). Riêng với 18 nguyên tố đầu, lớp 3 điền đến 8 electron trước khi bắt đầu điền sang lớp 4.",
                  "Electrons sit in shells with maximum capacity 2n² (shell 1 holds at most 2, shell 2 at most 8, shell 3 at most 18). For the first 18 elements, shell 3 fills to 8 electrons before shell 4 begins."⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "el-ngoai-cung", concept := "electron-lop",
    statement := ⟨"Số electron ở lớp ngoài cùng quyết định tính chất hóa học của nguyên tử.",
                  "The electrons in the outer shell decide an atom's chemical behaviour."⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "el-vi-du", concept := "electron-lop",
    statement := ⟨"Na có 11 electron xếp 2, 8, 1; Cl có 17 electron xếp 2, 8, 7; Ar có 18 electron xếp 2, 8, 8.",
                  "Na has 11 electrons arranged 2, 8, 1; Cl has 17 arranged 2, 8, 7; Ar has 18 arranged 2, 8, 8."⟩,
    sources := [{ subject := .hoa, lop := 8 }] },
  { id := "ion-dinh-nghia", concept := "ion",
    statement := ⟨"Nguyên tử mất electron thành ion dương, nhận electron thành ion âm; số proton không đổi.",
                  "An atom that loses electrons becomes a positive ion, one that gains electrons becomes a negative ion; the proton count never changes."⟩,
    sources := [{ subject := .hoa, lop := 8 }] }
]

/-- Lesson `nguyen-tu-electron` (Bài 1, môn Hóa học, giai đoạn 1). -/
def lesson : Option Lesson := some {
  slug := "nguyen-tu-electron"
  description := ⟨"Nguyên tử gồm hạt nhân và các electron xếp thành lớp. Xoay mô hình 3D, đổi số proton và xem ion hình thành.",
                  "An atom is a nucleus plus electrons in shells. Rotate the 3D model, change the proton count and watch ions form."⟩
  lead := ⟨"Từ hạt muối ăn trên bàn, ánh đỏ cam của đèn neon đến bóng đèn LED trên màn hình, mọi thứ quanh ta đều được ghép từ những viên gạch siêu nhỏ gọi là nguyên tử.",
           "From table salt on the kitchen counter to glowing neon signs and LED screens, everything around us is built from tiny building blocks called atoms."⟩
  concepts := ["nguyen-tu", "electron-lop", "ion"]
  core := [
    ⟨"Nguyên tử gồm hạt nhân (proton mang điện dương, thường kèm nơtron không mang điện) và lớp vỏ gồm các electron mang điện âm.",
     "An atom consists of a nucleus (positively charged protons, usually with neutral neutrons) surrounded by negatively charged electrons."⟩,
    ⟨"Nguyên tử trung hòa về điện vì số proton bằng số electron; số proton $Z$ quyết định tên nguyên tố ($Z = 11$ là natri, $Z = 17$ là clo).",
     "An atom is electrically neutral because protons equal electrons; the proton number $Z$ defines the element ($Z = 11$ is sodium, $Z = 17$ is chlorine)."⟩,
    ⟨"Lớp electron thứ $n$ chứa tối đa $2n^2$ electron ($2, 8, 18, \\dots$); riêng với 18 nguyên tố đầu, lớp 3 điền đến 8 trước khi bắt đầu sang lớp 4.",
     "Shell $n$ holds at most $2n^2$ electrons ($2, 8, 18, \\dots$); for the first 18 elements, shell 3 fills to 8 before shell 4 begins."⟩,
    ⟨"Số electron lớp ngoài cùng quyết định tính chất hóa học; nguyên tử mất hay nhận electron sẽ trở thành ion mang điện.",
     "The outer-shell electrons govern chemical behaviour; losing or gaining electrons turns an atom into a charged ion."⟩
  ]
  sections := [
    { heading := ⟨"Ba loại hạt", "Three kinds of particles"⟩
      paras := [
        ⟨"Nguyên tử được tạo thành từ ba loại hạt cơ bản. **Proton** (điện tích $+1$) và **nơtron** (điện tích $0$, phần lớn nguyên tử đều có trừ hiđro thường) tụ lại ở hạt nhân tại tâm. **Electron** (điện tích $-1$) chuyển động quanh hạt nhân.",
         "An atom is built from three basic particles. **Protons** (charge $+1$) and **neutrons** (charge $0$, present in almost all atoms except ordinary hydrogen) sit tightly packed in the central nucleus. **Electrons** (charge $-1$) move around it."⟩,
        ⟨"Một proton hoặc nơtron nặng gấp khoảng {q:nt-ti-so-khoi-luong} lần một electron, nên gần như toàn bộ khối lượng nguyên tử tập trung ở hạt nhân.",
         "A proton or neutron is about {q:nt-ti-so-khoi-luong} times heavier than an electron, so nearly all of an atom's mass lives in its nucleus."⟩,
        ⟨"Đường kính nguyên tử cỡ {q:nt-duong-kinh}. Hạt nhân nhỏ hơn nguyên tử hàng chục nghìn lần, nên phần lớn thể tích nguyên tử thực ra là khoảng trống.",
         "An atom is about {q:nt-duong-kinh} across. The nucleus is tens of thousands of times smaller than the whole atom, so most of an atom is empty space."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Ba loại hạt cấu tạo nên nguyên tử", "Three particles that build an atom"⟩
        header := [⟨"Hạt", "Particle"⟩, ⟨"Điện tích", "Charge"⟩, ⟨"Vị trí", "Location"⟩]
        rows := [
          [.both "Proton", .both "$+1$", ⟨"Hạt nhân", "Nucleus"⟩],
          [⟨"Nơtron", "Neutron"⟩, .both "$0$", ⟨"Hạt nhân", "Nucleus"⟩],
          [.both "Electron", .both "$-1$", ⟨"Lớp vỏ", "Shells"⟩]
        ]
      } },
    { heading := ⟨"Electron xếp thành lớp", "Electrons sit in shells"⟩
      paras := [
        ⟨"Electron không phân bố ngẫu nhiên mà xếp theo từng **lớp** (các mức năng lượng gần nhau; vòng tròn trong hình chỉ là cách vẽ trực quan). Sức chứa tối đa của lớp thứ $n$ tuân theo công thức $2n^2$: lớp 1 tối đa $2 \\cdot 1^2 = 2$, lớp 2 tối đa $2 \\cdot 2^2 = 8$, lớp 3 tối đa $2 \\cdot 3^2 = 18$ electron.",
         "Electrons do not sit at random. They occupy **shells** of similar energy (concentric rings are a visual model). Shell $n$ has maximum capacity $2n^2$: shell 1 holds at most $2 \\cdot 1^2 = 2$, shell 2 at most $2 \\cdot 2^2 = 8$, and shell 3 at most $2 \\cdot 3^2 = 18$ electrons."⟩,
        ⟨"Riêng với 18 nguyên tố đầu tiên (từ H đến Ar), các electron điền lần lượt vào lớp 1 (tối đa 2), lớp 2 (tối đa 8) và lớp 3 đến 8 electron — sau đó ở nguyên tố thứ 19 (kali), electron mới bắt đầu điền vào lớp 4 trước khi quay lại lấp nốt phần còn lại của lớp 3. Khi electron nhảy giữa các mức năng lượng, nguyên tử phát ra ánh sáng có màu đặc trưng — đó là nguyên lý của đèn neon và đèn LED.",
         "For the first 18 elements (H through Ar), electrons fill shell 1 (up to 2), shell 2 (up to 8) and shell 3 up to 8 — then at element 19 (potassium), electrons start filling shell 4 before later completing the rest of shell 3. When electrons hop between energy levels, atoms emit light of characteristic colours — the physics behind neon signs and LEDs."⟩
      ]
      bullets := [
        ⟨"Natri ($\\mathrm{Na}$, $Z = 11$): $11$ electron xếp $2, 8, 1$.", "Sodium ($\\mathrm{Na}$, $Z = 11$): $11$ electrons arranged $2, 8, 1$."⟩,
        ⟨"Clo ($\\mathrm{Cl}$, $Z = 17$): $17$ electron xếp $2, 8, 7$.", "Chlorine ($\\mathrm{Cl}$, $Z = 17$): $17$ electrons arranged $2, 8, 7$."⟩,
        ⟨"Agon ($\\mathrm{Ar}$, $Z = 18$): $18$ electron xếp $2, 8, 8$.", "Argon ($\\mathrm{Ar}$, $Z = 18$): $18$ electrons arranged $2, 8, 8$."⟩
      ]
      table := none },
    { heading := ⟨"Ion: khi nguyên tử mất hoặc nhận electron", "Ions: when an atom loses or gains electrons"⟩
      paras := [
        ⟨"**Ion** là nguyên tử (hoặc nhóm nguyên tử) đã mất hay nhận thêm electron nên mang điện tích. **Số proton $Z$ không đổi**, vì thế nguyên tố vẫn giữ nguyên. Mất electron tạo **ion dương** (cation); nhận electron tạo **ion âm** (anion). Hạt muối ăn quen thuộc chính là mạng tinh thể gồm vô số ion $\\mathrm{Na^+}$ và $\\mathrm{Cl^-}$ hút nhau.",
         "An **ion** is an atom (or group of atoms) that has lost or gained electrons and therefore carries a net charge. The **proton number $Z$ never changes**, so the element stays the same. Losing electrons makes a **positive ion** (cation); gaining electrons makes a **negative ion** (anion). Ordinary table salt is simply a crystal of $\\mathrm{Na^+}$ and $\\mathrm{Cl^-}$ ions attracting each other."⟩
      ]
      bullets := [
        ⟨"Natri mất 1 electron: $\\mathrm{Na} \\to \\mathrm{Na^+} + e^-$ (còn $10$ electron, xếp $2, 8$).",
         "Sodium loses 1 electron: $\\mathrm{Na} \\to \\mathrm{Na^+} + e^-$ ($10$ electrons left, arranged $2, 8$)."⟩,
        ⟨"Clo nhận 1 electron: $\\mathrm{Cl} + e^- \\to \\mathrm{Cl^-}$ (có $18$ electron, xếp $2, 8, 8$ giống agon).",
         "Chlorine gains 1 electron: $\\mathrm{Cl} + e^- \\to \\mathrm{Cl^-}$ ($18$ electrons, arranged $2, 8, 8$ like argon)."⟩
      ]
      table := none }
  ]
  confusions := [
    ⟨"Electron không quay theo quỹ đạo tròn như hành tinh quanh Mặt Trời. Các vòng tròn trong hình là mô hình đơn giản hóa; vật lý lượng tử mô tả electron bằng đám mây xác suất.",
     "Electrons do not orbit on circular tracks like planets around the Sun. The rings are a simplified model; quantum physics describes electrons as probability clouds."⟩,
    ⟨"Lớp 3 không phải chỉ chứa tối đa 8 electron. Sức chứa thật của lớp 3 là $2 \\cdot 3^2 = 18$; chỉ riêng 18 nguyên tố đầu mới dừng ở $8$ trước khi lớp 4 bắt đầu.",
     "Shell 3 does not hold at most 8 electrons. Its true capacity is $2 \\cdot 3^2 = 18$; only for the first 18 elements does it pause at $8$ before shell 4 starts."⟩,
    ⟨"Đổi số electron chỉ tạo ra ion của cùng một nguyên tố. Muốn đổi sang nguyên tố khác phải đổi số proton $Z$.",
     "Changing the electron count only makes an ion of the same element. Getting a different element requires changing the proton number $Z$."⟩
  ]
  selfCheck := [
    { q := ⟨"Natri có $Z = 11$. Nguyên tử trung hòa có bao nhiêu electron và xếp vào các lớp thế nào?",
            "Sodium has $Z = 11$. How many electrons does a neutral atom have, and how are they arranged?"⟩,
      a := ⟨"$11$ electron, xếp theo các lớp $2, 8, 1$.", "$11$ electrons, arranged $2, 8, 1$."⟩ },
    { q := ⟨"Theo công thức $2n^2$, lớp electron thứ $3$ có sức chứa tối đa bao nhiêu electron?",
            "By the formula $2n^2$, what is the maximum capacity of the 3rd electron shell?"⟩,
      a := ⟨"$2 \\cdot 3^2 = 18$ electron (riêng với 18 nguyên tố đầu, lớp 3 điền đến $8$ trước khi mở lớp 4).",
            "$2 \\cdot 3^2 = 18$ electrons (for the first 18 elements, shell 3 fills to $8$ before shell 4 starts)."⟩ },
    { q := ⟨"Clo ($Z = 17$) nhận thêm 1 electron thì trở thành ion gì và có bao nhiêu electron?",
            "Chlorine ($Z = 17$) gains one electron. Which ion does it become, and how many electrons does it have?"⟩,
      a := ⟨"Ion âm $\\mathrm{Cl^-}$, có $18$ electron, xếp $2, 8, 8$ giống khí hiếm agon.",
            "The negative ion $\\mathrm{Cl^-}$, with $18$ electrons arranged $2, 8, 8$ like argon."⟩ }
  ]
  scene := {
    alt := ⟨"Mô hình nguyên tử: hạt nhân ở giữa, các electron chạy trên ba lớp vòng quanh.",
           "Atom model: a nucleus in the middle with electrons moving on three shells around it."⟩
    altLong := ⟨"Hạt nhân ở giữa gồm proton màu đỏ và nơtron màu xám. Ba vòng mờ là ba lớp electron, electron màu xanh chạy trên các vòng. Thanh trượt đổi số proton Z; ba nút chọn trung hòa, mất hoặc nhận 1 electron.",
               "The nucleus in the middle has red protons and grey neutrons. Three faint rings are the electron shells, with blue electrons moving on them. The slider changes the proton count Z; three buttons choose neutral, losing or gaining one electron."⟩
    caption := ⟨"Kéo để xoay. Hạt nhân được vẽ to hơn thật rất nhiều để dễ nhìn. Thử đổi $Z$ từ $1$ đến $18$ để xem ba lớp đầu điền dần $2$, rồi $8$, rồi $8$, và bấm thử trạng thái mất hay nhận 1 electron.",
               "Drag to rotate. The nucleus is drawn much larger than in reality so it is easy to see. Vary $Z$ from $1$ to $18$ to watch the first three shells fill $2$, $8$, $8$, and try losing or gaining 1 electron."⟩
    data := ["elements"]
    labels := [
      { key := "slider-z", text := ⟨"Số proton Z", "Number of protons Z"⟩ },
      { key := "mode-label", text := ⟨"Trạng thái", "State"⟩ },
      { key := "mode-neutral", text := ⟨"Trung hòa", "Neutral"⟩ },
      { key := "mode-lose", text := ⟨"Mất 1 electron", "Lose 1 electron"⟩ },
      { key := "mode-gain", text := ⟨"Nhận 1 electron", "Gain 1 electron"⟩ },
      { key := "ro-element", text := ⟨"Nguyên tố", "Element"⟩ },
      { key := "ro-particles", text := ⟨"Hạt", "Particles"⟩ },
      { key := "ro-shells", text := ⟨"Lớp electron", "Electron shells"⟩ },
      { key := "ro-charge", text := ⟨"Điện tích", "Charge"⟩ },
      { key := "fmt-element", text := ⟨"{symbol} ({name}), Z = {z}", "{symbol} ({name}), Z = {z}"⟩ },
      { key := "fmt-particles", text := ⟨"{p} proton, {n} nơtron, {e} electron", "{p} protons, {n} neutrons, {e} electrons"⟩ },
      { key := "fmt-no-electrons", text := ⟨"không có electron", "no electrons"⟩ },
      { key := "fmt-neutral", text := ⟨"trung hòa (0)", "neutral (0)"⟩ },
      { key := "fmt-cation", text := ⟨"ion dương (+{c})", "positive ion (+{c})"⟩ },
      { key := "fmt-anion", text := ⟨"ion âm (−{c})", "negative ion (−{c})"⟩ },
      { key := "lbl-nucleus", text := ⟨"Hạt nhân (proton + nơtron)", "Nucleus (protons + neutrons)"⟩ },
      { key := "lbl-electron", text := ⟨"electron", "electron"⟩ }
    ]
  }
}

end Knowledge.Data.NguyenTuElectron
