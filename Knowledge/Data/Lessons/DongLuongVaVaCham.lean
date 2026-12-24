import Knowledge.Basic
namespace Knowledge.Data.DongLuongVaVaCham
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "dl-dinh-nghia", concept := "dong-luong",
    statement := ⟨"Động lượng $p = mv$ có đơn vị $\\mathrm{kg\\,m/s}$.", "Momentum $p = mv$ has the unit $\\mathrm{kg\\,m/s}$."⟩,
    sources := [ly 10] },
  { id := "dl-bao-toan", concept := "dong-luong",
    statement := ⟨"Tổng động lượng của hệ cô lập không đổi.", "The total momentum of an isolated system stays constant."⟩,
    sources := [ly 10] },
  { id := "dl-newton-3", concept := "dong-luong",
    statement := ⟨"Hai vật tác dụng lên nhau hai lực bằng độ lớn, ngược chiều.", "Two bodies act on each other with forces of equal size and opposite direction."⟩,
    sources := [ly 10] },
  { id := "dl-xung-luong", concept := "dong-luong",
    statement := ⟨"Độ biến thiên động lượng bằng xung lượng của lực: $F\\,\\Delta t = \\Delta p$.", "The change in momentum equals the impulse of the force: $F\\,\\Delta t = \\Delta p$."⟩,
    sources := [ly 10] },
  { id := "dl-vi-du", concept := "dong-luong",
    statement := ⟨"Xe $1000\\,\\mathrm{kg}$ chạy $20\\,\\mathrm{m/s}$ dính vào xe $1500\\,\\mathrm{kg}$ đứng yên: vận tốc chung $8\\,\\mathrm{m/s}$.", "A $1000\\,\\mathrm{kg}$ car at $20\\,\\mathrm{m/s}$ sticks to a resting $1500\\,\\mathrm{kg}$ car: common speed $8\\,\\mathrm{m/s}$."⟩,
    quantity := some ⟨8, 0, "m/s"⟩, sources := [ly 10] }
]

