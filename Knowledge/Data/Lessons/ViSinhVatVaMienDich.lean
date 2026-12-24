import Knowledge.Basic
namespace Knowledge.Data.ViSinhVatVaMienDich
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

/-- Facts of lesson `vi-sinh-vat-va-mien-dich`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "vs-thoi-gian-the-he", concept := "vi-khuan",
    statement := ⟨"Vi khuẩn $\\mathrm{E.\\,coli}$ trong điều kiện thuận lợi phân đôi sau khoảng $20\\,\\text{phút}$.",
                  "Under favourable conditions, $\\mathrm{E.\\,coli}$ bacteria divide about every $20\\,\\mathrm{min}$."⟩,
    quantity := some ⟨20, 0, "min"⟩,
    sources := [ext "Madigan, M. T., Bender, K. S., Buckley, D. H., Sattley, W. M. and Stahl, D. A. (2018). Brock Biology of Microorganisms, 15th ed. Pearson."] },
  { id := "vs-kich-thuoc-vi-khuan", concept := "vi-khuan",
    statement := ⟨"Vi khuẩn dài cỡ vài micrômét ($\\mathrm{E.\\,coli}$ khoảng $2\\,\\mu\\mathrm{m}$).",
                  "Bacteria measure a few micrometres across ($\\mathrm{E.\\,coli}$ about $2\\,\\mu\\mathrm{m}$)."⟩,
    quantity := some ⟨2, -6, "m"⟩,
    sources := [ext "Madigan, M. T., Bender, K. S., Buckley, D. H., Sattley, W. M. and Stahl, D. A. (2018). Brock Biology of Microorganisms, 15th ed. Pearson."] },
  { id := "vs-kich-thuoc-virut", concept := "virus",
    statement := ⟨"Virut nhỏ hơn vi khuẩn nhiều lần, cỡ $20$ đến $300\\,\\mathrm{nm}$ (virut cúm khoảng $100\\,\\mathrm{nm}$).",
                  "Viruses are many times smaller than bacteria, about $20$ to $300\\,\\mathrm{nm}$ (influenza virus about $100\\,\\mathrm{nm}$)."⟩,
    quantity := some ⟨100, -9, "m"⟩,
    sources := [sinh 10] },
  { id := "vs-virut-khong-te-bao", concept := "virus",
    statement := ⟨"Virut không có cấu tạo tế bào: chỉ có lõi axit nuclêic (ADN hoặc ARN) và vỏ prôtêin; chỉ nhân lên trong tế bào chủ.",
                  "A virus has no cell structure: it has only a nucleic-acid core (DNA or RNA) and a protein coat, and it multiplies only inside a host cell."⟩,
    sources := [sinh 10] },
  { id := "vs-khang-the", concept := "mien-dich",
    statement := ⟨"Kháng thể là prôtêin do tế bào lympho B tiết ra, nhận diện đúng một loại kháng nguyên của mầm bệnh.",
                  "Antibodies are proteins released by B lymphocytes, and each one recognises a specific antigen of a pathogen."⟩,
    sources := [sinh 8] },
  { id := "vs-vac-xin", concept := "mien-dich",
    statement := ⟨"Vắc xin đưa mầm bệnh đã làm yếu hoặc bất hoạt, một mảnh của nó, hoặc chỉ dẫn (mARN) để tạo mảnh đó vào cơ thể để cơ thể tạo trí nhớ miễn dịch mà không bị bệnh nặng.",
                  "A vaccine introduces a weakened or inactivated pathogen, a piece of one, or instructions (mRNA) to make that piece, so the body builds immune memory without serious illness."⟩,
    sources := [sinh 8] },
  { id := "vs-ngan-xich", concept := "mien-dich",
    statement := ⟨"Một người nhiễm bệnh truyền cho trung bình $R_0$ người khác trong quần thể chưa miễn dịch; ngưỡng miễn dịch cộng đồng là $1 - 1/R_0$ (mô hình giả định mọi người tiếp xúc như nhau và người đã miễn dịch không lây).",
                  "One infected person passes the disease on to an average of $R_0$ others in a population with no immunity; the herd-immunity threshold is $1 - 1/R_0$ (a model assuming everyone mixes equally and immune people never transmit)."⟩,
    sources := [ext "Madigan, M. T., Bender, K. S., Buckley, D. H., Sattley, W. M. and Stahl, D. A. (2018). Brock Biology of Microorganisms, 15th ed. Pearson."] }]

