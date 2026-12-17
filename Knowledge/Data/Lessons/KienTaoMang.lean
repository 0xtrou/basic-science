import Knowledge.Basic
namespace Knowledge.Data.KienTaoMang
open Knowledge

def facts : List Fact := [
  { id := "kien-tao-mang-model-0", concept := "cau-tao-trai-dat", statement := ⟨"Khoảng cách mở rộng qua sống núi đại dương là tích phân vận tốc tách tương đối theo phương vuông góc với sống núi.", "Opening across an ocean ridge is the time integral of relative spreading velocity normal to the ridge."⟩ },
  { id := "kien-tao-mang-model-1", concept := "kien-tao-mang", statement := ⟨"Một triệu năm nhân với một xentimét mỗi năm cho mười kilômét. Chỉ chia đôi tốc độ khi hai mảng tách đối xứng so với sống núi.", "One centimetre per year accumulates ten kilometres in a million years. Halve the rate only for symmetric spreading about the ridge."⟩ }]

def lesson : Option Lesson := some {
  slug := "kien-tao-mang"
  description := ⟨"Xét động học mảng kiến tạo. Đại lượng d (km) biến đổi ra sao theo t (Myr)?", "Explore plate kinematics. How does d (km) vary with t (Myr)?"⟩
  lead := ⟨"Với sự tách đối xứng, đá mười triệu năm tuổi ở cách trục bao xa?", "Under symmetric spreading, how far from the axis is ten-million-year-old crust?"⟩
  concepts := ["cau-tao-trai-dat", "kien-tao-mang"]
  core := [
    ⟨"Khoảng cách mở rộng qua sống núi đại dương là tích phân vận tốc tách tương đối theo phương vuông góc với sống núi.", "Opening across an ocean ridge is the time integral of relative spreading velocity normal to the ridge."⟩,
    ⟨"$d=\\int_0^t v_{\\rm rel}(s)\\,ds$", "$d=\\int_0^t v_{\\rm rel}(s)\\,ds$"⟩,
    ⟨"$v_{\\rm rel}=3\\,\\mathrm{cm/yr}=30\\,\\mathrm{km/Myr}$", "$v_{\\rm rel}=3\\,\\mathrm{cm/yr}=30\\,\\mathrm{km/Myr}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Vận tốc tương đối và đổi đơn vị", "**Prerequisites** · Relative speed and unit conversion"⟩, ⟨"Tuổi đá tăng khi đi xa sống núi giữa đại dương, lưu lại lịch sử mở rộng đáy biển.", "Crust ages away from ocean ridges, recording seafloor spreading."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$v_{\\rm rel}$ là tốc độ tách toàn phần. $t$ là thời gian từ lúc hình thành vỏ.", "$v_{\\rm rel}$ denotes full spreading rate. $t$ denotes elapsed time since crust formation."⟩,
      ⟨"$d=v_{\\rm rel}t\\quad(v_{\\rm rel}=\\mathrm{const})$", "$d=v_{\\rm rel}t\\quad(v_{\\rm rel}=\\mathrm{const})$"⟩,
      ⟨"Một triệu năm nhân với một xentimét mỗi năm cho mười kilômét. Chỉ chia đôi tốc độ khi hai mảng tách đối xứng so với sống núi.", "One centimetre per year accumulates ten kilometres in a million years. Halve the rate only for symmetric spreading about the ridge."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$t=20\\,\\mathrm{Myr}$", "$t=20\\,\\mathrm{Myr}$"⟩,
      ⟨"$d=(30\\times20)\\,\\mathrm{km}=600\\,\\mathrm{km}$", "$d=(30\\times20)\\,\\mathrm{km}=600\\,\\mathrm{km}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Vệt GPS khi đi bộ có thể lệch vài mét chỉ trong một phút. Hai mảng tách nhau 3 cm mỗi năm phải mất một thế kỷ mới tăng khoảng cách 3 m. Muốn thấy chuyển động này cần chuỗi đo ổn định lâu dài.", "A walking GPS track can wander metres in a minute. Plates separating at 3 cm per year need a century to move 3 m apart. Detecting that motion takes stable long-term measurements."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Tổng hợp dữ liệu địa vật lý để ước lượng chuyển động tương đối của các mảng.", "Combines geophysical constraints to estimate relative plate motions."⟩] }]
  confusions := [⟨"Khoảng cách giữa hai mảng khác khoảng cách từ một mảng tới trục sống núi.", "Total opening differs from the distance travelled by one flank relative to the ridge."⟩]
  selfCheck := [
    { q := ⟨"Với sự tách đối xứng, đá mười triệu năm tuổi ở cách trục bao xa?", "Under symmetric spreading, how far from the axis is ten-million-year-old crust?"⟩, a := ⟨"$d_{\\rm side}=\\tfrac12(30)(10)\\,\\mathrm{km}=150\\,\\mathrm{km}$", "$d_{\\rm side}=\\tfrac12(30)(10)\\,\\mathrm{km}=150\\,\\mathrm{km}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$0.03\\times10^6\\,\\mathrm m=30\\,\\mathrm{km}$", "$0.03\\times10^6\\,\\mathrm m=30\\,\\mathrm{km}$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị d (km) theo t (Myr) trên miền từ 0 tới 100.", "Graph of d (km) against t (Myr) over the interval from 0 to 100."⟩
    altLong := ⟨"Khoảng cách mở rộng qua sống núi đại dương là tích phân vận tốc tách tương đối theo phương vuông góc với sống núi.", "Opening across an ocean ridge is the time integral of relative spreading velocity normal to the ridge."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $t=20\\,\\mathrm{Myr}$.", "Vary the input and check your prediction at $t=20\\,\\mathrm{Myr}$."⟩
    labels := [⟨"first", ⟨"t (Myr)", "t (Myr)"⟩⟩, ⟨"result", ⟨"d (km)", "d (km)"⟩⟩]
  }
}
end Knowledge.Data.KienTaoMang
