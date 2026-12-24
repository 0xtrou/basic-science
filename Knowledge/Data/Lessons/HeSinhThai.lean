import Knowledge.Basic
namespace Knowledge.Data.HeSinhThai
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

/-- Facts of lesson `he-sinh-thai`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "st-thanh-phan", concept := "he-sinh-thai",
    statement := ⟨"Hệ sinh thái gồm sinh vật sản xuất (thực vật quang hợp), sinh vật tiêu thụ (động vật), sinh vật phân giải (vi khuẩn, nấm) và môi trường vô sinh.",
                  "An ecosystem consists of producers (photosynthetic plants), consumers (animals), decomposers (bacteria and fungi) and the non-living environment."⟩,
    sources := [sinh 9] },
  { id := "st-10-phan-tram", concept := "nang-luong-sinh-thai",
    statement := ⟨"Chỉ khoảng $10\\%$ năng lượng của một bậc dinh dưỡng được truyền lên bậc kế tiếp; phần còn lại mất đi làm nhiệt hô hấp hoặc chưa được ăn.",
                  "Only about $10\\%$ of the energy at one feeding level passes to the next level; the rest is lost as respiratory heat or is never eaten."⟩,
    quantity := some ⟨10, 0, "%"⟩,
    sources := [ext "Pauly, D. and Christensen, V. (1995). Primary production required to sustain global fisheries. Nature 374, 255-257."] },
  { id := "st-so-bac", concept := "nang-luong-sinh-thai",
    statement := ⟨"Vì vậy chuỗi thức ăn thường chỉ có $4$ đến $5$ bậc.",
                  "As a result, food chains usually have only $4$ to $5$ levels."⟩,
    quantity := some ⟨5, 0, ""⟩,
    sources := [sinh 9] },
  { id := "st-hien-qua", concept := "nang-luong-sinh-thai",
    statement := ⟨"Một chuỗi thức ăn trên cạn gồm cỏ → châu chấu → ếch → rắn → diều hâu.",
                  "A terrestrial food chain runs grass → grasshopper → frog → snake → hawk."⟩,
    quantity := some ⟨5, 0, ""⟩,
    sources := [sinh 9] },
  { id := "st-tang-truong-k", concept := "quan-the-sinh-vat",
    statement := ⟨"Quần thể tăng nhanh lúc đầu rồi chậm lại và dừng ở sức chứa môi trường $K$: $\\dfrac{dN}{dt} = rN\\left(1 - \\dfrac{N}{K}\\right)$.",
                  "A population grows fast at first, then slows and stops at the environment's carrying capacity $K$: $\\dfrac{dN}{dt} = rN\\left(1 - \\dfrac{N}{K}\\right)$."⟩,
    sources := [ext "Verhulst, P.-F. (1838). Notice sur la loi que la population poursuit dans son accroissement. Correspondance mathematique et physique 10, 113-121."] },
  { id := "st-moi-san", concept := "quan-the-sinh-vat",
    statement := ⟨"Số lượng thú ăn thịt và con mồi dao động tuần hoàn: con mồi nhiều thì thú săn tăng, rồi con mồi giảm, thú săn giảm theo (mô hình Lốt-ka – Vôn-te-ra).",
                  "Predator and prey numbers rise and fall in cycles: when prey is plentiful predators increase, then prey declines and predators follow (the Lotka–Volterra model)."⟩,
    sources := [ext "Lotka, A. J. (1925). Elements of Physical Biology. Williams and Wilkins; Volterra, V. (1926). Fluctuations in the abundance of a species considered mathematically. Nature 118, 558-560."] }]

