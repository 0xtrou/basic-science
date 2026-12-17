import Knowledge.Basic
namespace Knowledge.Data.PhanSo
open Knowledge

def facts : List Fact := [
  { id := "dao-ham-model-0", concept := "dao-ham", statement := ⟨"Xét bình phương của biến thực. Độ dốc cát tuyến qua hai điểm cách nhau một bước khác không xấp xỉ đạo hàm tại điểm đầu.", "For the square function, a secant across a nonzero step estimates the derivative at the left endpoint for a positive step."⟩ }]

def lesson : Option Lesson := some {
  slug := "dao-ham"
  description := ⟨"Xét đạo hàm và sai phân. Đại lượng D biến đổi ra sao theo h?", "Explore derivatives and finite differences. How does D vary with h?"⟩
  lead := ⟨"Sai phân đối xứng có còn sai số với hàm này không?", "Is the centered difference still biased for this function?"⟩
  concepts := ["dao-ham"]
  core := [
    ⟨"Xét bình phương của biến thực. Độ dốc cát tuyến qua hai điểm cách nhau một bước khác không xấp xỉ đạo hàm tại điểm đầu.", "For the square function, a secant across a nonzero step estimates the derivative at the left endpoint for a positive step."⟩,
    ⟨"$f(t)=t^2,\\quad D(h)=\\frac{f(2+h)-f(2)}h$", "$f(t)=t^2,\\quad D(h)=\\frac{f(2+h)-f(2)}h$"⟩,
    ⟨"$\\frac{4h+h^2}{h}=4+h\\ \\xrightarrow{h\\to0}\\ 4$", "$\\frac{4h+h^2}{h}=4+h\\ \\xrightarrow{h\\to0}\\ 4$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Hệ số góc và giới hạn", "**Prerequisites** · Slope and limits"⟩, ⟨"Máy đo chỉ ghi mẫu rời rạc. Từ hệ số góc cát tuyến, ta tìm cách ước lượng tốc độ biến thiên dù tín hiệu có nhiễu.", "A sensor records discrete samples. Secant slopes estimate rates even when observations contain noise."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$h$ là bước thay đổi của biến độc lập. $D(h)$ là độ dốc cát tuyến.", "$h$ denotes increment of the independent variable. $D(h)$ denotes secant slope."⟩,
      ⟨"$(2+h)^2-2^2=4h+h^2$", "$(2+h)^2-2^2=4h+h^2$"⟩,
      ⟨"Rút gọn trước khi lấy giới hạn. Sai số tuyệt đối bằng độ lớn bước nên đây là sai phân bậc nhất.", "Cancel the common factor before taking the limit. Absolute error equals step magnitude, so this is first order."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$h=0.5$", "$h=0.5$"⟩,
      ⟨"$D=\\frac{2.5^2-2^2}{0.5}=4.5$", "$D=\\frac{2.5^2-2^2}{0.5}=4.5$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Ứng dụng chạy bộ ghi vị trí mỗi vài giây. Chia quãng đường giữa hai lần ghi cho thời gian cho ta tốc độ trung bình. Cửa sổ quá ngắn khiến nhiễu GPS làm số trên màn hình nhảy liên tục.", "Your running app estimates speed from distance between GPS fixes divided by elapsed time. Too short an interval makes GPS noise appear as sudden changes in pace."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Dùng bình phương tối thiểu cục bộ để làm trơn và lấy đạo hàm dữ liệu.", "Local least squares supports both smoothing and numerical differentiation."⟩] }]
  confusions := [⟨"Không thay trực tiếp bước bằng không trong thương ban đầu. Đạo hàm là giới hạn của thương.", "The original quotient is undefined at zero step. Its limit defines the derivative."⟩]
  selfCheck := [
    { q := ⟨"Sai phân đối xứng có còn sai số với hàm này không?", "Is the centered difference still biased for this function?"⟩, a := ⟨"$\\frac{f(2+h)-f(2-h)}{2h}=\\frac{8h}{2h}=4$", "$\\frac{f(2+h)-f(2-h)}{2h}=\\frac{8h}{2h}=4$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$D(0.1)=4+0.1=4.1$", "$D(0.1)=4+0.1=4.1$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị D theo h trên miền từ 0.01 tới 1.", "Graph of D against h over the interval from 0.01 to 1."⟩
    altLong := ⟨"Xét bình phương của biến thực. Độ dốc cát tuyến qua hai điểm cách nhau một bước khác không xấp xỉ đạo hàm tại điểm đầu.", "For the square function, a secant across a nonzero step estimates the derivative at the left endpoint for a positive step."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $h=0.5$.", "Vary the input and check your prediction at $h=0.5$."⟩
    labels := [⟨"first", ⟨"h", "h"⟩⟩, ⟨"result", ⟨"D", "D"⟩⟩]
  }
}
end Knowledge.Data.PhanSo
