import Knowledge.Basic
namespace Knowledge.Data.XichMarkov
open Knowledge

def facts : List Fact := [
  { id := "mk-dinh-nghia", concept := "xich-markov",
    statement := ⟨"Xích Markov: xác suất của trạng thái kế tiếp chỉ phụ thuộc trạng thái hiện tại.", "Markov chain: the probability of the next state depends only on the current state."⟩,
    sources := [{ subject := .toan, lop := 0, ext := some "Norris, J. R. (1997). Markov Chains. Cambridge University Press." }] },
  { id := "mk-ma-tran", concept := "xich-markov",
    statement := ⟨"Phân phối sau một bước bằng phân phối hiện tại nhân ma trận chuyển, mỗi hàng của ma trận có tổng bằng $1$.", "The distribution after one step equals the current distribution times the transition matrix, and each row of the matrix sums to $1$."⟩,
    sources := [{ subject := .toan, lop := 0, ext := some "Norris, J. R. (1997). Markov Chains. Cambridge University Press." }] },
  { id := "mk-ba-ngay", concept := "xich-markov",
    statement := ⟨"Với xác suất $0.8$ và $0.4$, hôm nay nắng thì sau $3$ ngày xác suất nắng là $0.688$.", "With probabilities $0.8$ and $0.4$, if today is sunny then after $3$ days the chance of sun is $0.688$."⟩,
    quantity := some ⟨688, -3, ""⟩,
    sources := [{ subject := .toan, lop := 0, ext := some "Norris, J. R. (1997). Markov Chains. Cambridge University Press." }] },
  { id := "mk-can-bang", concept := "xich-markov",
    statement := ⟨"Phân phối dừng thỏa $p = 0.8p + 0.4(1 - p)$, cho $p = \\frac{2}{3}$ dù bắt đầu từ trạng thái nào.", "The stationary distribution satisfies $p = 0.8p + 0.4(1 - p)$, giving $p = \\frac{2}{3}$ whatever the starting state."⟩,
    sources := [{ subject := .toan, lop := 0, ext := some "Norris, J. R. (1997). Markov Chains. Cambridge University Press." }] }
]

