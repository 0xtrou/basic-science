import Knowledge.Basic
namespace Knowledge.Data.HatNhanVaPhongXa
open Knowledge

private def lyB (lop bai : Nat) : Source := { subject := .ly, lop, bai := some bai }

def facts : List Fact := [
  { id := "hn-kich-thuoc", concept := "hat-nhan",
    statement := ⟨"Hạt nhân có kích thước cỡ $10^{-15}\\,\\mathrm{m}$, nhỏ hơn nguyên tử khoảng $10^5$ lần.", "A nucleus is about $10^{-15}\\,\\mathrm{m}$ across, roughly $10^5$ times smaller than its atom."⟩,
    quantity := some ⟨1, -15, "m"⟩, sources := [lyB 12 35] },
  { id := "hn-cau-tao", concept := "hat-nhan",
    statement := ⟨"Hạt nhân gồm $Z$ proton và $N$ nơtron; số khối $A = Z + N$; đồng vị là các hạt nhân cùng $Z$ khác $N$.", "A nucleus has $Z$ protons and $N$ neutrons; the mass number is $A = Z + N$; isotopes are nuclei with the same $Z$ but different $N$."⟩,
    sources := [lyB 12 35] },
  { id := "hn-u", concept := "hat-nhan",
    statement := ⟨"Đơn vị khối lượng nguyên tử $\\mathrm{u}$ bằng $1/12$ khối lượng nguyên tử cacbon-12, khoảng $1.6605 \\times 10^{-27}\\,\\mathrm{kg}$.", "The atomic mass unit $\\mathrm{u}$ is $1/12$ of the mass of a carbon-12 atom, about $1.6605 \\times 10^{-27}\\,\\mathrm{kg}$."⟩,
    quantity := some ⟨16605, -31, "kg"⟩, sources := [lyB 12 35] },
  { id := "hn-u-mev", concept := "nang-luong-hat-nhan",
    statement := ⟨"Theo $E = mc^2$, khối lượng $1\\,\\mathrm{u}$ tương ứng năng lượng khoảng $931.5\\,\\mathrm{MeV}$.", "From $E = mc^2$, a mass of $1\\,\\mathrm{u}$ corresponds to about $931.5\\,\\mathrm{MeV}$ of energy."⟩,
    quantity := some ⟨9315, -1, "MeV"⟩, sources := [lyB 12 36] },
  { id := "hn-mev-jun", concept := "nang-luong-hat-nhan",
    statement := ⟨"$1\\,\\mathrm{MeV}$ (mêga êlectron vôn) bằng $1.602 \\times 10^{-13}\\,\\mathrm{J}$.", "$1\\,\\mathrm{MeV}$ (mega electron volt) equals $1.602 \\times 10^{-13}\\,\\mathrm{J}$."⟩,
    quantity := some ⟨1602, -16, "J"⟩, sources := [lyB 12 36] },
  { id := "hn-phong-xa-dinh-luat", concept := "phong-xa",
    statement := ⟨"Sau mỗi chu kì bán rã $T$, số hạt nhân phóng xạ còn lại giảm một nửa: $N = N_0 \\cdot 2^{-t/T}$.", "After each half-life $T$, the number of remaining radioactive nuclei halves: $N = N_0 \\cdot 2^{-t/T}$."⟩,
    sources := [lyB 12 37] },
  { id := "hn-tia", concept := "phong-xa",
    statement := ⟨"Phóng xạ α phát hạt nhân heli, β⁻ phát êlectron, γ phát photon năng lượng cao.", "Alpha decay emits a helium nucleus, beta-minus decay emits an electron, and gamma decay emits a high-energy photon."⟩,
    sources := [lyB 12 37] },
  { id := "hn-phan-hach", concept := "nang-luong-hat-nhan",
    statement := ⟨"Một hạt nhân urani-235 phân hạch tỏa khoảng $200\\,\\mathrm{MeV}$.", "One uranium-235 nucleus releases about $200\\,\\mathrm{MeV}$ when it fissions."⟩,
    quantity := some ⟨200, 0, "MeV"⟩, sources := [lyB 12 38] },
  { id := "hn-nhiet-hach", concept := "nang-luong-hat-nhan",
    statement := ⟨"Phản ứng nhiệt hạch đơteri + triti → heli + nơtron tỏa khoảng $17.6\\,\\mathrm{MeV}$.", "The fusion reaction deuterium + tritium → helium + neutron releases about $17.6\\,\\mathrm{MeV}$."⟩,
    quantity := some ⟨176, -1, "MeV"⟩, sources := [lyB 12 39] }
]

