import Knowledge.Basic
namespace Knowledge.Data.DoLuongVaDonVi
open Knowledge

def facts : List Fact := [
  { id := "bat-dinh-do-model-0", concept := "do-luong", statement := ⟨"Với z=X−Y, phương sai là Var X+Var Y−2Cov(X,Y). Khi hai phép đo độc lập và uᵧ=3 m, độ không đảm bảo chuẩn u=√(uₓ²+9) theo mét.", "For z=X−Y the variance is Var X+Var Y−2Cov(X,Y). Independent measurements with uᵧ=3 m give standard uncertainty u=√(uₓ²+9) in metres."⟩ }]

def lesson : Option Lesson := some {
  slug := "bat-dinh-do"
  description := ⟨"Xét lan truyền độ không đảm bảo đo. Đại lượng u (m) biến đổi ra sao theo uₓ (m)?", "Explore propagation of measurement uncertainty. How does u (m) vary with uₓ (m)?"⟩
  lead := ⟨"Xét lan truyền độ không đảm bảo đo. Đại lượng u (m) biến đổi ra sao theo uₓ (m)?", "Explore propagation of measurement uncertainty. How does u (m) vary with uₓ (m)?"⟩
  concepts := ["do-luong"]
  core := [
    ⟨"Với z=X−Y, phương sai là Var X+Var Y−2Cov(X,Y). Khi hai phép đo độc lập và uᵧ=3 m, độ không đảm bảo chuẩn u=√(uₓ²+9) theo mét.", "For z=X−Y the variance is Var X+Var Y−2Cov(X,Y). Independent measurements with uᵧ=3 m give standard uncertainty u=√(uₓ²+9) in metres."⟩,
    ⟨"uₓ=4 m → u=5 m", "uₓ=4 m → u=5 m"⟩,
    ⟨"Sai số hiệu chuẩn chung có thể triệt tiêu trong hiệu. Bỏ hiệp phương sai khi hai phép đo tương quan sẽ làm sai kết quả.", "Shared calibration offsets can cancel in a difference. Ignoring covariance for correlated readings changes the result."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình Δu (m)/Δuₓ (m) trên toàn miền bằng (10.4403 − (3)) / (10 − (0)) ≈ 0.744031.", "The average rate of change Δu (m)/Δuₓ (m) over the full interval is (10.4403 − (3)) / (10 − (0)) ≈ 0.744031."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại uₓ (m) = 4 cho 5.97612. Sai lệch của mô hình so với đường cát tuyến là 5 − (5.97612) ≈ -0.97612.", "Linear interpolation between the endpoints at uₓ (m) = 4 predicts 5.97612. The residual from the secant line is 5 − (5.97612) ≈ -0.97612."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính u (m) khi uₓ (m) = 4.", "Find u (m) for uₓ (m) = 4."⟩, a := ⟨"uₓ=4 m → u=5 m", "uₓ=4 m → u=5 m"⟩ },
    { q := ⟨"Khi uₓ (m) tăng từ 0 đến 10, độ biến thiên của u (m) bằng bao nhiêu?", "As uₓ (m) changes from 0 to 10, what is the net change in u (m)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 10.44 − (3) ≈ 7.4403", "Subtract the initial value from the final value: 10.44 − (3) ≈ 7.4403"⟩ }]
  scene := {
    alt := ⟨"Đồ thị u (m) theo uₓ (m) trên miền từ 0 tới 10.", "Graph of u (m) against uₓ (m) over the interval from 0 to 10."⟩
    altLong := ⟨"Với z=X−Y, phương sai là Var X+Var Y−2Cov(X,Y). Khi hai phép đo độc lập và uᵧ=3 m, độ không đảm bảo chuẩn u=√(uₓ²+9) theo mét.", "For z=X−Y the variance is Var X+Var Y−2Cov(X,Y). Independent measurements with uᵧ=3 m give standard uncertainty u=√(uₓ²+9) in metres."⟩
    caption := ⟨"Thay đổi uₓ (m) và so sánh với điểm chuẩn uₓ=4 m → u=5 m.", "Vary uₓ (m) and compare with the reference point uₓ=4 m → u=5 m."⟩
    labels := [⟨"first", ⟨"uₓ (m)", "uₓ (m)"⟩⟩, ⟨"result", ⟨"u (m)", "u (m)"⟩⟩]
  }
}
end Knowledge.Data.DoLuongVaDonVi
