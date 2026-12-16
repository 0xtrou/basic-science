import Knowledge.Basic
namespace Knowledge.Data.ObitanVaBangTuanHoan
open Knowledge

def facts : List Fact := [
  { id := "obitan-va-bang-tuan-hoan-model-0", concept := "obitan", statement := ⟨"Với số lượng tử quỹ đạo ℓ, số lượng tử từ nhận 2ℓ+1 giá trị từ −ℓ tới ℓ. Mỗi obitan có hai trạng thái spin nên phân lớp chứa tối đa 2(2ℓ+1) electron.", "For orbital quantum number ℓ the magnetic quantum number has 2ℓ+1 values from −ℓ to ℓ. Each orbital admits two spin states, giving capacity 2(2ℓ+1)."⟩ },
  { id := "obitan-va-bang-tuan-hoan-model-1", concept := "cau-hinh-electron", statement := ⟨"Phải có ℓ nhỏ hơn n. Số trạng thái không cho biết thứ tự điền electron khi có tương tác nhiều hạt.", "The condition ℓ less than n is required. Counting states does not determine filling order in an interacting system."⟩ }]

def lesson : Option Lesson := some {
  slug := "obitan-va-bang-tuan-hoan"
  description := ⟨"Xét suy biến và nguyên lý pauli. Đại lượng Nmax biến đổi ra sao theo ℓ?", "Explore degeneracy and the pauli principle. How does Nmax vary with ℓ?"⟩
  lead := ⟨"Xét suy biến và nguyên lý pauli. Đại lượng Nmax biến đổi ra sao theo ℓ?", "Explore degeneracy and the pauli principle. How does Nmax vary with ℓ?"⟩
  concepts := ["obitan", "cau-hinh-electron"]
  core := [
    ⟨"Với số lượng tử quỹ đạo ℓ, số lượng tử từ nhận 2ℓ+1 giá trị từ −ℓ tới ℓ. Mỗi obitan có hai trạng thái spin nên phân lớp chứa tối đa 2(2ℓ+1) electron.", "For orbital quantum number ℓ the magnetic quantum number has 2ℓ+1 values from −ℓ to ℓ. Each orbital admits two spin states, giving capacity 2(2ℓ+1)."⟩,
    ⟨"ℓ=2 → Nmax=10", "ℓ=2 → Nmax=10"⟩,
    ⟨"Phải có ℓ nhỏ hơn n. Số trạng thái không cho biết thứ tự điền electron khi có tương tác nhiều hạt.", "The condition ℓ less than n is required. Counting states does not determine filling order in an interacting system."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔNmax/Δℓ trên toàn miền bằng (22 − (2)) / (5 − (0)) ≈ 4.", "The average rate of change ΔNmax/Δℓ over the full interval is (22 − (2)) / (5 − (0)) ≈ 4."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại ℓ = 2 cho 10. Sai lệch của mô hình so với đường cát tuyến là 10 − (10) ≈ 0.", "Linear interpolation between the endpoints at ℓ = 2 predicts 10. The residual from the secant line is 10 − (10) ≈ 0."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính Nmax khi ℓ = 2.", "Find Nmax for ℓ = 2."⟩, a := ⟨"ℓ=2 → Nmax=10", "ℓ=2 → Nmax=10"⟩ },
    { q := ⟨"Khi ℓ tăng từ 0 đến 5, độ biến thiên của Nmax bằng bao nhiêu?", "As ℓ changes from 0 to 5, what is the net change in Nmax?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 22 − (2) ≈ 20", "Subtract the initial value from the final value: 22 − (2) ≈ 20"⟩ }]
  scene := {
    alt := ⟨"Đồ thị Nmax theo ℓ trên miền từ 0 tới 5.", "Graph of Nmax against ℓ over the interval from 0 to 5."⟩
    altLong := ⟨"Với số lượng tử quỹ đạo ℓ, số lượng tử từ nhận 2ℓ+1 giá trị từ −ℓ tới ℓ. Mỗi obitan có hai trạng thái spin nên phân lớp chứa tối đa 2(2ℓ+1) electron.", "For orbital quantum number ℓ the magnetic quantum number has 2ℓ+1 values from −ℓ to ℓ. Each orbital admits two spin states, giving capacity 2(2ℓ+1)."⟩
    caption := ⟨"Thay đổi ℓ và so sánh với điểm chuẩn ℓ=2 → Nmax=10.", "Vary ℓ and compare with the reference point ℓ=2 → Nmax=10."⟩
    labels := [⟨"first", ⟨"ℓ", "ℓ"⟩⟩, ⟨"result", ⟨"Nmax", "Nmax"⟩⟩]
  }
}
end Knowledge.Data.ObitanVaBangTuanHoan
