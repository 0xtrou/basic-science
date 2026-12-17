import Knowledge.Basic
namespace Knowledge.Data.DongDatVaNuiLua
open Knowledge

def facts : List Fact := [
  { id := "dong-dat-va-nui-lua-model-0", concept := "song-dia-chan", statement := ⟨"Hai sóng địa chấn phát cùng lúc. Trong môi trường đồng nhất, trừ thời gian đến của sóng dọc khỏi thời gian đến của sóng ngang để loại thời điểm phát.", "Two seismic waves start together. In a homogeneous medium, subtract the compressional arrival time from the shear arrival time to eliminate origin time."⟩ },
  { id := "dong-dat-va-nui-lua-model-1", concept := "nui-lua", statement := ⟨"Với vận tốc sóng dọc và ngang lần lượt là sáu và ba phẩy năm kilômét mỗi giây, một trạm chỉ xác định khoảng cách tới chấn tiêu. Phân lớp làm tia sóng đổi hướng.", "At P and S speeds of six and three and a half kilometres per second, one station constrains only distance to the focus. Layering bends ray paths."⟩ }]

def lesson : Option Lesson := some {
  slug := "dong-dat-va-nui-lua"
  description := ⟨"Xét địa chấn học và cấu trúc sâu. Đại lượng d (km) biến đổi ra sao theo Δt (s)?", "Explore seismology and deep structure. How does d (km) vary with Δt (s)?"⟩
  lead := ⟨"Nếu độ trễ có độ không đảm bảo chuẩn nửa giây và vận tốc đã biết thì độ không đảm bảo khoảng cách là bao nhiêu?", "For known speeds and half a second of standard delay uncertainty, find distance uncertainty."⟩
  concepts := ["song-dia-chan", "nui-lua"]
  core := [
    ⟨"Hai sóng địa chấn phát cùng lúc. Trong môi trường đồng nhất, trừ thời gian đến của sóng dọc khỏi thời gian đến của sóng ngang để loại thời điểm phát.", "Two seismic waves start together. In a homogeneous medium, subtract the compressional arrival time from the shear arrival time to eliminate origin time."⟩,
    ⟨"$\\Delta t=d\\left(\\frac1{v_S}-\\frac1{v_P}\\right)$", "$\\Delta t=d\\left(\\frac1{v_S}-\\frac1{v_P}\\right)$"⟩,
    ⟨"$d=\\frac{v_Pv_S}{v_P-v_S}\\Delta t$", "$d=\\frac{v_Pv_S}{v_P-v_S}\\Delta t$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Tốc độ truyền sóng", "**Prerequisites** · Wave propagation speed"⟩, ⟨"Một trận động đất tạo nhiều loại sóng đến trạm vào những thời điểm khác nhau.", "An earthquake produces several wave types arriving at different times."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$v_P$ là tốc độ sóng dọc. $v_S$ là tốc độ sóng ngang.", "$v_P$ denotes compressional speed. $v_S$ denotes shear speed."⟩,
      ⟨"$t_P=t_0+d/v_P,\\quad t_S=t_0+d/v_S$", "$t_P=t_0+d/v_P,\\quad t_S=t_0+d/v_S$"⟩,
      ⟨"Với vận tốc sóng dọc và ngang lần lượt là sáu và ba phẩy năm kilômét mỗi giây, một trạm chỉ xác định khoảng cách tới chấn tiêu. Phân lớp làm tia sóng đổi hướng.", "At P and S speeds of six and three and a half kilometres per second, one station constrains only distance to the focus. Layering bends ray paths."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\Delta t=10\\,\\mathrm s$", "$\\Delta t=10\\,\\mathrm s$"⟩,
      ⟨"$d=\\frac{6(3.5)}{6-3.5}(10)\\,\\mathrm{km}=84\\,\\mathrm{km}$", "$d=\\frac{6(3.5)}{6-3.5}(10)\\,\\mathrm{km}=84\\,\\mathrm{km}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Nếu bản tin địa chấn ghi hai đợt sóng P và S tới một trạm cách nhau 10 giây, mô hình trong bài cho khoảng cách tới chấn tiêu khoảng 84 km. Một trạm chưa cho biết hướng.", "If an earthquake report shows P and S arrivals ten seconds apart, the lesson model places the focus about 84 km from that station. One station alone cannot give direction."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"PREM mô tả cấu trúc Trái Đất theo bán kính, giải thích giới hạn của giả thiết vận tốc đều.", "PREM describes radial Earth structure and exposes the limits of uniform wave speeds."⟩] }]
  confusions := [⟨"Khoảng cách đến chấn tiêu là khoảng cách xiên. Chấn tâm là hình chiếu lên mặt đất.", "Hypocentral distance is a slant distance. The epicentre is the surface projection."⟩]
  selfCheck := [
    { q := ⟨"Nếu độ trễ có độ không đảm bảo chuẩn nửa giây và vận tốc đã biết thì độ không đảm bảo khoảng cách là bao nhiêu?", "For known speeds and half a second of standard delay uncertainty, find distance uncertainty."⟩, a := ⟨"$u_d=(8.4\\,\\mathrm{km/s})(0.5\\,\\mathrm s)=4.2\\,\\mathrm{km}$", "$u_d=(8.4\\,\\mathrm{km/s})(0.5\\,\\mathrm s)=4.2\\,\\mathrm{km}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$d>0:\\ d/v_P<d/v_S$", "$d>0:\\ d/v_P<d/v_S$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị d (km) theo Δt (s) trên miền từ 1 tới 60.", "Graph of d (km) against Δt (s) over the interval from 1 to 60."⟩
    altLong := ⟨"Hai sóng địa chấn phát cùng lúc. Trong môi trường đồng nhất, trừ thời gian đến của sóng dọc khỏi thời gian đến của sóng ngang để loại thời điểm phát.", "Two seismic waves start together. In a homogeneous medium, subtract the compressional arrival time from the shear arrival time to eliminate origin time."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $\\Delta t=10\\,\\mathrm s$.", "Vary the input and check your prediction at $\\Delta t=10\\,\\mathrm s$."⟩
    labels := [⟨"first", ⟨"Δt (s)", "Δt (s)"⟩⟩, ⟨"result", ⟨"d (km)", "d (km)"⟩⟩]
  }
}
end Knowledge.Data.DongDatVaNuiLua
