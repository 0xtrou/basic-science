import Knowledge.Basic
namespace Knowledge.Data.Laze
open Knowledge

def facts : List Fact := [
  { id := "laze-model-0", concept := "laze", statement := ⟨"Trong miền chưa bão hòa, hệ số khuếch đại cường độ g không đổi cho dI/dz=gI. Tích phân dI/I trên đoạn L được Iout/Iin=exp(gL).", "In the unsaturated regime a constant intensity gain coefficient g gives dI/dz=gI. Integrating dI/I over length L yields Iout/Iin=exp(gL)."⟩ }]

def lesson : Option Lesson := some {
  slug := "laze"
  description := ⟨"Xét phát xạ kích thích và ngưỡng laser. Đại lượng Iout/Iin biến đổi ra sao theo gL?", "Explore stimulated emission and laser threshold. How does Iout/Iin vary with gL?"⟩
  lead := ⟨"Xét phát xạ kích thích và ngưỡng laser. Đại lượng Iout/Iin biến đổi ra sao theo gL?", "Explore stimulated emission and laser threshold. How does Iout/Iin vary with gL?"⟩
  concepts := ["laze"]
  core := [
    ⟨"Trong miền chưa bão hòa, hệ số khuếch đại cường độ g không đổi cho dI/dz=gI. Tích phân dI/I trên đoạn L được Iout/Iin=exp(gL).", "In the unsaturated regime a constant intensity gain coefficient g gives dI/dz=gI. Integrating dI/I over length L yields Iout/Iin=exp(gL)."⟩,
    ⟨"gL=1 → Iout/Iin≈2.718", "gL=1 → Iout/Iin≈2.718"⟩,
    ⟨"Khuếch đại một lượt chưa đủ để dao động laser. Độ lợi một vòng phải bù tổn hao và phản xạ không hoàn hảo.", "Single-pass amplification alone does not imply lasing. Round-trip gain must compensate losses including imperfect reflection."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔIout/Iin/ΔgL trên toàn miền bằng (20.0855 − (1)) / (3 − (0)) ≈ 6.36185.", "The average rate of change ΔIout/Iin/ΔgL over the full interval is (20.0855 − (1)) / (3 − (0)) ≈ 6.36185."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại gL = 1 cho 7.36185. Sai lệch của mô hình so với đường cát tuyến là 2.71828 − (7.36185) ≈ -4.6436.", "Linear interpolation between the endpoints at gL = 1 predicts 7.36185. The residual from the secant line is 2.71828 − (7.36185) ≈ -4.6436."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính Iout/Iin khi gL = 1.", "Find Iout/Iin for gL = 1."⟩, a := ⟨"gL=1 → Iout/Iin≈2.718", "gL=1 → Iout/Iin≈2.718"⟩ },
    { q := ⟨"Khi gL tăng từ 0 đến 3, độ biến thiên của Iout/Iin bằng bao nhiêu?", "As gL changes from 0 to 3, what is the net change in Iout/Iin?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 20.086 − (1) ≈ 19.086", "Subtract the initial value from the final value: 20.086 − (1) ≈ 19.086"⟩ }]
  scene := {
    alt := ⟨"Đồ thị Iout/Iin theo gL trên miền từ 0 tới 3.", "Graph of Iout/Iin against gL over the interval from 0 to 3."⟩
    altLong := ⟨"Trong miền chưa bão hòa, hệ số khuếch đại cường độ g không đổi cho dI/dz=gI. Tích phân dI/I trên đoạn L được Iout/Iin=exp(gL).", "In the unsaturated regime a constant intensity gain coefficient g gives dI/dz=gI. Integrating dI/I over length L yields Iout/Iin=exp(gL)."⟩
    caption := ⟨"Thay đổi gL và so sánh với điểm chuẩn gL=1 → Iout/Iin≈2.718.", "Vary gL and compare with the reference point gL=1 → Iout/Iin≈2.718."⟩
    labels := [⟨"first", ⟨"gL", "gL"⟩⟩, ⟨"result", ⟨"Iout/Iin", "Iout/Iin"⟩⟩]
  }
}
end Knowledge.Data.Laze
