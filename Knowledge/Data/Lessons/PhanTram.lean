import Knowledge.Basic
namespace Knowledge.Data.PhanTram
open Knowledge

def facts : List Fact := [
  { id := "phan-tram-rule", concept := "phan-tram", statement := ⟨"Chia một đơn vị thành 100 phần bằng nhau. Mỗi phần là 1% hay 1/100.", "One percent is one hundredth of a whole, or 1/100."⟩ }
]

def lesson : Option Lesson := some {
  slug := "phan-tram"
  description := ⟨"Dùng bảng 100 ô để đổi phần trăm thành phân số và tính một phần của một đại lượng.", "Use a hundred-square grid to connect percentages to fractions and find a part of a quantity."⟩
  lead := ⟨"Cửa hàng giảm 25% cho món đồ giá 80 nghìn đồng. Bạn tiết kiệm bao nhiêu?", "A shop takes 25% off an item priced at 80 dollars. How much do you save?"⟩
  concepts := ["phan-tram"]
  core := [
    ⟨"Chia một đơn vị thành 100 phần bằng nhau. Mỗi phần là 1% hay 1/100.", "One percent is one hundredth of a whole, or 1/100."⟩,
    ⟨"Muốn tính p% của N, lấy N × p rồi chia cho 100.", "To find p% of N, multiply N by p and divide by 100."⟩,
    ⟨"Cùng một tỉ lệ có thể cho hai kết quả khác nhau nếu giá trị ban đầu khác nhau.", "The same percentage can give different amounts when the starting totals differ."⟩]
  sections := [{ heading := ⟨"Tách phần giảm giá", "Separate the discount from the price"⟩, paras := [
    ⟨"25 ô trong 100 ô là một phần tư. Một phần tư của 80 là 20. Sau khi trừ phần giảm, ta còn trả 60.", "25 squares out of 100 make one quarter. One quarter of 80 is 20. Subtract that discount to get a final price of 60."⟩,
    ⟨"Giữ mức 25% và tăng tổng từ 80 lên 160. Số ô tô giữ nguyên, giá trị phần tô tăng gấp đôi.", "Keep 25% and change the total from 80 to 160. The shaded area stays the same while its value doubles."⟩] }]
  confusions := [⟨"Giảm 25% nghĩa là còn trả 75% giá gốc.", "A discount of 25% leaves 75% of the original price to pay."⟩]
  selfCheck := [
    { q := ⟨"15% của 200 bằng bao nhiêu?", "What is 15% of 200?"⟩, a := ⟨"30, vì 200 × 15 / 100 = 30.", "30, because 200 × 15 / 100 = 30."⟩ },
    { q := ⟨"Tăng từ 20% lên 25% là tăng mấy điểm phần trăm?", "How many percentage points separate 20% and 25%?"⟩, a := ⟨"5 điểm phần trăm. So với mức 20% ban đầu, mức tăng tương đối là 5/20 = 25%.", "Five percentage points. Relative to the initial 20%, the increase is 5/20 = 25%."⟩ }]
  scene := {
    alt := ⟨"Bảng 10 hàng, mỗi hàng 10 ô. Mỗi ô biểu diễn 1% tổng.", "Ten rows of ten squares. Each square represents 1% of the total."⟩
    altLong := ⟨"Bảng 10 hàng, mỗi hàng 10 ô. Mỗi ô biểu diễn 1% tổng.", "Ten rows of ten squares. Each square represents 1% of the total."⟩
    caption := ⟨"Giữ mức 25% và tăng tổng từ 80 lên 160. Số ô tô giữ nguyên, giá trị phần tô tăng gấp đôi.", "Keep 25% and change the total from 80 to 160. The shaded area stays the same while its value doubles."⟩
    labels := [
      ⟨"first", ⟨"Phần trăm", "Percent"⟩⟩, ⟨"second", ⟨"Tổng ban đầu", "Starting total"⟩⟩, ⟨"result", ⟨"Giá trị phần tô", "Shaded value"⟩⟩]
  }
}
end Knowledge.Data.PhanTram
