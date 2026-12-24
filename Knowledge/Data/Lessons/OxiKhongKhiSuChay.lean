import Knowledge.Basic
namespace Knowledge.Data.OxiKhongKhiSuChay
open Knowledge

private def hoa (lop : Nat) : Source := { subject := .hoa, lop }

/-- Facts of lesson `oxi-khong-khi-su-chay`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "ox-oxi-khong-khi", concept := "oxi-va-oxit",
    statement := ⟨"Oxi chiếm khoảng $21\\%$ thể tích không khí.",
                  "Oxygen makes up about $21\\%$ of the volume of air."⟩,
    quantity := some ⟨21, 0, "%"⟩, sources := [hoa 8] },
  { id := "ox-nito-khong-khi", concept := "oxi-va-oxit",
    statement := ⟨"Nitơ chiếm khoảng $78\\%$ thể tích không khí; nó khá trơ nên không khí không cháy bừng lên.",
                  "Nitrogen makes up about $78\\%$ of the volume of air; it is fairly inert, so air does not burst into flame."⟩,
    quantity := some ⟨78, 0, "%"⟩, sources := [hoa 8] },
  { id := "ox-oxi-long", concept := "oxi-va-oxit",
    statement := ⟨"Oxi hóa lỏng ở khoảng $-183\\,^\\circ\\mathrm{C}$.",
                  "Oxygen liquefies at about $-183\\,^\\circ\\mathrm{C}$."⟩,
    quantity := some ⟨-183, 0, "°C"⟩, sources := [hoa 8] },
  { id := "ox-khoi-luong-mol-oxi", concept := "oxi-va-oxit",
    statement := ⟨"Khối lượng mol của khí oxi $\\mathrm{O_2}$ là $32\\,\\mathrm{g/mol}$.",
                  "The molar mass of oxygen gas $\\mathrm{O_2}$ is $32\\,\\mathrm{g/mol}$."⟩,
    quantity := some ⟨32, 0, "g/mol"⟩, sources := [hoa 8] },
  { id := "ox-the-tich-mol-phong", concept := "oxi-va-oxit",
    statement := ⟨"Ở $20\\,^\\circ\\mathrm{C}$ và $1\\,\\mathrm{atm}$, một mol khí chiếm khoảng $24\\,\\mathrm{L}$.",
                  "At $20\\,^\\circ\\mathrm{C}$ and $1\\,\\mathrm{atm}$, one mole of gas occupies about $24\\,\\mathrm{L}$."⟩,
    quantity := some ⟨24, 0, "L/mol"⟩, sources := [hoa 8] },
  { id := "ox-p-do", concept := "su-chay",
    statement := ⟨"Photpho đỏ cháy khi được đun nóng đến khoảng $250\\,^\\circ\\mathrm{C}$.",
                  "Red phosphorus catches fire when heated to about $250\\,^\\circ\\mathrm{C}$."⟩,
    quantity := some ⟨25, 1, "°C"⟩, sources := [hoa 8] },
  { id := "ox-ba-dieu-kien", concept := "su-chay",
    statement := ⟨"Sự cháy cần đủ ba điều kiện: có chất cháy, có oxi, và nhiệt độ đạt tới nhiệt độ cháy.",
                  "Burning needs three conditions: a fuel, oxygen, and a temperature that reaches the ignition point."⟩,
    sources := [hoa 8] },
  { id := "ox-dap-lua", concept := "su-chay",
    statement := ⟨"Muốn dập lửa, chỉ cần bỏ một trong ba điều kiện: cắt chất cháy, ngăn oxi, hoặc hạ nhiệt độ.",
                  "To put out a fire, you only need to remove one of the three conditions: cut off the fuel, block the oxygen, or cool it down."⟩,
    sources := [hoa 8] }]

