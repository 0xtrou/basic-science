import Knowledge.Basic
namespace Knowledge.Data.VanChuyenQuaMang
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }

def facts : List Fact := [
  { id := "vc-do-day-mang", concept := "mang-te-bao",
    statement := ⟨"Màng sinh chất rất mỏng, dày khoảng $10\\,\\mathrm{nm}$.",
                  "The cell membrane is very thin, about $10\\,\\mathrm{nm}$ thick."⟩,
    quantity := some ⟨10, -9, "m"⟩, sources := [sinh 10] },
  { id := "vc-hong-cau", concept := "mang-te-bao",
    statement := ⟨"Hồng cầu người có đường kính khoảng $7\\,\\mu\\mathrm{m}$.",
                  "A human red blood cell is about $7\\,\\mu\\mathrm{m}$ across."⟩,
    quantity := some ⟨7, -6, "m"⟩, sources := [sinh 8] },
  { id := "vc-bom-na-k", concept := "mang-te-bao",
    statement := ⟨"Mỗi lần bơm natri–kali hoạt động đẩy $3$ ion $\\mathrm{Na^+}$ ra ngoài và đưa $2$ ion $\\mathrm{K^+}$ vào trong, tốn $1$ phân tử ATP.",
                  "Each cycle of the sodium–potassium pump pushes $3$ $\\mathrm{Na^+}$ ions out and brings $2$ $\\mathrm{K^+}$ ions in, using $1$ ATP molecule."⟩,
    quantity := some ⟨3, 0, ""⟩, sources := [sinh 10] },
  { id := "vc-muoi-sinh-ly", concept := "khuech-tan-tham-thau",
    statement := ⟨"Dung dịch NaCl $0.9\\,\\%$ là đẳng trương với máu, nên hồng cầu không phồng cũng không teo.",
                  "A $0.9\\,\\%$ NaCl solution is isotonic with blood, so red cells neither swell nor shrink."⟩,
    quantity := some ⟨9, -1, "%"⟩, sources := [sinh 8] },
  { id := "vc-nong-do-mau", concept := "khuech-tan-tham-thau",
    statement := ⟨"Máu có nồng độ chất tan khoảng $0.3\\,\\mathrm{mol}$ hạt trên lít (thẩm thấu mol); con số này khớp với NaCl $0.9\\,\\%$ (khoảng $0.154\\,\\mathrm{mol}$ NaCl, phân li thành $2$ ion).",
                  "Blood has a solute concentration of about $0.3\\,\\mathrm{mol}$ of particles per litre (osmolarity); this checks against $0.9\\,\\%$ NaCl (about $0.154\\,\\mathrm{mol}$ NaCl, which splits into $2$ ions)."⟩,
    quantity := some ⟨3, -1, "mol/L"⟩ },
  { id := "vc-khuech-tan", concept := "khuech-tan-tham-thau",
    statement := ⟨"Khuếch tán: chất đi từ nơi nồng độ cao đến nơi nồng độ thấp, không tốn năng lượng.",
                  "Diffusion: a substance moves from high concentration to low concentration, without using energy."⟩,
    sources := [sinh 10] },
  { id := "vc-tham-thau", concept := "khuech-tan-tham-thau",
    statement := ⟨"Thẩm thấu: nước đi qua màng từ nơi nồng độ chất tan thấp đến nơi cao, đến khi hai bên cân bằng.",
                  "Osmosis: water crosses a membrane from low solute concentration to high, until the two sides balance."⟩,
    sources := [sinh 10] }]

