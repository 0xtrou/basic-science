import Knowledge.Basic
namespace Knowledge.Data.HieuUngDuongHam
open Knowledge

def facts : List Fact := [
  { id := "hieu-ung-duong-ham-model-0", concept := "xuyen-ham", statement := ⟨"Trong vùng thế không đổi cao hơn năng lượng hạt, phương trình Schrödinger cho hai nghiệm mũ thực. Xét riêng thành phần suy giảm.", "In a constant potential higher than the particle energy, the Schrödinger equation gives two real exponentials. Isolate the decaying component."⟩ }]

def lesson : Option Lesson := some {
  slug := "hieu-ung-duong-ham"
  description := ⟨"Xét suy giảm trong hàng rào thế. Đại lượng ρ₋(L)/ρ₋(0) biến đổi ra sao theo κL?", "Explore evanescence in a potential barrier. How does ρ₋(L)/ρ₋(0) vary with κL?"⟩
  lead := ⟨"Độ dày nào làm mật độ thành phần này còn một nửa?", "What thickness halves this component's density?"⟩
  concepts := ["xuyen-ham"]
  core := [
    ⟨"Trong vùng thế không đổi cao hơn năng lượng hạt, phương trình Schrödinger cho hai nghiệm mũ thực. Xét riêng thành phần suy giảm.", "In a constant potential higher than the particle energy, the Schrödinger equation gives two real exponentials. Isolate the decaying component."⟩,
    ⟨"$\\kappa=\\frac{\\sqrt{2m(V-E)}}{\\hbar},\\quad\\psi_-=Ae^{-\\kappa x}$", "$\\kappa=\\frac{\\sqrt{2m(V-E)}}{\\hbar},\\quad\\psi_-=Ae^{-\\kappa x}$"⟩,
    ⟨"$\\frac{\\lvert\\psi_-(L)\\rvert^2}{\\lvert\\psi_-(0)\\rvert^2}=e^{-2\\kappa L}$", "$\\frac{\\lvert\\psi_-(L)\\rvert^2}{\\lvert\\psi_-(0)\\rvert^2}=e^{-2\\kappa L}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Phương trình Schrödinger một chiều", "**Prerequisites** · One-dimensional Schrödinger equation"⟩, ⟨"Trong vùng cấm cổ điển, hàm sóng có thể khác không.", "A wavefunction can extend into a classically forbidden region."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$\\kappa$ là hệ số suy giảm biên độ. $L$ là bề rộng rào.", "$\\kappa$ denotes amplitude decay constant. $L$ denotes barrier width."⟩,
      ⟨"$\\psi''=\\kappa^2\\psi,\\quad\\rho_-=\\lvert\\psi_-\\rvert^2$", "$\\psi''=\\kappa^2\\psi,\\quad\\rho_-=\\lvert\\psi_-\\rvert^2$"⟩,
      ⟨"Tỉ số mật độ này không phải hệ số truyền chính xác. Với rào hữu hạn cần cả hai nghiệm trong rào và ghép hàm sóng cùng đạo hàm tại hai biên khi khối lượng không đổi.", "This density ratio is not the exact transmission coefficient. A finite barrier requires both solutions inside and matching the wavefunction and derivative at both boundaries for constant mass."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\kappa L=1$", "$\\kappa L=1$"⟩,
      ⟨"$\\rho_-(L)/\\rho_-(0)=e^{-2}\\approx0.1353$", "$\\rho_-(L)/\\rho_-(0)=e^{-2}\\approx0.1353$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Khi lưu ảnh vào bộ nhớ flash, một số thiết kế dùng xuyên hầm để chuyển điện tích qua lớp cách điện mỏng. Điện tích được giữ lại làm thay đổi ngưỡng đọc của ô nhớ.", "When you save photos to flash storage, some designs use tunneling to transfer charge across thin insulation. Stored charge shifts the cell’s read threshold."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Trình bày cách tạo ảnh bề mặt bằng kính hiển vi quét xuyên hầm.", "Demonstrates surface imaging with scanning tunneling microscopy."⟩] }]
  confusions := [⟨"Dòng xác suất của riêng nghiệm mũ suy giảm bằng không. Truyền qua cần nghiệm ghép đầy đủ.", "The decaying exponential alone carries zero probability current. Transmission needs the matched solution."⟩]
  selfCheck := [
    { q := ⟨"Độ dày nào làm mật độ thành phần này còn một nửa?", "What thickness halves this component's density?"⟩, a := ⟨"$L=\\frac{\\ln2}{2\\kappa}$", "$L=\\frac{\\ln2}{2\\kappa}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$e^{-4\\kappa L}=e^{-2\\kappa L}e^{-2\\kappa L}$", "$e^{-4\\kappa L}=e^{-2\\kappa L}e^{-2\\kappa L}$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị ρ₋(L)/ρ₋(0) theo κL trên miền từ 0 tới 4.", "Graph of ρ₋(L)/ρ₋(0) against κL over the interval from 0 to 4."⟩
    altLong := ⟨"Trong vùng thế không đổi cao hơn năng lượng hạt, phương trình Schrödinger cho hai nghiệm mũ thực. Xét riêng thành phần suy giảm.", "In a constant potential higher than the particle energy, the Schrödinger equation gives two real exponentials. Isolate the decaying component."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $\\kappa L=1$.", "Vary the input and check your prediction at $\\kappa L=1$."⟩
    labels := [⟨"first", ⟨"κL", "κL"⟩⟩, ⟨"result", ⟨"ρ₋(L)/ρ₋(0)", "ρ₋(L)/ρ₋(0)"⟩⟩]
  }
}
end Knowledge.Data.HieuUngDuongHam
