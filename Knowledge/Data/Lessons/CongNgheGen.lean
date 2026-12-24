import Knowledge.Basic
namespace Knowledge.Data.CongNgheGen
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "cg-pcr", concept := "cong-nghe-gen",
    statement := ⟨"Mỗi chu kì PCR gồm tách mạch ở khoảng $95\\,^\\circ\\mathrm{C}$, gắn mồi, rồi kéo dài ở khoảng $72\\,^\\circ\\mathrm{C}$ bằng enzim chịu nhiệt.", "Each PCR cycle has a melting step at about $95\\,^\\circ\\mathrm{C}$, primer binding, then extension at about $72\\,^\\circ\\mathrm{C}$ by a heat-stable enzyme."⟩,
    sources := [ext "Saiki, R. K. et al. (1988). Primer-directed enzymatic amplification of DNA with a thermostable DNA polymerase. Science 239, 487-491."] },
  { id := "cg-30", concept := "cong-nghe-gen",
    statement := ⟨"Theo công thức, hiệu suất $90\\%$ trong $30$ chu kì cho khoảng $230$ triệu bản từ một phân tử.", "By the formula, an efficiency of $90\\%$ over $30$ cycles gives about $230$ million copies from one molecule."⟩,
    quantity := some ⟨230, 6, "bản"⟩,
    sources := [ext "Saiki, R. K. et al. (1988). Primer-directed enzymatic amplification of DNA with a thermostable DNA polymerase. Science 239, 487-491."] },
  { id := "cg-crispr", concept := "cong-nghe-gen",
    statement := ⟨"Hệ CRISPR-Cas9 dùng một đoạn ARN dẫn đường để đưa enzim Cas9 tới cắt đúng đoạn ADN bổ sung với nó.", "The CRISPR-Cas9 system uses a guide RNA to lead the Cas9 enzyme to the DNA sequence that matches it and cut there."⟩,
    sources := [ext "Jinek, M. et al. (2012). A programmable dual-RNA-guided DNA endonuclease in adaptive bacterial immunity. Science 337, 816-821."] },
  { id := "cg-chuyen-gen", concept := "cong-nghe-gen",
    statement := ⟨"Chuyển gen insulin người vào vi khuẩn E. coli giúp sản xuất insulin.", "Moving the human insulin gene into E. coli bacteria lets them produce insulin."⟩,
    sources := [sinh 12] }
]