def lesson : Option Lesson := some {
  slug := "xich-markov"
  description := ⟨"Trong mô hình chỉ cần biết thời tiết hôm nay để đoán ngày mai, và vì sao xác suất nắng tiến về 2/3 dù bắt đầu từ đâu.", "A model that needs only today to forecast tomorrow, and why the chance of sun settles near 2/3 whatever the start."⟩
  lead := ⟨"Một cách đơn giản để đoán thời tiết ngày mai là chỉ nhìn hôm nay, không nhớ cả tháng trước. Cách đơn giản này có đủ không? Xích Markov là mô hình giả định hôm nay đã đủ để đoán ngày mai, và cho biết điều gì xảy ra về lâu dài.", "A simple way to guess tomorrow's weather is to look only at today and ignore last month. Is that enough? A Markov chain assumes today holds all the useful information, and shows what happens in the long run."⟩
  concepts := ["xich-markov"]
  core := [
    ⟨"Xích Markov là dãy trạng thái mà xác suất của trạng thái kế tiếp chỉ phụ thuộc vào trạng thái hiện tại, không phụ thuộc các ngày trước đó.", "A Markov chain is a sequence of states in which the chance of the next state depends only on the current state, not on earlier days."⟩,
    ⟨"Mỗi bước, phân phối xác suất hiện tại được nhân với **ma trận chuyển**; mỗi hàng của ma trận có tổng bằng $1$.", "Each step multiplies the current distribution by the **transition matrix**; every row of that matrix sums to $1$."⟩,
    ⟨"Với xác suất nắng là $0.8$ sau một ngày nắng và $0.4$ sau một ngày mưa, nếu hôm nay nắng thì sau $3$ ngày xác suất nắng là $0.688$.", "With a sunny-after-sunny chance of $0.8$ and a sunny-after-rainy chance of $0.4$, a sunny today gives a sunny chance of $0.688$ after $3$ days."⟩,
    ⟨"Sau nhiều bước, xác suất nắng tiến về $\\frac{2}{3}$ dù bắt đầu từ nắng hay mưa, vì phần lệch đi theo $0.4^n$ giảm rất nhanh.", "After many steps the chance of sun approaches $\\frac{2}{3}$ whether you start sunny or rainy, because the gap shrinks like $0.4^n$."⟩,
    ⟨"Mức $\\frac{2}{3}$ là **phân phối dừng**: đó là tỉ lệ các ngày nắng về lâu dài, không phải dấu hiệu thời tiết đã ngừng thay đổi.", "The level $\\frac{2}{3}$ is the **stationary distribution**: the long-run share of sunny days, not a sign that the weather has stopped changing."⟩]
  sections := [
    { heading := ⟨"Ngày mai chỉ cần biết hôm nay", "Tomorrow only needs today"⟩, paras := [
      ⟨"Giả sử thời tiết chỉ có hai trạng thái, nắng và mưa. Quy tắc chuyển được ghi trong bảng: hôm nay nắng thì mai nắng với xác suất $0.8$ và mưa với $0.2$; hôm nay mưa thì mai nắng với $0.4$ và mưa với $0.6$. Mỗi hàng cộng lại bằng $1$, vì sau một ngày chắc chắn xảy ra đúng một trong hai trạng thái.",
       "Suppose the weather has only two states, sunny and rainy. The rules are in the table: a sunny today gives a sunny tomorrow with chance $0.8$ and a rainy one with $0.2$; a rainy today gives a sunny tomorrow with $0.4$ and a rainy one with $0.6$. Each row sums to $1$, because after one day exactly one of the two states must occur."⟩],
      table := some {
        caption := ⟨"Xác suất chuyển trong một ngày", "Transition probabilities for one day"⟩
        header := [⟨"Hôm nay → mai", "Today → tomorrow"⟩, ⟨"Mai nắng", "Sunny tomorrow"⟩, ⟨"Mai mưa", "Rainy tomorrow"⟩]
        rows := [
          [⟨"Hôm nay nắng", "Sunny today"⟩, ⟨"$0.8$", "$0.8$"⟩, ⟨"$0.2$", "$0.2$"⟩],
          [⟨"Hôm nay mưa", "Rainy today"⟩, ⟨"$0.4$", "$0.4$"⟩, ⟨"$0.6$", "$0.6$"⟩]] } },
    { heading := ⟨"Công thức sau nhiều bước", "The formula after many steps"⟩, paras := [
      ⟨"Gọi $P_n$ là xác suất nắng vào ngày thứ $n$, với $P_0 = 1$ nếu hôm nay nắng. Ngày kế tiếp nắng khi hôm nay nắng rồi giữ nắng, hoặc hôm nay mưa rồi chuyển sang nắng, nên:",
       "Let $P_n$ be the chance of sun on day $n$, with $P_0 = 1$ if today is sunny. Tomorrow is sunny if today is sunny and stays sunny, or today is rainy and turns sunny, so:"⟩,
      ⟨"$P_{n+1} = 0.8\\,P_n + 0.4\\,(1 - P_n)$", "$P_{n+1} = 0.8\\,P_n + 0.4\\,(1 - P_n)$"⟩,
      ⟨"Trong đó $P_n$ là xác suất nắng hôm nay, $1 - P_n$ là xác suất mưa hôm nay, và $0.8$, $0.4$ là xác suất chuyển. Mô hình giả định hai trạng thái và các xác suất chuyển cố định qua mọi ngày. Giải công thức này cho ra:",
       "Here $P_n$ is the chance of sun today, $1 - P_n$ the chance of rain today, and $0.8$ and $0.4$ the transition chances. The model assumes two states and fixed transition chances on every day. Solving this gives:"⟩,
      ⟨"$P_n = \\frac{2}{3} + \\frac{1}{3}\\,(0.4)^n$", "$P_n = \\frac{2}{3} + \\frac{1}{3}\\,(0.4)^n$"⟩,
      ⟨"Ví dụ: với $n = 3$, $P_3 = \\frac{2}{3} + \\frac{1}{3}(0.4)^3 = \\frac{2}{3} + \\frac{0.064}{3} = 0.688$. Tính lặp từng bước cho cùng kết quả: $1 \\to 0.8 \\to 0.72 \\to 0.688$.",
       "Example: with $n = 3$, $P_3 = \\frac{2}{3} + \\frac{1}{3}(0.4)^3 = \\frac{2}{3} + \\frac{0.064}{3} = 0.688$. Stepping one day at a time gives the same result: $1 \\to 0.8 \\to 0.72 \\to 0.688$."⟩] },
    { heading := ⟨"Cân bằng nghĩa là gì?", "What balance means"⟩, paras := [
      ⟨"Khi $P_{n+1} = P_n = p$, ta có $p = 0.8p + 0.4(1 - p)$, tức $p = \\frac{2}{3}$. Đây là mức mà tỉ lệ ngày nắng giữ ổn định về lâu dài. Bảng dưới cho thấy hai điểm xuất phát khác nhau cùng hội tụ về một mức:",
       "When $P_{n+1} = P_n = p$, we get $p = 0.8p + 0.4(1 - p)$, so $p = \\frac{2}{3}$. This is the level where the share of sunny days stays stable in the long run. The table shows two different starts converging to the same level:"⟩],
      table := some {
        caption := ⟨"Xác suất nắng khi bắt đầu từ nắng và từ mưa", "Chance of sun when starting sunny and when starting rainy"⟩
        header := [⟨"Ngày $n$", "Day $n$"⟩, ⟨"Bắt đầu nắng", "Start sunny"⟩, ⟨"Bắt đầu mưa", "Start rainy"⟩]
        rows := [
          [⟨"$0$", "$0$"⟩, ⟨"$1$", "$1$"⟩, ⟨"$0$", "$0$"⟩],
          [⟨"$1$", "$1$"⟩, ⟨"$0.8$", "$0.8$"⟩, ⟨"$0.4$", "$0.4$"⟩],
          [⟨"$2$", "$2$"⟩, ⟨"$0.72$", "$0.72$"⟩, ⟨"$0.56$", "$0.56$"⟩],
          [⟨"$3$", "$3$"⟩, ⟨"$0.688$", "$0.688$"⟩, ⟨"$0.624$", "$0.624$"⟩]] } },
    { heading := ⟨"Điểm xuất phát có còn quan trọng?", "Does the starting point still matter?"⟩, paras := [
      ⟨"Điểm xuất phát vẫn có ảnh hưởng, nhưng hiệu của hai đường luôn nhân với $0.4$ sau mỗi ngày, tức bằng $0.4^n$. Vì vậy sau vài ngày khoảng cách đã giảm mạnh, còn mức cân bằng thì không đổi.",
       "The starting point still matters, but the gap between the two paths is multiplied by $0.4$ each day, that is $0.4^n$. So after a few days the gap has shrunk sharply, while the balance level stays the same."⟩] },
    { heading := ⟨"Dùng xích Markov ở đâu", "Where Markov chains are used"⟩, paras := [
      ⟨"Xích Markov dùng để mô phỏng trò chơi cờ bàn có di chuyển ngẫu nhiên, mô hình hàng đợi, và xếp hạng trang web bằng cách giả lập một người lướt web đi theo các liên kết một cách ngẫu nhiên. Các bài toán này đều dựa trên cùng một ý: bước kế tiếp chỉ phụ thuộc vị trí hiện tại.",
       "Markov chains model board games with random moves, queues, and the ranking of web pages by imagining a random surfer who follows links at random. All of these rest on one idea: the next step depends only on the current position."⟩] }
  ]
  confusions := [
    ⟨"Mưa nhiều ngày rồi thì mai chắc chắn phải nắng: sai, từ một ngày mưa xác suất nắng ngày mai vẫn chỉ là $0.4$, nên còn $0.6$ khả năng mưa tiếp.", "After many rainy days, tomorrow must be sunny: no, from a rainy day the chance of sun tomorrow is still only $0.4$, so rain continues with $0.6$."⟩,
    ⟨"Cân bằng nghĩa là thời tiết ngừng thay đổi: sai, mỗi ngày vẫn có thể lật từ nắng sang mưa; cân bằng chỉ nói về tỉ lệ dài hạn.", "Balance means the weather stops changing: no, single days still flip between sun and rain; balance describes only the long-run share."⟩,
    ⟨"Điểm xuất phát quyết định mãi về sau: sai, ảnh hưởng của điểm xuất phát giảm theo $0.4^n$ và gần như biến mất khi $n$ lớn.", "The starting point decides the future forever: no, its effect shrinks like $0.4^n$ and nearly disappears as $n$ grows."⟩]
  selfCheck := [
    { q := ⟨"Hôm nay mưa. Xác suất nắng ngày kia, tức sau $2$ ngày, là bao nhiêu?", "It is rainy today. What is the chance of sun two days from now, that is after $2$ days?"⟩,
      a := ⟨"Từ mưa, ngày mai nắng với $0.4$ và mưa với $0.6$. Từ nắng ngày mai, ngày kia nắng với $0.8$; từ mưa ngày mai, ngày kia nắng với $0.4$. Vậy $0.4 \\times 0.8 + 0.6 \\times 0.4 = 0.32 + 0.24 = 0.56$.", "From rain today, tomorrow is sunny with $0.4$ and rainy with $0.6$. From sun tomorrow the day after is sunny with $0.8$; from rain tomorrow it is sunny with $0.4$. So $0.4 \\times 0.8 + 0.6 \\times 0.4 = 0.32 + 0.24 = 0.56$."⟩ },
    { q := ⟨"Vì sao mức cân bằng là $\\frac{2}{3}$?", "Why is the balance level $\\frac{2}{3}$?"⟩,
      a := ⟨"Đặt $p = 0.8p + 0.4(1 - p)$ ta được $p = 0.4 + 0.4p$, tức $0.6p = 0.4$ và $p = \\frac{2}{3}$.", "Setting $p = 0.8p + 0.4(1 - p)$ gives $p = 0.4 + 0.4p$, so $0.6p = 0.4$ and $p = \\frac{2}{3}$."⟩ },
    { q := ⟨"Hôm nay chưa rõ là nắng hay mưa, nên lấy $P_0 = 0.5$. Hỏi $P_1$ bằng bao nhiêu?", "Today is unclear between sun and rain, so take $P_0 = 0.5$. What is $P_1$?"⟩,
      a := ⟨"$P_1 = 0.8 \\times 0.5 + 0.4 \\times 0.5 = 0.4 + 0.2 = 0.6$.", "$P_1 = 0.8 \\times 0.5 + 0.4 \\times 0.5 = 0.4 + 0.2 = 0.6$."⟩ }]
  scene := {
    alt := ⟨"Các cột 3D là từng ngày: phần cam là xác suất nắng, phần xanh là mưa; vạch trắng đánh dấu mức cân bằng.", "Columns for each day: amber is the chance of sun, blue the chance of rain, and a white line marks the balance."⟩
    altLong := ⟨"Một hàng cột 3D, mỗi cột là một ngày; phần cam là xác suất nắng, phần xanh là xác suất mưa, cạnh đồ thị P(nắng) theo n từ 0 đến 15.", "A row of 3D columns, one per day, amber for the chance of sun and blue for rain, beside a graph of P(sunny) against n from 0 to 15."⟩
    caption := ⟨"Kéo $n$ từ $0$ đến $15$ để thấy xác suất nắng $P_n$ tiến về $\\frac{2}{3}$. Ở $n = 3$, $P_3 = 0.688$, theo công thức $P_n = \\frac{2}{3} + \\frac{1}{3}(0.4)^n$. Thời tiết chỉ là mô hình minh họa với hai trạng thái và xác suất cố định.", "Drag $n$ from $0$ to $15$ to watch the chance of sun $P_n$ approach $\\frac{2}{3}$. At $n = 3$, $P_3 = 0.688$, from $P_n = \\frac{2}{3} + \\frac{1}{3}(0.4)^n$. The weather is only an illustration, with two states and fixed chances."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"P(nắng)", "P(sunny)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.XichMarkov
