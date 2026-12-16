import Knowledge.Basic
namespace Knowledge.Data.ThuyTrieuVaDongBien
open Knowledge

def facts : List Fact := [
  { id := "thuy-trieu-va-dong-bien-model-0", concept := "thuy-trieu", statement := ⟨"Xấp xỉ mực nước bằng một thành phần bán nhật triều M₂ có chu kỳ 12,42 giờ. Chọn đỉnh triều tại t=0 và biên độ 1,5 m cho η=1,5 cos(2πt/12,42).", "Approximate sea level by the M₂ semidiurnal constituent with period 12.42 hours. A crest at t=0 and amplitude 1.5 m give η=1.5 cos(2πt/12.42)."⟩ },
  { id := "thuy-trieu-va-dong-bien-model-1", concept := "dong-bien", statement := ⟨"Dòng triều có pha riêng. Dự báo thực cần nhiều thành phần, địa hình đáy và tác động thời tiết.", "Tidal current has its own phase. Actual predictions require multiple constituents, bathymetry and weather effects."⟩ }]

def lesson : Option Lesson := some {
  slug := "thuy-trieu-va-dong-bien"
  description := ⟨"Xét phân tích điều hòa thủy triều. Đại lượng η (m) biến đổi ra sao theo t (h)?", "Explore tidal harmonic analysis. How does η (m) vary with t (h)?"⟩
  lead := ⟨"Xét phân tích điều hòa thủy triều. Đại lượng η (m) biến đổi ra sao theo t (h)?", "Explore tidal harmonic analysis. How does η (m) vary with t (h)?"⟩
  concepts := ["thuy-trieu", "dong-bien"]
  core := [
    ⟨"Xấp xỉ mực nước bằng một thành phần bán nhật triều M₂ có chu kỳ 12,42 giờ. Chọn đỉnh triều tại t=0 và biên độ 1,5 m cho η=1,5 cos(2πt/12,42).", "Approximate sea level by the M₂ semidiurnal constituent with period 12.42 hours. A crest at t=0 and amplitude 1.5 m give η=1.5 cos(2πt/12.42)."⟩,
    ⟨"t=6.21 h → η=−1.5 m", "t=6.21 h → η=−1.5 m"⟩,
    ⟨"Dòng triều có pha riêng. Dự báo thực cần nhiều thành phần, địa hình đáy và tác động thời tiết.", "Tidal current has its own phase. Actual predictions require multiple constituents, bathymetry and weather effects."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình Δη (m)/Δt (h) trên toàn miền bằng (1.49509 − (1.5)) / (25 − (0)) ≈ -0.000196445.", "The average rate of change Δη (m)/Δt (h) over the full interval is (1.49509 − (1.5)) / (25 − (0)) ≈ -0.000196445."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại t (h) = 6.21 cho 1.49878. Sai lệch của mô hình so với đường cát tuyến là -1.5 − (1.49878) ≈ -2.9988.", "Linear interpolation between the endpoints at t (h) = 6.21 predicts 1.49878. The residual from the secant line is -1.5 − (1.49878) ≈ -2.9988."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính η (m) khi t (h) = 6.21.", "Find η (m) for t (h) = 6.21."⟩, a := ⟨"t=6.21 h → η=−1.5 m", "t=6.21 h → η=−1.5 m"⟩ },
    { q := ⟨"Khi t (h) tăng từ 0 đến 25, độ biến thiên của η (m) bằng bao nhiêu?", "As t (h) changes from 0 to 25, what is the net change in η (m)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 1.4951 − (1.5) ≈ -0.0049111", "Subtract the initial value from the final value: 1.4951 − (1.5) ≈ -0.0049111"⟩ }]
  scene := {
    alt := ⟨"Đồ thị η (m) theo t (h) trên miền từ 0 tới 25.", "Graph of η (m) against t (h) over the interval from 0 to 25."⟩
    altLong := ⟨"Xấp xỉ mực nước bằng một thành phần bán nhật triều M₂ có chu kỳ 12,42 giờ. Chọn đỉnh triều tại t=0 và biên độ 1,5 m cho η=1,5 cos(2πt/12,42).", "Approximate sea level by the M₂ semidiurnal constituent with period 12.42 hours. A crest at t=0 and amplitude 1.5 m give η=1.5 cos(2πt/12.42)."⟩
    caption := ⟨"Thay đổi t (h) và so sánh với điểm chuẩn t=6.21 h → η=−1.5 m.", "Vary t (h) and compare with the reference point t=6.21 h → η=−1.5 m."⟩
    labels := [⟨"first", ⟨"t (h)", "t (h)"⟩⟩, ⟨"result", ⟨"η (m)", "η (m)"⟩⟩]
  }
}
end Knowledge.Data.ThuyTrieuVaDongBien
