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
  lead := ⟨"Mô hình Drude và thời gian hồi phục. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Drude transport and relaxation. Examine the model, its assumptions and its limits."⟩
  concepts := ["lien-ket-kim-loai", "kim-loai-dan-dien", "chat-tro"]
  core := [
    ⟨"Trong mô hình Drude, cân bằng lực điện và mất động lượng do tán xạ cho vận tốc trôi v=−eEτ/m. Nhân với mật độ điện tích −ne suy ra σ=ne²τ/m.", "In the Drude model electrical forcing balances momentum relaxation to give drift velocity v=−eEτ/m. Multiplication by charge density −ne yields σ=ne²τ/m."⟩,
    ⟨"Giữ n và m cố định, nếu τ giảm từ 20 fs xuống 10 fs, độ dẫn giảm một nửa, điện trở suất tăng gấp đôi.", "At fixed n and m a drop in τ from 20 fs to 10 fs halves conductivity and doubles resistivity."⟩,
    ⟨"Không. Vận chuyển điện tích và biến thiên năng lượng tự do của phản ứng là hai đại lượng khác nhau.", "No. Charge transport and reaction free energy describe distinct properties."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Điện trở suất khi độ dẫn bằng 5 × 10⁷ S/m?", "Resistivity at a conductivity of 5 × 10⁷ S/m?"⟩, ⟨"ρ = 1/σ = 2 × 10⁻⁸ Ω·m", "ρ = 1/σ = 2 × 10⁻⁸ Ω·m"⟩] }]
  confusions := [⟨"Không. Vận chuyển điện tích và biến thiên năng lượng tự do của phản ứng là hai đại lượng khác nhau.", "No. Charge transport and reaction free energy describe distinct properties."⟩]
  selfCheck := [
    { q := ⟨"Độ dẫn cao có suy ra tính trơ hóa học không?", "Does high conductivity imply chemical inertness?"⟩, a := ⟨"Không. Vận chuyển điện tích và biến thiên năng lượng tự do của phản ứng là hai đại lượng khác nhau.", "No. Charge transport and reaction free energy describe distinct properties."⟩ },
    { q := ⟨"Điện trở suất khi độ dẫn bằng 5 × 10⁷ S/m?", "Resistivity at a conductivity of 5 × 10⁷ S/m?"⟩, a := ⟨"ρ = 1/σ = 2 × 10⁻⁸ Ω·m", "ρ = 1/σ = 2 × 10⁻⁸ Ω·m"⟩ }]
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
