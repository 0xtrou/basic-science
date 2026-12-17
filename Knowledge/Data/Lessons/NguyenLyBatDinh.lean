import Knowledge.Basic
namespace Knowledge.Data.NguyenLyBatDinh
open Knowledge

def facts : List Fact := [
  { id := "nguyen-ly-bat-dinh-model-0", concept := "nguyen-ly-bat-dinh", statement := ⟨"Dùng độ lệch chuẩn của vị trí và động lượng trong cùng trạng thái lượng tử. Bất đẳng thức Cauchy–Schwarz chặn tích hai độ lệch qua giao hoán tử.", "Use position and momentum standard deviations in the same quantum state. Cauchy–Schwarz bounds their product through the commutator."⟩ }]

def lesson : Option Lesson := some {
  slug := "nguyen-ly-bat-dinh"
  description := ⟨"Xét bất định và gói sóng. Đại lượng Δp min (ħ/nm) biến đổi ra sao theo Δx (nm)?", "Explore uncertainty and wave packets. How does Δp min (ħ/nm) vary with Δx (nm)?"⟩
  lead := ⟨"Nếu độ lệch chuẩn vị trí là hai nanomét, tìm cận dưới động lượng.", "For two nanometres of position spread find the lower momentum bound."⟩
  concepts := ["nguyen-ly-bat-dinh"]
  core := [
    ⟨"Dùng độ lệch chuẩn của vị trí và động lượng trong cùng trạng thái lượng tử. Bất đẳng thức Cauchy–Schwarz chặn tích hai độ lệch qua giao hoán tử.", "Use position and momentum standard deviations in the same quantum state. Cauchy–Schwarz bounds their product through the commutator."⟩,
    ⟨"$[\\hat x,\\hat p]=i\\hbar$", "$[\\hat x,\\hat p]=i\\hbar$"⟩,
    ⟨"$\\Delta x\\,\\Delta p\\ge\\frac12\\lvert\\langle[\\hat x,\\hat p]\\rangle\\rvert=\\frac{\\hbar}2$", "$\\Delta x\\,\\Delta p\\ge\\frac12\\lvert\\langle[\\hat x,\\hat p]\\rangle\\rvert=\\frac{\\hbar}2$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Độ lệch chuẩn và toán tử", "**Prerequisites** · Standard deviation and operators"⟩, ⟨"Gói sóng hẹp trong không gian cần nhiều thành phần số sóng.", "Spatial localization requires a broader range of wave numbers."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$\\hbar$ là hằng số Planck rút gọn. $\\Delta x$ là độ lệch chuẩn của vị trí.", "$\\hbar$ denotes reduced Planck constant. $\\Delta x$ denotes position standard deviation."⟩,
      ⟨"$(\\Delta x)^2=\\langle x^2\\rangle-\\langle x\\rangle^2$", "$(\\Delta x)^2=\\langle x^2\\rangle-\\langle x\\rangle^2$"⟩,
      ⟨"Đường cong là cận dưới. Gói Gaussian thuần không có tương quan vị trí và động lượng có thể đạt cận. Đây là độ phân tán trạng thái, không phải độ chia của máy đo.", "The curve is a lower bound. A pure Gaussian packet without position–momentum correlation can attain it. This spread characterizes the state rather than instrument resolution."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\Delta x=1\\,\\mathrm{nm}$", "$\\Delta x=1\\,\\mathrm{nm}$"⟩,
      ⟨"$\\Delta p_{\\min}=\\frac{\\hbar}{2\\,\\mathrm{nm}}$", "$\\Delta p_{\\min}=\\frac{\\hbar}{2\\,\\mathrm{nm}}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Ảnh chụp với khẩu độ rất nhỏ có thể kém nét do nhiễu xạ. Chùm sáng bị giới hạn hẹp sẽ loe rộng hơn về góc. Đây là ví dụ quang học của quan hệ Fourier cũng gặp ở gói sóng lượng tử.", "A very small camera aperture can soften a photo through diffraction. A narrower opening broadens the angular spread, an optical example of the Fourier trade-off in quantum wave packets."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Robertson mở rộng bất đẳng thức bất định cho các cặp đại lượng quan sát.", "Robertson generalizes uncertainty bounds to pairs of observables."⟩] }]
  confusions := [⟨"Hiệp phương sai đối xứng khác không làm cận tích độ lệch chuẩn tăng lên.", "Nonzero symmetrized covariance raises the uncertainty-product bound."⟩]
  selfCheck := [
    { q := ⟨"Nếu độ lệch chuẩn vị trí là hai nanomét, tìm cận dưới động lượng.", "For two nanometres of position spread find the lower momentum bound."⟩, a := ⟨"$\\Delta p_{\\min}=\\frac{\\hbar}{4\\,\\mathrm{nm}}$", "$\\Delta p_{\\min}=\\frac{\\hbar}{4\\,\\mathrm{nm}}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\Delta x\\Delta p\\ge\\sqrt{\\hbar^2/4+\\operatorname{Cov}_{\\rm sym}(x,p)^2}$", "$\\Delta x\\Delta p\\ge\\sqrt{\\hbar^2/4+\\operatorname{Cov}_{\\rm sym}(x,p)^2}$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị Δp min (ħ/nm) theo Δx (nm) trên miền từ 0.1 tới 5.", "Graph of Δp min (ħ/nm) against Δx (nm) over the interval from 0.1 to 5."⟩
    altLong := ⟨"Dùng độ lệch chuẩn của vị trí và động lượng trong cùng trạng thái lượng tử. Bất đẳng thức Cauchy–Schwarz chặn tích hai độ lệch qua giao hoán tử.", "Use position and momentum standard deviations in the same quantum state. Cauchy–Schwarz bounds their product through the commutator."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $\\Delta x=1\\,\\mathrm{nm}$.", "Vary the input and check your prediction at $\\Delta x=1\\,\\mathrm{nm}$."⟩
    labels := [⟨"first", ⟨"Δx (nm)", "Δx (nm)"⟩⟩, ⟨"result", ⟨"Δp min (ħ/nm)", "Δp min (ħ/nm)"⟩⟩]
  }
}
end Knowledge.Data.NguyenLyBatDinh
