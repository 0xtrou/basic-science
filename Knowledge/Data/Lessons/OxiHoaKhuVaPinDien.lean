import Knowledge.Basic
namespace Knowledge.Data.OxiHoaKhuVaPinDien
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }

/-- Facts of lesson `oxi-hoa-khu-va-pin-dien`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "or-dinh-nghia", concept := "oxi-hoa-khu",
    statement := ⟨"Chất khử nhường electron (bị oxi hóa), chất oxi hóa nhận electron (bị khử); hai quá trình luôn đi cùng nhau.",
                  "A reducing agent gives up electrons (is oxidised), an oxidising agent takes them (is reduced); the two always happen together."⟩,
    sources := [hoa 10] },
  { id := "or-so-oxi-hoa", concept := "oxi-hoa-khu",
    statement := ⟨"Số oxi hóa của đơn chất bằng $0$; của ion đơn nguyên tử bằng điện tích của nó; tổng số oxi hóa trong hợp chất trung hòa bằng $0$.",
                  "The oxidation number of an element is $0$; of a monatomic ion it equals its charge; the sum over a neutral compound is $0$."⟩,
    sources := [hoa 10] },
  { id := "or-pin-daniell", concept := "pin-dien-hoa",
    statement := ⟨"Pin Daniell Zn – Cu cho hiệu điện thế khoảng $1.10\\,\\mathrm{V}$: kẽm là cực âm (anot, bị tan), đồng là cực dương (catot, kim loại đồng bám vào).",
                  "The Daniell Zn–Cu cell gives a voltage of about $1.10\\,\\mathrm{V}$: zinc is the negative electrode (anode, it dissolves), copper the positive one (cathode, copper deposits on it)."⟩,
    quantity := some ⟨11, -1, "V"⟩, sources := [hoa 12] },
  { id := "or-suat-dien-dong", concept := "pin-dien-hoa",
    statement := ⟨"Suất điện động của pin $E = E^\\circ_{(+)} - E^\\circ_{(-)}$, tính từ thế điện cực chuẩn của hai cặp oxi hóa – khử.",
                  "The cell emf is $E = E^\\circ_{(+)} - E^\\circ_{(-)}$, computed from the standard electrode potentials of the two redox couples."⟩,
    sources := [hoa 12] },
  { id := "or-faraday", concept := "dien-phan",
    statement := ⟨"Hằng số Fa-ra-đây $F = 96\\,500\\,\\mathrm{C/mol}$: điện lượng của $1$ mol electron.",
                  "The Faraday constant $F = 96\\,500\\,\\mathrm{C/mol}$ is the charge of $1$ mole of electrons."⟩,
    quantity := some ⟨965, 2, "C/mol"⟩, sources := [hoa 12] },
  { id := "or-khoi-luong", concept := "dien-phan",
    statement := ⟨"Khối lượng chất thoát ra ở điện cực: $m = \\dfrac{A \\cdot I \\cdot t}{n \\cdot F}$, với $A$ là khối lượng mol, $n$ là số electron trao đổi.",
                  "The mass released at an electrode is $m = \\dfrac{A \\cdot I \\cdot t}{n \\cdot F}$, where $A$ is the molar mass and $n$ the number of electrons exchanged."⟩,
    sources := [hoa 12] }]

