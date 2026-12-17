import Knowledge.Basic
namespace Knowledge.Data.KimLoaiDanDienVaChatTro
open Knowledge

/-- Facts of lesson `kim-loai-dan-dien-va-chat-tro`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "kl-lien-ket", concept := "lien-ket-kim-loai",
    statement := ⟨"Kim loại gồm các ion dương xếp đều trong mạng tinh thể và các electron tự do chuyển động khắp mạng; đó là liên kết kim loại.",
                  "A metal is a regular lattice of positive ions with free electrons moving through it; this is the metallic bond."⟩,
    sources := [{ subject := .hoa, lop := 10 }] },
  { id := "kl-dong-dien", concept := "kim-loai-dan-dien",
    statement := ⟨"Khi nối kim loại vào nguồn điện, các electron tự do chuyển dời có hướng và tạo thành dòng điện.",
                  "When a metal is connected to a power source its free electrons drift in one direction, forming a current."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .ly, lop := 7 }] },
  { id := "kl-rho-dinh-nghia", concept := "kim-loai-dan-dien",
    statement := ⟨"Điện trở suất ρ (đơn vị Ω·m) cho biết vật liệu cản dòng điện mạnh hay yếu; ρ càng nhỏ thì dẫn điện càng tốt.",
                  "Resistivity ρ (unit Ω·m) tells how strongly a material resists current; the smaller ρ is, the better it conducts."⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "kl-thu-hang", concept := "kim-loai-dan-dien",
    statement := ⟨"Trong bạc, đồng, vàng, nhôm, sắt: bạc dẫn điện tốt nhất, rồi đồng, rồi vàng (thứ 3), rồi nhôm, sắt kém nhất.",
                  "Among silver, copper, gold, aluminium and iron: silver conducts best, then copper, then gold (3rd), then aluminium, with iron the weakest."⟩,
    sources := [{ subject := .hoa, lop := 9 }] },
  { id := "kl-sat-gap-dong", concept := "kim-loai-dan-dien",
    statement := ⟨"Điện trở suất của sắt gấp khoảng 6 lần của đồng.",
                  "Iron's resistivity is about 6 times copper's."⟩,
    quantity := some ⟨6, 0, ""⟩,
    sources := [{ subject := .ly, lop := 9 }] },
  { id := "kl-bac-dong", concept := "kim-loai-dan-dien",
    statement := ⟨"Bạc dẫn điện tốt nhất nhưng đắt và dễ xỉn đen; đồng rẻ hơn nên được dùng làm dây điện.",
                  "Silver conducts best but is costly and tarnishes black; copper is cheaper, so it is used for wires."⟩,
    sources := [{ subject := .hoa, lop := 9 }] },
  { id := "kl-vang", concept := "kim-loai-dan-dien",
    statement := ⟨"Vàng vừa dẫn điện tốt vừa trơ: bề mặt không gỉ, không xỉn nên tiếp xúc điện luôn sạch; vì thế vàng được dùng mạ chân cắm, tiếp điểm và làm dây nối trong chip.",
                  "Gold both conducts well and is inert: it does not rust or tarnish, so its contacts stay clean; that is why it plates connectors and contacts and forms bonding wires in chips."⟩,
    sources := [{ subject := .hoa, lop := 9 }] },
  { id := "ct-dinh-nghia", concept := "chat-tro",
    statement := ⟨"Trơ nghĩa là khó phản ứng hóa học (khó bị ăn mòn, không gỉ). Từ này không nói gì về chuyện dẫn điện.",
                  "\"Inert\" means hard to react chemically (hard to corrode, no rust). It says nothing about conducting electricity."⟩,
    sources := [{ subject := .hoa, lop := 9 }, { subject := .hoa, lop := 10 }] },
  { id := "ct-khi-hiem", concept := "chat-tro",
    statement := ⟨"Khí hiếm (He, Ne, Ar...) gồm các nguyên tử đứng riêng lẻ, lớp ngoài cùng đã đầy, không có electron tự do; ở điều kiện thường chúng vừa trơ về hóa học vừa cách điện, nhưng đó là hai chuyện khác nhau.",
                  "Noble gases (He, Ne, Ar...) are lone atoms with full outer shells and no free electrons; at ordinary conditions they are both chemically inert and electrical insulators, but those are two separate things."⟩,
    sources := [{ subject := .hoa, lop := 10 }] }
]

