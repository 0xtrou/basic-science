import Knowledge.Basic
namespace Knowledge.Data.PhongToDienTichTheTich
open Knowledge

private def toan (lop : Nat) : Source := { subject := .toan, lop }

def facts : List Fact := [
  { id := "ptl-dien-tich", concept := "phong-to",
    statement := ⟨"Phóng to mọi chiều dài $k$ lần thì diện tích gấp $k^2$ lần.", "Scaling every length by $k$ multiplies the area by $k^2$."⟩,
    sources := [toan 8] },
  { id := "ptl-the-tich", concept := "phong-to",
    statement := ⟨"Phóng to mọi chiều dài $k$ lần thì thể tích gấp $k^3$ lần.", "Scaling every length by $k$ multiplies the volume by $k^3$."⟩,
    sources := [toan 9] },
  { id := "ptl-pizza", concept := "phong-to",
    statement := ⟨"Bánh đường kính $30$ cm có diện tích gấp $2.25$ lần bánh $20$ cm.", "A pizza $30$ cm across has $2.25$ times the area of a $20$ cm pizza."⟩,
    quantity := some ⟨225, -2, ""⟩, sources := [toan 9] },
  { id := "ptl-hinh-tron", concept := "phong-to",
    statement := ⟨"Diện tích hình tròn là $\\pi r^2 = \\pi d^2/4$.", "The area of a circle is $\\pi r^2 = \\pi d^2/4$."⟩,
    sources := [toan 9] }
]

