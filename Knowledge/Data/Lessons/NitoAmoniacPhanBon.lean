import Knowledge.Basic
namespace Knowledge.Data.NitoAmoniacPhanBon
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }

def facts : List Fact := [
  { id := "nt-khong-khi", concept := "nito",
    statement := ⟨"Nitơ chiếm khoảng $78\\%$ thể tích không khí khô, nhưng liên kết ba $\\mathrm{N \\equiv N}$ rất bền nên khó phản ứng.", "Nitrogen makes up about $78\\%$ of the volume of dry air, but its triple bond $\\mathrm{N \\equiv N}$ is very strong, so it reacts only with difficulty."⟩,
    quantity := some ⟨78, 0, "%"⟩, sources := [hoa 11] },
  { id := "nt-haber", concept := "nito",
    statement := ⟨"Tổng hợp amoniac: $\\mathrm{N_2} + 3\\mathrm{H_2} \\rightleftharpoons 2\\mathrm{NH_3}$, tỏa nhiệt, cần áp suất cao, khoảng $400$ đến $500\\,^\\circ\\mathrm{C}$ và chất xúc tác sắt.", "Ammonia synthesis: $\\mathrm{N_2} + 3\\mathrm{H_2} \\rightleftharpoons 2\\mathrm{NH_3}$; it releases heat, needs high pressure, about $400$ to $500\\,^\\circ\\mathrm{C}$, and an iron catalyst."⟩,
    sources := [hoa 11] },
  { id := "nt-ure", concept := "nito",
    statement := ⟨"$100\\,\\mathrm{kg}$ urê nguyên chất chứa khoảng $46.7\\,\\mathrm{kg}$ nitơ.", "$100\\,\\mathrm{kg}$ of pure urea contains about $46.7\\,\\mathrm{kg}$ of nitrogen."⟩,
    quantity := some ⟨467, -1, "kg"⟩, sources := [hoa 9] },
  { id := "nt-npk", concept := "nito",
    statement := ⟨"Ba con số trên bao phân NPK là phần trăm khối lượng $\\mathrm{N}$, $\\mathrm{P_2O_5}$ và $\\mathrm{K_2O}$.", "The three numbers on an NPK fertiliser bag are the mass percentages of $\\mathrm{N}$, $\\mathrm{P_2O_5}$ and $\\mathrm{K_2O}$."⟩,
    sources := [hoa 11] }
]

