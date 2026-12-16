import Knowledge.Basic
namespace Knowledge.Data.DongDatVaNuiLua
open Knowledge

def facts : List Fact := [
  { id := "dong-dat-va-nui-lua-model-0", concept := "song-dia-chan", statement := ⟨"Sóng P và S phát cùng lúc nhưng đi với vận tốc khác nhau. Với vₚ=6 và vₛ=3,5 km/s, trừ hai thời gian truyền cho d=Δt/(1/vₛ−1/vₚ).", "P and S waves depart together at different speeds. With vₚ=6 and vₛ=3.5 km/s, subtracting travel times gives d=Δt/(1/vₛ−1/vₚ)."⟩ },
  { id := "dong-dat-va-nui-lua-model-1", concept := "nui-lua", statement := ⟨"Một trạm chỉ cho khoảng cách trong mô hình đồng nhất. Cấu trúc nóng chảy dưới núi lửa làm thay đổi vận tốc và đường tia.", "One station yields only distance in a uniform model. Partial melt beneath volcanoes changes wave speeds and ray paths."⟩ }]

def lesson : Option Lesson := some {
  slug := "dong-dat-va-nui-lua"
  description := ⟨"Xét địa chấn học và cấu trúc sâu. Đại lượng d (km) biến đổi ra sao theo Δt (s)?", "Explore seismology and deep structure. How does d (km) vary with Δt (s)?"⟩
  lead := ⟨"Xét địa chấn học và cấu trúc sâu. Đại lượng d (km) biến đổi ra sao theo Δt (s)?", "Explore seismology and deep structure. How does d (km) vary with Δt (s)?"⟩
  concepts := ["song-dia-chan", "nui-lua"]
  core := [
    ⟨"Sóng P và S phát cùng lúc nhưng đi với vận tốc khác nhau. Với vₚ=6 và vₛ=3,5 km/s, trừ hai thời gian truyền cho d=Δt/(1/vₛ−1/vₚ).", "P and S waves depart together at different speeds. With vₚ=6 and vₛ=3.5 km/s, subtracting travel times gives d=Δt/(1/vₛ−1/vₚ)."⟩,
    ⟨"Δt=10 s → d=84 km", "Δt=10 s → d=84 km"⟩,
    ⟨"Một trạm chỉ cho khoảng cách trong mô hình đồng nhất. Cấu trúc nóng chảy dưới núi lửa làm thay đổi vận tốc và đường tia.", "One station yields only distance in a uniform model. Partial melt beneath volcanoes changes wave speeds and ray paths."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình Δd (km)/ΔΔt (s) trên toàn miền bằng (504 − (8.4)) / (60 − (1)) ≈ 8.4.", "The average rate of change Δd (km)/ΔΔt (s) over the full interval is (504 − (8.4)) / (60 − (1)) ≈ 8.4."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại Δt (s) = 10 cho 84. Sai lệch của mô hình so với đường cát tuyến là 84 − (84) ≈ -1.4211e-14.", "Linear interpolation between the endpoints at Δt (s) = 10 predicts 84. The residual from the secant line is 84 − (84) ≈ -1.4211e-14."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính d (km) khi Δt (s) = 10.", "Find d (km) for Δt (s) = 10."⟩, a := ⟨"Δt=10 s → d=84 km", "Δt=10 s → d=84 km"⟩ },
    { q := ⟨"Khi Δt (s) tăng từ 1 đến 60, độ biến thiên của d (km) bằng bao nhiêu?", "As Δt (s) changes from 1 to 60, what is the net change in d (km)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 504 − (8.4) ≈ 495.6", "Subtract the initial value from the final value: 504 − (8.4) ≈ 495.6"⟩ }]
  scene := {
    alt := ⟨"Đồ thị d (km) theo Δt (s) trên miền từ 1 tới 60.", "Graph of d (km) against Δt (s) over the interval from 1 to 60."⟩
    altLong := ⟨"Sóng P và S phát cùng lúc nhưng đi với vận tốc khác nhau. Với vₚ=6 và vₛ=3,5 km/s, trừ hai thời gian truyền cho d=Δt/(1/vₛ−1/vₚ).", "P and S waves depart together at different speeds. With vₚ=6 and vₛ=3.5 km/s, subtracting travel times gives d=Δt/(1/vₛ−1/vₚ)."⟩
    caption := ⟨"Thay đổi Δt (s) và so sánh với điểm chuẩn Δt=10 s → d=84 km.", "Vary Δt (s) and compare with the reference point Δt=10 s → d=84 km."⟩
    labels := [⟨"first", ⟨"Δt (s)", "Δt (s)"⟩⟩, ⟨"result", ⟨"d (km)", "d (km)"⟩⟩]
  }
}
end Knowledge.Data.DongDatVaNuiLua
