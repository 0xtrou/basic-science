import Knowledge.Basic
namespace Knowledge.Data.LienKetHoaHoc
open Knowledge

/-- Facts of lesson `lien-ket-hoa-hoc`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "lk-bat-tu", concept := "lien-ket-ion",
    statement := ⟨"Các nguyên tử liên kết để lớp electron ngoài cùng có 8 electron (riêng H và He là 2) như khí hiếm: đây là quy tắc bát tử, một xu hướng chứ không phải luật tuyệt đối.",
                  "Atoms bond so that the outer shell holds 8 electrons (2 for H and He) like a noble gas: the octet rule, a tendency rather than a strict law."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-ion-dinh-nghia", concept := "lien-ket-ion",
    statement := ⟨"Liên kết ion thường tạo giữa kim loại và phi kim: kim loại nhường electron thành ion dương, phi kim nhận electron thành ion âm, hai ion trái dấu hút nhau bằng lực hút tĩnh điện.",
                  "An ionic bond often forms between a metal and a non-metal: the metal gives away electrons and becomes a positive ion, the non-metal takes them and becomes a negative ion, and the opposite charges attract."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-nacl-vi-du", concept := "lien-ket-ion",
    statement := ⟨"Na (2, 8, 1) nhường 1 electron thành Na⁺ (2, 8); Cl (2, 8, 7) nhận 1 electron thành Cl⁻ (2, 8, 8).",
                  "Na (2, 8, 1) gives one electron and becomes Na⁺ (2, 8); Cl (2, 8, 7) takes it and becomes Cl⁻ (2, 8, 8)."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-nacl-tinh-the", concept := "lien-ket-ion",
    statement := ⟨"NaCl rắn là tinh thể gồm rất nhiều ion Na⁺ và Cl⁻ xen kẽ, không có phân tử NaCl riêng lẻ.",
                  "Solid NaCl is a crystal of countless Na⁺ and Cl⁻ ions side by side; there is no separate NaCl molecule."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-nacl-nong-chay", concept := "lien-ket-ion",
    statement := ⟨"NaCl nóng chảy ở khoảng 801 °C.",
                  "Sodium chloride melts at about 801 °C."⟩,
    quantity := some ⟨801, 0, "°C"⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-nacl-dan-dien", concept := "lien-ket-ion",
    statement := ⟨"NaCl rắn không dẫn điện vì các ion bị giữ cố định; khi nóng chảy hoặc tan trong nước, các ion di chuyển tự do nên dẫn điện.",
                  "Solid NaCl does not conduct because its ions are held in place; melted or dissolved in water the ions move freely, so it conducts."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-cht-dinh-nghia", concept := "lien-ket-cong-hoa-tri",
    statement := ⟨"Liên kết cộng hóa trị tạo giữa các nguyên tử phi kim bằng cách dùng chung các cặp electron.",
                  "A covalent bond forms between non-metal atoms that share pairs of electrons."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-h2o", concept := "lien-ket-cong-hoa-tri",
    statement := ⟨"Trong H₂O, O (2, 6) dùng chung 2 cặp electron với 2 nguyên tử H: O đủ 8 electron ngoài cùng, mỗi H đủ 2.",
                  "In H₂O, O (2, 6) shares 2 pairs of electrons with 2 H atoms: O gets 8 outer electrons, each H gets 2."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-nuoc-goc", concept := "lien-ket-cong-hoa-tri",
    statement := ⟨"Phân tử nước có dạng gấp khúc, góc liên kết khoảng 104,5°.",
                  "A water molecule is bent, with a bond angle of about 104.5°."⟩,
    quantity := some ⟨1045, -1, "°"⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "lk-doi-ba", concept := "lien-ket-cong-hoa-tri",
    statement := ⟨"Phân tử O₂ có liên kết đôi (dùng chung 2 cặp electron), phân tử N₂ có liên kết ba (3 cặp).",
                  "O₂ has a double bond (2 shared pairs); N₂ has a triple bond (3 pairs)."⟩,
    sources := [{ subject := .hoa, lop := 10 }] }
]

