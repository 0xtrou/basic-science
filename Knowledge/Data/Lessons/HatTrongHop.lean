import Knowledge.Basic
namespace Knowledge.Data.HatTrongHop
open Knowledge

def facts : List Fact := [
  { id := "hat-trong-hop-model-0", concept := "muc-nang-luong-luong-tu", statement := ⟨"Điều kiện ψ(0)=ψ(L)=0 chọn sóng dừng có k=nπ/L. Thay vào E=ħ²k²/(2m) cho Eₙ=n²π²ħ²/(2mL²).", "Boundary conditions ψ(0)=ψ(L)=0 select standing waves with k=nπ/L. Substitution in E=ħ²k²/(2m) yields Eₙ=n²π²ħ²/(2mL²)."⟩ }]

def lesson : Option Lesson := some {
  slug := "hat-trong-hop"
  description := ⟨"Xét phổ năng lượng giếng thế vô hạn. Đại lượng Eₙ/E₁ biến đổi ra sao theo n?", "Explore infinite well energy spectrum. How does Eₙ/E₁ vary with n?"⟩
  lead := ⟨"Xét phổ năng lượng giếng thế vô hạn. Đại lượng Eₙ/E₁ biến đổi ra sao theo n?", "Explore infinite well energy spectrum. How does Eₙ/E₁ vary with n?"⟩
  concepts := ["muc-nang-luong-luong-tu"]
  core := [
    ⟨"Điều kiện ψ(0)=ψ(L)=0 chọn sóng dừng có k=nπ/L. Thay vào E=ħ²k²/(2m) cho Eₙ=n²π²ħ²/(2mL²).", "Boundary conditions ψ(0)=ψ(L)=0 select standing waves with k=nπ/L. Substitution in E=ħ²k²/(2m) yields Eₙ=n²π²ħ²/(2mL²)."⟩,
    ⟨"n=3 → E₃/E₁=9", "n=3 → E₃/E₁=9"⟩,
    ⟨"n=0 cho hàm sóng bằng không khắp nơi nên không thể chuẩn hóa. Giếng hữu hạn cho phép xuyên ra ngoài.", "At n=0 the wave function vanishes everywhere and cannot be normalized. Finite wells allow penetration beyond the walls."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔEₙ/E₁/Δn trên toàn miền bằng (100 − (1)) / (10 − (1)) ≈ 11.", "The average rate of change ΔEₙ/E₁/Δn over the full interval is (100 − (1)) / (10 − (1)) ≈ 11."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại n = 3 cho 23. Sai lệch của mô hình so với đường cát tuyến là 9 − (23) ≈ -14.", "Linear interpolation between the endpoints at n = 3 predicts 23. The residual from the secant line is 9 − (23) ≈ -14."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính Eₙ/E₁ khi n = 3.", "Find Eₙ/E₁ for n = 3."⟩, a := ⟨"n=3 → E₃/E₁=9", "n=3 → E₃/E₁=9"⟩ },
    { q := ⟨"Khi n tăng từ 1 đến 10, độ biến thiên của Eₙ/E₁ bằng bao nhiêu?", "As n changes from 1 to 10, what is the net change in Eₙ/E₁?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 100 − (1) ≈ 99", "Subtract the initial value from the final value: 100 − (1) ≈ 99"⟩ }]
  scene := {
    alt := ⟨"Đồ thị Eₙ/E₁ theo n trên miền từ 1 tới 10.", "Graph of Eₙ/E₁ against n over the interval from 1 to 10."⟩
    altLong := ⟨"Điều kiện ψ(0)=ψ(L)=0 chọn sóng dừng có k=nπ/L. Thay vào E=ħ²k²/(2m) cho Eₙ=n²π²ħ²/(2mL²).", "Boundary conditions ψ(0)=ψ(L)=0 select standing waves with k=nπ/L. Substitution in E=ħ²k²/(2m) yields Eₙ=n²π²ħ²/(2mL²)."⟩
    caption := ⟨"Thay đổi n và so sánh với điểm chuẩn n=3 → E₃/E₁=9.", "Vary n and compare with the reference point n=3 → E₃/E₁=9."⟩
    labels := [⟨"first", ⟨"n", "n"⟩⟩, ⟨"result", ⟨"Eₙ/E₁", "Eₙ/E₁"⟩⟩]
  }
}
end Knowledge.Data.HatTrongHop
