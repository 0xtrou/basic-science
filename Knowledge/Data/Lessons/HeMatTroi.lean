import Knowledge.Basic
namespace Knowledge.Data.HeMatTroi
open Knowledge

def facts : List Fact := [
  { id := "he-mat-troi-model-0", concept := "he-mat-troi", statement := ⟨"Đặt lực hấp dẫn bằng lực hướng tâm cho quỹ đạo tròn. Thay v=2πa/T được T²=4π²a³/(GM). Quanh Mặt Trời, dùng AU và năm cho T≈a³ᐟ².", "Balance gravity against centripetal force on a circular orbit. Substituting v=2πa/T gives T²=4π²a³/(GM). With AU and years around the Sun, T≈a³ᐟ²."⟩ }]

def lesson : Option Lesson := some {
  slug := "he-mat-troi"
  description := ⟨"Xét cơ học quỹ đạo kepler. Đại lượng T (yr) biến đổi ra sao theo a (AU)?", "Explore keplerian orbital dynamics. How does T (yr) vary with a (AU)?"⟩
  lead := ⟨"Xét cơ học quỹ đạo kepler. Đại lượng T (yr) biến đổi ra sao theo a (AU)?", "Explore keplerian orbital dynamics. How does T (yr) vary with a (AU)?"⟩
  concepts := ["he-mat-troi"]
  core := [
    ⟨"Đặt lực hấp dẫn bằng lực hướng tâm cho quỹ đạo tròn. Thay v=2πa/T được T²=4π²a³/(GM). Quanh Mặt Trời, dùng AU và năm cho T≈a³ᐟ².", "Balance gravity against centripetal force on a circular orbit. Substituting v=2πa/T gives T²=4π²a³/(GM). With AU and years around the Sun, T≈a³ᐟ²."⟩,
    ⟨"a=4 AU → T≈8 yr", "a=4 AU → T≈8 yr"⟩,
    ⟨"Với elip, a là bán trục lớn. Nếu khối lượng hai vật tương đương phải dùng tổng khối lượng.", "For ellipses a is the semimajor axis. For comparable bodies use the total mass."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔT (yr)/Δa (AU) trên toàn miền bằng (164.317 − (1)) / (30 − (1)) ≈ 5.63161.", "The average rate of change ΔT (yr)/Δa (AU) over the full interval is (164.317 − (1)) / (30 − (1)) ≈ 5.63161."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại a (AU) = 4 cho 17.8948. Sai lệch của mô hình so với đường cát tuyến là 8 − (17.8948) ≈ -9.8948.", "Linear interpolation between the endpoints at a (AU) = 4 predicts 17.8948. The residual from the secant line is 8 − (17.8948) ≈ -9.8948."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính T (yr) khi a (AU) = 4.", "Find T (yr) for a (AU) = 4."⟩, a := ⟨"a=4 AU → T≈8 yr", "a=4 AU → T≈8 yr"⟩ },
    { q := ⟨"Khi a (AU) tăng từ 1 đến 30, độ biến thiên của T (yr) bằng bao nhiêu?", "As a (AU) changes from 1 to 30, what is the net change in T (yr)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 164.32 − (1) ≈ 163.32", "Subtract the initial value from the final value: 164.32 − (1) ≈ 163.32"⟩ }]
  scene := {
    alt := ⟨"Đồ thị T (yr) theo a (AU) trên miền từ 1 tới 30.", "Graph of T (yr) against a (AU) over the interval from 1 to 30."⟩
    altLong := ⟨"Đặt lực hấp dẫn bằng lực hướng tâm cho quỹ đạo tròn. Thay v=2πa/T được T²=4π²a³/(GM). Quanh Mặt Trời, dùng AU và năm cho T≈a³ᐟ².", "Balance gravity against centripetal force on a circular orbit. Substituting v=2πa/T gives T²=4π²a³/(GM). With AU and years around the Sun, T≈a³ᐟ²."⟩
    caption := ⟨"Thay đổi a (AU) và so sánh với điểm chuẩn a=4 AU → T≈8 yr.", "Vary a (AU) and compare with the reference point a=4 AU → T≈8 yr."⟩
    labels := [⟨"first", ⟨"a (AU)", "a (AU)"⟩⟩, ⟨"result", ⟨"T (yr)", "T (yr)"⟩⟩]
  }
}
end Knowledge.Data.HeMatTroi
