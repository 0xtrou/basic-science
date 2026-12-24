import Knowledge.Basic
namespace Knowledge.Data.ThanVaCanBangNuoc
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }

def facts : List Fact := [
  { id := "th-gfr", concept := "bai-tiet",
    statement := ⟨"Hai thận của người lớn lọc khoảng $125\\,\\mathrm{mL}$ mỗi phút.", "The two kidneys of an adult filter about $125\\,\\mathrm{mL}$ per minute."⟩,
    quantity := some ⟨125, 0, "mL/min"⟩, sources := [sinh 8] },
  { id := "th-180", concept := "bai-tiet",
    statement := ⟨"Mỗi ngày khoảng $180\\,\\mathrm{L}$ dịch lọc được tạo ra.", "About $180\\,\\mathrm{L}$ of filtrate is made each day."⟩,
    quantity := some ⟨180, 0, "L"⟩, sources := [sinh 8] },
  { id := "th-nuoc-tieu", concept := "bai-tiet",
    statement := ⟨"Chỉ khoảng $1.5\\,\\mathrm{L}$ trở thành nước tiểu, nghĩa là trên $99\\,\\%$ dịch lọc được tái hấp thu.", "Only about $1.5\\,\\mathrm{L}$ becomes urine, so over $99\\,\\%$ of the filtrate is reabsorbed."⟩,
    quantity := some ⟨15, -1, "L"⟩, sources := [sinh 8] },
  { id := "th-nephron", concept := "bai-tiet",
    statement := ⟨"Mỗi thận có khoảng $1\\,000\\,000$ nephron, là đơn vị lọc của thận.", "Each kidney has about $1\\,000\\,000$ nephrons, the filtering units of the kidney."⟩,
    quantity := some ⟨1, 6, ""⟩, sources := [sinh 8] },
  { id := "th-adh", concept := "bai-tiet",
    statement := ⟨"Hoocmôn ADH làm thận giữ lại nhiều nước hơn khi cơ thể thiếu nước.", "The hormone ADH makes the kidneys keep more water when the body is short of water."⟩,
    sources := [sinh 11] }
]

