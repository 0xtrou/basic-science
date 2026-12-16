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
  lead := ⟨"Nguyên tử đứng một mình thường chưa 'ổn'. Chúng nối với nhau bằng cách cho, nhận hoặc dùng chung electron.",
           "A lone atom is often not yet 'settled'. Atoms join together by giving, taking or sharing electrons."⟩
  concepts := ["lien-ket-ion", "lien-ket-cong-hoa-tri"]
  core := [
    ⟨"Nguyên tử thường liên kết để lớp electron ngoài cùng đầy, giống khí hiếm.",
     "Atoms usually bond so that their outer shell fills up, like a noble gas."⟩,
    ⟨"Liên kết ion: thường gặp giữa kim loại (cho electron) và phi kim (nhận electron). Bản chất là lực hút tĩnh điện giữa hai ion trái dấu; ví dụ NH₄Cl có ion amoni NH₄⁺ không chứa kim loại.",
     "Ionic bond: often formed between a metal (gives electrons) and a non-metal (takes them). At heart it is electrostatic attraction between oppositely charged ions; for example NH₄Cl contains the ammonium ion NH₄⁺, which has no metal."⟩,
    ⟨"Liên kết cộng hóa trị: các nguyên tử phi kim dùng chung cặp electron.",
     "Covalent bond: non-metal atoms share pairs of electrons."⟩,
    ⟨"Kim loại với phi kim thường tạo liên kết ion; phi kim với phi kim thường tạo liên kết cộng hóa trị.",
     "A metal with a non-metal usually forms an ionic bond; two non-metals usually form a covalent bond."⟩
  ]
  sections := [
    { heading := ⟨"Vì sao nguyên tử liên kết?", "Why do atoms bond?"⟩
      paras := [
        ⟨"Lớp electron ngoài cùng đủ 8 electron (riêng hiđro và heli là 2) thì nguyên tử bền, giống khí hiếm. Đây gọi là **quy tắc bát tử**. Đó là một xu hướng chứ không phải luật tuyệt đối.",
         "An atom is stable when its outer shell holds 8 electrons (2 for hydrogen and helium), like a noble gas. This is the **octet rule**. It is a tendency, not a strict law."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Liên kết ion: cho và nhận", "Ionic bond: giving and taking"⟩
      paras := [
        ⟨"Trong **muối ăn** (natri clorua, NaCl), natri (Na) có 1 electron ở lớp ngoài cùng, còn clo (Cl) có 7. Na nhường 1 electron cho Cl. Khi đó hai nguyên tử trở thành hai ion trái dấu và hút nhau.",
         "In **table salt** (sodium chloride, NaCl), sodium (Na) has 1 outer electron and chlorine (Cl) has 7. Na gives one electron to Cl. The two atoms then become oppositely charged ions that attract each other."⟩,
        ⟨"Ở thể rắn, NaCl không tồn tại thành từng phân tử riêng lẻ. Nó là tinh thể gồm rất nhiều ion Na⁺ và Cl⁻ xếp xen kẽ, và nóng chảy ở khoảng {q:lk-nacl-nong-chay}.",
         "In the solid state NaCl does not exist as separate molecules. It is a crystal of countless Na⁺ and Cl⁻ ions packed side by side, and it melts at about {q:lk-nacl-nong-chay}."⟩
      ]
      bullets := [
        ⟨"Na (2, 8, 1) nhường 1 electron thành Na⁺ (2, 8).", "Na (2, 8, 1) gives 1 electron and becomes Na⁺ (2, 8)."⟩,
        ⟨"Cl (2, 8, 7) nhận 1 electron thành Cl⁻ (2, 8, 8).", "Cl (2, 8, 7) takes 1 electron and becomes Cl⁻ (2, 8, 8)."⟩
      ]
      table := none },
    { heading := ⟨"Liên kết cộng hóa trị: dùng chung", "Covalent bond: sharing"⟩
      paras := [
        ⟨"Trong **phân tử** nước H₂O (nhóm các nguyên tử liên kết với nhau), oxi (O, 2, 6) dùng chung 2 cặp electron với 2 nguyên tử hiđro. Nhờ vậy O có đủ 8 electron ngoài cùng, và mỗi H có đủ 2.",
         "In a water **molecule** H₂O (a group of atoms bonded together), oxygen (O, 2, 6) shares 2 pairs of electrons with 2 hydrogen atoms. So O gets 8 outer electrons, and each H gets 2."⟩,
        ⟨"Phân tử nước có dạng gấp khúc, góc liên kết khoảng {q:lk-nuoc-goc}. Phân tử O₂ có liên kết đôi, còn N₂ có liên kết ba.",
         "The water molecule is bent, with a bond angle of about {q:lk-nuoc-goc}. O₂ has a double bond and N₂ has a triple bond."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"So sánh hai loại", "Comparing the two kinds"⟩
      paras := []
      bullets := []
      table := some {
        caption := ⟨"Liên kết ion và liên kết cộng hóa trị", "Ionic and covalent bonds"⟩
        header := [⟨"Tiêu chí", "Aspect"⟩, ⟨"Liên kết ion", "Ionic bond"⟩, ⟨"Liên kết cộng hóa trị", "Covalent bond"⟩]
        rows := [
          [⟨"Tạo bởi", "Formed between"⟩, ⟨"Kim loại và phi kim", "A metal and a non-metal"⟩, ⟨"Các phi kim", "Non-metals"⟩],
          [⟨"Electron", "Electrons"⟩, ⟨"Cho và nhận, tạo thành ion", "Given and taken, forming ions"⟩, ⟨"Dùng chung thành cặp", "Shared as pairs"⟩],
          [⟨"Ví dụ", "Example"⟩, .both "NaCl", .both "H₂O, O₂, N₂"]
        ]
      } }
  ]
  confusions := [
    ⟨"Ở thể rắn, NaCl không phải là một phân tử riêng lẻ mà là một tinh thể gồm vô số ion Na⁺ và Cl⁻. (Trong hơi, NaCl có thể tồn tại dưới dạng phân tử riêng lẻ.)",
     "In the solid, NaCl is not a single molecule; it is a crystal made of countless Na⁺ and Cl⁻ ions. (In vapour, NaCl can exist as separate molecules.)"⟩,
    ⟨"Muối ăn rắn có ion nhưng không dẫn điện, vì các ion bị giữ cố định. Khi nóng chảy hoặc tan trong nước, các ion mới di chuyển tự do và dẫn điện. Kim loại dẫn điện theo cách khác, xem [Bài 4](lesson:kim-loai-dan-dien-va-chat-tro).",
     "Solid table salt contains ions but does not conduct, because its ions are held in place. Melted or dissolved in water, the ions move freely and conduct. Metals conduct in a different way; see [Lesson 4](lesson:kim-loai-dan-dien-va-chat-tro)."⟩,
    ⟨"Ion không phải nguyên tử 'hỏng'. Na⁺ và Cl⁻ bền vì lớp ngoài cùng của chúng đã đủ 8 electron.",
     "An ion is not a 'broken' atom. Na⁺ and Cl⁻ are stable because their outer shells already hold 8 electrons."⟩
  ]
  selfCheck := [
    { q := ⟨"Liên kết trong NaCl là loại nào, và electron đi đâu?",
            "What kind of bond is in NaCl, and where do the electrons go?"⟩,
      a := ⟨"Liên kết ion. Na nhường 1 electron cho Cl.",
            "An ionic bond. Na gives one electron to Cl."⟩ },
    { q := ⟨"Vì sao các liên kết O–H trong phân tử H₂O là liên kết cộng hóa trị?",
            "Why are the O–H bonds in a water molecule covalent?"⟩,
      a := ⟨"Vì O và H đều là phi kim, và chúng dùng chung các cặp electron.",
            "Because O and H are both non-metals, and they share pairs of electrons."⟩ },
    { q := ⟨"Vì sao NaCl rắn không dẫn điện, còn nước muối thì dẫn điện?",
            "Why does solid NaCl not conduct, while salt water does?"⟩,
      a := ⟨"Trong tinh thể NaCl rắn, các ion bị giữ cố định. Trong nước, các ion tự do di chuyển.",
            "In solid NaCl the ions are held in place. In water they move freely."⟩ }
  ]
  scene := {
    alt := ⟨"Hai mô hình: Na nhường electron cho Cl để tạo ion, hoặc O dùng chung electron với hai H.",
           "Two models: Na hands an electron to Cl to form ions, or O shares electrons with two H atoms."⟩
    altLong := ⟨"Chế độ liên kết ion: Na và Cl tiến lại gần nhau, Na đưa một electron cho Cl, rồi hai ion trái dấu hút nhau. Chế độ cộng hóa trị: O ở giữa, hai nguyên tử H tiến vào, và các cặp electron dùng chung hiện ra giữa chúng. Thanh trượt chạy tiến trình từ 0 đến 100 phần trăm.",
               "Ionic mode: Na and Cl move closer, Na gives one electron to Cl, and the two opposite ions attract. Covalent mode: O sits in the middle, two H atoms move in, and shared electron pairs appear between them. The slider runs the process from 0 to 100 percent."⟩
    caption := ⟨"Chọn loại liên kết, rồi kéo thanh trượt để xem từng bước.",
               "Choose a type of bond, then drag the slider to see each step."⟩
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
