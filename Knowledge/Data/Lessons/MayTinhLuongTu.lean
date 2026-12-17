import Knowledge.Basic
namespace Knowledge.Data.MayTinhLuongTu
open Knowledge

def facts : List Fact := [
  { id := "may-tinh-luong-tu-model-0", concept := "qubit", statement := ⟨"Chuẩn bị qubit thuần với góc cực và pha tương đối. Quy tắc Born cho xác suất bằng bình phương môđun hình chiếu lên vectơ cơ sở đo.", "Prepare a pure qubit with polar angle and relative phase. The Born rule gives the squared magnitude of projection onto a measurement basis vector."⟩ },
  { id := "may-tinh-luong-tu-model-1", concept := "ro-luong-tu", statement := ⟨"Đo trong cơ sở tính toán không xác định pha tương đối. Để thấy giao thoa, đo trong cơ sở tổng và hiệu đã chuẩn hóa.", "Computational-basis measurements alone do not determine relative phase. Measure in the normalized sum and difference basis to reveal interference."⟩ }]

def lesson : Option Lesson := some {
  slug := "may-tinh-luong-tu"
  description := ⟨"Xét biên độ qubit và phép đo. Đại lượng P(1) biến đổi ra sao theo θ (°)?", "Explore qubit amplitudes and measurement. How does P(1) vary with θ (°)?"⟩
  lead := ⟨"Ở góc cực vuông, xác suất đo được trạng thái tổng thay đổi thế nào theo pha?", "At a right polar angle, how does the probability of the plus outcome depend on phase?"⟩
  concepts := ["qubit", "ro-luong-tu"]
  core := [
    ⟨"Chuẩn bị qubit thuần với góc cực và pha tương đối. Quy tắc Born cho xác suất bằng bình phương môđun hình chiếu lên vectơ cơ sở đo.", "Prepare a pure qubit with polar angle and relative phase. The Born rule gives the squared magnitude of projection onto a measurement basis vector."⟩,
    ⟨"$\\lvert\\psi\\rangle=\\cos\\frac\\theta2\\lvert0\\rangle+e^{i\\phi}\\sin\\frac\\theta2\\lvert1\\rangle$", "$\\lvert\\psi\\rangle=\\cos\\frac\\theta2\\lvert0\\rangle+e^{i\\phi}\\sin\\frac\\theta2\\lvert1\\rangle$"⟩,
    ⟨"$P(1)=\\sin^2\\frac\\theta2,\\quad P(0)+P(1)=1$", "$P(1)=\\sin^2\\frac\\theta2,\\quad P(0)+P(1)=1$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Vectơ phức và xác suất", "**Prerequisites** · Complex vectors and probability"⟩, ⟨"Cùng xác suất đo trong một cơ sở có thể ứng với nhiều trạng thái thuần.", "Different pure states can give identical probabilities in one basis."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$\\theta$ là góc cực trên cầu Bloch. $\\phi$ là pha tương đối.", "$\\theta$ denotes Bloch sphere polar angle. $\\phi$ denotes relative phase."⟩,
      ⟨"$\\lvert+\\rangle=\\frac{\\lvert0\\rangle+\\lvert1\\rangle}{\\sqrt2}$", "$\\lvert+\\rangle=\\frac{\\lvert0\\rangle+\\lvert1\\rangle}{\\sqrt2}$"⟩,
      ⟨"Đo trong cơ sở tính toán không xác định pha tương đối. Để thấy giao thoa, đo trong cơ sở tổng và hiệu đã chuẩn hóa.", "Computational-basis measurements alone do not determine relative phase. Measure in the normalized sum and difference basis to reveal interference."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\theta=90^\\circ$", "$\\theta=90^\\circ$"⟩,
      ⟨"$P(1)=\\sin^2(45^\\circ)=1/2$", "$P(1)=\\sin^2(45^\\circ)=1/2$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Xoay kính râm phân cực trước màn hình LCD khiến màn hình sáng tối theo góc. Phép chiếu phân cực minh họa cách đổi cơ sở đo làm đổi xác suất qubit. Màn hình này dùng ánh sáng thông thường.", "Rotate polarized sunglasses in front of an LCD and brightness varies with angle. Polarization projection illustrates how changing the measurement basis alters qubit probabilities. The screen uses ordinary light."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Đề xuất truyền trạng thái lượng tử bằng rối chia sẻ và thông tin cổ điển, mở rộng bài toán một qubit.", "Proposes teleportation using shared entanglement and classical communication beyond the single-qubit model."⟩] }]
  confusions := [⟨"Pha toàn cục không ảnh hưởng xác suất đo trong bất kỳ cơ sở nào.", "A global phase cannot alter measurement probabilities in any basis."⟩]
  selfCheck := [
    { q := ⟨"Ở góc cực vuông, xác suất đo được trạng thái tổng thay đổi thế nào theo pha?", "At a right polar angle, how does the probability of the plus outcome depend on phase?"⟩, a := ⟨"$P(+)=\\left\\lvert\\frac{1+e^{i\\phi}}2\\right\\rvert^2=\\frac{1+\\cos\\phi}2$", "$P(+)=\\left\\lvert\\frac{1+e^{i\\phi}}2\\right\\rvert^2=\\frac{1+\\cos\\phi}2$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\sin^2(\\pi/2)=1$", "$\\sin^2(\\pi/2)=1$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị P(1) theo θ (°) trên miền từ 0 tới 360.", "Graph of P(1) against θ (°) over the interval from 0 to 360."⟩
    altLong := ⟨"Chuẩn bị qubit thuần với góc cực và pha tương đối. Quy tắc Born cho xác suất bằng bình phương môđun hình chiếu lên vectơ cơ sở đo.", "Prepare a pure qubit with polar angle and relative phase. The Born rule gives the squared magnitude of projection onto a measurement basis vector."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $\\theta=90^\\circ$.", "Vary the input and check your prediction at $\\theta=90^\\circ$."⟩
    labels := [⟨"first", ⟨"θ (°)", "θ (°)"⟩⟩, ⟨"result", ⟨"P(1)", "P(1)"⟩⟩]
  }
}
end Knowledge.Data.MayTinhLuongTu
