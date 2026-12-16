import Knowledge.Basic
namespace Knowledge.Data.KhiQuyen
open Knowledge

def facts : List Fact := [
  { id := "khi-quyen-model-0", concept := "khi-quyen", statement := ⟨"Kết hợp dp/dz=−ρg với khí lý tưởng đẳng nhiệt cho p=p₀ exp(−z/H). Lấy áp suất mặt đất 1013 hPa và độ cao đặc trưng H=8 km.", "Combining dp/dz=−ρg with an isothermal ideal gas gives p=p₀ exp(−z/H). Use surface pressure 1013 hPa and scale height H=8 km."⟩ },
  { id := "khi-quyen-model-1", concept := "nhiet-do-theo-do-cao", statement := ⟨"H phụ thuộc nhiệt độ tuyệt đối. Không dùng một H cố định cho toàn bộ khí quyển thực.", "H depends on absolute temperature. A single fixed H cannot represent the entire real atmosphere."⟩ }]

def lesson : Option Lesson := some {
  slug := "khi-quyen"
  description := ⟨"Xét cân bằng thủy tĩnh khí quyển. Đại lượng p (hPa) biến đổi ra sao theo z (km)?", "Explore atmospheric hydrostatic balance. How does p (hPa) vary with z (km)?"⟩
  lead := ⟨"Xét cân bằng thủy tĩnh khí quyển. Đại lượng p (hPa) biến đổi ra sao theo z (km)?", "Explore atmospheric hydrostatic balance. How does p (hPa) vary with z (km)?"⟩
  concepts := ["khi-quyen", "nhiet-do-theo-do-cao"]
  core := [
    ⟨"Kết hợp dp/dz=−ρg với khí lý tưởng đẳng nhiệt cho p=p₀ exp(−z/H). Lấy áp suất mặt đất 1013 hPa và độ cao đặc trưng H=8 km.", "Combining dp/dz=−ρg with an isothermal ideal gas gives p=p₀ exp(−z/H). Use surface pressure 1013 hPa and scale height H=8 km."⟩,
    ⟨"z=8 km → p≈372.66 hPa", "z=8 km → p≈372.66 hPa"⟩,
    ⟨"H phụ thuộc nhiệt độ tuyệt đối. Không dùng một H cố định cho toàn bộ khí quyển thực.", "H depends on absolute temperature. A single fixed H cannot represent the entire real atmosphere."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình Δp (hPa)/Δz (km) trên toàn miền bằng (23.8235 − (1013)) / (30 − (0)) ≈ -32.9726.", "The average rate of change Δp (hPa)/Δz (km) over the full interval is (23.8235 − (1013)) / (30 − (0)) ≈ -32.9726."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại z (km) = 8 cho 749.22. Sai lệch của mô hình so với đường cát tuyến là 372.662 − (749.22) ≈ -376.56.", "Linear interpolation between the endpoints at z (km) = 8 predicts 749.22. The residual from the secant line is 372.662 − (749.22) ≈ -376.56."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính p (hPa) khi z (km) = 8.", "Find p (hPa) for z (km) = 8."⟩, a := ⟨"z=8 km → p≈372.66 hPa", "z=8 km → p≈372.66 hPa"⟩ },
    { q := ⟨"Khi z (km) tăng từ 0 đến 30, độ biến thiên của p (hPa) bằng bao nhiêu?", "As z (km) changes from 0 to 30, what is the net change in p (hPa)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 23.823 − (1013) ≈ -989.18", "Subtract the initial value from the final value: 23.823 − (1013) ≈ -989.18"⟩ }]
  scene := {
    alt := ⟨"Đồ thị p (hPa) theo z (km) trên miền từ 0 tới 30.", "Graph of p (hPa) against z (km) over the interval from 0 to 30."⟩
    altLong := ⟨"Kết hợp dp/dz=−ρg với khí lý tưởng đẳng nhiệt cho p=p₀ exp(−z/H). Lấy áp suất mặt đất 1013 hPa và độ cao đặc trưng H=8 km.", "Combining dp/dz=−ρg with an isothermal ideal gas gives p=p₀ exp(−z/H). Use surface pressure 1013 hPa and scale height H=8 km."⟩
    caption := ⟨"Thay đổi z (km) và so sánh với điểm chuẩn z=8 km → p≈372.66 hPa.", "Vary z (km) and compare with the reference point z=8 km → p≈372.66 hPa."⟩
    labels := [⟨"first", ⟨"z (km)", "z (km)"⟩⟩, ⟨"result", ⟨"p (hPa)", "p (hPa)"⟩⟩]
  }
}
end Knowledge.Data.KhiQuyen
