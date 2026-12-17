import Knowledge.Basic
namespace Knowledge.Data.TraiDatQuayMatTroiMua
open Knowledge

def facts : List Fact := [
  { id := "trai-dat-quay-mat-troi-mua-model-0", concept := "trai-dat-quanh-mat-troi", statement := ⟨"Tại trưa Mặt Trời, góc thiên đỉnh bằng độ lớn hiệu giữa vĩ độ và xích vĩ Mặt Trời. Đồ thị lấy vĩ độ bốn mươi độ Bắc.", "At solar noon, zenith angle equals the absolute difference between latitude and solar declination. The plot uses forty degrees north."⟩ },
  { id := "trai-dat-quay-mat-troi-mua-model-1", concept := "bon-mua", statement := ⟨"Độ nghiêng trục làm xích vĩ biến thiên theo mùa. Tổng bức xạ ngày còn phụ thuộc độ dài ngày và khí quyển.", "Axial tilt makes declination vary seasonally. Daily irradiation also depends on daylight duration and the atmosphere."⟩ }]

def lesson : Option Lesson := some {
  slug := "trai-dat-quay-mat-troi-mua"
  description := ⟨"Xét độ nghiêng trục và mùa. Đại lượng α (°) biến đổi ra sao theo δ (°)?", "Explore obliquity and seasons. How does α (°) vary with δ (°)?"⟩
  lead := ⟨"Tính độ cao Mặt Trời vào điểm chí mùa đông ở Bắc bán cầu, bỏ qua khúc xạ.", "Find the northern winter solstice noon elevation, neglecting refraction."⟩
  concepts := ["trai-dat-quanh-mat-troi", "bon-mua"]
  core := [
    ⟨"Tại trưa Mặt Trời, góc thiên đỉnh bằng độ lớn hiệu giữa vĩ độ và xích vĩ Mặt Trời. Đồ thị lấy vĩ độ bốn mươi độ Bắc.", "At solar noon, zenith angle equals the absolute difference between latitude and solar declination. The plot uses forty degrees north."⟩,
    ⟨"$z=\\lvert\\varphi-\\delta\\rvert,\\quad\\varphi=40^\\circ$", "$z=\\lvert\\varphi-\\delta\\rvert,\\quad\\varphi=40^\\circ$"⟩,
    ⟨"$\\alpha=90^\\circ-z$", "$\\alpha=90^\\circ-z$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Vĩ độ và góc thiên đỉnh", "**Prerequisites** · Latitude and zenith angle"⟩, ⟨"Độ nghiêng trục làm thay đổi cả góc chiếu và thời lượng ban ngày.", "Axial tilt changes both incidence angle and daylight duration."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$\\varphi$ là vĩ độ người quan sát. $\\delta$ là xích vĩ Mặt Trời.", "$\\varphi$ denotes observer latitude. $\\delta$ denotes solar declination."⟩,
      ⟨"$\\sin\\alpha=\\sin\\varphi\\sin\\delta+\\cos\\varphi\\cos\\delta$", "$\\sin\\alpha=\\sin\\varphi\\sin\\delta+\\cos\\varphi\\cos\\delta$"⟩,
      ⟨"Độ nghiêng trục làm xích vĩ biến thiên theo mùa. Tổng bức xạ ngày còn phụ thuộc độ dài ngày và khí quyển.", "Axial tilt makes declination vary seasonally. Daily irradiation also depends on daylight duration and the atmosphere."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\delta=10^\\circ$", "$\\delta=10^\\circ$"⟩,
      ⟨"$\\alpha=90^\\circ-30^\\circ=60^\\circ$", "$\\alpha=90^\\circ-30^\\circ=60^\\circ$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Ở vĩ độ 40° Bắc, nắng trưa mùa đông chiếu sâu vào phòng có cửa sổ hướng nam hơn mùa hè. So sánh góc cao Mặt Trời giúp chọn độ vươn của mái hiên.", "At 40° north, winter noon sunlight reaches farther into a south-facing room than summer sunlight. Comparing solar elevations helps size an overhang."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Tính bức xạ tới trong mười triệu năm qua từ biến đổi quỹ đạo.", "Computes past insolation over ten million years from orbital changes."⟩] }]
  confusions := [⟨"Xích vĩ là tọa độ của Mặt Trời trên thiên cầu. Vĩ độ mô tả vị trí người quan sát.", "Declination locates the Sun on the celestial sphere. Latitude locates the observer."⟩]
  selfCheck := [
    { q := ⟨"Tính độ cao Mặt Trời vào điểm chí mùa đông ở Bắc bán cầu, bỏ qua khúc xạ.", "Find the northern winter solstice noon elevation, neglecting refraction."⟩, a := ⟨"$\\alpha=90^\\circ-\\lvert40^\\circ+23.44^\\circ\\rvert=26.56^\\circ$", "$\\alpha=90^\\circ-\\lvert40^\\circ+23.44^\\circ\\rvert=26.56^\\circ$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\alpha(0^\\circ)=90^\\circ-40^\\circ=50^\\circ$", "$\\alpha(0^\\circ)=90^\\circ-40^\\circ=50^\\circ$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị α (°) theo δ (°) trên miền từ -23 tới 23.", "Graph of α (°) against δ (°) over the interval from -23 to 23."⟩
    altLong := ⟨"Tại trưa Mặt Trời, góc thiên đỉnh bằng độ lớn hiệu giữa vĩ độ và xích vĩ Mặt Trời. Đồ thị lấy vĩ độ bốn mươi độ Bắc.", "At solar noon, zenith angle equals the absolute difference between latitude and solar declination. The plot uses forty degrees north."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $\\delta=10^\\circ$.", "Vary the input and check your prediction at $\\delta=10^\\circ$."⟩
    labels := [⟨"first", ⟨"δ (°)", "δ (°)"⟩⟩, ⟨"result", ⟨"α (°)", "α (°)"⟩⟩]
  }
}
end Knowledge.Data.TraiDatQuayMatTroiMua
