import Knowledge.Basic
namespace Knowledge.Data.NguyenTuBoQuangPho
open Knowledge

def facts : List Fact := [
  { id := "nguyen-tu-bo-quang-pho-model-0", concept := "mau-bo", statement := ⟨"Trong gần đúng Coulomb phi tương đối tính, lấy mốc năng lượng tại ion hóa. Dãy Balmer gồm các chuyển mức phát xạ về mức thứ hai.", "In the nonrelativistic Coulomb approximation set zero energy at ionization. Balmer emission lines end on the second level."⟩ },
  { id := "nguyen-tu-bo-quang-pho-model-1", concept := "quang-pho-vach", statement := ⟨"Lấy năng lượng đầu trừ năng lượng cuối. Các vạch hội tụ khi số lượng tử chính tăng. Mô hình bỏ qua cấu trúc tinh tế và hiệu chỉnh khối lượng rút gọn.", "Subtract final energy from initial energy. Lines converge as the principal quantum number increases. Fine structure and reduced mass corrections are omitted."⟩ }]

def lesson : Option Lesson := some {
  slug := "nguyen-tu-bo-quang-pho"
  description := ⟨"Xét phổ hydro và chuyển mức. Đại lượng λ (nm) biến đổi ra sao theo n?", "Explore hydrogen spectra and transitions. How does λ (nm) vary with n?"⟩
  lead := ⟨"Tìm giới hạn bước sóng khi mức đầu tiến tới ngưỡng ion hóa.", "Find the limiting wavelength as the initial level approaches ionization."⟩
  concepts := ["mau-bo", "quang-pho-vach"]
  core := [
    ⟨"Trong gần đúng Coulomb phi tương đối tính, lấy mốc năng lượng tại ion hóa. Dãy Balmer gồm các chuyển mức phát xạ về mức thứ hai.", "In the nonrelativistic Coulomb approximation set zero energy at ionization. Balmer emission lines end on the second level."⟩,
    ⟨"$E_n=-\\frac{13.6\\,\\mathrm{eV}}{n^2}$", "$E_n=-\\frac{13.6\\,\\mathrm{eV}}{n^2}$"⟩,
    ⟨"$\\frac{hc}{\\lambda}=13.6\\,\\mathrm{eV}\\left(\\frac14-\\frac1{n^2}\\right),\\quad n\\ge3$", "$\\frac{hc}{\\lambda}=13.6\\,\\mathrm{eV}\\left(\\frac14-\\frac1{n^2}\\right),\\quad n\\ge3$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Mức năng lượng nguyên tử", "**Prerequisites** · Atomic energy levels"⟩, ⟨"Các vạch khả kiến của hydro tạo thành một dãy hội tụ.", "Visible hydrogen lines form a converging series."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$n$ là số lượng tử chính ban đầu. $E_n$ là năng lượng mức đầu.", "$n$ denotes initial principal quantum number. $E_n$ denotes initial level energy."⟩,
      ⟨"$E_\\gamma=E_n-E_2>0$", "$E_\\gamma=E_n-E_2>0$"⟩,
      ⟨"Lấy năng lượng đầu trừ năng lượng cuối. Các vạch hội tụ khi số lượng tử chính tăng. Mô hình bỏ qua cấu trúc tinh tế và hiệu chỉnh khối lượng rút gọn.", "Subtract final energy from initial energy. Lines converge as the principal quantum number increases. Fine structure and reduced mass corrections are omitted."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$n=3$", "$n=3$"⟩,
      ⟨"$\\lambda\\approx\\frac{1240}{13.6(1/4-1/9)}\\,\\mathrm{nm}\\approx656.47\\,\\mathrm{nm}$", "$\\lambda\\approx\\frac{1240}{13.6(1/4-1/9)}\\,\\mathrm{nm}\\approx656.47\\,\\mathrm{nm}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Vùng đỏ trong ảnh tinh vân thường được chụp qua kính lọc gần 656 nm để chọn vạch hydro H-alpha. Bộ lọc làm giảm ánh sáng nền ngoài dải này.", "Red regions in nebula photographs are often captured through a filter near 656 nm that isolates hydrogen H-alpha emission and suppresses background light outside that band."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Khảo sát ánh sáng dư trong phổ Balmer sau kích thích.", "Examines afterglow in the Balmer spectrum following excitation."⟩] }]
  confusions := [⟨"Hệ số năng lượng làm tròn chỉ cho bước sóng xấp xỉ, không dùng để hiệu chuẩn quang phổ.", "Rounded energy constants give approximate lines unsuitable for spectrometer calibration."⟩]
  selfCheck := [
    { q := ⟨"Tìm giới hạn bước sóng khi mức đầu tiến tới ngưỡng ion hóa.", "Find the limiting wavelength as the initial level approaches ionization."⟩, a := ⟨"$\\lambda_\\infty\\approx\\frac{1240}{3.4}\\,\\mathrm{nm}\\approx365\\,\\mathrm{nm}$", "$\\lambda_\\infty\\approx\\frac{1240}{3.4}\\,\\mathrm{nm}\\approx365\\,\\mathrm{nm}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\Delta E_{42}>\\Delta E_{32}\\Rightarrow\\lambda_{42}<\\lambda_{32}$", "$\\Delta E_{42}>\\Delta E_{32}\\Rightarrow\\lambda_{42}<\\lambda_{32}$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị λ (nm) theo n trên miền từ 3 tới 12.", "Graph of λ (nm) against n over the interval from 3 to 12."⟩
    altLong := ⟨"Trong gần đúng Coulomb phi tương đối tính, lấy mốc năng lượng tại ion hóa. Dãy Balmer gồm các chuyển mức phát xạ về mức thứ hai.", "In the nonrelativistic Coulomb approximation set zero energy at ionization. Balmer emission lines end on the second level."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $n=3$.", "Vary the input and check your prediction at $n=3$."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"λ (nm)", "λ (nm)"⟩⟩]
  }
}
end Knowledge.Data.NguyenTuBoQuangPho
