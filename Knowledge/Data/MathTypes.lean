import Knowledge.Basic

namespace Knowledge.Data
set_option maxRecDepth 8192
set_option maxHeartbeats 3000000

structure MathUnit where
  order : Nat
  slug : Id
  title : Text
  idea : Text
  rule : String
  worked : String
  daily : Text
  explain : Text
  model : String
  input : String
  reference : String
  background : Text
  warning : Text
  start : String
  result : String
  ends : String
  comparison : String

namespace MathUnit
def tex (s : String) : Text := ⟨"$" ++ s ++ "$", "$" ++ s ++ "$"⟩
def sources (m : MathUnit) : List Source :=
  [{subject := .toan, lop := 0, ext := some m.reference}]
def entry (m : MathUnit) : PlanEntry :=
  ⟨m.order, m.slug, m.title, .toan, .s1, m.idea⟩
def concept (m : MathUnit) : Concept :=
  {id := m.slug, name := m.title, subject := .toan, stage := .s1, summary := m.idea, sources := m.sources}
def fact (m : MathUnit) : Fact :=
  {id := m.slug ++ "-rule", concept := m.slug, statement := tex m.rule, sources := m.sources}

def reasoning (m : MathUnit) : List QA :=
  match m.slug with
  | "thu-tu-va-tong-binh-phuong" => [⟨⟨"Tại sao giá trị nhỏ nhất là $4$?", "Why is $4$ the minimum?"⟩, ⟨"Bình phương $(x-3)^2$ luôn không âm và chỉ bằng $0$ khi $x=3$, nên biểu thức đạt nhỏ nhất bằng $4$ tại $x=3$.", "The square $(x-3)^2$ is never negative and equals $0$ only at $x=3$, so the minimum value is $4$."⟩⟩]
  | "amgm-va-dieu-kien-dang-thuc" => [⟨⟨"Nếu hai cạnh dương có tổng $10$, khi nào diện tích lớn nhất?", "When do two positive sides summing to $10$ maximize area?"⟩, ⟨"Vì $25-x(10-x)=(x-5)^2\\ge 0$, diện tích $x(10-x)$ lớn nhất bằng $25$ khi hai cạnh cùng bằng $5$.", "Since $25-x(10-x)=(x-5)^2\\ge 0$, the area $x(10-x)$ peaks at $25$ when both sides equal $5$."⟩⟩]
  | "cauchyschwarz-va-phep-chieu" => [⟨⟨"Khi nào hai vectơ cùng phương?", "When are the vectors parallel?"⟩, ⟨"Phần dư $(2x-1)^2$ bằng $0$ khi $2x-1=0$, tức $x=1/2$.", "The residual $(2x-1)^2$ vanishes when $2x-1=0$, giving $x=1/2$."⟩⟩]
  | "giai-phuong-trinh-bang-bat-dang-thuc" => [⟨⟨"Vì sao phương trình chỉ có đúng một nghiệm?", "Why can there be only one solution?"⟩, ⟨"Trên $[-1,5]$, tổng hai căn luôn không âm và bình phương đạt $12$ chỉ khi $x+1=5-x$, tức $x=2$.", "On $[-1,5]$ the sum is nonnegative and its square reaches $12$ only when $x+1=5-x$, which gives the unique root $x=2$."⟩⟩]
  | "giai-he-bang-dieu-kien-dang-thuc-dong-thoi" => [⟨⟨"Nếu giữ tổng bằng $6$ nhưng đổi tích thành $10$ thì hệ còn nghiệm thực không?", "If the sum stays $6$ and the product becomes $10$, are there real solutions?"⟩, ⟨"Không, vì $(x-y)^2=(x+y)^2-4xy=36-40=-4<0$, vô lý với số thực.", "No, because $(x-y)^2=(x+y)^2-4xy=36-40=-4<0$, impossible for real numbers."⟩⟩]
  | "ellipse-va-tieu-diem" => [⟨⟨"Tổng khoảng cách từ đỉnh trên $(0,3)$ đến hai tiêu điểm là bao nhiêu?", "What is the sum of distances from the top vertex $(0,3)$ to both foci?"⟩, ⟨"Mỗi khoảng cách bằng $\\sqrt{4^2+3^2}=5$ nên tổng bằng $10=2a$.", "Each distance is $\\sqrt{4^2+3^2}=5$, so their sum is $10=2a$."⟩⟩]
  | "duong-di-ngan-nhat-voi-trong-so-khong-am" => [⟨⟨"Khi nào hai tuyến đường dài bằng nhau?", "When do both routes have the same length?"⟩, ⟨"So sánh cạnh trực tiếp dài $7$ với đường vòng $2+n$: giải $7=2+n$ được $n=5$.", "Compare the direct edge of length $7$ with the detour $2+n$: solving $7=2+n$ gives $n=5$."⟩⟩]
  | "cay-khung-nho-nhat" => [⟨⟨"Vì sao không lấy cả ba cạnh tam giác làm cây khung?", "Why exclude one edge of the triangle from a spanning tree?"⟩, ⟨"Ba cạnh tạo thành chu trình khép kín. Bỏ cạnh nặng nhất vừa phá chu trình vừa giữ liên thông với tổng trọng số nhỏ nhất.", "Three edges form a cycle. Removing the heaviest edge breaks the cycle while keeping all vertices connected at minimum total weight."⟩⟩]
  | _ => []

def modelEq (m : MathUnit) : String :=
  if m.model.startsWith "y=" then m.model else "y=" ++ m.model

def lesson (m : MathUnit) : Lesson :=
  let eq := modelEq m
  let caption := tex eq
  { slug := m.slug
    description := ⟨m.title.vi ++ ": hiểu trực giác từ đời sống, ví dụ có lời giải rõ ràng và mô hình tương tác.", m.title.en ++ ": clear intuition from everyday life, a step-by-step example and an interactive model."⟩
    lead := m.daily
    concepts := [m.slug]
    core := [
      m.idea,
      tex m.rule,
      m.background]
    sections := [
      { heading := ⟨"Hiểu trực giác và mô hình", "Intuition and interactive model"⟩,
        paras := [m.explain, caption] },
      { heading := ⟨"Ví dụ có lời giải", "Worked example"⟩,
        paras := [tex m.worked] },
      { heading := ⟨"Đọc thêm cho học phần", "Further reading for this module"⟩ }]
    confusions := [m.warning]
    selfCheck := m.reasoning ++ [
      ⟨⟨"Trong mô hình $" ++ eq ++ "$, tính đầu ra khi $" ++ m.start ++ "$.", "In the model $" ++ eq ++ "$, evaluate the output at $" ++ m.start ++ "$."⟩, tex m.result⟩,
      ⟨⟨"So sánh hai đầu ra của mô hình tại $" ++ m.ends ++ "$.", "Compare the model outputs at $" ++ m.ends ++ "$."⟩, tex m.comparison⟩]
    scene := {
      alt := ⟨"Đồ thị tương tác cho bài " ++ m.title.vi, "Interactive graph for " ++ m.title.en⟩,
      altLong := ⟨"Đồ thị biểu diễn mối quan hệ $" ++ eq ++ "$ khi thay đổi $" ++ m.input ++ "$.", "Interactive graph showing $" ++ eq ++ "$ as $" ++ m.input ++ "$ varies."⟩,
      caption := caption,
      labels := [⟨"first", ⟨m.input, m.input⟩⟩, ⟨"result", ⟨"y", "y"⟩⟩] } }
end MathUnit

end Knowledge.Data
