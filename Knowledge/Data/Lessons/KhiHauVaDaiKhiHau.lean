import Knowledge.Basic
namespace Knowledge.Data.KhiHauVaDaiKhiHau
open Knowledge

def facts : List Fact := [
  { id := "khi-hau-va-dai-khi-hau-model-0", concept := "buc-xa-mat-troi", statement := ⟨"Chiếu diện tích nằm ngang lên mặt phẳng vuông góc với tia tới. Tỉ số diện tích chiếu quyết định mật độ công suất nhận được.", "Project a horizontal area onto a plane normal to the rays. The projected area ratio determines the received power per unit area."⟩ },
  { id := "khi-hau-va-dai-khi-hau-model-1", concept := "khi-hau", statement := ⟨"Góc được đo từ thiên đỉnh. Giá trị trên đỉnh khí quyển ở khoảng cách trung bình chưa kể hấp thụ và tán xạ. Năng lượng ngày cần tích phân theo thời gian.", "Angle is measured from zenith. This top-of-atmosphere value at mean distance excludes absorption and scattering. Daily energy requires time integration."⟩ }]

def lesson : Option Lesson := some {
  slug := "khi-hau-va-dai-khi-hau"
  description := ⟨"Xét hình học bức xạ và khí hậu. Đại lượng F (W/m²) biến đổi ra sao theo θ (°)?", "Explore radiation geometry and climate. How does F (W/m²) vary with θ (°)?"⟩
  lead := ⟨"Tính năng lượng trên mỗi mét vuông nếu giữ góc sáu mươi độ trong một giờ.", "Find energy per square metre for one hour at a fixed sixty-degree angle."⟩
  concepts := ["buc-xa-mat-troi", "khi-hau"]
  core := [
    ⟨"Chiếu diện tích nằm ngang lên mặt phẳng vuông góc với tia tới. Tỉ số diện tích chiếu quyết định mật độ công suất nhận được.", "Project a horizontal area onto a plane normal to the rays. The projected area ratio determines the received power per unit area."⟩,
    ⟨"$A_\\perp=A\\max(0,\\cos\\theta)$", "$A_\\perp=A\\max(0,\\cos\\theta)$"⟩,
    ⟨"$F=S_0\\frac{A_\\perp}A,\\quad S_0=1361\\,\\mathrm{W/m^2}$", "$F=S_0\\frac{A_\\perp}A,\\quad S_0=1361\\,\\mathrm{W/m^2}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Phép chiếu và hàm cosin", "**Prerequisites** · Projection and cosine"⟩, ⟨"Cùng chùm sáng trải trên diện tích lớn hơn khi góc tới xiên.", "Oblique incidence spreads a given beam over more area."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$S_0$ là bức xạ tới trên mặt vuông góc với tia sáng. $\\theta$ là góc thiên đỉnh.", "$S_0$ denotes irradiance normal to the beam. $\\theta$ denotes solar zenith angle."⟩,
      ⟨"$P_{\\rm in}=S_0A_\\perp=FA$", "$P_{\\rm in}=S_0A_\\perp=FA$"⟩,
      ⟨"Góc được đo từ thiên đỉnh. Giá trị trên đỉnh khí quyển ở khoảng cách trung bình chưa kể hấp thụ và tán xạ. Năng lượng ngày cần tích phân theo thời gian.", "Angle is measured from zenith. This top-of-atmosphere value at mean distance excludes absorption and scattering. Daily energy requires time integration."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\theta=60^\\circ$", "$\\theta=60^\\circ$"⟩,
      ⟨"$F=1361(0.5)\\,\\mathrm{W/m^2}=680.5\\,\\mathrm{W/m^2}$", "$F=1361(0.5)\\,\\mathrm{W/m^2}=680.5\\,\\mathrm{W/m^2}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Xoay tấm sạc mặt trời để tia tới lệch 60° so với pháp tuyến làm công suất ánh sáng trực tiếp trên cùng diện tích giảm còn một nửa nếu các điều kiện khác giữ nguyên.", "Turn a solar charger until sunlight is 60° from the panel normal. It intercepts half the direct beam power it would receive facing the Sun under otherwise identical conditions."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Xem xét cách nối chuỗi số liệu bức xạ Mặt Trời qua khoảng trống quan trắc.", "Examines how gaps in the solar irradiance record affect trend estimates."⟩] }]
  confusions := [⟨"Khi Mặt Trời dưới chân trời, không kéo dài hàm cosin sang thông lượng âm.", "Below the horizon direct sunlight vanishes instead of becoming negative."⟩]
  selfCheck := [
    { q := ⟨"Tính năng lượng trên mỗi mét vuông nếu giữ góc sáu mươi độ trong một giờ.", "Find energy per square metre for one hour at a fixed sixty-degree angle."⟩, a := ⟨"$F\\Delta t=680.5(3600)\\,\\mathrm{J/m^2}\\approx2.45\\,\\mathrm{MJ/m^2}$", "$F\\Delta t=680.5(3600)\\,\\mathrm{J/m^2}\\approx2.45\\,\\mathrm{MJ/m^2}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\cos90^\\circ=0$", "$\\cos90^\\circ=0$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị F (W/m²) theo θ (°) trên miền từ 0 tới 90.", "Graph of F (W/m²) against θ (°) over the interval from 0 to 90."⟩
    altLong := ⟨"Chiếu diện tích nằm ngang lên mặt phẳng vuông góc với tia tới. Tỉ số diện tích chiếu quyết định mật độ công suất nhận được.", "Project a horizontal area onto a plane normal to the rays. The projected area ratio determines the received power per unit area."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $\\theta=60^\\circ$.", "Vary the input and check your prediction at $\\theta=60^\\circ$."⟩
    labels := [⟨"first", ⟨"θ (°)", "θ (°)"⟩⟩, ⟨"result", ⟨"F (W/m²)", "F (W/m²)"⟩⟩]
  }
}
end Knowledge.Data.KhiHauVaDaiKhiHau
