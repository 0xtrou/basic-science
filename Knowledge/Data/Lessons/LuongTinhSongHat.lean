import Knowledge.Basic
namespace Knowledge.Data.LuongTinhSongHat
open Knowledge

def facts : List Fact := [
  { id := "luong-tinh-song-hat-model-0", concept := "song-hat-de-broglie", statement := ⟨"Một electron ban đầu gần đứng yên được gia tốc qua hiệu điện thế dương theo độ lớn. Chuyển công của điện trường thành động năng.", "An initially slow electron accelerates through a potential rise. Convert the work of the field to kinetic energy."⟩ }]

def lesson : Option Lesson := some {
  slug := "luong-tinh-song-hat"
  description := ⟨"Xét sóng vật chất de broglie. Đại lượng λ (nm) biến đổi ra sao theo U (V)?", "Explore de broglie matter waves. How does λ (nm) vary with U (V)?"⟩
  lead := ⟨"Muốn giảm bước sóng còn một phần ba phải tăng điện áp bao nhiêu lần?", "By what factor must voltage increase to cut wavelength to one third?"⟩
  concepts := ["song-hat-de-broglie"]
  core := [
    ⟨"Một electron ban đầu gần đứng yên được gia tốc qua hiệu điện thế dương theo độ lớn. Chuyển công của điện trường thành động năng.", "An initially slow electron accelerates through a potential rise. Convert the work of the field to kinetic energy."⟩,
    ⟨"$\\frac{p^2}{2m_e}=eU,\\quad\\lambda=\\frac hp$", "$\\frac{p^2}{2m_e}=eU,\\quad\\lambda=\\frac hp$"⟩,
    ⟨"$\\lambda=\\frac h{\\sqrt{2m_e eU}}$", "$\\lambda=\\frac h{\\sqrt{2m_e eU}}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Động lượng và động năng", "**Prerequisites** · Momentum and kinetic energy"⟩, ⟨"Chùm electron cũng tạo cực đại nhiễu xạ khi đi qua cấu trúc tuần hoàn.", "Electron beams form diffraction peaks from periodic structures."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$e$ là độ lớn điện tích electron. $p$ là độ lớn động lượng.", "$e$ denotes elementary charge. $p$ denotes momentum magnitude."⟩,
      ⟨"$p=\\sqrt{2m_e eU},\\quad eU\\ll m_e c^2$", "$p=\\sqrt{2m_e eU},\\quad eU\\ll m_e c^2$"⟩,
      ⟨"Đồ thị dùng hệ số gần đúng khi điện áp tính bằng volt và bước sóng tính bằng nanomét. Động năng phải nhỏ so với năng lượng nghỉ.", "The plot uses a rounded coefficient for volts and nanometres. Kinetic energy must be small compared with rest energy."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$U=100\\,\\mathrm V$", "$U=100\\,\\mathrm V$"⟩,
      ⟨"$\\lambda\\approx\\frac{1.226}{\\sqrt{100}}\\,\\mathrm{nm}=0.1226\\,\\mathrm{nm}$", "$\\lambda\\approx\\frac{1.226}{\\sqrt{100}}\\,\\mathrm{nm}=0.1226\\,\\mathrm{nm}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Ảnh phóng đại bề mặt sợi vải trên nhãn sản phẩm đôi khi đến từ kính hiển vi điện tử. Bước sóng electron ngắn cho phép phân giải chi tiết nhỏ hơn ánh sáng khả kiến, dù thấu kính vẫn giới hạn độ nét.", "Magnified fabric fibres in product images may be photographed with an electron microscope. Short electron wavelengths allow finer detail than visible light, though lens quality still limits resolution."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Ghi nhận tán xạ electron trên đơn tinh thể nickel, bằng chứng về tính sóng.", "Reports electron scattering by a nickel crystal as evidence of wave behavior."⟩] }]
  confusions := [⟨"Ở điện áp rất cao cần dùng quan hệ năng lượng và động lượng tương đối tính.", "At high voltage use the relativistic energy–momentum relation."⟩]
  selfCheck := [
    { q := ⟨"Muốn giảm bước sóng còn một phần ba phải tăng điện áp bao nhiêu lần?", "By what factor must voltage increase to cut wavelength to one third?"⟩, a := ⟨"$U'/U=(\\lambda/\\lambda')^2=9$", "$U'/U=(\\lambda/\\lambda')^2=9$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\lambda(4U)/\\lambda(U)=1/\\sqrt4$", "$\\lambda(4U)/\\lambda(U)=1/\\sqrt4$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị λ (nm) theo U (V) trên miền từ 1 tới 200.", "Graph of λ (nm) against U (V) over the interval from 1 to 200."⟩
    altLong := ⟨"Một electron ban đầu gần đứng yên được gia tốc qua hiệu điện thế dương theo độ lớn. Chuyển công của điện trường thành động năng.", "An initially slow electron accelerates through a potential rise. Convert the work of the field to kinetic energy."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $U=100\\,\\mathrm V$.", "Vary the input and check your prediction at $U=100\\,\\mathrm V$."⟩
    labels := [⟨"first", ⟨"U (V)", "U (V)"⟩⟩, ⟨"result", ⟨"λ (nm)", "λ (nm)"⟩⟩]
  }
}
end Knowledge.Data.LuongTinhSongHat
