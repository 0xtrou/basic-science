import Knowledge.Basic
namespace Knowledge.Data.PhanTuCuaSuSong
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }

def facts : List Fact := [
  { id := "pt-oxi", concept := "nguyen-to-co-the",
    statement := ⟨"Oxi chiếm khoảng $65\\,\\%$ khối lượng cơ thể người.",
                  "Oxygen makes up about $65\\,\\%$ of the human body's mass."⟩,
    quantity := some ⟨65, 0, "%"⟩, sources := [sinh 10] },
  { id := "pt-cacbon", concept := "nguyen-to-co-the",
    statement := ⟨"Cacbon chiếm khoảng $18\\,\\%$ khối lượng cơ thể.",
                  "Carbon makes up about $18\\,\\%$ of body mass."⟩,
    quantity := some ⟨18, 0, "%"⟩, sources := [sinh 10] },
  { id := "pt-hidro", concept := "nguyen-to-co-the",
    statement := ⟨"Hiđro chiếm khoảng $10\\,\\%$ khối lượng cơ thể.",
                  "Hydrogen makes up about $10\\,\\%$ of body mass."⟩,
    quantity := some ⟨10, 0, "%"⟩, sources := [sinh 10] },
  { id := "pt-nito", concept := "nguyen-to-co-the",
    statement := ⟨"Nitơ chiếm khoảng $3\\,\\%$ khối lượng cơ thể.",
                  "Nitrogen makes up about $3\\,\\%$ of body mass."⟩,
    quantity := some ⟨3, 0, "%"⟩, sources := [sinh 10] },
  { id := "pt-chno", concept := "nguyen-to-co-the",
    statement := ⟨"Bốn nguyên tố C, H, O, N cộng lại chiếm khoảng $96\\,\\%$ khối lượng cơ thể sống.",
                  "The four elements C, H, O and N together make up about $96\\,\\%$ of a living body's mass."⟩,
    quantity := some ⟨96, 0, "%"⟩, sources := [sinh 10] },
  { id := "pt-nuoc-te-bao", concept := "phan-tu-sinh-hoc",
    statement := ⟨"Nước chiếm khoảng $70\\,\\%$ khối lượng tế bào, là dung môi của các phản ứng sống.",
                  "Water makes up about $70\\,\\%$ of a cell's mass and is the solvent for life's reactions."⟩,
    quantity := some ⟨70, 0, "%"⟩, sources := [sinh 10] },
  { id := "pt-20-axit-amin", concept := "phan-tu-sinh-hoc",
    statement := ⟨"Prôtêin của mọi sinh vật được xây từ $20$ loại axit amin.",
                  "The proteins of every organism are built from $20$ kinds of amino acid."⟩,
    quantity := some ⟨20, 0, ""⟩, sources := [sinh 10] },
  { id := "pt-4-nucleotit", concept := "phan-tu-sinh-hoc",
    statement := ⟨"ADN được xây từ $4$ loại nuclêôtit (A, T, G, X).",
                  "DNA is built from $4$ kinds of nucleotide (A, T, G, C)."⟩,
    quantity := some ⟨4, 0, ""⟩, sources := [sinh 10] },
  { id := "pt-glucozo", concept := "phan-tu-sinh-hoc",
    statement := ⟨"Glucôzơ là đường đơn $\\mathrm{C_6H_{12}O_6}$; tinh bột và xenlulôzơ đều là chuỗi dài nối từ glucôzơ.",
                  "Glucose is the simple sugar $\\mathrm{C_6H_{12}O_6}$; starch and cellulose are both long chains joined from glucose."⟩,
    sources := [sinh 10] },
  { id := "pt-ngung-tu", concept := "phan-tu-sinh-hoc",
    statement := ⟨"Hai phân tử nối với nhau bằng phản ứng ngưng tụ, mỗi mối nối làm mất một phân tử nước; thủy phân là phản ứng ngược, thêm nước để cắt mối nối.",
                  "Two molecules join by condensation, and each joint releases one water molecule; hydrolysis is the reverse, adding water to cut the joint."⟩,
    sources := [sinh 10] }]

