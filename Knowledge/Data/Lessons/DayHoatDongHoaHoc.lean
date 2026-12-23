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
  lead := ⟨"Thả đinh sắt vào dung dịch đồng sunfat xanh lam, một lớp đồng đỏ bám ngay lên đinh; còn thả nhẫn vàng vào thì chẳng có gì xảy ra. Dãy hoạt động hóa học xếp các kim loại từ mạnh đến yếu để ta đoán trước những phản ứng như thế.",
           "Dip an iron nail into blue copper sulfate solution and red copper coats the nail; drop a gold ring in and nothing happens. The reactivity series ranks metals from reactive to unreactive so we can predict these reactions."⟩
  concepts := ["day-hoat-dong"]
  core := [
    ⟨"Dãy hoạt động hóa học xếp kim loại từ mạnh đến yếu về phản ứng hóa học: $\\mathrm{K, Na, Mg, Al, Zn, Fe, Pb, (H), Cu, Ag, Au}$.",
     "The reactivity series orders metals from most to least chemically reactive: $\\mathrm{K, Na, Mg, Al, Zn, Fe, Pb, (H), Cu, Ag, Au}$."⟩,
    ⟨"Kim loại đứng trước $\\mathrm{H}$ tác dụng với axit loãng ($\\mathrm{HCl}$, $\\mathrm{H_2SO_4}$ loãng) giải phóng khí $\\mathrm{H_2}$; kim loại đứng sau $\\mathrm{H}$ thì không (riêng $\\mathrm{HNO_3}$ là ngoại lệ có tính oxi hóa mạnh).",
     "Metals above $\\mathrm{H}$ react with dilute acids ($\\mathrm{HCl}$, dilute $\\mathrm{H_2SO_4}$) releasing $\\mathrm{H_2}$ gas; metals below $\\mathrm{H}$ do not (oxidising acids like $\\mathrm{HNO_3}$ are exceptions)."⟩,
    ⟨"Kim loại đứng trước đẩy được kim loại đứng sau ra khỏi dung dịch muối của nó, chẳng hạn $\\mathrm{Fe} + \\mathrm{CuSO_4} \\to \\mathrm{FeSO_4} + \\mathrm{Cu}$.",
     "A metal higher in the series displaces a lower metal from its salt solution, such as $\\mathrm{Fe} + \\mathrm{CuSO_4} \\to \\mathrm{FeSO_4} + \\mathrm{Cu}$."⟩,
    ⟨"Các kim loại kiềm như $\\mathrm{K}$ và $\\mathrm{Na}$ phản ứng mạnh với nước ngay ở nhiệt độ thường nên không dùng để đẩy kim loại khỏi muối.",
     "Alkali metals such as $\\mathrm{K}$ and $\\mathrm{Na}$ react vigorously with water at room temperature, so they are not used to displace metals from salts."⟩
  ]
  sections := [
    { heading := ⟨"Dãy hoạt động hóa học của kim loại", "The reactivity series of metals"⟩
      paras := [
        ⟨"Dãy hoạt động hóa học rút gọn của kim loại xếp theo chiều giảm dần từ trái sang phải:",
         "The short reactivity series of metals, weakening from left to right:"⟩,
        ⟨"$\\mathrm{K,\\ Na,\\ Mg,\\ Al,\\ Zn,\\ Fe,\\ Pb,\\ (H),\\ Cu,\\ Ag,\\ Au}$",
         "$\\mathrm{K,\\ Na,\\ Mg,\\ Al,\\ Zn,\\ Fe,\\ Pb,\\ (H),\\ Cu,\\ Ag,\\ Au}$"⟩,
        ⟨"Hiđro ($\\mathrm{H}$) không phải kim loại mà được đặt làm mốc so sánh cho phản ứng với axit.",
         "Hydrogen ($\\mathrm{H}$) is not a metal; it sits in the line-up as a benchmark for reactions with acids."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Quy tắc 1: phản ứng với axit loãng", "Rule 1: reaction with dilute acid"⟩
      paras := [
        ⟨"Kim loại đứng trước $\\mathrm{H}$ tác dụng với dung dịch axit loãng như $\\mathrm{HCl}$ hoặc $\\mathrm{H_2SO_4}$ loãng và giải phóng khí hiđro, ví dụ $\\mathrm{Zn} + 2\\mathrm{HCl} \\to \\mathrm{ZnCl_2} + \\mathrm{H_2}\\uparrow$. Các kim loại đứng sau $\\mathrm{H}$ như $\\mathrm{Cu}$, $\\mathrm{Ag}$ và $\\mathrm{Au}$ không phản ứng.",
         "A metal above $\\mathrm{H}$ reacts with dilute $\\mathrm{HCl}$ or $\\mathrm{H_2SO_4}$ and releases hydrogen gas, for example $\\mathrm{Zn} + 2\\mathrm{HCl} \\to \\mathrm{ZnCl_2} + \\mathrm{H_2}\\uparrow$. Metals below $\\mathrm{H}$ — $\\mathrm{Cu}$, $\\mathrm{Ag}$ and $\\mathrm{Au}$ — do not react."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Quy tắc 2: đẩy kim loại khỏi muối", "Rule 2: displacing a metal from a salt"⟩
      paras := [
        ⟨"Kim loại đứng trước (từ $\\mathrm{Mg}$ trở đi) đẩy được kim loại đứng sau ra khỏi dung dịch muối của nó:",
         "A metal higher in the series (from $\\mathrm{Mg}$ onward) pushes a lower metal out of its salt solution:"⟩
      ]
      bullets := [
        ⟨"$\\mathrm{Fe} + \\mathrm{CuSO_4} \\to \\mathrm{FeSO_4} + \\mathrm{Cu}$: sắt đẩy đồng ra khỏi dung dịch.", "$\\mathrm{Fe} + \\mathrm{CuSO_4} \\to \\mathrm{FeSO_4} + \\mathrm{Cu}$: iron displaces copper from solution."⟩,
        ⟨"$\\mathrm{Cu} + 2\\mathrm{AgNO_3} \\to \\mathrm{Cu(NO_3)_2} + 2\\mathrm{Ag}$: đồng đẩy bạc ra khỏi dung dịch.", "$\\mathrm{Cu} + 2\\mathrm{AgNO_3} \\to \\mathrm{Cu(NO_3)_2} + 2\\mathrm{Ag}$: copper displaces silver from solution."⟩
      ]
      table := none },
    { heading := ⟨"Còn Na và K thì sao?", "What about Na and K?"⟩
      paras := [
        ⟨"$\\mathrm{K}$ và $\\mathrm{Na}$ phản ứng dữ dội với nước ngay ở nhiệt độ thường: $2\\mathrm{Na} + 2\\mathrm{H_2O} \\to 2\\mathrm{NaOH} + \\mathrm{H_2}\\uparrow$. Vì nước trong dung dịch phản ứng trước, ta không dùng $\\mathrm{K}$ hay $\\mathrm{Na}$ để đẩy kim loại khác ra khỏi dung dịch muối.",
         "$\\mathrm{K}$ and $\\mathrm{Na}$ react vigorously with water at room temperature: $2\\mathrm{Na} + 2\\mathrm{H_2O} \\to 2\\mathrm{NaOH} + \\mathrm{H_2}\\uparrow$. Because the water reacts first, they cannot be used to displace metals from aqueous salts."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Vàng đứng cuối nghĩa là gì?", "What does it mean that gold comes last?"⟩
      paras := [
        ⟨"Vàng ($\\mathrm{Au}$) đứng cuối dãy nên rất khó phản ứng hóa học: có thể gặp ở dạng đơn chất trong tự nhiên, không gỉ và không xỉn. Vàng không tan trong $\\mathrm{HCl}$ hay $\\mathrm{HNO_3}$ riêng rẽ mà chỉ tan trong nước cường toan (hỗn hợp $\\mathrm{HNO_3}$ đặc và $\\mathrm{HCl}$ đặc). Dù trơ về hóa học, vàng vẫn dẫn điện rất tốt — xem [bài Kim loại dẫn điện và chất trơ](lesson:kim-loai-dan-dien-va-chat-tro).",
         "Gold ($\\mathrm{Au}$) sits last in the series, so it rarely reacts: it can be found as pure metal in nature and resists rust and tarnish. It does not dissolve in $\\mathrm{HCl}$ or $\\mathrm{HNO_3}$ alone, only in aqua regia (concentrated $\\mathrm{HNO_3}$ plus $\\mathrm{HCl}$). Even though chemically inert, gold conducts electricity very well — see [the Metals, Conduction and Inertness lesson](lesson:kim-loai-dan-dien-va-chat-tro)."⟩
      ]
      bullets := []
      table := none },
    { heading := ⟨"Thủy ngân", "Mercury"⟩
      paras := [
        ⟨"Thủy ngân ($\\mathrm{Hg}$) không xuất hiện trong dãy rút gọn 11 vị trí; trong dãy đầy đủ hơn, $\\mathrm{Hg}$ nằm giữa $\\mathrm{Cu}$ và $\\mathrm{Ag}$.",
         "Mercury ($\\mathrm{Hg}$) is omitted from the 11-item short list; in the fuller series, $\\mathrm{Hg}$ sits between $\\mathrm{Cu}$ and $\\mathrm{Ag}$."⟩
      ]
      bullets := []
      table := none }
  ]
  confusions := [
    ⟨"“Vàng đứng cuối dãy nên không dẫn điện” là sai. Dãy hoạt động chỉ nói về phản ứng hóa học; vàng vẫn dẫn điện đứng thứ 3 trong các kim loại quen thuộc.",
     "“Gold is last, so it does not conduct” is wrong. The reactivity series describes chemical reactions only; gold ranks 3rd in electrical conduction among familiar metals."⟩,
    ⟨"“$\\mathrm{K}$ và $\\mathrm{Na}$ đẩy được mọi kim loại khỏi muối vì mạnh nhất” là sai. Trong dung dịch nước, chúng phản ứng với nước trước.",
     "“$\\mathrm{K}$ and $\\mathrm{Na}$ displace every metal from aqueous salts because they are most reactive” is wrong. They react with the water first."⟩,
    ⟨"“$\\mathrm{H}$ là kim loại nên đẩy được kim loại khỏi muối” là sai. $\\mathrm{H}$ là phi kim, chỉ đóng vai trò mốc so sánh với axit.",
     "“$\\mathrm{H}$ is a metal that displaces metals from salts” is wrong. $\\mathrm{H}$ is a non-metal included strictly as a reference point for acids."⟩
  ]
  selfCheck := [
    { q := ⟨"Sắt có đẩy được đồng ra khỏi dung dịch $\\mathrm{CuSO_4}$ không? Viết phương trình phản ứng.",
            "Can iron push copper out of a $\\mathrm{CuSO_4}$ solution? Write the balanced equation."⟩,
      a := ⟨"Có, vì $\\mathrm{Fe}$ đứng trước $\\mathrm{Cu}$: $\\mathrm{Fe} + \\mathrm{CuSO_4} \\to \\mathrm{FeSO_4} + \\mathrm{Cu}$.",
            "Yes, because $\\mathrm{Fe}$ stands above $\\mathrm{Cu}$: $\\mathrm{Fe} + \\mathrm{CuSO_4} \\to \\mathrm{FeSO_4} + \\mathrm{Cu}$."⟩ },
    { q := ⟨"Đồng ($\\mathrm{Cu}$) có tác dụng với dung dịch $\\mathrm{HCl}$ loãng không? Vì sao?",
            "Does copper ($\\mathrm{Cu}$) react with dilute $\\mathrm{HCl}$? Why?"⟩,
      a := ⟨"Không. $\\mathrm{Cu}$ đứng sau $\\mathrm{H}$ trong dãy nên không đẩy được hiđro ra khỏi axit loãng.",
            "No. $\\mathrm{Cu}$ sits below $\\mathrm{H}$ in the series, so it cannot displace hydrogen from dilute acid."⟩ },
    { q := ⟨"Vì sao vàng nguyên chất có thể gặp ở dạng tự do trong tự nhiên và không bị gỉ?",
            "Why can pure gold occur free in nature and never rust?"⟩,
      a := ⟨"Vì $\\mathrm{Au}$ đứng cuối dãy, rất khó phản ứng hóa học với oxi hay ẩm trong không khí. (Trang sức hợp kim vẫn có thể xỉn do các kim loại pha thêm.)",
            "Because $\\mathrm{Au}$ is last in the series and hardly reacts with air or moisture. (Jewellery alloys can still tarnish because of the other metals mixed in.)"⟩ }
  ]
  mnemonic := some Knowledge.Data.activityMnemonic
  scene := {
    alt := ⟨"Các kim loại xếp thành dãy từ mạnh đến yếu; một thanh kim loại nhúng vào dung dịch, có khí bay lên hoặc kim loại mới bám ra.",
           "Metals lined up from strong to weak; a metal strip in a solution either bubbles gas or sheds a new metal."⟩
    altLong := ⟨"Hàng quả cầu trên cùng là dãy hoạt động, từ trái sang phải giảm dần. Chọn một kim loại và một dung dịch. Nếu kim loại đứng trước, có bọt khí H₂ (với axit) hoặc kim loại mới bám lên thanh (với muối). Nếu đứng sau, không có gì xảy ra.",
               "The row of spheres on top is the series, weakening from left to right. Choose a metal and a solution. If the metal is higher, bubbles of H₂ appear (with acid) or a new metal coats the strip (with a salt). If it is lower, nothing happens."⟩
    caption := ⟨"Chọn thanh kim loại, dung dịch và kéo thanh thời gian. Phản ứng xảy ra hay không do vị trí trong dãy hoạt động quyết định; khi xảy ra, bạn sẽ thấy bọt khí $\\mathrm{H_2}$ thoát lên hoặc lớp kim loại mới bám trên thanh.",
               "Choose a metal strip, a solution and drag the time slider. Position in the reactivity series decides whether a reaction occurs; when it does, watch $\\mathrm{H_2}$ bubbles rise or a new metal coat the strip."⟩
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
