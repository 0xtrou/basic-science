import Knowledge.Basic
namespace Knowledge.Data.HieuUngDuongHam
open Knowledge

def facts : List Fact := [
  { id := "hieu-ung-duong-ham-model-0", concept := "xuyen-ham", statement := ⟨"Trong miền V lớn hơn E, nghiệm suy giảm có dạng ψ∝exp(−κx), với κ=√(2m(V−E))/ħ. Bình phương biên độ cho hệ số suy giảm exp(−2κL).", "In a region with V above E, the decaying solution is ψ∝exp(−κx), where κ=√(2m(V−E))/ħ. Squaring the amplitude gives attenuation exp(−2κL)."⟩ }]

def lesson : Option Lesson := some {
  slug := "hieu-ung-duong-ham"
  description := ⟨"Xét suy giảm trong hàng rào thế. Đại lượng I/I₀ biến đổi ra sao theo κL?", "Explore evanescence in a potential barrier. How does I/I₀ vary with κL?"⟩
  lead := ⟨"Xét suy giảm trong hàng rào thế. Đại lượng I/I₀ biến đổi ra sao theo κL?", "Explore evanescence in a potential barrier. How does I/I₀ vary with κL?"⟩
  concepts := ["xuyen-ham"]
  core := [
    ⟨"Trong miền V lớn hơn E, nghiệm suy giảm có dạng ψ∝exp(−κx), với κ=√(2m(V−E))/ħ. Bình phương biên độ cho hệ số suy giảm exp(−2κL).", "In a region with V above E, the decaying solution is ψ∝exp(−κx), where κ=√(2m(V−E))/ħ. Squaring the amplitude gives attenuation exp(−2κL)."⟩,
    ⟨"κL=1 → I/I₀≈0.1353", "κL=1 → I/I₀≈0.1353"⟩,
    ⟨"Đây là mật độ tương đối của thành phần suy giảm. Hệ số truyền chính xác đòi hỏi ghép nghiệm ở cả hai biên.", "This is relative density for the decaying component. Exact transmission requires matching solutions at both boundaries."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔI/I₀/ΔκL trên toàn miền bằng (0.000335463 − (1)) / (4 − (0)) ≈ -0.249916.", "The average rate of change ΔI/I₀/ΔκL over the full interval is (0.000335463 − (1)) / (4 − (0)) ≈ -0.249916."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại κL = 1 cho 0.750084. Sai lệch của mô hình so với đường cát tuyến là 0.135335 − (0.750084) ≈ -0.61475.", "Linear interpolation between the endpoints at κL = 1 predicts 0.750084. The residual from the secant line is 0.135335 − (0.750084) ≈ -0.61475."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính I/I₀ khi κL = 1.", "Find I/I₀ for κL = 1."⟩, a := ⟨"κL=1 → I/I₀≈0.1353", "κL=1 → I/I₀≈0.1353"⟩ },
    { q := ⟨"Khi κL tăng từ 0 đến 4, độ biến thiên của I/I₀ bằng bao nhiêu?", "As κL changes from 0 to 4, what is the net change in I/I₀?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 0.00033546 − (1) ≈ -0.99966", "Subtract the initial value from the final value: 0.00033546 − (1) ≈ -0.99966"⟩ }]
  scene := {
    alt := ⟨"Đồ thị I/I₀ theo κL trên miền từ 0 tới 4.", "Graph of I/I₀ against κL over the interval from 0 to 4."⟩
    altLong := ⟨"Trong miền V lớn hơn E, nghiệm suy giảm có dạng ψ∝exp(−κx), với κ=√(2m(V−E))/ħ. Bình phương biên độ cho hệ số suy giảm exp(−2κL).", "In a region with V above E, the decaying solution is ψ∝exp(−κx), where κ=√(2m(V−E))/ħ. Squaring the amplitude gives attenuation exp(−2κL)."⟩
    caption := ⟨"Thay đổi κL và so sánh với điểm chuẩn κL=1 → I/I₀≈0.1353.", "Vary κL and compare with the reference point κL=1 → I/I₀≈0.1353."⟩
    labels := [⟨"first", ⟨"κL", "κL"⟩⟩, ⟨"result", ⟨"I/I₀", "I/I₀"⟩⟩]
  }
}
end Knowledge.Data.HieuUngDuongHam
