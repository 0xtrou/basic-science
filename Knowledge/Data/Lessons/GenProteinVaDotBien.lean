import Knowledge.Basic
namespace Knowledge.Data.GenProteinVaDotBien
open Knowledge

private def sinhB (lop bai : Nat) (vi en : String) : Source := { subject := .sinh, lop, bai := some bai, baiTitle := some ⟨vi, en⟩ }
private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }
private def citeIngram : String := "Ingram, V. M. (1957). Gene mutations in human haemoglobin: the chemical difference between normal and sickle cell haemoglobin. Nature 180, 326-328."

def facts : List Fact := [
  { id := "gp-bo-ba", concept := "ma-di-truyen",
    statement := ⟨"Mã di truyền đọc theo từng bộ ba bazơ (côdon); có $4^3 = 64$ bộ ba.",
                  "The genetic code is read in triplets of bases (codons); there are $4^3 = 64$ triplets."⟩,
    quantity := some ⟨64, 0, ""⟩, sources := [sinhB 12 1 "Gen, mã di truyền và quá trình nhân đôi ADN" "Genes, the genetic code and DNA replication"] },
  { id := "gp-bo-ba-ket-thuc", concept := "ma-di-truyen",
    statement := ⟨"Trong $64$ bộ ba có $3$ bộ ba kết thúc (UAA, UAG, UGA) và $1$ bộ ba mở đầu AUG, mã hóa mêtiônin.",
                  "Of the $64$ triplets, $3$ are stop codons (UAA, UAG, UGA), and AUG is the start codon, which also codes methionine."⟩,
    quantity := some ⟨3, 0, ""⟩, sources := [sinhB 12 1 "Gen, mã di truyền và quá trình nhân đôi ADN" "Genes, the genetic code and DNA replication"] },
  { id := "gp-thoai-hoa", concept := "ma-di-truyen",
    statement := ⟨"$61$ bộ ba còn lại mã hóa chỉ $20$ axit amin, nên nhiều bộ ba cùng mã cho một axit amin (mã có tính thoái hóa).",
                  "The other $61$ triplets code for only $20$ amino acids, so several triplets share one amino acid (the code is degenerate)."⟩,
    quantity := some ⟨61, 0, ""⟩, sources := [sinhB 12 1 "Gen, mã di truyền và quá trình nhân đôi ADN" "Genes, the genetic code and DNA replication"] },
  { id := "gp-phien-ma", concept := "phien-ma-dich-ma",
    statement := ⟨"Phiên mã: một đoạn ADN (gen) được chép thành mARN, trong đó T được thay bằng U.",
                  "Transcription: a DNA segment (a gene) is copied into mRNA, with U replacing T."⟩,
    sources := [sinhB 12 2 "Phiên mã và dịch mã" "Transcription and translation"] },
  { id := "gp-dich-ma", concept := "phien-ma-dich-ma",
    statement := ⟨"Dịch mã: ribôxôm đọc mARN từng bộ ba và nối các axit amin thành chuỗi prôtêin, bắt đầu từ AUG và dừng ở bộ ba kết thúc.",
                  "Translation: the ribosome reads mRNA one triplet at a time and joins amino acids into a protein chain, starting at AUG and stopping at a stop codon."⟩,
    sources := [sinhB 12 2 "Phiên mã và dịch mã" "Transcription and translation"] },
  { id := "gp-tan-so-dot-bien-min", concept := "dot-bien-gen",
    statement := ⟨"Tần số đột biến tự nhiên của một gen khoảng $10^{-6}$ đến $10^{-4}$ cho mỗi thế hệ (giá trị nhỏ).",
                  "The natural mutation frequency of a gene is about $10^{-6}$ to $10^{-4}$ per generation (a small value)."⟩,
    quantity := some ⟨1, -6, ""⟩, sources := [sinhB 12 4 "Đột biến gen" "Gene mutations"] },
  { id := "gp-tan-so-dot-bien-max", concept := "dot-bien-gen",
    statement := ⟨"Giá trị lớn của khoảng đó là $10^{-4}$.",
                  "The upper end of that range is $10^{-4}$."⟩,
    quantity := some ⟨1, -4, ""⟩, sources := [sinhB 12 4 "Đột biến gen" "Gene mutations"] },
  { id := "gp-hbb-do-dai", concept := "dot-bien-gen",
    statement := ⟨"Chuỗi β của hêmôglôbin người gồm $146$ axit amin.",
                  "The β chain of human haemoglobin has $146$ amino acids."⟩,
    quantity := some ⟨146, 0, ""⟩, sources := [ext citeIngram] },
  { id := "gp-hbb-vi-tri", concept := "dot-bien-gen",
    statement := ⟨"Bệnh hồng cầu hình liềm do đột biến thay thế một bazơ (A → T) làm axit amin thứ $6$ của chuỗi β đổi từ axit glutamic thành valin.",
                  "Sickle cell disease is caused by a base substitution (A → T) that changes amino acid $6$ of the β chain from glutamic acid to valine."⟩,
    quantity := some ⟨6, 0, ""⟩, sources := [ext citeIngram] },
  { id := "gp-down", concept := "dot-bien-gen",
    statement := ⟨"Hội chứng Đao do thừa một nhiễm sắc thể số $21$: đa số người bệnh có $47$ nhiễm sắc thể thay vì $46$.",
                  "Down syndrome results from an extra chromosome $21$: most affected people have $47$ chromosomes instead of $46$."⟩,
    quantity := some ⟨47, 0, ""⟩, sources := [sinhB 12 6 "Đột biến số lượng nhiễm sắc thể" "Chromosome number mutations"] }]

