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
  lead := ⟨"Nam châm hút dính cánh cửa tủ lạnh, dòng điện làm kim la bàn xoay lệch, còn nam châm đưa qua lại trong cuộn dây lại thắp sáng bóng đèn. Cả ba cùng kể một câu chuyện: điện và từ gắn bó chặt chẽ với nhau.",
           "A magnet sticks to a fridge door, an electric current swings a compass needle, and moving a magnet through a coil lights a bulb. All three are one story: electricity and magnetism are tightly linked."⟩
  concepts := ["tu-truong", "cam-ung-dien-tu"]
  core := [
    ⟨"Nam châm có hai cực Bắc ($\\mathrm{N}$) và Nam ($\\mathrm{S}$): cực cùng tên đẩy nhau, khác tên hút nhau; xung quanh nó có từ trường biểu diễn bằng đường sức từ.",
     "A magnet has north ($\\mathrm{N}$) and south ($\\mathrm{S}$) poles: like poles repel and unlike poles attract; it is surrounded by a magnetic field drawn as field lines."⟩,
    ⟨"Dòng điện cũng tạo ra từ trường (thí nghiệm Ơ-xtét, 1820) — điện sinh ra từ.",
     "An electric current also creates a magnetic field (Oersted's 1820 discovery) — electricity makes magnetism."⟩,
    ⟨"Khi từ thông $\\Phi$ xuyên qua cuộn dây kín gồm $N$ vòng thay đổi, trong cuộn xuất hiện suất điện động cảm ứng $\\mathcal{E} = -N\\frac{\\Delta\\Phi}{\\Delta t}$ và dòng điện cảm ứng.",
     "When the magnetic flux $\\Phi$ through a closed $N$-turn coil changes, an induced EMF $\\mathcal{E} = -N\\frac{\\Delta\\Phi}{\\Delta t}$ drives an induced current."⟩,
    ⟨"Điều quyết định là sự **biến thiên**: nam châm đứng yên trong cuộn dây ($\\Delta\\Phi = 0$) thì không tạo ra dòng điện.",
     "What matters is **change**: a magnet resting still inside the coil ($\\Delta\\Phi = 0$) produces no current."⟩
  ]
  sections := [
    { heading := ⟨"Nam châm và từ trường", "Magnets and magnetic fields"⟩
      paras := [
        ⟨"Mọi nam châm đều có hai cực: **cực Bắc ($\\mathrm{N}$)** và **cực Nam ($\\mathrm{S}$)**. Cực cùng tên đẩy nhau, khác tên hút nhau. Nam châm hút mạnh một số kim loại như **sắt, niken, coban**, nhưng không hút **vàng hay đồng** (nhôm chỉ bị hút rất yếu nên gần như không thấy).",
         "Every magnet has two poles, **north ($\\mathrm{N}$)** and **south ($\\mathrm{S}$)**. Like poles push apart and unlike poles pull together. A magnet pulls strongly on **iron, nickel and cobalt**, but not on **gold or copper** (aluminium is pulled so weakly you barely notice)."⟩,
        ⟨"Không gian quanh nam châm tồn tại **từ trường**, tức vùng có lực từ tác dụng. Ta hình dung từ trường bằng **đường sức từ**: bên ngoài nam châm, đường sức đi ra từ cực Bắc và đi vào cực Nam.",
         "The space around a magnet holds a **magnetic field**, a region where magnetic forces act. We picture it with **field lines**: outside the magnet, lines emerge from the north pole and enter the south pole."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Dòng điện cũng có từ trường", "A current also makes a magnetic field"⟩
      paras := [
        ⟨"Năm 1820, Ơ-xtét tình cờ thấy kim la bàn đặt gần dây có dòng điện bị xoay lệch: **dòng điện cũng tạo ra từ trường**. Đó là nguyên lý của nam châm điện dùng trong cần cẩu phế liệu, loa nghe nhạc và động cơ điện.",
         "In 1820, Oersted noticed a compass needle deflect beside a current-carrying wire: an **electric current also creates a magnetic field**. That is the principle behind electromagnets in scrapyard cranes, loudspeakers and electric motors."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Cảm ứng điện từ: từ nam châm ra điện", "Electromagnetic induction: from magnets to electricity"⟩
      paras := [
        ⟨"Năm 1831, Fa-ra-đây phát hiện chiều ngược lại: khi số đường sức từ (đo bằng **từ thông** $\\Phi = B S \\cos\\alpha$) xuyên qua một cuộn dây kín biến thiên, trong cuộn dây xuất hiện **suất điện động cảm ứng** và **dòng điện cảm ứng**:",
         "In 1831, Faraday discovered the reverse effect: when the number of field lines (measured by **magnetic flux** $\\Phi = B A \\cos\\theta$) through a closed coil changes, an **induced EMF** and **induced current** appear:"⟩,
        ⟨"$\\mathcal{E} = -N\\frac{\\Delta\\Phi}{\\Delta t}$",
         "$\\mathcal{E} = -N\\frac{\\Delta\\Phi}{\\Delta t}$"⟩,
        ⟨"Trong đó $N$ là số vòng dây và $\\frac{\\Delta\\Phi}{\\Delta t}$ là tốc độ biến thiên từ thông (dấu trừ cho biết dòng cảm ứng chống lại sự thay đổi gây ra nó). Nam châm đứng yên trong cuộn dây thì $\\Delta\\Phi = 0 \\Rightarrow \\mathcal{E} = 0$, đèn tắt. Đưa nam châm qua lại càng nhanh thì $\\left|\\frac{\\Delta\\Phi}{\\Delta t}\\right|$ càng lớn và đèn càng sáng.",
         "Here $N$ is the number of coil turns and $\\frac{\\Delta\\Phi}{\\Delta t}$ is how fast the flux changes (the minus sign reflects Lenz's law: the induced current opposes the change that creates it). A stationary magnet has $\\Delta\\Phi = 0 \\Rightarrow \\mathcal{E} = 0$, so the lamp stays dark; moving it faster increases $\\left|\\frac{\\Delta\\Phi}{\\Delta t}\\right|$ and brightens the lamp."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Máy phát điện và sạc không dây", "Generators and wireless charging"⟩
      paras := [
        ⟨"**Máy phát điện** ở nhà máy thủy điện, điện gió hay đinamô xe đạp đều dựa trên cảm ứng điện từ: quay nam châm hoặc cuộn dây để từ thông $\\Phi$ biến thiên liên tục, biến cơ năng thành điện năng (xem [bài Năng lượng](lesson:nang-luong) và [bài Dòng điện và điện trở](lesson:dong-dien-va-dien-tro)). Đế sạc không dây điện thoại cũng dùng một cuộn dây tạo từ trường biến thiên để cảm ứng dòng điện sang cuộn dây nằm trong máy.",
         "**Generators** in hydroelectric dams, wind turbines and bicycle dynamos all rely on induction: spinning a magnet or coil continuously varies $\\Phi$, converting mechanical energy into electricity (see [the Energy lesson](lesson:nang-luong) and [the Electric Current and Resistance lesson](lesson:dong-dien-va-dien-tro)). Wireless phone chargers work the same way, using a changing magnetic field to induce current in a coil inside your phone."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"Nam châm đứng yên trong cuộn dây không sinh dòng điện ($\\Delta\\Phi = 0$). Phải làm từ thông xuyên qua cuộn dây **thay đổi** thì mới có dòng điện cảm ứng.",
     "A magnet resting inside a coil produces no current ($\\Delta\\Phi = 0$). The magnetic flux through the coil must **change** to induce current."⟩,
    ⟨"Nam châm không hút mọi kim loại. Nó hút mạnh sắt, niken, coban, nhưng không hút vàng hay đồng và chỉ hút nhôm rất yếu.",
     "A magnet does not attract every metal. It pulls strongly on iron, nickel and cobalt, does not attract gold or copper, and attracts aluminium only very weakly."⟩,
    ⟨"Đường sức từ là hình vẽ giúp hình dung hướng và độ mạnh của từ trường, không phải những sợi dây vật chất nối hai cực.",
     "Field lines are a visual map of a magnetic field's direction and strength, not physical strings stretching between the poles."⟩
  ]
  selfCheck := [
    { q := ⟨"Vì sao bóng đèn nối với cuộn dây tắt khi nam châm nằm yên bên trong cuộn?",
            "Why is the lamp wired to the coil dark when the magnet rests still inside it?"⟩,
      a := ⟨"Vì từ thông qua cuộn dây không đổi ($\\Delta\\Phi = 0$), nên $\\mathcal{E} = 0$ và không có dòng điện cảm ứng.",
            "Because the flux through the coil is constant ($\\Delta\\Phi = 0$), so $\\mathcal{E} = 0$ and no induced current flows."⟩ },
    { q := ⟨"Nếu đưa nam châm qua lại trong cuộn dây nhanh gấp đôi, độ lớn suất điện động cảm ứng thay đổi thế nào?",
            "If you swing the magnet back and forth twice as fast, how does the peak induced EMF change?"⟩,
      a := ⟨"Tăng gấp đôi, vì $\\left|\\mathcal{E}\\right| = N\\left|\\frac{\\Delta\\Phi}{\\Delta t}\\right|$ tỉ lệ thuận với tốc độ biến thiên từ thông.",
            "It doubles, because $\\left|\\mathcal{E}\\right| = N\\left|\\frac{\\Delta\\Phi}{\\Delta t}\\right|$ is proportional to how fast the flux changes."⟩ },
    { q := ⟨"Nam châm có hút được chiếc nhẫn vàng nguyên chất không?", "Can a magnet attract a pure gold ring?"⟩,
      a := ⟨"Không, nam châm không hút vàng.", "No, magnets do not attract gold."⟩ }
  ]
  scene := {
    alt := ⟨"Nam châm đưa qua lại trong cuộn dây nối với bóng đèn; đèn sáng khi nam châm đang chuyển động.",
           "A magnet moves in and out of a coil wired to a lamp; the lamp glows while the magnet is moving."⟩
    altLong := ⟨"Một thanh nam châm có nửa trái đỏ (cực Bắc N) và nửa phải xanh (cực Nam S) đi qua một cuộn dây tròn. Cuộn dây nối bằng hai dây dẫn tới một bóng đèn phía dưới. Nút chọn đưa nam châm qua lại hoặc để nó đứng yên; thanh trượt đổi tốc độ. Khi nam châm chuyển động, đèn sáng và dòng chữ giải thích hiện ra.",
               "A bar magnet with a red north half and a blue south half passes through a round coil. Two wires connect the coil to a lamp below. A button swings the magnet or keeps it still; a slider sets the speed. While the magnet moves, the lamp glows and a note explains why."⟩
    caption := ⟨"Đưa nam châm qua lại hoặc để nó đứng yên trong cuộn dây {q:dtu-so-vong} vòng, rồi quan sát bóng đèn và đồ thị. Suất điện động cảm ứng $\\mathcal{E}$ tính theo tốc độ biến thiên từ thông qua cuộn dây ở đơn vị tương đối.",
               "Swing the magnet or hold it still inside the {q:dtu-so-vong}-turn coil and watch the lamp and graph. Induced EMF $\\mathcal{E}$ is computed from the rate of change of flux through the coil in relative units."⟩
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
