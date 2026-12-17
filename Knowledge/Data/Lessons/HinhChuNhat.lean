import Knowledge.Basic
namespace Knowledge.Data.HinhChuNhat
open Knowledge

def facts : List Fact := [
  { id := "dai-so-tuyen-tinh-model-0", concept := "dai-so-tuyen-tinh", statement := ⟨"Hai cột là ảnh của hai vectơ cơ sở. Định thức đo diện tích có hướng của hình bình hành tạo bởi chúng.", "The columns are the images of the basis vectors. The determinant measures the oriented area of their parallelogram."⟩ }]

def lesson : Option Lesson := some {
  slug := "dai-so-tuyen-tinh"
  description := ⟨"Xét định thức và biến đổi tuyến tính. Đại lượng det A biến đổi ra sao theo a?", "Explore determinants and linear maps. How does det A vary with a?"⟩
  lead := ⟨"Tìm một vectơ khác không thuộc hạt nhân khi ma trận suy biến.", "Find a nonzero null vector at singularity."⟩
  concepts := ["dai-so-tuyen-tinh"]
  core := [
    ⟨"Hai cột là ảnh của hai vectơ cơ sở. Định thức đo diện tích có hướng của hình bình hành tạo bởi chúng.", "The columns are the images of the basis vectors. The determinant measures the oriented area of their parallelogram."⟩,
    ⟨"$A=\\begin{pmatrix}a&2\\\\1&2\\end{pmatrix}$", "$A=\\begin{pmatrix}a&2\\\\1&2\\end{pmatrix}$"⟩,
    ⟨"$\\det A=2a-2,\\quad S=\\lvert\\det A\\rvert$", "$\\det A=2a-2,\\quad S=\\lvert\\det A\\rvert$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Vectơ cơ sở và nhân ma trận", "**Prerequisites** · Basis vectors and matrix multiplication"⟩, ⟨"Một phép biến đổi ảnh có thể ép cả miền xuống một đường. Hãy theo dõi ảnh của hai vectơ cơ sở.", "An image transform can collapse a region to a line. Track the images of two basis vectors."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$a$ là phần tử đầu của cột thứ nhất. $S$ là diện tích ảnh của hình vuông đơn vị.", "$a$ denotes first entry of the first column. $S$ denotes area of the mapped unit square."⟩,
      ⟨"$A\\binom xy=\\binom{ax+2y}{x+2y}$", "$A\\binom xy=\\binom{ax+2y}{x+2y}$"⟩,
      ⟨"Đổi dấu định thức đảo hướng. Tại điểm suy biến hai cột cùng phương và phép biến đổi làm mất một chiều.", "A sign change reverses orientation. At singularity the columns are parallel and the map loses one dimension."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$a=3$", "$a=3$"⟩,
      ⟨"$\\det A=2(3)-2=4$", "$\\det A=2(3)-2=4$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Khi chỉnh ảnh, kéo chiều ngang gấp đôi và chiều dọc còn một nửa giữ nguyên diện tích nhưng làm mặt người biến dạng. Định thức cho biết diện tích thay đổi bao nhiêu, còn hình dáng phụ thuộc cả phép biến đổi.", "Stretching a photo to twice its width and half its height preserves area but distorts faces. The determinant measures area change while shape depends on the full transformation."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Mở rộng phân tích giá trị kỳ dị cho các ma trận có ràng buộc.", "Extends singular value analysis to constrained matrix problems."⟩] }]
  confusions := [⟨"Diện tích bằng không khi và chỉ khi hai cột phụ thuộc tuyến tính.", "Zero area is equivalent to linear dependence of the two columns."⟩]
  selfCheck := [
    { q := ⟨"Tìm một vectơ khác không thuộc hạt nhân khi ma trận suy biến.", "Find a nonzero null vector at singularity."⟩, a := ⟨"$a=1:\\quad A\\binom{-2}1=\\binom00$", "$a=1:\\quad A\\binom{-2}1=\\binom00$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$a=0:\\ \\det A=-2,\\ S=2$", "$a=0:\\ \\det A=-2,\\ S=2$"⟩ }]
  scene := {
    alt := ⟨"Đồ thị det A theo a trên miền từ -5 tới 5.", "Graph of det A against a over the interval from -5 to 5."⟩
    altLong := ⟨"Hai cột là ảnh của hai vectơ cơ sở. Định thức đo diện tích có hướng của hình bình hành tạo bởi chúng.", "The columns are the images of the basis vectors. The determinant measures the oriented area of their parallelogram."⟩
    caption := ⟨"Thay đổi tham số và kiểm tra giá trị dự đoán khi $a=3$.", "Vary the input and check your prediction at $a=3$."⟩
    labels := [⟨"first", ⟨"a", "a"⟩⟩, ⟨"result", ⟨"det A", "det A"⟩⟩]
  }
}
end Knowledge.Data.HinhChuNhat
