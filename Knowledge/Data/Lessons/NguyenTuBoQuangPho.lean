import Knowledge.Basic
namespace Knowledge.Data.NguyenTuBoQuangPho
open Knowledge

def facts : List Fact := [
  { id := "nguyen-tu-bo-quang-pho-model-0", concept := "mau-bo", statement := ⟨"Trong gần đúng hydro phi tương đối tính, Eₙ≈−13,6/n² eV. Chuyển từ n về 2 phát photon có năng lượng 13,6(1/4−1/n²) eV, nên λ≈1240/ΔE nm.", "For nonrelativistic hydrogen, Eₙ≈−13.6/n² eV. A transition from n to 2 emits a photon of energy 13.6(1/4−1/n²) eV, giving λ≈1240/ΔE nm."⟩ },
  { id := "nguyen-tu-bo-quang-pho-model-1", concept := "quang-pho-vach", statement := ⟨"Các vạch Balmer hội tụ về giới hạn khi n tăng. Mô hình bỏ qua cấu trúc tinh tế và hiệu chỉnh khối lượng rút gọn.", "Balmer lines converge as n increases. This model neglects fine structure and reduced mass corrections."⟩ }]

def lesson : Option Lesson := some {
  slug := "nguyen-tu-bo-quang-pho"
  description := ⟨"Xét phổ hydro và chuyển mức. Đại lượng λ (nm) biến đổi ra sao theo n?", "Explore hydrogen spectra and transitions. How does λ (nm) vary with n?"⟩
  lead := ⟨"Xét phổ hydro và chuyển mức. Đại lượng λ (nm) biến đổi ra sao theo n?", "Explore hydrogen spectra and transitions. How does λ (nm) vary with n?"⟩
  concepts := ["mau-bo", "quang-pho-vach"]
  core := [
    ⟨"Trong gần đúng hydro phi tương đối tính, Eₙ≈−13,6/n² eV. Chuyển từ n về 2 phát photon có năng lượng 13,6(1/4−1/n²) eV, nên λ≈1240/ΔE nm.", "For nonrelativistic hydrogen, Eₙ≈−13.6/n² eV. A transition from n to 2 emits a photon of energy 13.6(1/4−1/n²) eV, giving λ≈1240/ΔE nm."⟩,
    ⟨"n=3 → λ≈656.47 nm", "n=3 → λ≈656.47 nm"⟩,
    ⟨"Các vạch Balmer hội tụ về giới hạn khi n tăng. Mô hình bỏ qua cấu trúc tinh tế và hiệu chỉnh khối lượng rút gọn.", "Balmer lines converge as n increases. This model neglects fine structure and reduced mass corrections."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình Δλ (nm)/Δn trên toàn miền bằng (375.126 − (656.471)) / (12 − (3)) ≈ -31.2605.", "The average rate of change Δλ (nm)/Δn over the full interval is (375.126 − (656.471)) / (12 − (3)) ≈ -31.2605."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại n = 3 cho 656.471. Sai lệch của mô hình so với đường cát tuyến là 656.471 − (656.471) ≈ 0.", "Linear interpolation between the endpoints at n = 3 predicts 656.471. The residual from the secant line is 656.471 − (656.471) ≈ 0."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính λ (nm) khi n = 3.", "Find λ (nm) for n = 3."⟩, a := ⟨"n=3 → λ≈656.47 nm", "n=3 → λ≈656.47 nm"⟩ },
    { q := ⟨"Khi n tăng từ 3 đến 12, độ biến thiên của λ (nm) bằng bao nhiêu?", "As n changes from 3 to 12, what is the net change in λ (nm)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 375.13 − (656.47) ≈ -281.34", "Subtract the initial value from the final value: 375.13 − (656.47) ≈ -281.34"⟩ }]
  scene := {
    alt := ⟨"Đồ thị λ (nm) theo n trên miền từ 3 tới 12.", "Graph of λ (nm) against n over the interval from 3 to 12."⟩
    altLong := ⟨"Trong gần đúng hydro phi tương đối tính, Eₙ≈−13,6/n² eV. Chuyển từ n về 2 phát photon có năng lượng 13,6(1/4−1/n²) eV, nên λ≈1240/ΔE nm.", "For nonrelativistic hydrogen, Eₙ≈−13.6/n² eV. A transition from n to 2 emits a photon of energy 13.6(1/4−1/n²) eV, giving λ≈1240/ΔE nm."⟩
    caption := ⟨"Thay đổi n và so sánh với điểm chuẩn n=3 → λ≈656.47 nm.", "Vary n and compare with the reference point n=3 → λ≈656.47 nm."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"λ (nm)", "λ (nm)"⟩⟩]
  }
}
end Knowledge.Data.NguyenTuBoQuangPho
