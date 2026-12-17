import Knowledge.Basic
namespace Knowledge.Data.QuangDienVaPhoton
open Knowledge

def facts : List Fact := [
  { id := "quang-dien-va-photon-model-0", concept := "hieu-ung-quang-dien", statement := ⟨"Mỗi photon trong chân không có năng lượng tỉ lệ với tần số. Trong hiệu ứng quang điện một photon, electron cần thắng công thoát của vật liệu.", "Vacuum photon energy is proportional to frequency. In single-photon photoemission the electron must overcome the work function."⟩ },
  { id := "quang-dien-va-photon-model-1", concept := "photon", statement := ⟨"Đồ thị biểu diễn năng lượng photon. Dưới ngưỡng không có electron phát ra theo cơ chế này. Tăng thông lượng photon không thay đổi năng lượng từng photon.", "The plot gives photon energy. Below threshold this process ejects no electrons. Increasing photon flux does not change individual photon energies."⟩ }]

def lesson : Option Lesson := some {
  slug := "quang-dien-va-photon"
  description := ⟨"Xét quang điện và năng lượng photon. Đại lượng E (eV) biến đổi ra sao theo λ (nm)?", "Explore photoemission and photon energy. How does E (eV) vary with λ (nm)?"⟩
  lead := ⟨"Tìm bước sóng ngưỡng khi công thoát bằng bốn electronvolt.", "Find the threshold wavelength for a four-electronvolt work function."⟩
  concepts := ["hieu-ung-quang-dien", "photon"]
  core := [
    ⟨"Mỗi photon trong chân không có năng lượng tỉ lệ với tần số. Trong hiệu ứng quang điện một photon, electron cần thắng công thoát của vật liệu.", "Vacuum photon energy is proportional to frequency. In single-photon photoemission the electron must overcome the work function."⟩,
    ⟨"$E=h\\nu=\\frac{hc}{\\lambda},\\quad hc\\approx1240\\,\\mathrm{eV\\,nm}$", "$E=h\\nu=\\frac{hc}{\\lambda},\\quad hc\\approx1240\\,\\mathrm{eV\\,nm}$"⟩,
    ⟨"$K_{\\max}=E-\\Phi\\quad(E\\ge\\Phi)$", "$K_{\\max}=E-\\Phi\\quad(E\\ge\\Phi)$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Năng lượng photon và công", "**Prerequisites** · Photon energy and work"⟩, ⟨"Cường độ sáng và tần số tác động khác nhau lên dòng quang điện.", "Intensity and frequency affect photoelectric current differently."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$h$ là hằng số Planck. $\\Phi$ là công thoát.", "$h$ denotes Planck constant. $\\Phi$ denotes work function."⟩,
      ⟨"$\\nu_0=\\Phi/h,\\quad\\lambda_0=c/\\nu_0$", "$\\nu_0=\\Phi/h,\\quad\\lambda_0=c/\\nu_0$"⟩,
      ⟨"Đồ thị biểu diễn năng lượng photon. Dưới ngưỡng không có electron phát ra theo cơ chế này. Tăng thông lượng photon không thay đổi năng lượng từng photon.", "The plot gives photon energy. Below threshold this process ejects no electrons. Increasing photon flux does not change individual photon energies."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\lambda=400\\,\\mathrm{nm}$", "$\\lambda=400\\,\\mathrm{nm}$"⟩,
      ⟨"$E\\approx\\frac{1240}{400}\\,\\mathrm{eV}=3.10\\,\\mathrm{eV}$", "$E\\approx\\frac{1240}{400}\\,\\mathrm{eV}=3.10\\,\\mathrm{eV}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Cùng công suất ánh sáng, mỗi photon xanh lam có năng lượng cao hơn photon đỏ nên có ít photon xanh hơn mỗi giây. Khi chụp ảnh, tín hiệu còn tùy hiệu suất chuyển photon thành điện tích của cảm biến.", "At equal optical power each blue photon carries more energy than a red one, so fewer blue photons arrive per second. A camera signal also depends on sensor conversion efficiency."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Millikan dùng phép đo quang điện để xác định hằng số Planck.", "Millikan determines Planck’s constant through photoelectric measurements."⟩] }]
  confusions := [⟨"Công thoát phụ thuộc vật liệu và trạng thái bề mặt.", "Work function depends on the material and surface condition."⟩]
  selfCheck := [
    { q := ⟨"Tìm bước sóng ngưỡng khi công thoát bằng bốn electronvolt.", "Find the threshold wavelength for a four-electronvolt work function."⟩, a := ⟨"$\\lambda_0=hc/\\Phi\\approx310\\,\\mathrm{nm}$", "$\\lambda_0=hc/\\Phi\\approx310\\,\\mathrm{nm}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$3.10\\,\\mathrm{eV}<4\\,\\mathrm{eV}$", "$3.10\\,\\mathrm{eV}<4\\,\\mathrm{eV}$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị E (eV) theo λ (nm) trên miền từ 200 tới 800.", "Graph of E (eV) against λ (nm) over the interval from 200 to 800."⟩
    altLong := ⟨"Mỗi photon trong chân không có năng lượng tỉ lệ với tần số. Trong hiệu ứng quang điện một photon, electron cần thắng công thoát của vật liệu.", "Vacuum photon energy is proportional to frequency. In single-photon photoemission the electron must overcome the work function."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $\\lambda=400\\,\\mathrm{nm}$.", "Vary the input and check your prediction at $\\lambda=400\\,\\mathrm{nm}$."⟩
    labels := [⟨"first", ⟨"λ (nm)", "λ (nm)"⟩⟩, ⟨"result", ⟨"E (eV)", "E (eV)"⟩⟩]
  }
}
end Knowledge.Data.QuangDienVaPhoton
