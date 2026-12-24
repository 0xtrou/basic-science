import Knowledge.Basic
namespace Knowledge.Data.TuanHoanVaHoHap
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

/-- Facts of lesson `tuan-hoan-va-ho-hap`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "th-nhip-tim", concept := "tuan-hoan-mau",
    statement := ⟨"Khi nghỉ, tim người trưởng thành co khoảng $75$ lần mỗi phút.",
                  "At rest, an adult's heart beats about $75$ times per minute."⟩,
    quantity := some ⟨75, 0, "min⁻¹"⟩,
    sources := [sinh 8] },
  { id := "th-chu-ky-tim", concept := "tuan-hoan-mau",
    statement := ⟨"Một chu kì tim kéo dài khoảng $0.8\\,\\mathrm{s}$: tâm nhĩ co $0.1\\,\\mathrm{s}$, tâm thất co $0.3\\,\\mathrm{s}$, nghỉ chung $0.4\\,\\mathrm{s}$.",
                  "One heart cycle lasts about $0.8\\,\\mathrm{s}$: atrial contraction $0.1\\,\\mathrm{s}$, ventricular contraction $0.3\\,\\mathrm{s}$, and a common rest $0.4\\,\\mathrm{s}$."⟩,
    quantity := some ⟨8, -1, "s"⟩,
    sources := [sinh 8] },
  { id := "th-the-tich-bom", concept := "tuan-hoan-mau",
    statement := ⟨"Mỗi lần co, tâm thất trái bơm khoảng $70\\,\\mathrm{mL}$ máu.",
                  "With each contraction, the left ventricle pumps about $70\\,\\mathrm{mL}$ of blood."⟩,
    quantity := some ⟨70, 0, "mL"⟩,
    sources := [sinh 8] },
  { id := "th-luong-mau", concept := "tuan-hoan-mau",
    statement := ⟨"Cơ thể người trưởng thành có khoảng $5\\,\\mathrm{L}$ máu.",
                  "An adult body holds about $5\\,\\mathrm{L}$ of blood."⟩,
    quantity := some ⟨5, 0, "L"⟩,
    sources := [sinh 8] },
  { id := "th-hai-vong", concept := "tuan-hoan-mau",
    statement := ⟨"Máu đi theo hai vòng: vòng tuần hoàn nhỏ (tim – phổi – tim) lấy oxi, vòng tuần hoàn lớn (tim – cơ thể – tim) đưa oxi đi nuôi tế bào.",
                  "Blood travels in two circuits: the small circuit (heart – lungs – heart) picks up oxygen, and the large circuit (heart – body – heart) delivers it to the cells."⟩,
    quantity := some ⟨2, 0, ""⟩,
    sources := [sinh 8] },
  { id := "th-nhip-tho", concept := "ho-hap-nguoi",
    statement := ⟨"Khi nghỉ, người trưởng thành thở khoảng $16$ lần mỗi phút.",
                  "At rest, an adult breathes about $16$ times per minute."⟩,
    quantity := some ⟨16, 0, "min⁻¹"⟩,
    sources := [sinh 8] },
  { id := "th-khi-luu-thong", concept := "ho-hap-nguoi",
    statement := ⟨"Mỗi nhịp thở bình thường đưa khoảng $500\\,\\mathrm{mL}$ khí vào hoặc ra khỏi phổi.",
                  "Each normal breath moves about $500\\,\\mathrm{mL}$ of air into or out of the lungs."⟩,
    quantity := some ⟨500, 0, "mL"⟩,
    sources := [sinh 8] },
  { id := "th-o2-hit-vao", concept := "ho-hap-nguoi",
    statement := ⟨"Không khí hít vào có khoảng $21\\%$ oxi.",
                  "Inhaled air contains about $21\\%$ oxygen."⟩,
    quantity := some ⟨21, 0, "%"⟩,
    sources := [sinh 8] },
  { id := "th-o2-tho-ra", concept := "ho-hap-nguoi",
    statement := ⟨"Khí thở ra còn khoảng $16\\%$ oxi.",
                  "Exhaled air still contains about $16\\%$ oxygen."⟩,
    quantity := some ⟨16, 0, "%"⟩,
    sources := [sinh 8] },
  { id := "th-co2-tho-ra", concept := "ho-hap-nguoi",
    statement := ⟨"Khí thở ra chứa khoảng $4\\%$ $\\mathrm{CO_2}$ (không khí hít vào chỉ khoảng $0.04\\%$).",
                  "Exhaled air holds about $4\\%$ $\\mathrm{CO_2}$ (inhaled air has only about $0.04\\%$)."⟩,
    quantity := some ⟨4, 0, "%"⟩,
    sources := [sinh 8] },
  { id := "th-phe-nang", concept := "ho-hap-nguoi",
    statement := ⟨"Phổi người có khoảng $480$ triệu phế nang, tổng diện tích trao đổi khí cỡ vài chục mét vuông.",
                  "A human lung has about $480$ million alveoli, with a total gas-exchange area of several tens of square metres."⟩,
    quantity := some ⟨48, 7, ""⟩,
    sources := [ext "Ochs, M. et al. (2004). The number of alveoli in the human lung. American Journal of Respiratory and Critical Care Medicine 169, 120-124."] }]

