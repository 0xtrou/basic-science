import Knowledge.Basic
namespace Knowledge.Data.DieuHoaGen
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "dh-cung-gen", concept := "dieu-hoa-gen",
    statement := ⟨"Hầu hết tế bào của cơ thể có cùng một bộ gen; chúng khác nhau vì bật những gen khác nhau.", "Most cells in the body carry the same set of genes; they differ because they switch on different genes."⟩,
    sources := [sinh 12] },
  { id := "dh-operon", concept := "dieu-hoa-gen",
    statement := ⟨"Ở vi khuẩn E. coli, prôtêin ức chế khóa operon Lac khi không có lactôzơ; có lactôzơ thì các gen tiêu hóa đường này mới hoạt động.", "In the bacterium E. coli, a repressor protein locks the lac operon when no lactose is present; when lactose is present, the genes that digest this sugar can switch on."⟩,
    sources := [sinh 12] },
  { id := "dh-vi-du", concept := "dieu-hoa-gen",
    statement := ⟨"Trong mô hình lũy thừa $2$, nồng độ gấp $2$ lần ngưỡng cho mức bật $80\\%$.", "In the power-two model, a concentration $2$ times the threshold gives $80\\%$ activity."⟩,
    quantity := some ⟨80, 0, "%"⟩, sources := [sinh 12] },
  { id := "dh-tai-lap-trinh", concept := "dieu-hoa-gen",
    statement := ⟨"Năm 2006, thêm $4$ yếu tố điều hòa đã đưa nguyên bào sợi chuột trở lại trạng thái giống tế bào gốc phôi.", "In 2006, adding $4$ regulatory factors returned mouse fibroblasts to a state like embryonic stem cells."⟩,
    quantity := some ⟨4, 0, ""⟩,
    sources := [ext "Takahashi, K. and Yamanaka, S. (2006). Induction of pluripotent stem cells from mouse embryonic and adult fibroblast cultures by defined factors. Cell 126(4), 663-676."] }
]

