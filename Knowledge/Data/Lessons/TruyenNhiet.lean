import Knowledge.Basic
namespace Knowledge.Data.TruyenNhiet
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }
private def ext (s : String) : Source := { subject := .ly, lop := 0, ext := some s }

def facts : List Fact := [
  { id := "tn-ba-cach", concept := "truyen-nhiet",
    statement := ⟨"Nhiệt truyền bằng dẫn nhiệt, đối lưu và bức xạ nhiệt.", "Heat travels by conduction, convection and thermal radiation."⟩,
    sources := [ly 8] },
  { id := "tn-dan-nhiet", concept := "truyen-nhiet",
    statement := ⟨"Chất khí thường dẫn nhiệt kém, chất rắn thường tốt hơn, và kim loại dẫn nhiệt rất tốt.", "Gases usually conduct heat poorly, solids usually better, and metals very well."⟩,
    sources := [ly 8] },
  { id := "tn-xop", concept := "truyen-nhiet",
    statement := ⟨"Hệ số dẫn nhiệt của xốp cách nhiệt thông dụng khoảng $0.04\\,\\mathrm{W/(m\\,K)}$.", "The thermal conductivity of common insulating foam is about $0.04\\,\\mathrm{W/(m\\,K)}$."⟩,
    quantity := some ⟨4, -2, "W/(m·K)"⟩,
    sources := [ext "Jelle, B. P. (2011). Traditional, state-of-the-art and future thermal building insulation materials and solutions. Energy and Buildings 43, 2549-2563."] },
  { id := "tn-vi-du", concept := "truyen-nhiet",
    statement := ⟨"Tấm xốp $1\\,\\mathrm{m^2}$ dày $5\\,\\mathrm{cm}$, hai mặt chênh $20\\,^\\circ\\mathrm{C}$, để lọt $16\\,\\mathrm{W}$.", "A foam sheet of $1\\,\\mathrm{m^2}$ and $5\\,\\mathrm{cm}$ thick, with faces $20\\,^\\circ\\mathrm{C}$ apart, lets through $16\\,\\mathrm{W}$."⟩,
    quantity := some ⟨16, 0, "W"⟩,
    sources := [ext "Ling, S. J., Sanny, J. and Moebs, W. (2016). University Physics Volume 2, section 1.6. OpenStax."] },
  { id := "tn-chan-khong", concept := "truyen-nhiet",
    statement := ⟨"Bức xạ nhiệt truyền được qua chân không.", "Thermal radiation can travel through a vacuum."⟩,
    sources := [ly 8] }
]

