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
  description := ⟨"Tế bào là đơn vị cơ bản của sự sống, gồm màng, chất tế bào và nhân. Xoay mô hình 3D và xem từng bào quan.",
                  "The cell is the basic unit of life: a membrane, cytoplasm and a nucleus. Turn the 3D model and see each organelle."⟩
  lead := ⟨"Bạn, con mèo bên cửa sổ và chậu hoa trên bàn đều được xây nên từ hàng nghìn tỉ “viên gạch sống” nhỏ bé gọi là tế bào.",
           "You, the cat by the window and the potted flower on the table are all built from trillions of tiny living “bricks” called cells."⟩
  concepts := ["te-bao", "bao-quan"]
  core := [
    ⟨"Tế bào là đơn vị cấu tạo và chức năng cơ bản của mọi cơ thể sống, gồm màng sinh chất, chất tế bào và vùng chứa ADN (ở tế bào nhân thực là nhân có màng bao).",
     "The cell is the basic unit of structure and function of all living things, built from a cell membrane, cytoplasm and a DNA region (a membrane-bound nucleus in eukaryotes)."⟩,
    ⟨"Tế bào nhân sơ (như vi khuẩn) chưa có màng nhân; tế bào nhân thực (động vật, thực vật, nấm) có nhân riêng và nhiều bào quan.",
     "Prokaryotic cells (such as bacteria) lack a nuclear membrane; eukaryotic cells (animals, plants, fungi) have a true nucleus and many organelles."⟩,
    ⟨"Mỗi bào quan giữ một việc riêng: nhân chứa ADN, ti thể hô hấp giải phóng năng lượng vào $\\mathrm{ATP}$, ribôxôm tổng hợp prôtêin.",
     "Each organelle has a dedicated job: the nucleus holds DNA, mitochondria carry out respiration to store energy in $\\mathrm{ATP}$, and ribosomes build proteins."⟩,
    ⟨"Tế bào luôn rất nhỏ (cỡ $10\\,\\mu\\mathrm{m} = 10^{-5}\\,\\mathrm{m}$) để giữ tỉ số diện tích trên thể tích $\\frac{S}{V} = \\frac{3}{r}$ đủ lớn giúp trao đổi chất nhanh.",
     "Cells stay microscopic (around $10\\,\\mu\\mathrm{m} = 10^{-5}\\,\\mathrm{m}$) so their surface-to-volume ratio $\\frac{S}{V} = \\frac{3}{r}$ stays large enough for fast nutrient exchange."⟩
  ]
  sections := [
    { heading := ⟨"Tế bào là gì?", "What is a cell?"⟩
      paras := [
        ⟨"**Tế bào** là đơn vị cấu tạo và chức năng cơ bản của mọi sinh vật. Cơ thể người trưởng thành có khoảng $3 \\times 10^{13}$ (hàng chục nghìn tỉ) tế bào phối hợp nhịp nhàng với nhau.",
         "The **cell** is the basic structural and functional unit of every organism. An adult human body is made of roughly $3 \\times 10^{13}$ (tens of trillions) of cells working together."⟩,
        ⟨"Năm 1665, Rô-bơ Húc (Robert Hooke) soi lát mỏng vỏ cây bần dưới kính hiển vi và thấy vô số ô nhỏ xếp đều như tổ ong, từ đó đặt tên là “tế bào” (cell).",
         "In 1665, Robert Hooke peered at a thin slice of cork through a microscope, saw rows of tiny box-like chambers, and named them “cells”."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Ba phần chính và hai loại tế bào", "Three main parts and two cell types"⟩
      paras := [
        ⟨"Mọi tế bào đều có ba phần cơ bản: **màng sinh chất** (lớp màng mỏng bao ngoài kiểm soát chất ra vào), **chất tế bào** (môi trường bên trong nơi diễn ra phản ứng sống) và **vùng chứa ADN**.",
         "Every cell has three core parts: a **cell membrane** (the thin boundary regulating what enters and leaves), **cytoplasm** (the interior where life's chemistry happens) and a **DNA region**."⟩,
        ⟨"Tế bào **nhân sơ** (vi khuẩn) chưa có màng nhân — ADN nằm gọn trong vùng nhân. Tế bào **nhân thực** (động vật, thực vật, nấm) có nhân được màng nhân bao bọc, có nhiều bào quan chuyên hóa và kích thước thường lớn gấp khoảng $10$ lần vi khuẩn.",
         "**Prokaryotic** cells (bacteria) have no nuclear membrane — their DNA sits in a nuclear region. **Eukaryotic** cells (animals, plants, fungi) enclose their DNA inside a membrane-bound nucleus, contain specialised organelles, and are typically about $10$ times wider than bacteria."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Các bào quan chính", "Main organelles"⟩
      paras := [
        ⟨"**Bào quan** là những “nhà máy nhỏ” nằm trong tế bào nhân thực, mỗi nơi phụ trách một khâu thiết yếu.",
         "**Organelles** are tiny compartments inside eukaryotic cells, each handling an essential task."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Các bào quan chính và chức năng", "Main organelles and their jobs"⟩
        header := [⟨"Bào quan", "Organelle"⟩, ⟨"Việc làm", "Job"⟩]
        rows := [
          [⟨"Nhân", "Nucleus"⟩, ⟨"Chứa ADN và điều khiển mọi hoạt động của tế bào.", "Holds the DNA and directs the cell's activities."⟩],
          [⟨"Ti thể", "Mitochondrion"⟩, ⟨"Hô hấp tế bào: giải phóng năng lượng từ chất dinh dưỡng và tích trữ trong $\\mathrm{ATP}$.", "Cellular respiration: releases energy from nutrients and stores it in $\\mathrm{ATP}$."⟩],
          [⟨"Lục lạp", "Chloroplast"⟩, ⟨"Chứa diệp lục, thực hiện quang hợp (chỉ có ở thực vật và tảo).", "Contains chlorophyll for photosynthesis (only in plants and algae)."⟩],
          [⟨"Ribôxôm", "Ribosome"⟩, ⟨"Nơi tổng hợp các phân tử prôtêin.", "Where protein molecules are assembled."⟩]
        ]
      } },
    { heading := ⟨"Tế bào động vật và thực vật khác nhau thế nào?", "How do animal and plant cells differ?"⟩
      paras := [
        ⟨"Tế bào thực vật thường có thêm **thành tế bào** cứng bằng xenlulôzơ bên ngoài màng (giúp thân cây đứng vững), **lục lạp** màu xanh lá để quang hợp và một **không bào lớn** chứa nước và chất dự trữ. Tế bào động vật thường không có ba bộ phận này.",
         "Plant cells usually add a rigid cellulose **cell wall** outside the membrane (giving stems stiffness), green **chloroplasts** for photosynthesis and a **large central vacuole** storing water and solutes. Animal cells lack these three."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Vì sao tế bào phải nhỏ xíu?", "Why must cells stay tiny?"⟩
      paras := [
        ⟨"Một tế bào động vật điển hình chỉ rộng khoảng $10\\,\\mu\\mathrm{m} = 10^{-5}\\,\\mathrm{m}$ — nhỏ hơn độ dày sợi tóc nhiều lần. Xét một tế bào hình cầu bán kính $r$, tỉ số giữa diện tích bề mặt (nơi nhận oxi, dinh dưỡng và thải chất bã) và thể tích bên trong là:",
         "A typical animal cell is only about $10\\,\\mu\\mathrm{m} = 10^{-5}\\,\\mathrm{m}$ wide — far narrower than a human hair. For a spherical cell of radius $r$, the ratio of surface area (where oxygen, nutrients and wastes cross) to interior volume is:"⟩,
        ⟨"$\\frac{S}{V} = \\frac{4\\pi r^2}{\\frac{4}{3}\\pi r^3} = \\frac{3}{r}$",
         "$\\frac{S}{V} = \\frac{4\\pi r^2}{\\frac{4}{3}\\pi r^3} = \\frac{3}{r}$"⟩,
        ⟨"Khi $r$ càng nhỏ, tỉ số $\\frac{S}{V}$ càng lớn nên màng tiếp xúc với môi trường rất dồi dào. Nhờ khoảng cách chỉ cỡ $10\\,\\mu\\mathrm{m}$, oxi và đường khuếch tán từ màng vào tận tâm tế bào chỉ mất chưa đầy một phần nghìn giây; nếu tế bào to vài xentimét, khuếch tán thuần túy sẽ mất hàng giờ đồng hồ và phần lõi sẽ chết đói trước khi chất dinh dưỡng tới kịp!",
         "The smaller $r$ is, the larger $\\frac{S}{V}$ becomes, giving abundant membrane per unit of volume. Across $10\\,\\mu\\mathrm{m}$, oxygen and sugar diffuse from the membrane to the centre in a tiny fraction of a second; across a few centimetres, diffusion alone would take hours and the core would starve before nutrients arrived!"⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"Ti thể không tự “tạo” năng lượng từ hư không. Nó chuyển hóa năng lượng hóa học sẵn có trong đường và chất dinh dưỡng sang dạng $\\mathrm{ATP}$ mà tế bào sử dụng được — tuân thủ bảo toàn năng lượng ở [bài Năng lượng](lesson:nang-luong).",
     "Mitochondria do not create energy from nothing. They convert chemical energy already stored in food into usable $\\mathrm{ATP}$ — obeying conservation of energy from [the Energy lesson](lesson:nang-luong)."⟩,
    ⟨"Vi khuẩn vẫn có ADN. Chúng là tế bào nhân sơ nên không có màng nhân, nhưng phân tử ADN vẫn nằm trong vùng nhân.",
     "Bacteria still have DNA. Being prokaryotic, they lack a nuclear membrane, yet their DNA sits in the nuclear region."⟩,
    ⟨"Lục lạp không có ở tế bào động vật. Đừng nhầm với ti thể: thực vật có cả lục lạp (quang hợp tạo đường) lẫn ti thể (hô hấp giải phóng năng lượng từ đường).",
     "Animal cells have no chloroplasts. Do not confuse them with mitochondria: plants carry both chloroplasts (photosynthesis) and mitochondria (respiration)."⟩
  ]
  selfCheck := [
    { q := ⟨"Ba bộ phận nào thường có ở tế bào thực vật mà không có ở tế bào động vật?",
            "Which three structures are typically found in plant cells but not in animal cells?"⟩,
      a := ⟨"Thành tế bào (xenlulôzơ), lục lạp (ở các phần xanh) và không bào trung tâm lớn.",
            "A cellulose cell wall, chloroplasts (in green tissues) and a large central vacuole."⟩ },
    { q := ⟨"Nếu bán kính một tế bào hình cầu tăng gấp đôi ($r \\to 2r$), tỉ số diện tích trên thể tích $\\frac{S}{V} = \\frac{3}{r}$ thay đổi thế nào?",
            "If a spherical cell doubles its radius ($r \\to 2r$), how does its surface-to-volume ratio $\\frac{S}{V} = \\frac{3}{r}$ change?"⟩,
      a := ⟨"Giảm đi một nửa, khiến việc trao đổi chất qua màng cho mỗi đơn vị thể tích trở nên chậm hơn.",
            "It drops by half, making nutrient and waste exchange per unit volume slower."⟩ },
    { q := ⟨"ADN trong tế bào người nằm ở đâu, và vi khuẩn thuộc loại tế bào nhân sơ hay nhân thực?",
            "Where is DNA located in a human cell, and is a bacterium prokaryotic or eukaryotic?"⟩,
      a := ⟨"Ở người, phần lớn ADN nằm trong nhân (ti thể cũng có một ít ADN riêng). Vi khuẩn là tế bào nhân sơ.",
            "In humans, most DNA sits inside the nucleus (mitochondria also hold a small amount of their own DNA). A bacterium is prokaryotic."⟩ }
  ]
  scene := {
    alt := ⟨"Tế bào 3D cắt một góc: màng, nhân, ti thể, ribôxôm. Có thể chọn tế bào động vật hoặc thực vật.",
           "A cut-away 3D cell with membrane, nucleus, mitochondria and ribosomes. You can choose an animal or a plant cell."⟩
    altLong := ⟨"Tế bào được cắt một góc để thấy bên trong. Nhân màu tím ở giữa, các ti thể màu đỏ và ribôxôm màu vàng rải quanh nhân. Tế bào thực vật có thêm thành tế bào màu xanh lá, lục lạp và không bào lớn màu xanh nhạt.",
               "The cell is cut away to show the inside. The purple nucleus sits in the middle, with red mitochondria and yellow ribosomes around it. A plant cell also has a green cell wall, green chloroplasts and a large pale-blue vacuole."⟩
    caption := ⟨"Hình minh họa không theo đúng tỉ lệ thật. Chọn tế bào động vật hoặc thực vật, kéo để xoay rồi bấm chọn từng bào quan để xem chức năng.",
               "An illustration, not to scale. Switch between animal and plant cells, drag to rotate, and pick any organelle to see what it does."⟩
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
