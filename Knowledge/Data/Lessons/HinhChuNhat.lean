import Knowledge.Basic
namespace Knowledge.Data.HinhChuNhat
open Knowledge

def facts : List Fact := [
  { id := "hinh-chu-nhat-rule", concept := "hinh-chu-nhat", statement := ⟨"Hình chữ nhật có diện tích bằng chiều dài nhân chiều rộng.", "The area of a rectangle is its length times its width."⟩ }
]

def lesson : Option Lesson := some {
  slug := "hinh-chu-nhat"
  description := ⟨"Ghép các ô vuông thành hình chữ nhật và tìm hai hình cùng chu vi nhưng khác diện tích.", "Build rectangles from unit squares and find two with equal perimeters but different areas."⟩
  lead := ⟨"Cùng 14 mét hàng rào, bạn có thể quây được những mảnh vườn rộng bao nhiêu?", "How much garden space can you enclose with 14 metres of fencing?"⟩
  concepts := ["hinh-chu-nhat"]
  core := [
    ⟨"Hình chữ nhật có diện tích bằng chiều dài nhân chiều rộng.", "The area of a rectangle is its length times its width."⟩,
    ⟨"Chu vi là tổng độ dài bốn cạnh, bằng hai lần tổng chiều dài và chiều rộng.", "The perimeter is the sum of the four sides, twice the sum of length and width."⟩,
    ⟨"Nếu cạnh đo bằng mét thì chu vi tính bằng m và diện tích tính bằng m².", "For sides measured in metres, perimeter is in m and area is in m²."⟩]
  sections := [{ heading := ⟨"Đếm ô và đi quanh mép", "Count tiles and walk the edge"⟩, paras := [
    ⟨"Vườn 5 m × 2 m có hai hàng, mỗi hàng năm ô vuông cạnh 1 m. Diện tích là 10 m². Đi quanh mép hết 5 + 2 + 5 + 2 = 14 m.", "A 5 m by 2 m garden has two rows of five unit squares. Its area is 10 m². Walking the edge covers 5 + 2 + 5 + 2 = 14 m."⟩,
    ⟨"Thử đổi từ 5 × 2 sang 4 × 3. Chu vi vẫn là 14 m nhưng diện tích tăng thêm 2 m².", "Change 5 × 2 to 4 × 3. The perimeter stays at 14 m but the area grows by 2 m²."⟩] }]
  confusions := [⟨"Các cạnh chung giữa hai ô nằm trong vườn nên không tính vào chu vi.", "Shared edges inside the garden do not count towards its perimeter."⟩]
  selfCheck := [
    { q := ⟨"Hình vuông cạnh 3 m có diện tích bao nhiêu?", "What is the area of a square with side 3 m?"⟩, a := ⟨"3 × 3 = 9 m².", "3 × 3 = 9 m²."⟩ },
    { q := ⟨"Gấp đôi cả hai cạnh thì diện tích thay đổi thế nào?", "What happens to the area if both dimensions double?"⟩, a := ⟨"Diện tích gấp bốn vì mỗi thừa số đều gấp đôi.", "It quadruples because each factor doubles."⟩ }]
  scene := {
    alt := ⟨"Các ô vuông cạnh 1 m xếp thành hình chữ nhật.", "Squares with one-metre sides form a rectangle."⟩
    altLong := ⟨"Các ô vuông cạnh 1 m xếp thành hình chữ nhật.", "Squares with one-metre sides form a rectangle."⟩
    caption := ⟨"Thử đổi từ 5 × 2 sang 4 × 3. Chu vi vẫn là 14 m nhưng diện tích tăng thêm 2 m².", "Change 5 × 2 to 4 × 3. The perimeter stays at 14 m but the area grows by 2 m²."⟩
    labels := [
      ⟨"first", ⟨"Chiều dài (m)", "Length (m)"⟩⟩, ⟨"second", ⟨"Chiều rộng (m)", "Width (m)"⟩⟩, ⟨"result", ⟨"Diện tích và chu vi", "Area and perimeter"⟩⟩]
  }
}
end Knowledge.Data.HinhChuNhat
