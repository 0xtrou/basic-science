import Knowledge.Basic
namespace Knowledge.Data.TinhDienVaTuDien
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "td-dinh-luat", concept := "tinh-dien",
    statement := ⟨"Định luật Cu-lông: $F = k\\,\\lvert q_1 q_2\\rvert/r^2$; cùng dấu thì đẩy nhau, trái dấu thì hút nhau.", "Coulomb's law: $F = k\\,\\lvert q_1 q_2\\rvert/r^2$; like charges repel and opposite charges attract."⟩,
    sources := [ly 11] },
  { id := "td-k", concept := "tinh-dien",
    statement := ⟨"Hằng số $k \\approx 8.98755\\times 10^9\\,\\mathrm{N\\,m^2/C^2}$.", "The constant $k \\approx 8.98755\\times 10^9\\,\\mathrm{N\\,m^2/C^2}$."⟩,
    quantity := some ⟨898755, 4, "N·m²/C²"⟩, sources := [ly 11] },
  { id := "td-vi-du", concept := "tinh-dien",
    statement := ⟨"Hai điện tích $1\\,\\mu\\mathrm{C}$ cách nhau $10\\,\\mathrm{cm}$ đẩy nhau khoảng $0.899\\,\\mathrm{N}$.", "Two charges of $1\\,\\mu\\mathrm{C}$ placed $10\\,\\mathrm{cm}$ apart repel each other with about $0.899\\,\\mathrm{N}$."⟩,
    quantity := some ⟨899, -3, "N"⟩, sources := [ly 11] },
  { id := "td-tu-dien", concept := "tinh-dien",
    statement := ⟨"Tụ điện tích điện có điện tích $Q = CU$ và giữ năng lượng $W = CU^2/2$.", "A charged capacitor holds charge $Q = CU$ and stores energy $W = CU^2/2$."⟩,
    sources := [ly 11] }
]

