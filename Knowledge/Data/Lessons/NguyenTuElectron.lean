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
    statement := ⟨"Electron xếp thành từng lớp. Với 18 nguyên tố đầu: lớp 1 chứa tối đa 2 electron, lớp 2 tối đa 8, lớp 3 tối đa 8.",
                  "Electrons sit in shells. For the first 18 elements: shell 1 holds at most 2, shell 2 at most 8, shell 3 at most 8."⟩,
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
  lead := ⟨"Mọi thứ quanh ta đều làm từ nguyên tử. Mỗi nguyên tử có một hạt nhân rất nhỏ ở giữa, và các electron chuyển động xung quanh.",
           "Everything around us is made of atoms. Each atom has a tiny nucleus in the middle with electrons moving around it."⟩
  concepts := ["nguyen-tu", "electron-lop", "ion"]
  core := [
    ⟨"Nguyên tử gồm hạt nhân (proton, và thường có nơtron) và các electron mang điện âm.",
     "An atom is a nucleus (protons, and usually neutrons) plus electrons, which carry negative charge."⟩,
    ⟨"Nguyên tử trung hòa về điện vì số proton bằng số electron.",
     "An atom is electrically neutral because it has as many protons as electrons."⟩,
    ⟨"Số proton Z quyết định nguyên tố: Z = 11 là natri, Z = 17 là clo.",
     "The number of protons, Z, decides the element: Z = 11 is sodium, Z = 17 is chlorine."⟩,
    ⟨"Với 18 nguyên tố đầu, electron xếp thành lớp 2, 8, 8; số electron ở lớp ngoài cùng quyết định tính chất hóa học.",
     "For the first 18 elements, electrons sit in shells of 2, 8 and 8; the number in the outer shell decides chemical behaviour."⟩
  ]
  sections := [
    { heading := ⟨"Ba loại hạt", "Three kinds of particles"⟩
      paras := [
        ⟨"Nguyên tử được làm từ ba loại hạt. **Proton** (hạt mang điện dương) và **nơtron** (hạt không mang điện, phần lớn nguyên tử có, riêng hiđro thường thì không) nằm trong hạt nhân ở giữa. **Electron** (hạt mang điện âm) nằm ở các lớp vỏ bên ngoài.",
         "An atom is made of three kinds of particle. **Protons** (positively charged) and **neutrons** (no charge; most atoms have some, but ordinary hydrogen has none) sit in the nucleus in the middle. **Electrons** (negatively charged) sit in shells outside it."⟩,
        ⟨"Một proton hoặc nơtron nặng gấp khoảng {q:nt-ti-so-khoi-luong} lần electron, nên gần như toàn bộ khối lượng nguyên tử nằm ở hạt nhân.",
         "A proton or neutron is about {q:nt-ti-so-khoi-luong} times heavier than an electron, so nearly all of an atom's mass is in its nucleus."⟩,
        ⟨"Đường kính nguyên tử cỡ {q:nt-duong-kinh}. Hạt nhân nhỏ hơn nguyên tử rất nhiều, nên phần lớn nguyên tử là khoảng trống.",
         "An atom is about {q:nt-duong-kinh} across. The nucleus is far smaller than the whole atom, so most of an atom is empty space."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Ba loại hạt", "Three kinds of particles"⟩
        header := [⟨"Hạt", "Particle"⟩, ⟨"Điện tích", "Charge"⟩, ⟨"Vị trí", "Location"⟩]
        rows := [
          [.both "Proton", .both "+1", ⟨"Hạt nhân", "Nucleus"⟩],
          [⟨"Nơtron", "Neutron"⟩, .both "0", ⟨"Hạt nhân", "Nucleus"⟩],
          [.both "Electron", .both "−1", ⟨"Lớp vỏ", "Shells"⟩]
        ]
      } },
    { heading := ⟨"Electron xếp thành lớp", "Electrons sit in shells"⟩
      paras := [
        ⟨"Electron không nằm lung tung. Chúng xếp thành từng **lớp**, tức là các nhóm electron có mức năng lượng gần nhau; hình vòng đồng tâm chỉ là cách vẽ minh họa. Với 18 nguyên tố đầu tiên: lớp 1 chứa tối đa 2 electron, lớp 2 tối đa 8, lớp 3 tối đa 8. Nguyên tử lớn hơn có nhiều lớp hơn; ở đây ta chỉ xét ba lớp đầu.",
         "Electrons do not wander at random. They sit in **shells**: groups of electrons with similar energies. Nested rings are only a way to draw them. For the first 18 elements, shell 1 holds at most 2 electrons, shell 2 at most 8 and shell 3 at most 8. Bigger atoms have more shells; here we look at the first three."⟩
      ]
      bullets := [
        ⟨"Natri (Na, Z = 11): 11 electron xếp 2, 8, 1.", "Sodium (Na, Z = 11): 11 electrons arranged 2, 8, 1."⟩,
        ⟨"Clo (Cl, Z = 17): 17 electron xếp 2, 8, 7.", "Chlorine (Cl, Z = 17): 17 electrons arranged 2, 8, 7."⟩,
        ⟨"Agon (Ar, Z = 18): 18 electron xếp 2, 8, 8.", "Argon (Ar, Z = 18): 18 electrons arranged 2, 8, 8."⟩
      ]
      table := none },
    { heading := ⟨"Ion: khi nguyên tử mất hoặc nhận electron", "Ions: when an atom loses or gains electrons"⟩
      paras := [
        ⟨"Ion là nguyên tử (hoặc nhóm nguyên tử) đã mất hoặc nhận thêm electron, nên mang điện tích. **Số proton không đổi**, nên nó vẫn là nguyên tố cũ. Nguyên tử mất electron thành **ion dương**; nguyên tử nhận electron thành **ion âm**.",
         "An ion is an atom (or group of atoms) that has lost or gained electrons, so it carries a charge. The **number of protons does not change**, so it is still the same element. An atom that loses electrons becomes a **positive ion**; one that gains electrons becomes a **negative ion**."⟩
      ]
      bullets := [
        ⟨"Natri mất 1 electron: Na → Na⁺ (ion dương, còn 10 electron).",
         "Sodium loses 1 electron: Na → Na⁺ (positive ion, 10 electrons left)."⟩,
        ⟨"Clo nhận 1 electron: Cl → Cl⁻ (ion âm, có 18 electron, xếp 2, 8, 8 giống agon).",
         "Chlorine gains 1 electron: Cl → Cl⁻ (negative ion, 18 electrons, arranged 2, 8, 8 like argon)."⟩
      ]
      table := none }
  ]
  confusions := [
    ⟨"Electron không chạy theo vòng tròn như hành tinh quanh Mặt Trời. Các vòng trong hình chỉ là mô hình đơn giản; các môn học sau sẽ mô tả electron bằng đám mây xác suất.",
     "Electrons do not circle the nucleus like planets around the Sun. The rings are a simple model; later courses describe electrons as a probability cloud."⟩,
    ⟨"Hạt nhân trong hình được vẽ to hơn thật rất nhiều so với cả nguyên tử, để dễ nhìn.",
     "The nucleus in the picture is drawn much larger than it really is compared with the whole atom, so it is easier to see."⟩,
    ⟨"Đổi số electron chỉ tạo ra ion của cùng một nguyên tố. Muốn ra nguyên tố khác phải đổi số proton.",
     "Changing only the electron count gives an ion of the same element. To get a different element you must change the number of protons."⟩
  ]
  selfCheck := [
    { q := ⟨"Natri có Z = 11. Nó có bao nhiêu electron và xếp thế nào?",
            "Sodium has Z = 11. How many electrons does it have, and how are they arranged?"⟩,
      a := ⟨"11 electron, xếp 2, 8, 1.", "11 electrons, arranged 2, 8, 1."⟩ },
    { q := ⟨"Vì sao nguyên tử trung hòa về điện?", "Why is an atom electrically neutral?"⟩,
      a := ⟨"Vì số proton (điện dương) bằng số electron (điện âm), nên các điện tích triệt tiêu nhau.",
            "Because the number of protons (positive) equals the number of electrons (negative), so the charges cancel."⟩ },
    { q := ⟨"Clo (Z = 17) nhận thêm 1 electron. Nó thành ion gì và có bao nhiêu electron?",
            "Chlorine (Z = 17) gains one electron. Which ion is it, and how many electrons does it have?"⟩,
      a := ⟨"Ion âm Cl⁻, có 18 electron, xếp 2, 8, 8 giống agon.",
            "The negative ion Cl⁻, with 18 electrons arranged 2, 8, 8 like argon."⟩ }
  ]
  scene := {
    alt := ⟨"Mô hình nguyên tử: hạt nhân ở giữa, các electron chạy trên ba lớp vòng quanh.",
           "Atom model: a nucleus in the middle with electrons moving on three shells around it."⟩
    altLong := ⟨"Hạt nhân ở giữa gồm proton màu đỏ và nơtron màu xám. Ba vòng mờ là ba lớp electron, electron màu xanh chạy trên các vòng. Thanh trượt đổi số proton Z; ba nút chọn trung hòa, mất hoặc nhận 1 electron.",
               "The nucleus in the middle has red protons and grey neutrons. Three faint rings are the electron shells, with blue electrons moving on them. The slider changes the proton count Z; three buttons choose neutral, losing or gaining one electron."⟩
    caption := ⟨"Kéo để xoay. Hạt nhân được vẽ to hơn thật rất nhiều để dễ nhìn. Thử đổi Z từ 1 đến 18 và xem các lớp electron đầy dần: 2, rồi 8, rồi 8.",
               "Drag to rotate. The nucleus is drawn much larger than it really is, so it is easier to see. Try Z from 1 to 18 and watch the electron shells fill: 2, then 8, then 8."⟩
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
