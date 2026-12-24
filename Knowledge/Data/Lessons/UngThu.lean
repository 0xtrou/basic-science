import Knowledge.Basic
namespace Knowledge.Data.UngThu
open Knowledge

private def sinh (lop : Nat) : Source := { subject := .sinh, lop }
private def ext (c : String) : Source := { subject := .sinh, lop := 0, ext := some c }

def facts : List Fact := [
  { id := "ut-nhieu-buoc", concept := "ung-thu",
    statement := ⟨"Đa số ung thư cần nhiều đột biến tích lũy ở gen thúc đẩy phân bào và gen ức chế khối u.", "Most cancers need several mutations to accumulate in genes that drive cell division and in tumour-suppressor genes."⟩,
    sources := [sinh 12] },
  { id := "ut-luy-thua", concept := "ung-thu",
    statement := ⟨"Armitage và Doll nhận thấy tỉ lệ tử vong của nhiều loại ung thư tăng gần theo lũy thừa $6$ của tuổi.", "Armitage and Doll found that the death rate for many cancers rises roughly as the sixth power of age."⟩,
    quantity := some ⟨6, 0, ""⟩,
    sources := [ext "Armitage, P. and Doll, R. (1954). The age distribution of cancer and a multi-stage theory of carcinogenesis. British Journal of Cancer 8(1), 1-12."] },
  { id := "ut-64", concept := "ung-thu",
    statement := ⟨"Theo mô hình đó, tỉ lệ ở tuổi $80$ gấp $64$ lần tuổi $40$.", "By that model, the rate at age $80$ is $64$ times the rate at age $40$."⟩,
    quantity := some ⟨64, 0, ""⟩,
    sources := [ext "Armitage, P. and Doll, R. (1954). The age distribution of cancer and a multi-stage theory of carcinogenesis. British Journal of Cancer 8(1), 1-12."] },
  { id := "ut-di-can", concept := "ung-thu",
    statement := ⟨"Tế bào ung thư ác tính xâm lấn mô lân cận và theo máu hoặc bạch huyết tạo khối u ở nơi khác, gọi là di căn.", "Malignant cancer cells invade nearby tissue and travel by blood or lymph to form tumours elsewhere, called metastasis."⟩,
    sources := [sinh 12] }
]

