import Knowledge.Basic
namespace Knowledge.Data.BienDoiKhiHau
open Knowledge

def facts : List Fact := [
  { id := "bien-doi-khi-hau-model-0", concept := "hieu-ung-nha-kinh", statement := ⟨"Diện tích hứng sáng bằng một phần tư diện tích phát xạ của quả cầu. Cân bằng bức xạ cho σT⁴=1361(1−α)/4 với α là suất phản chiếu và σ là hằng số Stefan–Boltzmann.", "A sphere intercepts sunlight over one quarter of its emitting area. Radiative balance gives σT⁴=1361(1−α)/4 with albedo α and Stefan–Boltzmann constant σ."⟩ },
  { id := "bien-doi-khi-hau-model-1", concept := "tai-nguyen", statement := ⟨"Đây là nhiệt độ phát xạ hiệu dụng. Khí quyển hấp thụ và phát lại hồng ngoại làm nhiệt độ bề mặt khác giá trị này.", "This is effective emission temperature. Atmospheric infrared absorption and re-emission shift surface temperature away from it."⟩ }]

def lesson : Option Lesson := some {
  slug := "bien-doi-khi-hau"
  description := ⟨"Xét cân bằng năng lượng hành tinh. Đại lượng T (K) biến đổi ra sao theo α?", "Explore planetary energy balance. How does T (K) vary with α?"⟩
  lead := ⟨"Xét cân bằng năng lượng hành tinh. Đại lượng T (K) biến đổi ra sao theo α?", "Explore planetary energy balance. How does T (K) vary with α?"⟩
  concepts := ["hieu-ung-nha-kinh", "tai-nguyen"]
  core := [
    ⟨"Diện tích hứng sáng bằng một phần tư diện tích phát xạ của quả cầu. Cân bằng bức xạ cho σT⁴=1361(1−α)/4 với α là suất phản chiếu và σ là hằng số Stefan–Boltzmann.", "A sphere intercepts sunlight over one quarter of its emitting area. Radiative balance gives σT⁴=1361(1−α)/4 with albedo α and Stefan–Boltzmann constant σ."⟩,
    ⟨"α=0.30 → T≈255 K", "α=0.30 → T≈255 K"⟩,
    ⟨"Đây là nhiệt độ phát xạ hiệu dụng. Khí quyển hấp thụ và phát lại hồng ngoại làm nhiệt độ bề mặt khác giá trị này.", "This is effective emission temperature. Atmospheric infrared absorption and re-emission shift surface temperature away from it."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔT (K)/Δα trên toàn miền bằng (156.512 − (278.321)) / (0.9 − (0)) ≈ -135.344.", "The average rate of change ΔT (K)/Δα over the full interval is (156.512 − (278.321)) / (0.9 − (0)) ≈ -135.344."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại α = 0.3 cho 237.718. Sai lệch của mô hình so với đường cát tuyến là 254.578 − (237.718) ≈ 16.86.", "Linear interpolation between the endpoints at α = 0.3 predicts 237.718. The residual from the secant line is 254.578 − (237.718) ≈ 16.86."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính T (K) khi α = 0.3.", "Find T (K) for α = 0.3."⟩, a := ⟨"α=0.30 → T≈255 K", "α=0.30 → T≈255 K"⟩ },
    { q := ⟨"Khi α tăng từ 0 đến 0.9, độ biến thiên của T (K) bằng bao nhiêu?", "As α changes from 0 to 0.9, what is the net change in T (K)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 156.51 − (278.32) ≈ -121.81", "Subtract the initial value from the final value: 156.51 − (278.32) ≈ -121.81"⟩ }]
  scene := {
    alt := ⟨"Đồ thị T (K) theo α trên miền từ 0 tới 0.9.", "Graph of T (K) against α over the interval from 0 to 0.9."⟩
    altLong := ⟨"Diện tích hứng sáng bằng một phần tư diện tích phát xạ của quả cầu. Cân bằng bức xạ cho σT⁴=1361(1−α)/4 với α là suất phản chiếu và σ là hằng số Stefan–Boltzmann.", "A sphere intercepts sunlight over one quarter of its emitting area. Radiative balance gives σT⁴=1361(1−α)/4 with albedo α and Stefan–Boltzmann constant σ."⟩
    caption := ⟨"Thay đổi α và so sánh với điểm chuẩn α=0.30 → T≈255 K.", "Vary α and compare with the reference point α=0.30 → T≈255 K."⟩
    labels := [⟨"first", ⟨"α", "α"⟩⟩, ⟨"result", ⟨"T (K)", "T (K)"⟩⟩]
  }
}
end Knowledge.Data.BienDoiKhiHau
