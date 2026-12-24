import Knowledge.Basic
namespace Knowledge.Data.HoocmonVaDuongHuyet
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "hm-dinh-nghia", concept := "hoocmon",
    statement := ⟨"Hoocmôn là chất truyền tin do tuyến nội tiết tiết vào máu, tác động lên tế bào có thụ thể phù hợp.", "A hormone is a messenger released into the blood by an endocrine gland, acting on cells with a matching receptor."⟩,
    sources := [sinh 8] },
  { id := "hm-insulin", concept := "hoocmon",
    statement := ⟨"Insulin làm giảm đường huyết, glucagon làm tăng; cả hai do tụy tiết ra.", "Insulin lowers blood sugar and glucagon raises it; both are released by the pancreas."⟩,
    sources := [sinh 8] },
  { id := "hm-lucdoi", concept := "hoocmon",
    statement := ⟨"Đường huyết lúc đói dưới $5.6\\,\\mathrm{mmol/L}$ được xem là bình thường; từ $7.0\\,\\mathrm{mmol/L}$ trở lên thuộc ngưỡng chẩn đoán tiểu đường.", "Fasting blood glucose below $5.6\\,\\mathrm{mmol/L}$ counts as normal; $7.0\\,\\mathrm{mmol/L}$ or more is in the diagnostic range for diabetes."⟩,
    sources := [ext "American Diabetes Association (2024). 2. Diagnosis and classification of diabetes: Standards of Care in Diabetes 2024. Diabetes Care 47 (Suppl. 1), S20-S42."] },
  { id := "hm-vi-du", concept := "hoocmon",
    statement := ⟨"Với $5\\,\\mathrm{mmol/L}$ và $5\\,\\mathrm{L}$ máu, lượng đường trong máu khoảng $4.5\\,\\mathrm{g}$.", "With $5\\,\\mathrm{mmol/L}$ and $5\\,\\mathrm{L}$ of blood, the sugar in the blood is about $4.5\\,\\mathrm{g}$."⟩,
    quantity := some ⟨45, -1, "g"⟩, sources := [sinh 8] }
]

