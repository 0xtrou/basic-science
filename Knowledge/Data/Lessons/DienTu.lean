import Knowledge.Basic
namespace Knowledge.Data.DienTu
open Knowledge

/-- Facts of lesson `dien-tu`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "tt-cuc", concept := "tu-truong",
    statement := ⟨"Nam châm có hai cực: Bắc (N) và Nam (S). Các cực cùng tên đẩy nhau, khác tên hút nhau.",
                  "A magnet has two poles, north (N) and south (S). Like poles repel, unlike poles attract."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "tt-duong-suc", concept := "tu-truong",
    statement := ⟨"Xung quanh nam châm có từ trường; bên ngoài nam châm, đường sức từ đi ra từ cực Bắc và đi vào cực Nam.",
                  "A magnet is surrounded by a magnetic field; outside the magnet the field lines leave the north pole and enter the south pole."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "tt-dong-dien", concept := "tu-truong",
    statement := ⟨"Dòng điện cũng tạo ra từ trường (Ơ-xtét phát hiện năm 1820).",
                  "An electric current also makes a magnetic field (Oersted found this in 1820)."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "tt-kim-loai", concept := "tu-truong",
    statement := ⟨"Nam châm chỉ hút một số kim loại như sắt, niken, coban; nó không hút vàng hay đồng, và chỉ hút nhôm rất yếu.",
                  "A magnet attracts only some metals such as iron, nickel and cobalt; it does not attract gold or copper, and pulls aluminium only very weakly."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "cu-hien-tuong", concept := "cam-ung-dien-tu",
    statement := ⟨"Khi số đường sức từ xuyên qua một cuộn dây dẫn kín thay đổi, trong cuộn dây xuất hiện dòng điện cảm ứng.",
                  "When the number of field lines through a closed coil changes, an induced current appears in it."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "cu-dung-yen", concept := "cam-ung-dien-tu",
    statement := ⟨"Nam châm đứng yên trong cuộn dây (số đường sức không đổi) thì không tạo ra dòng điện cảm ứng.",
                  "A magnet resting inside a coil (the number of field lines does not change) produces no induced current."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "cu-faraday", concept := "cam-ung-dien-tu",
    statement := ⟨"Cảm ứng điện từ được Fa-ra-đây phát hiện năm 1831.",
                  "Faraday discovered electromagnetic induction in 1831."⟩,
    sources := [{ subject := .ly, lop := 11 }] },
  { id := "cu-may-phat", concept := "cam-ung-dien-tu",
    statement := ⟨"Máy phát điện dựa trên cảm ứng điện từ: quay nam châm hoặc cuộn dây làm số đường sức từ qua cuộn dây biến thiên, nhờ đó tạo ra dòng điện.",
                  "Generators rely on induction: turning a magnet or a coil changes the field lines through the coil, which produces current."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "dtu-so-vong", concept := "cam-ung-dien-tu",
    statement := ⟨"Cuộn dây trong hình có 7 vòng.",
                  "The coil in the picture has 7 turns."⟩,
    quantity := some ⟨7, 0, ""⟩ }
]