def lesson : Option Lesson := some {
  slug := "dong-luong-va-va-cham"
  description := ⟨"Giải thích động lượng p = mv, định luật bảo toàn động lượng và vì sao xe nhẹ đổi vận tốc nhiều hơn khi hai xe va chạm với lực bằng nhau.", "Explain momentum p = mv, conservation of momentum and why the lighter car changes speed more when two cars collide with equal forces."⟩
  lead := ⟨"Khi một chiếc xe máy va vào ô tô, hai xe đẩy nhau bằng lực có độ lớn như nhau. Vậy vì sao người trên xe máy thường bị hất mạnh hơn?", "When a motorbike hits a car, the two vehicles push on each other with forces of equal size. So why is the motorbike rider usually thrown harder?"⟩
  concepts := ["dong-luong"]
  core := [
    ⟨"Động lượng $p = mv$ đo mức khó dừng của một vật đang chuyển động: vật càng nặng hoặc càng nhanh thì động lượng càng lớn.", "Momentum $p = mv$ measures how hard a moving body is to stop: the heavier or faster it is, the larger its momentum."⟩,
    ⟨"Hai vật tác dụng lên nhau những lực luôn bằng nhau về độ lớn và ngược chiều. Vì vậy hai xe trong va chạm nhận cùng một lực.", "Two bodies always act on each other with equal forces in opposite directions. So the two cars in a collision feel the same force."⟩,
    ⟨"Nếu ngoại lực không đáng kể trong lúc va chạm, tổng động lượng không đổi: $p_{\\mathrm{i}} = p_{\\mathrm{f}}$, với chỉ số i chỉ lúc trước va chạm và f chỉ lúc sau va chạm.", "If outside forces are negligible during the collision, the total momentum does not change: $p_{\\mathrm{i}} = p_{\\mathrm{f}}$, where i marks the time before the collision and f the time after it."⟩,
    ⟨"Va chạm mềm, khi hai vật dính vào nhau, vẫn bảo toàn động lượng; một phần động năng biến thành nhiệt và làm biến dạng kim loại.", "In a soft collision, where the two bodies lock together, momentum is still conserved; part of the kinetic energy turns into heat and bends the metal."⟩]
  sections := [
    { heading := ⟨"Động lượng là khối lượng nhân vận tốc", "Momentum is mass times velocity"⟩, paras := [
      ⟨"Hãy so sánh một quả bóng bàn và một quả tạ cùng lao về phía bạn với tốc độ như nhau. Quả tạ khó dừng hơn nhiều vì khối lượng lớn hơn. Đại lượng gộp cả hai yếu tố này là động lượng: $p = mv$, với $m$ là khối lượng tính bằng $\\mathrm{kg}$ và $v$ là vận tốc tính bằng $\\mathrm{m/s}$. Đơn vị của $p$ là $\\mathrm{kg\\,m/s}$. Động lượng có hướng, cùng hướng với vận tốc.",
       "Compare a table tennis ball and a heavy weight rushing toward you at the same speed. The weight is much harder to stop because its mass is larger. The quantity that combines both factors is momentum: $p = mv$, where $m$ is mass in $\\mathrm{kg}$ and $v$ is velocity in $\\mathrm{m/s}$. The unit of $p$ is $\\mathrm{kg\\,m/s}$. Momentum has a direction, the same as the velocity."⟩] },
    { heading := ⟨"Va chạm: lực bằng nhau, thay đổi vận tốc khác nhau", "Collisions: equal forces, different changes in speed"⟩, paras := [
      ⟨"Xe $1000\\,\\mathrm{kg}$ chạy $20\\,\\mathrm{m/s}$ đâm vào xe $1500\\,\\mathrm{kg}$ đang đứng yên, và hai xe dính vào nhau. Mô hình giả định hai xe chuyển động trên một đường thẳng, ngoại lực như ma sát mặt đường trong lúc va chạm rất nhỏ so với lực giữa hai xe. Khi đó tổng động lượng được giữ nguyên:",
       "A $1000\\,\\mathrm{kg}$ car at $20\\,\\mathrm{m/s}$ hits a resting $1500\\,\\mathrm{kg}$ car, and the two stick together. The model assumes the cars move along one line, and outside forces such as road friction during the impact are small compared with the force between the cars. Then the total momentum is conserved:"⟩,
      ⟨"$m_1 v_1 = (m_1 + m_2)\\,v'$", "$m_1 v_1 = (m_1 + m_2)\\,v'$"⟩,
      ⟨"Trong đó $v'$ là vận tốc chung sau va chạm ($\\mathrm{m/s}$). Thế số: $v' = \\dfrac{1000 \\times 20}{1000 + 1500} = \\dfrac{20\\,000}{2500} = 8\\,\\mathrm{m/s}$. Hai xe cùng chạy $8\\,\\mathrm{m/s}$ về phía trước.",
       "Here $v'$ is the common velocity after the collision ($\\mathrm{m/s}$). Substituting: $v' = \\dfrac{1000 \\times 20}{1000 + 1500} = \\dfrac{20\\,000}{2500} = 8\\,\\mathrm{m/s}$. The two cars move forward together at $8\\,\\mathrm{m/s}$."⟩],
      table := some {
        caption := ⟨"Động lượng và động năng của hệ hai xe trước và sau va chạm", "Momentum and kinetic energy of the two cars before and after the collision"⟩,
        header := [⟨"Đại lượng", "Quantity"⟩, ⟨"Trước", "Before"⟩, ⟨"Sau", "After"⟩],
        rows := [
          [⟨"Động lượng ($\\mathrm{kg\\,m/s}$)", "Momentum ($\\mathrm{kg\\,m/s}$)"⟩, ⟨"$20\\,000$", "$20\\,000$"⟩, ⟨"$20\\,000$", "$20\\,000$"⟩],
          [⟨"Động năng ($\\mathrm{kJ}$)", "Kinetic energy ($\\mathrm{kJ}$)"⟩, ⟨"$200$", "$200$"⟩, ⟨"$80$", "$80$"⟩]] } },
    { heading := ⟨"Vì sao xe nhẹ đổi vận tốc nhiều hơn?", "Why the lighter car changes speed more"⟩, paras := [
      ⟨"Lực $F$ tác dụng trong khoảng thời gian $\\Delta t$ làm động lượng đổi: $F\\,\\Delta t = \\Delta p$. Hai xe chịu cùng lực và thời gian va chạm gần như bằng nhau, nên độ biến thiên động lượng của hai xe bằng nhau về độ lớn. Với xe nhẹ hơn, cùng $\\Delta p$ nghĩa là $\\Delta v = \\Delta p/m$ lớn hơn. Súng giật khi bắn cũng theo cách này: viên đạn và súng nhận động lượng bằng nhau, ngược chiều.",
       "A force $F$ acting for a time $\\Delta t$ changes momentum: $F\\,\\Delta t = \\Delta p$. The two cars feel the same force for nearly the same time, so their momentum changes are equal in size. For the lighter car, the same $\\Delta p$ means a larger $\\Delta v = \\Delta p/m$. A gun recoils by the same principle: the bullet and the gun gain equal and opposite momentum."⟩] }
  ]
  confusions := [
    ⟨"Xe nhẹ không chịu lực lớn hơn xe nặng. Hai xe nhận lực bằng nhau; chỉ có vận tốc thay đổi nhiều hơn.", "The lighter car does not feel a larger force than the heavier one. Both feel the same force; only the change in speed differs."⟩,
    ⟨"Động lượng và động năng không phải là một. Động lượng $mv$ có hướng, còn động năng $\\frac{1}{2}mv^2$ không có hướng.", "Momentum and kinetic energy are not the same thing. Momentum $mv$ has a direction, while kinetic energy $\\frac{1}{2}mv^2$ has none."⟩,
    ⟨"Va chạm mềm không làm mất động lượng. Động lượng vẫn được bảo toàn; cái mất đi là động năng, chuyển thành nhiệt và biến dạng.", "A soft collision does not destroy momentum. Momentum is still conserved; what is lost is kinetic energy, which turns into heat and deformation."⟩]
  selfCheck := [
    { q := ⟨"Nếu xe đứng yên có khối lượng $3000\\,\\mathrm{kg}$ thay vì $1500\\,\\mathrm{kg}$, vận tốc chung sau va chạm là bao nhiêu?", "If the resting car weighed $3000\\,\\mathrm{kg}$ instead of $1500\\,\\mathrm{kg}$, what would the common speed be after the collision?"⟩,
      a := ⟨"$v' = 1000 \\times 20/(1000 + 3000) = 20\\,000/4000 = 5\\,\\mathrm{m/s}$.", "$v' = 1000 \\times 20/(1000 + 3000) = 20\\,000/4000 = 5\\,\\mathrm{m/s}$."⟩ },
    { q := ⟨"Vì sao động năng của hệ giảm từ $200\\,\\mathrm{kJ}$ xuống $80\\,\\mathrm{kJ}$, còn động lượng vẫn giữ nguyên?", "Why does the system's kinetic energy fall from $200\\,\\mathrm{kJ}$ to $80\\,\\mathrm{kJ}$ while its momentum stays the same?"⟩,
      a := ⟨"Trong va chạm mềm, phần động năng $120\\,\\mathrm{kJ}$ biến thành nhiệt và công làm biến dạng thân xe. Động lượng là đại lượng được bảo toàn; động năng thì không.", "In the soft collision, $120\\,\\mathrm{kJ}$ of kinetic energy turns into heat and into the work that deforms the bodywork. Momentum is the conserved quantity; kinetic energy is not."⟩ },
    { q := ⟨"Hai xe nhận cùng một lực trong cùng một khoảng thời gian. Xe nặng gấp đôi sẽ đổi vận tốc bằng bao nhiêu lần so với xe nhẹ?", "Two cars feel the same force for the same time. How does the change in speed of a car twice as heavy compare with that of the lighter car?"⟩,
      a := ⟨"Bằng một nửa, vì $\\Delta v = F\\,\\Delta t/m$ tỉ lệ nghịch với khối lượng.", "Half as much, because $\\Delta v = F\\,\\Delta t/m$ is inversely proportional to the mass."⟩ }]
  scene := {
    alt := ⟨"Phần 3D: xe trắng lao tới xe cam đứng yên, rồi hai xe dính nhau; mũi tên hồng chỉ vận tốc. Kèm đồ thị vận tốc chung.", "3D view: a white car hits a resting amber car and they lock together; pink arrows show velocity. A speed graph is beside it."⟩
    altLong := ⟨"Phía sau là lúc trước va chạm: xe trắng lao tới xe cam đứng yên. Phía trước là lúc hai xe đã dính nhau. Mũi tên hồng chỉ vận tốc, và đồ thị vận tốc chung v′ theo khối lượng m2 của xe cam.", "At the back is the moment before impact: the white car runs at the resting amber car. In front, the two are locked together. Pink arrows show velocity, and a graph shows the common speed v′ against the mass m2 of the amber car."⟩
    caption := ⟨"Kéo khối lượng $m_2$ từ $0$ đến $4000\\,\\mathrm{kg}$ để thấy vận tốc chung giảm. Với $m_2 = 1500\\,\\mathrm{kg}$, $v' = 8\\,\\mathrm{m/s}$. Công thức $v' = 20\\,000/(1000 + m_2)$ giả định hai xe dính vào nhau và ngoại lực trong lúc va chạm không đáng kể. Xe và mũi tên là minh họa.", "Drag the mass $m_2$ from $0$ to $4000\\,\\mathrm{kg}$ to see the common speed fall. With $m_2 = 1500\\,\\mathrm{kg}$, $v' = 8\\,\\mathrm{m/s}$. The formula $v' = 20\\,000/(1000 + m_2)$ assumes the cars stick together and outside forces during impact are negligible. The cars and arrows are illustrations."⟩
    labels := [⟨"first", ⟨"m₂ (kg)", "m₂ (kg)"⟩⟩, ⟨"result", ⟨"v′ (m/s)", "v′ (m/s)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.DongLuongVaVaCham