def lesson : Option Lesson := some {
  slug := "gen-protein-va-dot-bien"
  description := ⟨"Ba bazơ mã hóa một axit amin: đổi một bazơ có thể đổi cả prôtêin, như trong bệnh hồng cầu hình liềm.", "Three bases code one amino acid; changing one base can change a whole protein, as in sickle cell disease."⟩
  lead := ⟨"Ba bazơ liên tiếp được đọc thành một axit amin, và $20$ axit amin xây nên mọi prôtêin. Vậy vì sao đổi đúng một bazơ có khi chẳng ảnh hưởng gì, còn có khi gây bệnh nặng?", "Three consecutive bases are read as one amino acid, and $20$ amino acids build every protein. So why can changing a single base do nothing at all, while sometimes it causes serious disease?"⟩
  concepts := ["ma-di-truyen", "phien-ma-dich-ma", "dot-bien-gen"]
  core := [
    ⟨"**Gen** là đoạn ADN mã hóa một prôtêin hoặc ARN; thông tin đi theo chiều ADN → mARN → prôtêin.", "A **gene** is a stretch of DNA that codes for a protein or an RNA; information flows DNA → mRNA → protein."⟩,
    ⟨"Mã di truyền là bộ ba: $64$ bộ ba, trong đó $61$ mã hóa $20$ axit amin, $3$ là tín hiệu kết thúc; AUG vừa là bộ ba mở đầu vừa mã hóa mêtiônin.", "The code is made of triplets: $64$ in all, $61$ code for $20$ amino acids and $3$ signal the end; AUG is both the start signal and the codon for methionine."⟩,
    ⟨"**Phiên mã** chép ADN thành mARN (T đổi thành U); **dịch mã** đọc mARN từng bộ ba để nối các axit amin thành chuỗi prôtêin.", "**Transcription** copies DNA into mRNA (T becomes U); **translation** reads mRNA triplet by triplet to join amino acids into a protein chain."⟩,
    ⟨"**Đột biến gen** đổi trình tự bazơ: thay một bazơ có thể đồng nghĩa, sai nghĩa hoặc vô nghĩa; thêm hay mất một bazơ làm lệch khung đọc. Đột biến nhiễm sắc thể như hội chứng Đao đổi số lượng nhiễm sắc thể.", "**Gene mutations** change the base sequence: a substitution can be silent, missense or nonsense, and inserting or deleting a base shifts the reading frame. Chromosome mutations such as Down syndrome change the chromosome number."⟩]
  sections := [
    { heading := ⟨"Từ gen đến prôtêin: công thức đếm axit amin", "From gene to protein: counting amino acids"⟩, paras := [
      ⟨"Bắt đầu từ bộ ba AUG, một đoạn mARN gồm $n$ bazơ sẽ có $\\dfrac{n}{3}$ bộ ba. Bộ ba cuối cùng là tín hiệu kết thúc, không mã hóa axit amin, nên số axit amin tạo được là:", "Starting from the AUG codon, an mRNA stretch of $n$ bases holds $\\dfrac{n}{3}$ triplets. The last one is a stop signal that codes no amino acid, so the number of amino acids made is:"⟩,
      ⟨"$N_{\\mathrm{aa}} = \\left\\lfloor \\dfrac{n}{3} \\right\\rfloor - 1$", "$N_{\\mathrm{aa}} = \\left\\lfloor \\dfrac{n}{3} \\right\\rfloor - 1$"⟩,
      ⟨"Trong đó $n$ là số bazơ (từ bộ ba mở đầu đến hết vùng mã hóa), $\\lfloor\\,\\cdot\\,\\rfloor$ là phần nguyên (làm tròn xuống) và $N_{\\mathrm{aa}}$ là số axit amin. Mô hình giả định bộ ba đủ cuối cùng là bộ ba kết thúc và khung đọc không bị lệch. Ví dụ $n = 30$: có $10$ bộ ba, trong đó $9$ mã hóa axit amin và $1$ là tín hiệu dừng, nên $N_{\\mathrm{aa}} = 9$.", "Here $n$ is the number of bases from the start codon to the end of the coding region, $\\lfloor\\,\\cdot\\,\\rfloor$ is rounding down, and $N_{\\mathrm{aa}}$ is the number of amino acids. The model assumes the last complete triplet is the stop codon and the reading frame is not shifted. Example $n = 30$: there are $10$ triplets, $9$ code amino acids and $1$ is a stop, so $N_{\\mathrm{aa}} = 9$."⟩] },
    { heading := ⟨"Bộ ba và bảng mã", "Triplets and the code table"⟩, paras := [
      ⟨"mARN có $4$ loại bazơ: A, U, G, X. Ghép ba bazơ lại cho $4^3 = 64$ bộ ba khác nhau. Đó là đủ để mã hóa $20$ axit amin cùng các tín hiệu dừng.", "mRNA has $4$ bases: A, U, G and X. Taking three at a time gives $4^3 = 64$ different triplets, enough for $20$ amino acids plus stop signals."⟩] },
    { heading := ⟨"Phiên mã và dịch mã: một ví dụ", "Transcription and translation: an example"⟩, paras := [
      ⟨"Mạch mã hóa của ADN là ATG GTG CAT. Sau phiên mã, mARN là AUG GUG CAU. Ribôxôm đọc từng bộ ba: AUG mã hóa mêtiônin, GUG mã hóa valin, CAU mã hóa histiđin. Chuỗi prôtêin là Met – Val – His.", "The coding strand of DNA reads ATG GTG CAT. After transcription the mRNA is AUG GUG CAU. The ribosome reads each triplet: AUG codes methionine, GUG codes valine, CAU codes histidine. The protein chain is Met – Val – His."⟩] },
    { heading := ⟨"Khi một chữ cái đổi", "When one letter changes"⟩, paras := [
      ⟨"Thay một bazơ có ba kết cục: đồng nghĩa (GGC và GGA đều mã hóa glyxin, không đổi prôtêin), sai nghĩa (GAG thành GUG, mã hóa valin thay vì axit glutamic) và vô nghĩa (đổi thành UAA, tín hiệu dừng sớm).", "A substitution has three outcomes: silent (GGC and GGA both code glycine, so the protein is unchanged), missense (GAG becomes GUG, coding valine instead of glutamic acid) or nonsense (a change to UAA, a premature stop)."⟩,
      ⟨"Hồng cầu hình liềm là ví dụ về sai nghĩa. Chuỗi β của hêmôglôbin người có $146$ axit amin. Axit glutamic ở vị trí thứ $6$ của chuỗi trưởng thành (không kể Met mở đầu, nên đó là bộ ba thứ $7$ của gen) bị thay bằng valin. Khi thiếu oxi, hêmôglôbin này kết tụ và làm hồng cầu cong thành hình liềm.", "Sickle cell is a missense example. The human β chain has $146$ amino acids. Glutamic acid at position $6$ of the mature chain (the starting Met is not counted, so it is codon $7$ of the gene) is replaced by valine. Without enough oxygen, this haemoglobin clumps and bends red cells into a sickle shape."⟩] },
    { heading := ⟨"Đột biến hiếm nhưng có thật", "Mutations are rare but real"⟩, paras := [
      ⟨"Tần số đột biến tự nhiên của một gen khoảng $10^{-6}$ đến $10^{-4}$ cho mỗi thế hệ, nên đột biến ở một gen cụ thể là hiếm. Nhưng bộ gen người có hàng chục nghìn gen, nên đột biến xuất hiện ở đâu đó là chuyện thường. Ở cấp nhiễm sắc thể, hội chứng Đao do thừa nhiễm sắc thể số $21$: đa số người bệnh có $47$ nhiễm sắc thể thay vì $46$.", "The natural mutation frequency of a gene is about $10^{-6}$ to $10^{-4}$ per generation, so a mutation in one particular gene is rare. The human genome has tens of thousands of genes, so mutations somewhere are common. At the chromosome level, Down syndrome comes from an extra chromosome $21$: most affected people have $47$ chromosomes instead of $46$."⟩] }]
  confusions := [
    ⟨"Đột biến không phải lúc nào cũng có hại: nhiều đột biến đồng nghĩa không làm đổi prôtêin.", "Mutations are not always harmful: many silent changes leave the protein unchanged."⟩,
    ⟨"Thêm hay mất một bazơ nghiêm trọng hơn thay một bazơ, vì nó làm lệch khung đọc và đổi toàn bộ phần sau.", "Inserting or deleting a base is more serious than a substitution, because it shifts the reading frame and changes everything after it."⟩,
    ⟨"Chữ T chỉ có trong ADN; mARN dùng U thay cho T.", "T appears only in DNA; mRNA uses U in place of T."⟩]
  selfCheck := [
    { q := ⟨"Bộ ba GGC đổi thành GGA. Đột biến này thuộc loại nào, và vì sao?", "The triplet GGC changes to GGA. What type of mutation is this, and why?"⟩, a := ⟨"Đồng nghĩa: GGA và GGC đều mã hóa glyxin, nên chuỗi prôtêin không đổi.", "Silent: GGA and GGC both code glycine, so the protein chain is unchanged."⟩ },
    { q := ⟨"Mất một bazơ gần đầu vùng mã hóa thì chuỗi prôtêin ra sao?", "What happens to the protein chain if one base is lost near the start of the coding region?"⟩, a := ⟨"Khung đọc bị lệch, mọi bộ ba sau đó đổi; phần prôtêin sau điểm đột biến thường khác hẳn.", "The reading frame shifts and every later triplet changes, so the protein beyond that point is usually completely different."⟩ },
    { q := ⟨"Một đoạn mARN dài $30$ bazơ tính từ bộ ba AUG, kể cả bộ ba kết thúc ở cuối, mã hóa bao nhiêu axit amin?", "An mRNA stretch of $30$ bases counted from the AUG codon, including the final stop codon, codes for how many amino acids?"⟩, a := ⟨"$\\left\\lfloor 30/3 \\right\\rfloor - 1 = 10 - 1 = 9$ axit amin.", "$\\left\\lfloor 30/3 \\right\\rfloor - 1 = 10 - 1 = 9$ amino acids."⟩ }]
  scene := {
    alt := ⟨"Vạch màu là bazơ, ba vạch là một bộ ba; hạt cam là axit amin; đồ thị số axit amin theo số bazơ bên cạnh.", "Bars are bases, three bars form a codon; amber beads are amino acids; a graph of amino acids against bases sits beside them."⟩
    altLong := ⟨"Mỗi vạch là một bazơ, cứ ba vạch cùng màu là một bộ ba. Hạt cam là axit amin. Bộ ba kết thúc cuối cùng màu hồng không mã hóa axit amin. Đồ thị bậc thang ⌊n/3⌋ − 1 từ 6 đến 60 bazơ chỉ điểm đang chọn.", "Each bar is a base, and three bars of one colour form a codon. Amber beads are amino acids; the pink final codon is a stop and codes none. A stepped graph of ⌊n/3⌋ − 1 from 6 to 60 bases marks the chosen point."⟩
    caption := ⟨"Kéo $n$ từ $6$ đến $60$ bazơ để thấy số axit amin; ví dụ $n = 30$ cho $9$ axit amin. Công thức $\\lfloor n/3 \\rfloor - 1$ giả định khung đọc đúng và bộ ba cuối là tín hiệu dừng; hình vẽ không theo tỉ lệ.", "Drag $n$ from $6$ to $60$ bases to see the amino acid count; example $n = 30$ gives $9$ amino acids. The formula $\\lfloor n/3 \\rfloor - 1$ assumes the correct reading frame and a final stop codon; the drawing is not to scale."⟩
    labels := [⟨"first", ⟨"n (bazơ)", "n (bases)"⟩⟩, ⟨"result", ⟨"Axit amin", "Amino acids"⟩⟩]
  }
}
end Knowledge.Data.GenProteinVaDotBien