def lesson : Option Lesson := some {
  slug := "oxi-hoa-khu-va-pin-dien"
  description := ⟨"Electron chuyển từ chất khử sang chất oxi hóa, cách tính khối lượng đồng mạ bằng định luật Fa-ra-đây và vì sao pin tạo ra điện.", "Electrons pass from reducer to oxidiser, how Faraday's law gives the mass of copper plated, and why a cell makes electricity."⟩
  lead := ⟨"Mạ đồng lên một chiếc chìa khóa cần bao nhiêu đồng? Và vì sao một viên pin tạo ra điện? Cả hai câu trả lời đều dựa vào một điều: electron chuyển từ chất này sang chất khác.", "How much copper does it take to plate a key? And why does a battery make electricity? Both answers rest on one idea: electrons move from one substance to another."⟩
  concepts := ["oxi-hoa-khu", "pin-dien-hoa", "dien-phan"]
  core := [
    ⟨"**Oxi hóa – khử** là sự chuyển electron: chất khử **nhường** electron (bị oxi hóa), chất oxi hóa **nhận** electron (bị khử). Hai quá trình luôn đi cùng nhau.", "**Oxidation and reduction** are electron transfer: the reducing agent **gives up** electrons (is oxidised), the oxidising agent **takes** them (is reduced). The two always happen together."⟩,
    ⟨"Kim loại có thế điện cực chuẩn $E^\\circ$ thấp, như kẽm, dễ nhường electron; kim loại có $E^\\circ$ cao, như đồng, khó nhường hơn.", "A metal with a low standard electrode potential $E^\\circ$, such as zinc, gives up electrons easily; one with a high $E^\\circ$, such as copper, does so less readily."⟩,
    ⟨"Nối hai điện cực khác nhau bằng dây dẫn và cầu muối tạo pin với $E = E^\\circ_{(+)} - E^\\circ_{(-)}$. Pin Zn–Cu: $0.34 - (-0.76) = 1.10\\,\\mathrm{V}$.", "Joining two different electrodes with a wire and a salt bridge makes a cell with $E = E^\\circ_{(+)} - E^\\circ_{(-)}$. For Zn–Cu: $0.34 - (-0.76) = 1.10\\,\\mathrm{V}$."⟩,
    ⟨"**Điện phân** dùng dòng điện từ ngoài để ép phản ứng không tự xảy ra. Khối lượng chất thoát ra tuân theo định luật Fa-ra-đây: $m = \\dfrac{A \\cdot I \\cdot t}{n \\cdot F}$.", "**Electrolysis** uses an outside current to force a reaction that would not happen by itself. The mass released follows Faraday's law: $m = \\dfrac{A \\cdot I \\cdot t}{n \\cdot F}$."⟩]
  sections := [
    { heading := ⟨"Mô hình mạ đồng và định luật Fa-ra-đây", "The model: copper plating and Faraday's law"⟩, paras := [
      ⟨"Mô hình giả định: mạ đồng từ dung dịch $\\mathrm{Cu^{2+}}$, mỗi ion $\\mathrm{Cu^{2+}}$ nhận $2$ electron, và toàn bộ dòng điện dùng để mạ (hiệu suất dòng $100\\%$). Dòng điện $I$ không đổi.", "The model assumes copper is plated from a $\\mathrm{Cu^{2+}}$ solution, each ion takes $2$ electrons, and all the current goes into plating (current efficiency $100\\%$). The current $I$ is constant."⟩,
      ⟨"$m = \\dfrac{A \\cdot I \\cdot t}{n \\cdot F}$", "$m = \\dfrac{A \\cdot I \\cdot t}{n \\cdot F}$"⟩,
      ⟨"Trong đó $m$ là khối lượng đồng bám vào ($\\mathrm{g}$), $A = 63.5\\,\\mathrm{g/mol}$ là khối lượng mol của đồng, $I$ là dòng điện ($\\mathrm{A}$), $t$ là thời gian tính bằng giây ($\\mathrm{s}$), $n = 2$ là số electron trao đổi và $F = 96\\,500\\,\\mathrm{C/mol}$.", "Here $m$ is the mass of copper deposited ($\\mathrm{g}$), $A = 63.5\\,\\mathrm{g/mol}$ is the molar mass of copper, $I$ is the current ($\\mathrm{A}$), $t$ is the time in seconds ($\\mathrm{s}$), $n = 2$ is the electrons exchanged, and $F = 96\\,500\\,\\mathrm{C/mol}$."⟩,
      ⟨"Ví dụ: $I = 2\\,\\mathrm{A}$ trong $96.5$ phút, tức $t = 5790\\,\\mathrm{s}$. Ta có $m = \\dfrac{63.5 \\times 2 \\times 5790}{2 \\times 96\\,500} \\approx 3.81\\,\\mathrm{g}$.", "Worked example: $I = 2\\,\\mathrm{A}$ for $96.5$ minutes, so $t = 5790\\,\\mathrm{s}$. Then $m = \\dfrac{63.5 \\times 2 \\times 5790}{2 \\times 96\\,500} \\approx 3.81\\,\\mathrm{g}$."⟩] },
    { heading := ⟨"Dãy thế điện cực và pin Daniell", "Electrode potentials and the Daniell cell"⟩, paras := [
      ⟨"Thế điện cực chuẩn ở $25\\,^\\circ\\mathrm{C}$, nồng độ $1\\,\\mathrm{mol/L}$, là $E^\\circ(\\mathrm{Zn^{2+}/Zn}) = -0.76\\,\\mathrm{V}$ và $E^\\circ(\\mathrm{Cu^{2+}/Cu}) = +0.34\\,\\mathrm{V}$. Kim loại thế thấp hơn bị oxi hóa khi nối với kim loại thế cao hơn. Xem thêm [Dãy hoạt động hóa học của kim loại](lesson:day-hoat-dong-hoa-hoc).", "Standard electrode potentials at $25\\,^\\circ\\mathrm{C}$ and $1\\,\\mathrm{mol/L}$ are $E^\\circ(\\mathrm{Zn^{2+}/Zn}) = -0.76\\,\\mathrm{V}$ and $E^\\circ(\\mathrm{Cu^{2+}/Cu}) = +0.34\\,\\mathrm{V}$. The metal with the lower potential is oxidised when joined to the one with the higher potential. See also [Reactivity series of metals](lesson:day-hoat-dong-hoa-hoc)."⟩,
      ⟨"Trong pin Daniell, kẽm tan ra ($\\mathrm{Zn \\rightarrow Zn^{2+} + 2e^-}$) ở cực âm (anot), electron chạy qua dây tới đồng, nơi $\\mathrm{Cu^{2+} + 2e^- \\rightarrow Cu}$ xảy ra ở cực dương (catot). Cầu muối cho ion đi qua để giữ trung hòa điện.", "In the Daniell cell, zinc dissolves ($\\mathrm{Zn \\rightarrow Zn^{2+} + 2e^-}$) at the negative electrode (anode); electrons travel through the wire to the copper, where $\\mathrm{Cu^{2+} + 2e^- \\rightarrow Cu}$ happens at the positive electrode (cathode). The salt bridge lets ions pass to keep the charge balanced."⟩] },
    { heading := ⟨"Điện phân và mạ điện", "Electrolysis and electroplating"⟩, paras := [
      ⟨"Điện phân không tự xảy ra: nguồn điện ngoài bơm electron vào cực âm, nơi $\\mathrm{Cu^{2+}}$ nhận electron và bám thành đồng; cực dương là nơi đồng hoặc nước bị oxi hóa. Dòng điện càng lớn và thời gian càng dài thì lớp đồng càng dày, theo đúng công thức ở trên.", "Electrolysis does not happen by itself: an external source pumps electrons into the negative electrode, where $\\mathrm{Cu^{2+}}$ takes electrons and deposits as copper; the positive electrode is where oxidation happens. The larger the current and the longer it runs, the thicker the copper layer, as the formula above shows."⟩] }]
  confusions := [
    ⟨"Trong pin, cực âm là anot (nơi xảy ra oxi hóa). Khi điện phân, catot lại là cực âm nối với nguồn, và là nơi xảy ra khử.", "In a cell the negative electrode is the anode, where oxidation happens. In electrolysis the cathode is the negative electrode connected to the source, and it is where reduction happens."⟩,
    ⟨"Electron chạy trong dây dẫn, còn ion chạy trong dung dịch và cầu muối. Không có electron đi qua dung dịch.", "Electrons travel through the wire, while ions move through the solution and the salt bridge. No electrons pass through the solution."⟩,
    ⟨"Pin không chứa điện như một bình chứa nước. Pin chứa các chất có thể nhường và nhận electron, và phản ứng hóa học tạo ra dòng điện.", "A battery does not store electricity the way a tank stores water. It holds substances that can give up and take electrons, and the chemical reaction drives the current."⟩]
  selfCheck := [
    { q := ⟨"Pin Cu–Ag cho bao nhiêu V, biết $E^\\circ(\\mathrm{Ag^+/Ag}) = +0.80\\,\\mathrm{V}$ và $E^\\circ(\\mathrm{Cu^{2+}/Cu}) = +0.34\\,\\mathrm{V}$?", "What voltage does a Cu–Ag cell give, given $E^\\circ(\\mathrm{Ag^+/Ag}) = +0.80\\,\\mathrm{V}$ and $E^\\circ(\\mathrm{Cu^{2+}/Cu}) = +0.34\\,\\mathrm{V}$?"⟩, a := ⟨"Bạc có thế cao hơn nên là cực dương: $E = 0.80 - 0.34 = 0.46\\,\\mathrm{V}$.", "Silver has the higher potential, so it is the positive electrode: $E = 0.80 - 0.34 = 0.46\\,\\mathrm{V}$."⟩ },
    { q := ⟨"Điện phân dung dịch muối đồng(II) với dòng $1\\,\\mathrm{A}$ trong $965\\,\\mathrm{s}$ thì mạ được bao nhiêu gam đồng? Lấy $A = 63.5$ và $n = 2$.", "Electrolysing a copper(II) salt with $1\\,\\mathrm{A}$ for $965\\,\\mathrm{s}$ plates how many grams of copper? Take $A = 63.5$ and $n = 2$."⟩, a := ⟨"$m = \\dfrac{63.5 \\times 1 \\times 965}{2 \\times 96\\,500} \\approx 0.32\\,\\mathrm{g}$.", "$m = \\dfrac{63.5 \\times 1 \\times 965}{2 \\times 96\\,500} \\approx 0.32\\,\\mathrm{g}$."⟩ },
    { q := ⟨"Trong pin Zn–Cu, electron đi từ điện cực nào sang điện cực nào?", "In a Zn–Cu cell, electrons travel from which electrode to which?"⟩, a := ⟨"Từ kẽm (cực âm, anot) sang đồng (cực dương, catot) qua dây dẫn.", "From zinc, the negative electrode (anode), to copper, the positive electrode (cathode), through the wire."⟩ }]
  scene := {
    alt := ⟨"Mạ đồng bằng điện phân: kéo thời gian để thấy khối lượng đồng bám vào cực tăng theo định luật Fa-ra-đây.", "Copper plating by electrolysis: drag the time to see the copper mass deposited grow according to Faraday's law."⟩
    altLong := ⟨"Mô hình 3D là một bể điện phân với hai điện cực, một cực trắng dày dần lên khi đồng cam bám vào, cực kia bằng đồng mòn đi đúng bằng lượng đó; ion được vẽ như các hạt nhỏ, dây ngoài màu hồng. Đồ thị khối lượng đồng theo thời gian từ 0 đến 120 phút ở dòng 2 A.", "The 3D model is an electrolysis tank with two electrodes: the white one thickens as amber copper plates onto it, while the other, made of copper, loses the same amount; ions appear as small particles and the outer wire is pink. A graph shows copper mass against time from 0 to 120 minutes at 2 A."⟩
    caption := ⟨"Kéo $t$ từ $0$ đến $120$ phút với $I = 2\\,\\mathrm{A}$. Công thức $m = \\dfrac{63.5 \\times 2 \\times t}{2 \\times 96\\,500}$ với $t$ tính bằng giây; tại $t = 96.5$ phút thì $m \\approx 3.81\\,\\mathrm{g}$. Lớp đồng được phóng to và dây dẫn chỉ minh họa.", "Drag $t$ from $0$ to $120$ minutes at $I = 2\\,\\mathrm{A}$. The formula is $m = \\dfrac{63.5 \\times 2 \\times t}{2 \\times 96\\,500}$ with $t$ in seconds; at $t = 96.5$ minutes, $m \\approx 3.81\\,\\mathrm{g}$. The copper layer is exaggerated and the wire is illustrative."⟩
    labels := [⟨"first", ⟨"t (phút)", "t (min)"⟩⟩, ⟨"result", ⟨"m(Cu) (g)", "m(Cu) (g)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.OxiHoaKhuVaPinDien