def lesson : Option Lesson := some {
  slug := "nito-amoniac-phan-bon"
  description := ⟨"Vì sao nitơ trong không khí chưa dùng được ngay, cách tổng hợp amoniac, và vì sao bón đạm quá liều hại cây và nước.", "Why nitrogen in air cannot be used directly, how ammonia is made, and why too much nitrogen fertiliser harms plants and water."⟩
  lead := ⟨"Không khí có khoảng $78\\%$ nitơ, vậy vì sao ruộng vẫn cần bón phân đạm? Câu trả lời nằm ở liên kết rất bền của phân tử nitơ.", "Air is about $78\\%$ nitrogen, so why do fields still need nitrogen fertiliser? The answer lies in the very strong bond of the nitrogen molecule."⟩
  concepts := ["nito"]
  core := [
    ⟨"Nitơ trong không khí chưa dùng được ngay vì liên kết ba $\\mathrm{N \\equiv N}$ rất bền; cây hút đạm dưới dạng ion, thường là nitrat hoặc amoni.", "Nitrogen in air cannot be used directly because its triple bond $\\mathrm{N \\equiv N}$ is very strong; plants take up nitrogen as ions, usually nitrate or ammonium."⟩,
    ⟨"Quá trình Haber biến nitơ thành amoniac ở áp suất cao, nhiệt độ vừa phải và có chất xúc tác sắt; từ amoniac sản xuất được phân đạm.", "The Haber process turns nitrogen into ammonia at high pressure, moderate temperature and with an iron catalyst; ammonia is then used to make nitrogen fertiliser."⟩,
    ⟨"Urê $\\mathrm{CO(NH_2)_2}$ chứa khoảng $46.7\\%$ nitơ theo khối lượng, là một loại phân đạm phổ biến.", "Urea $\\mathrm{CO(NH_2)_2}$ is about $46.7\\%$ nitrogen by mass and is a common nitrogen fertiliser."⟩,
    ⟨"Bón quá nhiều đạm làm rễ cây mất nước do thẩm thấu, còn nitrat thừa trôi xuống hồ làm tảo phát triển quá mức.", "Too much fertiliser draws water out of roots by osmosis, and excess nitrate washed into lakes lets algae bloom."⟩,
    ⟨"Vi khuẩn sống trong nốt sần rễ cây họ đậu cố định được nitơ mà không cần lò nung công nghiệp.", "Bacteria in root nodules of legumes fix nitrogen without any industrial furnace."⟩]
  sections := [
    { heading := ⟨"Vì sao nitơ khó phản ứng và cách biến nó thành amoniac", "Why nitrogen is hard to react and how it becomes ammonia"⟩, paras := [
      ⟨"Mỗi phân tử $\\mathrm{N_2}$ có ba liên kết giữa hai nguyên tử nitơ, nên phá nó cần nhiều năng lượng. Trong quá trình Haber:",
       "Each $\\mathrm{N_2}$ molecule has three bonds between its two nitrogen atoms, so breaking it needs a lot of energy. In the Haber process:"⟩,
      ⟨"$\\mathrm{N_2} + 3\\mathrm{H_2} \\rightleftharpoons 2\\mathrm{NH_3}$", "$\\mathrm{N_2} + 3\\mathrm{H_2} \\rightleftharpoons 2\\mathrm{NH_3}$"⟩,
      ⟨"Phản ứng tỏa nhiệt nên nhiệt độ cao làm cân bằng lùi về phía nitơ và hiđro, cho ít amoniac hơn. Nhưng nhiệt độ cao lại làm phản ứng nhanh hơn. Vì thế người ta chọn nhiệt độ vừa phải, khoảng $400$ đến $500\\,^\\circ\\mathrm{C}$, cùng áp suất cao và chất xúc tác sắt để vừa đủ nhanh vừa đủ sản lượng.",
       "The reaction releases heat, so a higher temperature pushes the balance back toward nitrogen and hydrogen, giving less ammonia. But a higher temperature also makes the reaction faster. So a moderate temperature of about $400$ to $500\\,^\\circ\\mathrm{C}$ is chosen, together with high pressure and an iron catalyst, to be fast enough and still give a useful yield."⟩] },
    { heading := ⟨"Tính lượng nitơ trong phân urê", "Nitrogen in urea"⟩, paras := [
      ⟨"Urê có công thức $\\mathrm{CO(NH_2)_2}$, khối lượng mol làm tròn là $60\\,\\mathrm{g/mol}$, trong đó hai nguyên tử nitơ chiếm $28\\,\\mathrm{g/mol}$. Mô hình:",
       "Urea has the formula $\\mathrm{CO(NH_2)_2}$, with a rounded molar mass of $60\\,\\mathrm{g/mol}$, of which the two nitrogen atoms make up $28\\,\\mathrm{g/mol}$. The model is:"⟩,
      ⟨"$m_{\\mathrm{N}} = \\dfrac{28\\,m}{60}$", "$m_{\\mathrm{N}} = \\dfrac{28\\,m}{60}$"⟩,
      ⟨"Trong đó $m$ là khối lượng urê nguyên chất tính bằng $\\mathrm{kg}$, $m_{\\mathrm{N}}$ là khối lượng nitơ tính bằng $\\mathrm{kg}$, còn $28$ và $60$ là khối lượng mol làm tròn của hai nguyên tử nitơ và của urê. Mô hình giả định urê nguyên chất.",
       "Here $m$ is the mass of pure urea in $\\mathrm{kg}$, $m_{\\mathrm{N}}$ is the mass of nitrogen in $\\mathrm{kg}$, and $28$ and $60$ are the rounded molar masses of the two nitrogen atoms and of urea. The model assumes pure urea."⟩,
      ⟨"Ví dụ: với $m = 100\\,\\mathrm{kg}$, $m_{\\mathrm{N}} = 28 \\times 100 / 60 = 46.6667\\,\\mathrm{kg}$, làm tròn là $46.7\\,\\mathrm{kg}$.",
       "Example: with $m = 100\\,\\mathrm{kg}$, $m_{\\mathrm{N}} = 28 \\times 100 / 60 = 46.6667\\,\\mathrm{kg}$, rounded to $46.7\\,\\mathrm{kg}$."⟩],
      table := some {
        caption := ⟨"Nitơ trong urê nguyên chất theo khối lượng, theo mô hình", "Nitrogen in pure urea by mass, from the model"⟩
        header := [⟨"m urê (kg)", "m urea (kg)"⟩, ⟨"N (kg)", "N (kg)"⟩]
        rows := [
          [⟨"$50$", "$50$"⟩, ⟨"$23.3$", "$23.3$"⟩],
          [⟨"$100$", "$100$"⟩, ⟨"$46.7$", "$46.7$"⟩],
          [⟨"$200$", "$200$"⟩, ⟨"$93.3$", "$93.3$"⟩]] } },
    { heading := ⟨"Đọc bao phân 16-16-8", "Reading a 16-16-8 bag"⟩, paras := [
      ⟨"Bao phân ghi 16-16-8 là phần trăm khối lượng của $\\mathrm{N}$, $\\mathrm{P_2O_5}$ và $\\mathrm{K_2O}$. Một bao $50\\,\\mathrm{kg}$ chứa $16\\%$ nitơ, tức $0.16 \\times 50 = 8\\,\\mathrm{kg}$ $\\mathrm{N}$.",
       "A bag marked 16-16-8 gives the mass percentages of $\\mathrm{N}$, $\\mathrm{P_2O_5}$ and $\\mathrm{K_2O}$. A $50\\,\\mathrm{kg}$ bag contains $16\\%$ nitrogen, that is $0.16 \\times 50 = 8\\,\\mathrm{kg}$ of $\\mathrm{N}$."⟩] },
    { heading := ⟨"Bón đạm: nhiều hơn không tốt hơn", "More fertiliser is not better"⟩, paras := [
      ⟨"Cây chỉ hút đạm đến một mức nhất định. Bón thừa làm dung dịch đất đậm đặc, rễ mất nước do thẩm thấu; nitrat dư trôi theo nước xuống ao hồ, nơi tảo sinh sôi quá mức.",
       "A plant takes up only a certain amount of nitrogen. Excess fertiliser makes the soil solution concentrated, and roots lose water by osmosis; surplus nitrate washed into ponds and lakes lets algae multiply out of control."⟩,
      ⟨"Phân chuồng cũng cung cấp đạm, nhưng nhả chậm hơn phân hóa học. Cây họ đậu có vi khuẩn ở nốt sần rễ, cố định nitơ từ không khí mà không cần lò nung.",
       "Manure also supplies nitrogen, but it releases it more slowly than chemical fertiliser. Legumes have bacteria in root nodules that fix nitrogen from the air without any furnace."⟩] }
  ]
  confusions := [
    ⟨"Bón đạm càng nhiều cây càng tốt: quá liều làm rễ mất nước và nitrat trôi gây hại cho hồ.", "The more nitrogen fertiliser, the better the plant: too much dries out roots and washed nitrate harms lakes."⟩,
    ⟨"Cây lấy đạm thẳng từ khí nitơ trong không khí: cây hút đạm dưới dạng ion, còn nitơ khí phải được biến đổi trước, nhờ vi khuẩn hoặc nhờ công nghiệp.", "Plants take nitrogen straight from the air: plants take up nitrogen as ions, and nitrogen gas must first be converted, by bacteria or by industry."⟩,
    ⟨"Phân hóa học khác hẳn ion nitrat trong phân chuồng: cây hấp thu cùng dạng ion dù nguồn là phân hóa học hay phân chuồng; khác nhau chủ yếu ở tốc độ nhả đạm.", "Chemical fertiliser is entirely different from the nitrate ions in manure: plants take up the same ions from either source; the main difference is how fast nitrogen is released."⟩]
  selfCheck := [
    { q := ⟨"Một bao urê $50\\,\\mathrm{kg}$ nguyên chất chứa khoảng bao nhiêu kg nitơ?", "About how many kg of nitrogen does a $50\\,\\mathrm{kg}$ bag of pure urea contain?"⟩,
      a := ⟨"$m_{\\mathrm{N}} = 28 \\times 50 / 60 \\approx 23.3\\,\\mathrm{kg}$.", "$m_{\\mathrm{N}} = 28 \\times 50 / 60 \\approx 23.3\\,\\mathrm{kg}$."⟩ },
    { q := ⟨"Vì sao không chọn nhiệt độ thật cao để tổng hợp amoniac cho nhanh?", "Why not choose a very high temperature to make ammonia faster?"⟩,
      a := ⟨"Phản ứng tỏa nhiệt nên nhiệt độ cao làm cân bằng lùi về phía nitơ và hiđro, ít amoniac hơn. Người ta chọn khoảng $400$ đến $500\\,^\\circ\\mathrm{C}$ để cân bằng giữa tốc độ và hiệu suất.", "The reaction releases heat, so a high temperature shifts the balance back toward nitrogen and hydrogen, giving less ammonia. Chemists choose about $400$ to $500\\,^\\circ\\mathrm{C}$ to balance speed and yield."⟩ },
    { q := ⟨"Vì sao nitrat thừa trong nước làm tảo phát triển mạnh?", "Why does excess nitrate in water make algae grow strongly?"⟩,
      a := ⟨"Nitrat là chất dinh dưỡng của tảo. Khi lượng nitrat trong nước tăng quá nhiều, tảo được nuôi dưỡng nhanh và sinh sôi quá mức, gây hại cho hồ.", "Nitrate is a nutrient for algae. When nitrate in the water rises too much, the algae are fed quickly and multiply excessively, harming the lake."⟩ }]
  scene := {
    alt := ⟨"Phân tử urê 3D với hai hạt xanh là nitơ; cột phân và phần xanh trong cột là khối lượng nitơ.", "A 3D urea molecule with two blue balls for nitrogen; the fertiliser column and its blue part show the nitrogen mass."⟩
    altLong := ⟨"Bên trái là phân tử urê, hai hạt xanh là nitơ. Cột trắng là khối lượng phân, phần xanh trong cột là khối lượng nitơ. Kéo khối lượng phân m từ 0 đến 200 kg để thấy phần nitơ tăng theo đường thẳng.", "On the left, a urea molecule with its two blue balls of nitrogen. The white column is the fertiliser mass and its blue part the nitrogen mass. Drag the fertiliser mass m from 0 to 200 kg to see the nitrogen part grow in a straight line."⟩
    caption := ⟨"Kéo khối lượng urê $m$ từ $0$ đến $200\\,\\mathrm{kg}$ để thấy khối lượng nitơ tăng theo $m_{\\mathrm{N}} = 28\\,m/60$. Ví dụ: với $m = 100\\,\\mathrm{kg}$, $m_{\\mathrm{N}} = 46.6667\\,\\mathrm{kg}$. Mô hình giả định urê nguyên chất và khối lượng mol làm tròn.", "Drag the urea mass $m$ from $0$ to $200\\,\\mathrm{kg}$ to see the nitrogen mass grow with $m_{\\mathrm{N}} = 28\\,m/60$. Example: with $m = 100\\,\\mathrm{kg}$, $m_{\\mathrm{N}} = 46.6667\\,\\mathrm{kg}$. The model assumes pure urea and rounded molar masses."⟩
    labels := [⟨"first", ⟨"m (kg)", "m (kg)"⟩⟩, ⟨"result", ⟨"N (kg)", "N (kg)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.NitoAmoniacPhanBon