/-- Lesson `lien-ket-hoa-hoc` (Bài 3, môn Hóa học, giai đoạn 1). -/
def lesson : Option Lesson := some {
  slug := "lien-ket-hoa-hoc"
  description := ⟨"Nguyên tử nối với nhau bằng cách cho, nhận hoặc dùng chung electron. Xem liên kết ion trong NaCl và cộng hóa trị trong H₂O.",
                  "Atoms bond by giving, taking or sharing electrons. Watch the ionic bond in NaCl and the covalent bond in H₂O."⟩
  lead := ⟨"Natri là kim loại cháy nổ khi gặp nước, còn clo là khí độc — nhưng khi ghép lại chúng tạo thành muối ăn vô hại. Bí mật nằm ở cách các nguyên tử trao đổi hoặc dùng chung electron.",
           "Sodium bursts into flame in water and chlorine is a toxic gas — yet together they form harmless table salt. The secret lies in how atoms trade or share electrons."⟩
  concepts := ["lien-ket-ion", "lien-ket-cong-hoa-tri"]
  core := [
    ⟨"Nguyên tử thường liên kết để lớp electron ngoài cùng bền vững ($8$ electron, riêng $\\mathrm{H}$ và $\\mathrm{He}$ là $2$) giống khí hiếm.",
     "Atoms usually bond to reach a stable outer shell ($8$ electrons, or $2$ for $\\mathrm{H}$ and $\\mathrm{He}$), like a noble gas."⟩,
    ⟨"Liên kết ion: bản chất là lực hút tĩnh điện giữa hai ion trái dấu, thường gặp giữa kim loại (cho electron) và phi kim (nhận electron); ví dụ $\\mathrm{NaCl}$ hay $\\mathrm{NH_4Cl}$.",
     "Ionic bond: electrostatic attraction between oppositely charged ions, commonly formed between a metal (gives electrons) and a non-metal (takes them); for example $\\mathrm{NaCl}$ or $\\mathrm{NH_4Cl}$."⟩,
    ⟨"Liên kết cộng hóa trị: các nguyên tử phi kim dùng chung cặp electron, như trong $\\mathrm{H_2O}$, $\\mathrm{O_2}$, $\\mathrm{N_2}$.",
     "Covalent bond: non-metal atoms share pairs of electrons, as in $\\mathrm{H_2O}$, $\\mathrm{O_2}$ and $\\mathrm{N_2}$."⟩,
    ⟨"Kim loại với phi kim thường tạo liên kết ion; phi kim với phi kim thường tạo liên kết cộng hóa trị.",
     "A metal with a non-metal usually forms an ionic bond; two non-metals usually form a covalent bond."⟩
  ]
  sections := [
    { heading := ⟨"Vì sao nguyên tử liên kết?", "Why do atoms bond?"⟩
      paras := [
        ⟨"Lớp electron ngoài cùng đủ $8$ electron (riêng hiđro và heli là $2$) thì nguyên tử rất bền, giống khí hiếm. Đây gọi là **quy tắc bát tử** — một xu hướng phổ biến chứ không phải định luật tuyệt đối không có ngoại lệ.",
         "An atom is especially stable when its outer shell holds $8$ electrons ($2$ for hydrogen and helium), like a noble gas. This is the **octet rule** — a widespread tendency rather than a strict law without exceptions."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Liên kết ion: cho và nhận", "Ionic bond: giving and taking"⟩
      paras := [
        ⟨"Trong **muối ăn** (natri clorua, $\\mathrm{NaCl}$), natri ($\\mathrm{Na}$) có $1$ electron lớp ngoài cùng còn clo ($\\mathrm{Cl}$) có $7$. $\\mathrm{Na}$ nhường $1$ electron cho $\\mathrm{Cl}$; hai nguyên tử trở thành hai ion trái dấu $\\mathrm{Na^+}$ và $\\mathrm{Cl^-}$ hút nhau bằng lực tĩnh điện.",
         "In **table salt** (sodium chloride, $\\mathrm{NaCl}$), sodium ($\\mathrm{Na}$) has $1$ outer electron and chlorine ($\\mathrm{Cl}$) has $7$. $\\mathrm{Na}$ hands one electron to $\\mathrm{Cl}$; the two become oppositely charged ions $\\mathrm{Na^+}$ and $\\mathrm{Cl^-}$ held together by electrostatic attraction."⟩,
        ⟨"Ở thể rắn, $\\mathrm{NaCl}$ không đứng thành từng phân tử riêng lẻ mà tạo thành tinh thể gồm vô số ion $\\mathrm{Na^+}$ và $\\mathrm{Cl^-}$ xen kẽ rất bền, nên phải đun tới khoảng {q:lk-nacl-nong-chay} mới nóng chảy.",
         "In the solid state, $\\mathrm{NaCl}$ does not form separate molecules. It builds a tightly packed crystal of countless alternating $\\mathrm{Na^+}$ and $\\mathrm{Cl^-}$ ions, which is why it melts only at about {q:lk-nacl-nong-chay}."⟩
      ]
      bullets := [
        ⟨"$\\mathrm{Na}\\ (2, 8, 1) \\to \\mathrm{Na^+}\\ (2, 8) + e^-$.", "$\\mathrm{Na}\\ (2, 8, 1) \\to \\mathrm{Na^+}\\ (2, 8) + e^-$."⟩,
        ⟨"$\\mathrm{Cl}\\ (2, 8, 7) + e^- \\to \\mathrm{Cl^-}\\ (2, 8, 8)$.", "$\\mathrm{Cl}\\ (2, 8, 7) + e^- \\to \\mathrm{Cl^-}\\ (2, 8, 8)$."⟩
      ]
      table := none },
    { heading := ⟨"Liên kết cộng hóa trị: dùng chung", "Covalent bond: sharing"⟩
      paras := [
        ⟨"Trong **phân tử** nước $\\mathrm{H_2O}$ (nhóm nguyên tử liên kết bền với nhau), oxi ($\\mathrm{O}$, xếp $2, 6$) dùng chung $2$ cặp electron với $2$ nguyên tử hiđro. Nhờ vậy $\\mathrm{O}$ đạt đủ $8$ electron ngoài cùng và mỗi $\\mathrm{H}$ đạt đủ $2$.",
         "In a water **molecule** $\\mathrm{H_2O}$ (a tightly bonded group of atoms), oxygen ($\\mathrm{O}$, arranged $2, 6$) shares $2$ pairs of electrons with $2$ hydrogen atoms. That gives $\\mathrm{O}$ $8$ outer electrons and each $\\mathrm{H}$ $2$."⟩,
        ⟨"Phân tử nước có dạng gấp khúc với góc liên kết khoảng {q:lk-nuoc-goc}. Các phi kim còn có thể dùng chung nhiều cặp hơn: oxi có liên kết đôi ($\\mathrm{O=O}$, 2 cặp) và nitơ có liên kết ba ($\\mathrm{N\\equiv N}$, 3 cặp).",
         "The water molecule is bent, with a bond angle of about {q:lk-nuoc-goc}. Non-metals can share more than one pair: oxygen has a double bond ($\\mathrm{O=O}$, 2 pairs) and nitrogen has a triple bond ($\\mathrm{N\\equiv N}$, 3 pairs)."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"So sánh hai loại liên kết", "Comparing the two kinds of bonds"⟩
      paras := []
      bullets := []
      table := some {
        caption := ⟨"Liên kết ion và liên kết cộng hóa trị", "Ionic and covalent bonds"⟩
        header := [⟨"Tiêu chí", "Aspect"⟩, ⟨"Liên kết ion", "Ionic bond"⟩, ⟨"Liên kết cộng hóa trị", "Covalent bond"⟩]
        rows := [
          [⟨"Thường tạo bởi", "Usually formed between"⟩, ⟨"Kim loại và phi kim", "A metal and a non-metal"⟩, ⟨"Các phi kim", "Non-metals"⟩],
          [⟨"Cách ghép electron", "Electrons"⟩, ⟨"Cho và nhận, tạo thành ion", "Given and taken, forming ions"⟩, ⟨"Dùng chung thành cặp", "Shared as pairs"⟩],
          [⟨"Ví dụ", "Examples"⟩, .both "$\\mathrm{NaCl}$", .both "$\\mathrm{H_2O,\\ O_2,\\ N_2}$"]
        ]
      } }
  ]
  confusions := [
    ⟨"Ở thể rắn, $\\mathrm{NaCl}$ không phải từng phân tử riêng lẻ mà là tinh thể gồm vô số ion $\\mathrm{Na^+}$ và $\\mathrm{Cl^-}$. (Chỉ ở trạng thái hơi mới có thể gặp phân tử $\\mathrm{NaCl}$ riêng lẻ.)",
     "As a solid, $\\mathrm{NaCl}$ is not separate molecules; it is a crystal of countless $\\mathrm{Na^+}$ and $\\mathrm{Cl^-}$ ions. (Separate $\\mathrm{NaCl}$ molecules occur only in vapour.)"⟩,
    ⟨"Muối ăn rắn chứa ion nhưng không dẫn điện vì các ion bị khóa chặt trong mạng tinh thể. Khi nóng chảy hoặc tan trong nước, các ion di chuyển tự do nên dẫn điện. Kim loại dẫn điện theo cơ chế khác — xem [bài Kim loại dẫn điện và chất trơ](lesson:kim-loai-dan-dien-va-chat-tro).",
     "Solid table salt contains ions yet does not conduct, because the ions are locked in the crystal. Melted or dissolved in water, they move freely and conduct. Metals conduct differently — see [the Metals, Conduction and Inertness lesson](lesson:kim-loai-dan-dien-va-chat-tro)."⟩,
    ⟨"Ion không phải nguyên tử “hỏng”. Trái lại, $\\mathrm{Na^+}$ và $\\mathrm{Cl^-}$ rất bền vì lớp ngoài cùng của chúng đã đủ $8$ electron.",
     "An ion is not a “broken” atom. On the contrary, $\\mathrm{Na^+}$ and $\\mathrm{Cl^-}$ are very stable because their outer shells hold $8$ electrons."⟩
  ]
  selfCheck := [
    { q := ⟨"Liên kết trong $\\mathrm{NaCl}$ là loại nào, và electron dịch chuyển ra sao?",
            "What kind of bond holds $\\mathrm{NaCl}$ together, and where does the electron go?"⟩,
      a := ⟨"Liên kết ion: $\\mathrm{Na}$ nhường $1$ electron cho $\\mathrm{Cl}$ để tạo thành $\\mathrm{Na^+}$ và $\\mathrm{Cl^-}$ hút nhau.",
            "An ionic bond: $\\mathrm{Na}$ gives $1$ electron to $\\mathrm{Cl}$, forming $\\mathrm{Na^+}$ and $\\mathrm{Cl^-}$ ions that attract."⟩ },
    { q := ⟨"Vì sao liên kết $\\mathrm{O\\text{-}H}$ trong phân tử $\\mathrm{H_2O}$ là liên kết cộng hóa trị?",
            "Why are the $\\mathrm{O\\text{-}H}$ bonds in a water molecule covalent?"⟩,
      a := ⟨"Vì $\\mathrm{O}$ và $\\mathrm{H}$ đều là phi kim và chúng dùng chung các cặp electron.",
            "Because $\\mathrm{O}$ and $\\mathrm{H}$ are both non-metals and they share pairs of electrons."⟩ },
    { q := ⟨"Vì sao $\\mathrm{NaCl}$ rắn không dẫn điện, còn nước muối lại dẫn điện?",
            "Why does solid $\\mathrm{NaCl}$ not conduct electricity, while salt water does?"⟩,
      a := ⟨"Trong tinh thể $\\mathrm{NaCl}$ rắn các ion bị giữ cố định; khi tan trong nước các ion $\\mathrm{Na^+}$ và $\\mathrm{Cl^-}$ di chuyển tự do.",
            "In solid $\\mathrm{NaCl}$ the ions are locked in place; dissolved in water, $\\mathrm{Na^+}$ and $\\mathrm{Cl^-}$ move freely."⟩ }
  ]
  scene := {
    alt := ⟨"Hai mô hình: Na nhường electron cho Cl để tạo ion, hoặc O dùng chung electron với hai H.",
           "Two models: Na hands an electron to Cl to form ions, or O shares electrons with two H atoms."⟩
    altLong := ⟨"Chế độ liên kết ion: Na và Cl tiến lại gần nhau, Na đưa một electron cho Cl, rồi hai ion trái dấu hút nhau. Chế độ cộng hóa trị: O ở giữa, hai nguyên tử H tiến vào, và các cặp electron dùng chung hiện ra giữa chúng. Thanh trượt chạy tiến trình từ 0 đến 100 phần trăm.",
               "Ionic mode: Na and Cl move closer, Na gives one electron to Cl, and the two opposite ions attract. Covalent mode: O sits in the middle, two H atoms move in, and shared electron pairs appear between them. The slider runs the process from 0 to 100 percent."⟩
    caption := ⟨"Chọn liên kết ion ($\\mathrm{NaCl}$) hoặc cộng hóa trị ($\\mathrm{H_2O}$), rồi kéo thanh trượt để quan sát từng bước dịch chuyển hoặc dùng chung electron.",
               "Choose ionic ($\\mathrm{NaCl}$) or covalent ($\\mathrm{H_2O}$), then drag the slider to watch electrons transfer or become shared step by step."⟩
    data := []
    facts := ["lk-nuoc-goc"]
    labels := [
      { key := "mode-label", text := ⟨"Loại liên kết", "Type of bond"⟩ },
      { key := "mode-ion", text := ⟨"Liên kết ion: NaCl", "Ionic bond: NaCl"⟩ },
      { key := "mode-cov", text := ⟨"Cộng hóa trị: H₂O", "Covalent bond: H₂O"⟩ },
      { key := "progress-label", text := ⟨"Tiến trình", "Progress"⟩ },
      { key := "ro-phase", text := ⟨"Điều đang xảy ra", "What is happening"⟩ },
      { key := "lbl-attract", text := ⟨"lực hút tĩnh điện", "electrostatic attraction"⟩ },
      { key := "ion-p1", text := ⟨"Na (2, 8, 1) và Cl (2, 8, 7) lại gần nhau.", "Na (2, 8, 1) and Cl (2, 8, 7) move closer."⟩ },
      { key := "ion-p2", text := ⟨"Na nhường 1 electron cho Cl.", "Na hands one electron to Cl."⟩ },
      { key := "ion-p3", text := ⟨"Na⁺ (2, 8) và Cl⁻ (2, 8, 8) hút nhau bằng lực hút tĩnh điện: đó là liên kết ion.", "Na⁺ (2, 8) and Cl⁻ (2, 8, 8) attract each other: that is an ionic bond."⟩ },
      { key := "cov-p1", text := ⟨"Mỗi nguyên tử H cần thêm 1 electron, O (2, 6) cần thêm 2.", "Each H needs one more electron, O (2, 6) needs two."⟩ },
      { key := "cov-p2", text := ⟨"Các nguyên tử bắt đầu dùng chung electron.", "The atoms start sharing electrons."⟩ },
      { key := "cov-p3", text := ⟨"H₂O: 2 cặp electron dùng chung. O có 8 electron ngoài cùng, mỗi H có 2: đó là liên kết cộng hóa trị.", "H₂O: 2 shared pairs. O has 8 outer electrons, each H has 2: a covalent bond."⟩ }
    ]
  }
}

end Knowledge.Data.LienKetHoaHoc
