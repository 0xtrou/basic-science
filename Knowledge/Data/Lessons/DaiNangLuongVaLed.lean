import Knowledge.Basic
namespace Knowledge.Data.DaiNangLuongVaLed
open Knowledge

def facts : List Fact := [
  { id := "dai-nang-luong-va-led-model-0", concept := "dai-nang-luong", statement := ⟨"Trong bán dẫn vùng cấm thẳng, electron và lỗ trống gần mép vùng có thể tái hợp phát photon mà gần như không đổi động lượng tinh thể.", "In a direct-gap semiconductor, electrons and holes near band edges can recombine radiatively with little change in crystal momentum."⟩ },
  { id := "dai-nang-luong-va-led-model-1", concept := "led", statement := ⟨"Bước sóng tính trong chân không. Phân bố năng lượng hạt tải làm rộng phổ. Chuyển mức gián tiếp thường cần phonon trao đổi động lượng tinh thể.", "The wavelength is in vacuum. Carrier energy distributions broaden the spectrum. Indirect transitions usually require phonon exchange for crystal momentum balance."⟩ }]

def lesson : Option Lesson := some {
  slug := "dai-nang-luong-va-led"
  description := ⟨"Xét khe năng lượng và phổ led. Đại lượng λ (nm) biến đổi ra sao theo Eg (eV)?", "Explore band gaps and led spectra. How does λ (nm) vary with Eg (eV)?"⟩
  lead := ⟨"Ước tính năng lượng vùng cấm cho LED phát ở 450 nm.", "Estimate the gap for an LED emitting at 450 nm."⟩
  concepts := ["dai-nang-luong", "led"]
  core := [
    ⟨"Trong bán dẫn vùng cấm thẳng, electron và lỗ trống gần mép vùng có thể tái hợp phát photon mà gần như không đổi động lượng tinh thể.", "In a direct-gap semiconductor, electrons and holes near band edges can recombine radiatively with little change in crystal momentum."⟩,
    ⟨"$E_\\gamma=h\\nu\\approx E_g$", "$E_\\gamma=h\\nu\\approx E_g$"⟩,
    ⟨"$\\lambda_0\\approx\\frac{1240\\,\\mathrm{eV\\,nm}}{E_g}$", "$\\lambda_0\\approx\\frac{1240\\,\\mathrm{eV\\,nm}}{E_g}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Vùng năng lượng và photon", "**Prerequisites** · Energy bands and photons"⟩, ⟨"Năng lượng photon phát ra phụ thuộc cấu trúc vùng năng lượng vật liệu.", "Emitted photon energy depends on the material’s band structure."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$E_g$ là độ rộng vùng cấm. $\\lambda_0$ là bước sóng trong chân không.", "$E_g$ denotes band gap. $\\lambda_0$ denotes vacuum wavelength."⟩,
      ⟨"$E_g=E_{\\rm c,min}-E_{\\rm v,max}$", "$E_g=E_{\\rm c,min}-E_{\\rm v,max}$"⟩,
      ⟨"Bước sóng tính trong chân không. Phân bố năng lượng hạt tải làm rộng phổ. Chuyển mức gián tiếp thường cần phonon trao đổi động lượng tinh thể.", "The wavelength is in vacuum. Carrier energy distributions broaden the spectrum. Indirect transitions usually require phonon exchange for crystal momentum balance."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$E_g=2\\,\\mathrm{eV}$", "$E_g=2\\,\\mathrm{eV}$"⟩,
      ⟨"$\\lambda_0\\approx\\frac{1240}2\\,\\mathrm{nm}=620\\,\\mathrm{nm}$", "$\\lambda_0\\approx\\frac{1240}2\\,\\mathrm{nm}=620\\,\\mathrm{nm}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Đèn báo đỏ và xanh lam dùng vật liệu có vùng cấm khác nhau. Photon xanh lam có năng lượng lớn hơn nên thường cần bán dẫn vùng cấm rộng hơn.", "Red and blue indicator LEDs use different materials. Blue photons carry more energy and typically require a wider semiconductor band gap."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Báo cáo LED xanh độ sáng cao dựa trên dị cấu trúc nitride.", "Reports high-brightness blue LEDs based on nitride heterostructures."⟩] }]
  confusions := [⟨"Cực đại phổ thực có thể lệch khỏi năng lượng vùng cấm.", "The observed spectral peak can depart from the band gap."⟩]
  selfCheck := [
    { q := ⟨"Ước tính năng lượng vùng cấm cho LED phát ở 450 nm.", "Estimate the gap for an LED emitting at 450 nm."⟩, a := ⟨"$E_g\\approx(1240/450)\\,\\mathrm{eV}\\approx2.76\\,\\mathrm{eV}$", "$E_g\\approx(1240/450)\\,\\mathrm{eV}\\approx2.76\\,\\mathrm{eV}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\lambda_0(2E_g)=\\lambda_0(E_g)/2$", "$\\lambda_0(2E_g)=\\lambda_0(E_g)/2$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị λ (nm) theo Eg (eV) trên miền từ 1 tới 4.", "Graph of λ (nm) against Eg (eV) over the interval from 1 to 4."⟩
    altLong := ⟨"Trong bán dẫn vùng cấm thẳng, electron và lỗ trống gần mép vùng có thể tái hợp phát photon mà gần như không đổi động lượng tinh thể.", "In a direct-gap semiconductor, electrons and holes near band edges can recombine radiatively with little change in crystal momentum."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $E_g=2\\,\\mathrm{eV}$.", "Vary the input and check your prediction at $E_g=2\\,\\mathrm{eV}$."⟩
    labels := [⟨"first", ⟨"Eg (eV)", "Eg (eV)"⟩⟩, ⟨"result", ⟨"λ (nm)", "λ (nm)"⟩⟩]
  }
}
end Knowledge.Data.DaiNangLuongVaLed
