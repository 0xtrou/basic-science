import Knowledge.Basic
namespace Knowledge.Data.PhanTram
open Knowledge

def facts : List Fact := [
  { id := "tich-phan-model-0", concept := "tich-phan", statement := ⟨"Chia [0,1] thành n khoảng đều. Với f(t)=t², tổng phải là S=Σk²/n³ với k từ 1 tới n. Dùng công thức tổng bình phương được S=(n+1)(2n+1)/(6n²).", "Partition [0,1] into n equal intervals. For f(t)=t² the right sum is S=Σk²/n³ for k from 1 to n. Summing squares gives S=(n+1)(2n+1)/(6n²)."⟩ }]

def lesson : Option Lesson := some {
  slug := "tich-phan"
  description := ⟨"Xét tích phân và tổng riemann. Đại lượng S biến đổi ra sao theo n?", "Explore integration and riemann sums. How does S vary with n?"⟩
  lead := ⟨"Xét tích phân và tổng riemann. Đại lượng S biến đổi ra sao theo n?", "Explore integration and riemann sums. How does S vary with n?"⟩
  concepts := ["tich-phan"]
  core := [
    ⟨"Chia [0,1] thành n khoảng đều. Với f(t)=t², tổng phải là S=Σk²/n³ với k từ 1 tới n. Dùng công thức tổng bình phương được S=(n+1)(2n+1)/(6n²).", "Partition [0,1] into n equal intervals. For f(t)=t² the right sum is S=Σk²/n³ for k from 1 to n. Summing squares gives S=(n+1)(2n+1)/(6n²)."⟩,
    ⟨"n=4 → S=30/64=0.46875", "n=4 → S=30/64=0.46875"⟩,
    ⟨"Hàm tăng nên tổng phải ước lượng cao. Sai số 1/(2n)+1/(6n²) tiến về 0, cho tích phân 1/3.", "The increasing function makes this an overestimate. The error 1/(2n)+1/(6n²) vanishes, leaving the integral 1/3."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔS/Δn trên toàn miền bằng (0.341713 − (1)) / (60 − (1)) ≈ -0.0111574.", "The average rate of change ΔS/Δn over the full interval is (0.341713 − (1)) / (60 − (1)) ≈ -0.0111574."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại n = 4 cho 0.966528. Sai lệch của mô hình so với đường cát tuyến là 0.46875 − (0.966528) ≈ -0.49778.", "Linear interpolation between the endpoints at n = 4 predicts 0.966528. The residual from the secant line is 0.46875 − (0.966528) ≈ -0.49778."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính S khi n = 4.", "Find S for n = 4."⟩, a := ⟨"n=4 → S=30/64=0.46875", "n=4 → S=30/64=0.46875"⟩ },
    { q := ⟨"Khi n tăng từ 1 đến 60, độ biến thiên của S bằng bao nhiêu?", "As n changes from 1 to 60, what is the net change in S?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 0.34171 − (1) ≈ -0.65829", "Subtract the initial value from the final value: 0.34171 − (1) ≈ -0.65829"⟩ }]
  scene := {
    alt := ⟨"Đồ thị S theo n trên miền từ 1 tới 60.", "Graph of S against n over the interval from 1 to 60."⟩
    altLong := ⟨"Chia [0,1] thành n khoảng đều. Với f(t)=t², tổng phải là S=Σk²/n³ với k từ 1 tới n. Dùng công thức tổng bình phương được S=(n+1)(2n+1)/(6n²).", "Partition [0,1] into n equal intervals. For f(t)=t² the right sum is S=Σk²/n³ for k from 1 to n. Summing squares gives S=(n+1)(2n+1)/(6n²)."⟩
    caption := ⟨"Thay đổi n và so sánh với điểm chuẩn n=4 → S=30/64=0.46875.", "Vary n and compare with the reference point n=4 → S=30/64=0.46875."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"S", "S"⟩⟩]
  }
}
end Knowledge.Data.PhanTram