def lesson : Option Lesson := some {
  slug := "tuan-hoan-va-ho-hap"
  description := ⟨"Tim bơm máu qua hai vòng tuần hoàn và phổi đổi khí; lưu lượng tim bằng nhịp tim nhân thể tích mỗi nhịp.", "How the heart pumps blood through two circuits and the lungs swap gases; cardiac output is heart rate times stroke volume."⟩
  lead := ⟨"Khi bạn leo cầu thang, tim đập nhanh hơn và bạn thở gấp hơn. Vì sao việc đó đưa thêm oxi đến cơ, và tim bơm được bao nhiêu máu mỗi phút?", "When you climb stairs, your heart beats faster and you breathe harder. Why does that deliver more oxygen to your muscles, and how much blood does the heart pump each minute?"⟩
  concepts := ["tuan-hoan-mau", "ho-hap-nguoi"]
  core := [
    ⟨"Tim là máy bơm bốn ngăn; một chu kì kéo dài khoảng $0.8\\,\\mathrm{s}$, gồm tâm nhĩ co, tâm thất co và nghỉ chung.", "The heart is a four-chamber pump; one cycle lasts about $0.8\\,\\mathrm{s}$: atrial contraction, ventricular contraction and a short rest."⟩,
    ⟨"Lưu lượng tim $Q$ bằng nhịp tim nhân thể tích mỗi nhịp: lúc nghỉ, $75 \\times 70\\,\\mathrm{mL} \\approx 5.25\\,\\text{L/phút}$, gần bằng cả lượng máu của cơ thể.", "Cardiac output $Q$ is heart rate times stroke volume: at rest, $75 \\times 70\\,\\mathrm{mL} \\approx 5.25\\,\\mathrm{L/min}$, close to the body's whole blood volume."⟩,
    ⟨"Máu đi qua hai vòng: vòng nhỏ qua phổi lấy oxi, vòng lớn đưa oxi đến mọi tế bào và mang $\\mathrm{CO_2}$ về.", "Blood runs in two circuits: the small circuit through the lungs picks up oxygen, and the large circuit delivers it to every cell and brings $\\mathrm{CO_2}$ back."⟩,
    ⟨"Thở là đưa khí ra vào phổi: $16 \\times 500\\,\\mathrm{mL} = 8\\,\\text{L/phút}$; oxi và $\\mathrm{CO_2}$ trao đổi ở phế nang bằng khuếch tán.", "Breathing moves air in and out of the lungs: $16 \\times 500\\,\\mathrm{mL} = 8\\,\\mathrm{L/min}$; oxygen and $\\mathrm{CO_2}$ swap across the alveoli by diffusion."⟩]
  sections := [
    { heading := ⟨"Lưu lượng tim: nhân hai số", "Cardiac output: multiply two numbers"⟩, paras := [
      ⟨"Lưu lượng tim, tức lượng máu tim bơm mỗi phút, được tính bằng công thức:", "Cardiac output, the blood the heart pumps each minute, is given by:"⟩,
      ⟨"$Q = f_H \\times V_s$", "$Q = f_H \\times V_s$"⟩,
      ⟨"Trong đó $Q$ là lưu lượng tim ($\\text{L/phút}$), $f_H$ là nhịp tim (nhịp mỗi phút) và $V_s$ là thể tích mỗi nhịp ($\\mathrm{L}$). Mô hình giữ $V_s = 0.07\\,\\mathrm{L}$ (tức $70\\,\\mathrm{mL}$) không đổi và giả định cơ thể đang nghỉ, ổn định. Khi vận động, $V_s$ cũng tăng, nên mô hình thấp hơn thực tế lúc đó.", "Here $Q$ is cardiac output ($\\mathrm{L/min}$), $f_H$ heart rate (beats per minute) and $V_s$ stroke volume ($\\mathrm{L}$). The model holds $V_s = 0.07\\,\\mathrm{L}$ (that is, $70\\,\\mathrm{mL}$) fixed and assumes a resting, steady body. During exercise $V_s$ also rises, so the model underestimates output then."⟩,
      ⟨"Ví dụ: $f_H = 75$ nhịp mỗi phút cho $Q = 75 \\times 0.07 = 5.25\\,\\text{L/phút}$. Với khoảng $5\\,\\mathrm{L}$ máu, toàn bộ máu đi qua tim trong $5 / 5.25 \\approx 0.95$ phút, tức khoảng $57\\,\\mathrm{s}$.", "Example: $f_H = 75$ beats per minute gives $Q = 75 \\times 0.07 = 5.25\\,\\mathrm{L/min}$. With about $5\\,\\mathrm{L}$ of blood, the whole volume passes through the heart in $5 / 5.25 \\approx 0.95$ min, about $57\\,\\mathrm{s}$."⟩] },
    { heading := ⟨"Một nhịp tim: ba pha", "One heartbeat: three phases"⟩, paras := [
      ⟨"Với $75$ nhịp mỗi phút, một chu kì dài $60 / 75 = 0.8\\,\\mathrm{s}$. Trong đó tâm nhĩ co khoảng $0.1\\,\\mathrm{s}$, tâm thất co khoảng $0.3\\,\\mathrm{s}$, và cả tim nghỉ chung khoảng $0.4\\,\\mathrm{s}$. Ba pha cộng lại đúng bằng chu kì.", "At $75$ beats per minute, one cycle lasts $60 / 75 = 0.8\\,\\mathrm{s}$. Within it the atria contract for about $0.1\\,\\mathrm{s}$, the ventricles for about $0.3\\,\\mathrm{s}$, and the whole heart rests for about $0.4\\,\\mathrm{s}$. The three phases add up to the full cycle."⟩] },
    { heading := ⟨"Hai vòng tuần hoàn", "Two circuits"⟩, paras := [
      ⟨"Vòng tuần hoàn nhỏ đưa máu từ tim qua phổi rồi về tim: ở phổi, máu nhả $\\mathrm{CO_2}$ và nhận oxi. Vòng tuần hoàn lớn đưa máu giàu oxi từ tim đến mọi cơ quan, rồi mang máu nghèo oxi trở về tim. Ở phổi, khí đi qua lớp màng rất mỏng của phế nang và mao mạch bằng khuếch tán.", "The small circuit carries blood from the heart to the lungs and back: there it gives up $\\mathrm{CO_2}$ and takes up oxygen. The large circuit carries oxygen-rich blood from the heart to every organ and returns oxygen-poor blood. In the lungs, gases cross the thin wall of the alveoli and capillaries by diffusion."⟩] },
    { heading := ⟨"Hít vào, thở ra và trao đổi khí", "Breathing in and out, and gas exchange"⟩, paras := [
      ⟨"Cơ hoành co làm lồng ngực nở rộng, không khí tràn vào phổi; cơ hoành giãn thì khí thoát ra. Người nghỉ thở khoảng $16$ lần mỗi phút, mỗi lần khoảng $500\\,\\mathrm{mL}$, nên thông khí là $16 \\times 500 = 8000\\,\\text{mL/phút}$. Không khí hít vào có $21\\%$ oxi, còn khí thở ra còn $16\\%$, nên phổi lấy lại được khoảng $5$ điểm phần trăm oxi trong mỗi lần thở.", "The diaphragm contracts, the chest widens and air rushes into the lungs; when it relaxes, air leaves. A resting adult breathes about $16$ times a minute, about $500\\,\\mathrm{mL}$ each time, so ventilation is $16 \\times 500 = 8000\\,\\mathrm{mL/min}$. Inhaled air has $21\\%$ oxygen and exhaled air $16\\%$, so the lungs take up about $5$ percentage points of oxygen from each breath."⟩] },
    { heading := ⟨"Khi bạn chạy", "When you run"⟩, paras := [
      ⟨"Khi chạy, cơ cần nhiều oxi hơn nên nhịp tim và nhịp thở tăng. Ví dụ, nhịp $150$ nhịp mỗi phút và $90\\,\\mathrm{mL}$ mỗi nhịp cho $Q = 150 \\times 90 = 13\\,500\\,\\text{mL/phút} = 13.5\\,\\text{L/phút}$. Đây là con số minh họa, không phải số đo của một người cụ thể. Trong từng [tế bào cơ](lesson:te-bao), oxi giúp đốt chất hữu cơ để tạo năng lượng cho sự co cơ.", "When you run, muscles need more oxygen, so heart rate and breathing rise. For example, $150$ beats per minute with $90\\,\\mathrm{mL}$ per beat gives $Q = 150 \\times 90 = 13\\,500\\,\\mathrm{mL/min} = 13.5\\,\\mathrm{L/min}$. This is an illustrative figure, not a measurement of a particular person. Inside each [muscle cell](lesson:te-bao), oxygen helps burn fuel to power muscle contraction."⟩] }]
  confusions := [
    ⟨"Không phải mọi động mạch đều chứa máu đỏ tươi: động mạch phổi chở máu nghèo oxi từ tim lên phổi.", "Not every artery carries bright red blood: the pulmonary artery carries oxygen-poor blood from the heart to the lungs."⟩,
    ⟨"Khí thở ra vẫn còn khoảng $16\\%$ oxi, nên hà hơi thổi ngạt vẫn có thể cứu người.", "Exhaled air still holds about $16\\%$ oxygen, which is why mouth-to-mouth rescue breathing can save a life."⟩,
    ⟨"Phổi không tự hút khí: cơ hoành co làm lồng ngực nở ra, và không khí tràn vào vì áp suất trong phổi giảm.", "The lungs do not suck air in by themselves: the diaphragm contracts, the chest expands, and air rushes in because pressure inside the lungs drops."⟩]
  selfCheck := [
    { q := ⟨"Nhịp tim $75$ nhịp mỗi phút và $70\\,\\mathrm{mL}$ mỗi nhịp: mỗi phút tim bơm bao nhiêu mL máu?", "Heart rate $75$ beats per minute and $70\\,\\mathrm{mL}$ per beat: how many mL of blood does the heart pump each minute?"⟩,
      a := ⟨"$75 \\times 70 = 5250\\,\\text{mL/phút}$, tức $5.25\\,\\text{L/phút}$.", "$75 \\times 70 = 5250\\,\\mathrm{mL/min}$, that is $5.25\\,\\mathrm{L/min}$."⟩ },
    { q := ⟨"Khí hít vào có $21\\%$ oxi và thở ra còn $16\\%$. Mỗi lần thở, phổi lấy lại bao nhiêu điểm phần trăm oxi?", "Inhaled air has $21\\%$ oxygen and exhaled air $16\\%$. How many percentage points of oxygen do the lungs take up in each breath?"⟩,
      a := ⟨"$21 - 16 = 5$ điểm phần trăm.", "$21 - 16 = 5$ percentage points."⟩ },
    { q := ⟨"Khi chạy, nhịp tim $150$ nhịp mỗi phút và $90\\,\\mathrm{mL}$ mỗi nhịp: lưu lượng tim bằng bao nhiêu?", "Running, with heart rate $150$ beats per minute and $90\\,\\mathrm{mL}$ per beat: what is the cardiac output?"⟩,
      a := ⟨"$150 \\times 90 = 13\\,500\\,\\text{mL/phút} = 13.5\\,\\text{L/phút}$.", "$150 \\times 90 = 13\\,500\\,\\mathrm{mL/min} = 13.5\\,\\mathrm{L/min}$."⟩ }]
  scene := {
    alt := ⟨"Tim bơm máu qua hai vòng tuần hoàn; đổi nhịp tim để thấy lưu lượng và số hạt máu thay đổi theo.", "The heart pumps blood through two circuits; change the heart rate to see output and the blood flow change."⟩
    altLong := ⟨"Hai vòng tuần hoàn gặp nhau ở tim ở giữa: vòng nhỏ đi qua phổi phía trên, vòng lớn đi qua cơ thể phía dưới. Các hạt máu chạy dọc theo hai vòng với số lượng tỉ lệ với lưu lượng tim. Đồ thị đường thẳng cho Q (L/phút) theo nhịp tim từ 40 đến 180 nhịp mỗi phút, với điểm đánh dấu tại giá trị đang chọn.", "Two circuits meet at the heart in the middle: the small circuit runs through the lungs above, the large circuit through the body below. Blood beads run along both loops, their number following cardiac output. A straight graph plots Q (L/min) against heart rate from 40 to 180 beats per minute, with a marker at the current value."⟩
    caption := ⟨"Kéo nhịp tim từ $40$ đến $180$ nhịp mỗi phút để thấy $Q = 0.07\\,f_H\\,\\text{L/phút}$ tăng theo; tại $75$ nhịp, $Q = 5.25\\,\\text{L/phút}$. Thể tích mỗi nhịp giữ $70\\,\\mathrm{mL}$ không đổi, và mô hình chỉ đúng khi nghỉ. Màu xanh là máu nghèo oxi theo quy ước vẽ. Hình không theo tỉ lệ.", "Drag heart rate from $40$ to $180$ beats per minute to see $Q = 0.07\\,f_H\\,\\mathrm{L/min}$ rise; at $75$ beats, $Q = 5.25\\,\\mathrm{L/min}$. Stroke volume is held at $70\\,\\mathrm{mL}$, so the model is accurate only at rest. Blue marks oxygen-poor blood by drawing convention. The drawing is not to scale."⟩
    labels := [⟨"first", ⟨"Nhịp/phút", "Beats/min"⟩⟩, ⟨"result", ⟨"Q (L/phút)", "Q (L/min)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.TuanHoanVaHoHap
