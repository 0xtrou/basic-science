import Knowledge.Basic
namespace Knowledge.Data.DaiNangLuongVaLed
open Knowledge

def facts : List Fact := [
  { id := "dai-nang-luong-va-led-model-0", concept := "dai-nang-luong", statement := ⟨"Trong bán dẫn vùng cấm trực tiếp, electron và lỗ trống có thể tái hợp phát photon. Nếu E photon xấp xỉ Eg, từ E=hc/λ suy ra λ≈1240/Eg nm.", "In a direct-gap semiconductor electrons and holes can recombine radiatively. If photon energy is close to Eg, E=hc/λ gives λ≈1240/Eg nm."⟩ },
  { id := "dai-nang-luong-va-led-model-1", concept := "led", statement := ⟨"Nhiệt độ và phân bố hạt tải làm rộng phổ. Vật liệu vùng cấm gián tiếp thường cần phonon để bảo toàn động lượng tinh thể.", "Temperature and carrier distributions broaden the spectrum. Indirect transitions generally need a phonon to conserve crystal momentum."⟩ }]

def lesson : Option Lesson := some {
  slug := "dai-nang-luong-va-led"
  description := ⟨"Xét khe năng lượng và phổ led. Đại lượng λ (nm) biến đổi ra sao theo Eg (eV)?", "Explore band gaps and led spectra. How does λ (nm) vary with Eg (eV)?"⟩
  lead := ⟨"Xét khe năng lượng và phổ led. Đại lượng λ (nm) biến đổi ra sao theo Eg (eV)?", "Explore band gaps and led spectra. How does λ (nm) vary with Eg (eV)?"⟩
  concepts := ["dai-nang-luong", "led"]
  core := [
    ⟨"Trong bán dẫn vùng cấm trực tiếp, electron và lỗ trống có thể tái hợp phát photon. Nếu E photon xấp xỉ Eg, từ E=hc/λ suy ra λ≈1240/Eg nm.", "In a direct-gap semiconductor electrons and holes can recombine radiatively. If photon energy is close to Eg, E=hc/λ gives λ≈1240/Eg nm."⟩,
    ⟨"Eg=2 eV → λ≈620 nm", "Eg=2 eV → λ≈620 nm"⟩,
    ⟨"Nhiệt độ và phân bố hạt tải làm rộng phổ. Vật liệu vùng cấm gián tiếp thường cần phonon để bảo toàn động lượng tinh thể.", "Temperature and carrier distributions broaden the spectrum. Indirect transitions generally need a phonon to conserve crystal momentum."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình Δλ (nm)/ΔEg (eV) trên toàn miền bằng (310 − (1240)) / (4 − (1)) ≈ -310.", "The average rate of change Δλ (nm)/ΔEg (eV) over the full interval is (310 − (1240)) / (4 − (1)) ≈ -310."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại Eg (eV) = 2 cho 930. Sai lệch của mô hình so với đường cát tuyến là 620 − (930) ≈ -310.", "Linear interpolation between the endpoints at Eg (eV) = 2 predicts 930. The residual from the secant line is 620 − (930) ≈ -310."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính λ (nm) khi Eg (eV) = 2.", "Find λ (nm) for Eg (eV) = 2."⟩, a := ⟨"Eg=2 eV → λ≈620 nm", "Eg=2 eV → λ≈620 nm"⟩ },
    { q := ⟨"Khi Eg (eV) tăng từ 1 đến 4, độ biến thiên của λ (nm) bằng bao nhiêu?", "As Eg (eV) changes from 1 to 4, what is the net change in λ (nm)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 310 − (1240) ≈ -930", "Subtract the initial value from the final value: 310 − (1240) ≈ -930"⟩ }]
  scene := {
    alt := ⟨"Đồ thị λ (nm) theo Eg (eV) trên miền từ 1 tới 4.", "Graph of λ (nm) against Eg (eV) over the interval from 1 to 4."⟩
    altLong := ⟨"Trong bán dẫn vùng cấm trực tiếp, electron và lỗ trống có thể tái hợp phát photon. Nếu E photon xấp xỉ Eg, từ E=hc/λ suy ra λ≈1240/Eg nm.", "In a direct-gap semiconductor electrons and holes can recombine radiatively. If photon energy is close to Eg, E=hc/λ gives λ≈1240/Eg nm."⟩
    caption := ⟨"Thay đổi Eg (eV) và so sánh với điểm chuẩn Eg=2 eV → λ≈620 nm.", "Vary Eg (eV) and compare with the reference point Eg=2 eV → λ≈620 nm."⟩
    labels := [⟨"first", ⟨"Eg (eV)", "Eg (eV)"⟩⟩, ⟨"result", ⟨"λ (nm)", "λ (nm)"⟩⟩]
  }
}
end Knowledge.Data.DaiNangLuongVaLed
