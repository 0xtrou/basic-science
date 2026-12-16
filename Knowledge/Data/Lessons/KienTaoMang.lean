import Knowledge.Basic
namespace Knowledge.Data.KienTaoMang
open Knowledge

def facts : List Fact := [
  { id := "kien-tao-mang-model-0", concept := "cau-tao-trai-dat", statement := ⟨"Trên một lát cắt vuông góc sống núi, khoảng cách giữa hai mảng tăng theo tích phân tốc độ tách. Với tốc độ tương đối 3 cm/năm, d=3t km khi t tính bằng triệu năm.", "Across a ridge the separation integrates the relative spreading rate. At a constant relative speed of 3 cm per year, d=3t km with t in millions of years."⟩ },
  { id := "kien-tao-mang-model-1", concept := "kien-tao-mang", statement := ⟨"Tốc độ nửa mở rộng chỉ bằng nửa tốc độ tương đối khi hai phía đối xứng. Chuyển động toàn cầu là phép quay trên mặt cầu.", "Half spreading is half the relative speed only for symmetric spreading. Global plate motion is rotation on a sphere."⟩ }]

def lesson : Option Lesson := some {
  slug := "kien-tao-mang"
  description := ⟨"Xét động học mảng kiến tạo. Đại lượng d (km) biến đổi ra sao theo t (Ma)?", "Explore plate kinematics. How does d (km) vary with t (Ma)?"⟩
  lead := ⟨"Xét động học mảng kiến tạo. Đại lượng d (km) biến đổi ra sao theo t (Ma)?", "Explore plate kinematics. How does d (km) vary with t (Ma)?"⟩
  concepts := ["cau-tao-trai-dat", "kien-tao-mang"]
  core := [
    ⟨"Trên một lát cắt vuông góc sống núi, khoảng cách giữa hai mảng tăng theo tích phân tốc độ tách. Với tốc độ tương đối 3 cm/năm, d=3t km khi t tính bằng triệu năm.", "Across a ridge the separation integrates the relative spreading rate. At a constant relative speed of 3 cm per year, d=3t km with t in millions of years."⟩,
    ⟨"t=20 Ma → d=60 km", "t=20 Ma → d=60 km"⟩,
    ⟨"Tốc độ nửa mở rộng chỉ bằng nửa tốc độ tương đối khi hai phía đối xứng. Chuyển động toàn cầu là phép quay trên mặt cầu.", "Half spreading is half the relative speed only for symmetric spreading. Global plate motion is rotation on a sphere."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình Δd (km)/Δt (Ma) trên toàn miền bằng (300 − (0)) / (100 − (0)) ≈ 3.", "The average rate of change Δd (km)/Δt (Ma) over the full interval is (300 − (0)) / (100 − (0)) ≈ 3."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại t (Ma) = 20 cho 60. Sai lệch của mô hình so với đường cát tuyến là 60 − (60) ≈ 0.", "Linear interpolation between the endpoints at t (Ma) = 20 predicts 60. The residual from the secant line is 60 − (60) ≈ 0."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính d (km) khi t (Ma) = 20.", "Find d (km) for t (Ma) = 20."⟩, a := ⟨"t=20 Ma → d=60 km", "t=20 Ma → d=60 km"⟩ },
    { q := ⟨"Khi t (Ma) tăng từ 0 đến 100, độ biến thiên của d (km) bằng bao nhiêu?", "As t (Ma) changes from 0 to 100, what is the net change in d (km)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 300 − (0) ≈ 300", "Subtract the initial value from the final value: 300 − (0) ≈ 300"⟩ }]
  scene := {
    alt := ⟨"Đồ thị d (km) theo t (Ma) trên miền từ 0 tới 100.", "Graph of d (km) against t (Ma) over the interval from 0 to 100."⟩
    altLong := ⟨"Trên một lát cắt vuông góc sống núi, khoảng cách giữa hai mảng tăng theo tích phân tốc độ tách. Với tốc độ tương đối 3 cm/năm, d=3t km khi t tính bằng triệu năm.", "Across a ridge the separation integrates the relative spreading rate. At a constant relative speed of 3 cm per year, d=3t km with t in millions of years."⟩
    caption := ⟨"Thay đổi t (Ma) và so sánh với điểm chuẩn t=20 Ma → d=60 km.", "Vary t (Ma) and compare with the reference point t=20 Ma → d=60 km."⟩
    labels := [⟨"first", ⟨"t (Ma)", "t (Ma)"⟩⟩, ⟨"result", ⟨"d (km)", "d (km)"⟩⟩]
  }
}
end Knowledge.Data.KienTaoMang
