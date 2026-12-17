import Knowledge.Basic
namespace Knowledge.Data.DanSoVaDoThi
open Knowledge

def facts : List Fact := [
  { id := "dan-so-va-do-thi-model-0", concept := "dan-so", statement := ⟨"Khi tài nguyên hữu hạn, giả sử tốc độ tăng trên mỗi cá thể giảm tuyến tính theo mật độ. Tách biến và áp điều kiện đầu để tìm đường cong logistic.", "With limited resources, assume per capita growth declines linearly with density. Separate variables and impose the initial population to obtain the logistic curve."⟩ },
  { id := "dan-so-va-do-thi-model-1", concept := "do-thi-hoa", statement := ⟨"Sức chứa là một nghìn cá thể và thời gian tính bằng năm. Tốc độ tăng tuyệt đối là một parabol theo quy mô quần thể. Sức chứa thực có thể thay đổi.", "Carrying capacity is one thousand individuals and time is in years. Absolute growth is quadratic in population size. Real carrying capacity can vary."⟩ }]

def lesson : Option Lesson := some {
  slug := "dan-so-va-do-thi"
  description := ⟨"Xét động lực học quần thể. Đại lượng N biến đổi ra sao theo t (yr)?", "Explore population dynamics. How does N vary with t (yr)?"⟩
  lead := ⟨"Khi nào tốc độ tăng tuyệt đối đạt cực đại?", "When does absolute growth peak?"⟩
  concepts := ["dan-so", "do-thi-hoa"]
  core := [
    ⟨"Khi tài nguyên hữu hạn, giả sử tốc độ tăng trên mỗi cá thể giảm tuyến tính theo mật độ. Tách biến và áp điều kiện đầu để tìm đường cong logistic.", "With limited resources, assume per capita growth declines linearly with density. Separate variables and impose the initial population to obtain the logistic curve."⟩,
    ⟨"$\\dot N=rN(1-N/K),\\quad N(0)=100$", "$\\dot N=rN(1-N/K),\\quad N(0)=100$"⟩,
    ⟨"$N(t)=\\frac{1000}{1+9e^{-0.06t}}$", "$N(t)=\\frac{1000}{1+9e^{-0.06t}}$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Tốc độ tăng trưởng và hàm mũ", "**Prerequisites** · Growth rates and exponentials"⟩, ⟨"Khi mật độ tăng, cạnh tranh tài nguyên làm chậm tăng trưởng trên mỗi cá thể.", "Resource competition slows per capita growth at high density."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$r$ là tốc độ tăng nội tại. $K$ là sức chứa môi trường.", "$r$ denotes intrinsic growth rate. $K$ denotes carrying capacity."⟩,
      ⟨"$\\ln\\frac{N}{K-N}=rt+\\ln\\frac{N_0}{K-N_0}$", "$\\ln\\frac{N}{K-N}=rt+\\ln\\frac{N_0}{K-N_0}$"⟩,
      ⟨"Sức chứa là một nghìn cá thể và thời gian tính bằng năm. Tốc độ tăng tuyệt đối là một parabol theo quy mô quần thể. Sức chứa thực có thể thay đổi.", "Carrying capacity is one thousand individuals and time is in years. Absolute growth is quadratic in population size. Real carrying capacity can vary."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$t=50\\,\\mathrm{yr}$", "$t=50\\,\\mathrm{yr}$"⟩,
      ⟨"$N=\\frac{1000}{1+9e^{-3}}\\approx690.57$", "$N=\\frac{1000}{1+9e^{-3}}\\approx690.57$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Bèo phủ ao có thể tăng rất nhanh lúc đầu rồi chậm lại vì thiếu chỗ và ánh sáng. Chụp ảnh cùng góc mỗi tuần để xem diện tích phủ có tiến tới một giới hạn không.", "Duckweed can spread rapidly across a pond before space and light become scarce. Weekly photos from the same spot reveal whether coverage approaches a limit."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"May cho thấy mô hình rời rạc có thể sinh hỗn loạn. Phương trình logistic liên tục trong bài không có hành vi đó.", "May shows how discrete maps can become chaotic. The continuous logistic equation here lacks that behavior."⟩] }]
  confusions := [⟨"Tốc độ tăng trên mỗi cá thể giảm dần ngay cả khi tổng số cá thể tăng thêm mỗi năm đang tăng.", "Per capita growth can fall while total annual growth rises."⟩]
  selfCheck := [
    { q := ⟨"Khi nào tốc độ tăng tuyệt đối đạt cực đại?", "When does absolute growth peak?"⟩, a := ⟨"$N=K/2\\Rightarrow t=\\frac{\\ln9}{0.06}\\,\\mathrm{yr}\\approx36.62\\,\\mathrm{yr}$", "$N=K/2\\Rightarrow t=\\frac{\\ln9}{0.06}\\,\\mathrm{yr}\\approx36.62\\,\\mathrm{yr}$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\dot N(K)=rK(1-1)=0$", "$\\dot N(K)=rK(1-1)=0$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị N theo t (yr) trên miền từ 0 tới 100.", "Graph of N against t (yr) over the interval from 0 to 100."⟩
    altLong := ⟨"Khi tài nguyên hữu hạn, giả sử tốc độ tăng trên mỗi cá thể giảm tuyến tính theo mật độ. Tách biến và áp điều kiện đầu để tìm đường cong logistic.", "With limited resources, assume per capita growth declines linearly with density. Separate variables and impose the initial population to obtain the logistic curve."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $t=50\\,\\mathrm{yr}$.", "Vary the input and check your prediction at $t=50\\,\\mathrm{yr}$."⟩
    labels := [⟨"first", ⟨"t (yr)", "t (yr)"⟩⟩, ⟨"result", ⟨"N", "N"⟩⟩]
  }
}
end Knowledge.Data.DanSoVaDoThi
