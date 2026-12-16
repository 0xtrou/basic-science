import Knowledge.Basic
namespace Knowledge.Data.DanSoVaDoThi
open Knowledge

def facts : List Fact := [
  { id := "dan-so-va-do-thi-model-0", concept := "dan-so", statement := ⟨"Khi tài nguyên hữu hạn, tốc độ tăng trưởng trên mỗi cá thể có thể giảm tuyến tính theo mật độ. Với dN/dt=0,06N(1−N/1000) và N₀=100, nghiệm là N=1000/(1+9 exp(−0,06t)).", "Under limited resources per capita growth can decline linearly with density. For dN/dt=0.06N(1−N/1000) and N₀=100 the solution is N=1000/(1+9 exp(−0.06t))."⟩ },
  { id := "dan-so-va-do-thi-model-1", concept := "do-thi-hoa", statement := ⟨"Tốc độ tăng tuyệt đối cực đại khi N=500. Sức chứa biến đổi theo môi trường nên đây không phải dự báo dân số.", "Absolute growth peaks at N=500. Carrying capacity varies with conditions, so this is not a population forecast."⟩ }]

def lesson : Option Lesson := some {
  slug := "dan-so-va-do-thi"
  description := ⟨"Xét động lực học quần thể. Đại lượng N biến đổi ra sao theo t (yr)?", "Explore population dynamics. How does N vary with t (yr)?"⟩
  lead := ⟨"Xét động lực học quần thể. Đại lượng N biến đổi ra sao theo t (yr)?", "Explore population dynamics. How does N vary with t (yr)?"⟩
  concepts := ["dan-so", "do-thi-hoa"]
  core := [
    ⟨"Khi tài nguyên hữu hạn, tốc độ tăng trưởng trên mỗi cá thể có thể giảm tuyến tính theo mật độ. Với dN/dt=0,06N(1−N/1000) và N₀=100, nghiệm là N=1000/(1+9 exp(−0,06t)).", "Under limited resources per capita growth can decline linearly with density. For dN/dt=0.06N(1−N/1000) and N₀=100 the solution is N=1000/(1+9 exp(−0.06t))."⟩,
    ⟨"t=50 yr → N≈690.57", "t=50 yr → N≈690.57"⟩,
    ⟨"Tốc độ tăng tuyệt đối cực đại khi N=500. Sức chứa biến đổi theo môi trường nên đây không phải dự báo dân số.", "Absolute growth peaks at N=500. Carrying capacity varies with conditions, so this is not a population forecast."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔN/Δt (yr) trên toàn miền bằng (978.178 − (100)) / (100 − (0)) ≈ 8.78178.", "The average rate of change ΔN/Δt (yr) over the full interval is (978.178 − (100)) / (100 − (0)) ≈ 8.78178."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại t (yr) = 50 cho 539.089. Sai lệch của mô hình so với đường cát tuyến là 690.568 − (539.089) ≈ 151.48.", "Linear interpolation between the endpoints at t (yr) = 50 predicts 539.089. The residual from the secant line is 690.568 − (539.089) ≈ 151.48."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính N khi t (yr) = 50.", "Find N for t (yr) = 50."⟩, a := ⟨"t=50 yr → N≈690.57", "t=50 yr → N≈690.57"⟩ },
    { q := ⟨"Khi t (yr) tăng từ 0 đến 100, độ biến thiên của N bằng bao nhiêu?", "As t (yr) changes from 0 to 100, what is the net change in N?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 978.18 − (100) ≈ 878.18", "Subtract the initial value from the final value: 978.18 − (100) ≈ 878.18"⟩ }]
  scene := {
    alt := ⟨"Đồ thị N theo t (yr) trên miền từ 0 tới 100.", "Graph of N against t (yr) over the interval from 0 to 100."⟩
    altLong := ⟨"Khi tài nguyên hữu hạn, tốc độ tăng trưởng trên mỗi cá thể có thể giảm tuyến tính theo mật độ. Với dN/dt=0,06N(1−N/1000) và N₀=100, nghiệm là N=1000/(1+9 exp(−0,06t)).", "Under limited resources per capita growth can decline linearly with density. For dN/dt=0.06N(1−N/1000) and N₀=100 the solution is N=1000/(1+9 exp(−0.06t))."⟩
    caption := ⟨"Thay đổi t (yr) và so sánh với điểm chuẩn t=50 yr → N≈690.57.", "Vary t (yr) and compare with the reference point t=50 yr → N≈690.57."⟩
    labels := [⟨"first", ⟨"t (yr)", "t (yr)"⟩⟩, ⟨"result", ⟨"N", "N"⟩⟩]
  }
}
end Knowledge.Data.DanSoVaDoThi
