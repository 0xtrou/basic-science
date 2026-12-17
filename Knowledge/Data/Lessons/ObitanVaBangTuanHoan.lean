import Knowledge.Basic
namespace Knowledge.Data.ObitanVaBangTuanHoan
open Knowledge

def facts : List Fact := [
  { id := "obitan-va-bang-tuan-hoan-model-0", concept := "obitan", statement := ⟨"Với một phân lớp nguyên tử, đếm các giá trị hình chiếu mômen động lượng quỹ đạo. Mỗi obitan không gian có hai trạng thái spin.", "For an atomic subshell count the allowed orbital angular momentum projections. Each spatial orbital supports two spin states."⟩ },
  { id := "obitan-va-bang-tuan-hoan-model-1", concept := "cau-hinh-electron", statement := ⟨"Nguyên lý Pauli cho phép mỗi trạng thái một hạt chứa tối đa một electron. Số trạng thái không quyết định thứ tự lấp đầy hoặc bảo đảm đồng năng khi có tương tác.", "Pauli exclusion permits at most one electron per single-particle state. Counting states neither determines filling order nor guarantees equal energies under perturbations."⟩ }]

def lesson : Option Lesson := some {
  slug := "obitan-va-bang-tuan-hoan"
  description := ⟨"Xét suy biến và nguyên lý pauli. Đại lượng Nmax biến đổi ra sao theo ℓ?", "Explore degeneracy and the pauli principle. How does Nmax vary with ℓ?"⟩
  lead := ⟨"Cộng sức chứa các phân lớp để tìm sức chứa lớp chính.", "Sum over subshells to find the capacity of a principal shell."⟩
  concepts := ["obitan", "cau-hinh-electron"]
  core := [
    ⟨"Với một phân lớp nguyên tử, đếm các giá trị hình chiếu mômen động lượng quỹ đạo. Mỗi obitan không gian có hai trạng thái spin.", "For an atomic subshell count the allowed orbital angular momentum projections. Each spatial orbital supports two spin states."⟩,
    ⟨"$m_\\ell=-\\ell,\\ldots,\\ell,\\quad m_s=\\pm\\tfrac12$", "$m_\\ell=-\\ell,\\ldots,\\ell,\\quad m_s=\\pm\\tfrac12$"⟩,
    ⟨"$N_{\\max}=2(2\\ell+1),\\quad0\\le\\ell<n$", "$N_{\\max}=2(2\\ell+1),\\quad0\\le\\ell<n$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Số lượng tử và spin", "**Prerequisites** · Quantum numbers and spin"⟩, ⟨"Electron cùng lớp có thể khác nhau về hình chiếu quỹ đạo và spin.", "Electrons in one shell can differ in orbital projection and spin."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$\\ell$ là số lượng tử quỹ đạo. $m_\\ell$ là số lượng tử từ.", "$\\ell$ denotes orbital angular momentum quantum number. $m_\\ell$ denotes magnetic quantum number."⟩,
      ⟨"$\\#\\{m_\\ell\\}=\\ell-(-\\ell)+1=2\\ell+1$", "$\\#\\{m_\\ell\\}=\\ell-(-\\ell)+1=2\\ell+1$"⟩,
      ⟨"Nguyên lý Pauli cho phép mỗi trạng thái một hạt chứa tối đa một electron. Số trạng thái không quyết định thứ tự lấp đầy hoặc bảo đảm đồng năng khi có tương tác.", "Pauli exclusion permits at most one electron per single-particle state. Counting states neither determines filling order nor guarantees equal energies under perturbations."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$\\ell=2$", "$\\ell=2$"⟩,
      ⟨"$N_{\\max}=2(2\\cdot2+1)=10$", "$N_{\\max}=2(2\\cdot2+1)=10$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Đèn neon và đèn argon phát màu khác nhau do cấu hình và mức năng lượng electron khác nhau. Quy tắc Pauli giới hạn cách xếp electron, còn muốn biết màu cụ thể cần tính cả chuyển mức.", "Neon and argon lamps glow in different colours because their electron configurations and energy levels differ. Pauli exclusion constrains occupancy, while predicting colours also requires transition energies."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Pauli liên hệ sự khép kín các nhóm electron với cấu trúc phức tạp của phổ.", "Pauli links electron group closure to spectral complexity."⟩] }]
  confusions := [⟨"Sức chứa một phân lớp khác tổng sức chứa của cả lớp.", "Subshell capacity differs from the capacity of a whole shell."⟩]
  selfCheck := [
    { q := ⟨"Cộng sức chứa các phân lớp để tìm sức chứa lớp chính.", "Sum over subshells to find the capacity of a principal shell."⟩, a := ⟨"$\\sum_{\\ell=0}^{n-1}2(2\\ell+1)=2n^2$", "$\\sum_{\\ell=0}^{n-1}2(2\\ell+1)=2n^2$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$N_{\\max}(1)=2(3)=6$", "$N_{\\max}(1)=2(3)=6$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị Nmax theo ℓ trên miền từ 0 tới 5.", "Graph of Nmax against ℓ over the interval from 0 to 5."⟩
    altLong := ⟨"Với một phân lớp nguyên tử, đếm các giá trị hình chiếu mômen động lượng quỹ đạo. Mỗi obitan không gian có hai trạng thái spin.", "For an atomic subshell count the allowed orbital angular momentum projections. Each spatial orbital supports two spin states."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $\\ell=2$.", "Vary the input and check your prediction at $\\ell=2$."⟩
    labels := [⟨"first", ⟨"ℓ", "ℓ"⟩⟩, ⟨"result", ⟨"Nmax", "Nmax"⟩⟩]
  }
}
end Knowledge.Data.ObitanVaBangTuanHoan