def lesson : Option Lesson := some {
  slug := "van-chuyen-qua-mang"
  description := ⟨"Vì sao hồng cầu phồng hay teo trong nước muối: thể tích V/V₀ thay đổi theo nồng độ NaCl qua thẩm thấu.", "Why red cells swell or shrink in salt water: volume V/V₀ changes with NaCl concentration through osmosis."⟩
  lead := ⟨"Truyền dịch nước muối $0.9\\,\\%$ là việc thường gặp ở bệnh viện. Vì sao dung dịch đặc hơn làm hồng cầu teo lại, còn nước cất lại làm nó căng lên đến khi vỡ?", "Saline drips at $0.9\\,\\%$ are routine in hospitals. Why does a saltier solution shrink red blood cells, while pure water swells them until they burst?"⟩
  concepts := ["mang-te-bao", "khuech-tan-tham-thau"]
  core := [
    ⟨"Màng sinh chất bao quanh tế bào và cho một số chất đi qua có chọn lọc; nước đi qua màng bằng **thẩm thấu**.", "The membrane surrounds the cell and lets some substances through selectively; water crosses it by **osmosis**."⟩,
    ⟨"**Khuếch tán** là chất tan đi từ chỗ đông sang chỗ thưa, không tốn năng lượng; **thẩm thấu** là khuếch tán của nước qua màng, từ nơi ít chất tan sang nơi nhiều chất tan hơn.", "**Diffusion** moves solutes from crowded to sparse regions at no energy cost; **osmosis** is water diffusing across a membrane, from fewer solutes toward more."⟩,
    ⟨"Dung dịch **đẳng trương** (NaCl $0.9\\,\\%$) giữ hồng cầu bình thường; dung dịch **nhược trương** làm hồng cầu phồng, dung dịch **ưu trương** làm hồng cầu teo.", "**Isotonic** solution ($0.9\\,\\%$ NaCl) keeps red cells normal; **hypotonic** solution swells them, and **hypertonic** solution shrinks them."⟩,
    ⟨"**Vận chuyển chủ động** đi ngược chiều nồng độ và tốn ATP, như bơm natri–kali đẩy $3$ ion Na⁺ ra và đưa $2$ ion K⁺ vào mỗi chu trình.", "**Active transport** moves substances against the gradient and uses ATP, as the sodium–potassium pump does, pushing $3$ Na⁺ out and bringing $2$ K⁺ in per cycle."⟩]
  sections := [
    { heading := ⟨"Màng: cửa có chọn lọc", "The membrane: a selective gate"⟩, paras := [
      ⟨"Màng sinh chất dày khoảng $10\\,\\mathrm{nm}$, mỏng hơn khoảng $700$ lần so với đường kính $7\\,\\mu\\mathrm{m}$ của một hồng cầu. Màng cho nước và các phân tử nhỏ đi qua, còn ion và phân tử lớn đi qua khó hơn nhiều, nên bên trong tế bào luôn khác bên ngoài.", "The cell membrane is about $10\\,\\mathrm{nm}$ thick, roughly $700$ times thinner than a red cell's $7\\,\\mu\\mathrm{m}$ diameter. It lets water and small molecules through, but ions and large molecules pass with difficulty, so the inside stays different from the outside."⟩] },
    { heading := ⟨"Hồng cầu trong nước muối: công thức và ví dụ", "Red cells in salt water: the formula and an example"⟩, paras := [
      ⟨"Mô hình giả định $60\\,\\%$ thể tích hồng cầu là phần nước đáp ứng thẩm thấu, còn $40\\,\\%$ không đổi. Gọi $c$ là nồng độ NaCl của dung dịch ngoài, tính bằng $\\%$, và $V/V_0$ là thể tích hồng cầu so với lúc đầu, tính bằng $\\%$:", "The model assumes $60\\,\\%$ of the red cell's volume is water that responds to osmosis and $40\\,\\%$ does not change. Let $c$ be the outside NaCl concentration in $\\%$ and $V/V_0$ the cell's volume relative to its start, in $\\%$:"⟩,
      ⟨"$\\dfrac{V}{V_0} = 40 + \\dfrac{60 \\times 0.9}{c} = 40 + \\dfrac{54}{c}$", "$\\dfrac{V}{V_0} = 40 + \\dfrac{60 \\times 0.9}{c} = 40 + \\dfrac{54}{c}$"⟩,
      ⟨"Với $c = 1.8\\,\\%$ (dung dịch đậm gấp đôi đẳng trương): $\\dfrac{V}{V_0} = 40 + \\dfrac{54}{1.8} = 40 + 30 = 70\\,\\%$, nghĩa là hồng cầu teo còn $70\\,\\%$ thể tích ban đầu. Mô hình giả định nước cân bằng ngay, bên trong tương ứng $0.9\\,\\%$ và hồng cầu là quả cầu. Thực tế hồng cầu là đĩa lõm, và dưới khoảng $0.5\\,\\%$ tế bào thật bắt đầu vỡ, nên thanh trượt bắt đầu từ $0.6\\,\\%$.", "With $c = 1.8\\,\\%$ (twice isotonic): $\\dfrac{V}{V_0} = 40 + \\dfrac{54}{1.8} = 40 + 30 = 70\\,\\%$, so the cell shrinks to $70\\,\\%$ of its starting volume. The model assumes water equilibrates at once, the inside matches $0.9\\,\\%$, and the cell is a sphere. Real red cells are dished discs, and below about $0.5\\,\\%$ real cells begin to burst, so the slider starts at $0.6\\,\\%$."⟩] },
    { heading := ⟨"Ba môi trường: nhược trương, đẳng trương, ưu trương", "Three environments: hypotonic, isotonic, hypertonic"⟩, paras := [
      ⟨"Khi rau héo được ngâm vào nước sạch, nước đi vào tế bào rau vì bên trong đặc hơn; khi ngâm vào muối, nước đi ra và rau teo lại. Cùng một nguyên lí cho hồng cầu.", "When wilted vegetables soak in clean water, water enters because the inside is more concentrated; in salt, water leaves and the leaves shrink. The same principle applies to red cells."⟩],
      table := some {
        caption := ⟨"Hồng cầu trong ba môi trường", "Red cells in three environments"⟩
        header := [⟨"Môi trường", "Environment"⟩, ⟨"So với bên trong tế bào", "Compared with the cell's inside"⟩, ⟨"Hồng cầu", "Red cell"⟩]
        rows := [
          [⟨"Nhược trương (nước cất)", "Hypotonic (pure water)"⟩, ⟨"Ít chất tan hơn", "Fewer solutes"⟩, ⟨"Phồng, có thể vỡ", "Swells, may burst"⟩],
          [⟨"Đẳng trương (NaCl $0.9\\,\\%$)", "Isotonic ($0.9\\,\\%$ NaCl)"⟩, ⟨"Bằng nhau", "Equal"⟩, ⟨"Bình thường", "Normal"⟩],
          [⟨"Ưu trương (NaCl $3\\,\\%$)", "Hypertonic ($3\\,\\%$ NaCl)"⟩, ⟨"Nhiều chất tan hơn", "More solutes"⟩, ⟨"Teo lại", "Shrinks"⟩]
        ]
      } },
    { heading := ⟨"Ngược dòng: bơm natri–kali", "Against the gradient: the sodium–potassium pump"⟩, paras := [
      ⟨"Khuếch tán và thẩm thấu không cần năng lượng vì chúng đi theo chiều nồng độ giảm. Bơm natri–kali thì khác: mỗi chu trình đẩy $3$ ion Na⁺ ra ngoài và đưa $2$ ion K⁺ vào trong, ngược chiều nồng độ, và tốn $1$ phân tử ATP. Năng lượng lấy từ phản ứng thủy phân ATP.", "Diffusion and osmosis need no energy because they follow the concentration gradient. The sodium–potassium pump does not: each cycle pushes $3$ Na⁺ out and brings $2$ K⁺ in, against the gradient, using $1$ ATP. The energy comes from ATP hydrolysis."⟩] }]
  confusions := [
    ⟨"Nước không đi về phía loãng hơn; nó đi về phía có nhiều chất tan hơn (ưu trương).", "Water does not move toward the more dilute side; it moves toward the side with more solute."⟩,
    ⟨"Khuếch tán không dừng khi nồng độ bằng nhau: các phân tử vẫn chuyển động, chỉ là không còn dòng thực.", "Diffusion does not stop when concentrations are equal: molecules keep moving, but there is no net flow."⟩,
    ⟨"Truyền nước muối $0.9\\,\\%$ là để bù nước và muối; nồng độ $0.9\\,\\%$ được chọn để hồng cầu không phồng hay teo.", "A $0.9\\,\\%$ saline drip replaces water and salt; the $0.9\\,\\%$ strength is chosen so that red cells neither swell nor shrink."⟩]
  selfCheck := [
    { q := ⟨"Vì sao rau héo ngâm vào nước sạch lại tươi lên?", "Why do wilted vegetables perk up when soaked in clean water?"⟩, a := ⟨"Bên trong tế bào rau đặc hơn nước sạch, nên nước đi vào trong và tế bào căng lên.", "The cell's inside is more concentrated than clean water, so water enters and the cells swell back up."⟩ },
    { q := ⟨"Theo công thức, hồng cầu trong dung dịch NaCl $3\\,\\%$ còn bao nhiêu phần trăm thể tích?", "Using the formula, what percentage of its volume does a red cell keep in $3\\,\\%$ NaCl?"⟩, a := ⟨"$\\dfrac{V}{V_0} = 40 + \\dfrac{54}{3} = 40 + 18 = 58\\,\\%$, tức teo còn khoảng $58\\,\\%$ thể tích.", "$\\dfrac{V}{V_0} = 40 + \\dfrac{54}{3} = 40 + 18 = 58\\,\\%$, so it shrinks to about $58\\,\\%$ of its volume."⟩ },
    { q := ⟨"Khuếch tán có cần ATP không?", "Does diffusion need ATP?"⟩, a := ⟨"Không. Khuếch tán đi theo chiều nồng độ giảm nên không tốn năng lượng; chỉ vận chuyển chủ động mới cần ATP.", "No. Diffusion follows the falling concentration gradient and costs no energy; only active transport needs ATP."⟩ }]
  scene := {
    alt := ⟨"Hồng cầu hình cầu trong bể nước muối, thể tích đổi theo nồng độ NaCl; đồ thị V/V₀ theo c bên cạnh.", "A red cell sphere in a salt bath changes volume with NaCl concentration; a graph of V/V₀ against c sits beside it."⟩
    altLong := ⟨"Quả cầu hồng nở to hoặc co nhỏ khi nồng độ muối thay đổi, vòng trắng đánh dấu cỡ ban đầu. Đồ thị V/V₀ = 40 + 54/c từ $0.6\\,\\%$ đến $3\\,\\%$ chỉ điểm đang chọn.", "A pink sphere swells or shrinks as salt changes, with white rings marking the start size. A graph of V/V₀ = 40 + 54/c from 0.6 % to 3 % marks the chosen point."⟩
    caption := ⟨"Kéo $c$ từ $0.6$ đến $3\\,\\%$ để xem thể tích hồng cầu đổi; ví dụ $c = 1.8\\,\\%$ cho $70\\,\\%$. Công thức $V/V_0 = 40 + 54/c$ là mô hình đơn giản; tốc độ và hình dạng chỉ minh họa.", "Drag $c$ from $0.6$ to $3\\,\\%$ to see the cell's volume change; example $c = 1.8\\,\\%$ gives $70\\,\\%$. The formula $V/V_0 = 40 + 54/c$ is a simplified model; speed and shape are illustrative."⟩
    labels := [⟨"first", ⟨"NaCl (%)", "NaCl (%)"⟩⟩, ⟨"result", ⟨"V/V₀ (%)", "V/V₀ (%)"⟩⟩]
  }
}
end Knowledge.Data.VanChuyenQuaMang
