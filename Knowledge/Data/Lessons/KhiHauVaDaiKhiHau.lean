import Knowledge.Basic
namespace Knowledge.Data.KhiHauVaDaiKhiHau
open Knowledge

def facts : List Fact := [
  { id := "khi-hau-va-dai-khi-hau-model-0", concept := "buc-xa-mat-troi", statement := ⟨"Một diện tích ngang nhận chùm tia có tiết diện hiệu dụng tỉ lệ cos θ với θ đo từ thiên đỉnh. Ngoài khí quyển tại khoảng cách trung bình, F≈1361 cos θ.", "A horizontal area intercepts a beam cross section proportional to cos θ for zenith angle θ. Above the atmosphere at mean distance, F≈1361 cos θ."⟩ },
  { id := "khi-hau-va-dai-khi-hau-model-1", concept := "khi-hau", statement := ⟨"Đới khí hậu còn do vận chuyển nhiệt và ẩm. Không suy trực tiếp nhiệt độ bề mặt từ một giá trị thông lượng.", "Climate zones also reflect heat and moisture transport. A single flux does not determine surface temperature."⟩ }]

def lesson : Option Lesson := some {
  slug := "khi-hau-va-dai-khi-hau"
  description := ⟨"Xét hình học bức xạ và khí hậu. Đại lượng F (W/m²) biến đổi ra sao theo θ (°)?", "Explore radiation geometry and climate. How does F (W/m²) vary with θ (°)?"⟩
  lead := ⟨"Xét hình học bức xạ và khí hậu. Đại lượng F (W/m²) biến đổi ra sao theo θ (°)?", "Explore radiation geometry and climate. How does F (W/m²) vary with θ (°)?"⟩
  concepts := ["buc-xa-mat-troi", "khi-hau"]
  core := [
    ⟨"Một diện tích ngang nhận chùm tia có tiết diện hiệu dụng tỉ lệ cos θ với θ đo từ thiên đỉnh. Ngoài khí quyển tại khoảng cách trung bình, F≈1361 cos θ.", "A horizontal area intercepts a beam cross section proportional to cos θ for zenith angle θ. Above the atmosphere at mean distance, F≈1361 cos θ."⟩,
    ⟨"θ=60° → F=680.5 W/m²", "θ=60° → F=680.5 W/m²"⟩,
    ⟨"Đới khí hậu còn do vận chuyển nhiệt và ẩm. Không suy trực tiếp nhiệt độ bề mặt từ một giá trị thông lượng.", "Climate zones also reflect heat and moisture transport. A single flux does not determine surface temperature."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔF (W/m²)/Δθ (°) trên toàn miền bằng (8.33372e-14 − (1361)) / (90 − (0)) ≈ -15.1222.", "The average rate of change ΔF (W/m²)/Δθ (°) over the full interval is (8.33372e-14 − (1361)) / (90 − (0)) ≈ -15.1222."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại θ (°) = 60 cho 453.667. Sai lệch của mô hình so với đường cát tuyến là 680.5 − (453.667) ≈ 226.83.", "Linear interpolation between the endpoints at θ (°) = 60 predicts 453.667. The residual from the secant line is 680.5 − (453.667) ≈ 226.83."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính F (W/m²) khi θ (°) = 60.", "Find F (W/m²) for θ (°) = 60."⟩, a := ⟨"θ=60° → F=680.5 W/m²", "θ=60° → F=680.5 W/m²"⟩ },
    { q := ⟨"Khi θ (°) tăng từ 0 đến 90, độ biến thiên của F (W/m²) bằng bao nhiêu?", "As θ (°) changes from 0 to 90, what is the net change in F (W/m²)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 8.3337e-14 − (1361) ≈ -1361", "Subtract the initial value from the final value: 8.3337e-14 − (1361) ≈ -1361"⟩ }]
  scene := {
    alt := ⟨"Đồ thị F (W/m²) theo θ (°) trên miền từ 0 tới 90.", "Graph of F (W/m²) against θ (°) over the interval from 0 to 90."⟩
    altLong := ⟨"Một diện tích ngang nhận chùm tia có tiết diện hiệu dụng tỉ lệ cos θ với θ đo từ thiên đỉnh. Ngoài khí quyển tại khoảng cách trung bình, F≈1361 cos θ.", "A horizontal area intercepts a beam cross section proportional to cos θ for zenith angle θ. Above the atmosphere at mean distance, F≈1361 cos θ."⟩
    caption := ⟨"Thay đổi θ (°) và so sánh với điểm chuẩn θ=60° → F=680.5 W/m².", "Vary θ (°) and compare with the reference point θ=60° → F=680.5 W/m²."⟩
    labels := [⟨"first", ⟨"θ (°)", "θ (°)"⟩⟩, ⟨"result", ⟨"F (W/m²)", "F (W/m²)"⟩⟩]
  }
}
end Knowledge.Data.KhiHauVaDaiKhiHau
