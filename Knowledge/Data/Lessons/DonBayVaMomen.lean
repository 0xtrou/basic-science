import Knowledge.Basic
namespace Knowledge.Data.DonBayVaMomen
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "mm-dinh-nghia", concept := "momen-luc",
    statement := ⟨"Mômen lực $M = F\\,d$, với $d$ là khoảng cách từ trục quay đến giá của lực; đơn vị $\\mathrm{N\\,m}$.", "Torque $M = F\\,d$, where $d$ is the distance from the pivot to the line of action of the force; unit $\\mathrm{N\\,m}$."⟩,
    sources := [ly 10] },
  { id := "mm-can-bang", concept := "momen-luc",
    statement := ⟨"Vật có trục quay cân bằng khi tổng mômen làm quay xuôi bằng tổng mômen làm quay ngược.", "A body with a pivot is in balance when the total clockwise torque equals the total anticlockwise torque."⟩,
    sources := [ly 10] },
  { id := "mm-vi-du", concept := "momen-luc",
    statement := ⟨"Tải $600\\,\\mathrm{N}$ cách trục $0.5\\,\\mathrm{m}$ cần lực $200\\,\\mathrm{N}$ ở cách trục $1.5\\,\\mathrm{m}$.", "A $600\\,\\mathrm{N}$ load $0.5\\,\\mathrm{m}$ from the pivot needs a $200\\,\\mathrm{N}$ force at $1.5\\,\\mathrm{m}$ from the pivot."⟩,
    quantity := some ⟨200, 0, "N"⟩, sources := [ly 10] },
  { id := "mm-cong", concept := "momen-luc",
    statement := ⟨"Đòn bẩy không cho lợi về công: lợi bao nhiêu lần về lực thì thiệt bấy nhiêu lần về đường đi.", "A lever gives no gain in work: whatever factor is gained in force is lost in distance."⟩,
    sources := [ly 8] }
]

