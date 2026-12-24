import Knowledge.Basic
namespace Knowledge.Data.CayLonLenRaHoa
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "cl-auxin", concept := "sinh-truong-thuc-vat",
    statement := ⟨"Auxin dồn về phía tối của thân làm tế bào phía đó dài ra nhanh hơn, nên thân cong về phía sáng.", "Auxin gathers on the shaded side of a stem, so cells there elongate faster and the stem bends toward the light."⟩,
    sources := [sinh 11] },
  { id := "cl-tich-nhiet", concept := "sinh-truong-thuc-vat",
    statement := ⟨"Với tổng nhiệt hữu hiệu $1\\,000\\,\\mathrm{°C\\cdot d}$ và ngưỡng $10\\,\\mathrm{°C}$, ở $20\\,\\mathrm{°C}$ cây cần $100$ ngày (số minh họa).", "With an effective heat total of $1\\,000\\,\\mathrm{°C\\cdot d}$ above a base of $10\\,\\mathrm{°C}$, at $20\\,\\mathrm{°C}$ the plant needs $100$ days (an illustrative figure)."⟩,
    quantity := some ⟨100, 0, "d"⟩,
    sources := [ext "McMaster, G. S. and Wilhelm, W. W. (1997). Growing degree-days: one equation, two interpretations. Agricultural and Forest Meteorology 87, 291-300."] },
  { id := "cl-quang-chu-ki", concept := "sinh-truong-thuc-vat",
    statement := ⟨"Nhiều cây ra hoa theo độ dài đêm, gọi là quang chu kì.", "Many plants decide when to flower by the length of the night, a response called photoperiodism."⟩,
    sources := [sinh 11] },
  { id := "cl-etilen", concept := "sinh-truong-thuc-vat",
    statement := ⟨"Etilen là khí do thực vật tiết ra, thúc quả chín.", "Ethylene is a gas released by plants that makes fruit ripen."⟩,
    sources := [sinh 11] },
  { id := "cl-thu-phan", concept := "sinh-truong-thuc-vat",
    statement := ⟨"Sau thụ phấn và thụ tinh, noãn thành hạt và bầu nhụy thành quả.", "After pollination and fertilisation, the ovule becomes a seed and the ovary becomes the fruit."⟩,
    sources := [sinh 6] }
]

