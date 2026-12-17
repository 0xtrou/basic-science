import Knowledge.Basic
namespace Knowledge.Data.GiaoThoaAnhSang
open Knowledge

def facts : List Fact := [
  { id := "giao-thoa-anh-sang-model-0", concept := "giao-thoa-anh-sang", statement := ⟨"Cộng biên độ phức của hai sóng kết hợp cùng phân cực và cùng biên độ trước khi lấy bình phương môđun.", "Add complex amplitudes of two coherent waves of identical polarization and amplitude before taking the squared modulus."⟩ }]

def lesson : Option Lesson := some {
  slug := "giao-thoa-anh-sang"
  description := ⟨"Xét giao thoa và pha tương đối. Đại lượng I/Imax biến đổi ra sao theo φ (°)?", "Explore interference and relative phase. How does I/Imax vary with φ (°)?"⟩
  lead := ⟨"Với biên độ tỉ lệ hai trên một, cực tiểu bằng bao nhiêu phần cực đại?", "For amplitudes in a two-to-one ratio, what fraction of peak intensity remains at the minimum?"⟩
  concepts := ["giao-thoa-anh-sang"]
  core := [
    ⟨"Cộng biên độ phức của hai sóng kết hợp cùng phân cực và cùng biên độ trước khi lấy bình phương môđun.", "Add complex amplitudes of two coherent waves of identical polarization and amplitude before taking the squared modulus."⟩,
    ⟨"$\\mathcal A=A(1+e^{i\\phi})$", "$\\mathcal A=A(1+e^{i\\phi})$"⟩,
    ⟨"$\\frac I{I_{\\max}}=\\frac{2+2\\cos\\phi}{4}=\\cos^2\\frac\\phi2$", "$\\frac I{I_{\\max}}=\\frac{2+2\\cos\\phi}{4}=\\cos^2\\frac\\phi2$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Số phức và pha sóng", "**Prerequisites** · Complex numbers and phase"⟩, ⟨"Hai chùm sáng kết hợp có thể tạo vùng tối khi chồng lên nhau.", "Two coherent beams can produce darkness where they overlap."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$\\phi$ là độ lệch pha. $I_{\\max}$ là cường độ ở giao thoa cực đại.", "$\\phi$ denotes relative phase. $I_{\\max}$ denotes constructive interference intensity."⟩,
      ⟨"$\\lvert1+e^{i\\phi}\\rvert^2=(1+e^{i\\phi})(1+e^{-i\\phi})$", "$\\lvert1+e^{i\\phi}\\rvert^2=(1+e^{i\\phi})(1+e^{-i\\phi})$"⟩,
      ⟨"Số hạng chéo tạo vân giao thoa. Pha ngẫu nhiên đều làm trung bình số hạng này bằng không, còn tổng cường độ riêng vẫn tồn tại.", "The cross term produces fringes. Uniform random phase averages that term to zero while the individual intensities remain."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\phi=90^\\circ$", "$\\phi=90^\\circ$"⟩,
      ⟨"$I/I_{\\max}=\\cos^2(45^\\circ)=1/2$", "$I/I_{\\max}=\\cos^2(45^\\circ)=1/2$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Bong bóng xà phòng đổi màu theo góc nhìn vì ánh sáng phản xạ từ hai mặt màng giao thoa. Khi màng mỏng đi, những bước sóng được tăng cường thay đổi.", "Soap bubbles change colour with viewing angle because reflections from both film surfaces interfere. As the film thins, different wavelengths are reinforced."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Young phát triển cách giải thích ánh sáng và màu sắc bằng lý thuyết sóng.", "Young develops a wave account of light and colour."⟩] }]
  confusions := [⟨"Đảo pha chỉ triệt tiêu hoàn toàn khi hai biên độ bằng nhau và cùng phân cực.", "Opposite phases cancel fully only for equal amplitudes and matching polarization."⟩]
  selfCheck := [
    { q := ⟨"Với biên độ tỉ lệ hai trên một, cực tiểu bằng bao nhiêu phần cực đại?", "For amplitudes in a two-to-one ratio, what fraction of peak intensity remains at the minimum?"⟩, a := ⟨"$\\frac{I_{\\min}}{I_{\\max}}=\\left(\\frac{2-1}{2+1}\\right)^2=\\frac19$", "$\\frac{I_{\\min}}{I_{\\max}}=\\left(\\frac{2-1}{2+1}\\right)^2=\\frac19$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$1+e^{i\\pi}=0$", "$1+e^{i\\pi}=0$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị I/Imax theo φ (°) trên miền từ 0 tới 360.", "Graph of I/Imax against φ (°) over the interval from 0 to 360."⟩
    altLong := ⟨"Cộng biên độ phức của hai sóng kết hợp cùng phân cực và cùng biên độ trước khi lấy bình phương môđun.", "Add complex amplitudes of two coherent waves of identical polarization and amplitude before taking the squared modulus."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $\\phi=90^\\circ$.", "Vary the input and check your prediction at $\\phi=90^\\circ$."⟩
    labels := [⟨"first", ⟨"φ (°)", "φ (°)"⟩⟩, ⟨"result", ⟨"I/Imax", "I/Imax"⟩⟩]
  }
}
end Knowledge.Data.GiaoThoaAnhSang
