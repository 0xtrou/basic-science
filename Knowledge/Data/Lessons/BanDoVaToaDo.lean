import Knowledge.Basic
namespace Knowledge.Data.BanDoVaToaDo
open Knowledge

def facts : List Fact := [
  { id := "ban-do-va-toa-do-model-0", concept := "toa-do-dia-li", statement := ⟨"Trên mặt cầu bán kính R, vĩ tuyến có bán kính R cos φ. Một độ kinh tuyến tính dọc vĩ tuyến ứng với cung s=πR cos φ/180, lấy R=6371 km.", "On a sphere of radius R the parallel at latitude φ has radius R cos φ. One degree of longitude along it spans s=πR cos φ/180 with R=6371 km."⟩ },
  { id := "ban-do-va-toa-do-model-1", concept := "ti-le-ban-do", statement := ⟨"Cung vĩ tuyến thường không phải đường ngắn nhất trên mặt cầu. Khi đo chính xác cần mô hình ellipsoid.", "A parallel generally does not follow the shortest path. Precision surveying requires an ellipsoid."⟩ }]

def lesson : Option Lesson := some {
  slug := "ban-do-va-toa-do"
  description := ⟨"Xét hình học cầu và tọa độ. Đại lượng s (km) biến đổi ra sao theo φ (°)?", "Explore spherical geometry and coordinates. How does s (km) vary with φ (°)?"⟩
  lead := ⟨"Xét hình học cầu và tọa độ. Đại lượng s (km) biến đổi ra sao theo φ (°)?", "Explore spherical geometry and coordinates. How does s (km) vary with φ (°)?"⟩
  concepts := ["toa-do-dia-li", "ti-le-ban-do"]
  core := [
    ⟨"Trên mặt cầu bán kính R, vĩ tuyến có bán kính R cos φ. Một độ kinh tuyến tính dọc vĩ tuyến ứng với cung s=πR cos φ/180, lấy R=6371 km.", "On a sphere of radius R the parallel at latitude φ has radius R cos φ. One degree of longitude along it spans s=πR cos φ/180 with R=6371 km."⟩,
    ⟨"φ=60° → s≈55.60 km", "φ=60° → s≈55.60 km"⟩,
    ⟨"Cung vĩ tuyến thường không phải đường ngắn nhất trên mặt cầu. Khi đo chính xác cần mô hình ellipsoid.", "A parallel generally does not follow the shortest path. Precision surveying requires an ellipsoid."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình Δs (km)/Δφ (°) trên toàn miền bằng (6.80873e-15 − (111.195)) / (90 − (0)) ≈ -1.2355.", "The average rate of change Δs (km)/Δφ (°) over the full interval is (6.80873e-15 − (111.195)) / (90 − (0)) ≈ -1.2355."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại φ (°) = 60 cho 37.065. Sai lệch của mô hình so với đường cát tuyến là 55.5975 − (37.065) ≈ 18.532.", "Linear interpolation between the endpoints at φ (°) = 60 predicts 37.065. The residual from the secant line is 55.5975 − (37.065) ≈ 18.532."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính s (km) khi φ (°) = 60.", "Find s (km) for φ (°) = 60."⟩, a := ⟨"φ=60° → s≈55.60 km", "φ=60° → s≈55.60 km"⟩ },
    { q := ⟨"Khi φ (°) tăng từ 0 đến 90, độ biến thiên của s (km) bằng bao nhiêu?", "As φ (°) changes from 0 to 90, what is the net change in s (km)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 6.8087e-15 − (111.19) ≈ -111.19", "Subtract the initial value from the final value: 6.8087e-15 − (111.19) ≈ -111.19"⟩ }]
  scene := {
    alt := ⟨"Đồ thị s (km) theo φ (°) trên miền từ 0 tới 90.", "Graph of s (km) against φ (°) over the interval from 0 to 90."⟩
    altLong := ⟨"Trên mặt cầu bán kính R, vĩ tuyến có bán kính R cos φ. Một độ kinh tuyến tính dọc vĩ tuyến ứng với cung s=πR cos φ/180, lấy R=6371 km.", "On a sphere of radius R the parallel at latitude φ has radius R cos φ. One degree of longitude along it spans s=πR cos φ/180 with R=6371 km."⟩
    caption := ⟨"Thay đổi φ (°) và so sánh với điểm chuẩn φ=60° → s≈55.60 km.", "Vary φ (°) and compare with the reference point φ=60° → s≈55.60 km."⟩
    labels := [⟨"first", ⟨"φ (°)", "φ (°)"⟩⟩, ⟨"result", ⟨"s (km)", "s (km)"⟩⟩]
  }
}
end Knowledge.Data.BanDoVaToaDo