/-- Lesson `kim-loai-dan-dien-va-chat-tro` (Bài 4, môn Hóa học, giai đoạn 1). -/
def lesson : Option Lesson := some {
  slug := "kim-loai-dan-dien-va-chat-tro"
  description := ⟨"Mô hình Drude và thời gian hồi phục. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Drude transport and relaxation. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Giữ nguyên mật độ và khối lượng. Nếu thời gian hồi phục giảm từ 20 xuống 10 femtôgiây thì điện trở suất đổi thế nào?", "At fixed density and mass, how does resistivity change when relaxation time falls from 20 to 10 femtoseconds?"⟩
  concepts := ["lien-ket-kim-loai", "kim-loai-dan-dien", "chat-tro"]
  core := [
    ⟨"Trong mô hình Drude, lực điện và sự hồi phục động lượng cân bằng ở trạng thái dừng. Nhân vận tốc trôi với mật độ điện tích để tìm mật độ dòng.", "In the Drude model electrical forcing balances momentum relaxation at steady state. Multiply drift velocity by charge density to obtain current density."⟩,
    ⟨"$0=-e\\mathbf E-\\frac{m\\mathbf v_d}{\\tau}$", "$0=-e\\mathbf E-\\frac{m\\mathbf v_d}{\\tau}$"⟩,
    ⟨"$\\mathbf J=-ne\\mathbf v_d,\\quad\\sigma=\\frac{ne^2\\tau}m$", "$\\mathbf J=-ne\\mathbf v_d,\\quad\\sigma=\\frac{ne^2\\tau}m$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Mật độ dòng điện và điện trường", "**Prerequisites** · Current density and electric fields"⟩, ⟨"Cùng điện trường nhưng các kim loại cho dòng khác nhau do mật độ hạt tải và tán xạ.", "At equal field, carrier density and scattering produce different currents in metals."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$\\tau$ là thời gian hồi phục động lượng. $n$ là mật độ electron dẫn.", "$\\tau$ denotes momentum relaxation time. $n$ denotes conduction electron density."⟩,
      ⟨"$\\mathbf v_d=-\\frac{e\\tau}m\\mathbf E$", "$\\mathbf v_d=-\\frac{e\\tau}m\\mathbf E$"⟩,
      ⟨"Thời gian hồi phục mô tả mất động lượng có hướng. Độ dẫn cao không quyết định tính trơ hóa học hoặc năng lượng tự do phản ứng.", "Relaxation time describes loss of directed momentum. High conductivity does not determine chemical inertness or reaction free energy."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\sigma=5\\times10^7\\,\\mathrm{S/m}$", "$\\sigma=5\\times10^7\\,\\mathrm{S/m}$"⟩,
      ⟨"$\\rho=1/\\sigma=2\\times10^{-8}\\,\\Omega\\,\\mathrm m$", "$\\rho=1/\\sigma=2\\times10^{-8}\\,\\Omega\\,\\mathrm m$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Cáp sạc dài và mảnh có thể làm điện thoại nhận điện áp thấp hơn. Với cùng vật liệu và tiết diện, dây dài gấp đôi có điện trở gấp đôi nên sụt áp gấp đôi nếu dòng không đổi.", "A long thin charging cable can deliver less voltage to your phone. Doubling the length doubles resistance and voltage drop at the same current and cross section."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Tổng hợp dữ liệu điện trở suất của bốn kim loại để kiểm tra mô hình vận chuyển.", "Compiles resistivity data for four metals against which transport models can be tested."⟩] }]
  confusions := [⟨"Vận tốc trôi khác vận tốc chuyển động nhiệt vi mô.", "Drift velocity differs from microscopic thermal velocity."⟩]
  selfCheck := [
    { q := ⟨"Giữ nguyên mật độ và khối lượng. Nếu thời gian hồi phục giảm từ 20 xuống 10 femtôgiây thì điện trở suất đổi thế nào?", "At fixed density and mass, how does resistivity change when relaxation time falls from 20 to 10 femtoseconds?"⟩, a := ⟨"$\\rho'/\\rho=\\tau/\\tau'=2$", "$\\rho'/\\rho=\\tau/\\tau'=2$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\sigma/\\tau=ne^2/m$", "$\\sigma/\\tau=ne^2/m$"⟩ }]
  scene := {
    alt := ⟨"Mạng ion kim loại với các electron xanh trôi qua; chọn khí agon thì không còn electron tự do.",
           "A metal ion lattice with blue electrons drifting through it; choose argon and no free electrons remain."⟩
    altLong := ⟨"Các quả cầu màu là ion kim loại đứng yên thành mạng. Chấm xanh là electron tự do, trôi từ cực âm sang cực dương; hiệu điện thế và vật liệu quyết định chúng trôi nhanh hay chậm. Chọn khí agon để thấy các nguyên tử đứng riêng lẻ, không có electron trôi.",
               "The coloured spheres are metal ions fixed in a lattice. Blue dots are free electrons drifting from the negative to the positive end; the voltage and the material decide how fast they move. Choose argon to see lone atoms with no electrons drifting."⟩
    caption := ⟨"Chọn vật liệu và kéo thanh hiệu điện thế. Electron xanh trôi nhanh hơn nghĩa là điện trở suất nhỏ hơn; khí agon không có electron tự do. Tốc độ trôi trong hình là tương đối, tỉ lệ nghịch với điện trở suất (coi như mọi kim loại có cùng số electron tự do); tốc độ thật còn phụ thuộc số electron tự do của từng kim loại và nhỏ hơn nhiều so với hình vẽ.",
               "Choose a material and drag the voltage. Blue electrons drifting faster means a lower resistivity; argon has no free electrons. The drift speed shown is relative, inversely proportional to resistivity (as if every metal had the same number of free electrons); the real speed also depends on each metal's free-electron density and is far smaller than drawn."⟩
    data := ["resistivity"]
    labels := [
      { key := "mat-label", text := ⟨"Vật liệu", "Material"⟩ },
      { key := "mat-ar", text := ⟨"Khí agon (Ar)", "Argon gas (Ar)"⟩ },
      { key := "volt-label", text := ⟨"Hiệu điện thế", "Voltage"⟩ },
      { key := "ro-rho", text := ⟨"Điện trở suất ρ", "Resistivity ρ"⟩ },
      { key := "ro-drift", text := ⟨"Tốc độ trôi tương đối so với đồng", "Drift speed relative to copper"⟩ },
      { key := "fmt-pct", text := ⟨"{v} %", "{v} %"⟩ },
      { key := "lbl-sample", text := ⟨"mẫu kim loại", "metal sample"⟩ },
      { key := "ro-free", text := ⟨"Electron tự do", "Free electrons"⟩ },
      { key := "ro-note", text := ⟨"Nhận xét", "Note"⟩ },
      { key := "rho-huge", text := ⟨"rất lớn (cách điện)", "very large (insulator)"⟩ },
      { key := "free-yes", text := ⟨"Có: biển electron chuyển động giữa các ion kim loại", "Yes: a sea of electrons moving between the metal ions"⟩ },
      { key := "free-no", text := ⟨"Không có: các nguyên tử khí đứng riêng lẻ", "None: the gas atoms stand alone"⟩ },
      { key := "lbl-ion", text := ⟨"Ion kim loại (cố định)", "Metal ion (fixed)"⟩ },
      { key := "lbl-electron", text := ⟨"electron tự do", "free electron"⟩ },
      { key := "lbl-atom", text := ⟨"Nguyên tử agon", "Argon atom"⟩ },
      { key := "note-ag", text := ⟨"Bạc dẫn điện tốt nhất, nhưng đắt và dễ xỉn đen.", "Silver conducts best, but it is costly and tarnishes."⟩ },
      { key := "note-cu", text := ⟨"Đồng đứng thứ 2, rẻ hơn bạc nên làm dây điện.", "Copper is 2nd and cheaper than silver, so it makes the wires."⟩ },
      { key := "note-au", text := ⟨"Vàng đứng thứ 3 về dẫn điện, sau bạc và đồng. Vàng còn rất trơ nên không gỉ.", "Gold is 3rd for conduction, after silver and copper. It is also very inert, so it never rusts."⟩ },
      { key := "note-al", text := ⟨"Nhôm nhẹ, dẫn điện kém đồng khoảng 37%.", "Aluminium is light and conducts about 37% less well than copper."⟩ },
      { key := "note-fe", text := ⟨"Sắt có ρ gấp khoảng 6 lần đồng, dẫn điện kém hơn nhiều.", "Iron's ρ is about 6 times copper's, so it conducts much worse."⟩ },
      { key := "note-ar", text := ⟨"Agon là khí trơ: khó phản ứng hóa học. Và ở điều kiện thường nó cách điện vì không có electron tự do.", "Argon is a noble gas: hard to react chemically. And at ordinary conditions it insulates because it has no free electrons."⟩ }
    ]
  }
}

end Knowledge.Data.KimLoaiDanDienVaChatTro
