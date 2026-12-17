import Knowledge.Basic
namespace Knowledge.Data.HeMatTroi
open Knowledge

def facts : List Fact := [
  { id := "he-mat-troi-model-0", concept := "he-mat-troi", statement := ⟨"Với quỹ đạo tròn, hấp dẫn cung cấp gia tốc hướng tâm. Thay vận tốc bằng chu vi chia cho chu kỳ.", "For a circular orbit, gravity supplies centripetal acceleration. Replace speed by circumference divided by period."⟩ }]

def lesson : Option Lesson := some {
  slug := "he-mat-troi"
  description := ⟨"Xét cơ học quỹ đạo kepler. Đại lượng T (yr) biến đổi ra sao theo a (AU)?", "Explore keplerian orbital dynamics. How does T (yr) vary with a (AU)?"⟩
  lead := ⟨"Chu kỳ thay đổi ra sao nếu bán trục lớn tăng gấp đôi ở cùng khối lượng?", "How does doubling the semimajor axis affect period at fixed mass?"⟩
  concepts := ["he-mat-troi"]
  core := [
    ⟨"Với quỹ đạo tròn, hấp dẫn cung cấp gia tốc hướng tâm. Thay vận tốc bằng chu vi chia cho chu kỳ.", "For a circular orbit, gravity supplies centripetal acceleration. Replace speed by circumference divided by period."⟩,
    ⟨"$\\frac{GM}{a^2}=\\frac{v^2}a,\\quad v=\\frac{2\\pi a}T$", "$\\frac{GM}{a^2}=\\frac{v^2}a,\\quad v=\\frac{2\\pi a}T$"⟩,
    ⟨"$T^2=\\frac{4\\pi^2a^3}{GM}$", "$T^2=\\frac{4\\pi^2a^3}{GM}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Hấp dẫn Newton và gia tốc hướng tâm", "**Prerequisites** · Newtonian gravity and centripetal acceleration"⟩, ⟨"Chu kỳ có thể đo từ xa ngay cả khi kính thiên văn không phân giải được quỹ đạo.", "Periods can be measured even when a telescope cannot resolve an orbit."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$G$ là hằng số hấp dẫn. $M$ là khối lượng chi phối chuyển động tương đối.", "$G$ denotes gravitational constant. $M$ denotes mass governing relative motion."⟩,
      ⟨"$\\frac{T}{1\\,\\mathrm{yr}}\\approx\\left(\\frac{a}{1\\,\\mathrm{AU}}\\right)^{3/2}$", "$\\frac{T}{1\\,\\mathrm{yr}}\\approx\\left(\\frac{a}{1\\,\\mathrm{AU}}\\right)^{3/2}$"⟩,
      ⟨"Với elip, dùng bán trục lớn. Trong bài toán hai vật, khối lượng trong công thức là tổng hai khối lượng. Đồ thị lấy Mặt Trời làm vật trung tâm và bỏ qua khối lượng hành tinh.", "For ellipses use the semimajor axis. In the two-body problem use the total mass. The plot assumes a solar primary and negligible planet mass."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$a=4\\,\\mathrm{AU}$", "$a=4\\,\\mathrm{AU}$"⟩,
      ⟨"$T\\approx4^{3/2}\\,\\mathrm{yr}=8\\,\\mathrm{yr}$", "$T\\approx4^{3/2}\\,\\mathrm{yr}=8\\,\\mathrm{yr}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Khi xem truyền hình vệ tinh, chảo thu có thể đứng yên vì vệ tinh địa tĩnh quay cùng tốc độ góc với Trái Đất. Chu kỳ một ngày sao quyết định bán kính quỹ đạo tròn trên xích đạo.", "A satellite TV dish can stay fixed because a geostationary satellite matches Earth’s rotation. A period of one sidereal day determines its circular equatorial orbit radius."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Dùng vận tốc xuyên tâm để phát hiện vật đồng hành quanh sao kiểu Mặt Trời.", "Reports a companion to a solar-type star through radial velocities."⟩] }]
  confusions := [⟨"Với elip, bán kính tức thời thay đổi dù bán trục lớn cố định.", "On an ellipse the instantaneous radius varies even at fixed semimajor axis."⟩]
  selfCheck := [
    { q := ⟨"Chu kỳ thay đổi ra sao nếu bán trục lớn tăng gấp đôi ở cùng khối lượng?", "How does doubling the semimajor axis affect period at fixed mass?"⟩, a := ⟨"$\\frac{T(2a)}{T(a)}=2^{3/2}\\approx2.83$", "$\\frac{T(2a)}{T(a)}=2^{3/2}\\approx2.83$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$T(2a)=\\sqrt8\\,T(a)$", "$T(2a)=\\sqrt8\\,T(a)$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị T (yr) theo a (AU) trên miền từ 1 tới 30.", "Graph of T (yr) against a (AU) over the interval from 1 to 30."⟩
    altLong := ⟨"Với quỹ đạo tròn, hấp dẫn cung cấp gia tốc hướng tâm. Thay vận tốc bằng chu vi chia cho chu kỳ.", "For a circular orbit, gravity supplies centripetal acceleration. Replace speed by circumference divided by period."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $a=4\\,\\mathrm{AU}$.", "Vary the input and check your prediction at $a=4\\,\\mathrm{AU}$."⟩
    labels := [⟨"first", ⟨"a (AU)", "a (AU)"⟩⟩, ⟨"result", ⟨"T (yr)", "T (yr)"⟩⟩]
  }
}
end Knowledge.Data.HeMatTroi