/-- Lesson `dien-tu` (Bài 11, môn Vật lí, giai đoạn 2). -/
def lesson : Option Lesson := some {
  slug := "dien-tu"
  description := ⟨"Định luật Faraday và từ thông. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Faraday induction and flux. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Từ thông mỗi vòng tăng ba miliweber trong một phần mười giây qua 200 vòng. Tìm suất điện động trung bình.", "Flux per turn increases by three milliwebers in a tenth of a second across 200 turns. Find mean emf."⟩
  concepts := ["tu-truong", "cam-ung-dien-tu"]
  core := [
    ⟨"Chọn chiều pháp tuyến và chiều đi quanh vòng dây theo quy tắc bàn tay phải. Tích phân thành phần pháp tuyến của từ trường qua mặt căng trên vòng.", "Choose surface normal and loop orientation by the right-hand rule. Integrate the field's normal component over a surface spanning the loop."⟩,
    ⟨"$\\Phi_B=\\int_S\\mathbf B\\cdot d\\mathbf A$", "$\\Phi_B=\\int_S\\mathbf B\\cdot d\\mathbf A$"⟩,
    ⟨"$\\mathcal E=-N\\frac{d\\Phi_B}{dt}$", "$\\mathcal E=-N\\frac{d\\Phi_B}{dt}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Tích vô hướng và đạo hàm", "**Prerequisites** · Dot products and derivatives"⟩, ⟨"Nam châm đứng yên cạnh cuộn dây không duy trì dòng cảm ứng. Đại lượng cần theo dõi là từ thông theo thời gian.", "A stationary magnet beside a fixed coil does not sustain induction. Track flux over time."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$N$ là số vòng dây. $\\Phi_B$ là từ thông qua mỗi vòng.", "$N$ denotes number of turns. $\\Phi_B$ denotes magnetic flux per turn."⟩,
      ⟨"$\\Phi_B=BA\\cos\\theta\\quad(\\mathbf B=\\mathrm{const})$", "$\\Phi_B=BA\\cos\\theta\\quad(\\mathbf B=\\mathrm{const})$"⟩,
      ⟨"Các vòng được giả sử móc vòng cùng từ thông. Dấu âm biểu thị định luật Lenz. Ngay cả trong từ trường không đổi, quay vòng dây có thể làm thay đổi từ thông.", "Each turn is assumed to link the same flux. The minus sign expresses Lenz’s law. Even in a steady field, turning the loop can change flux."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$N=50,\\ \\Delta\\Phi_B=2\\,\\mathrm{mWb},\\ \\Delta t=0.1\\,\\mathrm s$", "$N=50,\\ \\Delta\\Phi_B=2\\,\\mathrm{mWb},\\ \\Delta t=0.1\\,\\mathrm s$"⟩,
      ⟨"$\\overline{\\mathcal E}=-50\\frac{0.002}{0.1}\\,\\mathrm V=-1\\,\\mathrm V$", "$\\overline{\\mathcal E}=-50\\frac{0.002}{0.1}\\,\\mathrm V=-1\\,\\mathrm V$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Đế sạc không dây tạo từ thông biến thiên qua cuộn dây trong điện thoại. Đặt máy lệch tâm có thể làm ít từ thông móc vòng hơn và giảm công suất truyền.", "A wireless charger varies magnetic flux through a coil in your phone. Off-centre placement can reduce flux linkage and power transfer."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Các thí nghiệm của Faraday ghi nhận cảm ứng do điều kiện từ thay đổi.", "Faraday documents induction under changing magnetic conditions."⟩] }]
  confusions := [⟨"Đảo hướng pháp tuyến cũng đảo quy ước chiều dương của suất điện động.", "Reversing the normal also reverses the positive reference direction for emf."⟩]
  selfCheck := [
    { q := ⟨"Từ thông mỗi vòng tăng ba miliweber trong một phần mười giây qua 200 vòng. Tìm suất điện động trung bình.", "Flux per turn increases by three milliwebers in a tenth of a second across 200 turns. Find mean emf."⟩, a := ⟨"$\\overline{\\mathcal E}=-200\\frac{0.003}{0.1}\\,\\mathrm V=-6\\,\\mathrm V$", "$\\overline{\\mathcal E}=-200\\frac{0.003}{0.1}\\,\\mathrm V=-6\\,\\mathrm V$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\mathcal E=-N(0)=0$", "$\\mathcal E=-N(0)=0$"⟩ }]
  scene := {
    alt := ⟨"Nam châm đưa qua lại trong cuộn dây nối với bóng đèn; đèn sáng khi nam châm đang chuyển động.",
           "A magnet moves in and out of a coil wired to a lamp; the lamp glows while the magnet is moving."⟩
    altLong := ⟨"Một thanh nam châm có nửa trái đỏ (cực Bắc N) và nửa phải xanh (cực Nam S) đi qua một cuộn dây tròn. Cuộn dây nối bằng hai dây dẫn tới một bóng đèn phía dưới. Nút chọn đưa nam châm qua lại hoặc để nó đứng yên; thanh trượt đổi tốc độ. Khi nam châm chuyển động, đèn sáng và dòng chữ giải thích hiện ra.",
               "A bar magnet with a red north half and a blue south half passes through a round coil. Two wires connect the coil to a lamp below. A button swings the magnet or keeps it still; a slider sets the speed. While the magnet moves, the lamp glows and a note explains why."⟩
    caption := ⟨"Đưa nam châm qua lại hoặc để nó đứng yên, rồi quan sát đèn và đồ thị. Độ lớn suất điện động cảm ứng tính theo sự biến thiên của từ thông qua cuộn dây, ở đơn vị tương đối; đường sức từ chỉ là cách vẽ để hình dung.",
               "Swing the magnet or keep it still, then watch the lamp and the graph. The size of the induced EMF is computed from the change of the magnetic flux through the coil, in relative units; the field lines are only a drawing to help picture the field."⟩
    facts := ["dtu-so-vong"]
    labels := [
      { key := "move-label", text := ⟨"Chuyển động của nam châm", "Magnet motion"⟩ },
      { key := "move-swing", text := ⟨"Đưa qua lại", "Swing back and forth"⟩ },
      { key := "move-still", text := ⟨"Đứng yên trong cuộn dây", "Rest inside the coil"⟩ },
      { key := "speed-label", text := ⟨"Tốc độ", "Speed"⟩ },
      { key := "ro-induced", text := ⟨"Suất điện động cảm ứng (tương đối)", "Induced EMF (relative units)"⟩ },
      { key := "ro-flux", text := ⟨"Từ thông qua cuộn dây (tương đối)", "Flux through the coil (relative)"⟩ },
      { key := "ro-dir", text := ⟨"Chiều dòng điện", "Current direction"⟩ },
      { key := "dir-pos", text := ⟨"chiều thuận", "forward"⟩ },
      { key := "dir-neg", text := ⟨"chiều ngược", "reverse"⟩ },
      { key := "dir-none", text := ⟨"không có dòng điện", "no current"⟩ },
      { key := "lbl-plot", text := ⟨"Suất điện động theo thời gian", "EMF over time"⟩ },
      { key := "ro-explain", text := ⟨"Nhận xét", "Note"⟩ },
      { key := "fmt-emf", text := ⟨"{v}", "{v}"⟩ },
      { key := "explain-on", text := ⟨"Nam châm đang chuyển động: số đường sức qua cuộn dây thay đổi nên có dòng điện cảm ứng, đèn sáng.",
                                    "The magnet is moving: the field lines through the coil change, so a current is induced and the lamp glows."⟩ },
      { key := "explain-off", text := ⟨"Số đường sức qua cuộn dây không đổi nên không có dòng điện cảm ứng, đèn tắt.",
                                     "The field lines through the coil do not change, so no induced current is produced and the lamp stays dark."⟩ }
    ]
  }
}

end Knowledge.Data.DienTu
