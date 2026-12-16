import Knowledge.Basic
namespace Knowledge.Data.DatVaSinhQuyen
open Knowledge

def facts : List Fact := [
  { id := "dat-va-sinh-quyen-model-0", concept := "tho-nhuong", statement := ⟨"Độ ẩm thể tích θ là thể tích nước chia thể tích đất. Tích phân theo chiều sâu cho lượng nước W. Với tầng đất đồng nhất dày 500 mm, W=500θ.", "Volumetric moisture θ is water volume divided by bulk soil volume. Integrating over depth gives storage W. For a uniform 500 mm layer, W=500θ."⟩ },
  { id := "dat-va-sinh-quyen-model-1", concept := "quan-xa-sinh-vat", statement := ⟨"Rễ cây không hút được toàn bộ nước lưu trữ. Lực giữ nước phụ thuộc cấu trúc lỗ rỗng.", "Roots cannot access all stored water. Retention depends on pore structure."⟩ }]

def lesson : Option Lesson := some {
  slug := "dat-va-sinh-quyen"
  description := ⟨"Xét thủy văn đất và sinh quyển. Đại lượng W (mm) biến đổi ra sao theo θ?", "Explore soil hydrology and the biosphere. How does W (mm) vary with θ?"⟩
  lead := ⟨"Xét thủy văn đất và sinh quyển. Đại lượng W (mm) biến đổi ra sao theo θ?", "Explore soil hydrology and the biosphere. How does W (mm) vary with θ?"⟩
  concepts := ["tho-nhuong", "quan-xa-sinh-vat"]
  core := [
    ⟨"Độ ẩm thể tích θ là thể tích nước chia thể tích đất. Tích phân theo chiều sâu cho lượng nước W. Với tầng đất đồng nhất dày 500 mm, W=500θ.", "Volumetric moisture θ is water volume divided by bulk soil volume. Integrating over depth gives storage W. For a uniform 500 mm layer, W=500θ."⟩,
    ⟨"θ=0.30 → W=150 mm", "θ=0.30 → W=150 mm"⟩,
    ⟨"Rễ cây không hút được toàn bộ nước lưu trữ. Lực giữ nước phụ thuộc cấu trúc lỗ rỗng.", "Roots cannot access all stored water. Retention depends on pore structure."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔW (mm)/Δθ trên toàn miền bằng (250 − (0)) / (0.5 − (0)) ≈ 500.", "The average rate of change ΔW (mm)/Δθ over the full interval is (250 − (0)) / (0.5 − (0)) ≈ 500."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại θ = 0.3 cho 150. Sai lệch của mô hình so với đường cát tuyến là 150 − (150) ≈ 0.", "Linear interpolation between the endpoints at θ = 0.3 predicts 150. The residual from the secant line is 150 − (150) ≈ 0."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính W (mm) khi θ = 0.3.", "Find W (mm) for θ = 0.3."⟩, a := ⟨"θ=0.30 → W=150 mm", "θ=0.30 → W=150 mm"⟩ },
    { q := ⟨"Khi θ tăng từ 0 đến 0.5, độ biến thiên của W (mm) bằng bao nhiêu?", "As θ changes from 0 to 0.5, what is the net change in W (mm)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 250 − (0) ≈ 250", "Subtract the initial value from the final value: 250 − (0) ≈ 250"⟩ }]
  scene := {
    alt := ⟨"Đồ thị W (mm) theo θ trên miền từ 0 tới 0.5.", "Graph of W (mm) against θ over the interval from 0 to 0.5."⟩
    altLong := ⟨"Độ ẩm thể tích θ là thể tích nước chia thể tích đất. Tích phân theo chiều sâu cho lượng nước W. Với tầng đất đồng nhất dày 500 mm, W=500θ.", "Volumetric moisture θ is water volume divided by bulk soil volume. Integrating over depth gives storage W. For a uniform 500 mm layer, W=500θ."⟩
    caption := ⟨"Thay đổi θ và so sánh với điểm chuẩn θ=0.30 → W=150 mm.", "Vary θ and compare with the reference point θ=0.30 → W=150 mm."⟩
    labels := [⟨"first", ⟨"θ", "θ"⟩⟩, ⟨"result", ⟨"W (mm)", "W (mm)"⟩⟩]
  }
}
end Knowledge.Data.DatVaSinhQuyen
