import Knowledge.Basic
namespace Knowledge.Data.ChuTrinhCacbonVaNito
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "ct-ppm", concept := "chu-trinh-sinh-dia-hoa",
    statement := ⟨"Cứ khoảng $2.124$ tỉ tấn cacbon ở lại khí quyển thì $\\mathrm{CO_2}$ tăng $1$ ppm.", "Roughly $2.124$ billion tonnes of carbon staying in the air raises $\\mathrm{CO_2}$ by $1$ ppm."⟩,
    quantity := some ⟨2124, -3, "tỉ tấn"⟩,
    sources := [ext "Friedlingstein, P. et al. (2023). Global Carbon Budget 2023. Earth System Science Data 15, 5301-5369."] },
  { id := "ct-chia", concept := "chu-trinh-sinh-dia-hoa",
    statement := ⟨"Từ $2013$ đến $2022$, khoảng $47\\%$ lượng $\\mathrm{CO_2}$ con người thải ra ở lại khí quyển; phần còn lại do đất liền và đại dương hấp thụ.", "From $2013$ to $2022$, about $47\\%$ of the $\\mathrm{CO_2}$ humans emitted stayed in the atmosphere; the rest was taken up by land and ocean."⟩,
    quantity := some ⟨47, 0, "%"⟩,
    sources := [ext "Friedlingstein, P. et al. (2023). Global Carbon Budget 2023. Earth System Science Data 15, 5301-5369."] },
  { id := "ct-cacbon", concept := "chu-trinh-sinh-dia-hoa",
    statement := ⟨"Cacbon vào sinh vật qua quang hợp, trở lại không khí qua hô hấp, phân giải và đốt cháy.", "Carbon enters living things through photosynthesis and returns to the air through respiration, decomposition and burning."⟩,
    sources := [sinh 12] },
  { id := "ct-nito", concept := "chu-trinh-sinh-dia-hoa",
    statement := ⟨"Vi khuẩn cố định đạm biến $\\mathrm{N_2}$ thành amoni, vi khuẩn nitrat hóa tạo nitrat cho cây hút, vi khuẩn phản nitrat hóa trả $\\mathrm{N_2}$ về không khí.", "Nitrogen-fixing bacteria turn $\\mathrm{N_2}$ into ammonium, nitrifying bacteria make nitrate for plants to take up, and denitrifying bacteria return $\\mathrm{N_2}$ to the air."⟩,
    sources := [sinh 12] }
]

