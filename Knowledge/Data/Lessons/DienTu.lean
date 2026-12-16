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
  description := ⟨"Nam châm, dòng điện và cảm ứng điện từ. Đưa nam châm qua lại trong cuộn dây để xem vì sao từ có thể tạo ra điện.",
                  "Magnets, currents and electromagnetic induction. Move a magnet through a coil to see how magnetism can make electricity."⟩
  lead := ⟨"Nam châm hút sắt, dòng điện làm kim la bàn lệch, và nam châm chuyển động có thể sinh ra điện. Cả ba đều là một câu chuyện: điện và từ gắn liền với nhau.",
           "A magnet pulls on iron, a current swings a compass needle, and a moving magnet can make electricity. All three are one story: electricity and magnetism are linked."⟩
  concepts := ["tu-truong", "cam-ung-dien-tu"]
  core := [
    ⟨"Nam châm có hai cực, Bắc (N) và Nam (S): cực cùng tên đẩy nhau, khác tên hút nhau.",
     "A magnet has two poles, north (N) and south (S): like poles repel and unlike poles attract."⟩,
    ⟨"Xung quanh nam châm có từ trường (vùng có lực từ tác dụng), vẽ bằng các đường sức từ.",
     "A magnet is surrounded by a magnetic field (a region where magnetic force acts), drawn as field lines."⟩,
    ⟨"Dòng điện cũng tạo ra từ trường.",
     "An electric current also makes a magnetic field."⟩,
    ⟨"Khi số đường sức từ xuyên qua tiết diện của một cuộn dây dẫn kín thay đổi, trong cuộn dây xuất hiện dòng điện cảm ứng.",
     "When the number of field lines through a closed coil changes, an induced current flows in it."⟩
  ]
  sections := [
    { heading := ⟨"Nam châm và từ trường", "Magnets and magnetic fields"⟩
      paras := [
        ⟨"Nam châm có hai cực là **cực Bắc (N)** và **cực Nam (S)**. Cùng tên thì đẩy nhau, khác tên thì hút nhau. Nam châm hút được một số kim loại như **sắt, niken, coban**, nhưng không hút **vàng hay đồng**; nhôm chỉ bị hút rất yếu, thường không nhận thấy.",
         "A magnet has two poles, **north (N)** and **south (S)**. Like poles push apart and unlike poles pull together. A magnet attracts some metals, such as **iron, nickel and cobalt**, but not **gold or copper**; aluminium is pulled only very weakly, usually not noticeable."⟩,
        ⟨"Vùng xung quanh nam châm có **từ trường**, tức là vùng có lực từ tác dụng. Ta vẽ từ trường bằng **đường sức từ**: bên ngoài nam châm, đường sức đi ra từ cực Bắc và đi vào cực Nam.",
         "The space around a magnet holds a **magnetic field**, a region where magnetic force acts. We draw it as **field lines**: outside the magnet, the lines leave the north pole and enter the south pole."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Dòng điện cũng có từ trường", "A current also makes a magnetic field"⟩
      paras := [
        ⟨"Năm 1820, Ơ-xtét phát hiện **dòng điện cũng tạo ra từ trường**. Điều này cho thấy điện và từ có liên quan chặt chẽ với nhau.",
         "In 1820, Oersted found that an **electric current also makes a magnetic field**. This shows that electricity and magnetism are closely linked."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Cảm ứng điện từ: từ nam châm ra điện", "Electromagnetic induction: from magnets to electricity"⟩
      paras := [
        ⟨"**Cảm ứng điện từ** là hiện tượng: khi số đường sức từ xuyên qua một cuộn dây dẫn kín thay đổi, trong cuộn dây xuất hiện **dòng điện cảm ứng**. Fa-ra-đây phát hiện hiện tượng này năm 1831.",
         "**Electromagnetic induction** is the effect where, when the number of field lines passing through a closed coil changes, an **induced current** appears in it. Faraday discovered it in 1831."⟩,
        ⟨"Điều quan trọng là **sự thay đổi**. Nam châm đứng yên trong cuộn dây thì số đường sức không đổi, nên không có dòng điện cảm ứng. Đưa nam châm qua lại thì số đường sức thay đổi, và đèn nối với cuộn dây sáng lên.",
         "What matters is **change**. A magnet resting inside the coil leaves the number of field lines unchanged, so no induced current flows. Moving the magnet in and out changes that number, and the lamp connected to the coil lights up."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Máy phát điện", "Generators"⟩
      paras := [
        ⟨"**Máy phát điện** dựa trên cảm ứng điện từ: quay nam châm hoặc cuộn dây làm số đường sức từ qua cuộn dây biến thiên, nhờ đó tạo ra dòng điện. Muốn xem năng lượng đổi dạng trong quá trình này như thế nào, đọc [Bài 6](lesson:nang-luong); còn dòng điện mà máy tạo ra được tính như trong [Bài 7](lesson:dong-dien-va-dien-tro).",
         "A **generator** works by electromagnetic induction: turning a magnet or a coil changes the field lines through the coil, which produces current. To see how energy changes form in this process, read [Lesson 6](lesson:nang-luong); to see how the current it makes is measured, read [Lesson 7](lesson:dong-dien-va-dien-tro)."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"Nam châm đứng yên trong cuộn dây không sinh dòng điện. Chuyển động tự nó chưa đủ: phải làm số đường sức từ qua cuộn dây thay đổi thì mới có dòng điện cảm ứng.",
     "A magnet at rest inside a coil produces no current. Motion alone is not enough: the field lines through the coil must change for an induced current to appear."⟩,
    ⟨"Nam châm không hút mọi kim loại. Nó không hút vàng hay đồng, nhôm chỉ bị hút rất yếu; nam châm hút mạnh các kim loại như sắt, niken, coban.",
     "A magnet does not attract every metal. It does not attract gold or copper, and aluminium is pulled only very weakly; it strongly attracts metals such as iron, nickel and cobalt."⟩,
    ⟨"Đường sức từ chỉ là cách vẽ để hình dung từ trường, không phải sợi dây thật nối giữa hai cực.",
     "Field lines are a drawing that helps us picture a magnetic field; they are not real strings joining the two poles."⟩
  ]
  selfCheck := [
    { q := ⟨"Vì sao đèn nối với cuộn dây tắt khi nam châm nằm yên trong cuộn?",
            "Why is the lamp connected to the coil dark when the magnet rests inside the coil?"⟩,
      a := ⟨"Vì số đường sức từ qua cuộn dây không đổi, nên không có dòng điện cảm ứng.",
            "Because the number of field lines through the coil does not change, so no induced current flows."⟩ },
    { q := ⟨"Hai cực Bắc của hai nam châm đặt gần nhau thì sao?", "What happens when the north poles of two magnets are placed close together?"⟩,
      a := ⟨"Chúng đẩy nhau, vì cùng tên thì đẩy nhau.", "They push apart, because like poles repel."⟩ },
    { q := ⟨"Nam châm có hút được chiếc nhẫn vàng không?", "Can a magnet pull a gold ring?"⟩,
      a := ⟨"Không, nam châm không hút vàng.", "No, a magnet does not attract gold."⟩ }
  ]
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