def lesson : Option Lesson := some {
  slug := "phong-to-dien-tich-the-tich"
  description := ⟨"Phóng to chiều dài k lần thì diện tích gấp k² và thể tích gấp k³, nên bánh 30 cm to hơn hai bánh 20 cm.", "Scaling lengths by k multiplies area by k² and volume by k³, so one 30 cm pizza is more than two 20 cm ones."⟩
  lead := ⟨"Một chiếc pizza $30$ cm và hai chiếc $20$ cm, chiếc nào có nhiều bánh hơn? Đường kính chỉ gấp $1.5$ lần, nhưng lượng bánh là diện tích, và diện tích tăng nhanh hơn thế.", "Is one $30$ cm pizza more food than two $20$ cm ones? The diameter is only $1.5$ times larger, but the amount of food is the area, and area grows faster than that."⟩
  concepts := ["phong-to"]
  core := [
    ⟨"Phóng to mọi chiều dài $k$ lần thì diện tích gấp $k^2$ lần và thể tích gấp $k^3$ lần. Chiều dài tăng một chút, diện tích và thể tích tăng nhiều hơn.", "Scaling every length by $k$ multiplies the area by $k^2$ and the volume by $k^3$. A small rise in length gives a bigger rise in area and volume."⟩,
    ⟨"Bánh đường kính $30$ cm có diện tích gấp $(30/20)^2 = 2.25$ lần bánh $20$ cm, nhiều hơn hai chiếc $20$ cm vốn chỉ gấp $2$ lần.", "A $30$ cm pizza has $(30/20)^2 = 2.25$ times the area of a $20$ cm one, more than two $20$ cm pizzas, which give only $2$ times."⟩,
    ⟨"Gấp đôi cạnh của khối lập phương làm diện tích bề mặt gấp $4$ lần nhưng thể tích gấp $8$ lần, nên tỉ lệ bề mặt trên thể tích giảm còn một nửa.", "Doubling the edge of a cube makes the surface area $4$ times larger but the volume $8$ times larger, so the ratio of surface to volume halves."⟩,
    ⟨"Diện tích hình tròn là $\\pi r^2 = \\pi d^2/4$, nên đường kính đi vào công thức dưới dạng bình phương.", "The area of a circle is $\\pi r^2 = \\pi d^2/4$, so the diameter enters the formula squared."⟩]
  sections := [
    { heading := ⟨"Đường kính, diện tích và bình phương", "Diameter, area and the square"⟩, paras := [
      ⟨"Diện tích hình tròn là $S = \\pi d^2/4$, với $d$ là đường kính (cm) và $S$ là diện tích (cm²). Vì $d$ được bình phương, gấp đôi đường kính làm diện tích gấp $4$ lần, không phải $2$ lần.",
       "The area of a circle is $S = \\pi d^2/4$, where $d$ is the diameter (cm) and $S$ is the area (cm²). Because $d$ is squared, doubling the diameter makes the area $4$ times larger, not $2$ times."⟩,
      ⟨"Để so với bánh $20$ cm cùng hình dạng, gọi $S_{20}$ là diện tích bánh $20$ cm. Tỉ số diện tích là:",
       "To compare with a $20$ cm pizza of the same shape, let $S_{20}$ be the area of the $20$ cm pizza. The area ratio is:"⟩,
      ⟨"$\\dfrac{S}{S_{20}} = \\left(\\dfrac{d}{20}\\right)^2$", "$\\dfrac{S}{S_{20}} = \\left(\\dfrac{d}{20}\\right)^2$"⟩,
      ⟨"Tỉ số không còn đơn vị vì chia hai diện tích. Mô hình giả định hai chiếc bánh tròn, cùng độ dày và cùng hình dạng.",
       "The ratio has no unit because it divides two areas. The model assumes two round pizzas of the same thickness and shape."⟩] },
    { heading := ⟨"Ví dụ bánh $30$ cm", "The $30$ cm example"⟩, paras := [
      ⟨"Với $d = 30$ cm, $S/S_{20} = (30/20)^2 = (1.5)^2 = 2.25$. Chiếc $30$ cm có diện tích gấp $2.25$ lần chiếc $20$ cm, nên nhiều hơn hai chiếc $20$ cm, vốn chỉ bằng $2$ lần. Đó là lý do chọn bánh theo diện tích, không theo số đo đường kính.",
       "With $d = 30$ cm, $S/S_{20} = (30/20)^2 = (1.5)^2 = 2.25$. The $30$ cm pizza has $2.25$ times the area of the $20$ cm one, so it holds more than two $20$ cm pizzas, which together give only $2$ times. That is why pizzas should be compared by area, not by diameter."⟩],
      table := some {
        caption := ⟨"Bánh theo đường kính so với bánh $20$ cm", "Pizzas by diameter compared with a $20$ cm pizza"⟩,
        header := [⟨"Đường kính (cm)", "Diameter (cm)"⟩, ⟨"Gấp mấy lần bánh 20 cm", "Times a 20 cm pizza"⟩],
        rows := [
          [⟨"$20$", "$20$"⟩, ⟨"$1$", "$1$"⟩],
          [⟨"$25$", "$25$"⟩, ⟨"$1.5625$", "$1.5625$"⟩],
          [⟨"$30$", "$30$"⟩, ⟨"$2.25$", "$2.25$"⟩],
          [⟨"$40$", "$40$"⟩, ⟨"$4$", "$4$"⟩]] } },
    { heading := ⟨"Khối lập phương và tỉ lệ bề mặt", "Cubes and the surface ratio"⟩, paras := [
      ⟨"Xét khối lập phương cạnh $a$ (cm). Diện tích bề mặt là $6a^2$ cm², còn thể tích là $a^3$ cm³. Khi cạnh thành $2a$, diện tích bề mặt thành $24a^2$, gấp $4$ lần, và thể tích thành $8a^3$, gấp $8$ lần.",
       "Take a cube of edge $a$ (cm). Its surface area is $6a^2$ cm² and its volume is $a^3$ cm³. When the edge becomes $2a$, the surface area becomes $24a^2$, $4$ times as large, and the volume becomes $8a^3$, $8$ times as large."⟩,
      ⟨"Tỉ lệ bề mặt trên thể tích đổi từ $6/a$ thành $3/a$, tức giảm một nửa. Vì vậy vật lớn nguội chậm hơn vật nhỏ cùng hình dạng, còn tế bào thường nhỏ để bề mặt đủ trao đổi chất với thể tích bên trong.",
       "The surface-to-volume ratio changes from $6/a$ to $3/a$, halving. So a large object cools more slowly than a small one of the same shape, while cells tend to stay small so their surface can still exchange materials with the volume inside."⟩] }
  ]
  confusions := [
    ⟨"Đường kính gấp đôi không làm bánh to gấp đôi: diện tích gấp $4$ lần. Bánh $40$ cm có diện tích gấp $4$ lần bánh $20$ cm.", "Doubling the diameter does not double the pizza: the area is $4$ times larger. A $40$ cm pizza has $4$ times the area of a $20$ cm one."⟩,
    ⟨"$1\\,\\mathrm{m^2}$ không bằng $100\\,\\mathrm{cm^2}$: nó bằng $10\\,000\\,\\mathrm{cm^2}$, vì $1\\,\\mathrm{m} = 100\\,\\mathrm{cm}$ và cần nhân hai cạnh.", "$1\\,\\mathrm{m^2}$ is not $100\\,\\mathrm{cm^2}$: it is $10\\,000\\,\\mathrm{cm^2}$, because $1\\,\\mathrm{m} = 100\\,\\mathrm{cm}$ and two sides must be multiplied."⟩,
    ⟨"Diện tích và thể tích không tăng cùng tốc độ: khi kích thước gấp $k$ lần, diện tích gấp $k^2$ lần còn thể tích gấp $k^3$ lần.", "Area and volume do not grow at the same rate: when every size is $k$ times larger, the area is $k^2$ times larger and the volume $k^3$ times larger."⟩]
  selfCheck := [
    { q := ⟨"Một chiếc pizza đường kính $25$ cm gấp bao nhiêu lần chiếc $20$ cm, tính theo diện tích?", "How many times the area of a $20$ cm pizza is the area of a $25$ cm pizza?"⟩,
      a := ⟨"$(25/20)^2 = 1.25^2 = 1.5625$ lần.", "$(25/20)^2 = 1.25^2 = 1.5625$ times."⟩ },
    { q := ⟨"Một khối lập phương được phóng to để mọi cạnh gấp $3$ lần. Thể tích gấp bao nhiêu lần?", "A cube is scaled up so that every edge is $3$ times longer. How many times larger is its volume?"⟩,
      a := ⟨"Thể tích gấp $k^3 = 3^3 = 27$ lần.", "The volume is $k^3 = 3^3 = 27$ times larger."⟩ },
    { q := ⟨"Có bao nhiêu $\\mathrm{cm^2}$ trong $2\\,\\mathrm{m^2}$?", "How many $\\mathrm{cm^2}$ are in $2\\,\\mathrm{m^2}$?"⟩,
      a := ⟨"$1\\,\\mathrm{m^2} = 10\\,000\\,\\mathrm{cm^2}$, nên $2\\,\\mathrm{m^2} = 20\\,000\\,\\mathrm{cm^2}$.", "$1\\,\\mathrm{m^2} = 10\\,000\\,\\mathrm{cm^2}$, so $2\\,\\mathrm{m^2} = 20\\,000\\,\\mathrm{cm^2}$."⟩ }]
  scene := {
    alt := ⟨"Hai đĩa tròn cùng tỉ lệ: đĩa trắng là bánh 20 cm, đĩa cam là bánh bạn chọn, kèm hàng chấm đếm diện tích.", "Two discs drawn to scale: the white one is a 20 cm pizza, the amber one your choice, with a row of dots counting area."⟩
    altLong := ⟨"Đĩa trắng là bánh 20 cm, đĩa cam là bánh bạn chọn, vẽ cùng tỉ lệ. Các chấm xanh đếm diện tích, mỗi chấm bằng 0.05 bánh 20 cm. Đồ thị tỉ số diện tích theo đường kính nằm bên cạnh.", "The white disc is a 20 cm pizza and the amber disc is the one you choose, drawn to the same scale. Cyan dots count area, each worth 0.05 of a 20 cm pizza. A graph of the area ratio against diameter sits beside them."⟩
    caption := ⟨"Kéo đường kính $d$ từ $10$ đến $40$ cm để xem bánh cam to gấp mấy lần bánh $20$ cm. Với $d = 30$ cm, tỉ số là $2.25$. Mô hình giả định hai bánh tròn cùng độ dày và cùng hình dạng, bỏ qua viền bánh.", "Drag the diameter $d$ from $10$ to $40$ cm to see how many times the $20$ cm pizza the amber one is. With $d = 30$ cm the ratio is $2.25$. The model assumes two round pizzas of the same thickness and shape, and ignores the crust rim."⟩
    labels := [⟨"first", ⟨"d (cm)", "d (cm)"⟩⟩, ⟨"result", ⟨"Gấp mấy lần bánh 20 cm", "Times a 20 cm pizza"⟩⟩]
    data := []
  }
}

end Knowledge.Data.PhongToDienTichTheTich
