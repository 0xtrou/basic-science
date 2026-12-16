import Knowledge.Basic
import Knowledge.Data.Datasets
namespace Knowledge.Data.DayHoatDongHoaHoc
open Knowledge

/-- Facts of lesson `day-hoat-dong-hoa-hoc`. Each fact belongs to a concept id from `Knowledge.Data.Concepts`. -/
def facts : List Fact := [
  { id := "hd-day", concept := "day-hoat-dong",
    statement := ⟨"Dãy hoạt động hóa học của kim loại (dãy rút gọn): K, Na, Mg, Al, Zn, Fe, Pb, (H), Cu, Ag, Au. Mức độ hoạt động giảm dần từ trái sang phải. H không phải kim loại, được đặt vào dãy để làm mốc.",
                  "The reactivity series of metals (short form): K, Na, Mg, Al, Zn, Fe, Pb, (H), Cu, Ag, Au. Reactivity falls from left to right. H is not a metal; it sits in the series as a reference point."⟩,
    sources := [{ subject := .hoa, lop := 9 }] },
  { id := "hd-axit", concept := "day-hoat-dong",
    statement := ⟨"Kim loại đứng trước H tác dụng với dung dịch axit loãng (HCl, H₂SO₄ loãng) và giải phóng khí H₂; kim loại đứng sau H (Cu, Ag, Au) thì không.",
                  "A metal above H reacts with dilute acid (HCl, dilute H₂SO₄) and releases H₂ gas; metals below H (Cu, Ag, Au) do not."⟩,
    sources := [{ subject := .hoa, lop := 9 }] },
  { id := "hd-muoi", concept := "day-hoat-dong",
    statement := ⟨"Kim loại đứng trước đẩy được kim loại đứng sau ra khỏi dung dịch muối của nó. Ví dụ: Fe + CuSO₄ → FeSO₄ + Cu; Cu + 2AgNO₃ → Cu(NO₃)₂ + 2Ag.",
                  "A metal higher in the series pushes a lower metal out of its salt solution. Examples: Fe + CuSO₄ → FeSO₄ + Cu; Cu + 2AgNO₃ → Cu(NO₃)₂ + 2Ag."⟩,
    sources := [{ subject := .hoa, lop := 9 }] },
  { id := "hd-ngoai-le", concept := "day-hoat-dong",
    statement := ⟨"K và Na phản ứng với nước ngay ở nhiệt độ thường (2Na + 2H₂O → 2NaOH + H₂↑) nên không dùng để đẩy kim loại khỏi dung dịch muối.",
                  "K and Na react with water at room temperature (2Na + 2H₂O → 2NaOH + H₂↑), so they cannot be used to displace metals from salt solutions."⟩,
    sources := [{ subject := .hoa, lop := 9 }] },
  { id := "hd-vang", concept := "day-hoat-dong",
    statement := ⟨"Vàng đứng cuối dãy nên rất khó phản ứng hóa học: có thể gặp ở dạng đơn chất trong tự nhiên, không gỉ, không xỉn. Vàng không tan trong HCl hoặc HNO₃ riêng rẽ nhưng tan trong nước cường toan (hỗn hợp axit nitric đặc và axit clohiđric đặc).",
                  "Gold is last in the series, so it hardly reacts: it can occur as the pure metal in nature, and it neither rusts nor tarnishes. Gold does not dissolve in HCl or HNO₃ alone but dissolves in aqua regia (a mix of concentrated nitric and hydrochloric acid)."⟩,
    sources := [{ subject := .hoa, lop := 9 }] },
  { id := "hd-nghia-hoat-dong", concept := "day-hoat-dong",
    statement := ⟨"\"Hoạt động\" ở đây nghĩa là dễ phản ứng hóa học, không liên quan tới khả năng dẫn điện: vàng đứng cuối dãy nhưng dẫn điện tốt.",
                  "\"Reactive\" here means easy to react chemically; it has nothing to do with conducting electricity: gold is last in the series yet conducts very well."⟩,
    sources := [{ subject := .hoa, lop := 9 }] },
  { id := "hd-thuy-ngan", concept := "day-hoat-dong",
    statement := ⟨"Thủy ngân (Hg) không có trong dãy rút gọn; trong dãy đầy đủ nó nằm giữa Cu và Ag.",
                  "Mercury (Hg) is not in the short series; in the fuller series it sits between Cu and Ag."⟩,
    sources := [{ subject := .hoa, lop := 9 }] }
]

