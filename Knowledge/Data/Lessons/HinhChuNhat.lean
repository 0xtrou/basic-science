import Knowledge.Basic
namespace Knowledge.Data.HinhChuNhat
open Knowledge

def facts : List Fact := [
  { id := "dai-so-tuyen-tinh-model-0", concept := "dai-so-tuyen-tinh", statement := ⟨"Ma trận A có hai cột (a,1) và (2,2). Hình vuông đơn vị biến thành hình bình hành có diện tích định hướng det A=2a−2.", "Matrix A has columns (a,1) and (2,2). The unit square maps to a parallelogram with signed area det A=2a−2."⟩ }]

def lesson : Option Lesson := some {
  slug := "dai-so-tuyen-tinh"
  description := ⟨"Xét định thức và biến đổi tuyến tính. Đại lượng det A biến đổi ra sao theo a?", "Explore determinants and linear maps. How does det A vary with a?"⟩
  lead := ⟨"Xét định thức và biến đổi tuyến tính. Đại lượng det A biến đổi ra sao theo a?", "Explore determinants and linear maps. How does det A vary with a?"⟩
  concepts := ["dai-so-tuyen-tinh"]
  core := [
    ⟨"Ma trận A có hai cột (a,1) và (2,2). Hình vuông đơn vị biến thành hình bình hành có diện tích định hướng det A=2a−2.", "Matrix A has columns (a,1) and (2,2). The unit square maps to a parallelogram with signed area det A=2a−2."⟩,
    ⟨"a=3 → det A=4", "a=3 → det A=4"⟩,
    ⟨"Tại a=1 hai cột phụ thuộc tuyến tính nên không có nghịch đảo. Định thức âm đảo hướng, diện tích hình học vẫn dương.", "At a=1 the columns are dependent and no inverse exists. A negative determinant reverses orientation while geometric area remains positive."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình Δdet A/Δa trên toàn miền bằng (8 − (-12)) / (5 − (-5)) ≈ 2.", "The average rate of change Δdet A/Δa over the full interval is (8 − (-12)) / (5 − (-5)) ≈ 2."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại a = 3 cho 4. Sai lệch của mô hình so với đường cát tuyến là 4 − (4) ≈ 0.", "Linear interpolation between the endpoints at a = 3 predicts 4. The residual from the secant line is 4 − (4) ≈ 0."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính det A khi a = 3.", "Find det A for a = 3."⟩, a := ⟨"a=3 → det A=4", "a=3 → det A=4"⟩ },
    { q := ⟨"Khi a tăng từ -5 đến 5, độ biến thiên của det A bằng bao nhiêu?", "As a changes from -5 to 5, what is the net change in det A?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 8 − (-12) ≈ 20", "Subtract the initial value from the final value: 8 − (-12) ≈ 20"⟩ }]
  scene := {
    alt := ⟨"Đồ thị det A theo a trên miền từ -5 tới 5.", "Graph of det A against a over the interval from -5 to 5."⟩
    altLong := ⟨"Ma trận A có hai cột (a,1) và (2,2). Hình vuông đơn vị biến thành hình bình hành có diện tích định hướng det A=2a−2.", "Matrix A has columns (a,1) and (2,2). The unit square maps to a parallelogram with signed area det A=2a−2."⟩
    caption := ⟨"Thay đổi a và so sánh với điểm chuẩn a=3 → det A=4.", "Vary a and compare with the reference point a=3 → det A=4."⟩
    labels := [⟨"first", ⟨"a", "a"⟩⟩, ⟨"result", ⟨"det A", "det A"⟩⟩]
  }
}
end Knowledge.Data.HinhChuNhat
