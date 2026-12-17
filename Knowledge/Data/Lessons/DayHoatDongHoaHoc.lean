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
  lead := ⟨"Tại cân bằng, suy ra hằng số cân bằng từ thế chuẩn.", "At equilibrium derive the equilibrium constant from standard cell potential."⟩
  concepts := ["day-hoat-dong"]
  core := [
    ⟨"Liên hệ biến thiên năng lượng tự do Gibbs với công điện thuận nghịch. Thương số phản ứng được lập từ hoạt độ không thứ nguyên theo đúng chiều phản ứng.", "Relate the Gibbs energy change to reversible electrical work. Construct the dimensionless activity quotient for the reaction as written."⟩,
    ⟨"$\\Delta_rG=\\Delta_rG^\\circ+RT\\ln Q=-nFE$", "$\\Delta_rG=\\Delta_rG^\\circ+RT\\ln Q=-nFE$"⟩,
    ⟨"$E=E^\\circ-\\frac{RT}{nF}\\ln Q$", "$E=E^\\circ-\\frac{RT}{nF}\\ln Q$"⟩]
  sections := [
    { heading := ⟨"Bối cảnh", "Context"⟩, paras := [⟨"**Kiến thức cần có** · Phản ứng oxi hóa khử và năng lượng Gibbs", "**Prerequisites** · Redox reactions and Gibbs energy"⟩, ⟨"Điện áp cân bằng dự báo chiều thuận lợi nhưng không cho biết tốc độ trao đổi electron.", "Equilibrium voltage predicts favorable direction while electron transfer rates require kinetics."⟩] },
    { heading := ⟨"Diễn giải mô hình", "Interpreting the model"⟩, paras := [
      ⟨"$F$ là hằng số Faraday. $n$ là số electron trao đổi theo phương trình.", "$F$ denotes Faraday constant. $n$ denotes electrons transferred per reaction as written."⟩,
      ⟨"$\\ln Q=(\\ln10)\\log_{10}Q$", "$\\ln Q=(\\ln10)\\log_{10}Q$"⟩,
      ⟨"Số electron trao đổi phải ứng với phương trình đã cân bằng. Suất điện động dương biểu thị thuận lợi nhiệt động theo chiều đã chọn. Hàng rào hoạt hóa vẫn có thể làm phản ứng chậm.", "Electron count must match the balanced equation. Positive cell potential indicates thermodynamic favorability as written. Activation barriers may still make the reaction slow."⟩] },
    { heading := ⟨"Ví dụ tính toán", "Worked example"⟩, paras := [
      ⟨"$T=298\\,\\mathrm K,\\ n=2,\\ Q=100$", "$T=298\\,\\mathrm K,\\ n=2,\\ Q=100$"⟩,
      ⟨"$E-E^\\circ=-\\frac{RT}{2F}\\ln100\\approx-0.0591\\,\\mathrm V$", "$E-E^\\circ=-\\frac{RT}{2F}\\ln100\\approx-0.0591\\,\\mathrm V$"⟩] },
    { heading := ⟨"Ứng dụng thực tế", "Practical application"⟩, paras := [⟨"Pin điều khiển từ xa có thể cho điện áp khác nhau khi mới mua và sau nhiều tháng. Thành phần hóa học thay đổi làm đổi thế cân bằng. Khi bấm nút, điện trở trong còn làm điện áp giảm thêm.", "A remote battery can show a different voltage after months of use as reaction composition changes. Pressing a button draws current and internal resistance causes an additional voltage drop."⟩] },
    { heading := ⟨"Nghiên cứu liên quan", "Related research"⟩, paras := [⟨"Marcus xây dựng lý thuyết chuyển electron có xét tái tổ chức môi trường.", "Marcus models electron transfer with environmental reorganization."⟩] }]
  confusions := [⟨"Dãy hoạt động chỉ là quy tắc định tính. Hoạt độ có thể thay đổi chiều tự diễn biến.", "The activity series is qualitative. Activities can reverse the spontaneous direction."⟩]
  selfCheck := [
    { q := ⟨"Tại cân bằng, suy ra hằng số cân bằng từ thế chuẩn.", "At equilibrium derive the equilibrium constant from standard cell potential."⟩, a := ⟨"$E=0,\\ Q=K\\Rightarrow K=\\exp\\left(\\frac{nFE^\\circ}{RT}\\right)$", "$E=0,\\ Q=K\\Rightarrow K=\\exp\\left(\\frac{nFE^\\circ}{RT}\\right)$"⟩ },
    { q := ⟨"Dùng công thức nào để kiểm tra nhận định đúng hoặc sai ở trên?", "Which calculation tests the true-or-false statement above?"⟩, a := ⟨"$\\ln1=0$", "$\\ln1=0$"⟩ }]
  scene := {
    alt := ⟨"Các kim loại xếp thành dãy từ mạnh đến yếu; một thanh kim loại nhúng vào dung dịch, có khí bay lên hoặc kim loại mới bám ra.",
           "Metals lined up from strong to weak; a metal strip in a solution either bubbles gas or sheds a new metal."⟩
    altLong := ⟨"Hàng quả cầu trên cùng là dãy hoạt động, từ trái sang phải giảm dần. Chọn một kim loại và một dung dịch. Nếu kim loại đứng trước, có bọt khí H₂ (với axit) hoặc kim loại mới bám lên thanh (với muối). Nếu đứng sau, không có gì xảy ra.",
               "The row of spheres on top is the series, weakening from left to right. Choose a metal and a solution. If the metal is higher, bubbles of H₂ appear (with acid) or a new metal coats the strip (with a salt). If it is lower, nothing happens."⟩
    caption := ⟨"Thử dự đoán phản ứng thế bằng dãy hoạt động rồi xem xét ảnh hưởng của hoạt độ.", "Predict displacement using the activity series, then consider how activities affect the prediction."⟩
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
