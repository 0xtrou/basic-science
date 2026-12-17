import Knowledge.Basic
namespace Knowledge.Data.DatVaSinhQuyen
open Knowledge

def facts : List Fact := [
  { id := "dat-va-sinh-quyen-model-0", concept := "tho-nhuong", statement := ⟨"Độ ẩm thể tích là phần thể tích đất khối do nước chiếm. Cộng đóng góp của từng lớp mỏng để tính độ sâu nước tương đương.", "Volumetric moisture is the fraction of bulk soil volume occupied by water. Sum thin layers to obtain equivalent water depth."⟩ },
  { id := "dat-va-sinh-quyen-model-1", concept := "quan-xa-sinh-vat", statement := ⟨"Chỉ đưa độ ẩm ra ngoài tích phân khi lớp đồng nhất. Lực giữ nước của đất làm một phần nước không sẵn có cho rễ.", "Only take moisture outside the integral for a uniform profile. Soil retention makes some water unavailable to roots."⟩ }]

def lesson : Option Lesson := some {
  slug := "dat-va-sinh-quyen"
  description := ⟨"Xét thủy văn đất và sinh quyển. Đại lượng W (mm) biến đổi ra sao theo θ?", "Explore soil hydrology and the biosphere. How does W (mm) vary with θ?"⟩
  lead := ⟨"Tính trữ lượng khi hai lớp dày 200 và 300 mm có độ ẩm lần lượt 20 và 40 phần trăm.", "Find storage for 200 and 300 mm layers at 20 and 40 percent moisture respectively."⟩
  concepts := ["tho-nhuong", "quan-xa-sinh-vat"]
  core := [
    ⟨"Độ ẩm thể tích là phần thể tích đất khối do nước chiếm. Cộng đóng góp của từng lớp mỏng để tính độ sâu nước tương đương.", "Volumetric moisture is the fraction of bulk soil volume occupied by water. Sum thin layers to obtain equivalent water depth."⟩,
    ⟨"$\\theta=\\frac{V_w}{V_{\\rm bulk}},\\quad W=\\int_0^L\\theta(z)\\,dz$", "$\\theta=\\frac{V_w}{V_{\\rm bulk}},\\quad W=\\int_0^L\\theta(z)\\,dz$"⟩,
    ⟨"$W=L\\theta,\\quad L=500\\,\\mathrm{mm}$", "$W=L\\theta,\\quad L=500\\,\\mathrm{mm}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Tỉ số thể tích và tích phân", "**Prerequisites** · Volume fractions and integration"⟩, ⟨"Hai loại đất chứa cùng lượng nước có thể giữ nước với lực khác nhau.", "Soils at equal moisture can retain water at different tensions."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$V_w$ là thể tích nước. $V_{\\rm bulk}$ là thể tích đất kể cả lỗ rỗng.", "$V_w$ denotes water volume. $V_{\\rm bulk}$ denotes soil volume including pores."⟩,
      ⟨"$W=\\sum_i\\theta_i\\Delta z_i$", "$W=\\sum_i\\theta_i\\Delta z_i$"⟩,
      ⟨"Chỉ đưa độ ẩm ra ngoài tích phân khi lớp đồng nhất. Lực giữ nước của đất làm một phần nước không sẵn có cho rễ.", "Only take moisture outside the integral for a uniform profile. Soil retention makes some water unavailable to roots."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\theta=0.30$", "$\\theta=0.30$"⟩,
      ⟨"$W=500(0.30)\\,\\mathrm{mm}=150\\,\\mathrm{mm}$", "$W=500(0.30)\\,\\mathrm{mm}=150\\,\\mathrm{mm}$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Một chậu có 10 lít đất tăng độ ẩm thể tích từ 20 lên 30 phần trăm đã giữ thêm một lít nước nếu độ ẩm đều. Nước thoát qua đáy không nằm trong lượng tăng đó.", "A pot with ten litres of soil retains one extra litre as uniform volumetric moisture rises from 20 to 30 percent. Water draining out is outside that gain."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Liên hệ đường giữ nước với độ dẫn thủy lực trong đất chưa bão hòa.", "Links water retention to hydraulic conductivity in unsaturated soil."⟩] }]
  confusions := [⟨"Độ ẩm khối lượng cần mật độ khối khô để đổi sang độ ẩm thể tích.", "Converting gravimetric to volumetric moisture requires dry bulk density."⟩]
  selfCheck := [
    { q := ⟨"Tính trữ lượng khi hai lớp dày 200 và 300 mm có độ ẩm lần lượt 20 và 40 phần trăm.", "Find storage for 200 and 300 mm layers at 20 and 40 percent moisture respectively."⟩, a := ⟨"$W=(200\\times0.2+300\\times0.4)\\,\\mathrm{mm}=160\\,\\mathrm{mm}$", "$W=(200\\times0.2+300\\times0.4)\\,\\mathrm{mm}=160\\,\\mathrm{mm}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$0\\le V_w\\le V_{\\rm bulk}$", "$0\\le V_w\\le V_{\\rm bulk}$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị W (mm) theo θ trên miền từ 0 tới 0.5.", "Graph of W (mm) against θ over the interval from 0 to 0.5."⟩
    altLong := ⟨"Độ ẩm thể tích là phần thể tích đất khối do nước chiếm. Cộng đóng góp của từng lớp mỏng để tính độ sâu nước tương đương.", "Volumetric moisture is the fraction of bulk soil volume occupied by water. Sum thin layers to obtain equivalent water depth."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $\\theta=0.30$.", "Vary the input and check your prediction at $\\theta=0.30$."⟩
    labels := [⟨"first", ⟨"θ", "θ"⟩⟩, ⟨"result", ⟨"W (mm)", "W (mm)"⟩⟩]
  }
}
end Knowledge.Data.DatVaSinhQuyen
