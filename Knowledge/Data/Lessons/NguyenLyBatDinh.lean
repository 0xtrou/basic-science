import Knowledge.Basic
namespace Knowledge.Data.NguyenLyBatDinh
open Knowledge

def facts : List Fact := [
  { id := "nguyen-ly-bat-dinh-model-0", concept := "nguyen-ly-bat-dinh", statement := ⟨"Từ giao hoán tử [x,p]=iħ suy ra ΔxΔp≥ħ/2. Với Δx tính bằng nm, cận dưới của độ lệch chuẩn động lượng theo đơn vị ħ/nm là 1/(2Δx).", "The commutator [x,p]=iħ implies ΔxΔp≥ħ/2. With Δx in nm the lower bound on momentum standard deviation in units of ħ/nm is 1/(2Δx)."⟩ }]

def lesson : Option Lesson := some {
  slug := "nguyen-ly-bat-dinh"
  description := ⟨"Xét bất định và gói sóng. Đại lượng Δp min (ħ/nm) biến đổi ra sao theo Δx (nm)?", "Explore uncertainty and wave packets. How does Δp min (ħ/nm) vary with Δx (nm)?"⟩
  lead := ⟨"Xét bất định và gói sóng. Đại lượng Δp min (ħ/nm) biến đổi ra sao theo Δx (nm)?", "Explore uncertainty and wave packets. How does Δp min (ħ/nm) vary with Δx (nm)?"⟩
  concepts := ["nguyen-ly-bat-dinh"]
  core := [
    ⟨"Từ giao hoán tử [x,p]=iħ suy ra ΔxΔp≥ħ/2. Với Δx tính bằng nm, cận dưới của độ lệch chuẩn động lượng theo đơn vị ħ/nm là 1/(2Δx).", "The commutator [x,p]=iħ implies ΔxΔp≥ħ/2. With Δx in nm the lower bound on momentum standard deviation in units of ħ/nm is 1/(2Δx)."⟩,
    ⟨"Δx=1 nm → Δp min=0.5 ħ/nm", "Δx=1 nm → Δp min=0.5 ħ/nm"⟩,
    ⟨"Đồ thị biểu diễn cận dưới, không phải giá trị của mọi trạng thái. Gói Gauss không có tương quan vị trí và động lượng đạt dấu bằng.", "The graph shows a lower bound, not every state’s value. A Gaussian packet with no position–momentum covariance attains equality."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔΔp min (ħ/nm)/ΔΔx (nm) trên toàn miền bằng (0.1 − (5)) / (5 − (0.1)) ≈ -1.", "The average rate of change ΔΔp min (ħ/nm)/ΔΔx (nm) over the full interval is (0.1 − (5)) / (5 − (0.1)) ≈ -1."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại Δx (nm) = 1 cho 4.1. Sai lệch của mô hình so với đường cát tuyến là 0.5 − (4.1) ≈ -3.6.", "Linear interpolation between the endpoints at Δx (nm) = 1 predicts 4.1. The residual from the secant line is 0.5 − (4.1) ≈ -3.6."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính Δp min (ħ/nm) khi Δx (nm) = 1.", "Find Δp min (ħ/nm) for Δx (nm) = 1."⟩, a := ⟨"Δx=1 nm → Δp min=0.5 ħ/nm", "Δx=1 nm → Δp min=0.5 ħ/nm"⟩ },
    { q := ⟨"Khi Δx (nm) tăng từ 0.1 đến 5, độ biến thiên của Δp min (ħ/nm) bằng bao nhiêu?", "As Δx (nm) changes from 0.1 to 5, what is the net change in Δp min (ħ/nm)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 0.1 − (5) ≈ -4.9", "Subtract the initial value from the final value: 0.1 − (5) ≈ -4.9"⟩ }]
  scene := {
    alt := ⟨"Đồ thị Δp min (ħ/nm) theo Δx (nm) trên miền từ 0.1 tới 5.", "Graph of Δp min (ħ/nm) against Δx (nm) over the interval from 0.1 to 5."⟩
    altLong := ⟨"Từ giao hoán tử [x,p]=iħ suy ra ΔxΔp≥ħ/2. Với Δx tính bằng nm, cận dưới của độ lệch chuẩn động lượng theo đơn vị ħ/nm là 1/(2Δx).", "The commutator [x,p]=iħ implies ΔxΔp≥ħ/2. With Δx in nm the lower bound on momentum standard deviation in units of ħ/nm is 1/(2Δx)."⟩
    caption := ⟨"Thay đổi Δx (nm) và so sánh với điểm chuẩn Δx=1 nm → Δp min=0.5 ħ/nm.", "Vary Δx (nm) and compare with the reference point Δx=1 nm → Δp min=0.5 ħ/nm."⟩
    labels := [⟨"first", ⟨"Δx (nm)", "Δx (nm)"⟩⟩, ⟨"result", ⟨"Δp min (ħ/nm)", "Δp min (ħ/nm)"⟩⟩]
  }
}
end Knowledge.Data.NguyenLyBatDinh
