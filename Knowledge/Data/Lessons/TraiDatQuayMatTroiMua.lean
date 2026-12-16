import Knowledge.Basic
namespace Knowledge.Data.TraiDatQuayMatTroiMua
open Knowledge

def facts : List Fact := [
  { id := "trai-dat-quay-mat-troi-mua-model-0", concept := "trai-dat-quanh-mat-troi", statement := ⟨"Ở vĩ độ 40° Bắc, độ cao Mặt Trời lúc giữa trưa là α=90°−abs(40°−δ). Xích vĩ δ biến thiên theo mùa do trục Trái Đất nghiêng khoảng 23,44°.", "At 40° north the solar noon elevation is α=90°−abs(40°−δ). Declination δ changes through the year because Earth has about 23.44° of axial tilt."⟩ },
  { id := "trai-dat-quay-mat-troi-mua-model-1", concept := "bon-mua", statement := ⟨"Góc chiếu chỉ cho bức xạ tức thời. Tổng năng lượng ngày còn phụ thuộc độ dài ban ngày và mây.", "Sun angle constrains instantaneous irradiance. Daily energy also depends on day length and clouds."⟩ }]

def lesson : Option Lesson := some {
  slug := "trai-dat-quay-mat-troi-mua"
  description := ⟨"Xét độ nghiêng trục và mùa. Đại lượng α (°) biến đổi ra sao theo δ (°)?", "Explore obliquity and seasons. How does α (°) vary with δ (°)?"⟩
  lead := ⟨"Xét độ nghiêng trục và mùa. Đại lượng α (°) biến đổi ra sao theo δ (°)?", "Explore obliquity and seasons. How does α (°) vary with δ (°)?"⟩
  concepts := ["trai-dat-quanh-mat-troi", "bon-mua"]
  core := [
    ⟨"Ở vĩ độ 40° Bắc, độ cao Mặt Trời lúc giữa trưa là α=90°−abs(40°−δ). Xích vĩ δ biến thiên theo mùa do trục Trái Đất nghiêng khoảng 23,44°.", "At 40° north the solar noon elevation is α=90°−abs(40°−δ). Declination δ changes through the year because Earth has about 23.44° of axial tilt."⟩,
    ⟨"δ=10° → α=60°", "δ=10° → α=60°"⟩,
    ⟨"Góc chiếu chỉ cho bức xạ tức thời. Tổng năng lượng ngày còn phụ thuộc độ dài ban ngày và mây.", "Sun angle constrains instantaneous irradiance. Daily energy also depends on day length and clouds."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình Δα (°)/Δδ (°) trên toàn miền bằng (73 − (27)) / (23 − (-23)) ≈ 1.", "The average rate of change Δα (°)/Δδ (°) over the full interval is (73 − (27)) / (23 − (-23)) ≈ 1."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại δ (°) = 10 cho 60. Sai lệch của mô hình so với đường cát tuyến là 60 − (60) ≈ 0.", "Linear interpolation between the endpoints at δ (°) = 10 predicts 60. The residual from the secant line is 60 − (60) ≈ 0."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính α (°) khi δ (°) = 10.", "Find α (°) for δ (°) = 10."⟩, a := ⟨"δ=10° → α=60°", "δ=10° → α=60°"⟩ },
    { q := ⟨"Khi δ (°) tăng từ -23 đến 23, độ biến thiên của α (°) bằng bao nhiêu?", "As δ (°) changes from -23 to 23, what is the net change in α (°)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 73 − (27) ≈ 46", "Subtract the initial value from the final value: 73 − (27) ≈ 46"⟩ }]
  scene := {
    alt := ⟨"Đồ thị α (°) theo δ (°) trên miền từ -23 tới 23.", "Graph of α (°) against δ (°) over the interval from -23 to 23."⟩
    altLong := ⟨"Ở vĩ độ 40° Bắc, độ cao Mặt Trời lúc giữa trưa là α=90°−abs(40°−δ). Xích vĩ δ biến thiên theo mùa do trục Trái Đất nghiêng khoảng 23,44°.", "At 40° north the solar noon elevation is α=90°−abs(40°−δ). Declination δ changes through the year because Earth has about 23.44° of axial tilt."⟩
    caption := ⟨"Thay đổi δ (°) và so sánh với điểm chuẩn δ=10° → α=60°.", "Vary δ (°) and compare with the reference point δ=10° → α=60°."⟩
    labels := [⟨"first", ⟨"δ (°)", "δ (°)"⟩⟩, ⟨"result", ⟨"α (°)", "α (°)"⟩⟩]
  }
}
end Knowledge.Data.TraiDatQuayMatTroiMua
