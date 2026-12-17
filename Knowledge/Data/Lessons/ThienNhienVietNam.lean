import Knowledge.Basic
namespace Knowledge.Data.ThienNhienVietNam
open Knowledge

def facts : List Fact := [
  { id := "gio-mua-model-0", concept := "nhiet-dung-bien", statement := ⟨"Cân bằng nhiệt lượng ròng trên một đơn vị diện tích với biến thiên nội năng của lớp nước trộn đều. Độ sâu lớn hơn làm tăng nhiệt dung trên diện tích.", "Balance net heat per area against the internal energy change of a well-mixed water layer. More depth increases heat capacity per area."⟩ },
  { id := "gio-mua-model-1", concept := "gio-mua", statement := ⟨"Tương phản nhiệt đất và biển góp phần tạo gradient áp suất theo mùa. Phương trình nhiệt này chưa mô tả chuyển động quay, đối lưu ẩm hay hướng gió.", "Land–sea thermal contrast contributes to seasonal pressure gradients. This heat budget omits rotation, moist convection and wind direction."⟩ }]

def lesson : Option Lesson := some {
  slug := "gio-mua"
  description := ⟨"Xét nhiệt dung và gió mùa. Đại lượng ΔT (K) biến đổi ra sao theo H (m)?", "Explore heat capacity and monsoons. How does ΔT (K) vary with H (m)?"⟩
  lead := ⟨"Độ sâu nào giới hạn độ tăng nhiệt ở một kelvin với cùng nhiệt lượng?", "Which depth limits warming to one kelvin at the same heat input?"⟩
  concepts := ["nhiet-dung-bien", "gio-mua"]
  core := [
    ⟨"Cân bằng nhiệt lượng ròng trên một đơn vị diện tích với biến thiên nội năng của lớp nước trộn đều. Độ sâu lớn hơn làm tăng nhiệt dung trên diện tích.", "Balance net heat per area against the internal energy change of a well-mixed water layer. More depth increases heat capacity per area."⟩,
    ⟨"$Q_A=C_VH\\Delta T,\\quad C_V=4.1\\,\\mathrm{MJ/(m^3\\,K)}$", "$Q_A=C_VH\\Delta T,\\quad C_V=4.1\\,\\mathrm{MJ/(m^3\\,K)}$"⟩,
    ⟨"$\\Delta T=\\frac{100\\,\\mathrm{MJ/m^2}}{C_VH}$", "$\\Delta T=\\frac{100\\,\\mathrm{MJ/m^2}}{C_VH}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Nhiệt dung và cân bằng nhiệt", "**Prerequisites** · Heat capacity and thermal balance"⟩, ⟨"Biển có thể tích nhiệt trong lớp nước sâu hơn lớp đất được làm nóng theo mùa.", "The ocean stores seasonal heat over a deeper layer than land."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$C_V$ là nhiệt dung thể tích. $H$ là độ sâu lớp trộn.", "$C_V$ denotes volumetric heat capacity. $H$ denotes mixed-layer depth."⟩,
      ⟨"$C_A=C_VH,\\quad\\Delta T=Q_A/C_A$", "$C_A=C_VH,\\quad\\Delta T=Q_A/C_A$"⟩,
      ⟨"Tương phản nhiệt đất và biển góp phần tạo gradient áp suất theo mùa. Phương trình nhiệt này chưa mô tả chuyển động quay, đối lưu ẩm hay hướng gió.", "Land–sea thermal contrast contributes to seasonal pressure gradients. This heat budget omits rotation, moist convection and wind direction."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$H=10\\,\\mathrm m$", "$H=10\\,\\mathrm m$"⟩,
      ⟨"$\\Delta T=\\frac{100}{4.1(10)}\\,\\mathrm K\\approx2.44\\,\\mathrm K$", "$\\Delta T=\\frac{100}{4.1(10)}\\,\\mathrm K\\approx2.44\\,\\mathrm K$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Ra biển buổi trưa, cát thường nóng nhanh hơn nước. Nước trộn nhiệt xuống sâu nên cùng một lượng nhiệt trải trên nhiều vật chất hơn. Chênh lệch nhiệt này góp phần tạo gió biển.", "At midday beach sand often warms faster than seawater. Mixing spreads heat through a deeper water layer. The temperature difference helps drive a sea breeze."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Khảo sát quan hệ giữa tương phản nhiệt đất biển và gió mùa hè châu Á.", "Investigates the link between land–sea thermal contrast and the Asian summer monsoon."⟩] }]
  confusions := [⟨"Sử dụng phần năng lượng thực sự được giữ lại sau khi trừ tổn thất nhiệt.", "Use net stored energy after thermal losses."⟩]
  selfCheck := [
    { q := ⟨"Độ sâu nào giới hạn độ tăng nhiệt ở một kelvin với cùng nhiệt lượng?", "Which depth limits warming to one kelvin at the same heat input?"⟩, a := ⟨"$H=\\frac{100}{4.1}\\,\\mathrm m\\approx24.39\\,\\mathrm m$", "$H=\\frac{100}{4.1}\\,\\mathrm m\\approx24.39\\,\\mathrm m$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\Delta T(2H)=\\Delta T(H)/2$", "$\\Delta T(2H)=\\Delta T(H)/2$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị ΔT (K) theo H (m) trên miền từ 1 tới 50.", "Graph of ΔT (K) against H (m) over the interval from 1 to 50."⟩
    altLong := ⟨"Cân bằng nhiệt lượng ròng trên một đơn vị diện tích với biến thiên nội năng của lớp nước trộn đều. Độ sâu lớn hơn làm tăng nhiệt dung trên diện tích.", "Balance net heat per area against the internal energy change of a well-mixed water layer. More depth increases heat capacity per area."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $H=10\\,\\mathrm m$.", "Vary the input and check your prediction at $H=10\\,\\mathrm m$."⟩
    labels := [⟨"first", ⟨"H (m)", "H (m)"⟩⟩, ⟨"result", ⟨"ΔT (K)", "ΔT (K)"⟩⟩]
  }
}
end Knowledge.Data.ThienNhienVietNam
