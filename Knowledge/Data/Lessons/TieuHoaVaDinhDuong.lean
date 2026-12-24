import Knowledge.Basic
namespace Knowledge.Data.TieuHoaVaDinhDuong
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

/-- Facts of lesson `tieu-hoa-va-dinh-duong`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "td-gluxit", concept := "dinh-duong",
    statement := ⟨"Oxi hóa hoàn toàn $1\\,\\mathrm{g}$ gluxit (đường, tinh bột) giải phóng khoảng $4.3\\,\\mathrm{kcal}$.",
                  "Fully oxidising $1\\,\\mathrm{g}$ of carbohydrate (sugar, starch) releases about $4.3\\,\\mathrm{kcal}$."⟩,
    quantity := some ⟨43, -1, "kcal/g"⟩,
    sources := [sinh 8] },
  { id := "td-protein", concept := "dinh-duong",
    statement := ⟨"$1\\,\\mathrm{g}$ prôtêin giải phóng khoảng $4.1\\,\\mathrm{kcal}$.",
                  "$1\\,\\mathrm{g}$ of protein releases about $4.1\\,\\mathrm{kcal}$."⟩,
    quantity := some ⟨41, -1, "kcal/g"⟩,
    sources := [sinh 8] },
  { id := "td-lipit", concept := "dinh-duong",
    statement := ⟨"$1\\,\\mathrm{g}$ lipit (mỡ, dầu) giải phóng khoảng $9.3\\,\\mathrm{kcal}$, nhiều gấp hơn hai lần gluxit.",
                  "$1\\,\\mathrm{g}$ of lipid (fat, oil) releases about $9.3\\,\\mathrm{kcal}$, more than twice as much as carbohydrate."⟩,
    quantity := some ⟨93, -1, "kcal/g"⟩,
    sources := [sinh 8] },
  { id := "td-ruot-non", concept := "he-tieu-hoa",
    statement := ⟨"Ruột non dài khoảng $3\\,\\mathrm{m}$, là nơi tiêu hóa và hấp thụ chủ yếu.",
                  "The small intestine is about $3\\,\\mathrm{m}$ long and is the main site of digestion and absorption."⟩,
    quantity := some ⟨3, 0, "m"⟩,
    sources := [sinh 8] },
  { id := "td-ph-da-day", concept := "he-tieu-hoa",
    statement := ⟨"Dịch vị trong dạ dày rất axit, $\\mathrm{pH}$ khoảng $2$, đủ để pepsin cắt prôtêin.",
                  "Gastric juice in the stomach is very acidic, with $\\mathrm{pH}$ about $2$, enough for pepsin to cut protein."⟩,
    quantity := some ⟨2, 0, ""⟩,
    sources := [sinh 8] },
  { id := "td-ph-nuoc-bot", concept := "he-tieu-hoa",
    statement := ⟨"Nước bọt gần trung tính ($\\mathrm{pH}$ khoảng $7$); amilaza trong nước bọt bắt đầu cắt tinh bột thành đường.",
                  "Saliva is near neutral ($\\mathrm{pH}$ about $7$); its amylase starts cutting starch into sugar."⟩,
    quantity := some ⟨7, 0, ""⟩,
    sources := [sinh 8] },
  { id := "td-ph-ruot", concept := "he-tieu-hoa",
    statement := ⟨"Ở ruột non môi trường trung tính đến hơi kiềm ($\\mathrm{pH}$ khoảng $6$ đến $7.4$; dịch tụy có $\\mathrm{pH}$ khoảng $8$), hợp với các enzim của tụy và ruột.",
                  "In the small intestine the medium is neutral to slightly alkaline ($\\mathrm{pH}$ about $6$ to $7.4$; pancreatic juice about $8$), suiting the enzymes from the pancreas and gut."⟩,
    quantity := some ⟨8, 0, ""⟩,
    sources := [sinh 8] },
  { id := "td-bmr", concept := "dinh-duong",
    statement := ⟨"Năng lượng nghỉ (chuyển hóa cơ sở) của người trưởng thành theo công thức Mi-phlin: nam $= 10m + 6.25h - 5a + 5$; nữ $= 10m + 6.25h - 5a - 161$ (kcal mỗi ngày, $m$ là cân nặng kg, $h$ là chiều cao cm, $a$ là tuổi tính bằng năm).",
                  "Resting energy (basal metabolic rate) of an adult by the Mifflin equation: men $= 10m + 6.25h - 5a + 5$; women $= 10m + 6.25h - 5a - 161$ (kcal per day, $m$ weight in kg, $h$ height in cm, $a$ age in years)."⟩,
    sources := [ext "Mifflin, M. D. et al. (1990). A new predictive equation for resting energy expenditure in healthy individuals. American Journal of Clinical Nutrition 51, 241-247."] }]

