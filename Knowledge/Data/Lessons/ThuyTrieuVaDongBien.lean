import Knowledge.Basic
namespace Knowledge.Data.ThuyTrieuVaDongBien
open Knowledge

def facts : List Fact := [
  { id := "thuy-trieu-va-dong-bien-model-0", concept := "thuy-trieu", statement := ⟨"Tách mực biển thành các dao động điều hòa. Giữ thành phần bán nhật triều chính của Mặt Trăng và chọn gốc thời gian tại đỉnh.", "Decompose sea level into harmonic constituents. Retain the principal lunar semidiurnal constituent and set time zero at a crest."⟩ },
  { id := "thuy-trieu-va-dong-bien-model-1", concept := "dong-bien", statement := ⟨"Mực nước tính từ mức trung bình. Vận tốc dòng triều có pha riêng. Dự báo thực cần thêm thành phần triều, địa hình đáy và thời tiết.", "Elevation is measured from the mean. Tidal currents have their own phase. Forecasts require more constituents, bathymetry and weather."⟩ }]

def lesson : Option Lesson := some {
  slug := "thuy-trieu-va-dong-bien"
  description := ⟨"Xét phân tích điều hòa thủy triều. Đại lượng η (m) biến đổi ra sao theo t (h)?", "Explore tidal harmonic analysis. How does η (m) vary with t (h)?"⟩
  lead := ⟨"Tốc độ biến thiên mực nước lớn nhất về độ lớn là bao nhiêu?", "Find the maximum absolute rate of sea-level change."⟩
  concepts := ["thuy-trieu", "dong-bien"]
  core := [
    ⟨"Tách mực biển thành các dao động điều hòa. Giữ thành phần bán nhật triều chính của Mặt Trăng và chọn gốc thời gian tại đỉnh.", "Decompose sea level into harmonic constituents. Retain the principal lunar semidiurnal constituent and set time zero at a crest."⟩,
    ⟨"$\\eta=A\\cos(\\omega t),\\quad\\omega=\\frac{2\\pi}T$", "$\\eta=A\\cos(\\omega t),\\quad\\omega=\\frac{2\\pi}T$"⟩,
    ⟨"$A=1.5\\,\\mathrm m,\\quad T=12.42\\,\\mathrm h$", "$A=1.5\\,\\mathrm m,\\quad T=12.42\\,\\mathrm h$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Pha và chu kỳ dao động", "**Prerequisites** · Phase and oscillation period"⟩, ⟨"Mực nước quan trắc chồng nhiều dao động có tần số thiên văn khác nhau.", "Observed sea level combines oscillations at several astronomical frequencies."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$\\eta$ là mực nước so với trung bình. $\\omega$ là tần số góc.", "$\\eta$ denotes elevation relative to mean level. $\\omega$ denotes angular frequency."⟩,
      ⟨"$\\dot\\eta=-A\\omega\\sin(\\omega t)$", "$\\dot\\eta=-A\\omega\\sin(\\omega t)$"⟩,
      ⟨"Mực nước tính từ mức trung bình. Vận tốc dòng triều có pha riêng. Dự báo thực cần thêm thành phần triều, địa hình đáy và thời tiết.", "Elevation is measured from the mean. Tidal currents have their own phase. Forecasts require more constituents, bathymetry and weather."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$t=6.21\\,\\mathrm h$", "$t=6.21\\,\\mathrm h$"⟩,
      ⟨"$\\eta=1.5\\cos\\pi\\,\\mathrm m=-1.5\\,\\mathrm m$", "$\\eta=1.5\\cos\\pi\\,\\mathrm m=-1.5\\,\\mathrm m$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Khi xem giờ nước lên để đi dạo bãi biển, hai đỉnh triều Mặt Trăng cách nhau khoảng 12 giờ 25 phút. Giờ thực tế còn phụ thuộc các thành phần triều khác và hình dạng bờ.", "A tide table for a beach walk often shows successive lunar high tides about 12 hours 25 minutes apart. Other constituents and coastal geometry shift actual times."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Cải tiến phương pháp phân tích điều hòa số liệu thủy triều.", "Refines harmonic analysis of tidal observations."⟩] }]
  confusions := [⟨"Đỉnh triều không nhất thiết trùng lúc dòng chảy đảo chiều.", "High water need not coincide with current reversal."⟩]
  selfCheck := [
    { q := ⟨"Tốc độ biến thiên mực nước lớn nhất về độ lớn là bao nhiêu?", "Find the maximum absolute rate of sea-level change."⟩, a := ⟨"$\\max\\lvert\\dot\\eta\\rvert=\\frac{2\\pi A}T\\approx0.759\\,\\mathrm{m/h}$", "$\\max\\lvert\\dot\\eta\\rvert=\\frac{2\\pi A}T\\approx0.759\\,\\mathrm{m/h}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\eta(T/4)=A\\cos(\\pi/2)=0$", "$\\eta(T/4)=A\\cos(\\pi/2)=0$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị η (m) theo t (h) trên miền từ 0 tới 25.", "Graph of η (m) against t (h) over the interval from 0 to 25."⟩
    altLong := ⟨"Tách mực biển thành các dao động điều hòa. Giữ thành phần bán nhật triều chính của Mặt Trăng và chọn gốc thời gian tại đỉnh.", "Decompose sea level into harmonic constituents. Retain the principal lunar semidiurnal constituent and set time zero at a crest."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $t=6.21\\,\\mathrm h$.", "Vary the input and check your prediction at $t=6.21\\,\\mathrm h$."⟩
    labels := [⟨"first", ⟨"t (h)", "t (h)"⟩⟩, ⟨"result", ⟨"η (m)", "η (m)"⟩⟩]
  }
}
end Knowledge.Data.ThuyTrieuVaDongBien