def lesson : Option Lesson := some {
  slug := "hat-nhan-va-phong-xa"
  description := ⟨"Hạt nhân, chu kì bán rã N = N₀·2^(−t/T), định tuổi bằng C-14 và vì sao phân hạch, nhiệt hạch tỏa nhiều năng lượng.", "Nuclei, the half-life law N = N₀·2^(−t/T), carbon-14 dating, and why fission and fusion release so much energy."⟩
  lead := ⟨"Làm sao các nhà khoa học biết một mẩu gỗ cổ đã có bao nhiêu tuổi? Câu trả lời dựa trên một quy luật rất đều: sau mỗi chu kì bán rã, một nửa số hạt nhân còn lại sẽ phân rã.", "How do scientists tell how old a piece of ancient wood is? The answer rests on a very regular rule: after each half-life, half of the remaining nuclei decay."⟩
  concepts := ["hat-nhan", "phong-xa", "nang-luong-hat-nhan"]
  core := [
    ⟨"Hạt nhân gồm $Z$ proton và $N$ nơtron, nhỏ hơn nguyên tử khoảng $10^5$ lần nhưng chứa gần hết khối lượng nguyên tử. $Z$ quyết định nguyên tố, $N$ quyết định đồng vị.", "A nucleus holds $Z$ protons and $N$ neutrons; it is about $10^5$ times smaller than its atom yet holds nearly all of the atom's mass. $Z$ fixes the element and $N$ fixes the isotope."⟩,
    ⟨"Hạt nhân không bền thì tự phân rã và phát tia α, β, γ. Không đoán được lúc nào một hạt nhân cụ thể sẽ phân rã, nhưng với số lượng lớn thì quy luật rất chắc chắn.", "An unstable nucleus decays by itself and emits α, β or γ radiation. You cannot predict when one particular nucleus will decay, but for large numbers the pattern is very reliable."⟩,
    ⟨"Chu kì bán rã $T$ là thời gian để còn một nửa: $N = N_0 \\cdot 2^{-t/T}$, nên sau $2T$ còn một phần tư.", "The half-life $T$ is the time for half to remain: $N = N_0 \\cdot 2^{-t/T}$, so after $2T$ one quarter remains."⟩,
    ⟨"Định tuổi bằng C-14: đo tỉ lệ còn lại $f = N/N_0$ rồi tính $t = T\\log_2(1/f)$ với $T = 5730$ năm.", "Carbon-14 dating: measure the remaining fraction $f = N/N_0$ and compute $t = T\\log_2(1/f)$ with $T = 5730$ years."⟩,
    ⟨"Phân hạch và nhiệt hạch biến một phần khối lượng thành năng lượng theo $E = mc^2$: phân hạch tỏa khoảng $200\\,\\mathrm{MeV}$ mỗi hạt nhân urani-235, nhiệt hạch tỏa $17.6\\,\\mathrm{MeV}$ mỗi phản ứng đơteri–triti.", "Fission and fusion turn a small part of the mass into energy via $E = mc^2$: fission releases about $200\\,\\mathrm{MeV}$ per uranium-235 nucleus, and fusion releases $17.6\\,\\mathrm{MeV}$ per deuterium–tritium reaction."⟩]
  sections := [
    { heading := ⟨"Mô hình: phân rã và chu kì bán rã", "Model: decay and the half-life"⟩, paras := [
      ⟨"Mô hình coi mỗi hạt nhân phân rã độc lập với các hạt khác, với xác suất không phụ thuộc vào việc nó đã tồn tại bao lâu. Khi đó số hạt nhân còn lại theo thời gian là:",
       "The model treats each nucleus as decaying independently of the others, with a probability that does not depend on how long it has existed. Then the number remaining over time is:"⟩,
      ⟨"$N = N_0 \\cdot 2^{-t/T}$, hay $\\dfrac{N}{N_0} = 2^{-t/T}$", "$N = N_0 \\cdot 2^{-t/T}$, or $\\dfrac{N}{N_0} = 2^{-t/T}$"⟩,
      ⟨"Trong đó $N_0$ là số hạt nhân ban đầu, $N$ là số còn lại sau thời gian $t$, và $T$ là chu kì bán rã. $t$ và $T$ phải cùng đơn vị. Ví dụ: với $t/T = 3$ thì $N/N_0 = 2^{-3} = 0.125$, tức còn $12.5\\%$ sau ba chu kì bán rã. Sau một chu kì còn $50\\%$, sau hai chu kì còn $25\\%$.",
       "Here $N_0$ is the number of nuclei at the start, $N$ the number left after time $t$, and $T$ the half-life. $t$ and $T$ must share a unit. Example: with $t/T = 3$, $N/N_0 = 2^{-3} = 0.125$, so $12.5\\%$ remains after three half-lives. After one half-life $50\\%$ remains; after two, $25\\%$."⟩] },
    { heading := ⟨"Một số đồng vị thường gặp", "Some common isotopes"⟩, paras := [
      ⟨"Mỗi đồng vị có chu kì bán rã riêng, từ vài ngày đến hàng tỉ năm. Chu kì càng ngắn thì nguồn phóng xạ càng nhanh hết, và càng dễ kiểm soát trong y học.",
       "Each isotope has its own half-life, from days to billions of years. A short half-life means the source fades quickly, which is easier to control in medicine."⟩],
      table := some {
        caption := ⟨"Chu kì bán rã của năm đồng vị", "Half-lives of five isotopes"⟩,
        header := [⟨"Đồng vị", "Isotope"⟩, ⟨"Chu kì bán rã $T$", "Half-life $T$"⟩, ⟨"Kiểu phân rã", "Decay mode"⟩],
        rows := [
          [⟨"C-14", "C-14"⟩, ⟨"$5730$ năm", "$5730$ years"⟩, ⟨"β⁻", "β⁻"⟩],
          [⟨"I-131", "I-131"⟩, ⟨"$8.02$ ngày", "$8.02$ days"⟩, ⟨"β⁻, γ", "β⁻, γ"⟩],
          [⟨"Co-60", "Co-60"⟩, ⟨"$5.27$ năm", "$5.27$ years"⟩, ⟨"β⁻, γ", "β⁻, γ"⟩],
          [⟨"Po-210", "Po-210"⟩, ⟨"$138$ ngày", "$138$ days"⟩, ⟨"α", "α"⟩],
          [⟨"U-238", "U-238"⟩, ⟨"$4.47 \\times 10^9$ năm", "$4.47 \\times 10^9$ years"⟩, ⟨"α", "α"⟩]] } },
    { heading := ⟨"Đồng hồ C-14", "The carbon-14 clock"⟩, paras := [
      ⟨"Sinh vật sống liên tục hấp thụ C-14 nên tỉ lệ C-14 trong cơ thể gần bằng trong khí quyển; khi chết, sự hấp thụ dừng lại và C-14 giảm theo chu kì bán rã $5730$ năm. Nếu mẫu gỗ chỉ còn $25\\%$ C-14, thì đã trải qua $\\log_2(1/0.25) = 2$ chu kì, tức $2 \\times 5730 = 11\\,460$ năm.",
       "A living organism keeps taking in carbon-14, so its ratio roughly matches the atmosphere; after death the intake stops and the carbon-14 falls with a half-life of $5730$ years. If a wood sample has only $25\\%$ carbon-14 left, it has passed $\\log_2(1/0.25) = 2$ half-lives, which is $2 \\times 5730 = 11\\,460$ years."⟩] },
    { heading := ⟨"$E = mc^2$: khối lượng thành năng lượng", "$E = mc^2$: mass turned into energy"⟩, paras := [
      ⟨"Trong phân hạch, hạt nhân nặng vỡ thành các mảnh nhẹ hơn, phần khối lượng hụt biến thành năng lượng. Trong nhiệt hạch, hạt nhân nhẹ ghép lại. Cả hai đều cho năng lượng trên mỗi phản ứng lớn hơn phản ứng hóa học rất nhiều. Ví dụ, $1\\,\\mathrm{u}$ tương ứng $931.5\\,\\mathrm{MeV}$, và $1\\,\\mathrm{MeV} = 1.602 \\times 10^{-13}\\,\\mathrm{J}$.",
       "In fission a heavy nucleus splits into lighter fragments, and the missing mass becomes energy. In fusion light nuclei join. Both release far more energy per reaction than chemical reactions do. For example, $1\\,\\mathrm{u}$ corresponds to $931.5\\,\\mathrm{MeV}$, and $1\\,\\mathrm{MeV} = 1.602 \\times 10^{-13}\\,\\mathrm{J}$."⟩] },
    { heading := ⟨"An toàn: che chắn và giảm thời gian", "Safety: shielding and less time"⟩, paras := [
      ⟨"Bức xạ ion hóa có thể làm tổn thương tế bào. Cách giảm rủi ro là rút ngắn thời gian tiếp xúc, tăng khoảng cách và dùng vật liệu che chắn phù hợp với loại tia; tia α bị chặn bởi một tờ giấy, còn tia γ cần vật liệu dày và nặng hơn.",
       "Ionising radiation can damage cells. Risk falls with shorter exposure, greater distance and suitable shielding for the type of radiation: a sheet of paper stops alpha particles, while gamma rays need thicker, denser material."⟩] } ]
  confusions := [
    ⟨"Hết hai chu kì bán rã không phải là hết hẳn: vẫn còn một phần tư số hạt nhân ban đầu.", "Two half-lives do not mean the sample is gone: a quarter of the original nuclei still remain."⟩,
    ⟨"Phóng xạ không làm vật 'phát sáng' như bóng đèn; đó là quá trình hạt nhân tự biến đổi và phát tia.", "Radioactivity does not make an object glow like a lamp; it is a nucleus transforming itself and emitting radiation."⟩,
    ⟨"Phân hạch tách hạt nhân nặng ra, còn nhiệt hạch ghép hạt nhân nhẹ lại. Cả hai đều tỏa năng lượng nhưng theo hai hướng ngược nhau.", "Fission splits heavy nuclei and fusion joins light ones. Both release energy, but in opposite directions."⟩]
  selfCheck := [
    { q := ⟨"I-131 có $T = 8.02$ ngày. Sau $24$ ngày còn bao nhiêu phần trăm?", "I-131 has $T = 8.02$ days. How much remains after $24$ days, as a percentage?"⟩,
      a := ⟨"$t/T = 24/8.02 \\approx 2.99$, nên $N/N_0 = 2^{-2.99} \\approx 0.126$, tức khoảng $12.6\\%$; làm tròn thành ba chu kì cho kết quả $12.5\\%$.", "$t/T = 24/8.02 \\approx 2.99$, so $N/N_0 = 2^{-2.99} \\approx 0.126$, about $12.6\\%$; rounding to three half-lives gives $12.5\\%$."⟩ },
    { q := ⟨"Mẫu gỗ còn $50\\%$ C-14 thì đã bao nhiêu tuổi, với $T = 5730$ năm?", "A wood sample retains $50\\%$ of its carbon-14. How old is it, with $T = 5730$ years?"⟩,
      a := ⟨"Còn $50\\%$ nghĩa là đúng một chu kì bán rã, nên $t = 1 \\times 5730 = 5730$ năm.", "Retaining $50\\%$ means exactly one half-life has passed, so $t = 1 \\times 5730 = 5730$ years."⟩ },
    { q := ⟨"Vì sao ta không biết chính xác khi nào một hạt nhân sẽ phân rã?", "Why can we not know exactly when a given nucleus will decay?"⟩,
      a := ⟨"Phân rã là ngẫu nhiên với từng hạt nhân riêng lẻ. Chu kì bán rã là đặc trưng thống kê của cả một tập hợp lớn các hạt nhân.", "Decay is random for each individual nucleus. The half-life is a statistical property of a large collection of nuclei."⟩ }]
  scene := {
    alt := ⟨"Các hạt nhân phân rã ngẫu nhiên theo chu kì bán rã, cùng đường lí thuyết và cách định tuổi bằng C-14.", "Nuclei decay at random according to the half-life, with the theory curve and carbon-14 dating."⟩
    altLong := ⟨"Lưới chấm 3D, mỗi chấm là một hạt nhân; chấm đã phân rã đổi màu tối. Đồ thị phần trăm còn lại theo số chu kì bán rã t/T, so với đường lí thuyết N/N₀ = 2^(−t/T).", "A 3D grid of dots, each one a nucleus; decayed dots turn dark. A graph of percent remaining against elapsed half-lives t/T is compared with the theory curve N/N₀ = 2^(−t/T)."⟩
    caption := ⟨"Kéo thời gian $t/T$ từ $0$ đến $8$ chu kì bán rã để xem $N/N_0 = 2^{-t/T}$; tại $t = 3T$ còn $12.5\\%$. Mỗi chấm là một hạt nhân trong $256$ hạt, thứ tự phân rã cố định để dễ quan sát. Đường lí thuyết là giá trị đúng của công thức; hạt nhân ngẫu nhiên chỉ là một lần mô phỏng.", "Drag the elapsed time $t/T$ from $0$ to $8$ half-lives to see $N/N_0 = 2^{-t/T}$; at $t = 3T$, $12.5\\%$ remains. Each dot is one of $256$ nuclei, with a fixed decay order for easier viewing. The theory curve is the exact formula; the dots are a single random run."⟩
    labels := [⟨"first", ⟨"t / T½", "t / T½"⟩⟩, ⟨"result", ⟨"N/N₀ (%)", "N/N₀ (%)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.HatNhanVaPhongXa
