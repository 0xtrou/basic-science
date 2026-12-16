import Knowledge.Basic
namespace Knowledge.Data.LuongTinhSongHat
open Knowledge

def facts : List Fact := [
  { id := "luong-tinh-song-hat-model-0", concept := "song-hat-de-broglie", statement := ⟨"Electron xuất phát gần như đứng yên đi qua hiệu điện thế U có p²/(2m)=eU. Thế vào λ=h/p cho λ≈1,226/√U nm.", "An electron starting nearly at rest crosses a potential difference U, giving p²/(2m)=eU. Substitution into λ=h/p yields λ≈1.226/√U nm."⟩ }]

def lesson : Option Lesson := some {
  slug := "luong-tinh-song-hat"
  description := ⟨"Xét sóng vật chất de broglie. Đại lượng λ (nm) biến đổi ra sao theo U (V)?", "Explore de broglie matter waves. How does λ (nm) vary with U (V)?"⟩
  lead := ⟨"Xét sóng vật chất de broglie. Đại lượng λ (nm) biến đổi ra sao theo U (V)?", "Explore de broglie matter waves. How does λ (nm) vary with U (V)?"⟩
  concepts := ["song-hat-de-broglie"]
  core := [
    ⟨"Electron xuất phát gần như đứng yên đi qua hiệu điện thế U có p²/(2m)=eU. Thế vào λ=h/p cho λ≈1,226/√U nm.", "An electron starting nearly at rest crosses a potential difference U, giving p²/(2m)=eU. Substitution into λ=h/p yields λ≈1.226/√U nm."⟩,
    ⟨"U=100 V → λ≈0.1226 nm", "U=100 V → λ≈0.1226 nm"⟩,
    ⟨"Gần đúng này cần eU nhỏ hơn nhiều năng lượng nghỉ mc². Tăng điện áp gấp bốn làm bước sóng giảm một nửa.", "This approximation requires eU much smaller than rest energy mc². Quadrupling voltage halves the wavelength."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình Δλ (nm)/ΔU (V) trên toàn miền bằng (0.0866913 − (1.226)) / (200 − (1)) ≈ -0.00572517.", "The average rate of change Δλ (nm)/ΔU (V) over the full interval is (0.0866913 − (1.226)) / (200 − (1)) ≈ -0.00572517."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại U (V) = 100 cho 0.659208. Sai lệch của mô hình so với đường cát tuyến là 0.1226 − (0.659208) ≈ -0.53661.", "Linear interpolation between the endpoints at U (V) = 100 predicts 0.659208. The residual from the secant line is 0.1226 − (0.659208) ≈ -0.53661."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính λ (nm) khi U (V) = 100.", "Find λ (nm) for U (V) = 100."⟩, a := ⟨"U=100 V → λ≈0.1226 nm", "U=100 V → λ≈0.1226 nm"⟩ },
    { q := ⟨"Khi U (V) tăng từ 1 đến 200, độ biến thiên của λ (nm) bằng bao nhiêu?", "As U (V) changes from 1 to 200, what is the net change in λ (nm)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 0.086691 − (1.226) ≈ -1.1393", "Subtract the initial value from the final value: 0.086691 − (1.226) ≈ -1.1393"⟩ }]
  scene := {
    alt := ⟨"Đồ thị λ (nm) theo U (V) trên miền từ 1 tới 200.", "Graph of λ (nm) against U (V) over the interval from 1 to 200."⟩
    altLong := ⟨"Electron xuất phát gần như đứng yên đi qua hiệu điện thế U có p²/(2m)=eU. Thế vào λ=h/p cho λ≈1,226/√U nm.", "An electron starting nearly at rest crosses a potential difference U, giving p²/(2m)=eU. Substitution into λ=h/p yields λ≈1.226/√U nm."⟩
    caption := ⟨"Thay đổi U (V) và so sánh với điểm chuẩn U=100 V → λ≈0.1226 nm.", "Vary U (V) and compare with the reference point U=100 V → λ≈0.1226 nm."⟩
    labels := [⟨"first", ⟨"U (V)", "U (V)"⟩⟩, ⟨"result", ⟨"λ (nm)", "λ (nm)"⟩⟩]
  }
}
end Knowledge.Data.LuongTinhSongHat