/-- Lesson `day-hoat-dong-hoa-hoc` (Bài 9, môn Hóa học, giai đoạn 2). -/
def lesson : Option Lesson := some {
  slug := "day-hoat-dong-hoa-hoc"
  description := ⟨"Kim loại nào đẩy được kim loại nào, kim loại nào phản ứng với axit, và vì sao vàng đứng cuối dãy.",
                  "Which metal pushes out which, which metals react with acid, and why gold comes last in the series."⟩
  lead := ⟨"Có kim loại phản ứng rất mạnh, có kim loại gần như đứng yên. Dãy hoạt động hóa học xếp chúng từ mạnh đến yếu để ta đoán trước phản ứng.",
           "Some metals react very strongly, others barely move. The reactivity series ranks them from strong to weak so that we can predict reactions."⟩
  concepts := ["day-hoat-dong"]
  core := [
    ⟨"Dãy hoạt động xếp kim loại từ mạnh đến yếu về phản ứng hóa học. H là mốc so sánh với axit.",
     "The series ranks metals from strong to weak in chemical reactivity. H is a reference point for acids."⟩,
    ⟨"Kim loại đứng trước H đẩy được hiđro ra khỏi axit loãng như HCl, H₂SO₄ loãng; kim loại đứng sau H thì không. HNO₃ loãng là ngoại lệ vì có tính oxi hóa.",
     "A metal above H pushes hydrogen out of dilute acids such as HCl or dilute H₂SO₄; a metal below H does not. Dilute HNO₃ is an exception."⟩,
    ⟨"Kim loại đứng trước đẩy được kim loại đứng sau ra khỏi dung dịch muối của nó, trừ K, Na, Ca và các kim loại khác phản ứng mạnh với nước.",
     "A metal above another pushes it out of that metal's salt solution, except K, Na, Ca and other metals that react strongly with water."⟩,
    ⟨"K và Na phản ứng với nước trước, nên không dùng để đẩy kim loại khỏi muối.",
     "K and Na react with water first, so they are not used to displace metals from salts."⟩
  ]
  sections := [
    { heading := ⟨"Dãy hoạt động hóa học của kim loại", "The reactivity series of metals"⟩
      paras := [
        ⟨"Dãy hoạt động hóa học của kim loại (dãy rút gọn) là: **K, Na, Mg, Al, Zn, Fe, Pb, (H), Cu, Ag, Au**. Mức độ hoạt động giảm dần từ trái sang phải. H không phải kim loại, được đặt vào dãy để làm mốc.",
         "The reactivity series of metals (short form) is: **K, Na, Mg, Al, Zn, Fe, Pb, (H), Cu, Ag, Au**. Reactivity falls from left to right. H is not a metal; it sits in the series as a reference point."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Quy tắc 1: phản ứng với axit", "Rule 1: reaction with acid"⟩
      paras := [
        ⟨"Kim loại đứng trước H tác dụng với dung dịch axit loãng như HCl, H₂SO₄ loãng, và giải phóng khí H₂. Kim loại đứng sau H, như Cu, Ag và Au, thì không.",
         "A metal above H reacts with dilute acid such as HCl or dilute H₂SO₄ and releases H₂ gas. Metals below H, such as Cu, Ag and Au, do not react."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Quy tắc 2: đẩy kim loại khỏi muối", "Rule 2: displacing a metal from a salt"⟩
      paras := [
        ⟨"Kim loại đứng trước đẩy được kim loại đứng sau ra khỏi dung dịch muối của nó. Hai ví dụ:",
         "A metal higher in the series pushes a lower metal out of its salt solution. Two examples:"⟩
      ]
      bullets := [
        ⟨"Fe + CuSO₄ → FeSO₄ + Cu: sắt đẩy đồng ra khỏi dung dịch.", "Fe + CuSO₄ → FeSO₄ + Cu: iron pushes copper out of the solution."⟩,
        ⟨"Cu + 2AgNO₃ → Cu(NO₃)₂ + 2Ag: đồng đẩy bạc ra khỏi dung dịch.", "Cu + 2AgNO₃ → Cu(NO₃)₂ + 2Ag: copper pushes silver out of the solution."⟩
      ]
      table := none },
    { heading := ⟨"Còn Na và K thì sao?", "What about Na and K?"⟩
      paras := [
        ⟨"K và Na phản ứng với nước ngay ở nhiệt độ thường: 2Na + 2H₂O → 2NaOH + H₂↑. Vì vậy chúng không dùng để đẩy kim loại khỏi dung dịch muối, vì nước đã phản ứng trước.",
         "K and Na react with water at room temperature: 2Na + 2H₂O → 2NaOH + H₂↑. So they are not used to push metals out of salt solutions, because the water reacts first."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Vàng đứng cuối nghĩa là gì?", "What does it mean that gold comes last?"⟩
      paras := [
        ⟨"Vàng đứng cuối dãy nên rất khó phản ứng hóa học: có thể gặp ở dạng đơn chất trong tự nhiên, không gỉ, không xỉn. Vàng không tan trong HCl hoặc HNO₃ riêng rẽ nhưng tan trong nước cường toan, hỗn hợp axit nitric đặc và axit clohiđric đặc. Vàng vẫn dẫn điện tốt, xem [Bài 4](lesson:kim-loai-dan-dien-va-chat-tro): “hoạt động” ở đây chỉ nói về phản ứng hóa học.",
         "Gold is last in the series, so it hardly reacts: it can occur as the pure metal in nature, and it neither rusts nor tarnishes. Gold does not dissolve in HCl or HNO₃ alone but dissolves in aqua regia, a mix of concentrated nitric and hydrochloric acid. Gold still conducts well, see [Lesson 4](lesson:kim-loai-dan-dien-va-chat-tro): “reactive” here only describes chemical reactions."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Thủy ngân", "Mercury"⟩
      paras := [
        ⟨"Thủy ngân (Hg) không có trong dãy rút gọn. Trong dãy đầy đủ, nó nằm giữa đồng và bạc.",
         "Mercury (Hg) is not in the short series. In the fuller series, it sits between copper and silver."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"“Vàng đứng cuối dãy nên không dẫn điện” là sai. Dãy hoạt động nói về phản ứng hóa học; vàng dẫn điện tốt.",
     "“Gold is last, so it does not conduct” is wrong. The series is about chemical reactions; gold conducts well."⟩,
    ⟨"“K và Na đẩy được mọi kim loại khỏi muối vì chúng hoạt động nhất” là sai. Chúng phản ứng với nước trước.",
     "“K and Na push every metal out of salts because they are most reactive” is wrong. They react with water first."⟩,
    ⟨"“H là kim loại nên đẩy được kim loại khỏi muối” là sai. H không phải kim loại; nó chỉ là mốc so sánh với axit.",
     "“H is a metal, so it displaces metals from salts” is wrong. H is not a metal; it is only the reference point for acids."⟩
  ]
  selfCheck := [
    { q := ⟨"Sắt có đẩy được đồng ra khỏi dung dịch CuSO₄ không? Viết phương trình.",
            "Can iron push copper out of a CuSO₄ solution? Write the equation."⟩,
      a := ⟨"Có: Fe + CuSO₄ → FeSO₄ + Cu. Sắt đứng trước đồng trong dãy.",
            "Yes: Fe + CuSO₄ → FeSO₄ + Cu. Iron is above copper in the series."⟩ },
    { q := ⟨"Đồng có tác dụng với dung dịch HCl loãng không? Vì sao?",
            "Does copper react with dilute HCl? Why?"⟩,
      a := ⟨"Không. Cu đứng sau H trong dãy nên không đẩy được hiđro ra khỏi axit.",
            "No. Cu is below H in the series, so it cannot push hydrogen out of the acid."⟩ },
    { q := ⟨"Vì sao vàng có thể nằm trong tự nhiên ở dạng đơn chất, và vì sao vàng nguyên chất không xỉn?",
            "Why can gold occur as the pure metal in nature, and why does pure gold not tarnish?"⟩,
      a := ⟨"Vì vàng đứng cuối dãy, rất khó phản ứng hóa học, nên vàng nguyên chất không bị gỉ hay xỉn. Đồ trang sức thường là hợp kim nên vẫn có thể xỉn.",
            "Because gold is last in the series and hardly reacts chemically, so pure gold does not rust or tarnish. Jewellery is often an alloy, so it can still tarnish."⟩ }
  ]
  mnemonic := some Knowledge.Data.activityMnemonic
  scene := {
    alt := ⟨"Các kim loại xếp thành dãy từ mạnh đến yếu; một thanh kim loại nhúng vào dung dịch, có khí bay lên hoặc kim loại mới bám ra.",
           "Metals lined up from strong to weak; a metal strip in a solution either bubbles gas or sheds a new metal."⟩
    altLong := ⟨"Hàng quả cầu trên cùng là dãy hoạt động, từ trái sang phải giảm dần. Chọn một kim loại và một dung dịch. Nếu kim loại đứng trước, có bọt khí H₂ (với axit) hoặc kim loại mới bám lên thanh (với muối). Nếu đứng sau, không có gì xảy ra.",
               "The row of spheres on top is the series, weakening from left to right. Choose a metal and a solution. If the metal is higher, bubbles of H₂ appear (with acid) or a new metal coats the strip (with a salt). If it is lower, nothing happens."⟩
    caption := ⟨"Chọn kim loại, dung dịch và kéo thời gian. Kim loại đứng trước trong dãy đẩy được chất đứng sau ra khỏi dung dịch. Phản ứng xảy ra hay không do vị trí trong dãy quyết định; màu dung dịch và lớp kim loại bám vào chỉ mang tính minh họa.",
               "Choose a metal, a solution and drag the time. A metal higher in the series pushes out the one below it from the solution. Whether a reaction happens is decided by the position in the series; the colours of the solutions and the metal coating are illustrative."⟩
    data := ["activitySeries", "solutions", "reactions"]
    labels := [
      { key := "metal-label", text := ⟨"Thanh kim loại", "Metal strip"⟩ },
      { key := "sol-label", text := ⟨"Dung dịch", "Solution"⟩ },
      { key := "time-label", text := ⟨"Thời gian", "Time"⟩ },
      { key := "ro-react", text := ⟨"Có phản ứng không?", "Does it react?"⟩ },
      { key := "ro-eq", text := ⟨"Phương trình", "Equation"⟩ },
      { key := "eq-none", text := ⟨"Không có", "None"⟩ },
      { key := "lbl-strong", text := ⟨"Hoạt động mạnh", "More reactive"⟩ },
      { key := "lbl-weak", text := ⟨"Hoạt động yếu", "Less reactive"⟩ },
      { key := "yes-acid", text := ⟨"Có: {m} đứng trước H trong dãy nên đẩy được hiđro ra khỏi axit, có khí H₂ thoát ra.", "Yes: {m} is above H in the series, so it pushes hydrogen out of the acid and H₂ bubbles off."⟩ },
      { key := "yes-salt", text := ⟨"Có: {m} đứng trước {x} trong dãy nên đẩy được {x} ra khỏi dung dịch.", "Yes: {m} is above {x} in the series, so it displaces {x} from the solution."⟩ },
      { key := "no-acid", text := ⟨"Không: {m} đứng sau H trong dãy nên không đẩy được hiđro ra khỏi axit.", "No: {m} is below H in the series, so it cannot push hydrogen out of the acid."⟩ },
      { key := "no-salt", text := ⟨"Không: {m} đứng sau {x} trong dãy nên không đẩy được {x}.", "No: {m} is below {x} in the series, so it cannot displace {x}."⟩ },
      { key := "same", text := ⟨"Không có gì xảy ra: cùng một kim loại.", "Nothing happens: it is the same metal."⟩ }
    ]
  }
}

end Knowledge.Data.DayHoatDongHoaHoc
