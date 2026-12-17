import Knowledge.Basic
namespace Knowledge.Data.Laze
open Knowledge

def facts : List Fact := [
  { id := "laze-model-0", concept := "laze", statement := ⟨"Phát xạ kích thích trong môi trường đảo mật độ có thể khuếch đại ánh sáng. Với hệ số khuếch đại cường độ không đổi, tích phân theo chiều dài truyền.", "Stimulated emission in an inverted medium can amplify light. Integrate along the path for constant intensity gain coefficient."⟩ }]

def lesson : Option Lesson := some {
  slug := "laze"
  description := ⟨"Xét phát xạ kích thích và ngưỡng laser. Đại lượng Iout/Iin biến đổi ra sao theo gL?", "Explore stimulated emission and laser threshold. How does Iout/Iin vary with gL?"⟩
  lead := ⟨"Giải phương trình ngưỡng để tìm hệ số khuếch đại cần thiết.", "Solve the threshold condition for the required gain coefficient."⟩
  concepts := ["laze"]
  core := [
    ⟨"Phát xạ kích thích trong môi trường đảo mật độ có thể khuếch đại ánh sáng. Với hệ số khuếch đại cường độ không đổi, tích phân theo chiều dài truyền.", "Stimulated emission in an inverted medium can amplify light. Integrate along the path for constant intensity gain coefficient."⟩,
    ⟨"$\\frac{dI}{dz}=gI,\\quad\\frac{I_{\\rm out}}{I_{\\rm in}}=e^{gL}$", "$\\frac{dI}{dz}=gI,\\quad\\frac{I_{\\rm out}}{I_{\\rm in}}=e^{gL}$"⟩,
    ⟨"$R_1R_2e^{2(g_{\\rm th}-\\alpha)L}=1$", "$R_1R_2e^{2(g_{\\rm th}-\\alpha)L}=1$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Hàm mũ và phản xạ", "**Prerequisites** · Exponentials and reflection"⟩, ⟨"Môi trường khuếch đại chỉ duy trì dao động khi bù đủ tổn thất khứ hồi.", "An amplifying medium sustains oscillation only when round-trip losses are covered."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$g$ là hệ số khuếch đại cường độ. $\\alpha$ là hệ số suy hao cường độ phân bố.", "$g$ denotes intensity gain coefficient. $\\alpha$ denotes distributed intensity loss coefficient."⟩,
      ⟨"$\\int_{I_{\\rm in}}^{I_{\\rm out}}\\frac{dI}{I}=gL$", "$\\int_{I_{\\rm in}}^{I_{\\rm out}}\\frac{dI}{I}=gL$"⟩,
      ⟨"Đồ thị là khuếch đại một lượt chưa bão hòa. Tại ngưỡng của một mode cộng hưởng, hai hệ số phản xạ công suất và suy hao phân bố cân bằng khuếch đại khứ hồi.", "The plot is unsaturated single-pass gain. At threshold for a resonant mode, two power reflectivities and distributed loss balance round-trip amplification."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$gL=1$", "$gL=1$"⟩,
      ⟨"$I_{\\rm out}/I_{\\rm in}=e^1\\approx2.718$", "$I_{\\rm out}/I_{\\rm in}=e^1\\approx2.718$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Máy đọc mã vạch laser quét một vệt sáng hẹp qua các vạch. Buồng cộng hưởng trong diode duy trì chùm sáng khi khuếch đại đủ bù tổn thất. Cảm biến đọc lượng ánh sáng phản xạ.", "A laser barcode reader sweeps a narrow spot across bars. The diode cavity sustains light when gain compensates losses. A sensor reads the reflected intensity."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Maiman báo cáo phát xạ quang kích thích trong ruby.", "Maiman reports stimulated optical radiation in ruby."⟩] }]
  confusions := [⟨"Khuếch đại một lượt lớn hơn một chưa bảo đảm đạt ngưỡng dao động.", "Single-pass amplification above unity does not guarantee oscillation."⟩]
  selfCheck := [
    { q := ⟨"Giải phương trình ngưỡng để tìm hệ số khuếch đại cần thiết.", "Solve the threshold condition for the required gain coefficient."⟩, a := ⟨"$g_{\\rm th}=\\alpha+\\frac1{2L}\\ln\\frac1{R_1R_2}$", "$g_{\\rm th}=\\alpha+\\frac1{2L}\\ln\\frac1{R_1R_2}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\ln(1/(R_1R_2))>0$", "$\\ln(1/(R_1R_2))>0$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị Iout/Iin theo gL trên miền từ 0 tới 3.", "Graph of Iout/Iin against gL over the interval from 0 to 3."⟩
    altLong := ⟨"Phát xạ kích thích trong môi trường đảo mật độ có thể khuếch đại ánh sáng. Với hệ số khuếch đại cường độ không đổi, tích phân theo chiều dài truyền.", "Stimulated emission in an inverted medium can amplify light. Integrate along the path for constant intensity gain coefficient."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $gL=1$.", "Vary the input and check your prediction at $gL=1$."⟩
    labels := [⟨"first", ⟨"gL", "gL"⟩⟩, ⟨"result", ⟨"Iout/Iin", "Iout/Iin"⟩⟩]
  }
}
end Knowledge.Data.Laze
