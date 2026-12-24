import Knowledge.Basic
namespace Knowledge.Data.EntropyVaThongTin
open Knowledge

private def shannonSrc : Source := { subject := .toan, lop := 0, ext := some "Shannon, C. E. (1948). A mathematical theory of communication. Bell System Technical Journal 27(3), 379-423." }

def facts : List Fact := [
  { id := "en-bat-ngo", concept := "entropy-thong-tin",
    statement := ⟨"Lượng thông tin của một kết quả có xác suất $p$ là $-\\log_2 p$ bit.", "The information of an outcome with probability $p$ is $-\\log_2 p$ bits."⟩,
    sources := [shannonSrc] },
  { id := "en-entropy", concept := "entropy-thong-tin",
    statement := ⟨"Entropy là lượng thông tin trung bình của một nguồn: $H = -\\sum p\\log_2 p$.", "Entropy is the average information of a source: $H = -\\sum p\\log_2 p$."⟩,
    sources := [shannonSrc] },
  { id := "en-dong-xu", concept := "entropy-thong-tin",
    statement := ⟨"Đồng xu cân có entropy $1$ bit, là lớn nhất trong mọi đồng xu.", "A fair coin has entropy $1$ bit, the largest of any coin."⟩,
    quantity := some ⟨1, 0, "bit"⟩,
    sources := [shannonSrc] },
  { id := "en-nen", concept := "entropy-thong-tin",
    statement := ⟨"Không cách nén không mất mát nào đưa được độ dài trung bình xuống dưới entropy của nguồn.", "No lossless compression can bring the average length below the entropy of the source."⟩,
    sources := [shannonSrc] }
]

