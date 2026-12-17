import Knowledge.Basic
namespace Knowledge.Data.PhanTram
open Knowledge

def facts : List Fact := [
  { id := "tich-phan-model-0", concept := "tich-phan", statement := ⟨"Chia đoạn đơn vị thành các khoảng đều và lấy chiều cao tại đầu phải. Mỗi hình chữ nhật bao phủ phần diện tích bên dưới đồ thị bình phương.", "Partition the unit interval uniformly and sample the square function at right endpoints. Each rectangle covers its slice of the area under the curve."⟩ }]

def lesson : Option Lesson := some {
  slug := "tich-phan"
  description := ⟨"Xét tích phân và tổng riemann. Đại lượng S biến đổi ra sao theo n?", "Explore integration and riemann sums. How does S vary with n?"⟩
  lead := ⟨"Tổng bên phải và bên trái chênh nhau bao nhiêu?", "How far apart are the right and left sums?"⟩
  concepts := ["tich-phan"]
  core := [
    ⟨"Chia đoạn đơn vị thành các khoảng đều và lấy chiều cao tại đầu phải. Mỗi hình chữ nhật bao phủ phần diện tích bên dưới đồ thị bình phương.", "Partition the unit interval uniformly and sample the square function at right endpoints. Each rectangle covers its slice of the area under the curve."⟩,
    ⟨"$S_n=\\frac1n\\sum_{k=1}^n\\left(\\frac kn\\right)^2$", "$S_n=\\frac1n\\sum_{k=1}^n\\left(\\frac kn\\right)^2$"⟩,
    ⟨"$S_n=\\frac{(n+1)(2n+1)}{6n^2}=\\frac13+\\frac1{2n}+\\frac1{6n^2}$", "$S_n=\\frac{(n+1)(2n+1)}{6n^2}=\\frac13+\\frac1{2n}+\\frac1{6n^2}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Tổng hữu hạn và diện tích", "**Prerequisites** · Finite sums and area"⟩, ⟨"Khi chỉ biết công suất tại từng thời điểm, tích phân phải được xấp xỉ từ tổng diện tích.", "Power samples leave gaps between readings. Area sums approximate the missing integral."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$n$ là số khoảng con. $k/n$ là đầu phải của khoảng thứ k.", "$n$ denotes number of subintervals. $k/n$ denotes right endpoint of interval k."⟩,
      ⟨"$\\sum_{k=1}^n k^2=\\frac{n(n+1)(2n+1)}6$", "$\\sum_{k=1}^n k^2=\\frac{n(n+1)(2n+1)}6$"⟩,
      ⟨"Dùng tổng bình phương các số nguyên. Hai số hạng dương cuối tiến về không nên tổng hội tụ từ phía trên.", "Use the sum of integer squares. The two positive error terms vanish, giving convergence from above."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$n=4$", "$n=4$"⟩,
      ⟨"$S_4=\\frac{1+4+9+16}{64}=0.46875$", "$S_4=\\frac{1+4+9+16}{64}=0.46875$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Máy lạnh không chạy hết công suất suốt đêm. Cộng điện năng từng khoảng để tính tiền điện. Chẳng hạn 1 kW trong hai giờ rồi 0,5 kW trong bốn giờ tiêu thụ tổng cộng 4 kWh.", "An air conditioner cycles overnight. Add energy across intervals to estimate your bill. Two hours at 1 kW and four at 0.5 kW use 4 kWh altogether."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Phân tích cách chia khoảng thích nghi trong quy tắc Simpson.", "Studies adaptive interval selection for Simpson quadrature."⟩] }]
  confusions := [⟨"Tổng hữu hạn phụ thuộc điểm lấy mẫu. Với hàm tăng, đầu trái cho cận dưới.", "Finite sums depend on the sample point. Left endpoints give a lower bound here."⟩]
  selfCheck := [
    { q := ⟨"Tổng bên phải và bên trái chênh nhau bao nhiêu?", "How far apart are the right and left sums?"⟩, a := ⟨"$S_n-L_n=\\frac{1^2-0^2}n=\\frac1n$", "$S_n-L_n=\\frac{1^2-0^2}n=\\frac1n$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\lim_{n\\to\\infty}S_n=\\frac26=\\frac13$", "$\\lim_{n\\to\\infty}S_n=\\frac26=\\frac13$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị S theo n trên miền từ 1 tới 60.", "Graph of S against n over the interval from 1 to 60."⟩
    altLong := ⟨"Chia đoạn đơn vị thành các khoảng đều và lấy chiều cao tại đầu phải. Mỗi hình chữ nhật bao phủ phần diện tích bên dưới đồ thị bình phương.", "Partition the unit interval uniformly and sample the square function at right endpoints. Each rectangle covers its slice of the area under the curve."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $n=4$.", "Vary the input and check your prediction at $n=4$."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"S", "S"⟩⟩]
  }
}
end Knowledge.Data.PhanTram