def lesson : Option Lesson := some {
  slug := "cong-nghe-gen"
  description := ⟨"Giải thích vì sao PCR nhân ADN theo cấp số nhân và vì sao hiệu suất nhỏ vẫn làm mất nhiều bản sau vài chục chu kì, kèm CRISPR.", "Explain why PCR multiplies DNA exponentially, why a small efficiency loss compounds over many cycles, and how CRISPR cuts at a chosen site."⟩
  lead := ⟨"Vì sao một xét nghiệm có thể khuếch đại vài phân tử ADN thành đủ lượng để đọc chỉ trong vài giờ, và vì sao một công cụ cắt ADN có thể nhắm đúng một đoạn trong bộ gen rất dài?", "How can a test copy a few DNA molecules into enough to read in just hours, and how can a DNA cutter hit one exact stretch in a genome that is very long?"⟩
  concepts := ["cong-nghe-gen"]
  core := [
    ⟨"PCR nhân ADN theo cấp số nhân: nếu hiệu suất là $100\\%$, mỗi chu kì số bản nhân đôi đúng, nên sau $30$ chu kì có $2^{30}$ bản.", "PCR multiplies DNA exponentially: at $100\\%$ efficiency the number of copies doubles exactly each cycle, so after $30$ cycles there are $2^{30}$ copies."⟩,
    ⟨"Hiệu suất dưới $100\\%$ làm mất một phần nhỏ mỗi chu kì, nhưng phần mất cộng dồn: với $90\\%$, sau $30$ chu kì chỉ còn khoảng $21\\%$ mức hoàn hảo.", "Efficiency below $100\\%$ loses a small fraction each cycle, but the losses compound: at $90\\%$, only about $21\\%$ of the perfect count remains after $30$ cycles."⟩,
    ⟨"CRISPR-Cas9 là một hệ cắt ADN có định hướng: đoạn ARN dẫn đường khớp với trình tự cần cắt, còn enzim Cas9 đến đó và cắt.", "CRISPR-Cas9 is a guided DNA cutter: a guide RNA matches the target sequence, and the Cas9 enzyme goes there and cuts."⟩,
    ⟨"Chuyển gen (đưa một gen mới vào sinh vật) khác với chỉnh sửa gen (thay đổi một đoạn có sẵn). Ví dụ, gen insulin người được chuyển vào vi khuẩn để sản xuất insulin.", "Transferring a gene (adding a new gene to an organism) differs from editing a gene (changing a stretch already there). For example, the human insulin gene is moved into bacteria to make insulin."⟩]
  sections := [
    { heading := ⟨"Nhân đôi cộng dồn qua từng chu kì", "Doubling compounds cycle by cycle"⟩, paras := [
      ⟨"Giả sử bắt đầu từ một phân tử ADN. Mỗi chu kì PCR nhân số bản với $1 + E/100$, trong đó $E$ là hiệu suất tính bằng phần trăm. Sau $30$ chu kì, số bản là:",
       "Start from one DNA molecule. Each PCR cycle multiplies the copy number by $1 + E/100$, where $E$ is the efficiency in percent. After $30$ cycles the number of copies is:"⟩,
      ⟨"$N = \\left(1 + \\dfrac{E}{100}\\right)^{30}$, hay $\\log_{10} N = 30\\,\\log_{10}\\left(1 + \\dfrac{E}{100}\\right)$", "$N = \\left(1 + \\dfrac{E}{100}\\right)^{30}$, or $\\log_{10} N = 30\\,\\log_{10}\\left(1 + \\dfrac{E}{100}\\right)$"⟩,
      ⟨"Trong đó $N$ là số bản (không có đơn vị), $E$ là hiệu suất ($\\%$) và $30$ là số chu kì. Mô hình giả định hiệu suất không đổi qua mọi chu kì và chưa hết thuốc thử. Biểu đồ vẽ $\\log_{10} N$ vì $N$ quá lớn để so sánh trên cùng một thang.",
       "Here $N$ is the number of copies (no unit), $E$ is the efficiency ($\\%$) and $30$ is the number of cycles. The model assumes the same efficiency every cycle and reagents not yet used up. The chart plots $\\log_{10} N$ because $N$ is too large to compare on one scale."⟩,
      ⟨"Ví dụ: với $E = 90$, $N = 1.9^{30} \\approx 2.3047 \\times 10^8$, tức khoảng $230$ triệu bản; $\\log_{10} N \\approx 8.3626$. So với $2^{30} = 1\\,073\\,741\\,824$ bản khi hiệu suất hoàn hảo, con số này chỉ bằng khoảng $21\\%$.",
       "Example: with $E = 90$, $N = 1.9^{30} \\approx 2.3047 \\times 10^8$, about $230$ million copies; $\\log_{10} N \\approx 8.3626$. Compared with $2^{30} = 1\\,073\\,741\\,824$ copies at perfect efficiency, this is only about $21\\%$."⟩] },
    { heading := ⟨"Vài giá trị hiệu suất", "A few efficiency values"⟩, paras := [
      ⟨"Bảng dưới đây cho số bản sau $30$ chu kì từ một phân tử. Ở hiệu suất $90\\%$, mỗi chu kì chỉ hụt $5\\%$ so với nhân đôi, nhưng qua $30$ chu kì phần hụt cộng dồn thành gần $80\\%$.",
       "The table gives the copies after $30$ cycles from one molecule. At $90\\%$ efficiency each cycle falls only $5\\%$ short of doubling, but over $30$ cycles the shortfall compounds to nearly $80\\%$."⟩],
      table := some {
        caption := ⟨"Số bản sau $30$ chu kì ứng với các hiệu suất", "Copies after $30$ cycles at each efficiency"⟩,
        header := [⟨"Hiệu suất (%)", "Efficiency (%)"⟩, ⟨"Số bản (xấp xỉ)", "Copies (approx.)"⟩, ⟨"So với hoàn hảo", "Share of perfect"⟩],
        rows := [
          [⟨"$100$", "$100$"⟩, ⟨"$1.07 \\times 10^9$", "$1.07 \\times 10^9$"⟩, ⟨"$100\\%$", "$100\\%$"⟩],
          [⟨"$90$", "$90$"⟩, ⟨"$2.30 \\times 10^8$", "$2.30 \\times 10^8$"⟩, ⟨"$21\\%$", "$21\\%$"⟩],
          [⟨"$80$", "$80$"⟩, ⟨"$4.55 \\times 10^7$", "$4.55 \\times 10^7$"⟩, ⟨"$4\\%$", "$4\\%$"⟩]] } },
    { heading := ⟨"Vì sao PCR không nhân mãi", "Why PCR does not multiply forever"⟩, paras := [
      ⟨"Trong thực tế, đường nhân đôi không kéo dài mãi. Khi enzim, nuclêôtit và mồi cạn dần, tốc độ nhân chậm lại, nên công thức trên chỉ đúng cho các chu kì đầu. Nhờ khả năng khuếch đại này, PCR được dùng trong xét nghiệm, pháp y và nghiên cứu nguồn gốc.",
       "In practice the doubling does not go on forever. As the enzyme, nucleotides and primers run low, the rate slows, so the formula holds only for the early cycles. Because of this power to amplify, PCR is used in testing, forensics and studies of ancestry."⟩] },
    { heading := ⟨"Cắt đúng đích và những điều cần kiểm tra", "Cutting the right site and what to check"⟩, paras := [
      ⟨"CRISPR cắt đúng chỗ đã định, nhưng không tuyệt đối: enzim có thể cắt lệch ở một đoạn gần giống với đích. Sửa gen trong tế bào cơ thể chỉ ảnh hưởng người đó, còn sửa ở phôi hay tế bào sinh sản có thể truyền sang thế hệ sau.",
       "CRISPR cuts at the chosen site, but not with absolute certainty: the enzyme can cut off target at a closely similar sequence. Editing body cells affects only that person, while editing an embryo or reproductive cells can pass to later generations."⟩,
      ⟨"Ăn thực phẩm có ADN, kể cả thực phẩm biến đổi gen, không làm đổi gen của người ăn, vì ADN trong thức ăn được tiêu hóa như mọi ADN khác.",
       "Eating food that contains DNA, including genetically modified food, does not change the eater's genes, because the DNA in food is digested like any other DNA."⟩] }
  ]
  confusions := [
    ⟨"Ăn thực phẩm biến đổi gen sẽ đổi gen của mình: không, ADN trong thức ăn bị tiêu hóa như mọi ADN khác.", "Eating genetically modified food changes your own genes: no, DNA in food is digested like any other DNA."⟩,
    ⟨"Hiệu suất $90\\%$ thì số bản chỉ kém $10\\%$: sai, sau $30$ chu kì chỉ còn khoảng $21\\%$ so với hoàn hảo.", "At $90\\%$ efficiency the copies are only $10\\%$ short: no, after $30$ cycles only about $21\\%$ of the perfect count remains."⟩,
    ⟨"CRISPR luôn cắt đúng tuyệt đối: không, có thể cắt lệch ở những đoạn gần giống với đích.", "CRISPR always cuts exactly right: no, it can cut off target at sequences that closely resemble the intended one."⟩]
  selfCheck := [
    { q := ⟨"Một phân tử ADN với hiệu suất $100\\%$ trong $30$ chu kì PCR cho bao nhiêu bản?", "One DNA molecule with $100\\%$ efficiency over $30$ PCR cycles gives how many copies?"⟩,
      a := ⟨"Mỗi chu kì nhân đôi đúng, nên $N = 2^{30} = 1\\,073\\,741\\,824$ bản, khoảng $1.07 \\times 10^9$.", "Each cycle doubles exactly, so $N = 2^{30} = 1\\,073\\,741\\,824$ copies, about $1.07 \\times 10^9$."⟩ },
    { q := ⟨"Với hiệu suất $90\\%$, số bản sau $30$ chu kì bằng khoảng bao nhiêu phần trăm so với hoàn hảo?", "With $90\\%$ efficiency, what percentage of the perfect count remains after $30$ cycles?"⟩,
      a := ⟨"Tỉ lệ là $1.9^{30} / 2^{30} = 0.95^{30} \\approx 0.2146$, tức khoảng $21\\%$.", "The ratio is $1.9^{30} / 2^{30} = 0.95^{30} \\approx 0.2146$, about $21\\%$."⟩ },
    { q := ⟨"Cắt đúng đích có nghĩa là không có tác dụng phụ không?", "Does cutting at the intended site mean there are no side effects?"⟩,
      a := ⟨"Không. Enzim có thể cắt lệch ở đoạn gần giống với đích, nên phải kiểm tra xem thay đổi xảy ra ở đâu và có ảnh hưởng gì.", "No. The enzyme can cut at a closely similar sequence, so one must check where the change happens and what it affects."⟩ }]
  scene := {
    alt := ⟨"Ba mươi cột tăng dần biểu diễn số bản PCR, cột cuối màu hồng, cạnh đồ thị log10 số bản theo hiệu suất.", "Thirty columns rise cycle by cycle, the last one pink, beside a graph of log10 copies against efficiency."⟩
    altLong := ⟨"Ba mươi cột vàng cao dần theo số chu kì PCR, cột cuối màu hồng, kèm đường trắng nhân đôi hoàn hảo; đồ thị log10 N theo hiệu suất E từ 0 đến 100.", "Thirty amber columns rise with each PCR cycle, the last one pink, with a white line for perfect doubling; a graph shows log10 N against efficiency E from 0 to 100."⟩
    caption := ⟨"Kéo hiệu suất $E$ từ $0$ đến $100\\%$ để thấy $\\log_{10} N$ với $N = (1 + E/100)^{30}$; tại $E = 90$, $\\log_{10} N \\approx 8.3626$. Cột là số bản sau mỗi chu kì trên thang logarit, vạch trắng là nhân đôi hoàn hảo. Mô hình giả định hiệu suất không đổi và chưa hết nguyên liệu.", "Drag the efficiency $E$ from $0$ to $100\\%$ to see $\\log_{10} N$ with $N = (1 + E/100)^{30}$; at $E = 90$, $\\log_{10} N \\approx 8.3626$. Columns are copies after each cycle on a log scale; the white line is perfect doubling. The model assumes constant efficiency and unused reagents."⟩
    labels := [⟨"first", ⟨"Hiệu suất (%)", "Efficiency (%)"⟩⟩, ⟨"result", ⟨"log₁₀(số bản)", "log₁₀(copies)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.CongNgheGen
