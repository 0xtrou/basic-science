import Knowledge.Basic
namespace Knowledge.Data.QuangDienVaPhoton
open Knowledge

def facts : List Fact := [
  { id := "quang-dien-va-photon-model-0", concept := "hieu-ung-quang-dien", statement := ⟨"Từ E=hf và f=c/λ trong chân không, năng lượng photon theo eV xấp xỉ 1240/λ khi λ tính bằng nm. Động năng cực đại của electron bật ra là E−Φ với Φ là công thoát.", "From E=hf and f=c/λ in vacuum, photon energy in eV is approximately 1240/λ for λ in nm. The maximum emitted electron kinetic energy is E−Φ for work function Φ."⟩ },
  { id := "quang-dien-va-photon-model-1", concept := "photon", statement := ⟨"Với Φ=4 eV và λ=400 nm, không có phát xạ một photon. Không diễn giải hiệu âm là động năng âm.", "With Φ=4 eV and λ=400 nm there is no single-photon emission. A negative difference is not negative kinetic energy."⟩ }]

def lesson : Option Lesson := some {
  slug := "quang-dien-va-photon"
  description := ⟨"Xét quang điện và năng lượng photon. Đại lượng E (eV) biến đổi ra sao theo λ (nm)?", "Explore photoemission and photon energy. How does E (eV) vary with λ (nm)?"⟩
  lead := ⟨"Xét quang điện và năng lượng photon. Đại lượng E (eV) biến đổi ra sao theo λ (nm)?", "Explore photoemission and photon energy. How does E (eV) vary with λ (nm)?"⟩
  concepts := ["hieu-ung-quang-dien", "photon"]
  core := [
    ⟨"Từ E=hf và f=c/λ trong chân không, năng lượng photon theo eV xấp xỉ 1240/λ khi λ tính bằng nm. Động năng cực đại của electron bật ra là E−Φ với Φ là công thoát.", "From E=hf and f=c/λ in vacuum, photon energy in eV is approximately 1240/λ for λ in nm. The maximum emitted electron kinetic energy is E−Φ for work function Φ."⟩,
    ⟨"λ=400 nm → E≈3.10 eV", "λ=400 nm → E≈3.10 eV"⟩,
    ⟨"Với Φ=4 eV và λ=400 nm, không có phát xạ một photon. Không diễn giải hiệu âm là động năng âm.", "With Φ=4 eV and λ=400 nm there is no single-photon emission. A negative difference is not negative kinetic energy."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔE (eV)/Δλ (nm) trên toàn miền bằng (1.55 − (6.2)) / (800 − (200)) ≈ -0.00775.", "The average rate of change ΔE (eV)/Δλ (nm) over the full interval is (1.55 − (6.2)) / (800 − (200)) ≈ -0.00775."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại λ (nm) = 400 cho 4.65. Sai lệch của mô hình so với đường cát tuyến là 3.1 − (4.65) ≈ -1.55.", "Linear interpolation between the endpoints at λ (nm) = 400 predicts 4.65. The residual from the secant line is 3.1 − (4.65) ≈ -1.55."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính E (eV) khi λ (nm) = 400.", "Find E (eV) for λ (nm) = 400."⟩, a := ⟨"λ=400 nm → E≈3.10 eV", "λ=400 nm → E≈3.10 eV"⟩ },
    { q := ⟨"Khi λ (nm) tăng từ 200 đến 800, độ biến thiên của E (eV) bằng bao nhiêu?", "As λ (nm) changes from 200 to 800, what is the net change in E (eV)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 1.55 − (6.2) ≈ -4.65", "Subtract the initial value from the final value: 1.55 − (6.2) ≈ -4.65"⟩ }]
  scene := {
    alt := ⟨"Đồ thị E (eV) theo λ (nm) trên miền từ 200 tới 800.", "Graph of E (eV) against λ (nm) over the interval from 200 to 800."⟩
    altLong := ⟨"Từ E=hf và f=c/λ trong chân không, năng lượng photon theo eV xấp xỉ 1240/λ khi λ tính bằng nm. Động năng cực đại của electron bật ra là E−Φ với Φ là công thoát.", "From E=hf and f=c/λ in vacuum, photon energy in eV is approximately 1240/λ for λ in nm. The maximum emitted electron kinetic energy is E−Φ for work function Φ."⟩
    caption := ⟨"Thay đổi λ (nm) và so sánh với điểm chuẩn λ=400 nm → E≈3.10 eV.", "Vary λ (nm) and compare with the reference point λ=400 nm → E≈3.10 eV."⟩
    labels := [⟨"first", ⟨"λ (nm)", "λ (nm)"⟩⟩, ⟨"result", ⟨"E (eV)", "E (eV)"⟩⟩]
  }
}
end Knowledge.Data.QuangDienVaPhoton
