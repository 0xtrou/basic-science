import Knowledge.Basic
namespace Knowledge.Data.BangTuanHoan
open Knowledge

/-- Facts of lesson `bang-tuan-hoan`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "bth-xep-theo-z", concept := "bang-tuan-hoan",
    statement := ⟨"Bảng tuần hoàn xếp các nguyên tố theo điện tích hạt nhân (số hiệu nguyên tử Z) tăng dần.",
                  "The periodic table arranges the elements by increasing nuclear charge (atomic number Z)."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 10 }] },
  { id := "bth-so-nguyen-to", concept := "bang-tuan-hoan",
    statement := ⟨"Hiện nay đã biết 118 nguyên tố.",
                  "118 elements are known today."⟩,
    quantity := some ⟨118, 0, ""⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 10 }] },
  { id := "bth-mendeleev", concept := "bang-tuan-hoan",
    statement := ⟨"Năm 1869, Menđêlêép xếp các nguyên tố theo nguyên tử khối tăng dần, đôi khi ưu tiên tính chất hóa học, và chừa chỗ trống cho nguyên tố chưa được tìm ra.",
                  "In 1869 Mendeleev arranged the elements by increasing atomic mass, sometimes giving priority to chemical properties, and left gaps for elements not yet discovered."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 10 }] },
  { id := "bth-o-nguyen-to", concept := "bang-tuan-hoan",
    statement := ⟨"Mỗi ô nguyên tố cho biết số hiệu nguyên tử, kí hiệu hóa học, tên nguyên tố và nguyên tử khối.",
                  "Each cell shows the atomic number, the chemical symbol, the name and the atomic mass."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 10 }] },
  { id := "bth-chu-ki", concept := "bang-tuan-hoan",
    statement := ⟨"Chu kì là hàng ngang; số thứ tự chu kì bằng số lớp electron. Chu kì 1 có 2 nguyên tố, chu kì 2 và 3 mỗi chu kì có 8 nguyên tố.",
                  "A period is a row; the period number equals the number of electron shells. Period 1 has 2 elements, periods 2 and 3 have 8 each."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 10 }] },
  { id := "bth-nhom", concept := "bang-tuan-hoan",
    statement := ⟨"Nhóm là cột dọc; với nhóm A, số thứ tự nhóm bằng số electron lớp ngoài cùng (heli là ngoại lệ: 2 electron nhưng vẫn ở nhóm VIIIA).",
                  "A group is a column; for the A groups the group number equals the outer-shell electrons (helium is the exception: 2 electrons, yet group VIIIA)."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 10 }] },
  { id := "bth-cung-nhom", concept := "bang-tuan-hoan",
    statement := ⟨"Các nguyên tố cùng nhóm A thường có tính chất hóa học tương tự vì có cấu hình electron lớp ngoài cùng tương tự nhau.",
                  "Elements in the same A group generally behave alike because their outer-shell electron configurations are similar."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 10 }] },
  { id := "bth-xu-huong", concept := "bang-tuan-hoan",
    statement := ⟨"Từ đầu đến gần cuối một chu kì, đi từ trái sang phải, tính kim loại giảm dần và tính phi kim tăng dần. Khí hiếm ở cuối chu kì là ngoại lệ, không theo xu hướng này.",
                  "From the start to near the end of a period, moving left to right, metallic character falls and non-metallic character rises. The noble gas at the end of each period does not follow this trend."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 10 }] },
  { id := "bth-nhom-dac-biet", concept := "bang-tuan-hoan",
    statement := ⟨"Nhóm IA (trừ hiđro) là kim loại kiềm (Li, Na, K...); nhóm VIIA là halogen (F, Cl, Br, I); nhóm VIIIA là khí hiếm (He, Ne, Ar...).",
                  "Group IA (except hydrogen) holds the alkali metals (Li, Na, K...); group VIIA the halogens (F, Cl, Br, I); group VIIIA the noble gases (He, Ne, Ar...)."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 10 }] },
  { id := "bth-vi-du-mg", concept := "bang-tuan-hoan",
    statement := ⟨"Magie có Z = 12, electron xếp 2, 8, 2: có 3 lớp nên ở chu kì 3, có 2 electron ngoài cùng nên ở nhóm IIA.",
                  "Magnesium has Z = 12, electrons 2, 8, 2: three shells so period 3, two outer electrons so group IIA."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 10 }] }
]