def lesson : Option Lesson := some {
  slug := "truyen-nhiet"
  description := ⟨"Giải thích ba cách truyền nhiệt, công thức P = λSΔt/d của tấm cách nhiệt và vì sao sàn gạch cảm thấy lạnh hơn thảm ở cùng nhiệt độ.", "Explain the three ways heat travels, the insulation formula P = λSΔt/d and why a tile floor feels colder than a mat at the same temperature."⟩
  lead := ⟨"Vì sao áo len giữ ấm cho bạn dù bản thân sợi len không tự sinh nhiệt, còn phích nước có thể giữ nước nóng nhiều giờ? Nhiệt luôn đi từ nơi nóng sang nơi lạnh, và vật liệu ngăn giữa hai bên quyết định nhiệt đi nhanh hay chậm.", "Why does a wool sweater keep you warm when its fibres make no heat, and why can a vacuum flask keep water hot for hours? Heat always flows from hot to cold, and the material between the two sides sets how fast it goes."⟩
  concepts := ["truyen-nhiet"]
  core := [
    ⟨"Nhiệt truyền theo ba cách: dẫn nhiệt từ phần này sang phần kia của vật hoặc giữa các vật chạm nhau, đối lưu theo dòng chất lỏng hoặc chất khí chuyển động, và bức xạ nhiệt bằng sóng điện từ, đi được cả qua chân không.", "Heat travels in three ways: conduction within a material or between touching objects, convection carried by moving fluid, and radiation by electromagnetic waves, which also cross a vacuum."⟩,
    ⟨"Chất khí thường dẫn nhiệt kém, chất rắn thường tốt hơn, và kim loại dẫn nhiệt rất tốt. Vì vậy không khí bị nhốt trong sợi len hay bọt xốp là lớp cách nhiệt tốt.", "Gases usually conduct heat poorly, solids usually better, and metals very well. So air trapped in wool fibres or foam makes a good insulator."⟩,
    ⟨"Hệ số dẫn nhiệt $\\lambda$ của xốp cách nhiệt thông dụng khoảng $0.04\\,\\mathrm{W/(m\\,K)}$, nên một tấm xốp dày làm chậm dòng nhiệt rất nhiều.", "The thermal conductivity $\\lambda$ of common insulating foam is about $0.04\\,\\mathrm{W/(m\\,K)}$, so a thick foam sheet slows the heat flow a great deal."⟩,
    ⟨"Phích nước làm chậm cả ba đường: chân không ngăn dẫn nhiệt và đối lưu, còn thành bạc phản xạ lại phần bức xạ. Không có cách nào chặn hoàn toàn, nên nước vẫn nguội dần.", "A vacuum flask slows all three routes: the vacuum stops conduction and convection, and the silvered walls reflect radiation back. Nothing blocks heat completely, so the water still cools slowly."⟩]
  sections := [
    { heading := ⟨"Ba đường đi của nhiệt", "Three routes of heat"⟩, paras := [
      ⟨"Đưa tay gần bếp đang nóng, bạn vẫn thấy ấm dù không chạm vào: đó là bức xạ. Đun một nồi nước, nước ở đáy nóng lên, nhẹ đi và nổi lên trên, còn nước lạnh chìm xuống: đó là đối lưu. Cắm đầu một chiếc thìa kim loại vào nồi nước sôi, đầu cầm cũng nóng dần: đó là dẫn nhiệt. Cả ba đều là đường đi của nhiệt từ nơi nóng sang nơi lạnh.",
       "Hold a hand near a hot stove and you feel warmth without touching it: that is radiation. Water in a pan on a burner heats at the bottom, rises as it becomes lighter, and cooler water sinks: that is convection. Put one end of a metal spoon into boiling water and the handle warms up: that is conduction. All three carry heat from hot to cold."⟩] },
    { heading := ⟨"Dẫn nhiệt qua tấm xốp", "Conduction through foam"⟩, paras := [
      ⟨"Khi hai mặt của một tấm vật liệu có nhiệt độ khác nhau, nhiệt đi qua tấm theo một dòng ổn định, với công suất:",
       "When the two faces of a slab are at different temperatures, heat flows through it at a steady rate, with power:"⟩,
      ⟨"$P = \\dfrac{\\lambda\\,S\\,\\Delta t}{d}$", "$P = \\dfrac{\\lambda\\,S\\,\\Delta t}{d}$"⟩,
      ⟨"Trong đó $P$ là công suất nhiệt truyền qua ($\\mathrm{W}$), $\\lambda$ là hệ số dẫn nhiệt ($\\mathrm{W/(m\\,K)}$), $S$ là diện tích mặt ($\\mathrm{m^2}$), $\\Delta t$ là chênh lệch nhiệt độ hai mặt và $d$ là chiều dày tính bằng mét. Mô hình giả định dòng nhiệt ổn định, vật liệu đồng nhất và không có đối lưu hay bức xạ đáng kể trong lớp xốp.",
       "Here $P$ is the heat power passing through ($\\mathrm{W}$), $\\lambda$ is the thermal conductivity ($\\mathrm{W/(m\\,K)}$), $S$ is the face area ($\\mathrm{m^2}$), $\\Delta t$ is the temperature difference between the two faces, and $d$ is the thickness in metres. The model assumes steady flow, uniform material and no significant convection or radiation inside the foam."⟩,
      ⟨"Ví dụ: tấm xốp $1\\,\\mathrm{m^2}$ dày $5\\,\\mathrm{cm}$ ($d = 0.05\\,\\mathrm{m}$), hai mặt chênh $20\\,^\\circ\\mathrm{C}$: $P = 0.04 \\times 1 \\times 20 / 0.05 = 16\\,\\mathrm{W}$.",
       "Example: a foam sheet of $1\\,\\mathrm{m^2}$ and $5\\,\\mathrm{cm}$ thick ($d = 0.05\\,\\mathrm{m}$), with faces $20\\,^\\circ\\mathrm{C}$ apart: $P = 0.04 \\times 1 \\times 20 / 0.05 = 16\\,\\mathrm{W}$."⟩],
      table := some {
        caption := ⟨"Công suất truyền qua tấm xốp $1\\,\\mathrm{m^2}$ khi $\\Delta t = 20\\,^\\circ\\mathrm{C}$", "Power through $1\\,\\mathrm{m^2}$ of foam when $\\Delta t = 20\\,^\\circ\\mathrm{C}$"⟩,
        header := [⟨"Chiều dày d (cm)", "Thickness d (cm)"⟩, ⟨"Công suất P (W)", "Power P (W)"⟩],
        rows := [
          [⟨"$2$", "$2$"⟩, ⟨"$40$", "$40$"⟩],
          [⟨"$5$", "$5$"⟩, ⟨"$16$", "$16$"⟩],
          [⟨"$10$", "$10$"⟩, ⟨"$8$", "$8$"⟩],
          [⟨"$20$", "$20$"⟩, ⟨"$4$", "$4$"⟩]] } },
    { heading := ⟨"Vì sao sàn gạch lạnh hơn thảm?", "Why a tile floor feels colder than a mat"⟩, paras := [
      ⟨"Trong cùng một phòng, gạch và thảm có cùng nhiệt độ. Khi bạn đặt chân lên gạch, gạch dẫn nhiệt từ chân đi rất nhanh, nên da mất nhiệt nhanh và bạn cảm thấy lạnh. Thảm có sợi chứa nhiều không khí, dẫn nhiệt kém, nên chân giữ ấm hơn. Cảm giác lạnh phụ thuộc vào tốc độ da mất nhiệt, không chỉ vào nhiệt độ của vật.",
       "In the same room, the tiles and the mat are at the same temperature. When you step on the tiles, they carry heat away from your foot quickly, so the skin loses heat fast and feels cold. The mat's fibres trap a lot of air, which conducts poorly, so your foot stays warmer. The feeling of cold depends on how fast the skin loses heat, not only on the object's temperature."⟩] }
  ]
  confusions := [
    ⟨"Áo len không tự sinh nhiệt. Len giữ lớp không khí dẫn nhiệt kém bên cạnh cơ thể, nên nhiệt đi ra chậm hơn.", "A wool sweater does not make heat. The wool holds a layer of poorly conducting air next to the body, so heat leaves more slowly."⟩,
    ⟨"Cái lạnh không 'chảy' vào nhà từ ngoài trời. Thật ra nhiệt đi ra ngoài qua tường và mái, và lớp cách nhiệt làm chậm việc đó.", "Cold does not 'flow' into a house from outside. In fact heat leaves through walls and roof, and insulation slows that loss."⟩,
    ⟨"Sàn gạch không thật sự lạnh hơn thảm trong cùng một phòng. Khác biệt nằm ở tốc độ gạch lấy nhiệt từ bàn chân.", "A tile floor is not really colder than a mat in the same room. The difference lies in how fast the tiles take heat from your feet."⟩]
  selfCheck := [
    { q := ⟨"Nếu tấm xốp dày gấp đôi, tức $10\\,\\mathrm{cm}$, và các điều kiện khác giữ nguyên, công suất truyền qua là bao nhiêu?", "If the foam sheet is twice as thick, $10\\,\\mathrm{cm}$, with everything else unchanged, what is the power passing through?"⟩,
      a := ⟨"$P = 0.04 \\times 1 \\times 20 / 0.10 = 8\\,\\mathrm{W}$. Dày gấp đôi thì công suất giảm còn một nửa.", "$P = 0.04 \\times 1 \\times 20 / 0.10 = 8\\,\\mathrm{W}$. Twice as thick means half the power."⟩ },
    { q := ⟨"Vì sao bức xạ nhiệt từ Mặt Trời tới được Trái Đất dù giữa hai bên là chân không?", "Why does thermal radiation from the Sun reach the Earth although there is a vacuum between them?"⟩,
      a := ⟨"Bức xạ nhiệt là sóng điện từ, truyền được qua chân không mà không cần vật chất làm môi trường. Dẫn nhiệt và đối lưu thì cần vật chất.", "Thermal radiation is an electromagnetic wave, which can cross a vacuum without any material medium. Conduction and convection do need matter."⟩ },
    { q := ⟨"Vì sao lá nhôm bề mặt sáng được dùng để chắn nhiệt bức xạ?", "Why is bright aluminium foil used to block radiant heat?"⟩,
      a := ⟨"Bề mặt sáng phản xạ tốt bức xạ nhiệt, nên phần lớn năng lượng bức xạ bị hắt đi thay vì được hấp thụ.", "A bright surface reflects radiant heat well, so most of the radiant energy is bounced away instead of being absorbed."⟩ }]
  scene := {
    alt := ⟨"Phần 3D: tấm xốp trắng kẹp giữa bên hồng ấm và bên xanh lạnh, các hạt cam là nhiệt đi qua; kèm đồ thị công suất theo chiều dày.", "3D view: a white foam slab between a warm pink face and a cool blue face, amber beads for heat flow; a power graph beside it."⟩
    altLong := ⟨"Tấm xốp trắng ở giữa, bên trái hồng ấm, bên phải xanh lạnh. Số hạt cam đi qua tấm tỉ lệ với công suất nhiệt, và khi tấm dày lên thì ít hạt đi qua hơn. Đồ thị P theo d giảm dần.", "A white foam slab sits in the middle, pink and warm on the left, blue and cool on the right. The number of amber beads crossing matches the heat power, and fewer cross as the slab thickens. A graph of P against d falls."⟩
    caption := ⟨"Kéo chiều dày $d$ từ $1$ đến $20\\,\\mathrm{cm}$ để thấy công suất giảm theo $P = \\lambda S\\,\\Delta t/d$. Với $d = 5\\,\\mathrm{cm}$, $P = 16\\,\\mathrm{W}$. Coi $\\lambda = 0.04\\,\\mathrm{W/(m\\,K)}$, $S = 1\\,\\mathrm{m^2}$, $\\Delta t = 20\\,^\\circ\\mathrm{C}$ và dòng nhiệt ổn định. Tấm, hạt và màu là minh họa.", "Drag the thickness $d$ from $1$ to $20\\,\\mathrm{cm}$ to see the power fall as $P = \\lambda S\\,\\Delta t/d$. At $d = 5\\,\\mathrm{cm}$, $P = 16\\,\\mathrm{W}$. It assumes $\\lambda = 0.04\\,\\mathrm{W/(m\\,K)}$, $S = 1\\,\\mathrm{m^2}$, $\\Delta t = 20\\,^\\circ\\mathrm{C}$ and steady flow. The slab, beads and colours are illustrations."⟩
    labels := [⟨"first", ⟨"d (cm)", "d (cm)"⟩⟩, ⟨"result", ⟨"P (W)", "P (W)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.TruyenNhiet
