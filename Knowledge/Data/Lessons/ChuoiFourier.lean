import Knowledge.Basic
namespace Knowledge.Data.ChuoiFourier
open Knowledge

def facts : List Fact := [
  { id := "cf-khai-trien", concept := "chuoi-fourier",
    statement := ⟨"Hàm tuần hoàn đủ đều đặn viết được thành tổng các sóng sin và cos có tần số là bội nguyên của tần số gốc.", "A regular periodic function can be written as a sum of sine and cosine waves whose frequencies are whole-number multiples of the base frequency."⟩,
    sources := [{ subject := .toan, lop := 0, ext := some "Tolstov, G. P. (1962). Fourier Series. Prentice-Hall." }] },
  { id := "cf-song-vuong", concept := "chuoi-fourier",
    statement := ⟨"Sóng vuông biên độ $1$ có chuỗi $\\frac{4}{\\pi}(\\sin x + \\frac{\\sin 3x}{3} + \\frac{\\sin 5x}{5} + \\cdots)$.", "A square wave of height $1$ has the series $\\frac{4}{\\pi}(\\sin x + \\frac{\\sin 3x}{3} + \\frac{\\sin 5x}{5} + \\cdots)$."⟩,
    sources := [{ subject := .toan, lop := 0, ext := some "Tolstov, G. P. (1962). Fourier Series. Prentice-Hall." }] },
  { id := "cf-n5", concept := "chuoi-fourier",
    statement := ⟨"Tại $x = \\frac{\\pi}{2}$, tổng $5$ sóng sin lẻ đầu tiên là khoảng $1.0631$, còn giới hạn là $1$.", "At $x = \\frac{\\pi}{2}$, the sum of the first $5$ odd sine waves is about $1.0631$, while the limit is $1$."⟩,
    quantity := some ⟨10631, -4, ""⟩,
    sources := [{ subject := .toan, lop := 0, ext := some "Tolstov, G. P. (1962). Fourier Series. Prentice-Hall." }] },
  { id := "cf-gibbs", concept := "chuoi-fourier",
    statement := ⟨"Sát chỗ nhảy, tổng riêng luôn vọt quá khoảng $9\\%$ độ lớn bước nhảy dù cộng bao nhiêu số hạng (hiện tượng Gibbs).", "Just beside a jump, partial sums always overshoot by about $9\\%$ of the jump's size, however many terms are added (the Gibbs phenomenon)."⟩,
    quantity := some ⟨9, 0, "%"⟩,
    sources := [{ subject := .toan, lop := 0, ext := some "Hewitt, E. and Hewitt, R. E. (1979). The Gibbs-Wilbraham phenomenon: An episode in Fourier analysis. Archive for History of Exact Sciences 21, 129-160." }] }
]

