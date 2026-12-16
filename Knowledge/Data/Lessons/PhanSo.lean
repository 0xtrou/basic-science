import Knowledge.Basic
namespace Knowledge.Data.PhanSo
open Knowledge

def facts : List Fact := [
  { id := "dao-ham-model-0", concept := "dao-ham", statement := ⟨"Với f(t)=t², hệ số góc cát tuyến từ 2 đến 2+h là D=(f(2+h)−f(2))/h. Khai triển bình phương cho D=4+h.", "For f(t)=t² the secant slope from 2 to 2+h is D=(f(2+h)−f(2))/h. Expanding the square gives D=4+h."⟩ }]

def lesson : Option Lesson := some {
  slug := "dao-ham"
  description := ⟨"Xét đạo hàm và sai phân. Đại lượng D biến đổi ra sao theo h?", "Explore derivatives and finite differences. How does D vary with h?"⟩
  lead := ⟨"Xét đạo hàm và sai phân. Đại lượng D biến đổi ra sao theo h?", "Explore derivatives and finite differences. How does D vary with h?"⟩
  concepts := ["dao-ham"]
  core := [
    ⟨"Với f(t)=t², hệ số góc cát tuyến từ 2 đến 2+h là D=(f(2+h)−f(2))/h. Khai triển bình phương cho D=4+h.", "For f(t)=t² the secant slope from 2 to 2+h is D=(f(2+h)−f(2))/h. Expanding the square gives D=4+h."⟩,
    ⟨"h=0.5 → D=4.5", "h=0.5 → D=4.5"⟩,
    ⟨"Giới hạn khi h tiến đến 0 là 4. Thế trực tiếp h=0 vào thương ban đầu gây phép chia cho 0.", "The limit as h tends to zero is 4. Substituting zero in the original quotient divides by zero."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔD/Δh trên toàn miền bằng (5 − (4.01)) / (1 − (0.01)) ≈ 1.", "The average rate of change ΔD/Δh over the full interval is (5 − (4.01)) / (1 − (0.01)) ≈ 1."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại h = 0.5 cho 4.5. Sai lệch của mô hình so với đường cát tuyến là 4.5 − (4.5) ≈ 0.", "Linear interpolation between the endpoints at h = 0.5 predicts 4.5. The residual from the secant line is 4.5 − (4.5) ≈ 0."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính D khi h = 0.5.", "Find D for h = 0.5."⟩, a := ⟨"h=0.5 → D=4.5", "h=0.5 → D=4.5"⟩ },
    { q := ⟨"Khi h tăng từ 0.01 đến 1, độ biến thiên của D bằng bao nhiêu?", "As h changes from 0.01 to 1, what is the net change in D?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 5 − (4.01) ≈ 0.99", "Subtract the initial value from the final value: 5 − (4.01) ≈ 0.99"⟩ }]
  scene := {
    alt := ⟨"Đồ thị D theo h trên miền từ 0.01 tới 1.", "Graph of D against h over the interval from 0.01 to 1."⟩
    altLong := ⟨"Với f(t)=t², hệ số góc cát tuyến từ 2 đến 2+h là D=(f(2+h)−f(2))/h. Khai triển bình phương cho D=4+h.", "For f(t)=t² the secant slope from 2 to 2+h is D=(f(2+h)−f(2))/h. Expanding the square gives D=4+h."⟩
    caption := ⟨"Thay đổi h và so sánh với điểm chuẩn h=0.5 → D=4.5.", "Vary h and compare with the reference point h=0.5 → D=4.5."⟩
    labels := [⟨"first", ⟨"h", "h"⟩⟩, ⟨"result", ⟨"D", "D"⟩⟩]
  }
}
end Knowledge.Data.PhanSo
