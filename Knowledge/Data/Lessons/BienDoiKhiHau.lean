import Knowledge.Basic
namespace Knowledge.Data.BienDoiKhiHau
open Knowledge

def facts : List Fact := [
  { id := "bien-doi-khi-hau-model-0", concept := "hieu-ung-nha-kinh", statement := ⟨"Một hành tinh hấp thụ ánh sáng qua tiết diện đĩa và phát bức xạ nhiệt trên toàn mặt cầu. Ở trạng thái dừng hai công suất bằng nhau.", "A planet intercepts sunlight across a disk and emits thermal radiation over a sphere. At steady state the absorbed and emitted powers balance."⟩ },
  { id := "bien-doi-khi-hau-model-1", concept := "tai-nguyen", statement := ⟨"Dùng hệ SI và hệ số phản xạ toàn phần của hành tinh. Nhiệt độ phát xạ hiệu dụng khác nhiệt độ bề mặt khi khí quyển hấp thụ và phát lại hồng ngoại.", "Use SI units and planetary Bond albedo. Effective emission temperature differs from surface temperature when the atmosphere absorbs and re-emits infrared radiation."⟩ }]

def lesson : Option Lesson := some {
  slug := "bien-doi-khi-hau"
  description := ⟨"Xét cân bằng năng lượng hành tinh. Đại lượng T (K) biến đổi ra sao theo α?", "Explore planetary energy balance. How does T (K) vary with α?"⟩
  lead := ⟨"Nếu tăng gấp đôi thông lượng tới và giữ nguyên suất phản chiếu thì nhiệt độ tuyệt đối tăng theo tỉ số nào?", "How does absolute temperature scale if incoming flux doubles at fixed albedo?"⟩
  concepts := ["hieu-ung-nha-kinh", "tai-nguyen"]
  core := [
    ⟨"Một hành tinh hấp thụ ánh sáng qua tiết diện đĩa và phát bức xạ nhiệt trên toàn mặt cầu. Ở trạng thái dừng hai công suất bằng nhau.", "A planet intercepts sunlight across a disk and emits thermal radiation over a sphere. At steady state the absorbed and emitted powers balance."⟩,
    ⟨"$\\pi R^2S_0(1-\\alpha)=4\\pi R^2\\sigma T^4$", "$\\pi R^2S_0(1-\\alpha)=4\\pi R^2\\sigma T^4$"⟩,
    ⟨"$T=\\left[\\frac{1361(1-\\alpha)}{4\\sigma}\\right]^{1/4}$", "$T=\\left[\\frac{1361(1-\\alpha)}{4\\sigma}\\right]^{1/4}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Định luật Stefan–Boltzmann", "**Prerequisites** · Stefan–Boltzmann law"⟩, ⟨"Nhiệt độ phát xạ được suy ra từ cân bằng năng lượng trên toàn cầu.", "Emission temperature follows from a planet-wide energy budget."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$\\alpha$ là phần năng lượng tới bị phản xạ. $\\sigma$ là hằng số Stefan–Boltzmann.", "$\\alpha$ denotes reflected fraction of incident energy. $\\sigma$ denotes Stefan–Boltzmann constant."⟩,
      ⟨"$S_0=1361\\,\\mathrm{W/m^2},\\quad T^4=\\frac{S_0(1-\\alpha)}{4\\sigma}$", "$S_0=1361\\,\\mathrm{W/m^2},\\quad T^4=\\frac{S_0(1-\\alpha)}{4\\sigma}$"⟩,
      ⟨"Dùng hệ SI và hệ số phản xạ toàn phần của hành tinh. Nhiệt độ phát xạ hiệu dụng khác nhiệt độ bề mặt khi khí quyển hấp thụ và phát lại hồng ngoại.", "Use SI units and planetary Bond albedo. Effective emission temperature differs from surface temperature when the atmosphere absorbs and re-emits infrared radiation."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\alpha=0.30,\\ \\sigma\\approx5.67\\times10^{-8}\\,\\mathrm{W\\,m^{-2}K^{-4}}$", "$\\alpha=0.30,\\ \\sigma\\approx5.67\\times10^{-8}\\,\\mathrm{W\\,m^{-2}K^{-4}}$"⟩,
      ⟨"$T\\approx\\left(\\frac{1361(0.7)}{4(5.67\\times10^{-8})}\\right)^{1/4}\\,\\mathrm K\\approx255\\,\\mathrm K$", "$T\\approx\\left(\\frac{1361(0.7)}{4(5.67\\times10^{-8})}\\right)^{1/4}\\,\\mathrm K\\approx255\\,\\mathrm K$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Mái sơn trắng thường hấp thụ ít nắng hơn mái tối màu. Nếu phản xạ tăng từ 20 lên 60 phần trăm thì phần năng lượng hấp thụ giảm một nửa với mái không truyền sáng. Nhiệt độ mái còn phụ thuộc gió và cách nhiệt.", "A white roof usually absorbs less sunlight than a dark one. Raising reflectance from 20 to 60 percent halves absorbed sunlight for an opaque roof. Wind and insulation also affect roof temperature."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Tổng hợp các dòng năng lượng giữa bề mặt, khí quyển và không gian.", "Synthesizes energy flows among surface, atmosphere and space."⟩] }]
  confusions := [⟨"Hệ số bốn đến từ tỉ số diện tích cầu và đĩa. Không chia thêm lần nữa cho phần ban đêm.", "The sphere-to-disk ratio already accounts for the unlit side."⟩]
  selfCheck := [
    { q := ⟨"Nếu tăng gấp đôi thông lượng tới và giữ nguyên suất phản chiếu thì nhiệt độ tuyệt đối tăng theo tỉ số nào?", "How does absolute temperature scale if incoming flux doubles at fixed albedo?"⟩, a := ⟨"$T'/T=2^{1/4}\\approx1.189$", "$T'/T=2^{1/4}\\approx1.189$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\frac{\\partial T}{\\partial\\alpha}=-\\frac T{4(1-\\alpha)}$", "$\\frac{\\partial T}{\\partial\\alpha}=-\\frac T{4(1-\\alpha)}$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị T (K) theo α trên miền từ 0 tới 0.9.", "Graph of T (K) against α over the interval from 0 to 0.9."⟩
    altLong := ⟨"Một hành tinh hấp thụ ánh sáng qua tiết diện đĩa và phát bức xạ nhiệt trên toàn mặt cầu. Ở trạng thái dừng hai công suất bằng nhau.", "A planet intercepts sunlight across a disk and emits thermal radiation over a sphere. At steady state the absorbed and emitted powers balance."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $\\alpha=0.30,\\ \\sigma\\approx5.67\\times10^{-8}\\,\\mathrm{W\\,m^{-2}K^{-4}}$.", "Vary the input and check your prediction at $\\alpha=0.30,\\ \\sigma\\approx5.67\\times10^{-8}\\,\\mathrm{W\\,m^{-2}K^{-4}}$."⟩
    labels := [⟨"first", ⟨"α", "α"⟩⟩, ⟨"result", ⟨"T (K)", "T (K)"⟩⟩]
  }
}
end Knowledge.Data.BienDoiKhiHau