def lesson : Option Lesson := some {
  slug := "tinh-dien-va-tu-dien"
  description := ⟨"Giải thích vì sao cọ xát chỉ chuyển điện tích, định luật Cu-lông F = kq₁q₂/r² với khoảng cách và cách tụ điện giữ năng lượng W = CU²/2.", "Explain why rubbing only moves charge, Coulomb's law F = kq₁q₂/r² with distance and how a capacitor stores energy W = CU²/2."⟩
  lead := ⟨"Vì sao chiếc lược nhựa chải tóc khô lại hút được những mẩu giấy vụn? Và vì sao chạm tay vào tay nắm cửa kim loại đôi khi bị nhói nhẹ?", "Why does a plastic comb pulled through dry hair pick up tiny bits of paper? And why does touching a metal door handle sometimes give a small jolt?"⟩
  concepts := ["tinh-dien"]
  core := [
    ⟨"Cọ xát chuyển điện tích từ vật này sang vật kia, chủ yếu được giải thích bằng electron; với chất cách điện, ion và mảnh vật liệu rất nhỏ cũng có thể tham gia. Tổng điện tích không đổi. Vật mất electron nhiễm điện dương, vật nhận electron nhiễm điện âm.", "Rubbing moves charge from one object to another, usually explained by electrons; with insulators, ions and tiny bits of material may also take part. The total charge does not change. An object that loses electrons becomes positive, and one that gains them becomes negative."⟩,
    ⟨"Hai điện tích cùng dấu đẩy nhau, trái dấu hút nhau. Độ lớn lực $F = k\\,\\lvert q_1 q_2\\rvert/r^2$ giảm theo bình phương khoảng cách.", "Like charges repel and opposite charges attract. The size of the force, $F = k\\,\\lvert q_1 q_2\\rvert/r^2$, falls with the square of the distance."⟩,
    ⟨"Tụ điện là linh kiện tích và giữ điện tích: $Q = CU$ và năng lượng $W = CU^2/2$. Đèn flash máy ảnh dùng tụ để giải phóng năng lượng trong thời gian rất ngắn.", "A capacitor stores charge and energy: $Q = CU$ and $W = CU^2/2$. A camera flash uses one to release its energy in a very short time."⟩,
    ⟨"Điện áp cao không tự quyết định mức nguy hiểm: dòng điện đi qua cơ thể và thời gian tiếp xúc mới quyết định. Nhưng đừng coi điện áp cao là an toàn.", "High voltage alone does not decide the danger: the current through the body and the contact time do. But do not treat high voltage as safe."⟩]
  sections := [
    { heading := ⟨"Electron chuyển, điện tích không được tạo ra", "Electrons move; charge is not created"⟩, paras := [
      ⟨"Chải tóc khô bằng lược nhựa, cả lược và tóc đều bị nhiễm điện. Không có điện tích nào được tạo ra: electron chuyển từ tóc sang lược, hoặc ngược lại. Vì vậy hai vật lúc đầu trung hòa thì sau khi cọ xát và tách ra, tổng điện tích của chúng vẫn bằng $0$.",
       "Brush dry hair with a plastic comb and both the comb and the hair become charged. No charge is created: electrons move from the hair to the comb, or the reverse. So two objects that start neutral still have a total charge of $0$ after being rubbed and separated."⟩,
      ⟨"Chiếc lược nhiễm điện làm điện tích trong mẩu giấy lệch đi: phía gần lược mang điện trái dấu nên bị hút mạnh hơn phía xa bị đẩy. Tia lửa nhỏ ở tay nắm cửa chỉ làm bạn nhói nhẹ vì điện tích tích trên người rất ít và dòng điện chỉ tồn tại trong chốc lát.",
       "The charged comb shifts the charges inside a scrap of paper: the near side takes the opposite sign and is pulled more strongly than the far side is pushed. The tiny spark at a door handle only stings because the charge on your body is very small and the current lasts an instant."⟩] },
    { heading := ⟨"Lực Cu-lông và khoảng cách", "The Coulomb force and distance"⟩, paras := [
      ⟨"Hai điện tích điểm đặt trong chân không tương tác với nhau bằng lực:",
       "Two point charges in a vacuum act on each other with a force:"⟩,
      ⟨"$F = k\\dfrac{\\lvert q_1 q_2\\rvert}{r^2}, \\qquad k \\approx 8.98755\\times 10^9\\,\\mathrm{N\\,m^2/C^2}$", "$F = k\\dfrac{\\lvert q_1 q_2\\rvert}{r^2}, \\qquad k \\approx 8.98755\\times 10^9\\,\\mathrm{N\\,m^2/C^2}$"⟩,
      ⟨"Trong đó $q_1$, $q_2$ là điện tích ($\\mathrm{C}$), $r$ là khoảng cách giữa hai điện tích ($\\mathrm{m}$) và $F$ là lực ($\\mathrm{N}$). Mô hình giả định hai vật nhỏ coi như điểm, và không khí gần như không làm đổi kết quả. Ví dụ: $q_1 = q_2 = 1\\,\\mu\\mathrm{C} = 10^{-6}\\,\\mathrm{C}$, $r = 0.1\\,\\mathrm{m}$, nên $F = 8.98755\\times 10^9 \\times 10^{-12} / 0.01 \\approx 0.899\\,\\mathrm{N}$.",
       "Here $q_1$ and $q_2$ are charges ($\\mathrm{C}$), $r$ is the distance between them ($\\mathrm{m}$) and $F$ is the force ($\\mathrm{N}$). The model treats the objects as points, and air makes almost no difference to the result. Example: $q_1 = q_2 = 1\\,\\mu\\mathrm{C} = 10^{-6}\\,\\mathrm{C}$ and $r = 0.1\\,\\mathrm{m}$, so $F = 8.98755\\times 10^9 \\times 10^{-12} / 0.01 \\approx 0.899\\,\\mathrm{N}$."⟩],
      table := some {
        caption := ⟨"Lực giữa hai điện tích $1\\,\\mu\\mathrm{C}$ khi đổi khoảng cách", "Force between two $1\\,\\mu\\mathrm{C}$ charges as the distance changes"⟩,
        header := [⟨"Khoảng cách r (cm)", "Distance r (cm)"⟩, ⟨"Lực F (N)", "Force F (N)"⟩],
        rows := [
          [⟨"$5$", "$5$"⟩, ⟨"$3.595$", "$3.595$"⟩],
          [⟨"$10$", "$10$"⟩, ⟨"$0.899$", "$0.899$"⟩],
          [⟨"$20$", "$20$"⟩, ⟨"$0.225$", "$0.225$"⟩],
          [⟨"$50$", "$50$"⟩, ⟨"$0.036$", "$0.036$"⟩]] } },
    { heading := ⟨"Tụ điện giữ năng lượng", "A capacitor stores energy"⟩, paras := [
      ⟨"Tụ điện gồm hai bản dẫn đặt gần nhau và cách điện với nhau. Khi nối vào nguồn có điện áp $U$, tụ tích điện $Q = CU$, với $C$ là điện dung ($\\mathrm{F}$). Năng lượng dự trữ là $W = CU^2/2$. Ví dụ: tụ $100\\,\\mu\\mathrm{F}$ tích ở $300\\,\\mathrm{V}$ giữ năng lượng $W = 100\\times 10^{-6} \\times 300^2 / 2 = 4.5\\,\\mathrm{J}$. Mô hình giả định tụ lí tưởng, bỏ qua sự rò điện.",
       "A capacitor has two conducting plates close together, insulated from each other. Connected to a supply at voltage $U$, it stores charge $Q = CU$, where $C$ is its capacitance ($\\mathrm{F}$). The stored energy is $W = CU^2/2$. Example: a $100\\,\\mu\\mathrm{F}$ capacitor charged to $300\\,\\mathrm{V}$ stores $W = 100\\times 10^{-6} \\times 300^2 / 2 = 4.5\\,\\mathrm{J}$. The model assumes an ideal capacitor with no leakage."⟩] }
  ]
  confusions := [
    ⟨"Cọ xát không tạo ra điện tích mới. Nó chỉ chuyển điện tích có sẵn từ vật này sang vật khác.", "Rubbing does not create new charge. It only moves existing charge from one object to another."⟩,
    ⟨"Khoảng cách gấp đôi không làm lực còn một nửa. Lực giảm còn một phần tư, vì lực tỉ lệ với $1/r^2$.", "Doubling the distance does not halve the force. The force falls to a quarter, because it is proportional to $1/r^2$."⟩,
    ⟨"Điện áp cao không tự động có nghĩa là chết người: dòng điện qua cơ thể và thời gian tiếp xúc mới quyết định. Nhưng điện áp cao có thể đẩy dòng lớn qua người, nên không được coi là an toàn.", "High voltage does not automatically mean death: the current through the body and the contact time decide. But high voltage can push a large current through a person, so it should not be treated as safe."⟩]
  selfCheck := [
    { q := ⟨"Hai điện tích $1\\,\\mu\\mathrm{C}$ đặt cách nhau $5\\,\\mathrm{cm}$ trong chân không. Lực giữa chúng là bao nhiêu?", "Two $1\\,\\mu\\mathrm{C}$ charges are placed $5\\,\\mathrm{cm}$ apart in a vacuum. What is the force between them?"⟩,
      a := ⟨"$F = 8.98755\\times 10^9 \\times 10^{-12} / 0.05^2 \\approx 3.595\\,\\mathrm{N}$. Hai điện tích cùng dấu nên đẩy nhau.", "$F = 8.98755\\times 10^9 \\times 10^{-12} / 0.05^2 \\approx 3.595\\,\\mathrm{N}$. The two like charges repel each other."⟩ },
    { q := ⟨"Một tụ $200\\,\\mu\\mathrm{F}$ tích điện ở $100\\,\\mathrm{V}$ giữ bao nhiêu năng lượng?", "A $200\\,\\mu\\mathrm{F}$ capacitor is charged to $100\\,\\mathrm{V}$. How much energy does it store?"⟩,
      a := ⟨"$W = CU^2/2 = 200\\times 10^{-6} \\times 100^2 / 2 = 1\\,\\mathrm{J}$.", "$W = CU^2/2 = 200\\times 10^{-6} \\times 100^2 / 2 = 1\\,\\mathrm{J}$."⟩ },
    { q := ⟨"Hai điện tích cùng dấu được đưa lại gần nhau sao cho khoảng cách giảm còn một nửa. Lực tăng bao nhiêu lần?", "Two like charges are moved closer so the distance halves. By how many times does the force increase?"⟩,
      a := ⟨"Lực tăng $4$ lần, vì $F$ tỉ lệ với $1/r^2$ và $(1/0.5)^2 = 4$.", "The force increases $4$ times, because $F$ is proportional to $1/r^2$ and $(1/0.5)^2 = 4$."⟩ }]
  scene := {
    alt := ⟨"Phần 3D: hai quả cầu cam cùng dấu, mũi tên hồng chỉ lực đẩy, các vạch xanh quanh mỗi quả cầu; kèm đồ thị lực theo khoảng cách.", "3D view: two amber spheres of like charge, pink arrows for repulsion, blue strokes around each; a force graph is beside it."⟩
    altLong := ⟨"Hai quả cầu cam cùng dấu nằm đối xứng qua tâm. Mũi tên hồng chỉ lực đẩy và ngắn lại khi khoảng cách tăng. Các vạch xanh nhỏ tỏa ra quanh mỗi quả cầu chỉ để dễ nhìn. Đồ thị F theo r giảm nhanh.", "Two amber spheres of like charge sit symmetric about the centre. Pink arrows show the repulsion and shorten as the spacing grows. Small blue strokes radiating from each sphere are only for visibility. A graph of F against r falls steeply."⟩
    caption := ⟨"Kéo khoảng cách $r$ từ $5$ đến $50\\,\\mathrm{cm}$ để thấy lực giảm nhanh theo $1/r^2$. Với $r = 10\\,\\mathrm{cm}$, $F \\approx 0.899\\,\\mathrm{N}$. Công thức dùng hai điện tích $1\\,\\mu\\mathrm{C}$ trong chân không. Quả cầu, vạch và mũi tên là minh họa; mũi tên vẽ theo căn bậc hai của lực cho dễ nhìn.", "Drag the distance $r$ from $5$ to $50\\,\\mathrm{cm}$ to see the force fall quickly as $1/r^2$. At $r = 10\\,\\mathrm{cm}$, $F \\approx 0.899\\,\\mathrm{N}$. The formula uses two $1\\,\\mu\\mathrm{C}$ charges in a vacuum. The spheres, strokes and arrows are illustrations; arrows are drawn with the square root of the force to stay visible."⟩
    labels := [⟨"first", ⟨"r (cm)", "r (cm)"⟩⟩, ⟨"result", ⟨"F (N)", "F (N)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.TinhDienVaTuDien