def lesson : Option Lesson := some {
  slug := "phan-tu-cua-su-song"
  description := ⟨"Vì sao cơ thể chủ yếu từ C, H, O, N, và khối lượng một chuỗi glucôzơ tính bằng M = 162n + 18 g/mol.", "Why the body is mostly C, H, O and N, and how a glucose chain's mass follows M = 162n + 18 g/mol."⟩
  lead := ⟨"Cơm, thịt, rau và cả nước bạn uống đều là nguyên liệu xây cơ thể. Bốn nguyên tố nào chiếm phần lớn cơ thể, và một phân tử lớn như tinh bột được nối từ những mắt xích nhỏ ra sao?", "Rice, meat, vegetables and even the water you drink are building material for your body. Which four elements make up most of it, and how is a large molecule like starch joined from small units?"⟩
  concepts := ["nguyen-to-co-the", "phan-tu-sinh-hoc"]
  core := [
    ⟨"Bốn nguyên tố **C, H, O, N** chiếm khoảng $96\\,\\%$ khối lượng cơ thể sống, trong đó oxi nhiều nhất, khoảng $65\\,\\%$.", "Four elements, **C, H, O and N**, make up about $96\\,\\%$ of a living body's mass, with oxygen the largest share at about $65\\,\\%$."⟩,
    ⟨"Bốn họ đại phân tử là **cacbohiđrat**, **lipit**, **prôtêin** và **axit nuclêic**; cacbohiđrat, prôtêin và axit nuclêic là chuỗi dài nối từ mắt xích nhỏ, còn lipit thì không.", "The four large-molecule families are **carbohydrates**, **lipids**, **proteins** and **nucleic acids**; carbohydrates, proteins and nucleic acids are long chains of small units, while lipids are not."⟩,
    ⟨"Mỗi mối nối giữa hai mắt xích là một **phản ứng ngưng tụ** và mất một phân tử nước, nên chuỗi $n$ mắt xích cộng lại nặng bằng $n$ lần mắt xích trừ đi $(n - 1)$ lần khối lượng nước.", "Each joint between two units is a **condensation reaction** that loses one water molecule, so a chain of $n$ units weighs $n$ units minus $(n - 1)$ waters."⟩,
    ⟨"Thứ tự các mắt xích quyết định chức năng: $20$ loại axit amin có thể xếp thành vô số chuỗi prôtêin khác nhau.", "The order of units sets the function: $20$ amino acids can be arranged into an enormous number of different protein chains."⟩]
  sections := [
    { heading := ⟨"Bốn nguyên tố và nước trong cơ thể", "The four elements and water in the body"⟩, paras := [
      ⟨"Nếu đặt cơ thể lên cân, oxi chiếm khoảng $65\\,\\%$, cacbon $18\\,\\%$, hiđro $10\\,\\%$ và nitơ $3\\,\\%$. Cộng lại $65 + 18 + 10 + 3 = 96$, nên $100 - 96 = 4\\,\\%$ còn lại là các nguyên tố khác như canxi và photpho. Nước chiếm khoảng $70\\,\\%$ khối lượng tế bào: nó hòa tan chất và để các phân tử gặp nhau mà phản ứng.", "On a body scale, oxygen is about $65\\,\\%$, carbon $18\\,\\%$, hydrogen $10\\,\\%$ and nitrogen $3\\,\\%$. Together $65 + 18 + 10 + 3 = 96$, so the remaining $100 - 96 = 4\\,\\%$ is other elements such as calcium and phosphorus. Water makes up about $70\\,\\%$ of a cell's mass: it dissolves substances and lets molecules meet and react."⟩] },
    { heading := ⟨"Nối mắt xích: phản ứng ngưng tụ", "Joining units: condensation"⟩, paras := [
      ⟨"Hai phân tử glucôzơ ($\\mathrm{C_6H_{12}O_6}$, $180\\,\\mathrm{g/mol}$) nối lại thành mantôzơ, và một phân tử nước tách ra. Khối lượng là:", "Two glucose molecules ($\\mathrm{C_6H_{12}O_6}$, $180\\,\\mathrm{g/mol}$) join into maltose, and one water molecule is released. The mass is:"⟩,
      ⟨"$M = 2 \\times 180 - 18 = 342\\,\\mathrm{g/mol}$", "$M = 2 \\times 180 - 18 = 342\\,\\mathrm{g/mol}$"⟩,
      ⟨"Với $n$ glucôzơ nối thành một chuỗi thẳng, có $n - 1$ mối nối, nên $M = 180n - 18(n - 1) = 162n + 18\\,\\mathrm{g/mol}$. Đây là mô hình: chuỗi thẳng, chỉ có glucôzơ, mỗi mối nối mất đúng một phân tử nước và $n$ là số nguyên dương. Với $n = 2$, $162 \\times 2 + 18 = 342\\,\\mathrm{g/mol}$, khớp với phép tính trên.", "With $n$ glucose units in a straight chain there are $n - 1$ joints, so $M = 180n - 18(n - 1) = 162n + 18\\,\\mathrm{g/mol}$. The model assumes a straight chain of glucose only, exactly one water lost per joint, and $n$ a positive whole number. For $n = 2$, $162 \\times 2 + 18 = 342\\,\\mathrm{g/mol}$, matching the calculation above."⟩] },
    { heading := ⟨"Bốn họ đại phân tử", "The four families of large molecules"⟩, paras := [
      ⟨"Mỗi họ có một loại mắt xích riêng. Mắt xích là đơn vị nhỏ được nối lặp lại thành chuỗi.", "Each family has its own kind of unit. A unit is the small piece that repeats to form a chain."⟩],
      table := some {
        caption := ⟨"Bốn họ đại phân tử", "The four families of large molecules"⟩
        header := [⟨"Nhóm", "Family"⟩, ⟨"Mắt xích", "Unit"⟩, ⟨"Ví dụ", "Example"⟩]
        rows := [
          [⟨"Cacbohiđrat", "Carbohydrates"⟩, ⟨"Glucôzơ", "Glucose"⟩, ⟨"Tinh bột, xenlulôzơ", "Starch, cellulose"⟩],
          [⟨"Lipit", "Lipids"⟩, ⟨"Không phải chuỗi lặp", "Not a repeating chain"⟩, ⟨"Mỡ, dầu", "Fat, oil"⟩],
          [⟨"Prôtêin", "Proteins"⟩, ⟨"Axit amin (20 loại)", "Amino acids (20 kinds)"⟩, ⟨"Enzim, cơ, kháng thể", "Enzymes, muscle, antibodies"⟩],
          [⟨"Axit nuclêic", "Nucleic acids"⟩, ⟨"Nuclêôtit (4 loại trong ADN)", "Nucleotides (4 kinds in DNA)"⟩, ⟨"ADN, ARN", "DNA, RNA"⟩]
        ]
      } },
    { heading := ⟨"Vì sao 20 axit amin vẫn làm ra vô số prôtêin", "Why 20 amino acids still make countless proteins"⟩, paras := [
      ⟨"Một chuỗi $10$ axit amin có $20^{10} \\approx 1.0 \\times 10^{13}$ cách sắp xếp khác nhau. Mỗi cách có thể cho một prôtêin với chức năng riêng, nên bảng chữ cái nhỏ vẫn đủ tạo ra đa dạng lớn.", "A chain of $10$ amino acids has $20^{10} \\approx 1.0 \\times 10^{13}$ possible orders. Each order can give a protein with its own function, so a small alphabet still builds great variety."⟩] }]
  confusions := [
    ⟨"Chất hữu cơ không có nghĩa là sạch hay tự nhiên: 'hữu cơ' thường chỉ hợp chất có cacbon.", "'Organic' does not mean clean or natural: it usually means a compound containing carbon."⟩,
    ⟨"Lipit không được nối từ những mắt xích giống nhau như prôtêin, nên đừng xem mỡ là một chuỗi đa phân tử.", "Lipids are not joined from identical repeating units like proteins, so do not treat fat as a polymer chain."⟩,
    ⟨"Nước không cung cấp năng lượng, nhưng thiếu nước thì mọi phản ứng sống đều dừng lại.", "Water does not supply energy, but without water every living reaction stops."⟩]
  selfCheck := [
    { q := ⟨"C, H, O và N cộng lại chiếm bao nhiêu phần trăm khối lượng cơ thể?", "What percentage of body mass do C, H, O and N make up together?"⟩, a := ⟨"$65 + 18 + 10 + 3 = 96$, tức khoảng $96\\,\\%$.", "$65 + 18 + 10 + 3 = 96$, or about $96\\,\\%$."⟩ },
    { q := ⟨"Nối ba axit amin thành một chuỗi thì mất bao nhiêu phân tử nước?", "How many water molecules are lost when three amino acids join into one chain?"⟩, a := ⟨"Ba mắt xích có $3 - 1 = 2$ mối nối, nên mất $2$ phân tử nước.", "Three units have $3 - 1 = 2$ joints, so $2$ water molecules are lost."⟩ },
    { q := ⟨"Tinh bột và xenlulôzơ đều được nối từ glucôzơ, vậy chúng khác nhau ở đâu?", "Starch and cellulose are both built from glucose. How do they differ?"⟩, a := ⟨"Cùng mắt xích glucôzơ nhưng kiểu liên kết khác: tinh bột nối kiểu α, xenlulôzơ nối kiểu β, nên hình dạng chuỗi và chức năng khác nhau.", "They share the glucose unit but differ in the linkage: starch uses α joints and cellulose uses β joints, so the chain shape and function differ."⟩ }]
  scene := {
    alt := ⟨"Các khối cam nối thành chuỗi trong không gian 3D, cùng đồ thị khối lượng M theo số mắt xích n.", "Amber blocks join into a chain in 3D, with a graph of mass M against the number of units n."⟩
    altLong := ⟨"Chuỗi khối cam dài thêm từ trái sang phải, mỗi mối nối tách một hạt nước xanh. Đồ thị đường thẳng M(n) = 162n + 18 từ n = 1 đến n = 20 chỉ điểm đang chọn.", "Amber blocks lengthen the chain from left to right, and each joint releases a blue water bead. A straight-line graph of M(n) = 162n + 18 from n = 1 to n = 20 marks the chosen point."⟩
    caption := ⟨"Kéo $n$ từ $1$ đến $20$ để chuỗi dài thêm; khối lượng $M = 162n + 18\\,\\mathrm{g/mol}$. Ví dụ $n = 2$ cho $342\\,\\mathrm{g/mol}$ (mantôzơ). Mô hình coi chuỗi thẳng, chỉ có glucôzơ; kích thước khối không theo đúng tỉ lệ.", "Drag $n$ from $1$ to $20$ to lengthen the chain; mass $M = 162n + 18\\,\\mathrm{g/mol}$. Example: $n = 2$ gives $342\\,\\mathrm{g/mol}$ (maltose). The model assumes a straight glucose-only chain; block sizes are not to scale."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"M (g/mol)", "M (g/mol)"⟩⟩]
  }
}
end Knowledge.Data.PhanTuCuaSuSong