def lesson : Option Lesson := some {
  slug := "ung-thu"
  description := ⟨"Giải thích vì sao ung thư cần nhiều bước hỏng tích lũy, vì sao tỉ lệ tăng gần theo lũy thừa sáu của tuổi, và giới hạn của mô hình.", "Explain why cancer needs several accumulated faults, why its rate rises roughly as the sixth power of age, and the limits of that model."⟩
  lead := ⟨"Vì sao nguy cơ nhiều loại ung thư tăng nhanh khi người ta lớn tuổi, và vì sao một đột biến đơn lẻ thường chưa đủ để gây bệnh?", "Why does the risk of many cancers climb quickly with age, and why does a single mutation usually fall short of causing one?"⟩
  concepts := ["ung-thu"]
  core := [
    ⟨"Ung thư bắt đầu khi một dòng tế bào tích lũy đủ nhiều đột biến ở các gen điều khiển phân bào; đa số ung thư cần vài bước như vậy.", "Cancer starts when one line of cells accumulates enough mutations in genes that control division; most cancers need several such steps."⟩,
    ⟨"Gen sinh ung giống chân ga bị kẹt ở vị trí nhấn; gen ức chế khối u giống phanh bị hỏng. Thường cần cả hai loại lỗi để tế bào thoát khỏi kiểm soát.", "An oncogene is like an accelerator stuck down; a tumour-suppressor gene is like failed brakes. Usually both kinds of fault are needed for a cell to escape control."⟩,
    ⟨"Trong mô hình của Armitage và Doll, tỉ lệ tăng gần theo lũy thừa $6$ của tuổi: ở tuổi $80$ tỉ lệ gấp $64$ lần tuổi $40$.", "In the Armitage and Doll model, the rate rises roughly as the sixth power of age: at age $80$ it is $64$ times the rate at age $40$."⟩,
    ⟨"Khối u lành tính thường nằm yên tại chỗ; khối u ác tính xâm lấn mô lân cận và có thể di căn sang nơi khác.", "A benign tumour usually stays in place; a malignant one invades nearby tissue and can spread elsewhere."⟩,
    ⟨"Các yếu tố đã biết làm tăng nguy cơ gồm khói thuốc lá, tia cực tím và một số virus như HPV. Phần lớn đột biến trong ung thư xảy ra trong đời sống tế bào và không truyền từ cha mẹ.", "Known risk factors include tobacco smoke, ultraviolet light and some viruses such as HPV. Most cancer mutations arise during a cell's life and are not inherited from parents."⟩]
  sections := [
    { heading := ⟨"Mô hình nhiều bước và lũy thừa sáu", "A multi-stage model and the sixth power"⟩, paras := [
      ⟨"Mô hình nhiều bước của Armitage và Doll (1954) cho rằng tỉ lệ nhiều loại ung thư ở người trưởng thành thời đó tăng gần tỉ lệ với lũy thừa sáu của tuổi. Khi so với tuổi $40$, mô hình viết:",
       "The multi-stage model of Armitage and Doll (1954) holds that the rate of many cancers in adults of that time rose roughly in proportion to the sixth power of age. Comparing with age $40$, the model reads:"⟩,
      ⟨"$R(t) = \\left(\\dfrac{t}{40}\\right)^{6}$", "$R(t) = \\left(\\dfrac{t}{40}\\right)^{6}$"⟩,
      ⟨"Trong đó $t$ là tuổi tính bằng năm, $R$ là tỉ lệ so với tuổi $40$ (không có đơn vị), và $40$ là tuổi gốc để so sánh. Mô hình giả định tỉ lệ chỉ phụ thuộc vào tuổi và tốc độ đột biến không đổi theo thời gian. Mô hình không khớp với mọi loại ung thư. Lũy thừa $6$ ứng với khoảng bảy bước hỏng nối tiếp nhau. Ở tuổi rất cao, tỉ lệ thực tế không còn tăng theo đúng quy luật này.",
       "Here $t$ is age in years, $R$ is the rate relative to age $40$ (no unit), and $40$ is the reference age. The model assumes the rate depends only on age and that the mutation rate stays constant over time. It does not fit every cancer. A sixth power corresponds to about seven successive faults. At very old ages the real rates no longer follow this law."⟩,
      ⟨"Ví dụ: ở tuổi $60$, $R = (60/40)^6 = 1.5^6 \\approx 11.4$, tức khoảng $11.4$ lần so với tuổi $40$. Ở tuổi $80$, $R = 2^6 = 64$.",
       "Example: at age $60$, $R = (60/40)^6 = 1.5^6 \\approx 11.4$, about $11.4$ times the rate at age $40$. At age $80$, $R = 2^6 = 64$."⟩] },
    { heading := ⟨"Đường cong tuổi và giới hạn của nó", "The age curve and its limits"⟩, paras := [
      ⟨"Bảng dưới đây cho vài mốc tuổi. Tỉ lệ ở tuổi $20$ rất thấp so với tuổi $40$, nhưng sau tuổi $60$ nó tăng rất nhanh.",
       "The table gives a few ages. The rate at age $20$ is very low compared with age $40$, but it climbs steeply after age $60$."⟩,
      ⟨"Mô hình không đúng với mọi ung thư: bạch cầu cấp ở trẻ em, ung thư tinh hoàn và ung thư vú quanh thời kì mãn kinh có quy luật theo tuổi khác.",
       "The model does not hold for every cancer: childhood leukaemia, testicular cancer and breast cancer around menopause follow different age patterns."⟩],
      table := some {
        caption := ⟨"Tỉ lệ theo mô hình so với tuổi $40$", "Model rate relative to age $40$"⟩,
        header := [⟨"t (tuổi)", "t (years)"⟩, ⟨"R(t)", "R(t)"⟩],
        rows := [
          [⟨"$20$", "$20$"⟩, ⟨"$0.016$", "$0.016$"⟩],
          [⟨"$40$", "$40$"⟩, ⟨"$1$", "$1$"⟩],
          [⟨"$60$", "$60$"⟩, ⟨"$11.4$", "$11.4$"⟩],
          [⟨"$80$", "$80$"⟩, ⟨"$64$", "$64$"⟩],
          [⟨"$90$", "$90$"⟩, ⟨"$129.7$", "$129.7$"⟩]] } },
    { heading := ⟨"Gen thúc đẩy và gen ức chế", "Accelerators and brakes"⟩, paras := [
      ⟨"Trong tế bào bình thường, gen thúc đẩy phân bào giống chân ga, còn gen ức chế khối u giống phanh. Một đột biến có thể làm chân ga bị kẹt; một đột biến khác làm phanh hỏng. Khi đủ các lỗi như vậy cùng nằm trong một dòng tế bào, phân bào mất kiểm soát và khối u hình thành.",
       "In a normal cell, an oncogene is like an accelerator and a tumour-suppressor gene is like a brake. One mutation can jam the accelerator; another can break the brake. When enough such faults build up in one line of cells, division escapes control and a tumour forms."⟩] },
    { heading := ⟨"Lành tính, ác tính và điều cần biết", "Benign, malignant and what to know"⟩, paras := [
      ⟨"Khối u lành tính thường tăng chậm và nằm yên tại chỗ. Khối u ác tính xâm lấn mô lân cận, rồi theo máu hoặc bạch huyết tạo khối u mới ở nơi khác, gọi là di căn.",
       "A benign tumour usually grows slowly and stays in place. A malignant one invades nearby tissue, then travels by blood or lymph to form new tumours elsewhere, called metastasis."⟩,
      ⟨"Các yếu tố đã biết làm tăng nguy cơ gồm khói thuốc lá, tia cực tím và một số virus như HPV. Phần lớn đột biến trong ung thư xảy ra trong đời sống của tế bào và không truyền từ cha mẹ.",
       "Known risk factors include tobacco smoke, ultraviolet light and some viruses such as HPV. Most cancer mutations arise during a cell's life and are not inherited from parents."⟩,
      ⟨"Nếu bạn lo về một triệu chứng nào đó, hãy hỏi bác sĩ. Bài này chỉ giải thích cơ chế, không đưa ra cách chẩn đoán hay điều trị.",
       "If you are worried about a symptom, ask a doctor. This lesson explains the mechanism only; it gives no advice on diagnosis or treatment."⟩] }
  ]
  confusions := [
    ⟨"Ung thư do một đột biến duy nhất gây ra: không, đa số ung thư cần nhiều bước tích lũy.", "Cancer is caused by a single mutation: no, most cancers need several steps to accumulate."⟩,
    ⟨"Ung thư lây từ người sang người như cảm cúm: không. Một số virus như HPV có thể lây, nhưng khối ung thư là tế bào của chính cơ thể đó.", "Cancer spreads from person to person like flu: no. Some viruses such as HPV can be passed on, but a cancer is made of that person's own cells."⟩,
    ⟨"Có gen ung thư nghĩa là chắc chắn mắc bệnh: không, nguy cơ tăng lên nhưng không phải là chắc chắn.", "Having a cancer gene means getting cancer for certain: no, the risk rises but is not certain."⟩]
  selfCheck := [
    { q := ⟨"Theo mô hình, tỉ lệ ở tuổi $60$ so với tuổi $40$ là bao nhiêu lần?", "In the model, how many times the rate at age $40$ is the rate at age $60$?"⟩,
      a := ⟨"$R(60) = (60/40)^6 = 1.5^6 = 11.390625 \\approx 11.4$, tức khoảng $11.4$ lần.", "$R(60) = (60/40)^6 = 1.5^6 = 11.390625 \\approx 11.4$, about $11.4$ times."⟩ },
    { q := ⟨"Vì sao không thể dùng mô hình này để kết luận về mọi loại ung thư ở trẻ em?", "Why can this model not be used to draw conclusions about every cancer in children?"⟩,
      a := ⟨"Mô hình chỉ khớp với nhiều ung thư ở người trưởng thành thời đó. Bạch cầu cấp ở trẻ em có quy luật theo tuổi khác, nên mô hình không áp dụng được.", "The model fits many cancers in adults of that time only. Childhood leukaemia follows a different age pattern, so the model does not apply."⟩ },
    { q := ⟨"Nếu chỉ một đột biến xảy ra trong một tế bào, theo mô hình nhiều bước, nó có đủ để gây ung thư không?", "If only one mutation occurs in one cell, is that enough to cause cancer in the multi-step picture?"⟩,
      a := ⟨"Thường là không. Đa số ung thư cần nhiều đột biến tích lũy trong cùng một dòng tế bào, nên một đột biến đơn lẻ thường chưa đủ.", "Usually not. Most cancers need several mutations to build up in the same line of cells, so a single mutation is usually not enough."⟩ }]
  scene := {
    alt := ⟨"Bảy chiếc khóa vàng; cột hồng so với cột trắng ở tuổi 40 cao dần khi tuổi tăng, cạnh đồ thị.", "Seven amber locks; a pink column against a white one at age 40 grows as age rises, beside a graph."⟩
    altLong := ⟨"Bảy khóa vàng xếp thành hàng; cột hồng so với cột trắng ở tuổi 40 cao dần khi kéo tuổi t từ 20 đến 90, kèm đồ thị R theo t.", "Seven amber locks sit in a row; the pink column against the white age-40 column grows as age t is dragged from 20 to 90, beside a graph of R against t."⟩
    caption := ⟨"Kéo tuổi $t$ từ $20$ đến $90$ để thấy $R = (t/40)^6$; tại $t = 80$, $R = 64$. Khóa và cột chỉ là minh họa. Mô hình chỉ khớp với nhiều ung thư ở người trưởng thành thời đó, không phải mọi ung thư.", "Drag the age $t$ from $20$ to $90$ to see $R = (t/40)^6$; at $t = 80$, $R = 64$. The locks and columns are illustrations. The model fits many cancers in adults of that time, not every cancer."⟩
    labels := [⟨"first", ⟨"t (tuổi)", "t (years)"⟩⟩, ⟨"result", ⟨"Tỉ lệ so với tuổi 40", "Rate relative to age 40"⟩⟩]
    data := []
  }
}
end Knowledge.Data.UngThu
