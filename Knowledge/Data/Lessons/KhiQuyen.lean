import Knowledge.Basic
namespace Knowledge.Data.KhiQuyen
open Knowledge

def facts : List Fact := [
  { id := "khi-quyen-model-0", concept := "khi-quyen", statement := ⟨"Cân bằng trọng lượng với gradient áp suất. Thay mật độ theo phương trình khí lý tưởng với nhiệt độ tuyệt đối và gia tốc trọng trường không đổi.", "Balance weight against the pressure gradient. Substitute ideal-gas density at constant absolute temperature and gravity."⟩ },
  { id := "khi-quyen-model-1", concept := "nhiet-do-theo-do-cao", statement := ⟨"Hằng số khí riêng xác định độ cao đặc trưng. Đồ thị dùng áp suất mặt đất 1013 hPa và độ cao đặc trưng 8 km. Phân tầng nhiệt thực tế làm độ cao này thay đổi.", "The specific gas constant sets the scale height. The plot uses 1013 hPa at the surface and an 8 km scale height. Real temperature stratification changes this scale."⟩ }]

def lesson : Option Lesson := some {
  slug := "khi-quyen"
  description := ⟨"Xét cân bằng thủy tĩnh khí quyển. Đại lượng p (hPa) biến đổi ra sao theo z (km)?", "Explore atmospheric hydrostatic balance. How does p (hPa) vary with z (km)?"⟩
  lead := ⟨"Ở độ cao nào áp suất giảm một nửa?", "At what altitude does pressure halve?"⟩
  concepts := ["khi-quyen", "nhiet-do-theo-do-cao"]
  core := [
    ⟨"Cân bằng trọng lượng với gradient áp suất. Thay mật độ theo phương trình khí lý tưởng với nhiệt độ tuyệt đối và gia tốc trọng trường không đổi.", "Balance weight against the pressure gradient. Substitute ideal-gas density at constant absolute temperature and gravity."⟩,
    ⟨"$\\frac{dp}{dz}=-\\rho g,\\quad \\rho=\\frac{p}{R_sT}$", "$\\frac{dp}{dz}=-\\rho g,\\quad \\rho=\\frac{p}{R_sT}$"⟩,
    ⟨"$H=\\frac{R_sT}g,\\quad p=p_0e^{-z/H}$", "$H=\\frac{R_sT}g,\\quad p=p_0e^{-z/H}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Khí lý tưởng và phương trình vi phân", "**Prerequisites** · Ideal gases and differential equations"⟩, ⟨"Cột khí phía trên càng ngắn thì trọng lượng mà mặt dưới phải đỡ càng nhỏ.", "Less overlying air means less weight supported below."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$R_s$ là hằng số khí riêng. $H$ là độ cao đặc trưng của áp suất.", "$R_s$ denotes specific gas constant. $H$ denotes pressure scale height."⟩,
      ⟨"$\\int_{p_0}^p\\frac{dp'}{p'}=-\\int_0^z\\frac{dz'}H$", "$\\int_{p_0}^p\\frac{dp'}{p'}=-\\int_0^z\\frac{dz'}H$"⟩,
      ⟨"Hằng số khí riêng xác định độ cao đặc trưng. Đồ thị dùng áp suất mặt đất 1013 hPa và độ cao đặc trưng 8 km. Phân tầng nhiệt thực tế làm độ cao này thay đổi.", "The specific gas constant sets the scale height. The plot uses 1013 hPa at the surface and an 8 km scale height. Real temperature stratification changes this scale."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$z=8\\,\\mathrm{km}$", "$z=8\\,\\mathrm{km}$"⟩,
      ⟨"$p=1013e^{-1}\\,\\mathrm{hPa}\\approx372.66\\,\\mathrm{hPa}$", "$p=1013e^{-1}\\,\\mathrm{hPa}\\approx372.66\\,\\mathrm{hPa}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Đồng hồ leo núi dùng áp suất để ước lượng độ cao. Khi thời tiết đổi, đồng hồ có thể báo đang lên dốc dù vẫn ở nhà. Đặt lại mốc ở nơi biết độ cao giúp giảm sai lệch.", "A hiking watch estimates altitude from pressure. Weather changes can make it report a climb while you are at home. Recalibrating at a known elevation reduces drift."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Đánh giá lại phương trình dự báo áp suất ở độ cao lớn.", "Revisits a predictive equation for pressure at high altitude."⟩] }]
  confusions := [⟨"Ở độ cao đặc trưng, áp suất còn khoảng 37 phần trăm giá trị ban đầu.", "One scale height leaves about 37 percent of surface pressure."⟩]
  selfCheck := [
    { q := ⟨"Ở độ cao nào áp suất giảm một nửa?", "At what altitude does pressure halve?"⟩, a := ⟨"$z=H\\ln2\\approx5.55\\,\\mathrm{km}$", "$z=H\\ln2\\approx5.55\\,\\mathrm{km}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$p(H)/p_0=e^{-1}\\approx0.368$", "$p(H)/p_0=e^{-1}\\approx0.368$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị p (hPa) theo z (km) trên miền từ 0 tới 30.", "Graph of p (hPa) against z (km) over the interval from 0 to 30."⟩
    altLong := ⟨"Cân bằng trọng lượng với gradient áp suất. Thay mật độ theo phương trình khí lý tưởng với nhiệt độ tuyệt đối và gia tốc trọng trường không đổi.", "Balance weight against the pressure gradient. Substitute ideal-gas density at constant absolute temperature and gravity."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $z=8\\,\\mathrm{km}$.", "Vary the input and check your prediction at $z=8\\,\\mathrm{km}$."⟩
    labels := [⟨"first", ⟨"z (km)", "z (km)"⟩⟩, ⟨"result", ⟨"p (hPa)", "p (hPa)"⟩⟩]
  }
}
end Knowledge.Data.KhiQuyen
