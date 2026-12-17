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
  description := ⟨"Điện tích hiệu dụng và tính tuần hoàn. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Effective charge and periodicity. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Nếu điện tích hiệu dụng tăng gấp đôi ở cùng lớp, thang bán kính thay đổi thế nào?", "If effective charge doubles within a shell, how does the radius scale change?"⟩
  concepts := ["bang-tuan-hoan"]
  core := [
    ⟨"Trong gần đúng trường trung bình, các electron khác che chắn một phần điện tích hạt nhân. Hệ số che chắn phụ thuộc độ xuyên thấu của obitan.", "In a mean-field picture other electrons screen part of the nuclear charge. Screening depends on orbital penetration."⟩,
    ⟨"$Z_{\\rm eff}=Z-S$", "$Z_{\\rm eff}=Z-S$"⟩,
    ⟨"$r_{\\rm char}\\sim a_0\\frac{n^2}{Z_{\\rm eff}}$", "$r_{\\rm char}\\sim a_0\\frac{n^2}{Z_{\\rm eff}}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Cấu hình electron", "**Prerequisites** · Electron configurations"⟩, ⟨"Trong nguyên tử nhiều electron, lực hút lên electron ngoài thay đổi theo phân bố điện tích bên trong.", "In many-electron atoms the attraction on an outer electron depends on the inner charge distribution."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$S$ là hệ số che chắn. $a_0$ là bán kính Bohr.", "$S$ denotes screening constant. $a_0$ denotes Bohr radius."⟩,
      ⟨"$\\frac{r_2}{r_1}\\sim\\frac{Z_{\\rm eff,1}}{Z_{\\rm eff,2}}\\quad(n=\\mathrm{const})$", "$\\frac{r_2}{r_1}\\sim\\frac{Z_{\\rm eff,1}}{Z_{\\rm eff,2}}\\quad(n=\\mathrm{const})$"⟩,
      ⟨"Đây là thang bán kính gần đúng kiểu hydro. Ở cùng lớp, obitan s có mật độ gần hạt nhân lớn hơn obitan p, nên thường chịu che chắn yếu hơn.", "This is a hydrogenic radius scale. Within a shell, s orbitals have greater density near the nucleus than p orbitals and tend to be less screened."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$Z=11,\\ S=8.8$", "$Z=11,\\ S=8.8$"⟩,
      ⟨"$Z_{\\rm eff}=11-8.8=2.2$", "$Z_{\\rm eff}=11-8.8=2.2$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Pin điện thoại dùng ion lithium di chuyển giữa hai điện cực. Che chắn giúp giải thích vì sao lithium dễ mất electron ngoài cùng, còn điện áp thực phụ thuộc vật liệu của cả hai điện cực.", "Lithium ions move between electrodes in your phone battery. Screening helps explain why lithium readily loses its outer electron. Actual voltage depends on both electrode materials."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Đề xuất quy tắc ước lượng hằng số che chắn từ cấu hình electron.", "Proposes rules for estimating screening constants from electron configurations."⟩] }]
  confusions := [⟨"Hệ số che chắn không phải lúc nào cũng bằng số electron lớp trong.", "Screening need not equal the count of inner electrons."⟩]
  selfCheck := [
    { q := ⟨"Nếu điện tích hiệu dụng tăng gấp đôi ở cùng lớp, thang bán kính thay đổi thế nào?", "If effective charge doubles within a shell, how does the radius scale change?"⟩, a := ⟨"$r'_{\\rm char}/r_{\\rm char}\\approx1/2$", "$r'_{\\rm char}/r_{\\rm char}\\approx1/2$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\partial_S(Z-S)=-1$", "$\\partial_S(Z-S)=-1$"⟩ }]
  scene := {
    alt := ⟨"Bảng tuần hoàn 18 nguyên tố đầu: bấm nút để làm nổi bật một chu kì hoặc một nhóm.",
           "Periodic table of the first 18 elements: press a button to highlight one period or one group."⟩
    altLong := ⟨"Bảng gồm các ô nguyên tố xếp thành hàng và cột giống bảng tuần hoàn thật, có chỗ trống ở giữa. Các nút đẩy một chu kì hoặc một nhóm ra phía trước, các ô còn lại mờ đi. Dòng chữ bên dưới giải thích chu kì hoặc nhóm đang được chọn.",
               "The cells are arranged in rows and columns like a real periodic table, with gaps in the middle. The buttons bring one period or one group forward and fade the other cells. The text below explains the selected period or group."⟩
    caption := ⟨"Kéo để xoay nhẹ. Bấm các nút để đẩy một hàng hoặc một cột ra phía trước và đọc nhận xét bên dưới.",
               "Drag to rotate slightly. Press the buttons to bring one row or one column forward and read the note below."⟩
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
