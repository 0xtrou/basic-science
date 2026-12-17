import Knowledge.Basic
namespace Knowledge.Data.HatTrongHop
open Knowledge

def facts : List Fact := [
  { id := "hat-trong-hop-model-0", concept := "muc-nang-luong-luong-tu", statement := ⟨"Trong giếng một chiều có đáy bằng không, hai đầu sóng dừng phải là nút. Điều kiện biên lượng tử hóa số sóng.", "Inside a one-dimensional well of zero interior potential, both ends must be nodes. The boundary conditions quantize the wave number."⟩ }]

def lesson : Option Lesson := some {
  slug := "hat-trong-hop"
  description := ⟨"Xét phổ năng lượng giếng thế vô hạn. Đại lượng Eₙ/E₁ biến đổi ra sao theo n?", "Explore infinite well energy spectrum. How does Eₙ/E₁ vary with n?"⟩
  lead := ⟨"Khoảng cách năng lượng hai mức liên tiếp thay đổi thế nào?", "How does the spacing of consecutive levels vary?"⟩
  concepts := ["muc-nang-luong-luong-tu"]
  core := [
    ⟨"Trong giếng một chiều có đáy bằng không, hai đầu sóng dừng phải là nút. Điều kiện biên lượng tử hóa số sóng.", "Inside a one-dimensional well of zero interior potential, both ends must be nodes. The boundary conditions quantize the wave number."⟩,
    ⟨"$\\psi_n(x)=\\sqrt{\\frac2L}\\sin\\frac{n\\pi x}L$", "$\\psi_n(x)=\\sqrt{\\frac2L}\\sin\\frac{n\\pi x}L$"⟩,
    ⟨"$E_n=\\frac{\\hbar^2\\pi^2n^2}{2mL^2},\\quad n=1,2,\\ldots$", "$E_n=\\frac{\\hbar^2\\pi^2n^2}{2mL^2},\\quad n=1,2,\\ldots$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Sóng dừng và điều kiện biên", "**Prerequisites** · Standing waves and boundary conditions"⟩, ⟨"Giam hạt trong lớp mỏng hạn chế các trạng thái sóng dừng được phép.", "Confinement in a thin layer limits allowed standing waves."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$L$ là bề rộng giếng. $k_n$ là số sóng cho phép.", "$L$ denotes well width. $k_n$ denotes allowed wave number."⟩,
      ⟨"$\\psi(0)=\\psi(L)=0\\Rightarrow k_nL=n\\pi$", "$\\psi(0)=\\psi(L)=0\\Rightarrow k_nL=n\\pi$"⟩,
      ⟨"Hệ số trước hàm sin chuẩn hóa xác suất trên giếng. Chọn số lượng tử bằng không cho hàm sóng triệt tiêu khắp nơi. Giếng hữu hạn cho phép xuyên ra ngoài.", "The prefactor normalizes probability over the well. Zero quantum number gives a vanishing wavefunction. Finite wells allow penetration outside."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$n=3$", "$n=3$"⟩,
      ⟨"$E_3/E_1=3^2=9$", "$E_3/E_1=3^2=9$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Màn hình chấm lượng tử dùng các hạt bán dẫn kích thước khác nhau để tạo màu. Hạt nhỏ hơn thường phát ánh sáng bước sóng ngắn hơn với cùng vật liệu vì giam giữ mạnh hơn.", "Quantum-dot displays use semiconductor particles of different sizes to produce colours. For the same material, smaller dots generally emit shorter wavelengths because confinement is stronger."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Khảo sát giam giữ lượng tử trong lớp giếng silicon.", "Investigates confinement in silicon quantum wells."⟩] }]
  confusions := [⟨"Trạng thái cơ bản có động năng khác không do bị giam trong một khoảng hữu hạn.", "Confinement in a finite interval forces nonzero ground-state kinetic energy."⟩]
  selfCheck := [
    { q := ⟨"Khoảng cách năng lượng hai mức liên tiếp thay đổi thế nào?", "How does the spacing of consecutive levels vary?"⟩, a := ⟨"$E_{n+1}-E_n=(2n+1)E_1$", "$E_{n+1}-E_n=(2n+1)E_1$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$(2L)^{-2}=L^{-2}/4$", "$(2L)^{-2}=L^{-2}/4$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị Eₙ/E₁ theo n trên miền từ 1 tới 10.", "Graph of Eₙ/E₁ against n over the interval from 1 to 10."⟩
    altLong := ⟨"Trong giếng một chiều có đáy bằng không, hai đầu sóng dừng phải là nút. Điều kiện biên lượng tử hóa số sóng.", "Inside a one-dimensional well of zero interior potential, both ends must be nodes. The boundary conditions quantize the wave number."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $n=3$.", "Vary the input and check your prediction at $n=3$."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"Eₙ/E₁", "Eₙ/E₁"⟩⟩]
  }
}
end Knowledge.Data.HatTrongHop