def lesson : Option Lesson := some {
  slug := "entropy-va-thong-tin"
  description := ⟨"Entropy đo lượng thông tin trung bình của một nguồn: vì sao đồng xu cân cho 1 bit và vì sao không nén nào xuống dưới entropy.", "Entropy measures the average information of a source: why a fair coin gives 1 bit, and why no compression can go below the entropy."⟩
  lead := ⟨"Vì sao một tệp văn bản toàn chữ lặp lại nén được rất nhỏ, còn dữ liệu ngẫu nhiên thì khó nén? Câu trả lời đo được bằng entropy, và đơn vị của nó là bit.", "Why does a file full of repeated words shrink so much, while random data resists compression? The answer is measured by entropy, and its unit is the bit."⟩
  concepts := ["entropy-thong-tin"]
  core := [
    ⟨"Một kết quả có xác suất $p$ mang lượng thông tin $-\\log_2 p$ bit: càng hiếm càng nhiều thông tin.", "An outcome with probability $p$ carries $-\\log_2 p$ bits of information: the rarer it is, the more it tells you."⟩,
    ⟨"Entropy $H$ là trung bình các lượng thông tin đó: $H = -\\sum p\\log_2 p$, đo bằng bit cho mỗi kết quả.", "Entropy $H$ is their average: $H = -\\sum p\\log_2 p$, measured in bits per outcome."⟩,
    ⟨"Đồng xu cân có $H = 1$ bit, lớn nhất trong mọi đồng xu; đồng xu luôn ngửa có $H = 0$.", "A fair coin has $H = 1$ bit, the largest of any coin; a coin that always lands heads has $H = 0$."⟩,
    ⟨"Chọn một trong $8$ hộp đều nhau cần $3$ bit, tức đúng $3$ câu hỏi có hoặc không.", "Choosing one of $8$ equally likely boxes takes $3$ bits, that is exactly $3$ yes or no questions."⟩,
    ⟨"Không có cách nén không mất mát nào đưa độ dài trung bình xuống dưới entropy của nguồn.", "No lossless compression can bring the average length below the source's entropy."⟩]
  sections := [
    { heading := ⟨"Hiếm thì nhiều thông tin hơn", "The rarer, the more information"⟩, paras := [
      ⟨"Hỏi 'hôm nay có mưa không?' ở nơi gần như lúc nào cũng mưa thì câu trả lời ít bất ngờ, nên ít thông tin. Ở nơi hiếm mưa, câu trả lời 'có mưa' bất ngờ hơn và mang nhiều thông tin hơn. Ta đo mức bất ngờ bằng logarit:",
       "Asking 'is it raining today?' in a place that is almost always rainy gives an unsurprising answer, so little information. In a place where rain is rare, 'yes, it is raining' is more surprising and carries more information. We measure surprise with a logarithm:"⟩,
      ⟨"$I(p) = -\\log_2 p \\ \\mathrm{bit}$", "$I(p) = -\\log_2 p \\ \\mathrm{bit}$"⟩,
      ⟨"Trong đó $p$ là xác suất của kết quả, $\\log_2$ là logarit cơ số $2$ và đơn vị là bit. Mô hình giả định kết quả không phụ thuộc các lần trước. Ví dụ: một trong $8$ hộp đều nhau có $p = \\frac{1}{8}$, nên $I = -\\log_2 \\frac{1}{8} = 3 \\ \\mathrm{bit}$. Mỗi câu hỏi có hoặc không chia đôi các khả năng, nên cần đúng $3$ câu.",
       "Here $p$ is the probability of the outcome, $\\log_2$ is the base-$2$ logarithm, and the unit is the bit. The model assumes the outcome does not depend on earlier ones. For example, one of $8$ equally likely boxes has $p = \\frac{1}{8}$, so $I = -\\log_2 \\frac{1}{8} = 3 \\ \\mathrm{bit}$. Each yes or no question halves the possibilities, so exactly $3$ questions are needed."⟩] },
    { heading := ⟨"Entropy của đồng xu", "The entropy of a coin"⟩, paras := [
      ⟨"Đồng xu ngửa với xác suất $p$ và sấp với xác suất $1 - p$. Entropy trung bình của một lần tung là:",
       "A coin lands heads with probability $p$ and tails with probability $1 - p$. The average entropy of one toss is:"⟩,
      ⟨"$H(p) = -p\\log_2 p - (1 - p)\\log_2(1 - p)$", "$H(p) = -p\\log_2 p - (1 - p)\\log_2(1 - p)$"⟩,
      ⟨"Trong đó $H(p)$ tính bằng bit, và quy ước $0 \\log_2 0 = 0$ vì một kết quả không thể xảy ra thì không mang thông tin. Mô hình giả định mỗi lần tung độc lập và xác suất $p$ không đổi. Với $p = 0.9$: $H = -0.9\\log_2 0.9 - 0.1\\log_2 0.1 \\approx 0.137 + 0.332 = 0.469 \\ \\mathrm{bit}$.",
       "Here $H(p)$ is in bits, with the convention $0 \\log_2 0 = 0$, because an impossible outcome carries no information. The model assumes independent tosses and a fixed $p$. With $p = 0.9$: $H = -0.9\\log_2 0.9 - 0.1\\log_2 0.1 \\approx 0.137 + 0.332 = 0.469 \\ \\mathrm{bit}$."⟩],
      table := some {
        caption := ⟨"Entropy của đồng xu với vài giá trị $p$", "Coin entropy for some values of $p$"⟩
        header := [⟨"$p$", "$p$"⟩, ⟨"$H(p)$ (bit)", "$H(p)$ (bits)"⟩]
        rows := [
          [⟨"$0$", "$0$"⟩, ⟨"$0$", "$0$"⟩],
          [⟨"$0.25$", "$0.25$"⟩, ⟨"$0.811$", "$0.811$"⟩],
          [⟨"$0.5$", "$0.5$"⟩, ⟨"$1$", "$1$"⟩],
          [⟨"$0.75$", "$0.75$"⟩, ⟨"$0.811$", "$0.811$"⟩],
          [⟨"$0.9$", "$0.9$"⟩, ⟨"$0.469$", "$0.469$"⟩],
          [⟨"$1$", "$1$"⟩, ⟨"$0$", "$0$"⟩]] } },
    { heading := ⟨"Nén và mật khẩu", "Compression and passwords"⟩, paras := [
      ⟨"Một tệp lặp đi lặp lại cùng một đoạn có entropy thấp nên nén được nhiều. Dữ liệu ngẫu nhiên có entropy cao, gần như không còn quy luật để bỏ bớt. Entropy cũng giải thích mật khẩu: mật khẩu chọn ngẫu nhiên từ một tập lớn có entropy cao, còn mật khẩu theo thói quen có entropy thấp hơn nhiều dù độ dài bằng nhau.",
       "A file that repeats the same passage has low entropy and compresses well. Random data has high entropy and little regularity to remove. Entropy also explains passwords: a password chosen at random from a large set has high entropy, while a habitual one has much lower entropy even at the same length."⟩,
      ⟨"Entropy chỉ đo độ bất ngờ theo xác suất. Nó không biết ý nghĩa: một câu thơ hay và một chuỗi nhiễu có thể có cùng entropy khi xác suất các ký tự giống nhau.", "Entropy only measures surprise under probabilities. It does not know meaning: a fine line of poetry and a noise string can share the same entropy when their symbol probabilities match."⟩] }
  ]
  confusions := [
    ⟨"Tin càng dài càng nhiều thông tin: không đúng; một đoạn lặp đi lặp lại rất dài có entropy thấp và mang ít thông tin mới.", "Longer messages always carry more information: no; a very long repeated passage has low entropy and little new information."⟩,
    ⟨"Entropy cao nghĩa là tin quan trọng: không đúng; entropy đo độ bất ngờ, không đo tầm quan trọng hay ý nghĩa.", "High entropy means an important message: no; entropy measures surprise, not importance or meaning."⟩,
    ⟨"Nén mãi thì tệp nhỏ mãi: không đúng; không cách nén không mất mát nào đưa độ dài trung bình xuống dưới entropy.", "Compressing again and again keeps shrinking the file: no; no lossless method can go below the entropy on average."⟩]
  selfCheck := [
    { q := ⟨"Một kết quả có xác suất $\\frac{1}{4}$ mang bao nhiêu bit thông tin?", "How many bits does an outcome with probability $\\frac{1}{4}$ carry?"⟩,
      a := ⟨"$-\\log_2 \\frac{1}{4} = 2$ bit, vì $\\frac{1}{4} = \\left(\\frac{1}{2}\\right)^{2}$.", "$-\\log_2 \\frac{1}{4} = 2$ bits, since $\\frac{1}{4} = \\left(\\frac{1}{2}\\right)^{2}$."⟩ },
    { q := ⟨"Một đồng xu có xác suất ngửa là $0.75$. Entropy $H$ của nó bằng bao nhiêu?", "A coin lands heads with probability $0.75$. What is its entropy $H$?"⟩,
      a := ⟨"Vì $H(p) = H(1 - p)$, nên $H(0.75) = H(0.25) \\approx 0.811$ bit.", "Since $H(p) = H(1 - p)$, we get $H(0.75) = H(0.25) \\approx 0.811$ bits."⟩ },
    { q := ⟨"Cần bao nhiêu câu hỏi có hoặc không để chọn đúng một trong $16$ khả năng đều nhau?", "How many yes or no questions are needed to pick one of $16$ equally likely options?"⟩,
      a := ⟨"Mỗi câu hỏi chia đôi khả năng, nên $\\log_2 16 = 4$: cần đúng $4$ câu hỏi, tức $4$ bit.", "Each question halves the options, so $\\log_2 16 = 4$: exactly $4$ questions, that is $4$ bits."⟩ }]
  scene := {
    alt := ⟨"Chấm cam là ngửa, chấm xanh là sấp trong 100 lần tung; thanh hồng là entropy, vạch trắng đánh dấu 1 bit.", "Amber dots are heads and blue dots are tails over 100 tosses; a pink bar shows the entropy, with a white mark at 1 bit."⟩
    altLong := ⟨"Lưới 100 chấm cam và xanh theo tỉ lệ p, thanh hồng cao theo entropy H của mỗi lần tung, vạch trắng ở mức 1 bit, cạnh đồ thị H theo p từ 0 đến 1.", "A grid of 100 amber and blue dots in the ratio p, a pink bar rising with the entropy H per toss, a white mark at 1 bit, beside a graph of H against p from 0 to 1."⟩
    caption := ⟨"Kéo $p$ từ $0$ đến $1$ để thấy $H(p)$ cao nhất tại $p = 0.5$, bằng $1$ bit. Tại $p = 0.9$, $H \\approx 0.469$ bit. Công thức $H(p) = -p\\log_2 p - (1 - p)\\log_2(1 - p)$ coi mỗi lần tung độc lập; lưới chấm chỉ minh họa.", "Drag $p$ from $0$ to $1$ to see $H(p)$ peak at $p = 0.5$, with $1$ bit. At $p = 0.9$, $H \\approx 0.469$ bit. The formula $H(p) = -p\\log_2 p - (1 - p)\\log_2(1 - p)$ assumes independent tosses; the dot grid is only an illustration."⟩
    labels := [⟨"first", ⟨"p", "p"⟩⟩, ⟨"result", ⟨"H (bit)", "H (bits)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.EntropyVaThongTin
