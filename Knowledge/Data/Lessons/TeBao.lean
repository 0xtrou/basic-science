import Knowledge.Basic
namespace Knowledge.Data.TeBao
open Knowledge

/-- Facts of lesson `te-bao`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "tb-don-vi", concept := "te-bao",
    statement := ⟨"Tế bào là đơn vị cấu tạo và chức năng cơ bản của mọi cơ thể sống.",
                  "The cell is the basic unit of structure and function of every living thing."⟩,
    sources := [{ subject := .sinh, lop := 6 }, { subject := .sinh, lop := 8 }, { subject := .sinh, lop := 10 }] },
  { id := "tb-hooke", concept := "te-bao",
    statement := ⟨"Năm 1665, Rô-bơ Húc (Hooke) nhìn lát mỏng vỏ cây bần dưới kính hiển vi và gọi các ô nhỏ đó là \"tế bào\".",
                  "In 1665 Robert Hooke looked at a thin slice of cork under a microscope and called the tiny boxes \"cells\"."⟩,
    sources := [{ subject := .sinh, lop := 6 }] },
  { id := "tb-ba-phan", concept := "te-bao",
    statement := ⟨"Một tế bào gồm màng sinh chất, chất tế bào và nhân (tế bào nhân sơ thì chỉ có vùng nhân).",
                  "A cell has a cell membrane, cytoplasm and a nucleus (a prokaryotic cell has only a nuclear region)."⟩,
    sources := [{ subject := .sinh, lop := 6 }, { subject := .sinh, lop := 8 }] },
  { id := "tb-nhan-so-thuc", concept := "te-bao",
    statement := ⟨"Tế bào nhân sơ (vi khuẩn) chưa có màng nhân, ADN nằm trong vùng nhân; tế bào nhân thực (động vật, thực vật, nấm) có nhân với màng nhân bao quanh và nhiều bào quan, và thường lớn hơn nhiều.",
                  "A prokaryotic cell (bacteria) has no nuclear membrane, its DNA lies in a nuclear region; a eukaryotic cell (animals, plants, fungi) has a nucleus wrapped in a membrane, many organelles, and is usually much larger."⟩,
    sources := [{ subject := .sinh, lop := 10 }] },
  { id := "tb-thuc-vat", concept := "te-bao",
    statement := ⟨"Tế bào thực vật thường có thêm thành tế bào (xenlulôzơ), lục lạp và không bào lớn; tế bào động vật thường không có những thứ này.",
                  "A plant cell usually also has a cell wall (cellulose), chloroplasts and a large vacuole; an animal cell usually has none of these."⟩,
    sources := [{ subject := .sinh, lop := 6 }] },
  { id := "bq-nhan", concept := "bao-quan",
    statement := ⟨"Nhân chứa ADN và điều khiển hoạt động của tế bào.",
                  "The nucleus holds the DNA and directs the cell's activities."⟩,
    sources := [{ subject := .sinh, lop := 10 }] },
  { id := "bq-ti-the", concept := "bao-quan",
    statement := ⟨"Ti thể là nơi hô hấp tế bào: giải phóng năng lượng từ chất dinh dưỡng và tích trữ vào ATP, phân tử mang năng lượng mà tế bào dùng được.",
                  "Mitochondria carry out cellular respiration: they release energy from nutrients and store it in ATP, a molecule that carries energy the cell can use."⟩,
    sources := [{ subject := .sinh, lop := 10 }] },
  { id := "bq-luc-lap", concept := "bao-quan",
    statement := ⟨"Lục lạp chỉ có ở tế bào thực vật (và tảo), chứa diệp lục và là nơi quang hợp.",
                  "Chloroplasts exist only in plant cells (and algae), contain chlorophyll and are where photosynthesis happens."⟩,
    sources := [{ subject := .sinh, lop := 10 }] },
  { id := "bq-ribosom", concept := "bao-quan",
    statement := ⟨"Ribôxôm là nơi tổng hợp prôtêin.",
                  "Ribosomes are where proteins are made."⟩,
    sources := [{ subject := .sinh, lop := 10 }] }
]

