import Knowledge.Basic
namespace Knowledge.Data.TraiDatTuQuay
open Knowledge

def facts : List Fact := [
  { id := "trai-dat-tu-quay-model-0", concept := "trai-dat-tu-quay", statement := ⟨"Chọn chiều đông là chiều dương. Một ngày Mặt Trời trung bình tương ứng với một vòng quay so với Mặt Trời trung bình.", "Take east as positive. A mean solar day corresponds to one rotation relative to the mean Sun."⟩ },
  { id := "trai-dat-tu-quay-model-1", concept := "mui-gio", statement := ⟨"Địa điểm ở phía đông có giờ Mặt Trời trung bình đi trước. So sánh theo chu kỳ một ngày. Ngày sao ngắn hơn vì Trái Đất còn chuyển động trên quỹ đạo.", "Mean solar time is ahead to the east. Compare times modulo one day. A sidereal day is shorter because Earth also moves in its orbit."⟩ }]

def lesson : Option Lesson := some {
  slug := "trai-dat-tu-quay"
  description := ⟨"Xét tốc độ góc và thời gian mặt trời. Đại lượng Δt (h) biến đổi ra sao theo Δλ (°)?", "Explore angular velocity and solar time. How does Δt (h) vary with Δλ (°)?"⟩
  lead := ⟨"Đi về phía tây ba mươi độ làm giờ thay đổi thế nào?", "What is the shift thirty degrees west?"⟩
  concepts := ["trai-dat-tu-quay", "mui-gio"]
  core := [
    ⟨"Chọn chiều đông là chiều dương. Một ngày Mặt Trời trung bình tương ứng với một vòng quay so với Mặt Trời trung bình.", "Take east as positive. A mean solar day corresponds to one rotation relative to the mean Sun."⟩,
    ⟨"$\\omega=\\frac{360^\\circ}{24\\,\\mathrm h}=15^\\circ/\\mathrm h$", "$\\omega=\\frac{360^\\circ}{24\\,\\mathrm h}=15^\\circ/\\mathrm h$"⟩,
    ⟨"$\\Delta t=\\frac{\\Delta\\lambda}{\\omega}$", "$\\Delta t=\\frac{\\Delta\\lambda}{\\omega}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Vận tốc góc và kinh độ", "**Prerequisites** · Angular speed and longitude"⟩, ⟨"Đồng hồ Mặt Trời theo vị trí biểu kiến của Mặt Trời, đồng hồ chuẩn dùng thời gian đều.", "Sundials follow apparent solar motion while standard clocks keep uniform time."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$\\Delta\\lambda$ là độ chênh kinh độ có dấu. $\\omega$ là tốc độ góc Mặt Trời trung bình.", "$\\Delta\\lambda$ denotes signed difference in longitude. $\\omega$ denotes mean solar angular rate."⟩,
      ⟨"$1^\\circ\\longleftrightarrow 4\\,\\mathrm{min}$", "$1^\\circ\\longleftrightarrow 4\\,\\mathrm{min}$"⟩,
      ⟨"Địa điểm ở phía đông có giờ Mặt Trời trung bình đi trước. So sánh theo chu kỳ một ngày. Ngày sao ngắn hơn vì Trái Đất còn chuyển động trên quỹ đạo.", "Mean solar time is ahead to the east. Compare times modulo one day. A sidereal day is shorter because Earth also moves in its orbit."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\Delta\\lambda=45^\\circ$", "$\\Delta\\lambda=45^\\circ$"⟩,
      ⟨"$\\Delta t=\\frac{45}{15}\\,\\mathrm h=3\\,\\mathrm h$", "$\\Delta t=\\frac{45}{15}\\,\\mathrm h=3\\,\\mathrm h$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Hai nơi dùng cùng giờ đồng hồ nhưng cách nhau 15° kinh độ có giờ trưa Mặt Trời lệch khoảng một tiếng. Nơi phía đông thấy Mặt Trời qua kinh tuyến trước.", "Two places sharing a clock time but 15° apart in longitude experience solar noon about an hour apart. The eastern location reaches solar noon first."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Khảo sát cách đọc giờ chuẩn bằng đồng hồ Mặt Trời.", "Examines a sundial designed to indicate standard time."⟩] }]
  confusions := [⟨"Giờ Mặt Trời trung bình không nhất thiết trùng giờ đồng hồ địa phương.", "Local civil time need not match mean solar time."⟩]
  selfCheck := [
    { q := ⟨"Đi về phía tây ba mươi độ làm giờ thay đổi thế nào?", "What is the shift thirty degrees west?"⟩, a := ⟨"$\\Delta t=\\frac{-30^\\circ}{15^\\circ/\\mathrm h}=-2\\,\\mathrm h$", "$\\Delta t=\\frac{-30^\\circ}{15^\\circ/\\mathrm h}=-2\\,\\mathrm h$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\Delta t(15^\\circ)=1\\,\\mathrm h=60\\,\\mathrm{min}$", "$\\Delta t(15^\\circ)=1\\,\\mathrm h=60\\,\\mathrm{min}$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị Δt (h) theo Δλ (°) trên miền từ -180 tới 180.", "Graph of Δt (h) against Δλ (°) over the interval from -180 to 180."⟩
    altLong := ⟨"Chọn chiều đông là chiều dương. Một ngày Mặt Trời trung bình tương ứng với một vòng quay so với Mặt Trời trung bình.", "Take east as positive. A mean solar day corresponds to one rotation relative to the mean Sun."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $\\Delta\\lambda=45^\\circ$.", "Vary the input and check your prediction at $\\Delta\\lambda=45^\\circ$."⟩
    labels := [⟨"first", ⟨"Δλ (°)", "Δλ (°)"⟩⟩, ⟨"result", ⟨"Δt (h)", "Δt (h)"⟩⟩]
  }
}
end Knowledge.Data.TraiDatTuQuay