def lesson : Option Lesson := some {
  slug := "don-bay-va-momen"
  description := ⟨"Giải thích mômen lực M = F·d, điều kiện cân bằng của đòn bẩy và vì sao đẩy xa trục thì lực nhỏ hơn đủ, nhưng công thì không được lợi.", "Explain torque M = F·d, the balance condition of a lever and why pushing farther from the pivot needs less force, yet gains no work."⟩
  lead := ⟨"Vì sao tay nắm cửa luôn đặt xa bản lề, và cờ lê càng dài càng dễ vặn ốc? Cả hai đều là đòn bẩy: một lực nhỏ đặt xa trục quay có thể cân bằng một lực lớn đặt gần trục.", "Why are door handles set far from the hinge, and why does a longer spanner turn a bolt more easily? Both are levers: a small force far from the pivot can balance a large force close to it."⟩
  concepts := ["momen-luc"]
  core := [
    ⟨"Mômen lực là đại lượng đo tác dụng làm quay: $M = F\\,d$, với $d$ là cánh tay đòn, tức khoảng cách từ trục quay đến giá của lực.", "Torque measures a turning effect: $M = F\\,d$, where $d$ is the lever arm, the distance from the pivot to the line of action of the force."⟩,
    ⟨"Vật có trục quay cân bằng khi tổng mômen làm quay xuôi bằng tổng mômen làm quay ngược.", "A body with a pivot is in balance when the total clockwise torque equals the total anticlockwise torque."⟩,
    ⟨"Với cùng một lực, đặt lực càng xa trục thì mômen càng lớn. Vì vậy tay cầm dài cho phép dùng lực nhỏ hơn.", "For the same force, the farther from the pivot it acts, the larger the torque. So a long handle lets you use a smaller force."⟩,
    ⟨"Đòn bẩy không cho lợi về công: lợi bao nhiêu lần về lực thì thiệt bấy nhiêu lần về đường đi.", "A lever gives no gain in work: whatever factor you gain in force, you lose in distance."⟩]
  sections := [
    { heading := ⟨"Mômen là lực nhân cánh tay đòn", "Torque is force times lever arm"⟩, paras := [
      ⟨"Đẩy một cánh cửa ở gần bản lề rất khó, còn đẩy ở tay nắm lại dễ. Lực không đổi, chỉ có khoảng cách đổi. Đại lượng gộp hai yếu tố này là mômen: $M = F\\,d$. Nếu lực không vuông góc với cánh tay đòn, chỉ thành phần vuông góc mới tạo ra mômen.",
       "Pushing a door close to its hinge is hard, but pushing at the handle is easy. The force has not changed, only the distance has. The quantity that combines both is torque: $M = F\\,d$. If the force is not perpendicular to the lever arm, only its perpendicular part creates torque."⟩] },
    { heading := ⟨"Điều kiện cân bằng và một ví dụ", "The balance condition and an example"⟩, paras := [
      ⟨"Đòn bẩy trong ví dụ là một thanh nhẹ quay quanh trục cố định, chịu hai lực vuông góc với thanh. Tải $600\\,\\mathrm{N}$ đặt cách trục $0.5\\,\\mathrm{m}$. Khi cân bằng, mômen của tải bằng mômen của lực ở đầu kia:",
       "The lever in this example is a light bar turning about a fixed pivot, with two forces perpendicular to it. A $600\\,\\mathrm{N}$ load sits $0.5\\,\\mathrm{m}$ from the pivot. In balance, the torque of the load equals the torque of the force at the other end:"⟩,
      ⟨"$F = \\dfrac{600 \\times 0.5}{L} = \\dfrac{300}{L}$", "$F = \\dfrac{600 \\times 0.5}{L} = \\dfrac{300}{L}$"⟩,
      ⟨"Trong đó $F$ là lực cần ở đầu kia ($\\mathrm{N}$) và $L$ là khoảng cách từ trục tới lực đó ($\\mathrm{m}$). Mô hình giả định thanh không có trọng lượng, hai lực vuông góc với thanh và ma sát ở trục rất nhỏ. Ví dụ: với $L = 1.5\\,\\mathrm{m}$, $F = 300/1.5 = 200\\,\\mathrm{N}$.",
       "Here $F$ is the force needed at the other end ($\\mathrm{N}$) and $L$ is the distance from the pivot to that force ($\\mathrm{m}$). The model assumes a weightless bar, forces perpendicular to the bar and negligible friction at the pivot. Example: with $L = 1.5\\,\\mathrm{m}$, $F = 300/1.5 = 200\\,\\mathrm{N}$."⟩],
      table := some {
        caption := ⟨"Lực cần để cân bằng tải $600\\,\\mathrm{N}$ đặt cách trục $0.5\\,\\mathrm{m}$", "Force needed to balance a $600\\,\\mathrm{N}$ load placed $0.5\\,\\mathrm{m}$ from the pivot"⟩,
        header := [⟨"Khoảng cách L (m)", "Distance L (m)"⟩, ⟨"Lực F (N)", "Force F (N)"⟩],
        rows := [
          [⟨"$0.5$", "$0.5$"⟩, ⟨"$600$", "$600$"⟩],
          [⟨"$1$", "$1$"⟩, ⟨"$300$", "$300$"⟩],
          [⟨"$1.5$", "$1.5$"⟩, ⟨"$200$", "$200$"⟩],
          [⟨"$2$", "$2$"⟩, ⟨"$150$", "$150$"⟩],
          [⟨"$3$", "$3$"⟩, ⟨"$100$", "$100$"⟩]] } },
    { heading := ⟨"Đòn bẩy không cho lợi về công", "A lever gives no gain in work"⟩, paras := [
      ⟨"Muốn nâng tải lên $0.1\\,\\mathrm{m}$, phía tải phải làm công $600 \\times 0.1 = 60\\,\\mathrm{J}$. Với $L = 1.5\\,\\mathrm{m}$, tay đẩy chịu lực $200\\,\\mathrm{N}$ và phải đi xuống $0.3\\,\\mathrm{m}$, vì tỉ số $1.5/0.5 = 3$. Công của tay là $200 \\times 0.3 = 60\\,\\mathrm{J}$. Đòn bẩy chỉ đổi cách phân phối công, không tạo thêm năng lượng. Xem thêm [năng lượng và bảo toàn năng lượng](lesson:nang-luong).",
       "To lift the load by $0.1\\,\\mathrm{m}$, the load side does $600 \\times 0.1 = 60\\,\\mathrm{J}$ of work. With $L = 1.5\\,\\mathrm{m}$, the hand pushes with $200\\,\\mathrm{N}$ and must move down $0.3\\,\\mathrm{m}$, because the ratio $1.5/0.5 = 3$. The hand's work is $200 \\times 0.3 = 60\\,\\mathrm{J}$. A lever only redistributes work and creates no energy. See also [energy and conservation of energy](lesson:nang-luong)."⟩] }
  ]
  confusions := [
    ⟨"Đòn bẩy không tạo thêm năng lượng. Nó đổi lực lấy đường đi, và công hai bên bằng nhau.", "A lever does not create energy. It trades force for distance, and the work on both sides is equal."⟩,
    ⟨"Không chỉ độ lớn của lực quan trọng. Lực đặt ở đâu và theo hướng nào cũng quyết định mômen.", "Not only the size of a force matters. Where it acts and in which direction also decide the torque."⟩,
    ⟨"Mômen và công có cùng đơn vị $\\mathrm{N\\,m} = \\mathrm{J}$ nhưng là hai đại lượng khác nhau: mômen là $F\\,d$ với $d$ vuông góc với lực, còn công là lực nhân quãng đường theo phương của lực.", "Torque and work share the unit $\\mathrm{N\\,m} = \\mathrm{J}$ but are different quantities: torque is $F\\,d$ with $d$ perpendicular to the force, while work is force times distance along the force."⟩]
  selfCheck := [
    { q := ⟨"Tải $600\\,\\mathrm{N}$ đặt cách trục $0.5\\,\\mathrm{m}$. Cần lực bao nhiêu ở khoảng cách $3\\,\\mathrm{m}$ để cân bằng?", "A $600\\,\\mathrm{N}$ load sits $0.5\\,\\mathrm{m}$ from the pivot. What force at $3\\,\\mathrm{m}$ balances it?"⟩,
      a := ⟨"$F = 600 \\times 0.5/3 = 100\\,\\mathrm{N}$.", "$F = 600 \\times 0.5/3 = 100\\,\\mathrm{N}$."⟩ },
    { q := ⟨"Muốn cân bằng tải $600\\,\\mathrm{N}$ đặt cách trục $0.5\\,\\mathrm{m}$ bằng lực $150\\,\\mathrm{N}$, lực đó phải đặt cách trục bao xa?", "To balance a $600\\,\\mathrm{N}$ load placed $0.5\\,\\mathrm{m}$ from the pivot with a $150\\,\\mathrm{N}$ force, how far from the pivot must that force act?"⟩,
      a := ⟨"$L = 300/150 = 2\\,\\mathrm{m}$.", "$L = 300/150 = 2\\,\\mathrm{m}$."⟩ },
    { q := ⟨"Nâng tải $600\\,\\mathrm{N}$ lên $0.1\\,\\mathrm{m}$ bằng đòn bẩy có $L = 1.5\\,\\mathrm{m}$. Công của tay đẩy là bao nhiêu, nếu bỏ qua ma sát?", "A $600\\,\\mathrm{N}$ load is raised $0.1\\,\\mathrm{m}$ with a lever where $L = 1.5\\,\\mathrm{m}$. What is the hand's work, ignoring friction?"⟩,
      a := ⟨"Phía tải làm công $600 \\times 0.1 = 60\\,\\mathrm{J}$. Tay đẩy làm công $200 \\times 0.3 = 60\\,\\mathrm{J}$, bằng nhau, nên công không đổi.", "The load side does $600 \\times 0.1 = 60\\,\\mathrm{J}$. The hand does $200 \\times 0.3 = 60\\,\\mathrm{J}$, equal, so the work is unchanged."⟩ }]
  scene := {
    alt := ⟨"Phần 3D: thanh đòn quay quanh trục xanh, khối tải cam đặt gần trục, mũi tên hồng là lực ở đầu xa; kèm đồ thị lực theo khoảng cách.", "3D view: a bar turns on a blue pivot, an amber load sits near it and a pink force arrow sits far out; a force graph is beside it."⟩
    altLong := ⟨"Thanh đòn quay quanh trục xanh. Khối cam là tải cố định gần trục, mũi tên hồng là lực cần ở đầu xa và ngắn dần khi điểm đặt ra xa trục. Đồ thị F theo L đi xuống.", "A bar turns about a blue pivot. The amber block is the fixed load near the pivot, and the pink arrow is the force needed at the far end, shrinking as the point moves farther out. A graph of F against L falls."⟩
    caption := ⟨"Kéo khoảng cách $L$ từ $0.5$ đến $3\\,\\mathrm{m}$ để thấy lực cần giảm theo $F = 300/L$. Với $L = 1.5\\,\\mathrm{m}$, $F = 200\\,\\mathrm{N}$. Thanh, tải và mũi tên là minh họa; thanh coi như không có trọng lượng.", "Drag the distance $L$ from $0.5$ to $3\\,\\mathrm{m}$ to see the needed force fall as $F = 300/L$. With $L = 1.5\\,\\mathrm{m}$, $F = 200\\,\\mathrm{N}$. The bar, load and arrow are illustrations; the bar is treated as weightless."⟩
    labels := [⟨"first", ⟨"L (m)", "L (m)"⟩⟩, ⟨"result", ⟨"F (N)", "F (N)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.DonBayVaMomen