def lesson : Option Lesson := some {
  slug := "dieu-hoa-gen"
  description := ⟨"Giải thích vì sao tế bào da và tế bào gan khác nhau dù cùng bộ gen, và vì sao mức bật gen đổi mạnh quanh một ngưỡng nồng độ.", "Explain why skin and liver cells differ although they share one genome, and why gene activity changes sharply around a concentration threshold."⟩
  lead := ⟨"Vì sao tế bào da và tế bào gan của bạn trông và làm việc khác hẳn nhau, dù cả hai đều mang cùng một bộ ADN? Câu trả lời là mỗi loại tế bào bật một nhóm gen khác nhau, và việc bật gen thường đổi mạnh quanh một ngưỡng nồng độ.", "Why do your skin and liver cells look and work so differently when both carry the same DNA? Each cell type switches on a different set of genes, and switching often changes sharply around a concentration threshold."⟩
  concepts := ["dieu-hoa-gen"]
  core := [
    ⟨"Hầu hết tế bào trong cơ thể có cùng bộ gen; khác biệt đến từ việc gen nào được bật. Gen được bật thì được phiên mã thành ARN rồi dịch thành prôtêin, gen tắt thì không.", "Most cells share one genome; what differs is which genes are switched on. A switched-on gene is transcribed into RNA and then translated into protein; a switched-off gene is not."⟩,
    ⟨"Mức bật của gen thường tăng nhanh quanh một ngưỡng nồng độ chất hoạt hóa, nên một thay đổi nhỏ gần ngưỡng có thể làm mức bật đổi nhiều nhất.", "Gene activity often rises steeply around an activator threshold, so a small change near the threshold can change activity the most."⟩,
    ⟨"Điều hòa gen diễn ra ở nhiều bước: cách ADN được cuộn gói, phiên mã, xử lí ARN và tổng hợp prôtêin, không chỉ ở một công tắc duy nhất.", "Control happens at many steps: how DNA is packed, transcription, RNA processing and protein making, not only at one switch."⟩,
    ⟨"Vẫn có ngoại lệ với cùng một bộ gen: tế bào trứng và tinh trùng chỉ mang một nửa bộ gen, còn hồng cầu người trưởng thành không có nhân.", "There are exceptions to the one-genome rule: egg and sperm cells carry half a genome, and mature human red blood cells have no nucleus."⟩]
  sections := [
    { heading := ⟨"Đường cong bật gen tính theo ngưỡng", "A switching curve measured in thresholds"⟩, paras := [
      ⟨"Giả sử một chất hoạt hóa gắn vào vùng điều khiển của gen và bật gen. Gọi $x$ là nồng độ chất hoạt hóa chia cho nồng độ $K$ cho mức bật bằng nửa, nên $x$ đo bằng số lần ngưỡng. Theo mô hình, mức bật $A$ tính bằng phần trăm là:",
       "Suppose an activator binds the control region of a gene and switches it on. Let $x$ be the activator concentration divided by the concentration $K$ that gives half activity, so $x$ counts threshold units. The model gives the activity $A$, in percent, as:"⟩,
      ⟨"$A = \\dfrac{100\\,x^2}{1 + x^2}$", "$A = \\dfrac{100\\,x^2}{1 + x^2}$"⟩,
      ⟨"Trong đó $x$ không có đơn vị, $A$ tính bằng $\\%$, và số mũ $2$ tạo ra đường cong Hill. Mô hình giả định chỉ có một chất hoạt hóa, các phản ứng đã cân bằng và số mũ $2$ không đổi.",
       "Here $x$ has no unit, $A$ is in $\\%$, and the exponent $2$ gives a Hill curve. The model assumes one activator, reactions at equilibrium and a fixed exponent of $2$."⟩,
      ⟨"Ví dụ: với $x = 2$, $A = 100 \\times 2^2 / (1 + 2^2) = 100 \\times 4 / 5 = 80\\%$. Nồng độ gấp $2$ lần ngưỡng cho mức bật $80\\%$.",
       "Example: with $x = 2$, $A = 100 \\times 2^2 / (1 + 2^2) = 100 \\times 4 / 5 = 80\\%$. A concentration $2$ times the threshold gives $80\\%$ activity."⟩] },
    { heading := ⟨"Quanh ngưỡng, mức bật đổi nhanh nhất", "Activity changes fastest near the threshold"⟩, paras := [
      ⟨"Bảng dưới đây so sánh mức bật ở vài nồng độ. Từ $0.5$ lên $1$ lần ngưỡng, mức bật tăng $30$ điểm phần trăm; từ $3$ lên $5$ lần ngưỡng, mức bật chỉ tăng khoảng $6$ điểm.",
       "The table compares activity at several concentrations. From $0.5$ to $1$ threshold units, activity rises by $30$ percentage points; from $3$ to $5$ units it rises by only about $6$ points."⟩],
      table := some {
        caption := ⟨"Mức bật theo nồng độ chất hoạt hóa", "Activity against activator concentration"⟩,
        header := [⟨"x (lần ngưỡng)", "x (times threshold)"⟩, ⟨"A (%)", "A (%)"⟩],
        rows := [
          [⟨"$0.5$", "$0.5$"⟩, ⟨"$20$", "$20$"⟩],
          [⟨"$1$", "$1$"⟩, ⟨"$50$", "$50$"⟩],
          [⟨"$2$", "$2$"⟩, ⟨"$80$", "$80$"⟩],
          [⟨"$3$", "$3$"⟩, ⟨"$90$", "$90$"⟩],
          [⟨"$5$", "$5$"⟩, ⟨"$96.2$", "$96.2$"⟩]] } },
    { heading := ⟨"Một ví dụ nhỏ: operon Lac", "A small example: the lac operon"⟩, paras := [
      ⟨"Vi khuẩn E. coli cho thấy cùng ý tưởng theo cách đơn giản hơn. Khi không có lactôzơ, prôtêin ức chế bám vào operon Lac và giữ các gen tiêu hóa đường ở trạng thái tắt. Khi có lactôzơ, phân tử này gắn vào prôtêin ức chế, làm nó nhả ra, và các gen mới bật lên.",
       "The bacterium E. coli shows the same idea in a simpler way. Without lactose, a repressor protein sits on the lac operon and keeps the sugar-digesting genes off. When lactose is present, it binds the repressor and releases it, so the genes switch on."⟩] },
    { heading := ⟨"Một bộ gen, nhiều đặc tính", "One genome, many traits"⟩, paras := [
      ⟨"Điều hòa gen không thay đổi chuỗi ADN, nhưng các dấu hóa học gắn trên ADN có thể giữ lại qua nhiều lần phân chia, giúp tế bào gan vẫn là tế bào gan. Một số tế bào miễn dịch còn sắp xếp lại các đoạn gen của chính mình.",
       "Gene control does not change the DNA sequence, but chemical marks on DNA can be kept through many divisions, helping a liver cell stay a liver cell. Some immune cells even rearrange parts of their own genes."⟩] }
  ]
  confusions := [
    ⟨"Tế bào da và tế bào gan mang bộ gen khác nhau: không, chúng có cùng bộ gen; khác nhau ở những gen nào được bật.", "Skin and liver cells carry different genomes: no, they share one genome; they differ in which genes are switched on."⟩,
    ⟨"Gen đã có trong tế bào thì luôn hoạt động: không, gen còn phải được bật, và trong mỗi tế bào có rất nhiều gen đang tắt.", "A gene that is present is always active: no, it must still be switched on, and in any given cell many genes are off."⟩,
    ⟨"Tế bào đã biệt hóa không bao giờ đổi được: không, năm 2006 bốn yếu tố điều hòa đã đưa tế bào chuột trở lại trạng thái giống tế bào gốc phôi.", "A specialised cell can never change: no, in 2006 four regulatory factors returned mouse cells to a state like embryonic stem cells."⟩]
  selfCheck := [
    { q := ⟨"Theo mô hình trên, nồng độ chất hoạt hóa tăng từ $1$ lên $2$ lần ngưỡng thì mức bật tăng từ bao nhiêu lên bao nhiêu?", "In this model, if the activator concentration rises from $1$ to $2$ threshold units, how far does activity rise?"⟩,
      a := ⟨"Ở $x = 1$, $A = 100 \\times 1 / 2 = 50\\%$; ở $x = 2$, $A = 80\\%$. Mức bật tăng từ $50\\%$ lên $80\\%$, tức thêm $30$ điểm phần trăm.", "At $x = 1$, $A = 100 \\times 1 / 2 = 50\\%$; at $x = 2$, $A = 80\\%$. Activity rises from $50\\%$ to $80\\%$, an increase of $30$ percentage points."⟩ },
    { q := ⟨"Tế bào da và tế bào gan có khác nhau về bộ ADN không? Vì sao chúng khác nhau về hình dạng và chức năng?", "Do skin and liver cells differ in their DNA? Why do they differ in shape and function?"⟩,
      a := ⟨"Không, phần lớn chúng mang cùng bộ gen. Chúng khác nhau vì mỗi loại bật một nhóm gen khác nhau, nên tổng hợp các prôtêin khác nhau.", "No, most of their genome is the same. They differ because each type switches on a different set of genes, so it makes different proteins."⟩ },
    { q := ⟨"Nếu nồng độ chất hoạt hóa giảm từ $1$ xuống $0.5$ lần ngưỡng, mức bật giảm bao nhiêu điểm phần trăm? Vì sao đây là một thay đổi lớn?", "If the activator concentration falls from $1$ to $0.5$ threshold units, by how many percentage points does activity fall? Why is this a large change?"⟩,
      a := ⟨"Mức bật giảm từ $50\\%$ xuống $20\\%$, tức $30$ điểm. Thay đổi lớn vì nó nằm ngay vùng quanh ngưỡng, nơi đường cong dốc lên nhanh.", "Activity falls from $50\\%$ to $20\\%$, a drop of $30$ points. The change is large because it sits right around the threshold, where the curve rises steeply."⟩ }]
  scene := {
    alt := ⟨"Bốn mươi tế bào chung một gen, đèn cam là đang bật, đèn xanh là tắt, hạt hồng là chất điều hòa; đồ thị mức bật theo nồng độ.", "Forty cells share one gene: amber lamps are on, blue are off, pink beads are the activator; a graph shows activity against concentration."⟩
    altLong := ⟨"Bốn mươi tế bào chung một gen; đèn cam là đang bật, đèn xanh là tắt, và số hạt hồng tăng khi nồng độ x tăng, cạnh đồ thị mức bật A theo x.", "Forty cells share one gene; amber lamps are on and blue are off, with more pink activator beads as x rises, beside a graph of activity A against x."⟩
    caption := ⟨"Kéo $x$ từ $0$ đến $5$ lần ngưỡng để thấy mức bật tăng theo $A = 100x^2/(1+x^2)$; tại $x = 2$, $A = 80\\%$. Tế bào và hạt chỉ là minh họa. Mô hình là đường cong Hill đơn giản với một chất hoạt hóa.", "Drag $x$ from $0$ to $5$ threshold units to see activity rise as $A = 100x^2/(1+x^2)$; at $x = 2$, $A = 80\\%$. The cells and beads are illustrations. The model is a simple Hill curve with one activator."⟩
    labels := [⟨"first", ⟨"x (lần ngưỡng)", "x (times threshold)"⟩⟩, ⟨"result", ⟨"Mức bật (%)", "Activity (%)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.DieuHoaGen
