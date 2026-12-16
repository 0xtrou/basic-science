import Knowledge.Basic
namespace Knowledge.Data.VongTuanHoanNuoc
open Knowledge

def facts : List Fact := [
  { id := "vong-tuan-hoan-nuoc-model-0", concept := "vong-tuan-hoan-nuoc", statement := ⟨"Bảo toàn khối lượng cho ΔS=P−ET−Q. Trong một tháng, giả sử bốc thoát hơi ET=60 mm và dòng chảy ra Q=35 mm quy về độ sâu trên lưu vực.", "Conservation of mass gives ΔS=P−ET−Q. Over a month take evapotranspiration ET=60 mm and runoff Q=35 mm as equivalent depths over the catchment."⟩ },
  { id := "vong-tuan-hoan-nuoc-model-1", concept := "dai-duong", statement := ⟨"ΔS âm nghĩa là giảm trữ lượng. Mô hình bỏ qua trao đổi nước ngầm qua ranh giới.", "Negative ΔS means depletion of stored water. The model neglects groundwater exchange across the boundary."⟩ }]

def lesson : Option Lesson := some {
  slug := "vong-tuan-hoan-nuoc"
  description := ⟨"Xét cân bằng nước lưu vực. Đại lượng ΔS (mm) biến đổi ra sao theo P (mm)?", "Explore catchment water balance. How does ΔS (mm) vary with P (mm)?"⟩
  lead := ⟨"Xét cân bằng nước lưu vực. Đại lượng ΔS (mm) biến đổi ra sao theo P (mm)?", "Explore catchment water balance. How does ΔS (mm) vary with P (mm)?"⟩
  concepts := ["vong-tuan-hoan-nuoc", "dai-duong"]
  core := [
    ⟨"Bảo toàn khối lượng cho ΔS=P−ET−Q. Trong một tháng, giả sử bốc thoát hơi ET=60 mm và dòng chảy ra Q=35 mm quy về độ sâu trên lưu vực.", "Conservation of mass gives ΔS=P−ET−Q. Over a month take evapotranspiration ET=60 mm and runoff Q=35 mm as equivalent depths over the catchment."⟩,
    ⟨"P=120 mm → ΔS=25 mm", "P=120 mm → ΔS=25 mm"⟩,
    ⟨"ΔS âm nghĩa là giảm trữ lượng. Mô hình bỏ qua trao đổi nước ngầm qua ranh giới.", "Negative ΔS means depletion of stored water. The model neglects groundwater exchange across the boundary."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔΔS (mm)/ΔP (mm) trên toàn miền bằng (105 − (-95)) / (200 − (0)) ≈ 1.", "The average rate of change ΔΔS (mm)/ΔP (mm) over the full interval is (105 − (-95)) / (200 − (0)) ≈ 1."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại P (mm) = 120 cho 25. Sai lệch của mô hình so với đường cát tuyến là 25 − (25) ≈ 0.", "Linear interpolation between the endpoints at P (mm) = 120 predicts 25. The residual from the secant line is 25 − (25) ≈ 0."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính ΔS (mm) khi P (mm) = 120.", "Find ΔS (mm) for P (mm) = 120."⟩, a := ⟨"P=120 mm → ΔS=25 mm", "P=120 mm → ΔS=25 mm"⟩ },
    { q := ⟨"Khi P (mm) tăng từ 0 đến 200, độ biến thiên của ΔS (mm) bằng bao nhiêu?", "As P (mm) changes from 0 to 200, what is the net change in ΔS (mm)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 105 − (-95) ≈ 200", "Subtract the initial value from the final value: 105 − (-95) ≈ 200"⟩ }]
  scene := {
    alt := ⟨"Đồ thị ΔS (mm) theo P (mm) trên miền từ 0 tới 200.", "Graph of ΔS (mm) against P (mm) over the interval from 0 to 200."⟩
    altLong := ⟨"Bảo toàn khối lượng cho ΔS=P−ET−Q. Trong một tháng, giả sử bốc thoát hơi ET=60 mm và dòng chảy ra Q=35 mm quy về độ sâu trên lưu vực.", "Conservation of mass gives ΔS=P−ET−Q. Over a month take evapotranspiration ET=60 mm and runoff Q=35 mm as equivalent depths over the catchment."⟩
    caption := ⟨"Thay đổi P (mm) và so sánh với điểm chuẩn P=120 mm → ΔS=25 mm.", "Vary P (mm) and compare with the reference point P=120 mm → ΔS=25 mm."⟩
    labels := [⟨"first", ⟨"P (mm)", "P (mm)"⟩⟩, ⟨"result", ⟨"ΔS (mm)", "ΔS (mm)"⟩⟩]
  }
}
end Knowledge.Data.VongTuanHoanNuoc