def lesson : Option Lesson := some {
  slug := "hoocmon-va-duong-huyet"
  description := ⟨"Vì sao insulin và glucagon giữ đường huyết gần ổn định, và vì sao tiểu đường không chỉ do ăn nhiều đường.", "Why insulin and glucagon keep blood sugar nearly steady, and why diabetes is not caused by sugar alone."⟩
  lead := ⟨"Sau một bữa có cơm và trái cây, đường đi vào máu, nhưng đường huyết không tăng mãi. Điều gì kéo nó trở về mức ổn định?", "After a meal of rice and fruit, sugar enters the blood, but the level does not keep climbing. What pulls it back to a steady value?"⟩
  concepts := ["hoocmon"]
  core := [
    ⟨"Hoocmôn là chất truyền tin do tuyến nội tiết tiết vào máu, chỉ tác động lên tế bào có thụ thể phù hợp.", "A hormone is a messenger that an endocrine gland releases into the blood, acting only on cells with a matching receptor."⟩,
    ⟨"Insulin do tụy tiết ra làm giảm đường huyết; glucagon, cũng từ tụy, làm tăng đường huyết. Hai hoocmôn này tác động ngược nhau, như hai chiều của một bộ điều nhiệt.", "Insulin, made by the pancreas, lowers blood sugar; glucagon, also from the pancreas, raises it. The two act in opposite directions, like the two sides of a thermostat."⟩,
    ⟨"Đây là phản hồi âm: khi đường huyết lệch khỏi mức chuẩn, cơ thể phản ứng để kéo nó trở lại.", "This is negative feedback: when blood sugar moves away from its set point, the body responds to pull it back."⟩,
    ⟨"Tiểu đường type $1$ xảy ra khi hệ miễn dịch phá các tế bào tiết insulin; type $2$ xảy ra khi tế bào đáp ứng kém với insulin. Cả hai đều cần bác sĩ theo dõi.", "Type $1$ diabetes happens when the immune system destroys insulin-making cells; type $2$ happens when cells respond poorly to insulin. Both need a doctor's follow-up."⟩]
  sections := [
    { heading := ⟨"Phản hồi âm như bộ điều nhiệt", "Negative feedback, like a thermostat"⟩, paras := [
      ⟨"Sau bữa ăn, khi đường huyết tăng, tụy tiết insulin để tế bào lấy đường khỏi máu và gan dự trữ đường. Khi đường huyết xuống thấp, tụy tiết glucagon để gan trả đường vào máu. Cả hai chiều đều nhằm đưa đường huyết về mức chuẩn.",
       "After a meal, when blood sugar rises, the pancreas releases insulin so cells take sugar from the blood and the liver stores it. When blood sugar falls low, the pancreas releases glucagon so the liver releases sugar into the blood. Both directions aim to return blood sugar to its set point."⟩,
      ⟨"Ngoài đường huyết, adrenaline được tiết khi căng thẳng hoặc sợ hãi, làm tim đập nhanh và tăng đường vào máu. Hoocmôn tuyến giáp điều hòa tốc độ chuyển hóa của cơ thể.",
       "Beyond blood sugar, adrenaline is released under stress or fright, speeding the heart and raising blood sugar. Thyroid hormone sets the body's metabolic rate."⟩] },
    { heading := ⟨"Ví dụ: đường trong $5$ lít máu", "Example: sugar in $5$ litres of blood"⟩, paras := [
      ⟨"Đường huyết đo bằng nồng độ $c$ tính bằng $\\mathrm{mmol/L}$. Coi máu trộn đều, với thể tích $V = 5\\,\\mathrm{L}$ và khối lượng mol của glucose $M = 180\\,\\mathrm{g/mol}$, khối lượng đường trong máu là:",
       "Blood sugar is measured as a concentration $c$ in $\\mathrm{mmol/L}$. Treating the blood as evenly mixed, with volume $V = 5\\,\\mathrm{L}$ and glucose molar mass $M = 180\\,\\mathrm{g/mol}$, the mass of sugar in the blood is:"⟩,
      ⟨"$m = \\dfrac{c \\cdot V \\cdot M}{1\\,000} = 0.9\\,c$", "$m = \\dfrac{c \\cdot V \\cdot M}{1\\,000} = 0.9\\,c$"⟩,
      ⟨"Trong đó $m$ là khối lượng đường tính bằng $\\mathrm{g}$, $c$ là đường huyết, $V$ là thể tích máu và $M$ là khối lượng mol; chia cho $1\\,000$ để đổi $\\mathrm{mg}$ thành $\\mathrm{g}$. Mô hình giả định máu trộn đều và nồng độ đồng đều khắp cơ thể.",
       "Here $m$ is the mass of sugar in $\\mathrm{g}$, $c$ is blood sugar, $V$ is the blood volume and $M$ is the molar mass; dividing by $1\\,000$ converts $\\mathrm{mg}$ to $\\mathrm{g}$. The model assumes the blood is evenly mixed and the concentration is the same throughout the body."⟩,
      ⟨"Ví dụ: với $c = 5\\,\\mathrm{mmol/L}$, $m = 0.9 \\times 5 = 4.5\\,\\mathrm{g}$, khoảng một thìa cà phê đường cho toàn bộ máu trong người.",
       "Example: with $c = 5\\,\\mathrm{mmol/L}$, $m = 0.9 \\times 5 = 4.5\\,\\mathrm{g}$, about one teaspoon of sugar for the whole blood volume."⟩,
      ⟨"Một bữa có $60\\,\\mathrm{g}$ carbohydrate không đổ hết vào máu cùng lúc. Đường được đưa vào dần qua tiêu hóa, còn insulin và gan điều chỉnh lượng đường theo thời gian.",
       "A meal with $60\\,\\mathrm{g}$ of carbohydrate does not pour into the blood all at once. Sugar enters gradually through digestion, while insulin and the liver adjust the level over time."⟩] }
  ]
  confusions := [
    ⟨"Tiểu đường không chỉ do ăn nhiều đường. Type $1$ do hệ miễn dịch phá tế bào tiết insulin; type $2$ liên quan đến khả năng đáp ứng với insulin, có nhiều yếu tố góp phần.", "Diabetes is not caused by sugar alone. Type $1$ results from the immune system destroying insulin-making cells; type $2$ involves how cells respond to insulin, with several factors involved."⟩,
    ⟨"Insulin không tiêu hủy đường. Nó giúp tế bào nhận đường từ máu để dùng hoặc dự trữ, nhờ đó đường huyết giảm.", "Insulin does not destroy sugar. It helps cells take up sugar from the blood to use or store, so blood sugar falls."⟩,
    ⟨"Hoocmôn không chỉ liên quan tới giới tính. Insulin, glucagon, adrenaline và hoocmôn tuyến giáp điều hòa nhiều chức năng khác nhau của cơ thể.", "Hormones are not only about sex. Insulin, glucagon, adrenaline and thyroid hormone regulate many different body functions."⟩]
  selfCheck := [
    { q := ⟨"Đường huyết là $8\\,\\mathrm{mmol/L}$ và máu có thể tích $5\\,\\mathrm{L}$. Khối lượng đường trong máu là bao nhiêu gam?", "Blood sugar is $8\\,\\mathrm{mmol/L}$ and the blood volume is $5\\,\\mathrm{L}$. What is the mass of sugar in grams?"⟩,
      a := ⟨"$m = 0.9 \\times 8 = 7.2\\,\\mathrm{g}$.", "$m = 0.9 \\times 8 = 7.2\\,\\mathrm{g}$."⟩ },
    { q := ⟨"Vì sao insulin và glucagon được gọi là phản hồi âm?", "Why are insulin and glucagon described as negative feedback?"⟩,
      a := ⟨"Tác động của chúng ngược với độ lệch: đường huyết cao làm insulin tăng để đưa nó xuống, đường huyết thấp làm glucagon tăng để đưa nó lên.", "Their effects oppose the deviation: high blood sugar raises insulin to bring it down, and low blood sugar raises glucagon to bring it up."⟩ },
    { q := ⟨"Một bữa ăn có $60\\,\\mathrm{g}$ carbohydrate, vì sao đường huyết không tăng đột ngột ngay lập tức?", "A meal contains $60\\,\\mathrm{g}$ of carbohydrate. Why does blood sugar not jump at once?"⟩,
      a := ⟨"Đường được đưa vào máu dần qua tiêu hóa, và insulin cùng gan điều chỉnh lượng đường theo thời gian, nên đường huyết tăng vừa phải rồi giảm dần.", "Sugar enters the blood gradually through digestion, and insulin and the liver adjust the level over time, so blood sugar rises modestly and then falls."⟩ }]
  scene := {
    alt := ⟨"Mạch máu 3D chứa hạt đường trắng; hai mũi tên insulin kéo xuống và glucagon đẩy lên.", "A 3D vessel holds white sugar beads; two arrows show insulin pulling the level down and glucagon pushing it up."⟩
    altLong := ⟨"Mạch máu hồng trong không gian 3D chứa các hạt đường trắng; số hạt tăng khi đường huyết tăng. Mũi tên xanh tượng trưng insulin kéo xuống, mũi tên cam tượng trưng glucagon đẩy lên. Đồ thị bên cạnh vẽ lượng đường trong máu theo đường huyết.", "A pink 3D vessel holds white sugar beads, more of them as blood sugar rises. A blue arrow stands for insulin pulling the level down and an amber arrow for glucagon pushing it up. A graph beside it plots sugar in the blood against blood sugar."⟩
    caption := ⟨"Kéo đường huyết $c$ từ $2$ đến $20\\,\\mathrm{mmol/L}$ để thấy lượng đường trong $5\\,\\mathrm{L}$ máu tăng theo $m = 0.9\\,c$. Với $c = 5$, $m = 4.5\\,\\mathrm{g}$. Mỗi hạt trắng là $0.1\\,\\mathrm{g}$ đường, làm tròn tới hạt gần nhất.", "Drag blood sugar $c$ from $2$ to $20\\,\\mathrm{mmol/L}$ to see the sugar in $5\\,\\mathrm{L}$ of blood rise as $m = 0.9\\,c$. At $c = 5$, $m = 4.5\\,\\mathrm{g}$. Each white bead is $0.1\\,\\mathrm{g}$ of sugar, rounded to the nearest bead."⟩
    labels := [⟨"first", ⟨"Đường huyết (mmol/L)", "Blood glucose (mmol/L)"⟩⟩, ⟨"result", ⟨"Đường trong máu (g)", "Sugar in the blood (g)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.HoocmonVaDuongHuyet
