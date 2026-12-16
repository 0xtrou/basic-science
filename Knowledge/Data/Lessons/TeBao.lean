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
  lead := ⟨"Bạn, con mèo và cây hoa đều được xây từ những \"viên gạch\" rất nhỏ gọi là tế bào.",
           "You, a cat and a flower are all built from tiny \"bricks\" called cells."⟩
  concepts := ["te-bao", "bao-quan"]
  core := [
    ⟨"Tế bào là đơn vị cơ bản của sự sống, gồm màng sinh chất, chất tế bào và vùng chứa ADN (ở tế bào nhân thực, vùng này là nhân có màng bao).",
     "The cell is the basic unit of life: it has a cell membrane, cytoplasm and a region holding DNA (in eukaryotes this region is a nucleus with a membrane)."⟩,
    ⟨"Tế bào nhân sơ (như vi khuẩn) chưa có màng nhân; tế bào nhân thực (động vật, thực vật, nấm) có nhân riêng.",
     "A prokaryotic cell (such as bacteria) has no nuclear membrane; a eukaryotic cell (animals, plants, fungi) has a nucleus of its own."⟩,
    ⟨"Mỗi bào quan có việc riêng: nhân giữ ADN, ti thể giải phóng năng lượng từ thức ăn và tích trữ vào ATP, ribôxôm tạo prôtêin.",
     "Each organelle has its own job: the nucleus holds the DNA, mitochondria release energy from food and store it in ATP, ribosomes make proteins."⟩,
    ⟨"Tế bào thực vật thường có thêm thành tế bào, lục lạp và không bào lớn; tế bào động vật thường không có.",
     "A plant cell usually also has a cell wall, chloroplasts and a large vacuole; an animal cell usually does not."⟩
  ]
  sections := [
    { heading := ⟨"Tế bào là gì?", "What is a cell?"⟩
      paras := [
        ⟨"Tế bào là đơn vị cấu tạo và chức năng cơ bản của mọi cơ thể sống.",
         "The cell is the basic unit of structure and function of every living thing."⟩,
        ⟨"Năm 1665, Rô-bơ Húc (Hooke) nhìn lát mỏng vỏ cây bần dưới kính hiển vi và gọi các ô nhỏ đó là \"tế bào\".",
         "In 1665 Robert Hooke looked at a thin slice of cork under a microscope and called the tiny boxes \"cells\"."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Ba phần chính", "Three main parts"⟩
      paras := [
        ⟨"Một tế bào gồm **màng sinh chất** (lớp màng mỏng bao ngoài), **chất tế bào** (phần chất nằm giữa màng và nhân) và **nhân**. Tế bào nhân sơ thì chỉ có vùng nhân, không có màng nhân bao quanh.",
         "A cell has a **cell membrane** (the thin skin on the outside), **cytoplasm** (the material between the membrane and the nucleus) and a **nucleus**. A prokaryotic cell has only a nuclear region, with no nuclear membrane around it."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Nhân sơ và nhân thực", "Prokaryotic and eukaryotic cells"⟩
      paras := [
        ⟨"Tế bào **nhân sơ** (như vi khuẩn) chưa có màng nhân, ADN nằm trong vùng nhân. Tế bào **nhân thực** (như động vật, thực vật, nấm) có nhân được màng nhân bao quanh, có nhiều bào quan, và thường lớn hơn nhiều.",
         "A **prokaryotic** cell (such as bacteria) has no nuclear membrane; its DNA lies in a nuclear region. A **eukaryotic** cell (such as animals, plants and fungi) has a nucleus wrapped in a membrane, many organelles, and is usually much larger."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Các bào quan", "Organelles"⟩
      paras := [
        ⟨"**Bào quan** là các bộ phận nhỏ bên trong tế bào, mỗi bộ phận làm một việc riêng.",
         "**Organelles** are the small parts inside a cell, each with its own job."⟩
      ]
      bullets := []
      table := some {
        caption := ⟨"Các bào quan chính", "Main organelles"⟩
        header := [⟨"Bào quan", "Organelle"⟩, ⟨"Việc làm", "Job"⟩]
        rows := [
          [⟨"Nhân", "Nucleus"⟩, ⟨"Chứa ADN và điều khiển hoạt động của tế bào.", "Holds the DNA and directs the cell."⟩],
          [⟨"Ti thể", "Mitochondrion"⟩, ⟨"Hô hấp tế bào: giải phóng năng lượng từ chất dinh dưỡng và tích trữ trong ATP.", "Cellular respiration: releases energy from nutrients and stores it in ATP."⟩],
          [⟨"Lục lạp", "Chloroplast"⟩, ⟨"Chứa diệp lục, nơi quang hợp (chỉ có ở thực vật và tảo).", "Contains chlorophyll, where photosynthesis happens (only in plants and algae)."⟩],
          [⟨"Ribôxôm", "Ribosome"⟩, ⟨"Nơi tổng hợp prôtêin.", "Where proteins are made."⟩]
        ]
      } },
    { heading := ⟨"Động vật và thực vật khác nhau thế nào?", "How do animal and plant cells differ?"⟩
      paras := [
        ⟨"Tế bào thực vật thường có thêm **thành tế bào** (làm bằng xenlulôzơ), **lục lạp** và **không bào lớn** (một túi lớn trong tế bào). Tế bào động vật thường không có những thứ này.",
         "A plant cell usually also has a **cell wall** (made of cellulose), **chloroplasts** and a **large vacuole** (one big sac inside the cell). An animal cell usually has none of these."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"Ti thể không tự \"tạo\" năng lượng từ hư không. Nó giải phóng năng lượng có sẵn trong thức ăn và tích trữ vào phân tử ATP, thứ mà tế bào dùng được. Xem thêm [Bài 6](lesson:nang-luong) về năng lượng.",
     "Mitochondria do not make energy out of nothing. They release the energy stored in food and store it in ATP molecules, which the cell can use. See [Lesson 6](lesson:nang-luong) on energy."⟩,
    ⟨"Vi khuẩn vẫn có ADN. Chúng không có màng nhân, nhưng ADN vẫn nằm trong vùng nhân.",
     "Bacteria still have DNA. They have no nuclear membrane, but their DNA still lies in a nuclear region."⟩,
    ⟨"Lục lạp không có ở tế bào động vật. Đừng nhầm với ti thể: cả hai đều là bào quan, nhưng lục lạp là nơi quang hợp.",
     "Chloroplasts are not found in animal cells. Do not mix them up with mitochondria: both are organelles, but chloroplasts are where photosynthesis happens."⟩
  ]
  selfCheck := [
    { q := ⟨"Bộ phận nào có ở tế bào thực vật mà không có ở tế bào động vật?",
            "Which parts does a plant cell have that an animal cell does not?"⟩,
      a := ⟨"Thường là thành tế bào, lục lạp (ở các phần xanh) và không bào lớn.", "Usually the cell wall, chloroplasts (in green parts) and a large vacuole."⟩ },
    { q := ⟨"ADN nằm ở đâu trong tế bào người?", "Where is the DNA in a human cell?"⟩,
      a := ⟨"Phần lớn nằm trong nhân; ti thể cũng có ADN riêng.", "Most of it is in the nucleus; mitochondria also carry their own DNA."⟩ },
    { q := ⟨"Vi khuẩn là tế bào nhân sơ hay nhân thực?", "Is a bacterium a prokaryotic or a eukaryotic cell?"⟩,
      a := ⟨"Nhân sơ.", "Prokaryotic."⟩ }
  ]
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