def lesson : Option Lesson := some {
  slug := "he-sinh-thai"
  description := ⟨"Năng lượng giảm khoảng 10 phần trăm qua mỗi bậc dinh dưỡng, nên tháp năng lượng và số bậc của chuỗi thức ăn có giới hạn.", "Energy drops by roughly 10 percent at each feeding level, which shapes the energy pyramid and limits how long food chains are."⟩
  lead := ⟨"Một khu rừng có rất nhiều cỏ và cây, nhưng số hổ hay diều hâu ít hơn hẳn. Vì sao mỗi bậc dinh dưỡng chỉ giữ lại được một phần nhỏ năng lượng của bậc bên dưới?", "A forest holds far more grass and trees than tigers or hawks. Why does each feeding level keep only a small share of the energy from the level below?"⟩
  concepts := ["he-sinh-thai", "nang-luong-sinh-thai", "quan-the-sinh-vat"]
  core := [
    ⟨"Hệ sinh thái gồm quần xã sinh vật và môi trường vô sinh: thực vật quang hợp, động vật tiêu thụ, vi khuẩn và nấm phân giải.", "An ecosystem is a community of organisms plus its non-living surroundings: plants photosynthesise, animals consume, and bacteria and fungi decompose."⟩,
    ⟨"Năng lượng đi một chiều qua chuỗi thức ăn và hao hụt lớn ở mỗi bậc: chỉ khoảng $10\\%$ được truyền lên, nên tháp năng lượng thu hẹp dần.", "Energy flows one way through a food chain and is largely lost at each level: only about $10\\%$ passes up, so the pyramid narrows."⟩,
    ⟨"Vì vậy chuỗi thức ăn thường chỉ có $4$ đến $5$ bậc; vật chất thì quay vòng còn năng lượng thì không.", "Because of this, food chains usually have only $4$ to $5$ levels; matter cycles, but energy does not."⟩,
    ⟨"Quần thể tăng theo đường chữ S: nhanh lúc đầu rồi chững lại ở sức chứa $K$ của môi trường.", "Populations grow in an S-shaped curve: fast at first, then levelling off at the environment's carrying capacity $K$."⟩]
  sections := [
    { heading := ⟨"Tháp năng lượng của chuỗi thức ăn", "The energy pyramid of a food chain"⟩, paras := [
      ⟨"Giả sử cỏ tích lũy $10\\,000\\,\\mathrm{kcal}$ và mỗi lần truyền năng lượng đạt hiệu suất $e\\%$. Cỏ là bậc $1$, nên năng lượng ở bậc $4$, sau ba lần truyền, là:", "Suppose grass stores $10\\,000\\,\\mathrm{kcal}$ and each transfer has efficiency $e\\%$. Grass is level $1$, so the energy at level $4$, after three transfers, is:"⟩,
      ⟨"$E_4 = 10\\,000 \\left(\\dfrac{e}{100}\\right)^3$", "$E_4 = 10\\,000 \\left(\\dfrac{e}{100}\\right)^3$"⟩,
      ⟨"Trong đó $E_4$ là năng lượng ở bậc $4$ ($\\mathrm{kcal}$) và $e$ là hiệu suất truyền (phần trăm). Mô hình giả định mọi bậc có cùng hiệu suất; trong thực tế hiệu suất dao động khoảng $5$ đến $20\\%$.", "Here $E_4$ is the energy at level $4$ ($\\mathrm{kcal}$) and $e$ is the transfer efficiency (percent). The model assumes every level has the same efficiency; in reality efficiency varies, roughly from $5$ to $20\\%$."⟩,
      ⟨"Ví dụ: với $e = 10$, $E_4 = 10\\,000 \\times (0.1)^3 = 10\\,\\mathrm{kcal}$. Các bậc trung gian có $1\\,000$ kcal ở bậc $2$ và $100$ kcal ở bậc $3$.", "Example: with $e = 10$, $E_4 = 10\\,000 \\times (0.1)^3 = 10\\,\\mathrm{kcal}$. The intermediate levels hold $1\\,000\\,\\mathrm{kcal}$ at level $2$ and $100\\,\\mathrm{kcal}$ at level $3$."⟩] },
    { heading := ⟨"Chuỗi và lưới thức ăn", "Chains and webs"⟩, paras := [
      ⟨"Cỏ → châu chấu → ếch → rắn → diều hâu là một chuỗi thức ăn trên cạn gồm năm loài. Trong thực tế các chuỗi nối với nhau thành lưới, nhưng vẫn theo cùng một quy luật: năng lượng xuất phát từ thực vật, đi lên các bậc sau và hao hụt dần (xem [bảo toàn năng lượng](lesson:nang-luong)). Sinh vật phân giải trả chất khoáng về đất để cây dùng lại.", "Grass → grasshopper → frog → snake → hawk is a terrestrial chain of five species. In reality chains link into webs, but they follow the same rule: energy starts in plants, climbs the levels and shrinks at each step (see [conservation of energy](lesson:nang-luong)). Decomposers return minerals to the soil for plants to reuse."⟩] },
    { heading := ⟨"Quần thể không tăng mãi", "Populations do not grow forever"⟩, paras := [
      ⟨"Quần thể tăng theo mô hình logistic: $\\dfrac{dN}{dt} = rN\\left(1 - \\dfrac{N}{K}\\right)$, với $N$ là số cá thể, $r$ là tốc độ tăng và $K$ là sức chứa. Khi $N$ còn nhỏ, tốc độ tăng gần như tỉ lệ với $N$; khi $N$ tiến gần $K$, thừa số $1 - N/K$ tiến về $0$ và quần thể dừng ở $K$.", "A population follows the logistic model $\\dfrac{dN}{dt} = rN\\left(1 - \\dfrac{N}{K}\\right)$, where $N$ is the number of individuals, $r$ the growth rate and $K$ the carrying capacity. While $N$ is small, growth is roughly proportional to $N$; as $N$ nears $K$, the factor $1 - N/K$ goes to $0$ and the population levels off at $K$."⟩,
      ⟨"Mô hình giả định môi trường có sức chứa cố định và các cá thể giống nhau; tốc độ tăng nhanh nhất khi $N$ bằng nửa $K$.", "The model assumes a fixed carrying capacity and identical individuals; growth is fastest when $N$ is half of $K$."⟩] },
    { heading := ⟨"Thú săn và con mồi", "Predators and prey"⟩, paras := [
      ⟨"Khi con mồi nhiều, thú săn có đủ thức ăn và tăng lên. Khi thú săn đông, con mồi bị ăn nhiều hơn và giảm; khi con mồi ít, thú săn thiếu ăn và cũng giảm. Vòng này lặp lại theo chu kì, như mô hình Lốt-ka – Vôn-te-ra mô tả. Nếu mất một mắt xích, cân bằng của cả hệ có thể bị phá vỡ.", "When prey is plentiful, predators have enough food and increase. When predators are numerous, prey is eaten faster and declines; when prey is scarce, predators starve and decline too. The cycle repeats, as the Lotka–Volterra model describes. Losing one link can upset the balance of the whole system."⟩] },
    { heading := ⟨"Con người trong hệ sinh thái", "People in the ecosystem"⟩, paras := [
      ⟨"Con người cũng là một bậc trong hệ sinh thái. Ăn thực vật nhận được năng lượng đã qua ít lần truyền hơn so với ăn thịt, nên bữa ăn từ thực vật thường tiết kiệm năng lượng hơn. Năng lượng từ thức ăn được giải phóng khi [tế bào](lesson:te-bao) đốt chất hữu cơ, phần lớn thoát ra dưới dạng nhiệt.", "People are also one level in the ecosystem. Eating plants draws on energy that has passed through fewer transfers than eating meat, so a plant-based meal usually costs less energy. Energy from food is released when [cells](lesson:te-bao) burn organic fuel, and much of it leaves as heat."⟩] }]
  confusions := [
    ⟨"Năng lượng đi một chiều và thoát dần thành nhiệt, còn chất dinh dưỡng và khoáng thì quay vòng.", "Energy flows one way and leaks out as heat, while nutrients and minerals cycle."⟩,
    ⟨"Chuỗi thức ăn ngắn không phải vì loài mạnh ăn loài yếu; lí do là năng lượng cạn dần qua từng bậc.", "Chains are short not because strong animals eat weak ones, but because energy runs out level by level."⟩,
    ⟨"Diệt thú săn không làm con mồi tăng mãi: thức ăn của con mồi vẫn có giới hạn.", "Removing predators does not let prey grow without limit: prey's own food is still limited."⟩]
  selfCheck := [
    { q := ⟨"Cỏ có $20\\,000\\,\\mathrm{kcal}$ và hiệu suất $10\\%$. Ếch ở bậc mấy, và nhận bao nhiêu kcal?", "Grass holds $20\\,000\\,\\mathrm{kcal}$ and efficiency is $10\\%$. Which level is the frog on, and how many kcal does it get?"⟩,
      a := ⟨"Cỏ là bậc $1$, châu chấu bậc $2$, ếch bậc $3$: $20\\,000 \\times 0.1^2 = 200\\,\\mathrm{kcal}$.", "Grass is level $1$, the grasshopper level $2$, the frog level $3$: $20\\,000 \\times 0.1^2 = 200\\,\\mathrm{kcal}$."⟩ },
    { q := ⟨"Quần thể đã ở sức chứa $K$ thì tốc độ tăng $dN/dt$ bằng bao nhiêu?", "When a population is at carrying capacity $K$, what is its growth rate $dN/dt$?"⟩,
      a := ⟨"Với $N = K$, $1 - N/K = 0$, nên $dN/dt = 0$: quần thể không tăng thêm.", "With $N = K$, $1 - N/K = 0$, so $dN/dt = 0$: the population stops growing."⟩ },
    { q := ⟨"Vì sao chuỗi thức ăn hiếm khi dài hơn $5$ bậc?", "Why do food chains rarely extend beyond $5$ levels?"⟩,
      a := ⟨"Với hiệu suất $10\\%$, năng lượng ở bậc $5$ chỉ còn $10\\,000 \\times 0.1^4 = 1\\,\\mathrm{kcal}$; bậc thứ $6$ chỉ còn khoảng $0.1\\,\\mathrm{kcal}$, quá ít để nuôi thêm một bậc.", "At $10\\%$ efficiency, level $5$ keeps only $10\\,000 \\times 0.1^4 = 1\\,\\mathrm{kcal}$; a sixth level would get about $0.1\\,\\mathrm{kcal}$, too little to support another level."⟩ }]
  scene := {
    alt := ⟨"Tháp năng lượng bốn tầng từ thực vật đến động vật ăn thịt, và đồ thị E₄ theo hiệu suất truyền.", "A four-tier energy pyramid from plants to top predators, with a graph of E₄ against transfer efficiency."⟩
    altLong := ⟨"Bốn khối xếp chồng từ thực vật ở đáy đến động vật ăn thịt ở đỉnh, chiều rộng mỗi khối co lại theo năng lượng. Đồ thị đường cong cho E₄ (kcal) theo hiệu suất e từ 5 đến 20 %, với điểm đánh dấu tại giá trị đang chọn.", "Four stacked blocks rise from plants at the base to top predators at the top, each narrowing with its energy. A curve plots E₄ (kcal) against efficiency e from 5 to 20 %, with a marker at the chosen value."⟩
    caption := ⟨"Kéo hiệu suất $e$ từ $5$ đến $20\\%$ để thấy $E_4 = 10\\,000\\,(e/100)^3$ đổi: ở $10\\%$ còn $10\\,\\mathrm{kcal}$ ở bậc $4$, ở $20\\%$ còn $80\\,\\mathrm{kcal}$. Các tầng có chiều cao bằng nhau, nhưng chiều rộng theo căn bậc ba năng lượng nên hình không cho thấy đúng độ chênh lệch. Hình không theo tỉ lệ.", "Drag the efficiency $e$ from $5$ to $20\\%$ to see $E_4 = 10\\,000\\,(e/100)^3$ change: at $10\\%$ level $4$ keeps $10\\,\\mathrm{kcal}$, at $20\\%$ it keeps $80\\,\\mathrm{kcal}$. The tiers are equally tall, but their width follows the cube root of energy, so the drawing does not show the true gap. The drawing is not to scale."⟩
    labels := [⟨"first", ⟨"Hiệu suất (%)", "Efficiency (%)"⟩⟩, ⟨"result", ⟨"E₄ (kcal)", "E₄ (kcal)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.HeSinhThai