def lesson : Option Lesson := some {
  slug := "chu-trinh-cacbon-va-nito"
  description := ⟨"Giải thích vì sao chỉ phần cacbon ở lại không khí làm CO₂ tăng, vì sao cây lớn lên nhờ cacbon từ không khí và nitơ từ đất.", "Explain why only the carbon that stays in the air raises CO₂, and why plants gain weight from air carbon but need nitrogen from soil."⟩
  lead := ⟨"Khi đốt một lít xăng, khí thải đi đâu, và vì sao rừng xanh không thể gánh hết lượng $\\mathrm{CO_2}$ con người thải ra? Câu trả lời nằm ở việc chỉ một phần cacbon thải ra thật sự ở lại khí quyển.", "When a litre of petrol burns, where does the exhaust go, and why can forests not absorb all the $\\mathrm{CO_2}$ people emit? The answer is that only part of the emitted carbon actually stays in the air."⟩
  concepts := ["chu-trinh-sinh-dia-hoa"]
  core := [
    ⟨"Cacbon đi vòng: quang hợp đưa cacbon từ không khí vào sinh vật, còn hô hấp, phân giải và đốt cháy trả lại $\\mathrm{CO_2}$.", "Carbon circulates: photosynthesis moves carbon from the air into living things, and respiration, decomposition and burning return $\\mathrm{CO_2}$ to the air."⟩,
    ⟨"Chỉ phần cacbon ở lại khí quyển mới làm $\\mathrm{CO_2}$ tăng: khoảng $2.124$ tỉ tấn cacbon ở lại làm nồng độ tăng $1$ ppm.", "Only the carbon that stays in the air raises $\\mathrm{CO_2}$: about $2.124$ billion tonnes of carbon staying there raises the level by $1$ ppm."⟩,
    ⟨"Vòng nhanh (thực vật, đất) khác vòng chậm (đá, than, dầu). Cacbon từ than và dầu vốn bị khóa lâu trong lòng đất, khi đốt thì được thêm vào hệ đang lưu thông.", "The fast cycle (plants and soil) differs from the slow one (rock, coal and oil). Carbon from coal and oil was locked away for ages; burning adds it to the cycle that is already circulating."⟩,
    ⟨"Không khí có khoảng $78\\%$ nitơ, nhưng cây không tự dùng được khí $\\mathrm{N_2}$; vi khuẩn phải biến nó thành dạng cây dùng được.", "Air is about $78\\%$ nitrogen, yet plants cannot use $\\mathrm{N_2}$ by themselves; bacteria must convert it into a form plants can use."⟩]
  sections := [
    { heading := ⟨"Phần cacbon ở lại khí quyển", "The part of carbon that stays in the air"⟩, paras := [
      ⟨"Mức tăng $\\mathrm{CO_2}$ không phụ thuộc vào tổng lượng thải, mà vào lượng ở lại. Mô hình đơn giản viết:",
       "The rise in $\\mathrm{CO_2}$ depends not on total emissions but on the amount that stays. The simple model reads:"⟩,
      ⟨"$\\Delta\\mathrm{CO_2} = \\dfrac{m}{2.124}$", "$\\Delta\\mathrm{CO_2} = \\dfrac{m}{2.124}$"⟩,
      ⟨"Trong đó $m$ là lượng cacbon ở lại khí quyển tính bằng tỉ tấn C, còn $\\Delta\\mathrm{CO_2}$ là mức tăng nồng độ tính bằng ppm, so với mức trước thời công nghiệp. Hệ số $2.124$ là tỉ tấn C cho mỗi ppm. Mô hình giả định $m$ đã là phần ở lại; nếu chỉ biết lượng thải thì phải nhân với tỉ lệ ở lại trước, ví dụ $0.47$.",
       "Here $m$ is the carbon that stays in the air in billion tonnes of C, and $\\Delta\\mathrm{CO_2}$ is the rise in concentration in ppm above the pre-industrial level. The factor $2.124$ is billion tonnes of C per ppm. The model takes $m$ as the part that stays; if only emissions are known, multiply by the share that stays first, for example $0.47$."⟩,
      ⟨"Ví dụ: với $m = 212.4$ tỉ tấn C, $\\Delta\\mathrm{CO_2} = 212.4 / 2.124 = 100$ ppm. Một kilôgam cacbon tương đương $44/12 \\approx 3.67$ kilôgam $\\mathrm{CO_2}$ khi tính theo khối lượng phân tử.",
       "Example: with $m = 212.4$ billion tonnes of C, $\\Delta\\mathrm{CO_2} = 212.4 / 2.124 = 100$ ppm. One kilogram of carbon equals $44/12 \\approx 3.67$ kilograms of $\\mathrm{CO_2}$ by molecular mass."⟩] },
    { heading := ⟨"Vòng nhanh và vòng chậm", "The fast and slow cycles"⟩, paras := [
      ⟨"Cacbon sống trong sinh vật và đất luân chuyển nhanh; cacbon bị khóa trong đá, than và dầu thì luân chuyển rất chậm. Bảng dưới đây so sánh hai kho.",
       "Carbon in living things and soil cycles quickly; carbon locked in rock, coal and oil cycles very slowly. The table compares the two stores."⟩],
      table := some {
        caption := ⟨"Hai kho cacbon", "Two carbon stores"⟩,
        header := [⟨"Kho cacbon", "Carbon store"⟩, ⟨"Cách đi", "Route"⟩, ⟨"Tốc độ", "Speed"⟩],
        rows := [
          [⟨"Sinh vật và đất", "Living things and soil"⟩, ⟨"Quang hợp, hô hấp, phân giải, đốt cháy", "Photosynthesis, respiration, decomposition, burning"⟩, ⟨"Nhanh", "Fast"⟩],
          [⟨"Đá, than và dầu", "Rock, coal and oil"⟩, ⟨"Hình thành chậm trong địa chất; đốt cháy thì đưa lại vào không khí", "Formed slowly in geology; burning returns it to the air"⟩, ⟨"Chậm", "Slow"⟩]] } },
    { heading := ⟨"Vì sao cây cần nitơ từ đất", "Why plants need nitrogen from soil"⟩, paras := [
      ⟨"Không khí có khoảng $78\\%$ thể tích là nitơ, nhưng cây không lấy trực tiếp từ đó. Vi khuẩn cố định đạm biến $\\mathrm{N_2}$ thành amoni; vi khuẩn nitrat hóa tạo nitrat để cây hút; vi khuẩn phản nitrat hóa trả $\\mathrm{N_2}$ về không khí. Cây lớn nhờ nitơ từ đất đã qua các bước đó.",
       "About $78\\%$ of air by volume is nitrogen, but plants do not take it in directly. Nitrogen-fixing bacteria turn $\\mathrm{N_2}$ into ammonium; nitrifying bacteria make nitrate for plants to take up; denitrifying bacteria return $\\mathrm{N_2}$ to the air. Plants grow on nitrogen that has passed through these steps."⟩] },
    { heading := ⟨"Cây nặng lên từ đâu", "Where a tree's weight comes from"⟩, paras := [
      ⟨"Phần lớn khối lượng khô của cây được tạo từ $\\mathrm{CO_2}$ và nước qua quang hợp, không phải từ chất trong đất. Đất cung cấp nước và các chất khoáng như nitơ. Một khu rừng trưởng thành có thể chứa rất nhiều cacbon, nhưng lượng cacbon hấp thụ ròng mỗi năm nhỏ hơn nhiều so với tổng quang hợp, vì cây cũng hô hấp và rụng lá.",
       "Most of a tree's dry mass is built from $\\mathrm{CO_2}$ and water by photosynthesis, not from substances in the soil. Soil supplies water and minerals such as nitrogen. A mature forest can hold a great deal of carbon, but its net uptake each year is much smaller than its total photosynthesis, because trees also respire and shed leaves."⟩] }
  ]
  confusions := [
    ⟨"Cây lớn lên chủ yếu bằng chất lấy từ đất: không, phần lớn khối lượng khô của cây được tạo từ $\\mathrm{CO_2}$ trong không khí và nước.", "Plants grow mainly on substances from the soil: no, most of their dry mass is built from $\\mathrm{CO_2}$ in the air and water."⟩,
    ⟨"Cây hút thẳng nitơ trong không khí: không, cây cần nitơ đã được biến đổi, chủ yếu nhờ vi khuẩn, thành dạng dùng được.", "Plants take nitrogen straight from the air: no, plants need it converted, mainly by bacteria, into a usable form."⟩,
    ⟨"$\\mathrm{CO_2}$ do người và thú thở ra là nguyên nhân làm $\\mathrm{CO_2}$ khí quyển tăng: không, đó là vòng nhanh; phần làm tăng nồng độ là cacbon thêm vào từ nguồn chậm, chủ yếu từ nhiên liệu hóa thạch.", "$\\mathrm{CO_2}$ breathed out by people and animals is what raises atmospheric $\\mathrm{CO_2}$: no, that is the fast cycle; the rise comes from carbon added from slow stores, mainly fossil fuels."⟩]
  selfCheck := [
    { q := ⟨"Nếu $m = 212.4$ tỉ tấn C ở lại khí quyển, $\\mathrm{CO_2}$ tăng bao nhiêu ppm?", "If $m = 212.4$ billion tonnes of C stay in the air, by how many ppm does $\\mathrm{CO_2}$ rise?"⟩,
      a := ⟨"$212.4 / 2.124 = 100$ ppm.", "$212.4 / 2.124 = 100$ ppm."⟩ },
    { q := ⟨"Một kilôgam cacbon tương đương bao nhiêu kilôgam $\\mathrm{CO_2}$?", "How many kilograms of $\\mathrm{CO_2}$ equal one kilogram of carbon?"⟩,
      a := ⟨"$44/12 \\approx 3.67$ kilôgam, vì phân tử $\\mathrm{CO_2}$ có khối lượng $44$ còn nguyên tử cacbon có khối lượng $12$.", "$44/12 \\approx 3.67$ kilograms, because the $\\mathrm{CO_2}$ molecule has mass $44$ and the carbon atom has mass $12$."⟩ },
    { q := ⟨"Nếu một năm thải $100$ tỉ tấn C và chỉ $47\\%$ ở lại khí quyển, thì bao nhiêu tỉ tấn C ở lại và $\\mathrm{CO_2}$ tăng bao nhiêu ppm?", "If $100$ billion tonnes of C are emitted in a year and only $47\\%$ stay in the air, how many billion tonnes stay, and by how many ppm does $\\mathrm{CO_2}$ rise?"⟩,
      a := ⟨"$0.47 \\times 100 = 47$ tỉ tấn C ở lại; $47 / 2.124 \\approx 22.1$ ppm.", "$0.47 \\times 100 = 47$ billion tonnes of C stay; $47 / 2.124 \\approx 22.1$ ppm."⟩ }]
  scene := {
    alt := ⟨"Cây hút hạt trắng CO₂ từ không khí; hạt hồng là phần tăng thêm, cạnh đồ thị mức tăng CO₂ theo lượng cacbon ở lại.", "A tree takes in white CO₂ beads from the air; pink beads are the rise, beside a graph of CO₂ rise against carbon staying in the air."⟩
    altLong := ⟨"Một cây xanh hút hạt trắng CO₂ từ không khí và giữ cacbon trong thân; hạt hồng là phần tăng thêm, cột cam tăng theo m, cạnh đồ thị mức tăng CO₂ theo m.", "A green tree takes white CO₂ beads from the air and keeps the carbon in its trunk; pink beads show the rise, an amber column grows with m, beside a graph of the CO₂ rise against m."⟩
    caption := ⟨"Kéo lượng cacbon ở lại khí quyển $m$ từ $0$ đến $400$ tỉ tấn C để thấy mức tăng $\\mathrm{CO_2}$ là $m/2.124$ ppm; tại $m = 212.4$, mức tăng là $100$ ppm so với mức trước thời công nghiệp. Cây và hạt chỉ là minh họa.", "Drag the carbon staying in the air, $m$, from $0$ to $400$ billion tonnes of C to see the $\\mathrm{CO_2}$ rise of $m/2.124$ ppm; at $m = 212.4$ the rise is $100$ ppm above pre-industrial. The tree and beads are illustrations."⟩
    labels := [⟨"first", ⟨"m (tỉ tấn C)", "m (billion t C)"⟩⟩, ⟨"result", ⟨"CO₂ (ppm)", "CO₂ (ppm)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ChuTrinhCacbonVaNito