def lesson : Option Lesson := some {
  slug := "than-va-can-bang-nuoc"
  description := ⟨"Vì sao thận lọc khoảng 180 lít dịch mỗi ngày nhưng chỉ thải khoảng 1.5 lít, và điều gì giữ lượng nước ổn định.", "Why the kidneys filter about 180 litres a day yet pass only about 1.5 litres, and what keeps water steady."⟩
  lead := ⟨"Vì sao bạn chỉ đi tiểu vài lần một ngày, dù thận đã lọc khoảng $180$ lít dịch? Câu trả lời là phần lớn dịch lọc được lấy lại vào máu trước khi thành nước tiểu.", "Why do you pass urine only a few times a day when the kidneys have filtered about $180$ litres? Because most of the filtrate is taken back into the blood before it becomes urine."⟩
  concepts := ["bai-tiet"]
  core := [
    ⟨"Mỗi phút hai thận tạo ra khoảng $125\\,\\mathrm{mL}$ dịch lọc từ máu. Trong một ngày, con số đó thành khoảng $180\\,\\mathrm{L}$ dịch lọc: tương đương toàn bộ huyết tương của cơ thể được lọc khoảng $60$ lần.", "Each minute the two kidneys make about $125\\,\\mathrm{mL}$ of filtrate from the blood. Over a day that becomes about $180\\,\\mathrm{L}$ of filtrate: as if the body's whole plasma were filtered about $60$ times."⟩,
    ⟨"Phần lớn chất có ích, như glucose, được tái hấp thu gần hết trong ống thận. Nước và muối cũng được lấy lại theo nhu cầu của cơ thể.", "Most useful substances, such as glucose, are almost fully reabsorbed in the kidney tubules. Water and salts are also taken back as the body needs."⟩,
    ⟨"Lượng nước giữ lại được điều chỉnh: khi thiếu nước, ADH tăng, nước tiểu ít và sẫm màu hơn. Khát nước là tín hiệu để uống.", "The amount of water kept is adjusted: when water is short, ADH rises and urine becomes smaller and darker. Thirst is the signal to drink."⟩,
    ⟨"Khi chức năng thận giảm, GFR thấp đi và dịch lọc ít hơn. Lọc máu nhân tạo có thể thay một phần chức năng này.", "When kidney function falls, GFR drops and less filtrate is made. Artificial blood filtration (dialysis) can replace part of this function."⟩]
  sections := [
    { heading := ⟨"Lọc $180$ lít mỗi ngày", "Filtering $180$ litres a day"⟩, paras := [
      ⟨"Thận có khoảng $1\\,000\\,000$ nephron, mỗi nephron là một đơn vị lọc. Ở cầu thận, nước và các chất hòa tan nhỏ được lọc ra khỏi máu, còn tế bào máu và protein lớn ở lại trong máu.",
       "Each kidney has about $1\\,000\\,000$ nephrons, each a filtering unit. At the glomerulus, water and small dissolved substances are filtered out of the blood, while blood cells and large proteins stay behind."⟩,
      ⟨"Mô hình: giả sử GFR không đổi trong $24$ giờ. Khi đó lượng dịch lọc mỗi ngày là $V = \\mathrm{GFR} \\times 1\\,440 / 1\\,000$ lít, trong đó GFR tính bằng $\\mathrm{mL/min}$, $1\\,440$ là số phút trong một ngày và $1\\,000$ đổi mL thành L.",
       "Model: assume GFR stays constant for $24$ hours. Then the daily filtrate in litres is $V = \\mathrm{GFR} \\times 1\\,440 / 1\\,000$, where GFR is in $\\mathrm{mL/min}$, $1\\,440$ is the number of minutes in a day and $1\\,000$ converts mL to L."⟩,
      ⟨"$V = \\dfrac{\\mathrm{GFR} \\times 1\\,440}{1\\,000} = 1.44\\,\\mathrm{GFR}$", "$V = \\dfrac{\\mathrm{GFR} \\times 1\\,440}{1\\,000} = 1.44\\,\\mathrm{GFR}$"⟩,
      ⟨"Ví dụ: với GFR bằng $125\\,\\mathrm{mL/min}$, $V = 125 \\times 1\\,440 / 1\\,000 = 180\\,\\mathrm{L}$.",
       "Example: with GFR of $125\\,\\mathrm{mL/min}$, $V = 125 \\times 1\\,440 / 1\\,000 = 180\\,\\mathrm{L}$."⟩,
      ⟨"Mô hình giả định GFR không đổi cả ngày và hai thận hoạt động bình thường. Thực tế GFR thay đổi theo thời gian và theo tình trạng sức khỏe.",
       "The model assumes GFR is constant all day and both kidneys work normally. In reality GFR changes over time and with health."⟩] },
    { heading := ⟨"Lấy lại gần hết và giữ nước", "Taking almost all of it back"⟩, paras := [
      ⟨"Hầu hết dịch lọc quay về máu. Phép tính dưới đây cho thấy tỉ lệ được tái hấp thu:",
       "Most of the filtrate returns to the blood. The calculation below shows the reabsorbed share:"⟩,
      ⟨"$(180 - 1.5)/180 \\approx 0.9917$, tức khoảng $99.2\\,\\%$ dịch lọc được lấy lại.",
       "$(180 - 1.5)/180 \\approx 0.9917$, so about $99.2\\,\\%$ of the filtrate is taken back."⟩],
      table := some {
        caption := ⟨"Dịch lọc và nước tiểu mỗi ngày", "Filtrate and urine each day"⟩,
        header := [⟨"Đại lượng", "Quantity"⟩, ⟨"Giá trị", "Value"⟩, ⟨"Ý nghĩa", "Meaning"⟩],
        rows := [
          [⟨"Dịch lọc", "Filtrate"⟩, ⟨"$180\\,\\mathrm{L}$", "$180\\,\\mathrm{L}$"⟩, ⟨"Lọc từ máu qua cầu thận", "Filtered from the blood at the glomerulus"⟩],
          [⟨"Nước tiểu", "Urine"⟩, ⟨"khoảng $1.5\\,\\mathrm{L}$", "about $1.5\\,\\mathrm{L}$"⟩, ⟨"Phần cơ thể bỏ đi", "The part the body discards"⟩],
          [⟨"Tái hấp thu", "Reabsorbed"⟩, ⟨"trên $99\\,\\%$", "over $99\\,\\%$"⟩, ⟨"Lấy lại vào máu", "Returned to the blood"⟩]] } },
    { heading := ⟨"Tín hiệu khi thiếu nước và khi thận yếu", "Signals of water shortage and weak kidneys"⟩, paras := [
      ⟨"Khi thiếu nước, ADH giúp thận giữ nước, nên nước tiểu sẫm và ít đi. Khát là tín hiệu để uống. Màu nước tiểu là một dấu hiệu tiện lợi, nhưng không thay thế được xét nghiệm.",
       "When water is short, ADH makes the kidneys hold water, so urine is darker and smaller in volume. Thirst tells you to drink. Urine colour is a handy sign, but it does not replace a test."⟩,
      ⟨"Khi thận bị tổn thương, GFR giảm và dịch lọc ít đi. Người có vấn đề về thận cần bác sĩ theo dõi; lọc máu nhân tạo là một trong các phương pháp thay thế một phần chức năng.",
       "When the kidneys are damaged, GFR falls and less filtrate is made. People with kidney problems need a doctor to follow them; artificial blood filtration is one method that replaces part of the function."⟩] }
  ]
  confusions := [
    ⟨"Uống nhiều nước không làm thận thải độc nhanh hơn. Thận khỏe tự điều chỉnh lượng nước; uống quá nhiều trong thời gian ngắn còn có thể làm loãng natri trong máu.", "Drinking more water does not make the kidneys flush toxins faster. Healthy kidneys adjust water on their own, and drinking too much too fast can dilute sodium in the blood."⟩,
    ⟨"Nước tiểu không phải là máu bị bỏ đi. Nó là dịch lọc còn lại sau khi phần lớn chất có ích đã được lấy lại.", "Urine is not blood thrown away. It is the filtrate left after most useful substances have been taken back."⟩,
    ⟨"Thận vừa lọc vừa lấy lại. Nếu chỉ lọc mà không lấy lại, cơ thể sẽ mất một lượng lớn glucose và nước mỗi ngày.", "The kidneys both filter and reabsorb. Without reabsorption the body would lose large amounts of glucose and water every day."⟩]
  selfCheck := [
    { q := ⟨"GFR của một người là $100\\,\\mathrm{mL/min}$. Trong $24$ giờ, dịch lọc là bao nhiêu lít?", "A person's GFR is $100\\,\\mathrm{mL/min}$. How many litres of filtrate are made in $24$ hours?"⟩,
      a := ⟨"$V = 1.44 \\times 100 = 144\\,\\mathrm{L}$.", "$V = 1.44 \\times 100 = 144\\,\\mathrm{L}$."⟩ },
    { q := ⟨"Mỗi ngày có $180\\,\\mathrm{L}$ dịch lọc và $1.5\\,\\mathrm{L}$ thành nước tiểu. Bao nhiêu phần trăm dịch lọc được tái hấp thu?", "Each day $180\\,\\mathrm{L}$ of filtrate is made and $1.5\\,\\mathrm{L}$ becomes urine. What percentage of the filtrate is reabsorbed?"⟩,
      a := ⟨"$(180 - 1.5)/180 = 178.5/180 \\approx 0.9917$, tức khoảng $99.2\\,\\%$.", "$(180 - 1.5)/180 = 178.5/180 \\approx 0.9917$, about $99.2\\,\\%$."⟩ },
    { q := ⟨"Vì sao khi cơ thể thiếu nước, nước tiểu thường sẫm màu và ít hơn?", "Why is urine usually darker and smaller in volume when the body is short of water?"⟩,
      a := ⟨"Khi thiếu nước, ADH tăng và thận giữ lại nhiều nước hơn. Lượng nước tiểu giảm, các chất tan trong đó đậm đặc hơn, nên nước tiểu sẫm màu.", "When water is short, ADH rises and the kidneys keep more water. Less urine is made and the dissolved substances in it are more concentrated, so it looks darker."⟩ }]
  scene := {
    alt := ⟨"Khối xanh 3D là dịch được lấy lại vào máu, khối cam là nước tiểu khoảng 1.5 lít mỗi ngày.", "3D blue blocks are fluid taken back into the blood; the amber block is about 1.5 litres of urine a day."⟩
    altLong := ⟨"Các khối 3D, mỗi khối là một lít dịch lọc trong ngày, xếp thành khối và tăng số lượng khi GFR tăng. Khối cam là phần thành nước tiểu, khoảng 1.5 lít; các khối xanh được lấy lại vào máu. Đồ thị bên cạnh vẽ lượng dịch lọc theo GFR.", "3D blocks, each one litre of filtrate in a day, stack up and multiply as GFR rises. The amber block is what becomes urine, about 1.5 litres; the blue blocks return to the blood. A graph beside them plots filtrate against GFR."⟩
    caption := ⟨"Kéo GFR từ $0$ đến $150\\,\\mathrm{mL/min}$ để thấy lượng dịch lọc $V = 1.44\\,\\mathrm{GFR}$ tăng theo. Với $125\\,\\mathrm{mL/min}$, $V = 180\\,\\mathrm{L}$ mỗi ngày. Mỗi khối là một lít dịch lọc; hình chỉ minh họa và giả định GFR không đổi trong $24$ giờ.", "Drag GFR from $0$ to $150\\,\\mathrm{mL/min}$ to see the daily filtrate $V = 1.44\\,\\mathrm{GFR}$ rise. At $125\\,\\mathrm{mL/min}$, $V = 180\\,\\mathrm{L}$ a day. Each block is one litre of filtrate; the picture is illustrative and assumes GFR is constant for $24$ hours."⟩
    labels := [⟨"first", ⟨"GFR (mL/phút)", "GFR (mL/min)"⟩⟩, ⟨"result", ⟨"Dịch lọc (L/ngày)", "Filtrate (L/day)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ThanVaCanBangNuoc