/-- Lesson `te-bao` (Bài 12, môn Sinh học, giai đoạn 2). -/
def lesson : Option Lesson := some {
  slug := "te-bao"
  description := ⟨"Khuếch tán và giới hạn kích thước tế bào. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Diffusion and cell size constraints. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Nếu ba trục độc lập có cùng hệ số khuếch tán, tổng bình phương độ dời trung bình là gì?", "For three independent axes of equal diffusivity, find mean squared radial displacement."⟩
  concepts := ["te-bao", "bao-quan"]
  core := [
    ⟨"Xét chuyển động khuếch tán tự do một chiều không có dòng trôi. Bảo toàn số hạt kết hợp với định luật Fick cho phương trình khuếch tán khi hệ số khuếch tán không đổi.", "Consider free one-dimensional diffusion without drift. Particle conservation and Fick’s law yield the diffusion equation for constant diffusivity."⟩,
    ⟨"$J=-D\\partial_x c,\\quad\\partial_t c=D\\partial_x^2c$", "$J=-D\\partial_x c,\\quad\\partial_t c=D\\partial_x^2c$"⟩,
    ⟨"$\\langle(\\Delta x)^2\\rangle=2Dt,\\quad t=\\frac{L^2}{2D}$", "$\\langle(\\Delta x)^2\\rangle=2Dt,\\quad t=\\frac{L^2}{2D}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Phương sai và gradient", "**Prerequisites** · Variance and gradients"⟩, ⟨"Chuyển động ngẫu nhiên khiến độ dời trung bình có thể bằng không dù đám hạt lan rộng.", "Random walkers can have zero mean displacement while spreading apart."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$D$ là hệ số khuếch tán. $c$ là nồng độ hạt.", "$D$ denotes diffusion coefficient. $c$ denotes particle concentration."⟩,
      ⟨"$\\partial_t c=-\\partial_x J$", "$\\partial_t c=-\\partial_x J$"⟩,
      ⟨"Độ dời căn quân phương đặc trưng cho phân bố, không phải thời điểm mọi phân tử tới đích. Trong tế bào, màng và bào quan thay đổi điều kiện biên.", "Root mean square displacement characterizes a distribution rather than an arrival deadline. Membranes and organelles alter boundary conditions in cells."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$L=10\\,\\mathrm{\\mu m},\\ D=50\\,\\mathrm{\\mu m^2/s}$", "$L=10\\,\\mathrm{\\mu m},\\ D=50\\,\\mathrm{\\mu m^2/s}$"⟩,
      ⟨"$t=\\frac{10^2}{2(50)}\\,\\mathrm s=1\\,\\mathrm s$", "$t=\\frac{10^2}{2(50)}\\,\\mathrm s=1\\,\\mathrm s$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Một giọt màu thực phẩm trong nước đứng yên lan dần do chuyển động phân tử. Nếu chỉ có khuếch tán, đi xa gấp đôi cần thời gian đặc trưng gấp bốn. Khuấy tạo dòng nên màu lan nhanh hơn.", "Food colouring spreads through still water by molecular motion. With diffusion alone, twice the distance takes four times as long. Stirring speeds mixing by moving the water itself."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Liên hệ chuyển động Brown với khuếch tán và các đại lượng phân tử.", "Connects Brownian motion to diffusion and molecular quantities."⟩] }]
  confusions := [⟨"Không đồng nhất trung bình độ dời với căn của trung bình bình phương độ dời.", "Mean displacement and root mean square displacement are different observables."⟩]
  selfCheck := [
    { q := ⟨"Nếu ba trục độc lập có cùng hệ số khuếch tán, tổng bình phương độ dời trung bình là gì?", "For three independent axes of equal diffusivity, find mean squared radial displacement."⟩, a := ⟨"$\\langle r^2\\rangle=3(2Dt)=6Dt$", "$\\langle r^2\\rangle=3(2Dt)=6Dt$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$t(2L)/t(L)=2^2$", "$t(2L)/t(L)=2^2$"⟩ }]
  scene := {
    alt := ⟨"Tế bào 3D cắt một góc: màng, nhân, ti thể, ribôxôm. Có thể chọn tế bào động vật hoặc thực vật.",
           "A cut-away 3D cell with membrane, nucleus, mitochondria and ribosomes. You can choose an animal or a plant cell."⟩
    altLong := ⟨"Tế bào được cắt một góc để thấy bên trong. Nhân màu tím ở giữa, các ti thể màu đỏ và ribôxôm màu vàng rải quanh nhân. Tế bào thực vật có thêm thành tế bào màu xanh lá, lục lạp và không bào lớn màu xanh nhạt.",
               "The cell is cut away to show the inside. The purple nucleus sits in the middle, with red mitochondria and yellow ribosomes around it. A plant cell also has a green cell wall, green chloroplasts and a large pale-blue vacuole."⟩
    caption := ⟨"Hình minh họa, không đúng tỉ lệ thật. Chọn tế bào động vật hoặc thực vật, rồi chọn một bộ phận để xem nó làm gì.",
               "An illustration, not to scale. Choose an animal or plant cell, then pick a part to see what it does."⟩
    data := []
    labels := [
      { key := "kind-label", text := ⟨"Loại tế bào", "Cell type"⟩ },
      { key := "kind-animal", text := ⟨"Động vật", "Animal"⟩ },
      { key := "kind-plant", text := ⟨"Thực vật", "Plant"⟩ },
      { key := "part-label", text := ⟨"Xem bộ phận", "Look at"⟩ },
      { key := "part-none", text := ⟨"Tất cả", "All"⟩ },
      { key := "part-membrane", text := ⟨"Màng sinh chất", "Cell membrane"⟩ },
      { key := "part-nucleus", text := ⟨"Nhân", "Nucleus"⟩ },
      { key := "part-mito", text := ⟨"Ti thể", "Mitochondria"⟩ },
      { key := "part-chloro", text := ⟨"Lục lạp", "Chloroplasts"⟩ },
      { key := "part-ribo", text := ⟨"Ribôxôm", "Ribosomes"⟩ },
      { key := "part-wall", text := ⟨"Thành tế bào", "Cell wall"⟩ },
      { key := "ro-part", text := ⟨"Bộ phận", "Part"⟩ },
      { key := "ro-desc", text := ⟨"Làm gì", "What it does"⟩ },
      { key := "desc-none", text := ⟨"Kéo để xoay tế bào, rồi chọn một bộ phận.", "Drag to turn the cell, then pick a part."⟩ },
      { key := "desc-membrane", text := ⟨"Màng mỏng bao quanh, kiểm soát chất đi vào và đi ra.", "A thin skin around the cell that controls what goes in and out."⟩ },
      { key := "desc-nucleus", text := ⟨"Chứa ADN và điều khiển hoạt động của tế bào.", "Holds the DNA and directs the cell."⟩ },
      { key := "desc-mito", text := ⟨"Nơi hô hấp tế bào: giải phóng năng lượng từ chất dinh dưỡng và tích trữ trong ATP.", "Where cellular respiration releases energy from nutrients and stores it in ATP."⟩ },
      { key := "desc-chloro", text := ⟨"Chứa diệp lục, nơi quang hợp (chỉ có ở thực vật).", "Contain chlorophyll, where photosynthesis happens (plants only)."⟩ },
      { key := "desc-ribo", text := ⟨"Những hạt nhỏ tổng hợp prôtêin.", "Tiny grains that make proteins."⟩ },
      { key := "desc-wall", text := ⟨"Lớp vỏ cứng ngoài màng, giữ hình dạng tế bào (chỉ có ở thực vật).", "A tough layer outside the membrane that keeps the cell's shape (plants only)."⟩ },
      { key := "desc-missing", text := ⟨"Bộ phận này không có ở tế bào động vật.", "Animal cells do not have this part."⟩ }
    ]
  }
}

end Knowledge.Data.TeBao
