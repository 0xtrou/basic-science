import Knowledge.Basic
namespace Knowledge.Data.CayPhatSinhSuSong
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "pl-ba-lanh-gioi", concept := "phan-loai",
    statement := ⟨"Sinh vật được chia thành ba lãnh giới: vi khuẩn, vi khuẩn cổ và sinh vật nhân thực.", "Living things are divided into three domains: bacteria, archaea and eukaryotes."⟩,
    quantity := some ⟨3, 0, ""⟩,
    sources := [ext "Woese, C. R., Kandler, O. and Wheelis, M. L. (1990). Towards a natural system of organisms. PNAS 87(12), 4576-4579."] },
  { id := "pl-ten-kep", concept := "phan-loai",
    statement := ⟨"Mỗi loài có tên khoa học gồm hai phần, tên chi và tên loài, như Homo sapiens.", "Each species has a two-part scientific name, genus and species, such as Homo sapiens."⟩,
    sources := [sinh 10] },
  { id := "pl-dong-ho", concept := "phan-loai",
    statement := ⟨"ADN ti thể của động vật linh trưởng thay đổi khoảng $0.02$ nuclêôtit trên mỗi vị trí mỗi triệu năm, tính cho một cặp loài.", "Primate mitochondrial DNA changes by about $0.02$ nucleotides per site per million years, counted for a pair of species."⟩,
    quantity := some ⟨2, -2, ""⟩,
    sources := [ext "Brown, W. M., George, M. and Wilson, A. C. (1979). Rapid evolution of animal mitochondrial DNA. PNAS 76(4), 1967-1971."] },
  { id := "pl-chim", concept := "phan-loai",
    statement := ⟨"Một khảo sát chim năm 2008 cho tốc độ trung bình khoảng $2.1\\%$ mỗi triệu năm với gen cytochrome b.", "A 2008 survey of birds gave an average rate of about $2.1\\%$ per million years for the cytochrome b gene."⟩,
    quantity := some ⟨21, -1, "%"⟩,
    sources := [ext "Weir, J. T. and Schluter, D. (2008). Calibrating the avian molecular clock. Molecular Ecology 17(10), 2321-2328."] },
  { id := "pl-tinh-tinh", concept := "phan-loai",
    statement := ⟨"Bộ gen người và tinh tinh khác nhau khoảng $1.23\\%$ ở những vị trí đơn lẻ so sánh được.", "The human and chimpanzee genomes differ by about $1.23\\%$ at comparable single-base positions."⟩,
    quantity := some ⟨123, -2, "%"⟩,
    sources := [ext "Chimpanzee Sequencing and Analysis Consortium (2005). Initial sequence of the chimpanzee genome and comparison with the human genome. Nature 437, 69-87."] }
]

