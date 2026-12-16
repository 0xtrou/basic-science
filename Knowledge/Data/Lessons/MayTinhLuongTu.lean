import Knowledge.Basic
namespace Knowledge.Data.MayTinhLuongTu
open Knowledge

def facts : List Fact := [
  { id := "may-tinh-luong-tu-model-0", concept := "qubit", statement := ⟨"Với trạng thái cos(θ/2)·ket(0) + sin(θ/2)·ket(1), quy tắc Born cho P(1)=sin²(θ/2). Các biên độ phải có tổng bình phương môđun bằng một.", "For the state cos(θ/2)·ket(0) + sin(θ/2)·ket(1), the Born rule gives P(1)=sin²(θ/2). Squared amplitude magnitudes must sum to one."⟩ },
  { id := "may-tinh-luong-tu-model-1", concept := "ro-luong-tu", statement := ⟨"Phép đo trong một cơ sở không khôi phục pha tương đối. Một qubit đơn lẻ không thể biểu diễn rối giữa hai hệ.", "A measurement in one basis cannot reconstruct relative phase. A single qubit alone cannot exhibit bipartite entanglement."⟩ }]

def lesson : Option Lesson := some {
  slug := "may-tinh-luong-tu"
  description := ⟨"Xét biên độ qubit và phép đo. Đại lượng P(1) biến đổi ra sao theo θ (°)?", "Explore qubit amplitudes and measurement. How does P(1) vary with θ (°)?"⟩
  lead := ⟨"Xét biên độ qubit và phép đo. Đại lượng P(1) biến đổi ra sao theo θ (°)?", "Explore qubit amplitudes and measurement. How does P(1) vary with θ (°)?"⟩
  concepts := ["qubit", "ro-luong-tu"]
  core := [
    ⟨"Với trạng thái cos(θ/2)·ket(0) + sin(θ/2)·ket(1), quy tắc Born cho P(1)=sin²(θ/2). Các biên độ phải có tổng bình phương môđun bằng một.", "For the state cos(θ/2)·ket(0) + sin(θ/2)·ket(1), the Born rule gives P(1)=sin²(θ/2). Squared amplitude magnitudes must sum to one."⟩,
    ⟨"θ=90° → P(1)=0.5", "θ=90° → P(1)=0.5"⟩,
    ⟨"Phép đo trong một cơ sở không khôi phục pha tương đối. Một qubit đơn lẻ không thể biểu diễn rối giữa hai hệ.", "A measurement in one basis cannot reconstruct relative phase. A single qubit alone cannot exhibit bipartite entanglement."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Tốc độ biến thiên trung bình ΔP(1)/Δθ (°) trên toàn miền bằng (1.49976e-32 − (0)) / (360 − (0)) ≈ 4.166e-35.", "The average rate of change ΔP(1)/Δθ (°) over the full interval is (1.49976e-32 − (0)) / (360 − (0)) ≈ 4.166e-35."⟩, ⟨"Nội suy tuyến tính từ hai đầu miền tại θ (°) = 90 cho 3.7494e-33. Sai lệch của mô hình so với đường cát tuyến là 0.5 − (3.7494e-33) ≈ 0.5.", "Linear interpolation between the endpoints at θ (°) = 90 predicts 3.7494e-33. The residual from the secant line is 0.5 − (3.7494e-33) ≈ 0.5."⟩] }]
  confusions := [⟨"Hai đầu miền chỉ xác định đường cát tuyến. Kiểm tra thêm các điểm bên trong trước khi kết luận quan hệ tuyến tính.", "The endpoints determine only a secant line. Test interior points before inferring linearity."⟩]
  selfCheck := [
    { q := ⟨"Tính P(1) khi θ (°) = 90.", "Find P(1) for θ (°) = 90."⟩, a := ⟨"θ=90° → P(1)=0.5", "θ=90° → P(1)=0.5"⟩ },
    { q := ⟨"Khi θ (°) tăng từ 0 đến 360, độ biến thiên của P(1) bằng bao nhiêu?", "As θ (°) changes from 0 to 360, what is the net change in P(1)?"⟩, a := ⟨"Lấy giá trị cuối trừ giá trị đầu: 1.4998e-32 − (0) ≈ 1.4998e-32", "Subtract the initial value from the final value: 1.4998e-32 − (0) ≈ 1.4998e-32"⟩ }]
  scene := {
    alt := ⟨"Đồ thị P(1) theo θ (°) trên miền từ 0 tới 360.", "Graph of P(1) against θ (°) over the interval from 0 to 360."⟩
    altLong := ⟨"Với trạng thái cos(θ/2)·ket(0) + sin(θ/2)·ket(1), quy tắc Born cho P(1)=sin²(θ/2). Các biên độ phải có tổng bình phương môđun bằng một.", "For the state cos(θ/2)·ket(0) + sin(θ/2)·ket(1), the Born rule gives P(1)=sin²(θ/2). Squared amplitude magnitudes must sum to one."⟩
    caption := ⟨"Thay đổi θ (°) và so sánh với điểm chuẩn θ=90° → P(1)=0.5.", "Vary θ (°) and compare with the reference point θ=90° → P(1)=0.5."⟩
    labels := [⟨"first", ⟨"θ (°)", "θ (°)"⟩⟩, ⟨"result", ⟨"P(1)", "P(1)"⟩⟩]
  }
}
end Knowledge.Data.MayTinhLuongTu