def lesson : Option Lesson := some {
  slug := "chuoi-fourier"
  description := ⟨"Vì sao cộng các sóng sin có tần số lẻ lại ra được sóng vuông có góc, và vì sao tổng luôn vọt lên ở chỗ nhảy.", "Why adding odd-frequency sine waves builds a square wave with sharp corners, and why the sum always overshoots at the jump."⟩
  lead := ⟨"Vì sao cùng một nốt La mà đàn piano và kèn nghe khác nhau, dù cả hai đều rung đều đặn? Mọi sóng lặp lại đủ đều đặn đều tách được thành các sóng sin đơn giản, và cách trộn của chúng quyết định âm sắc.", "Why does the same note A sound different on a piano and on a trumpet, though both vibrate evenly? Every regular repeating wave splits into simple sine waves, and the mix of those waves sets the timbre."⟩
  concepts := ["chuoi-fourier"]
  core := [
    ⟨"Hàm tuần hoàn đủ đều đặn viết được thành tổng các sóng sin và cos có tần số là bội nguyên của tần số gốc; đó là **chuỗi Fourier**.", "A regular periodic function can be written as a sum of sine and cosine waves whose frequencies are whole-number multiples of the base frequency; this is the **Fourier series**."⟩,
    ⟨"Sóng vuông biên độ $1$ chỉ gồm các sóng sin có tần số lẻ: $\\frac{4}{\\pi}(\\sin x + \\frac{\\sin 3x}{3} + \\frac{\\sin 5x}{5} + \\cdots)$. Thêm số hạng thì đường tổng càng giống góc vuông.", "A square wave of height $1$ holds only sine waves with odd frequencies: $\\frac{4}{\\pi}(\\sin x + \\frac{\\sin 3x}{3} + \\frac{\\sin 5x}{5} + \\cdots)$. Adding terms makes the sum look more like a square corner."⟩,
    ⟨"Với $n = 5$, tổng của $5$ số hạng đầu tại $x = \\frac{\\pi}{2}$ là khoảng $1.0631$, còn sóng vuông có giá trị $1$ ở đó. Tổng dao động quanh $1$ rồi dần tiến về $1$.", "With $n = 5$, the sum of the first $5$ terms at $x = \\frac{\\pi}{2}$ is about $1.0631$, while the square wave equals $1$ there. The sum swings around $1$ and closes in on it."⟩,
    ⟨"Gần chỗ nhảy, tổng riêng luôn vọt quá khoảng $9\\%$ độ lớn bước nhảy dù cộng bao nhiêu số hạng. Đó là hiện tượng Gibbs, không phải lỗi tính toán.", "Near a jump, partial sums always overshoot by about $9\\%$ of the jump's size, however many terms you add. This is the Gibbs phenomenon, not an arithmetic error."⟩]
  sections := [
    { heading := ⟨"Công thức và ví dụ với $n = 5$", "The formula and the example with $n = 5$"⟩, paras := [
      ⟨"Sóng vuông ở đây có biên độ $1$ và chu kỳ $2\\pi$, bằng $1$ khi $0 < x < \\pi$ và bằng $-1$ khi $\\pi < x < 2\\pi$. Tổng riêng thứ $n$ cộng $n$ sóng sin lẻ đầu tiên:",
       "The square wave here has height $1$ and period $2\\pi$, equal to $1$ when $0 < x < \\pi$ and to $-1$ when $\\pi < x < 2\\pi$. The $n$th partial sum adds the first $n$ odd sine waves:"⟩,
      ⟨"$S_n(x) = \\frac{4}{\\pi}\\sum_{k=1}^{n}\\frac{\\sin\\left((2k-1)x\\right)}{2k-1}$", "$S_n(x) = \\frac{4}{\\pi}\\sum_{k=1}^{n}\\frac{\\sin\\left((2k-1)x\\right)}{2k-1}$"⟩,
      ⟨"Trong đó $x$ là góc tính bằng radian, $n$ là số sóng được cộng, $k$ là chỉ số chạy từ $1$ đến $n$, và $S_n(x)$ là tổng riêng thứ $n$. Mô hình giả định sóng có biên độ $1$, chu kỳ $2\\pi$, và chỉ xét điểm $x = \\frac{\\pi}{2}$ nằm giữa đỉnh phẳng.",
       "Here $x$ is an angle in radians, $n$ is the number of waves added, $k$ runs from $1$ to $n$, and $S_n(x)$ is the $n$th partial sum. The model assumes height $1$ and period $2\\pi$, and reads the value at $x = \\frac{\\pi}{2}$, the middle of the flat top."⟩,
      ⟨"Ví dụ: tại $x = \\frac{\\pi}{2}$, $\\sin\\left((2k-1)\\frac{\\pi}{2}\\right)$ lần lượt bằng $1, -1, 1, -1, 1$, nên $S_5 = \\frac{4}{\\pi}\\left(1 - \\frac{1}{3} + \\frac{1}{5} - \\frac{1}{7} + \\frac{1}{9}\\right) \\approx 1.27324 \\times 0.83492 \\approx 1.0631$.",
       "Example: at $x = \\frac{\\pi}{2}$, $\\sin\\left((2k-1)\\frac{\\pi}{2}\\right)$ equals $1, -1, 1, -1, 1$ in turn, so $S_5 = \\frac{4}{\\pi}\\left(1 - \\frac{1}{3} + \\frac{1}{5} - \\frac{1}{7} + \\frac{1}{9}\\right) \\approx 1.27324 \\times 0.83492 \\approx 1.0631$."⟩] },
    { heading := ⟨"Vì sao có thể tìm đúng từng hệ số?", "Why each coefficient can be found exactly"⟩, paras := [
      ⟨"Hai sóng sin có tần số nguyên khác nhau trực giao với nhau: tích phân của tích hai sóng đó trên một chu kỳ bằng $0$. Nhờ vậy, nhân hai vế với một sóng sin rồi lấy tích phân, mọi số hạng khác đều triệt tiêu và chỉ còn đúng một hệ số. Cách này giống như tách một hỗn hợp màu bằng từng bộ lọc riêng.",
       "Two sine waves with different whole-number frequencies are orthogonal: the integral of their product over one period is $0$. So multiplying both sides by one sine and integrating cancels every other term and leaves exactly one coefficient. It is like separating a colour mix with one filter per colour."⟩,
      ⟨"Âm sắc của nhạc cụ chính là cách trộn các sóng này. Đàn và kèn cùng nốt nhưng khác tỉ lệ các sóng sin, nên tai nghe ra hai âm khác nhau.",
       "The timbre of an instrument is exactly this mix. A piano and a trumpet play the same note with different proportions of sine waves, so the ear hears two different sounds."⟩] },
    { heading := ⟨"Thêm số hạng thì giá trị tiến về đâu?", "Where the value heads as terms are added"⟩, paras := [
      ⟨"Bảng so sánh tổng riêng tại $x = \\frac{\\pi}{2}$ với giá trị giới hạn $1$. Ở điểm giữa đỉnh phẳng, độ lệch thu hẹp dần; sát chỗ nhảy thì vẫn còn vọt lên.",
       "The table compares partial sums at $x = \\frac{\\pi}{2}$ with the limit $1$. At the middle of the flat top the gap shrinks; right at the jump the overshoot remains."⟩],
      table := some {
        caption := ⟨"Tổng riêng $S_n(\\frac{\\pi}{2})$ khi tăng số hạng", "Partial sums $S_n(\\frac{\\pi}{2})$ as terms are added"⟩
        header := [⟨"$n$", "$n$"⟩, ⟨"$S_n(\\frac{\\pi}{2})$", "$S_n(\\frac{\\pi}{2})$"⟩, ⟨"Lệch so với $1$", "Gap from $1$"⟩]
        rows := [
          [⟨"$1$", "$1$"⟩, ⟨"$1.2732$", "$1.2732$"⟩, ⟨"$+0.2732$", "$+0.2732$"⟩],
          [⟨"$2$", "$2$"⟩, ⟨"$0.8488$", "$0.8488$"⟩, ⟨"$-0.1512$", "$-0.1512$"⟩],
          [⟨"$3$", "$3$"⟩, ⟨"$1.1035$", "$1.1035$"⟩, ⟨"$+0.1035$", "$+0.1035$"⟩],
          [⟨"$5$", "$5$"⟩, ⟨"$1.0631$", "$1.0631$"⟩, ⟨"$+0.0631$", "$+0.0631$"⟩],
          [⟨"$10$", "$10$"⟩, ⟨"$0.9682$", "$0.9682$"⟩, ⟨"$-0.0318$", "$-0.0318$"⟩],
          [⟨"$40$", "$40$"⟩, ⟨"$0.9920$", "$0.9920$"⟩, ⟨"$-0.0080$", "$-0.0080$"⟩]] } },
    { heading := ⟨"Chuỗi Fourier có mặt ở đâu?", "Where Fourier series show up"⟩, paras := [
      ⟨"Nén âm thanh như MP3 và nén ảnh như JPEG đều dựa trên ý tưởng này: đổi tín hiệu sang các thành phần tần số, rồi bỏ bớt những thành phần yếu mà tai hoặc mắt ít nhận ra. JPEG dùng phép biến đổi cosin, họ hàng gần của chuỗi Fourier.",
       "Audio compression such as MP3 and image compression such as JPEG both rely on this idea: convert the signal into frequency parts, then drop weak parts that the ear or eye barely notices. JPEG uses the cosine transform, a close relative of the Fourier series."⟩] }
  ]
  confusions := [
    ⟨"Sóng có góc không thể ghép từ sóng sin: thực ra có thể, nếu cộng vô số số hạng, và cái giá là vọt ở chỗ nhảy.", "A sharp-cornered wave cannot be built from sine waves: it can, given infinitely many terms, at the price of an overshoot at the jump."⟩,
    ⟨"Cộng thêm số hạng thì cái vọt ở chỗ nhảy biến mất: sai, cái vọt co lại về phía chỗ nhảy nhưng không biến mất, vẫn khoảng $9\\%$.", "Adding more terms makes the overshoot vanish: no, it narrows toward the jump but does not disappear, staying near $9\\%$."⟩,
    ⟨"Chuỗi Fourier chỉ dùng cho âm thanh: sai, nó xuất hiện trong xử lý ảnh, xử lý tín hiệu và nhiều bài toán về sóng và nhiệt.", "Fourier series are only for sound: no, they appear in image processing, signal processing and many problems about waves and heat."⟩]
  selfCheck := [
    { q := ⟨"Với $n = 2$, $S_2(\\frac{\\pi}{2})$ bằng bao nhiêu, và nằm trên hay dưới $1$?", "With $n = 2$, what is $S_2(\\frac{\\pi}{2})$, and is it above or below $1$?"⟩,
      a := ⟨"$S_2 = \\frac{4}{\\pi}\\left(1 - \\frac{1}{3}\\right) = \\frac{8}{3\\pi} \\approx 0.8488$, nằm dưới $1$.", "$S_2 = \\frac{4}{\\pi}\\left(1 - \\frac{1}{3}\\right) = \\frac{8}{3\\pi} \\approx 0.8488$, below $1$."⟩ },
    { q := ⟨"Vì sao $S_1(\\frac{\\pi}{2})$ bằng $\\frac{4}{\\pi}$ chứ không phải $1$?", "Why is $S_1(\\frac{\\pi}{2})$ equal to $\\frac{4}{\\pi}$ rather than $1$?"⟩,
      a := ⟨"Với $n = 1$ chỉ có một số hạng $\\frac{4}{\\pi}\\sin x$, và $\\sin\\frac{\\pi}{2} = 1$ nên $S_1 = \\frac{4}{\\pi} \\approx 1.2732$. Một sóng sin đơn lẻ vượt qua đỉnh phẳng; cộng thêm số hạng mới kéo tổng về $1$.", "With $n = 1$ there is one term, $\\frac{4}{\\pi}\\sin x$, and $\\sin\\frac{\\pi}{2} = 1$, so $S_1 = \\frac{4}{\\pi} \\approx 1.2732$. A single sine overshoots the flat top; adding terms pulls the sum back toward $1$."⟩ },
    { q := ⟨"Sóng vuông ở đây nhảy từ $-1$ lên $1$, tức bước nhảy có độ lớn $2$. Tổng riêng vọt lên khoảng bao nhiêu trên mức $1$ ở chỗ nhảy?", "This square wave jumps from $-1$ to $1$, a jump of size $2$. About how far does the partial sum overshoot the level $1$ at the jump?"⟩,
      a := ⟨"Khoảng $9\\%$ của bước nhảy $2$ là khoảng $0.18$, nên tổng riêng vọt lên khoảng $1.18$, dù cộng bao nhiêu số hạng.", "About $9\\%$ of the jump $2$ is about $0.18$, so the partial sum rises to about $1.18$, however many terms are added."⟩ }]
  scene := {
    alt := ⟨"Khung trắng là sóng vuông, đường cam là tổng các sóng sin, hạt hồng đánh dấu giá trị giữa đỉnh phẳng.", "A white frame holds the square wave, an amber curve shows the sum of sines, and a pink bead marks the value on the flat top."⟩
    altLong := ⟨"Khung 3D với sóng vuông trắng và đường cam là tổng n sóng sin, n kéo từ 1 đến 40; hạt hồng nằm trên đỉnh phẳng, cạnh đồ thị Sₙ(π/2) theo n.", "A 3D frame with a white square wave and an amber curve for the sum of n sines, n running from 1 to 40; a pink bead sits on the flat top, beside a graph of Sₙ(π/2) against n."⟩
    caption := ⟨"Kéo $n$ từ $1$ đến $40$ để thấy tổng tiến về đỉnh phẳng. Với $n = 5$, $S_5(\\frac{\\pi}{2}) \\approx 1.0631$, từ công thức $S_n(x) = \\frac{4}{\\pi}\\sum_{k=1}^{n}\\frac{\\sin((2k-1)x)}{2k-1}$ tại $x = \\frac{\\pi}{2}$. Hình chỉ minh họa biên độ $1$ và chỉ lấy $n$ số hạng đầu.", "Drag $n$ from $1$ to $40$ to watch the sum settle toward the flat top. With $n = 5$, $S_5(\\frac{\\pi}{2}) \\approx 1.0631$, from $S_n(x) = \\frac{4}{\\pi}\\sum_{k=1}^{n}\\frac{\\sin((2k-1)x)}{2k-1}$ at $x = \\frac{\\pi}{2}$. The picture is simplified: height $1$ and only the first $n$ terms."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"Sₙ(π/2)", "Sₙ(π/2)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ChuoiFourier