def lesson : Option Lesson := some {
  slug := "cay-phat-sinh-su-song"
  description := ⟨"Giải thích cách đọc cây phát sinh sự sống, vì sao hai loài gần nhau có điểm rẽ chung gần đây, và cách đồng hồ phân tử ước lượng thời gian tách loài.", "Explain how to read the tree of life, why close relatives share a recent branch point, and how a molecular clock estimates when lineages split."⟩
  lead := ⟨"Người và tinh tinh có chung tổ tiên, vậy vì sao ta nói hai loài là anh em họ chứ không phải loài này tiến hóa từ loài kia? Và làm sao các nhà khoa học ước lượng hai nhánh đã tách nhau bao lâu?", "Humans and chimpanzees share an ancestor, so why do we call them cousins rather than one evolving from the other? And how do scientists estimate how long two branches have been apart?"⟩
  concepts := ["phan-loai"]
  core := [
    ⟨"Phân loại sắp xếp sinh vật thành các nhóm lồng nhau. Trên cây phát sinh, hai loài gần nhau là hai loài có điểm rẽ chung gần đây, không phải hai loài nằm gần nhau trên hình vẽ.", "Classification arranges organisms into nested groups. On a tree, close relatives share a recent branch point, not merely tips drawn side by side."⟩,
    ⟨"Không có loài nào đang sống ở vị trí cao hơn các loài khác: các loài đang sống đều đã tiến hóa trong cùng một khoảng thời gian tính từ gốc của cây.", "No living species sits higher than the others: all living species have evolved for the same span of time measured from the root of the tree."⟩,
    ⟨"Đồng hồ phân tử ước lượng thời gian: với ADN ti thể của linh trưởng, khác biệt $d$ phần trăm tương ứng với $T = d/2$ triệu năm, trong mô hình đơn giản này.", "A molecular clock estimates time: for primate mitochondrial DNA, a difference of $d$ percent corresponds to $T = d/2$ million years in this simple model."⟩,
    ⟨"Đồng hồ chỉ là ước lượng: tốc độ khác nhau giữa gen và nhóm loài, phải hiệu chỉnh bằng hóa thạch, và công thức đơn giản ở trên chỉ dùng được cho các nhánh tách gần đây.", "The clock is only an estimate: rates differ between genes and groups, it must be calibrated with fossils, and the simple formula above works only for recent splits."⟩]
  sections := [
    { heading := ⟨"Đồng hồ phân tử: công thức và giả định", "The molecular clock: formula and assumptions"⟩, paras := [
      ⟨"Hai nhánh tiến hóa độc lập nên các vị trí ADN dần khác nhau. Nếu tốc độ khác biệt đều, tổng khác biệt tỉ lệ với thời gian tách. Với ADN ti thể của linh trưởng, mô hình đơn giản viết:",
       "Two lineages evolve independently, so their DNA sites gradually differ. If differences accumulate at a steady rate, the total difference is proportional to the time since they split. For primate mitochondrial DNA, the simple model reads:"⟩,
      ⟨"$T = \\dfrac{d}{2}$", "$T = \\dfrac{d}{2}$"⟩,
      ⟨"Trong đó $T$ là thời gian tách loài tính bằng triệu năm, còn $d$ là phần trăm vị trí khác nhau giữa hai nhánh. Mô hình giả định tốc độ đều, khoảng $2\\%$ vị trí mỗi triệu năm cho cả cặp nhánh. Công thức chỉ dùng cho các nhánh tách gần đây, vì các thay đổi về sau trùng lên cùng vị trí và làm ước lượng thấp đi.",
       "Here $T$ is the time since the split in millions of years, and $d$ is the percentage of sites that differ between the two lineages. The model assumes a steady rate of about $2\\%$ of sites per million years for the pair. It is used only for recent splits, because later changes hit the same sites and make the estimate too low."⟩,
      ⟨"Ví dụ: nếu $d = 2$, thì $T = 2/2 = 1$, tức hai nhánh tách nhau khoảng $1$ triệu năm.",
       "Example: if $d = 2$, then $T = 2/2 = 1$, so the two lineages split about $1$ million years ago."⟩] },
    { heading := ⟨"Đọc cây phát sinh", "Reading a tree"⟩, paras := [
      ⟨"Mỗi nhánh rẽ trên cây đánh dấu một tổ tiên chung. Hai loài gần nhau là hai loài có điểm rẽ gần đây. Nấm gần động vật hơn thực vật, nghĩa là nấm và động vật có điểm rẽ chung gần hơn so với điểm rẽ chung với thực vật. Chim nằm ngay trong nhánh khủng long.",
       "Each branch point on a tree marks a common ancestor. Close relatives share a recent branch point. Fungi are closer to animals than to plants, meaning fungi and animals share a branch point more recent than either shares with plants. Birds sit inside the dinosaur branch."⟩] },
    { heading := ⟨"Ba lãnh giới và tên khoa học", "Three domains and scientific names"⟩, paras := [
      ⟨"Sinh vật được chia thành ba lãnh giới: vi khuẩn, vi khuẩn cổ và sinh vật nhân thực. Mỗi loài có tên khoa học hai phần, tên chi đứng trước và tên loài đứng sau, như Homo sapiens. Phân loại vì vậy là một cách sắp xếp có quy tắc, không phải bảng xếp hạng từ thấp đến cao.",
       "Living things are divided into three domains: bacteria, archaea and eukaryotes. Each species has a two-part scientific name, genus first and species second, such as Homo sapiens. Classification is therefore a rule-based arrangement, not a ranking from low to high."⟩] },
    { heading := ⟨"Các đồng hồ khác nhau", "Different clocks"⟩, paras := [
      ⟨"Tốc độ đồng hồ thay đổi theo gen và nhóm loài, nên không được lấy con số của gen này áp cho gen khác. Bảng dưới đây cho thấy vì sao con số $1.23\\%$ của cả bộ gen không thay vào công thức ADN ti thể.",
       "Clock speed varies with the gene and the group, so one gene's rate must not be applied to another. The table shows why the $1.23\\%$ figure for whole genomes cannot be put into the mitochondrial formula."⟩],
      table := some {
        caption := ⟨"Ba con số về tốc độ và khác biệt", "Three figures on rates and differences"⟩,
        header := [⟨"Đồng hồ hoặc số liệu", "Clock or measure"⟩, ⟨"Giá trị", "Value"⟩, ⟨"Dùng để làm gì", "Use"⟩],
        rows := [
          [⟨"ADN ti thể linh trưởng", "Primate mitochondrial DNA"⟩, ⟨"$2\\%$ mỗi triệu năm", "$2\\%$ per million years"⟩, ⟨"Công thức $T = d/2$", "Formula $T = d/2$"⟩],
          [⟨"Cytochrome b ở chim", "Avian cytochrome b"⟩, ⟨"$2.1\\%$ mỗi triệu năm", "$2.1\\%$ per million years"⟩, ⟨"Đồng hồ riêng của chim", "A separate clock for birds"⟩],
          [⟨"Bộ gen người và tinh tinh", "Human and chimpanzee genomes"⟩, ⟨"$1.23\\%$ vị trí đơn lẻ", "$1.23\\%$ of single sites"⟩, ⟨"So sánh khác biệt, không phải tốc độ", "A difference, not a rate"⟩]] } }
  ]
  confusions := [
    ⟨"Người tiến hóa từ tinh tinh: không, người và tinh tinh là anh em họ có chung một tổ tiên đã mất.", "Humans evolved from chimpanzees: no, they are cousins that share a vanished ancestor."⟩,
    ⟨"Loài ở đầu cây là tiến hóa cao nhất: không, các loài đang sống đều tiến hóa trong cùng một khoảng thời gian tính từ gốc của cây.", "Species at the tips are the most advanced: no, living species have all evolved for the same span measured from the root of the tree."⟩,
    ⟨"Đồng hồ phân tử chạy đều ở mọi loài: không, tốc độ khác nhau giữa gen và nhóm loài, nên phải hiệu chỉnh bằng hóa thạch.", "The molecular clock runs evenly in every species: no, rates differ between genes and groups, so fossils must calibrate it."⟩]
  selfCheck := [
    { q := ⟨"Hai nhánh ADN ti thể khác nhau $4\\%$ các vị trí. Theo công thức đồng hồ, hai nhánh đã tách nhau khoảng bao lâu?", "Two mitochondrial DNA lineages differ at $4\\%$ of sites. By the clock formula, about how long ago did they split?"⟩,
      a := ⟨"$T = d/2 = 4/2 = 2$, tức khoảng $2$ triệu năm.", "$T = d/2 = 4/2 = 2$, about $2$ million years."⟩ },
    { q := ⟨"Vì sao không nên đưa con số $1.23\\%$ vào công thức $T = d/2$?", "Why should the $1.23\\%$ figure not go into the formula $T = d/2$?"⟩,
      a := ⟨"Vì $1.23\\%$ là khác biệt của cả bộ gen ở vị trí đơn lẻ, không phải tốc độ của ADN ti thể. Áp dụng sai sẽ cho thời gian sai.", "Because $1.23\\%$ is a whole-genome difference at single sites, not the mitochondrial rate. Applying it there gives the wrong time."⟩ },
    { q := ⟨"Nấm gần động vật hơn thực vật, điều đó nghĩa là gì trên cây phát sinh?", "Fungi are closer to animals than to plants: what does that mean on the tree?"⟩,
      a := ⟨"Nghĩa là nấm và động vật có điểm rẽ chung gần hơn so với điểm rẽ chung với thực vật.", "It means fungi and animals share a more recent branch point than either shares with plants."⟩ }]
  scene := {
    alt := ⟨"Hai nhánh cam và xanh tách từ tổ tiên hồng; điểm rẽ hạ thấp dần khi độ khác biệt tăng, cạnh đồ thị T theo d.", "Amber and cyan branches split from a pink ancestor, the fork sinking deeper with divergence, beside a graph of T against d."⟩
    altLong := ⟨"Cây phát sinh với hai nhánh cam và xanh tách từ một tổ tiên hồng; điểm rẽ hạ thấp dần khi d tăng, các hạt trắng là vị trí ADN khác nhau, cạnh đồ thị T theo d.", "A tree with amber and cyan branches splitting from a pink ancestor; the fork moves down as d grows, white beads mark differing DNA sites, beside a graph of T against d."⟩
    caption := ⟨"Kéo độ khác biệt $d$ từ $0$ đến $10\\%$ để thấy $T = d/2$; tại $d = 2\\%$, $T = 1$ triệu năm. Hai nhánh và tổ tiên chỉ là minh họa. Công thức giả định tốc độ đều và chỉ dùng cho các nhánh tách gần đây.", "Drag the difference $d$ from $0$ to $10\\%$ to see $T = d/2$; at $d = 2\\%$, $T = 1$ million years. The branches and ancestor are illustrations. The formula assumes a steady rate and applies only to recent splits."⟩
    labels := [⟨"first", ⟨"d (%)", "d (%)"⟩⟩, ⟨"result", ⟨"T (triệu năm)", "T (million years)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.CayPhatSinhSuSong
