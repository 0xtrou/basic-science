import Knowledge.Basic
namespace Knowledge.Data.PhanSo
open Knowledge

def facts : List Fact := [
  { id := "phan-so-rule", concept := "phan-so", statement := ⟨"Mẫu số cho biết một đơn vị được chia thành bao nhiêu phần bằng nhau.", "The denominator tells how many equal parts make one whole."⟩ }
]

def lesson : Option Lesson := some {
  slug := "phan-so"
  description := ⟨"Chia một thanh thành các phần bằng nhau rồi so sánh những phân số có cùng giá trị.", "Split a bar into equal pieces and compare fractions that represent the same amount."⟩
  lead := ⟨"Hai bạn cùng ăn ba miếng bánh. Làm sao biết ai ăn nhiều hơn?", "Two friends each eat three slices of cake. How can you tell who ate more?"⟩
  concepts := ["phan-so"]
  core := [
    ⟨"Mẫu số cho biết một đơn vị được chia thành bao nhiêu phần bằng nhau.", "The denominator tells how many equal parts make one whole."⟩,
    ⟨"Tử số đếm số phần được lấy. Trong 3/4, ta lấy ba phần tư.", "The numerator counts the parts taken. In 3/4 we take three quarters."⟩,
    ⟨"Nhân cả tử và mẫu với cùng một số nguyên dương giữ nguyên giá trị phân số.", "Multiplying both terms by the same positive integer preserves the fraction."⟩]
  sections := [{ heading := ⟨"Một nửa có thể là mấy miếng?", "How many pieces make half?"⟩, paras := [
    ⟨"Chia bánh thành bốn phần bằng nhau rồi lấy hai phần. Cắt đôi từng phần, kể cả phần chưa lấy. Ta có bốn trong tám miếng, vẫn là nửa chiếc bánh.", "Take two equal quarters of a cake. Cut every piece in half, including the remaining pieces. You now have four of eight slices, still half the cake."⟩,
    ⟨"So sánh 2/4 và 4/8. Quan sát độ dài phần được tô khi số miếng thay đổi.", "Compare 2/4 with 4/8. Watch the shaded length as the number of pieces changes."⟩] }]
  confusions := [⟨"Cùng tử số chưa đủ để so sánh số bánh đã ăn. Cần biết kích thước bánh và kích thước mỗi miếng.", "Equal numerators alone cannot tell you how much cake was eaten. Both cake size and slice size matter."⟩]
  selfCheck := [
    { q := ⟨"3/6 bằng bao nhiêu phần hai?", "How many halves is 3/6?"⟩, a := ⟨"Một nửa. Chia cả tử và mẫu cho 3 được 1/2.", "One half. Divide both terms by 3 to get 1/2."⟩ },
    { q := ⟨"Cùng một thanh, 3/4 hay 3/8 dài hơn?", "On the same bar, which is longer, 3/4 or 3/8?"⟩, a := ⟨"3/4 dài gấp đôi vì mỗi phần tư bằng hai phần tám.", "3/4 is twice as long because each quarter is two eighths."⟩ }]
  scene := {
    alt := ⟨"Thanh chia thành các phần bằng nhau, tô từ trái sang phải.", "A bar split into equal parts, shaded from left to right."⟩
    altLong := ⟨"Thanh chia thành các phần bằng nhau, tô từ trái sang phải.", "A bar split into equal parts, shaded from left to right."⟩
    caption := ⟨"So sánh 2/4 và 4/8. Quan sát độ dài phần được tô khi số miếng thay đổi.", "Compare 2/4 with 4/8. Watch the shaded length as the number of pieces changes."⟩
    labels := [
      ⟨"first", ⟨"Số phần bằng nhau", "Equal parts"⟩⟩, ⟨"second", ⟨"Số phần muốn tô", "Pieces to shade"⟩⟩, ⟨"result", ⟨"Phân số được tô", "Shaded fraction"⟩⟩]
  }
}
end Knowledge.Data.PhanSo
