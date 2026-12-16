import Knowledge.Basic
namespace Knowledge.Data.ThienNhienVietNam
open Knowledge

def facts : List Fact := [
  { id := "gio-mua-model-0", concept := "nhiet-dung-bien", statement := ⟨"Đất và biển nóng lên khác nhau. Nếu lớp nước trộn đều sâu H hấp thụ 100 MJ/m², với nhiệt dung thể tích 4,1 MJ/(m³·K), ta có ΔT=100/(4,1H).", "Land and sea heat at different rates. A mixed water layer of depth H absorbing 100 MJ/m² with volumetric heat capacity 4.1 MJ/(m³·K) warms by ΔT=100/(4.1H)."⟩ },
  { id := "gio-mua-model-1", concept := "gio-mua", statement := ⟨"Tương phản nhiệt góp phần tạo chênh áp theo mùa. Mô hình không giải chuyển động quay, đối lưu ẩm hay hoàn lưu khí quyển.", "Thermal contrasts contribute to seasonal pressure gradients. This model omits rotation, moist convection and atmospheric circulation."⟩ }]

def lesson : Option Lesson := some {
  slug := "gio-mua"
  description := ⟨"Xét nhiệt dung và gió mùa. Đại lượng ΔT (K) biến đổi ra sao theo H (m)?", "Explore heat capacity and monsoons. How does ΔT (K) vary with H (m)?"⟩
  lead := ⟨"Xét nhiệt dung và gió mùa. Đại lượng ΔT (K) biến đổi ra sao theo H (m)?", "Explore heat capacity and monsoons. How does ΔT (K) vary with H (m)?"⟩
  concepts := ["nhiet-dung-bien", "gio-mua"]
  core := [
    ⟨"Đất và biển nóng lên khác nhau. Nếu lớp nước trộn đều sâu H hấp thụ 100 MJ/m², với nhiệt dung thể tích 4,1 MJ/(m³·K), ta có ΔT=100/(4,1H).", "Land and sea heat at different rates. A mixed water layer of depth H absorbing 100 MJ/m² with volumetric heat capacity 4.1 MJ/(m³·K) warms by ΔT=100/(4.1H)."⟩,
    ⟨"H=10 m → ΔT≈2.44 K", "H=10 m → ΔT≈2.44 K"⟩,
    ⟨"Tương phản nhiệt góp phần tạo chênh áp theo mùa. Mô hình không giải chuyển động quay, đối lưu ẩm hay hoàn lưu khí quyển.", "Thermal contrasts contribute to seasonal pressure gradients. This model omits rotation, moist convection and atmospheric circulation."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔΔT (K)/ΔH (m) trên toàn miền bằng (0.487805 − (24.3902)) / (50 − (1)) ≈ -0.487805.", "The average rate of change ΔΔT (K)/ΔH (m) over the full interval is (0.487805 − (24.3902)) / (50 − (1)) ≈ -0.487805."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại H (m) = 10 cho 20. Sai lệch của mô hình so với đường cát tuyến là 2.43902 − (20) ≈ -17.561.", "Linear interpolation between the endpoints at H (m) = 10 predicts 20. The residual from the secant line is 2.43902 − (20) ≈ -17.561."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính ΔT (K) khi H (m) = 10.", "Find ΔT (K) for H (m) = 10."⟩, a := ⟨"H=10 m → ΔT≈2.44 K", "H=10 m → ΔT≈2.44 K"⟩ },
    { q := ⟨"Khi H (m) tăng từ 1 đến 50, độ biến thiên của ΔT (K) bằng bao nhiêu?", "As H (m) changes from 1 to 50, what is the net change in ΔT (K)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 0.4878 − (24.39) ≈ -23.902", "Subtract the initial value from the final value: 0.4878 − (24.39) ≈ -23.902"⟩ }]
  scene := {
    alt := ⟨"Đồ thị ΔT (K) theo H (m) trên miền từ 1 tới 50.", "Graph of ΔT (K) against H (m) over the interval from 1 to 50."⟩
    altLong := ⟨"Đất và biển nóng lên khác nhau. Nếu lớp nước trộn đều sâu H hấp thụ 100 MJ/m², với nhiệt dung thể tích 4,1 MJ/(m³·K), ta có ΔT=100/(4,1H).", "Land and sea heat at different rates. A mixed water layer of depth H absorbing 100 MJ/m² with volumetric heat capacity 4.1 MJ/(m³·K) warms by ΔT=100/(4.1H)."⟩
    caption := ⟨"Thay đổi H (m) và so sánh với điểm chuẩn H=10 m → ΔT≈2.44 K.", "Vary H (m) and compare with the reference point H=10 m → ΔT≈2.44 K."⟩
    labels := [⟨"first", ⟨"H (m)", "H (m)"⟩⟩, ⟨"result", ⟨"ΔT (K)", "ΔT (K)"⟩⟩]
  }
}
end Knowledge.Data.ThienNhienVietNam
