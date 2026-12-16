import Knowledge.Basic
namespace Knowledge.Data.TraiDatTuQuay
open Knowledge

def facts : List Fact := [
  { id := "trai-dat-tu-quay-model-0", concept := "trai-dat-tu-quay", statement := ⟨"Ngày Mặt Trời trung bình ứng với góc 360° trong 24 giờ. Hai kinh tuyến lệch Δλ về phía đông có độ lệch giờ Mặt Trời trung bình Δt=Δλ/15.", "A mean solar day spans 360° in 24 hours. For an eastward longitude difference Δλ, the mean solar time offset is Δt=Δλ/15."⟩ },
  { id := "trai-dat-tu-quay-model-1", concept := "mui-gio", statement := ⟨"Ngày sao ngắn hơn vì Trái Đất còn chuyển động trên quỹ đạo. Giờ đồng hồ địa phương có thể khác giờ Mặt Trời.", "A sidereal day is shorter because Earth also advances in its orbit. Local clock time may differ from solar time."⟩ }]

def lesson : Option Lesson := some {
  slug := "trai-dat-tu-quay"
  description := ⟨"Xét tốc độ góc và thời gian mặt trời. Đại lượng Δt (h) biến đổi ra sao theo Δλ (°)?", "Explore angular velocity and solar time. How does Δt (h) vary with Δλ (°)?"⟩
  lead := ⟨"Xét tốc độ góc và thời gian mặt trời. Đại lượng Δt (h) biến đổi ra sao theo Δλ (°)?", "Explore angular velocity and solar time. How does Δt (h) vary with Δλ (°)?"⟩
  concepts := ["trai-dat-tu-quay", "mui-gio"]
  core := [
    ⟨"Ngày Mặt Trời trung bình ứng với góc 360° trong 24 giờ. Hai kinh tuyến lệch Δλ về phía đông có độ lệch giờ Mặt Trời trung bình Δt=Δλ/15.", "A mean solar day spans 360° in 24 hours. For an eastward longitude difference Δλ, the mean solar time offset is Δt=Δλ/15."⟩,
    ⟨"Δλ=45° → Δt=3 h", "Δλ=45° → Δt=3 h"⟩,
    ⟨"Ngày sao ngắn hơn vì Trái Đất còn chuyển động trên quỹ đạo. Giờ đồng hồ địa phương có thể khác giờ Mặt Trời.", "A sidereal day is shorter because Earth also advances in its orbit. Local clock time may differ from solar time."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔΔt (h)/ΔΔλ (°) trên toàn miền bằng (12 − (-12)) / (180 − (-180)) ≈ 0.0666667.", "The average rate of change ΔΔt (h)/ΔΔλ (°) over the full interval is (12 − (-12)) / (180 − (-180)) ≈ 0.0666667."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại Δλ (°) = 45 cho 3. Sai lệch của mô hình so với đường cát tuyến là 3 − (3) ≈ 0.", "Linear interpolation between the endpoints at Δλ (°) = 45 predicts 3. The residual from the secant line is 3 − (3) ≈ 0."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính Δt (h) khi Δλ (°) = 45.", "Find Δt (h) for Δλ (°) = 45."⟩, a := ⟨"Δλ=45° → Δt=3 h", "Δλ=45° → Δt=3 h"⟩ },
    { q := ⟨"Khi Δλ (°) tăng từ -180 đến 180, độ biến thiên của Δt (h) bằng bao nhiêu?", "As Δλ (°) changes from -180 to 180, what is the net change in Δt (h)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 12 − (-12) ≈ 24", "Subtract the initial value from the final value: 12 − (-12) ≈ 24"⟩ }]
  scene := {
    alt := ⟨"Đồ thị Δt (h) theo Δλ (°) trên miền từ -180 tới 180.", "Graph of Δt (h) against Δλ (°) over the interval from -180 to 180."⟩
    altLong := ⟨"Ngày Mặt Trời trung bình ứng với góc 360° trong 24 giờ. Hai kinh tuyến lệch Δλ về phía đông có độ lệch giờ Mặt Trời trung bình Δt=Δλ/15.", "A mean solar day spans 360° in 24 hours. For an eastward longitude difference Δλ, the mean solar time offset is Δt=Δλ/15."⟩
    caption := ⟨"Thay đổi Δλ (°) và so sánh với điểm chuẩn Δλ=45° → Δt=3 h.", "Vary Δλ (°) and compare with the reference point Δλ=45° → Δt=3 h."⟩
    labels := [⟨"first", ⟨"Δλ (°)", "Δλ (°)"⟩⟩, ⟨"result", ⟨"Δt (h)", "Δt (h)"⟩⟩]
  }
}
end Knowledge.Data.TraiDatTuQuay
