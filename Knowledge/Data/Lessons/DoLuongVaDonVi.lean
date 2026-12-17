import Knowledge.Basic
namespace Knowledge.Data.DoLuongVaDonVi
open Knowledge

def facts : List Fact := [
  { id := "bat-dinh-do-model-0", concept := "do-luong", statement := ⟨"Lấy phương sai của hiệu hai phép đo có cùng đơn vị. Khi khai triển bình phương độ lệch, tích chéo tạo ra số hạng hiệp phương sai.", "Take the variance of the difference of two measurements in the same units. Expanding squared deviations produces a covariance cross term."⟩ }]

def lesson : Option Lesson := some {
  slug := "bat-dinh-do"
  description := ⟨"Xét lan truyền độ không đảm bảo đo. Đại lượng u (m) biến đổi ra sao theo uₓ (m)?", "Explore propagation of measurement uncertainty. How does u (m) vary with uₓ (m)?"⟩
  lead := ⟨"Nếu hệ số tương quan bằng một nửa và hai độ không đảm bảo là bốn và ba mét thì sao?", "What if correlation is one half and the uncertainties are four and three metres?"⟩
  concepts := ["do-luong"]
  core := [
    ⟨"Lấy phương sai của hiệu hai phép đo có cùng đơn vị. Khi khai triển bình phương độ lệch, tích chéo tạo ra số hạng hiệp phương sai.", "Take the variance of the difference of two measurements in the same units. Expanding squared deviations produces a covariance cross term."⟩,
    ⟨"$Z=X-Y,\\quad u_Z^2=u_X^2+u_Y^2-2\\operatorname{Cov}(X,Y)$", "$Z=X-Y,\\quad u_Z^2=u_X^2+u_Y^2-2\\operatorname{Cov}(X,Y)$"⟩,
    ⟨"$u_Z=\\sqrt{u_X^2+(3\\,\\mathrm m)^2}$", "$u_Z=\\sqrt{u_X^2+(3\\,\\mathrm m)^2}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Phương sai và hiệp phương sai", "**Prerequisites** · Variance and covariance"⟩, ⟨"Hai phép đo dùng chung chuẩn có thể mang sai số tương quan.", "Two readings sharing a calibration standard can have correlated errors."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$u_X$ là độ lệch chuẩn gắn với phép đo. $r$ là hệ số tương quan.", "$u_X$ denotes standard uncertainty assigned to the measurement. $r$ denotes correlation coefficient."⟩,
      ⟨"$\\operatorname{Cov}(X,Y)=r\\,u_Xu_Y$", "$\\operatorname{Cov}(X,Y)=r\\,u_Xu_Y$"⟩,
      ⟨"Đồ thị cố định độ không đảm bảo chuẩn thứ hai và giả sử hiệp phương sai bằng không. Sai lệch cộng chung triệt tiêu trong hiệu.", "The plot fixes the second standard uncertainty and assumes zero covariance. A common additive offset cancels in the difference."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$u_X=4\\,\\mathrm m$", "$u_X=4\\,\\mathrm m$"⟩,
      ⟨"$u_Z=\\sqrt{4^2+3^2}\\,\\mathrm m=5\\,\\mathrm m$", "$u_Z=\\sqrt{4^2+3^2}\\,\\mathrm m=5\\,\\mathrm m$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Cân tô rỗng được 320 g, cân cả tô và bột được 570 g. Có 250 g bột. Nếu cân luôn báo dư 2 g ở cả hai lần thì phần dư triệt tiêu khi trừ. Số đo dao động từng lần vẫn làm kết quả không chắc chắn.", "An empty bowl reads 320 g and the bowl with flour reads 570 g. You have 250 g of flour. A constant 2 g offset cancels in the subtraction. Random fluctuations between weighings still affect the result."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Dùng phương trình quan sát để phân tích độ không đảm bảo đo.", "Uses observation equations to assess measurement uncertainty."⟩] }]
  confusions := [⟨"Không tương quan đủ để cộng phương sai. Độc lập là điều kiện mạnh hơn.", "Zero covariance suffices to add variances. Independence is stronger."⟩]
  selfCheck := [
    { q := ⟨"Nếu hệ số tương quan bằng một nửa và hai độ không đảm bảo là bốn và ba mét thì sao?", "What if correlation is one half and the uncertainties are four and three metres?"⟩, a := ⟨"$u_Z=\\sqrt{16+9-2(0.5)(4)(3)}\\,\\mathrm m=\\sqrt{13}\\,\\mathrm m$", "$u_Z=\\sqrt{16+9-2(0.5)(4)(3)}\\,\\mathrm m=\\sqrt{13}\\,\\mathrm m$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$u_Z^2-u_X^2-u_Y^2=-2\\operatorname{Cov}(X,Y)<0$", "$u_Z^2-u_X^2-u_Y^2=-2\\operatorname{Cov}(X,Y)<0$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị u (m) theo uₓ (m) trên miền từ 0 tới 10.", "Graph of u (m) against uₓ (m) over the interval from 0 to 10."⟩
    altLong := ⟨"Lấy phương sai của hiệu hai phép đo có cùng đơn vị. Khi khai triển bình phương độ lệch, tích chéo tạo ra số hạng hiệp phương sai.", "Take the variance of the difference of two measurements in the same units. Expanding squared deviations produces a covariance cross term."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $u_X=4\\,\\mathrm m$.", "Vary the input and check your prediction at $u_X=4\\,\\mathrm m$."⟩
    labels := [⟨"first", ⟨"uₓ (m)", "uₓ (m)"⟩⟩, ⟨"result", ⟨"u (m)", "u (m)"⟩⟩]
  }
}
end Knowledge.Data.DoLuongVaDonVi