def lesson : Option Lesson := some {
  slug := "vi-sinh-vat-va-mien-dich"
  description := ⟨"Vi khuẩn nhân đôi theo công thức N = 2^(t/20), và cách virut, kháng thể, vắc xin tác động lên cơ thể.", "How bacteria grow as N = 2^(t/20), and how viruses, antibodies and vaccines act in the body."⟩
  lead := ⟨"Một vết xước nhỏ có thể nhiễm trùng nhanh đến bất ngờ. Vì sao vi khuẩn nhân lên nhanh như vậy, và vì sao một mũi vắc xin giúp cơ thể tránh được bệnh nặng?", "A small scratch can become infected surprisingly fast. Why do bacteria multiply so quickly, and how can one vaccine shot help the body avoid serious illness?"⟩
  concepts := ["vi-khuan", "virus", "mien-dich"]
  core := [
    ⟨"Vi khuẩn là tế bào nhân sơ, phân đôi khoảng mỗi $20\\,\\text{phút}$ khi điều kiện thuận lợi, nên số lượng tăng theo cấp số nhân.", "Bacteria are prokaryotic cells that divide about every $20\\,\\mathrm{min}$ under good conditions, so their numbers grow exponentially."⟩,
    ⟨"Virut không phải tế bào: chỉ có lõi axit nuclêic và vỏ prôtêin, nhỏ hơn vi khuẩn nhiều lần, và phải dùng bộ máy của tế bào chủ để nhân lên.", "A virus is not a cell: it has only a nucleic-acid core inside a protein coat, is many times smaller than a bacterium, and copies itself using its host cell's machinery."⟩,
    ⟨"Cơ thể có ba lớp phòng thủ: da và niêm mạc, miễn dịch không đặc hiệu, và miễn dịch đặc hiệu nhờ kháng thể do tế bào lympho B tiết ra.", "The body has three lines of defence: skin and mucous membranes, non-specific immunity, and specific immunity, in which B lymphocytes release antibodies."⟩,
    ⟨"Vắc xin cho hệ miễn dịch làm quen với mầm bệnh trước, nên khi gặp mầm thật, cơ thể phản ứng nhanh và mạnh hơn.", "A vaccine lets the immune system learn the pathogen in advance, so it responds faster and more strongly to the real one."⟩]
  sections := [
    { heading := ⟨"Vi khuẩn nhân đôi theo cấp số nhân", "Bacteria double in an exponential pattern"⟩, paras := [
      ⟨"Với một vi khuẩn ban đầu, số lượng sau thời gian $t$ được tính bằng công thức:", "Starting from one bacterium, the number after a time $t$ is given by:"⟩,
      ⟨"$N = 2^{t/20}$", "$N = 2^{t/20}$"⟩,
      ⟨"Trong đó $N$ là số vi khuẩn, $t$ là thời gian tính bằng phút và $20$ là thời gian thế hệ (phút) của một lần phân đôi. Mô hình giả định mỗi vi khuẩn phân đôi đúng sau $20$ phút, thức ăn không giới hạn và không con nào chết. Vi khuẩn là [tế bào nhân sơ](lesson:te-bao), không có nhân được bao màng.", "Here $N$ is the number of bacteria, $t$ the time in minutes and $20$ the generation time in minutes. The model assumes each bacterium divides exactly every $20$ minutes, food is unlimited and no cell dies. Bacteria are [prokaryotic cells](lesson:te-bao), with no membrane-bound nucleus."⟩,
      ⟨"Ví dụ: với $t = 60\\,\\text{phút}$, $N = 2^{60/20} = 2^3 = 8$ con. Sau $10$ giờ ($t = 600$), $N = 2^{30} \\approx 1.07 \\times 10^9$ con; trong thực tế thức ăn sẽ cạn trước khi đạt được con số đó.", "Example: at $t = 60\\,\\mathrm{min}$, $N = 2^{60/20} = 2^3 = 8$ bacteria. After $10$ hours ($t = 600$), $N = 2^{30} \\approx 1.07 \\times 10^9$; in practice the food runs out long before that number is reached."⟩] },
    { heading := ⟨"Virut: ranh giới của sự sống", "Viruses: on the edge of life"⟩, paras := [
      ⟨"Vi khuẩn có kích thước cỡ vài micrômét, còn virut cỡ $20$ đến $300\\,\\mathrm{nm}$, virut cúm khoảng $100\\,\\mathrm{nm}$. Virut không tự trao đổi chất hay phân đôi. Nó đưa vật liệu [di truyền](lesson:adn-di-truyen) của mình vào tế bào chủ, và tế bào chủ sẽ tạo ra nhiều virut mới. Vì vậy kháng sinh, vốn tác động lên vi khuẩn, không diệt được virut.", "Bacteria measure a few micrometres; viruses are about $20$ to $300\\,\\mathrm{nm}$, and flu viruses about $100\\,\\mathrm{nm}$. A virus does not metabolise or divide on its own. It delivers its [genetic material](lesson:adn-di-truyen) into a host cell, which then makes new viruses. That is why antibiotics, which act on bacteria, cannot kill viruses."⟩] },
    { heading := ⟨"Hàng phòng thủ và vắc xin", "Defences and vaccines"⟩, paras := [
      ⟨"Da và niêm mạc là hàng rào đầu tiên. Nếu mầm bệnh vượt qua, miễn dịch không đặc hiệu như thực bào và sốt tấn công ngay. Miễn dịch đặc hiệu sau đó tạo kháng thể, mỗi loại nhận diện đúng một kháng nguyên của mầm bệnh, và để lại tế bào nhớ giúp phản ứng nhanh hơn ở lần sau.", "Skin and mucous membranes form the first barrier. If a pathogen gets past them, non-specific defences such as phagocytosis and fever respond at once. Specific immunity then makes antibodies, each recognising one antigen of the pathogen, and leaves memory cells that respond faster next time."⟩,
      ⟨"Vắc xin đưa mầm bệnh đã làm yếu hoặc bất hoạt, một mảnh của nó, hoặc chỉ dẫn (mARN) để tạo mảnh đó vào cơ thể. Cơ thể tạo trí nhớ miễn dịch mà không phải chịu bệnh nặng như khi nhiễm thật.", "A vaccine introduces a weakened or inactivated pathogen, a piece of one, or instructions (mRNA) to make that piece. The body builds immune memory without suffering the severe illness of a real infection."⟩] },
    { heading := ⟨"Dịch bệnh và miễn dịch cộng đồng", "Epidemics and herd immunity"⟩, paras := [
      ⟨"Khi quần thể chưa miễn dịch, một người nhiễm bệnh lây cho trung bình $R_0$ người khác. Khi tỉ lệ người miễn dịch vượt $1 - 1/R_0$, mỗi ca bệnh chỉ lây được cho ít hơn một người nên dịch tự tắt. Mô hình này giả định mọi người tiếp xúc như nhau và người đã miễn dịch không lây. Với $R_0 = 3$, ngưỡng là $67\\%$; với $R_0 = 12$, ngưỡng là $92\\%$.", "In a population with no immunity, one infected person infects an average of $R_0$ others. Once the immune share passes $1 - 1/R_0$, each case infects fewer than one other person on average, and the outbreak dies out. The model assumes everyone mixes equally and immune people never transmit. With $R_0 = 3$ the threshold is $67\\%$; with $R_0 = 12$ it is $92\\%$."⟩] }]
  confusions := [
    ⟨"Kháng sinh không chữa cúm, vì cúm do virut gây ra; kháng sinh chỉ diệt vi khuẩn.", "Antibiotics do not cure flu, because flu is caused by a virus; antibiotics only kill bacteria."⟩,
    ⟨"Vắc xin không gây ra bệnh nặng mà nó phòng ngừa: nó dùng mầm bệnh đã bị làm yếu hoặc bất hoạt, một mảnh của mầm bệnh, hoặc chỉ dẫn (mARN) để tế bào tự tạo mảnh đó.", "A vaccine does not cause the serious disease it prevents: it uses a weakened or inactivated pathogen, a piece of one, or instructions (mRNA) for cells to make that piece."⟩,
    ⟨"Miễn dịch cộng đồng không có nghĩa là để nhiều người mắc bệnh; tiêm phòng đưa người vào nhóm miễn dịch.", "Herd immunity does not mean letting many people get sick; vaccination moves people into the immune group."⟩]
  selfCheck := [
    { q := ⟨"Một vi khuẩn sau $2$ giờ, với thời gian thế hệ $20\\,\\text{phút}$, tạo ra bao nhiêu con?", "One bacterium after $2$ hours, with a $20\\,\\mathrm{min}$ generation time, produces how many cells?"⟩,
      a := ⟨"$t = 120$, nên $N = 2^{120/20} = 2^6 = 64$ con.", "$t = 120$, so $N = 2^{120/20} = 2^6 = 64$ cells."⟩ },
    { q := ⟨"Nếu $R_0 = 4$, cần bao nhiêu phần trăm dân số miễn dịch để dịch tự tắt?", "If $R_0 = 4$, what share of the population must be immune for the outbreak to die out?"⟩,
      a := ⟨"$1 - 1/4 = 0.75$, tức $75\\%$.", "$1 - 1/4 = 0.75$, that is $75\\%$."⟩ },
    { q := ⟨"Vì sao kháng sinh không chữa được cúm?", "Why can antibiotics not cure flu?"⟩,
      a := ⟨"Cúm do virut gây ra, còn kháng sinh chỉ tác động lên vi khuẩn, nên không diệt được virut.", "Flu is caused by a virus, and antibiotics act only on bacteria, so they cannot destroy the virus."⟩ }]
  scene := {
    alt := ⟨"Các que vi khuẩn trên đĩa nhân đôi theo thời gian, kèm đồ thị số lượng N theo phút.", "Rod-shaped bacteria on a dish double over time, with a graph of the count N against minutes."⟩
    altLong := ⟨"Một đĩa tròn với các que nhỏ, mỗi que là một vi khuẩn; số que tăng gấp đôi sau mỗi 20 phút và xếp thành lưới trên đĩa. Đường cong trắng vẽ N theo thời gian t từ 0 đến 120 phút, với điểm đánh dấu tại thời điểm đang chọn.", "A round dish holds small rods, one per bacterium; the count doubles every 20 minutes and the rods fill a grid on the dish. A white curve plots N against time t from 0 to 120 minutes, with a marker at the chosen time."⟩
    caption := ⟨"Kéo $t$ từ $0$ đến $120\\,\\text{phút}$ để thấy số que nhân đôi mỗi $20$ phút: tại $60$ phút có $N = 8$. Mô hình giả định thức ăn không giới hạn và không có con nào chết; hình làm tròn xuống giữa hai lần chia. Hình không theo tỉ lệ.", "Drag $t$ from $0$ to $120\\,\\mathrm{min}$ to see the rods double every $20$ minutes: at $60$ minutes there are $N = 8$. The model assumes unlimited food and no deaths; the picture rounds down between divisions. The drawing is not to scale."⟩
    labels := [⟨"first", ⟨"t (phút)", "t (min)"⟩⟩, ⟨"result", ⟨"N", "N"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ViSinhVatVaMienDich