/-- Lesson `bang-tuan-hoan` (Bài 2, môn Hóa học, giai đoạn 1). -/
def lesson : Option Lesson := some {
  slug := "bang-tuan-hoan"
  description := ⟨"Bảng tuần hoàn xếp các nguyên tố thành hàng và cột. Vị trí của một nguyên tố giúp ta đoán được tính chất của nó.",
                  "The periodic table puts elements in rows and columns. An element's position helps you predict how it behaves."⟩
  lead := ⟨"Bảng tuần hoàn giống một bản đồ có trật tự của vật chất: chỉ cần biết địa chỉ hàng và cột của một nguyên tố, ta đã đoán được khá nhiều về tính chất của nó.",
           "The periodic table works like an organised map of matter: knowing an element's row and column lets you predict much of how it behaves."⟩
  concepts := ["bang-tuan-hoan"]
  core := [
    ⟨"Các nguyên tố được xếp theo số hiệu nguyên tử $Z$ (số proton trong hạt nhân) tăng dần.",
     "Elements are arranged by increasing atomic number $Z$ (the number of protons in the nucleus)."⟩,
    ⟨"Chu kì là hàng ngang: số thứ tự chu kì bằng số lớp electron $n$ của nguyên tử (mỗi lớp chứa tối đa $2n^2$ electron).",
     "A period is a row: the period number equals the atom's number of electron shells $n$ (each shell holds up to $2n^2$ electrons)."⟩,
    ⟨"Nhóm là cột dọc: với các nhóm A, trừ heli ($Z = 2$), số thứ tự nhóm bằng số electron lớp ngoài cùng.",
     "A group is a column: for the A groups, except helium ($Z = 2$), the group number equals the number of outer-shell electrons."⟩,
    ⟨"Các nguyên tố cùng nhóm A thường có tính chất hóa học tương tự nhau vì có số electron lớp ngoài cùng giống nhau.",
     "Elements in the same A group generally share chemical properties because they have the same outer-shell electron pattern."⟩
  ]
  sections := [
    { heading := ⟨"Đọc một ô nguyên tố", "Reading one element cell"⟩
      paras := [
        ⟨"Mỗi ô nguyên tố cho biết số hiệu nguyên tử $Z$, kí hiệu hóa học, tên nguyên tố và **nguyên tử khối** (khối lượng tương đối của nguyên tử). Hiện nay con người đã biết {q:bth-so-nguyen-to} nguyên tố.",
         "Each cell shows the atomic number $Z$, the chemical symbol, the name and the **atomic mass** (the relative mass of the atom). There are {q:bth-so-nguyen-to} known elements today."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Chu kì: hàng ngang", "Periods: the rows"⟩
      paras := [
        ⟨"Chu kì là một hàng ngang trong bảng. Số thứ tự chu kì bằng số lớp electron $n$: chu kì 1 có 1 lớp, chu kì 2 có 2 lớp, chu kì 3 có 3 lớp. Vì sức chứa tối đa mỗi lớp là $2n^2$ (với $n = 1$ cho $2$, $n = 2$ cho $8$, và ở chu kì 3 lớp ngoài cùng cũng dừng ở $8$ trước khi mở lớp 4), chu kì 1 có 2 nguyên tố còn chu kì 2 và 3 mỗi chu kì có 8 nguyên tố.",
         "A period is a row in the table. The period number equals the number of electron shells $n$: period 1 has 1 shell, period 2 has 2 shells, period 3 has 3 shells. Because each shell holds at most $2n^2$ electrons ($n = 1$ gives $2$, $n = 2$ gives $8$, and period 3 pauses at $8$ before shell 4 begins), period 1 has 2 elements while periods 2 and 3 have 8 each."⟩,
        ⟨"Từ đầu đến gần cuối một chu kì, đi từ trái sang phải, tính kim loại giảm dần và tính phi kim tăng dần. Khí hiếm ở cuối chu kì là ngoại lệ, không theo xu hướng này.",
         "From the start to near the end of a period, moving left to right, metallic character falls and non-metallic character rises. The noble gas at the end of each period does not follow this trend."⟩,
        ⟨"Ví dụ, **magie** ($\\mathrm{Mg}$) có $Z = 12$, electron xếp $2, 8, 2$. Nó có 3 lớp nên ở chu kì 3, và có 2 electron ngoài cùng nên ở nhóm IIA.",
         "For example, **magnesium** ($\\mathrm{Mg}$) has $Z = 12$, with electrons arranged $2, 8, 2$. It has 3 shells, so it is in period 3, and 2 outer electrons, so it is in group IIA."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Nhóm: cột dọc", "Groups: the columns"⟩
      paras := [
        ⟨"Nhóm là một cột dọc. Các nguyên tố cùng nhóm A có cấu hình electron lớp ngoài cùng tương tự nhau, nên tính chất hóa học rất giống nhau — chẳng hạn pin điện thoại dùng liti ($\\mathrm{Li}$), còn muối ăn chứa natri ($\\mathrm{Na}$), cả hai đều là kim loại kiềm nhóm IA hoạt động mạnh.",
         "A group is a column. Elements in the same A group share a similar outer-shell electron pattern, so they behave similarly — for instance, phone batteries rely on lithium ($\\mathrm{Li}$) while table salt contains sodium ($\\mathrm{Na}$), both reactive group IA alkali metals."⟩,
        ⟨"Có ba họ nguyên tố dễ nhớ nhất: nhóm IA (trừ hiđro) là kim loại kiềm, nhóm VIIA là halogen, nhóm VIIIA là khí hiếm. Hiđro đứng đầu nhóm IA nhưng là chất khí phi kim.",
         "Three families are easy to remember: group IA (except hydrogen) holds the alkali metals, group VIIA the halogens and group VIIIA the noble gases. Hydrogen sits at the top of group IA but is a non-metal gas."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Một số nhóm quen thuộc", "Some familiar groups"⟩
        header := [⟨"Nhóm", "Group"⟩, ⟨"Tên gọi", "Name"⟩, ⟨"Ví dụ", "Examples"⟩, ⟨"Electron lớp ngoài cùng", "Outer-shell electrons"⟩]
        rows := [
          [.both "IA", ⟨"Kim loại kiềm (trừ hiđro)", "Alkali metals (except hydrogen)"⟩, .both "$\\mathrm{Li, Na, K}$", .both "$1$"],
          [.both "IIA", ⟨"Kim loại kiềm thổ", "Alkaline earth metals"⟩, .both "$\\mathrm{Be, Mg}$", .both "$2$"],
          [.both "VIIA", ⟨"Halogen", "Halogens"⟩, .both "$\\mathrm{F, Cl, Br, I}$", .both "$7$"],
          [.both "VIIIA", ⟨"Khí hiếm", "Noble gases"⟩, .both "$\\mathrm{He, Ne, Ar}$", ⟨"$8$ (riêng $\\mathrm{He}$: $2$)", "$8$ ($\\mathrm{He}$: $2$)"⟩]
        ]
      } },
    { heading := ⟨"Một chút lịch sử", "A little history"⟩
      paras := [
        ⟨"Năm 1869, Menđêlêép xếp các nguyên tố theo nguyên tử khối tăng dần, nhưng đôi khi ưu tiên tính chất hóa học (ví dụ xếp $\\mathrm{Te}$ trước $\\mathrm{I}$ dù $\\mathrm{Te}$ nặng hơn). Ông còn táo bạo chừa chỗ trống và dự đoán chính xác tính chất của những nguyên tố chưa được phát hiện. Bảng hiện đại xếp theo số hiệu nguyên tử $Z$.",
         "In 1869 Mendeleev arranged the elements by increasing atomic mass, sometimes giving priority to chemical properties (placing $\\mathrm{Te}$ before $\\mathrm{I}$ even though $\\mathrm{Te}$ is heavier). He boldly left gaps and accurately predicted elements not yet discovered. Today's table orders them by atomic number $Z$."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"Chu kì là hàng ngang, nhóm là cột dọc. Mẹo nhớ: chu kì là số lớp electron; với nhóm A (trừ heli), nhóm là số electron ở lớp ngoài cùng.",
     "A period is a row and a group is a column. Memory aid: period equals the number of shells; for A groups (except helium), group equals the number of outer electrons."⟩,
    ⟨"Hiđro ở nhóm IA nhưng là chất khí, không phải kim loại kiềm. Đây là ngoại lệ của nhóm IA.",
     "Hydrogen sits in group IA but is a gas, not an alkali metal. It is the exception in that group."⟩,
    ⟨"Khí hiếm được gọi là “trơ” vì khó phản ứng hóa học, không phải vì chúng không dẫn điện. Xem thêm [bài Kim loại dẫn điện và chất trơ](lesson:kim-loai-dan-dien-va-chat-tro).",
     "Noble gases are called “inert” because they hardly react chemically, not because they fail to conduct electricity. See [the Metals, Conduction and Inertness lesson](lesson:kim-loai-dan-dien-va-chat-tro)."⟩
  ]
  selfCheck := [
    { q := ⟨"Magie ($\\mathrm{Mg}$, $Z = 12$) ở chu kì nào và nhóm nào?",
            "Magnesium ($\\mathrm{Mg}$, $Z = 12$): which period and which group is it in?"⟩,
      a := ⟨"Chu kì $3$ (có 3 lớp electron: $2, 8, 2$) và nhóm IIA (có $2$ electron lớp ngoài cùng).",
            "Period $3$ (3 electron shells: $2, 8, 2$) and group IIA ($2$ outer electrons)."⟩ },
    { q := ⟨"Vì sao $\\mathrm{Li}$ và $\\mathrm{Na}$ cùng nhóm IA có tính chất hóa học tương tự nhau?",
            "Why do $\\mathrm{Li}$ and $\\mathrm{Na}$, both in group IA, have similar chemical properties?"⟩,
      a := ⟨"Vì cả hai đều có $1$ electron ở lớp ngoài cùng nên đều rất dễ nhường 1 electron.",
            "Because both have $1$ electron in the outer shell and readily give it away."⟩ },
    { q := ⟨"Vì sao $\\mathrm{Ne}$ và $\\mathrm{Ar}$ được gọi là khí hiếm và rất khó phản ứng?",
            "Why are $\\mathrm{Ne}$ and $\\mathrm{Ar}$ called noble gases and why do they hardly react?"⟩,
      a := ⟨"Vì lớp ngoài cùng của chúng đã đầy $8$ electron, nên không cần nhận hay nhường electron.",
            "Because their outer shell is already full with $8$ electrons, so they have no need to gain or lose electrons."⟩ }
  ]
  scene := {
    alt := ⟨"Bảng tuần hoàn 18 nguyên tố đầu: bấm nút để làm nổi bật một chu kì hoặc một nhóm.",
           "Periodic table of the first 18 elements: press a button to highlight one period or one group."⟩
    altLong := ⟨"Bảng gồm các ô nguyên tố xếp thành hàng và cột giống bảng tuần hoàn thật, có chỗ trống ở giữa. Các nút đẩy một chu kì hoặc một nhóm ra phía trước, các ô còn lại mờ đi. Dòng chữ bên dưới giải thích chu kì hoặc nhóm đang được chọn.",
               "The cells are arranged in rows and columns like a real periodic table, with gaps in the middle. The buttons bring one period or one group forward and fade the other cells. The text below explains the selected period or group."⟩
    caption := ⟨"Kéo để xoay nhẹ. Bấm các nút để đẩy một hàng (chu kì) hoặc một cột (nhóm) ra phía trước và đọc nhận xét bên dưới.",
               "Drag to rotate slightly. Press the buttons to bring one row (period) or one column (group) forward and read the note below."⟩
    data := ["elements"]
    labels := [
      { key := "hl-label", text := ⟨"Làm nổi bật", "Highlight"⟩ },
      { key := "hl-none", text := ⟨"Không", "None"⟩ },
      { key := "hl-p2", text := ⟨"Chu kì 2", "Period 2"⟩ },
      { key := "hl-p3", text := ⟨"Chu kì 3", "Period 3"⟩ },
      { key := "hl-g1", text := ⟨"Nhóm IA", "Group IA"⟩ },
      { key := "hl-g2", text := ⟨"Nhóm IIA", "Group IIA"⟩ },
      { key := "hl-g7", text := ⟨"Nhóm VIIA", "Group VIIA"⟩ },
      { key := "hl-g8", text := ⟨"Nhóm VIIIA", "Group VIIIA"⟩ },
      { key := "ro-view", text := ⟨"Đang xem", "Viewing"⟩ },
      { key := "ro-note", text := ⟨"Nhận xét", "Note"⟩ },
      { key := "view-none", text := ⟨"18 nguyên tố đầu tiên", "The first 18 elements"⟩ },
      { key := "view-p", text := ⟨"Chu kì {n}: {list}", "Period {n}: {list}"⟩ },
      { key := "view-g", text := ⟨"Nhóm {g}: {list}", "Group {g}: {list}"⟩ },
      { key := "note-none", text := ⟨"Chọn một chu kì hoặc một nhóm để làm nổi bật.", "Pick a period or a group to highlight it."⟩ },
      { key := "note-p2", text := ⟨"Cùng chu kì: cùng 2 lớp electron. Đi từ trái sang phải, electron lớp ngoài cùng tăng từ 1 đến 8.", "Same period: same 2 shells. Left to right, outer electrons rise from 1 to 8."⟩ },
      { key := "note-p3", text := ⟨"Cùng chu kì: cùng 3 lớp electron. Đi từ trái sang phải, electron lớp ngoài cùng tăng từ 1 đến 8.", "Same period: same 3 shells. Left to right, outer electrons rise from 1 to 8."⟩ },
      { key := "note-g1", text := ⟨"Cùng nhóm: đều có 1 electron lớp ngoài cùng. Li, Na là kim loại kiềm; hiđro đứng đầu cột nhưng là chất khí, không phải kim loại kiềm.", "Same group: one outer electron each. Li and Na are alkali metals; hydrogen sits at the top but is a gas, not an alkali metal."⟩ },
      { key := "note-g2", text := ⟨"Đều có 2 electron lớp ngoài cùng.", "Each has 2 outer electrons."⟩ },
      { key := "note-g7", text := ⟨"Đều có 7 electron lớp ngoài cùng: các halogen, rất dễ nhận thêm 1 electron.", "Each has 7 outer electrons: the halogens, which readily gain one electron."⟩ },
      { key := "note-g8", text := ⟨"Lớp ngoài cùng đã đầy (He: 2, Ne và Ar: 8): các khí hiếm, rất khó phản ứng hóa học.", "The outer shell is full (He: 2, Ne and Ar: 8): the noble gases, which hardly react."⟩ }
    ]
  }
}

end Knowledge.Data.BangTuanHoan
