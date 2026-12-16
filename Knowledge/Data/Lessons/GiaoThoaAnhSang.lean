import Knowledge.Basic
namespace Knowledge.Data.GiaoThoaAnhSang
open Knowledge

def facts : List Fact := [
  { id := "giao-thoa-anh-sang-model-0", concept := "giao-thoa-anh-sang", statement := ⟨"Cộng hai biên độ phức bằng nhau A và A exp(iφ), rồi lấy bình phương môđun. Chuẩn hóa theo 4A² cho I/Imax=cos²(φ/2).", "Add equal complex amplitudes A and A exp(iφ), then square the modulus. Normalizing by 4A² gives I/Imax=cos²(φ/2)."⟩ }]

def lesson : Option Lesson := some {
  slug := "giao-thoa-anh-sang"
  description := ⟨"Xét giao thoa và pha tương đối. Đại lượng I/Imax biến đổi ra sao theo φ (°)?", "Explore interference and relative phase. How does I/Imax vary with φ (°)?"⟩
  lead := ⟨"Xét giao thoa và pha tương đối. Đại lượng I/Imax biến đổi ra sao theo φ (°)?", "Explore interference and relative phase. How does I/Imax vary with φ (°)?"⟩
  concepts := ["giao-thoa-anh-sang"]
  core := [
    ⟨"Cộng hai biên độ phức bằng nhau A và A exp(iφ), rồi lấy bình phương môđun. Chuẩn hóa theo 4A² cho I/Imax=cos²(φ/2).", "Add equal complex amplitudes A and A exp(iφ), then square the modulus. Normalizing by 4A² gives I/Imax=cos²(φ/2)."⟩,
    ⟨"φ=90° → I/Imax=0.5", "φ=90° → I/Imax=0.5"⟩,
    ⟨"Triệt tiêu hoàn toàn đòi hỏi hai sóng kết hợp, cùng phân cực, cùng biên độ và lệch pha π.", "Complete cancellation requires coherent waves of equal amplitude and polarization with a phase difference of π."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔI/Imax/Δφ (°) trên toàn miền bằng (1 − (1)) / (360 − (0)) ≈ 0.", "The average rate of change ΔI/Imax/Δφ (°) over the full interval is (1 − (1)) / (360 − (0)) ≈ 0."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại φ (°) = 90 cho 1. Sai lệch của mô hình so với đường cát tuyến là 0.5 − (1) ≈ -0.5.", "Linear interpolation between the endpoints at φ (°) = 90 predicts 1. The residual from the secant line is 0.5 − (1) ≈ -0.5."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính I/Imax khi φ (°) = 90.", "Find I/Imax for φ (°) = 90."⟩, a := ⟨"φ=90° → I/Imax=0.5", "φ=90° → I/Imax=0.5"⟩ },
    { q := ⟨"Khi φ (°) tăng từ 0 đến 360, độ biến thiên của I/Imax bằng bao nhiêu?", "As φ (°) changes from 0 to 360, what is the net change in I/Imax?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 1 − (1) ≈ 0", "Subtract the initial value from the final value: 1 − (1) ≈ 0"⟩ }]
  scene := {
    alt := ⟨"Đồ thị I/Imax theo φ (°) trên miền từ 0 tới 360.", "Graph of I/Imax against φ (°) over the interval from 0 to 360."⟩
    altLong := ⟨"Cộng hai biên độ phức bằng nhau A và A exp(iφ), rồi lấy bình phương môđun. Chuẩn hóa theo 4A² cho I/Imax=cos²(φ/2).", "Add equal complex amplitudes A and A exp(iφ), then square the modulus. Normalizing by 4A² gives I/Imax=cos²(φ/2)."⟩
    caption := ⟨"Thay đổi φ (°) và so sánh với điểm chuẩn φ=90° → I/Imax=0.5.", "Vary φ (°) and compare with the reference point φ=90° → I/Imax=0.5."⟩
    labels := [⟨"first", ⟨"φ (°)", "φ (°)"⟩⟩, ⟨"result", ⟨"I/Imax", "I/Imax"⟩⟩]
  }
}
end Knowledge.Data.GiaoThoaAnhSang
