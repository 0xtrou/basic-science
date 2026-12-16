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
  description := ⟨"Điện hóa và phương trình Nernst. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Electrochemistry and the Nernst equation. Examine the model, its assumptions and its limits."⟩
  lead := ⟨"Điện hóa và phương trình Nernst. Phân tích mô hình, giả thiết và giới hạn áp dụng.", "Electrochemistry and the Nernst equation. Examine the model, its assumptions and its limits."⟩
  concepts := ["day-hoat-dong"]
  core := [
    ⟨"Kết hợp ΔG=ΔG°+RT ln Q với ΔG=−nFE cho E=E°−RT ln Q/(nF). Q là thương số phản ứng theo hoạt độ.", "Combining ΔG=ΔG°+RT ln Q with ΔG=−nFE gives E=E°−RT ln Q/(nF). Q is the reaction quotient in activities."⟩,
    ⟨"Ở 298 K, với n=2 và Q=100, hiệu chỉnh là −0,0592 V vì log₁₀100=2.", "At 298 K with n=2 and Q=100 the correction is −0.0592 V because log₁₀100=2."⟩,
    ⟨"Không. ΔG âm cho biết chiều thuận lợi về nhiệt động, còn tốc độ phụ thuộc hàng rào hoạt hóa.", "No. Negative ΔG indicates thermodynamic favorability. Rate depends on activation barriers."⟩]
  sections := [{ heading := ⟨"Phân tích định lượng", "Quantitative analysis"⟩, paras := [⟨"Ở 298 K với n = 2 và Q = 100, E lệch bao nhiêu so với E°?", "At 298 K with n = 2 and Q = 100, how far is E from E°?"⟩, ⟨"E − E° ≈ −(0.05916 V/2) log₁₀(100) = −0.05916 V", "E − E° ≈ −(0.05916 V/2) log₁₀(100) = −0.05916 V"⟩] }]
  confusions := [⟨"Không. ΔG âm cho biết chiều thuận lợi về nhiệt động, còn tốc độ phụ thuộc hàng rào hoạt hóa.", "No. Negative ΔG indicates thermodynamic favorability. Rate depends on activation barriers."⟩]
  selfCheck := [
    { q := ⟨"E dương có đảm bảo phản ứng nhanh không?", "Does positive E guarantee a fast reaction?"⟩, a := ⟨"Không. ΔG âm cho biết chiều thuận lợi về nhiệt động, còn tốc độ phụ thuộc hàng rào hoạt hóa.", "No. Negative ΔG indicates thermodynamic favorability. Rate depends on activation barriers."⟩ },
    { q := ⟨"Ở 298 K với n = 2 và Q = 100, E lệch bao nhiêu so với E°?", "At 298 K with n = 2 and Q = 100, how far is E from E°?"⟩, a := ⟨"E − E° ≈ −(0.05916 V/2) log₁₀(100) = −0.05916 V", "E − E° ≈ −(0.05916 V/2) log₁₀(100) = −0.05916 V"⟩ }]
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