def lesson : Option Lesson := some {
  slug := "oxi-khong-khi-su-chay"
  description := ⟨"Vì sao sự cháy cần oxi, cần bao nhiêu không khí để đốt metan và ba điều kiện để một đám cháy tiếp tục.", "Why burning needs oxygen, how much air it takes to burn methane, and the three conditions a fire needs to keep going."⟩
  lead := ⟨"Vì sao bếp gas cần thoáng gió, và vì sao phủ chăn lên đám cháy lại có tác dụng? Cả hai đều nằm ở oxi: một khí chỉ chiếm khoảng một phần năm không khí nhưng quyết định việc cháy hay tắt.", "Why does a gas stove need good airflow, and why does smothering a fire with a blanket work? Both answers come from oxygen, a gas that is only about a fifth of the air yet decides whether things burn or go out."⟩
  concepts := ["oxi-va-oxit", "su-chay"]
  core := [
    ⟨"Không khí chứa khoảng $21\\%$ oxi và $78\\%$ nitơ theo thể tích. Oxi là khí duy trì sự cháy và sự sống; nitơ khá trơ.", "Air is about $21\\%$ oxygen and $78\\%$ nitrogen by volume. Oxygen sustains burning and life; nitrogen is fairly inert."⟩,
    ⟨"Sự cháy là phản ứng của chất với oxi, tỏa nhiệt và thường phát sáng. Cháy cần **ba điều kiện**: có chất cháy, có oxi, và nhiệt độ đạt tới nhiệt độ cháy.", "Burning is a reaction of a substance with oxygen that releases heat and often light. It needs **three conditions**: a fuel, oxygen, and a temperature that reaches the ignition point."⟩,
    ⟨"Với khí, cùng nhiệt độ và áp suất thì tỉ lệ thể tích bằng tỉ lệ số mol. Metan cần $2$ lít oxi cho mỗi lít: $\\mathrm{CH_4} + 2\\mathrm{O_2} \\rightarrow \\mathrm{CO_2} + 2\\mathrm{H_2O}$.", "For gases at the same temperature and pressure, volume ratios equal mole ratios. Methane needs $2$ litres of oxygen per litre: $\\mathrm{CH_4} + 2\\mathrm{O_2} \\rightarrow \\mathrm{CO_2} + 2\\mathrm{H_2O}$."⟩,
    ⟨"Dập lửa là bỏ một trong ba điều kiện: cắt chất cháy, ngăn oxi, hoặc hạ nhiệt độ dưới nhiệt độ cháy.", "Putting out a fire means removing one of the three conditions: cut off the fuel, block the oxygen, or cool it below the ignition point."⟩]
  sections := [
    { heading := ⟨"Mô hình: thể tích không khí cần để đốt metan", "The model: air needed to burn methane"⟩, paras := [
      ⟨"Mô hình giả định: metan cháy hoàn toàn, hai khí đo ở cùng nhiệt độ và áp suất, và không khí chỉ có $21\\%$ oxi theo thể tích; nitơ không tham gia phản ứng. Khi đó:", "The model assumes methane burns completely, both gases are measured at the same temperature and pressure, and air is $21\\%$ oxygen by volume; the nitrogen takes no part. Then:"⟩,
      ⟨"$V(\\mathrm{kk}) = \\dfrac{2\\,V(\\mathrm{CH_4})}{0.21}$", "$V(\\mathrm{air}) = \\dfrac{2\\,V(\\mathrm{CH_4})}{0.21}$"⟩,
      ⟨"Trong đó $V(\\mathrm{CH_4})$ là thể tích metan đốt cháy (đơn vị $\\mathrm{L}$), $V(\\mathrm{kk})$ là thể tích không khí cần dùng ($\\mathrm{L}$), số $2$ là hệ số của $\\mathrm{O_2}$ trong phương trình và $0.21$ là tỉ lệ thể tích oxi trong không khí.", "Here $V(\\mathrm{CH_4})$ is the volume of methane burned ($\\mathrm{L}$), $V(\\mathrm{air})$ is the volume of air needed ($\\mathrm{L}$), the $2$ is the coefficient of $\\mathrm{O_2}$ in the equation, and $0.21$ is the volume fraction of oxygen in air."⟩,
      ⟨"Ví dụ: với $V(\\mathrm{CH_4}) = 2.1\\,\\mathrm{L}$, oxi cần là $2 \\times 2.1 = 4.2\\,\\mathrm{L}$, và không khí cần là $4.2 / 0.21 = 20\\,\\mathrm{L}$.", "Worked example: with $V(\\mathrm{CH_4}) = 2.1\\,\\mathrm{L}$, the oxygen needed is $2 \\times 2.1 = 4.2\\,\\mathrm{L}$, and the air needed is $4.2 / 0.21 = 20\\,\\mathrm{L}$."⟩] },
    { heading := ⟨"Oxi kết hợp với các chất để tạo oxit", "Oxygen combines with other substances to form oxides"⟩, paras := [
      ⟨"Oxi kết hợp với hầu hết nguyên tố, tạo oxit: $2\\mathrm{Mg} + \\mathrm{O_2} \\rightarrow 2\\mathrm{MgO}$; $4\\mathrm{P} + 5\\mathrm{O_2} \\rightarrow 2\\mathrm{P_2O_5}$; $\\mathrm{C} + \\mathrm{O_2} \\rightarrow \\mathrm{CO_2}$. Mỗi mol oxi nặng $32\\,\\mathrm{g}$, nên $\\mathrm{O_2}$ không phải khí nhẹ.", "Oxygen combines with most elements to form oxides: $2\\mathrm{Mg} + \\mathrm{O_2} \\rightarrow 2\\mathrm{MgO}$; $4\\mathrm{P} + 5\\mathrm{O_2} \\rightarrow 2\\mathrm{P_2O_5}$; $\\mathrm{C} + \\mathrm{O_2} \\rightarrow \\mathrm{CO_2}$. Each mole of oxygen weighs $32\\,\\mathrm{g}$, so $\\mathrm{O_2}$ is not a light gas."⟩,
      ⟨"Oxi hóa lỏng ở khoảng $-183\\,^\\circ\\mathrm{C}$, còn ở $20\\,^\\circ\\mathrm{C}$ thì một mol khí chiếm khoảng $24\\,\\mathrm{L}$. Phản ứng với oxi như vậy còn được gọi là sự oxi hóa; xem thêm [Phản ứng hóa học và bảo toàn khối lượng](lesson:phan-ung-hoa-hoc).", "Oxygen liquefies at about $-183\\,^\\circ\\mathrm{C}$, and at $20\\,^\\circ\\mathrm{C}$ one mole of gas occupies about $24\\,\\mathrm{L}$. See also [Chemical reactions and conservation of mass](lesson:phan-ung-hoa-hoc)."⟩] },
    { heading := ⟨"Ba điều kiện của sự cháy và cách dập lửa", "The three conditions of burning, and how fires go out"⟩, paras := [
      ⟨"Photpho đỏ cháy khi được đun nóng đến khoảng $250\\,^\\circ\\mathrm{C}$, nhưng ở nhiệt độ phòng nó vẫn nằm yên: thiếu nhiệt độ cháy thì không cháy, dù có oxi. Ngược lại, khi nhiệt độ đã đủ mà thiếu oxi, lửa cũng tắt.", "Red phosphorus catches fire when heated to about $250\\,^\\circ\\mathrm{C}$, yet it sits quietly at room temperature: below the ignition point it does not burn even with oxygen present. Conversely, when the temperature is high enough but oxygen is short, the flame goes out."⟩,
      ⟨"Dầu mỡ bốc cháy trong chảo được dập bằng nắp vung vì nắp cắt oxi tiếp xúc với dầu. Tuyệt đối không dội nước: nước chìm xuống dầu nóng, sôi bùng lên và hất dầu đang cháy ra xung quanh. Chữa cháy gas bằng cách khóa van là cắt chất cháy.", "Oil that catches fire in a pan is smothered with a lid because the lid cuts off the oxygen reaching the oil. Never pour water on it: water sinks into the hot oil, boils violently and throws burning oil around. Closing the gas valve cuts off the fuel."⟩,
      ⟨"Oxi hóa chậm như gỉ sắt hay quá trình hô hấp cũng là phản ứng với oxi, nhưng không phát sáng và không bùng lên; đó là khác biệt chính so với sự cháy.", "Slow oxidation, such as rusting or respiration, is also a reaction with oxygen, but it gives no bright flame and does not flare up; that is the main difference from burning."⟩] }]
  confusions := [
    ⟨"Oxi không tự cháy; nó giúp chất khác cháy. Oxi là chất duy trì sự cháy, không phải nhiên liệu.", "Oxygen does not burn by itself; it helps other things burn. It sustains combustion and is not a fuel."⟩,
    ⟨"Không khí không chỉ có oxi. Phần lớn là nitơ, nên đốt trong oxi nguyên chất thường mạnh hơn đốt trong không khí.", "Air is not just oxygen; most of it is nitrogen, so burning in pure oxygen is usually more vigorous than in air."⟩,
    ⟨"Nến tắt khi úp bình kín không phải vì oxi bị dùng hết hoàn toàn: nến tắt khi nồng độ oxi xuống dưới mức cần để duy trì ngọn lửa.", "A candle goes out under a sealed jar not because every bit of oxygen is used up, but because the oxygen level drops below what the flame needs."⟩]
  selfCheck := [
    { q := ⟨"Ba điều kiện để sự cháy xảy ra là gì?", "What are the three conditions for burning?"⟩, a := ⟨"Có chất cháy, có oxi, và nhiệt độ đạt tới nhiệt độ cháy.", "A fuel, oxygen, and a temperature that reaches the ignition point."⟩ },
    { q := ⟨"Đốt $5\\,\\mathrm{L}$ metan ở cùng điều kiện thì cần bao nhiêu lít không khí?", "At the same conditions, how many litres of air are needed to burn $5\\,\\mathrm{L}$ of methane?"⟩, a := ⟨"Oxi cần là $2 \\times 5 = 10\\,\\mathrm{L}$; không khí cần là $10 / 0.21 \\approx 47.6\\,\\mathrm{L}$.", "Oxygen needed is $2 \\times 5 = 10\\,\\mathrm{L}$; air needed is $10 / 0.21 \\approx 47.6\\,\\mathrm{L}$."⟩ },
    { q := ⟨"Vì sao dập lửa dầu mỡ bằng nắp vung thường có hiệu quả?", "Why does covering a grease fire with a lid usually work?"⟩, a := ⟨"Nắp vung ngăn oxi tiếp xúc với dầu đang cháy, tức là bỏ đi một trong ba điều kiện, nên lửa tắt.", "The lid keeps oxygen away from the burning oil, which removes one of the three conditions, so the flame goes out."⟩ }]
  scene := {
    alt := ⟨"Khối metan và khối không khí cần để đốt hết: kéo thể tích metan để xem thể tích không khí tăng theo.", "A block of methane beside the air needed to burn it: drag the methane volume to see the air volume grow with it."⟩
    altLong := ⟨"Mô hình 3D là một khối cam tượng trưng metan và một khung lưới xanh tượng trưng không khí cần để đốt hết, cạnh tính theo căn bậc ba thể tích. Trong 100 hạt không khí có 21 hạt oxi màu hồng, kèm đồ thị thể tích không khí theo thể tích metan từ 0.1 đến 10 L.", "The 3D model shows an amber cube for methane and an outlined grid cube for the air needed to burn it, with edges following the cube root of volume. Of 100 air particles, 21 are oxygen, shown pink, with a graph of air volume against methane volume from 0.1 to 10 L."⟩
    caption := ⟨"Kéo $V(\\mathrm{CH_4})$ từ $0.1$ đến $10\\,\\mathrm{L}$. Công thức $V(\\mathrm{kk}) = 2V(\\mathrm{CH_4}) / 0.21$; với $2.1\\,\\mathrm{L}$ metan thì cần $20\\,\\mathrm{L}$ không khí. Các hạt và khối là sơ đồ, không theo tỉ lệ thật.", "Drag $V(\\mathrm{CH_4})$ from $0.1$ to $10\\,\\mathrm{L}$. The formula is $V(\\mathrm{air}) = 2V(\\mathrm{CH_4}) / 0.21$; $2.1\\,\\mathrm{L}$ of methane needs $20\\,\\mathrm{L}$ of air. The particles and cubes are schematic, not to scale."⟩
    labels := [⟨"first", ⟨"V(CH₄) (L)", "V(CH₄) (L)"⟩⟩, ⟨"result", ⟨"V(kk) (L)", "V(air) (L)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.OxiKhongKhiSuChay
