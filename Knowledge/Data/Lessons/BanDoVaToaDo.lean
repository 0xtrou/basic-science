import Knowledge.Basic
namespace Knowledge.Data.BanDoVaToaDo
open Knowledge

def facts : List Fact := [
  { id := "ban-do-va-toa-do-model-0", concept := "toa-do-dia-li", statement := ⟨"Cắt Trái Đất hình cầu bằng mặt phẳng vĩ tuyến. Bán kính đường tròn thu được là hình chiếu của bán kính Trái Đất lên mặt phẳng xích đạo.", "Slice a spherical Earth along a parallel. Its radius is the projection of Earth's radius onto the equatorial plane."⟩ },
  { id := "ban-do-va-toa-do-model-1", concept := "ti-le-ban-do", statement := ⟨"Đổi một độ kinh tuyến sang radian trước khi tính độ dài cung. Cung vĩ tuyến thường không phải đường ngắn nhất trên mặt cầu.", "Convert one degree of longitude to radians before computing arc length. A parallel generally does not follow a shortest path on the sphere."⟩ }]

def lesson : Option Lesson := some {
  slug := "ban-do-va-toa-do"
  description := ⟨"Xét hình học cầu và tọa độ. Đại lượng s (km) biến đổi ra sao theo φ (°)?", "Explore spherical geometry and coordinates. How does s (km) vary with φ (°)?"⟩
  lead := ⟨"Ở vĩ độ nào phía bắc độ dài này giảm còn một nửa so với xích đạo?", "At which northern latitude is this length half its equatorial value?"⟩
  concepts := ["toa-do-dia-li", "ti-le-ban-do"]
  core := [
    ⟨"Cắt Trái Đất hình cầu bằng mặt phẳng vĩ tuyến. Bán kính đường tròn thu được là hình chiếu của bán kính Trái Đất lên mặt phẳng xích đạo.", "Slice a spherical Earth along a parallel. Its radius is the projection of Earth's radius onto the equatorial plane."⟩,
    ⟨"$r=R\\cos\\varphi,\\quad R=6371\\,\\mathrm{km}$", "$r=R\\cos\\varphi,\\quad R=6371\\,\\mathrm{km}$"⟩,
    ⟨"$s=r\\Delta\\lambda,\\quad\\Delta\\lambda=\\frac{\\pi}{180}\\,\\mathrm{rad}$", "$s=r\\Delta\\lambda,\\quad\\Delta\\lambda=\\frac{\\pi}{180}\\,\\mathrm{rad}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Radian và độ dài cung", "**Prerequisites** · Radians and arc length"⟩, ⟨"Các kinh tuyến hội tụ ở cực nên một ô lưới góc không có chiều rộng cố định.", "Meridians converge at the poles, so angular grid cells vary in width."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$\\varphi$ là vĩ độ. $\\Delta\\lambda$ là độ chênh kinh độ.", "$\\varphi$ denotes latitude. $\\Delta\\lambda$ denotes longitude difference."⟩,
      ⟨"$\\frac{s}{2\\pi r}=\\frac{1}{360}\\quad(r>0)$", "$\\frac{s}{2\\pi r}=\\frac{1}{360}\\quad(r>0)$"⟩,
      ⟨"Đổi một độ kinh tuyến sang radian trước khi tính độ dài cung. Cung vĩ tuyến thường không phải đường ngắn nhất trên mặt cầu.", "Convert one degree of longitude to radians before computing arc length. A parallel generally does not follow a shortest path on the sphere."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\varphi=60^\\circ$", "$\\varphi=60^\\circ$"⟩,
      ⟨"$s=\\frac{\\pi(6371)}{360}\\,\\mathrm{km}\\approx55.60\\,\\mathrm{km}$", "$s=\\frac{\\pi(6371)}{360}\\,\\mathrm{km}\\approx55.60\\,\\mathrm{km}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Trên bản đồ điện thoại, đi về phía đông một độ kinh tuyến ở vĩ độ 60° chỉ dài khoảng 56 km, bằng nửa quãng đường ở xích đạo. Không thể đổi mọi độ kinh tuyến sang cùng số kilômét.", "On a phone map, one degree east along the 60° parallel covers about 56 km, half the equatorial distance. Longitude degrees have no single conversion to kilometres."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Phát triển thuật toán đường trắc địa trên ellipsoid để tính khoảng cách chính xác.", "Develops ellipsoidal geodesic algorithms for precise distances."⟩] }]
  confusions := [⟨"Gần cực, chênh lệch kinh độ lớn vẫn có thể tương ứng với khoảng cách nhỏ.", "Near a pole even a large longitude difference can span a short distance."⟩]
  selfCheck := [
    { q := ⟨"Ở vĩ độ nào phía bắc độ dài này giảm còn một nửa so với xích đạo?", "At which northern latitude is this length half its equatorial value?"⟩, a := ⟨"$\\cos\\varphi=\\tfrac12\\Rightarrow\\varphi=60^\\circ$", "$\\cos\\varphi=\\tfrac12\\Rightarrow\\varphi=60^\\circ$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\cos(-\\varphi)=\\cos\\varphi$", "$\\cos(-\\varphi)=\\cos\\varphi$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị s (km) theo φ (°) trên miền từ 0 tới 90.", "Graph of s (km) against φ (°) over the interval from 0 to 90."⟩
    altLong := ⟨"Cắt Trái Đất hình cầu bằng mặt phẳng vĩ tuyến. Bán kính đường tròn thu được là hình chiếu của bán kính Trái Đất lên mặt phẳng xích đạo.", "Slice a spherical Earth along a parallel. Its radius is the projection of Earth's radius onto the equatorial plane."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $\\varphi=60^\\circ$.", "Vary the input and check your prediction at $\\varphi=60^\\circ$."⟩
    labels := [⟨"first", ⟨"φ (°)", "φ (°)"⟩⟩, ⟨"result", ⟨"s (km)", "s (km)"⟩⟩]
  }
}
end Knowledge.Data.BanDoVaToaDo