def lesson : Option Lesson := some {
  slug := "tieu-hoa-va-dinh-duong"
  description := ⟨"Enzim cắt thức ăn thành phân tử nhỏ, và năng lượng của một bữa ăn tính từ gluxit, prôtêin và lipit theo kcal.", "How enzymes cut food into small molecules, and how a meal's energy follows from its carbohydrate, protein and fat in kcal."⟩
  lead := ⟨"Một bát cơm, một miếng thịt và chút dầu chiên: bữa ăn này cho bạn bao nhiêu năng lượng, và vì sao cơ thể phải cắt chúng thành mảnh rất nhỏ trước khi dùng?", "A bowl of rice, a piece of meat and a splash of frying oil: how much energy does this meal give, and why must the body cut it into very small pieces before using it?"⟩
  concepts := ["he-tieu-hoa", "dinh-duong"]
  core := [
    ⟨"Thức ăn phải được cắt thành phân tử đủ nhỏ để qua thành ruột: nhai nghiền cơ học, còn enzim cắt từng loại chất.", "Food must be cut into molecules small enough to cross the gut wall: chewing grinds it, and enzymes cut each type of nutrient."⟩,
    ⟨"Mỗi chặng có một enzim và một môi trường riêng: miệng ($\\mathrm{pH}$ khoảng $7$) bắt đầu cắt tinh bột, dạ dày ($\\mathrm{pH}$ khoảng $2$) cắt prôtêin, ruột non ($\\mathrm{pH}$ khoảng $6$ đến $7.4$) hoàn tất việc tiêu hóa.", "Each stage has its own enzyme and pH: the mouth ($\\mathrm{pH}$ about $7$) starts on starch, the stomach ($\\mathrm{pH}$ about $2$) breaks down protein, and the small intestine ($\\mathrm{pH}$ about $6$ to $7.4$) finishes the job."⟩,
    ⟨"Phần lớn chất dinh dưỡng được hấp thụ ở ruột non: đường và axit amin vào máu, còn mỡ đi vào hệ bạch huyết.", "Most nutrients are absorbed in the small intestine: sugars and amino acids enter the blood, while fats enter the lymph vessels."⟩,
    ⟨"Năng lượng bữa ăn bằng tổng khối lượng từng chất nhân với số kcal trên gram: gluxit $4.3$, prôtêin $4.1$, lipit $9.3$.", "A meal's energy is each nutrient's mass times its kcal per gram: carbohydrate $4.3$, protein $4.1$, fat $9.3$."⟩]
  sections := [
    { heading := ⟨"Đếm kcal của bữa ăn", "Counting the kcal in a meal"⟩, paras := [
      ⟨"Mô hình tính năng lượng $E$ của một bữa ăn từ khối lượng ba chất đa lượng:", "The model gives a meal's energy $E$ from the mass of its three main nutrients:"⟩,
      ⟨"$E = 4.3\\,C + 4.1\\,P + 9.3\\,m$", "$E = 4.3\\,C + 4.1\\,P + 9.3\\,m$"⟩,
      ⟨"Trong đó $E$ là năng lượng (kcal), $C$ là gluxit (g), $P$ là prôtêin (g) và $m$ là lipit (g). Mô hình giả định cơ thể hấp thụ hết các chất đó và bỏ qua chất xơ, nước và rượu. Nhãn thực phẩm làm tròn các hệ số thành $4$, $4$ và $9$.", "Here $E$ is energy (kcal), $C$ is carbohydrate (g), $P$ is protein (g) and $m$ is lipid (g). The model assumes the body absorbs all of them and ignores fibre, water and alcohol. Food labels round the factors to $4$, $4$ and $9$."⟩,
      ⟨"Ví dụ: $50\\,\\mathrm{g}$ gluxit, $20\\,\\mathrm{g}$ prôtêin và $10\\,\\mathrm{g}$ lipit cho $E = 4.3 \\times 50 + 4.1 \\times 20 + 9.3 \\times 10 = 215 + 82 + 93 = 390\\,\\mathrm{kcal}$. Cùng bữa ăn đó, cách tính theo nhãn cho $4 \\times 50 + 4 \\times 20 + 9 \\times 10 = 370\\,\\mathrm{kcal}$.", "Example: $50\\,\\mathrm{g}$ carbohydrate, $20\\,\\mathrm{g}$ protein and $10\\,\\mathrm{g}$ lipid give $E = 4.3 \\times 50 + 4.1 \\times 20 + 9.3 \\times 10 = 215 + 82 + 93 = 390\\,\\mathrm{kcal}$. The same meal counted with label factors gives $4 \\times 50 + 4 \\times 20 + 9 \\times 10 = 370\\,\\mathrm{kcal}$."⟩] },
    { heading := ⟨"Từ miệng đến ruột non", "From the mouth to the small intestine"⟩, paras := [
      ⟨"Ở miệng, nước bọt có $\\mathrm{pH}$ khoảng $7$ và amilaza bắt đầu cắt tinh bột thành đường. Ở dạ dày, dịch vị có $\\mathrm{pH}$ khoảng $2$, đủ để pepsin cắt prôtêin; mỡ hầu như chưa được tiêu hóa ở đây. Ruột non dài khoảng $3\\,\\mathrm{m}$, có $\\mathrm{pH}$ khoảng $6$ đến $7.4$, là nơi enzim của tụy hoàn tất việc tiêu hóa. Mật làm nhũ tương hóa mỡ để enzim tiếp cận được.", "In the mouth, saliva has $\\mathrm{pH}$ about $7$ and amylase starts cutting starch into sugar. In the stomach, gastric juice at $\\mathrm{pH}$ about $2$ lets pepsin cut protein; fat is barely digested here. The small intestine, about $3\\,\\mathrm{m}$ long at $\\mathrm{pH}$ about $6$ to $7.4$, is where pancreatic enzymes finish the job. Bile emulsifies fat so the enzymes can reach it."⟩,
      ⟨"Chất dinh dưỡng được hấp thụ chủ yếu ở ruột non: đường và axit amin đi vào máu, mỡ đi vào hệ bạch huyết. Ruột già chủ yếu hút lại nước.", "Nutrients are absorbed mainly in the small intestine: sugars and amino acids enter the blood, fats enter the lymph. The large intestine mainly reabsorbs water."⟩] },
    { heading := ⟨"Cơ thể dùng bao nhiêu năng lượng", "How much energy the body uses"⟩, paras := [
      ⟨"Năng lượng khi nghỉ, gọi là chuyển hóa cơ sở, được ước lượng bằng công thức Mi-phlin cho người trưởng thành. Với nam, $\\mathrm{BMR} = 10m + 6.25h - 5a + 5$; với nữ, $\\mathrm{BMR} = 10m + 6.25h - 5a - 161$, trong đó $m$ là cân nặng (kg), $h$ là chiều cao (cm), $a$ là tuổi (năm), và BMR tính bằng kcal mỗi ngày.", "Energy at rest, the basal metabolic rate, is estimated for adults with the Mifflin equation. For men, $\\mathrm{BMR} = 10m + 6.25h - 5a + 5$; for women, $\\mathrm{BMR} = 10m + 6.25h - 5a - 161$, where $m$ is weight (kg), $h$ height (cm), $a$ age (years), and BMR is in kcal per day."⟩,
      ⟨"Ví dụ: nam $70\\,\\mathrm{kg}$, cao $170\\,\\mathrm{cm}$, $30$ tuổi có $\\mathrm{BMR} = 700 + 1062.5 - 150 + 5 = 1617.5\\,\\text{kcal/ngày}$. Lượng ăn vào vượt xa mức tiêu hao sẽ dư năng lượng, và phần dư được tích lại, chủ yếu thành mỡ.", "Example: a $70\\,\\mathrm{kg}$ man, $170\\,\\mathrm{cm}$ tall and $30$ years old has $\\mathrm{BMR} = 700 + 1062.5 - 150 + 5 = 1617.5\\,\\mathrm{kcal/day}$. Eating well above what the body uses leaves a surplus, which is stored, mostly as fat."⟩] }]
  confusions := [
    ⟨"Mỡ giàu năng lượng nhất tính theo gram, nhưng cơ thể vẫn cần đủ cả ba nhóm chất; chỉ chọn một nhóm là không đủ.", "Fat gives the most energy per gram, but the body still needs all three nutrient groups; one group alone is not enough."⟩,
    ⟨"Dạ dày không hấp thụ đáng kể chất dinh dưỡng: hấp thụ chủ yếu xảy ra ở ruột non.", "The stomach absorbs little nutrition; most absorption happens in the small intestine."⟩,
    ⟨"“Calo” trên nhãn thực phẩm thật ra là kilôcalo: $1\\,\\mathrm{kcal} = 4184\\,\\mathrm{J}$.", "The “Calo” on food labels is really the kilocalorie: $1\\,\\mathrm{kcal} = 4184\\,\\mathrm{J}$."⟩]
  selfCheck := [
    { q := ⟨"Mười gram lipit cho bao nhiêu kcal?", "How many kcal do $10\\,\\mathrm{g}$ of lipid give?"⟩,
      a := ⟨"$9.3 \\times 10 = 93\\,\\mathrm{kcal}$.", "$9.3 \\times 10 = 93\\,\\mathrm{kcal}$."⟩ },
    { q := ⟨"Vì sao pepsin chưa cắt được prôtêin ngay ở miệng?", "Why can pepsin not cut protein yet in the mouth?"⟩,
      a := ⟨"Miệng có $\\mathrm{pH}$ khoảng $7$, còn pepsin cần môi trường $\\mathrm{pH}$ khoảng $2$ của dạ dày.", "The mouth is at $\\mathrm{pH}$ about $7$, while pepsin needs the $\\mathrm{pH}$ of about $2$ found in the stomach."⟩ },
    { q := ⟨"Một người nữ $60\\,\\mathrm{kg}$, cao $160\\,\\mathrm{cm}$, $30$ tuổi có chuyển hóa cơ sở bao nhiêu?", "What is the basal metabolic rate of a $60\\,\\mathrm{kg}$ woman, $160\\,\\mathrm{cm}$ tall and $30$ years old?"⟩,
      a := ⟨"$\\mathrm{BMR} = 600 + 1000 - 150 - 161 = 1289\\,\\text{kcal/ngày}$.", "$\\mathrm{BMR} = 600 + 1000 - 150 - 161 = 1289\\,\\mathrm{kcal/day}$."⟩ }]
  scene := {
    alt := ⟨"Cột 3D xếp ba tầng gluxit, prôtêin và lipit; chiều cao mỗi tầng là năng lượng, kèm đồ thị kcal theo lipit.", "A 3D column stacking carbohydrate, protein and lipid layers; each layer's height is energy, with a kcal graph against lipid."⟩
    altLong := ⟨"Cột 3D gồm ba khối xếp chồng: tầng xanh là $50\\,\\mathrm{g}$ gluxit, tầng trắng là $20\\,\\mathrm{g}$ prôtêin, tầng cam là lipit đang chọn; chiều cao mỗi tầng tỉ lệ với năng lượng của nó. Đồ thị đường thẳng cho E theo lipit từ 0 đến 50 g, với điểm đánh dấu tại giá trị đang chọn.", "The 3D column stacks three blocks: a cyan layer from $50\\,\\mathrm{g}$ of carbohydrate, a white layer from $20\\,\\mathrm{g}$ of protein and an amber layer from the chosen lipid, each layer's height proportional to its energy. A straight graph plots E against lipid from 0 to 50 g, with a marker at the current value."⟩
    caption := ⟨"Kéo lipit từ $0$ đến $50\\,\\mathrm{g}$: năng lượng tăng $9.3\\,\\mathrm{kcal}$ mỗi gram. Với $10\\,\\mathrm{g}$ lipit, $E = 390\\,\\mathrm{kcal}$, bằng $215 + 82 + 93$. Công thức là $E = 4.3\\,C + 4.1\\,P + 9.3\\,m$, với $C = 50\\,\\mathrm{g}$ và $P = 20\\,\\mathrm{g}$ cố định. Mô hình bỏ qua chất xơ và nước và giả định hấp thụ hết; hình không theo tỉ lệ.", "Drag lipid from $0$ to $50\\,\\mathrm{g}$: energy rises by $9.3\\,\\mathrm{kcal}$ per gram. At $10\\,\\mathrm{g}$ of lipid, $E = 390\\,\\mathrm{kcal}$, equal to $215 + 82 + 93$. The formula is $E = 4.3\\,C + 4.1\\,P + 9.3\\,m$, with $C = 50\\,\\mathrm{g}$ and $P = 20\\,\\mathrm{g}$ held fixed. The model ignores fibre and water and assumes full absorption; the drawing is not to scale."⟩
    labels := [⟨"first", ⟨"Lipit (g)", "Fat (g)"⟩⟩, ⟨"result", ⟨"E (kcal)", "E (kcal)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.TieuHoaVaDinhDuong
