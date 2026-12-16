import Knowledge.Basic
namespace Knowledge.Data.DoLuongVaDonVi
open Knowledge

def facts : List Fact := [
  { id := "do-luong-va-don-vi-rule", concept := "do-luong", statement := ⟨"Độ dài bằng số chỉ ở đầu phải trừ số chỉ ở đầu trái trên thước tăng dần sang phải.", "On a ruler increasing to the right, length equals the right reading minus the left reading."⟩ }
]

def lesson : Option Lesson := some {
  slug := "do-luong-va-don-vi"
  description := ⟨"Đo độ dài trên thước và đổi giữa mét, xentimét và milimét bằng các lũy thừa của mười.", "Measure a length on a ruler and convert between metres, centimetres and millimetres using powers of ten."⟩
  lead := ⟨"Nếu bút chì bắt đầu ở vạch 2 cm và kết thúc ở vạch 8 cm, nó dài bao nhiêu?", "A pencil starts at the 2 cm mark and ends at 8 cm. How long is it?"⟩
  concepts := ["do-luong"]
  core := [
    ⟨"Độ dài bằng số chỉ ở đầu phải trừ số chỉ ở đầu trái trên thước tăng dần sang phải.", "On a ruler increasing to the right, length equals the right reading minus the left reading."⟩,
    ⟨"1 m = 100 cm = 1 000 mm. Đơn vị càng nhỏ thì số đo cùng một vật càng lớn.", "1 m = 100 cm = 1,000 mm. Smaller units give a larger number for the same length."⟩,
    ⟨"Trong hệ SI, mét đo độ dài, kilôgam đo khối lượng và giây đo thời gian.", "In SI, the metre measures length, the kilogram measures mass and the second measures time."⟩]
  sections := [{ heading := ⟨"Đọc hai đầu thước", "Read both ends"⟩, paras := [
    ⟨"Độ dài bút là 8 − 2 = 6 cm, tức 60 mm hay 0,06 m. Viết theo lũy thừa của mười, đó là 6 × 10⁻² m.", "The pencil measures 8 − 2 = 6 cm, or 60 mm or 0.06 m. In powers of ten this is 6 × 10⁻² m."⟩,
    ⟨"Dịch hai đầu từ 2 và 8 sang 3 và 9. Kiểm tra xem độ dài có thay đổi không.", "Move the endpoints from 2 and 8 to 3 and 9. Check whether the length changes."⟩] }]
  confusions := [⟨"Đọc vạch cuối chỉ cho đúng độ dài khi đầu kia ở vạch 0.", "The end reading alone gives the length only if the other end starts at zero."⟩]
  selfCheck := [
    { q := ⟨"Từ vạch 1 cm tới 9 cm dài bao nhiêu milimét?", "How many millimetres separate 1 cm and 9 cm?"⟩, a := ⟨"8 cm bằng 80 mm vì mỗi xentimét có 10 milimét.", "8 cm equals 80 mm because each centimetre contains ten millimetres."⟩ },
    { q := ⟨"0,3 m bằng bao nhiêu xentimét?", "How many centimetres are in 0.3 m?"⟩, a := ⟨"30 cm vì 0,3 × 100 = 30.", "30 cm because 0.3 × 100 = 30."⟩ }]
  scene := {
    alt := ⟨"Hai đầu của một đoạn thẳng nằm trên thước dài 10 cm.", "Two endpoints on a ten-centimetre ruler."⟩
    altLong := ⟨"Hai đầu của một đoạn thẳng nằm trên thước dài 10 cm.", "Two endpoints on a ten-centimetre ruler."⟩
    caption := ⟨"Dịch hai đầu từ 2 và 8 sang 3 và 9. Kiểm tra xem độ dài có thay đổi không.", "Move the endpoints from 2 and 8 to 3 and 9. Check whether the length changes."⟩
    labels := [
      ⟨"first", ⟨"Đầu A (cm)", "End A (cm)"⟩⟩, ⟨"second", ⟨"Đầu B (cm)", "End B (cm)"⟩⟩, ⟨"result", ⟨"Độ dài", "Length"⟩⟩]
  }
}
end Knowledge.Data.DoLuongVaDonVi