def lesson : Option Lesson := some {
  slug := "cay-lon-len-ra-hoa"
  description := ⟨"Vì sao cây cong về phía sáng, ra hoa theo độ dài đêm và chín sớm hơn khi trời ấm: auxin, quang chu kì và tích nhiệt.", "Why stems bend to light, flowers follow night length and crops ripen sooner in warmth: auxin, photoperiod and heat totals."⟩
  lead := ⟨"Vì sao cây trồng ở góc tối nghiêng hẳn về phía cửa sổ, và vì sao cùng một giống cây ở vùng ấm lại thu hoạch sớm hơn? Cây không có mắt hay bộ não, nhưng tế bào của nó vẫn cảm nhận được ánh sáng, nhiệt độ và độ dài đêm, rồi đáp lại, một phần nhờ các chất điều hòa sinh trưởng.", "Why does a plant in a dim corner lean toward the window, and why does the same variety ripen earlier in a warm region? A plant has no eyes or brain, yet its cells sense light, temperature and night length, and respond partly through growth regulators."⟩
  concepts := ["sinh-truong-thuc-vat"]
  core := [
    ⟨"Cây dài ra nhờ mô phân sinh ở đầu chồi và đầu rễ, còn tăng bề dày nhờ tầng sinh mạch, tạo nên các vòng gỗ hằng năm.", "Plants grow longer from meristems at shoot and root tips, and gain girth from the vascular cambium, which lays down the yearly growth rings."⟩,
    ⟨"Auxin dồn về phía tối của thân, làm tế bào phía đó dài ra nhanh hơn, nên thân cong về phía ánh sáng.", "Auxin gathers on the shaded side of a stem, so cells there elongate faster and the stem bends toward light."⟩,
    ⟨"Cây cần một tổng nhiệt nhất định trên một ngưỡng để chín. Ấm hơn thì đạt tổng đó sớm hơn, nên chín sớm hơn.", "A plant needs a fixed total of heat above a threshold to ripen. Warmer weather reaches that total sooner, so it ripens sooner."⟩,
    ⟨"Hoa thường cần thụ phấn; sau đó noãn thành hạt, bầu nhụy thành quả. Ở nhiều loại quả, etilen thúc quả chín, nên chuối để trong túi kín chín nhanh hơn.", "Flowers usually need pollination; afterwards the ovule becomes a seed and the ovary becomes the fruit. In many fruits ethylene drives ripening, so bananas in a closed bag ripen faster."⟩]
  sections := [
    { heading := ⟨"Mô hình tích nhiệt: công thức và ví dụ", "The thermal-time model: formula and example"⟩, paras := [
      ⟨"Cây cần một lượng nhiệt tích lũy để chín. Mô hình minh họa dùng nhiệt độ trung bình $T$ (°C) và ngưỡng $10\\,\\mathrm{°C}$, dưới ngưỡng này cây hầu như không lớn. Với một giống giả định cần tổng $1\\,000\\,\\mathrm{°C\\cdot d}$, số ngày $D$ tới khi chín là:",
       "A plant needs a heat total to ripen. The illustrative model uses the mean temperature $T$ (°C) and a base of $10\\,\\mathrm{°C}$, below which the plant barely grows. For a variety assumed to need $1\\,000\\,\\mathrm{°C\\cdot d}$, the number of days $D$ to ripeness is:"⟩,
      ⟨"$D = \\dfrac{1\\,000}{T - 10}$", "$D = \\dfrac{1\\,000}{T - 10}$"⟩,
      ⟨"Trong đó $D$ là số ngày, $T$ là nhiệt độ trung bình, $10$ là ngưỡng và $1\\,000$ là tổng nhiệt cần thiết tính bằng $\\mathrm{°C\\cdot d}$. Mô hình giả định nhiệt độ không đổi và nằm trong khoảng cây phát triển tốt. Trên mức tối ưu, nhiệt cao làm cây chậm lại và công thức không còn đúng.",
       "Here $D$ is days, $T$ is mean temperature, $10$ is the base and $1\\,000$ is the heat total in $\\mathrm{°C\\cdot d}$. The model assumes constant temperature inside the range where the plant grows well. Above the optimum, heat slows real plants and the formula no longer holds."⟩,
      ⟨"Ví dụ: ở $T = 20\\,\\mathrm{°C}$, $D = 1\\,000/(20 - 10) = 100$ ngày. Ở $T = 25\\,\\mathrm{°C}$ thì $D = 1\\,000/15 \\approx 67$ ngày.",
       "Example: at $T = 20\\,\\mathrm{°C}$, $D = 1\\,000/(20 - 10) = 100$ days. At $T = 25\\,\\mathrm{°C}$, $D = 1\\,000/15 \\approx 67$ days."⟩] },
    { heading := ⟨"Ánh sáng, độ dài đêm và hoa", "Light, night length and flowers"⟩, paras := [
      ⟨"Bốn yếu tố dưới đây điều khiển phần lớn thời điểm cây lớn, ra hoa và chín. Mỗi yếu tố tác động qua một cơ chế khác nhau.",
       "Four factors steer most of when a plant grows, flowers and ripens. Each acts through a different mechanism."⟩],
      table := some {
        caption := ⟨"Bốn yếu tố điều khiển sinh trưởng ở cây", "Four factors that steer plant growth"⟩,
        header := [⟨"Yếu tố", "Factor"⟩, ⟨"Tác động", "Effect"⟩, ⟨"Ví dụ", "Example"⟩],
        rows := [
          [⟨"Ánh sáng một phía", "One-sided light"⟩, ⟨"Auxin dồn về phía tối, thân cong về phía sáng", "Auxin moves to the shade, so the stem bends toward light"⟩, ⟨"Cây trong góc tối nghiêng về cửa sổ", "A plant in a dim corner leans toward the window"⟩],
          [⟨"Độ dài đêm", "Night length"⟩, ⟨"Quyết định thời điểm ra hoa ở nhiều loài", "Sets the flowering time in many species"⟩, ⟨"Người trồng cúc thắp đèn ban đêm để hoãn ra hoa", "Chrysanthemum growers use night lighting to delay flowering"⟩],
          [⟨"Tổng nhiệt", "Heat total"⟩, ⟨"Quyết định khi nào quả chín", "Sets when fruit ripens"⟩, ⟨"Cùng giống, vùng ấm thu hoạch sớm hơn", "The same variety is harvested earlier in a warm region"⟩],
          [⟨"Etilen", "Ethylene"⟩, ⟨"Khí thúc quả chín", "A gas that speeds ripening"⟩, ⟨"Chuối trong túi kín chín nhanh hơn", "Bananas in a closed bag ripen faster"⟩]] } },
    { heading := ⟨"Hoa, hạt và quả", "Flowers, seeds and fruit"⟩, paras := [
      ⟨"Sau khi hoa được thụ phấn và thụ tinh, noãn phát triển thành hạt, còn bầu nhụy lớn lên thành quả bọc quanh hạt. Ong và gió là hai tác nhân thường gặp mang phấn từ nhị sang nhụy.",
       "After a flower is pollinated and fertilised, the ovule develops into a seed while the ovary grows into the fruit around it. Bees and wind are common carriers of pollen from stamen to stigma."⟩,
      ⟨"Quả chín là quá trình sinh hóa, nên cả nhiệt độ tích lũy lẫn etilen đều tham gia. Đặt chuối vào túi kín giữ etilen lại quanh quả, nên quả chín nhanh hơn.",
       "Ripening is a biochemical process, so accumulated heat and ethylene both take part. Putting bananas in a closed bag keeps ethylene around the fruit, so they ripen faster."⟩] }
  ]
  confusions := [
    ⟨"Phía được chiếu sáng của thân không mọc nhanh hơn. Chính phía tối mọc nhanh hơn, nên thân cong về phía sáng.", "The lit side of a stem does not grow faster. It is the shaded side that elongates faster, so the stem bends toward the light."⟩,
    ⟨"Hạt và quả không phải là một. Noãn thành hạt, còn bầu nhụy thành quả, và quả bao quanh hạt.", "Seed and fruit are not the same. The ovule becomes the seed and the ovary becomes the fruit around it."⟩,
    ⟨"Quả chín không chỉ do nắng. Nhiệt độ tích lũy và etilen cũng quyết định khi nào quả chín.", "Ripening is not only about sunshine. Accumulated heat and ethylene also decide when fruit ripens."⟩]
  selfCheck := [
    { q := ⟨"Ở $T = 15\\,\\mathrm{°C}$, theo mô hình cây cần bao nhiêu ngày để chín?", "At $T = 15\\,\\mathrm{°C}$, how many days does the plant need to ripen in the model?"⟩,
      a := ⟨"$D = 1\\,000/(15 - 10) = 1\\,000/5 = 200$ ngày.", "$D = 1\\,000/(15 - 10) = 1\\,000/5 = 200$ days."⟩ },
    { q := ⟨"Cùng một giống, ở $25\\,\\mathrm{°C}$ thay vì $20\\,\\mathrm{°C}$, cây chín sớm hơn khoảng bao nhiêu ngày?", "For the same variety, at $25\\,\\mathrm{°C}$ instead of $20\\,\\mathrm{°C}$, how many days earlier does it ripen?"⟩,
      a := ⟨"Ở $25\\,\\mathrm{°C}$, $D \\approx 66.7$; ở $20\\,\\mathrm{°C}$, $D = 100$. Chênh lệch là $100 - 66.7 = 33.3$, tức khoảng $33$ ngày.", "At $25\\,\\mathrm{°C}$, $D \\approx 66.7$; at $20\\,\\mathrm{°C}$, $D = 100$. The difference is $100 - 66.7 = 33.3$, about $33$ days."⟩ },
    { q := ⟨"Vì sao đặt chuối vào túi giấy kín thì chín nhanh hơn?", "Why do bananas ripen faster when placed in a closed paper bag?"⟩,
      a := ⟨"Quả chuối tiết etilen, khí thúc quả chín. Túi kín giữ khí này quanh quả, nên quá trình chín nhanh hơn.", "Ripe bananas release ethylene, a gas that speeds ripening. A closed bag keeps this gas around the fruit, so ripening speeds up."⟩ }]
  scene := {
    alt := ⟨"Ba cây 3D sau 50 ngày: cây càng ấm càng cao và gần chín; quả cam hiện khi đã đủ tích nhiệt.", "Three 3D plants after 50 days: warmer means taller and closer to ripe; amber fruit appears once enough heat has built up."⟩
    altLong := ⟨"Ba cây xanh trong không gian 3D, cao thêm và có nhiều lá khi nhiệt độ cao hơn; khi đủ tích nhiệt, quả cam hiện ra. Đồ thị bên cạnh vẽ số ngày tới khi chín giảm khi nhiệt độ tăng.", "Three green plants in 3D grow taller and leafier as temperature rises; amber fruit appears once enough heat has built up. A graph beside them shows days to ripeness falling as temperature rises."⟩
    caption := ⟨"Kéo nhiệt độ $T$ từ $15$ đến $30\\,\\mathrm{°C}$ để thấy số ngày tới khi chín $D = 1\\,000/(T - 10)$ giảm nhanh khi ấm lên. Với $T = 20\\,\\mathrm{°C}$, $D = 100$ ngày. Cây trong hình là sau $50$ ngày; mô hình chỉ đúng trong khoảng nhiệt vừa phải.", "Drag the temperature $T$ from $15$ to $30\\,\\mathrm{°C}$ to see days to ripeness $D = 1\\,000/(T - 10)$ fall quickly as it warms. At $T = 20\\,\\mathrm{°C}$, $D = 100$ days. The plants show the state after $50$ days; the model holds only in a moderate range."⟩
    labels := [⟨"first", ⟨"T (°C)", "T (°C)"⟩⟩, ⟨"result", ⟨"Số ngày tới khi chín", "Days to maturity"⟩⟩]
    data := []
  }
}
end Knowledge.Data.CayLonLenRaHoa
