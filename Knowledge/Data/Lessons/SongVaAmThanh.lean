import Knowledge.Basic
namespace Knowledge.Data.SongVaAmThanh
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }
private def lyB (lop bai : Nat) : Source := { subject := .ly, lop, bai := some bai }

def facts : List Fact := [
  { id := "sa-song-co", concept := "song-co",
    statement := ⟨"Sóng cơ truyền năng lượng chứ không truyền vật chất: các phần tử môi trường chỉ dao động quanh vị trí cân bằng.", "A mechanical wave carries energy, not matter: the particles of the medium only oscillate about their equilibrium positions."⟩,
    sources := [lyB 12 7] },
  { id := "sa-cong-thuc", concept := "song-co",
    statement := ⟨"Tốc độ, tần số và bước sóng liên hệ bởi $v = \\lambda f$.", "Speed, frequency and wavelength are related by $v = \\lambda f$."⟩,
    sources := [lyB 12 7] },
  { id := "sa-v-khong-khi", concept := "am-thanh",
    statement := ⟨"Âm truyền trong không khí với tốc độ khoảng $340\\,\\mathrm{m/s}$.", "Sound travels in air at about $340\\,\\mathrm{m/s}$."⟩,
    quantity := some ⟨340, 0, "m/s"⟩, sources := [ly 7] },
  { id := "sa-v-nuoc", concept := "am-thanh",
    statement := ⟨"Âm truyền trong nước với tốc độ khoảng $1500\\,\\mathrm{m/s}$.", "Sound travels in water at about $1500\\,\\mathrm{m/s}$."⟩,
    quantity := some ⟨15, 2, "m/s"⟩, sources := [ly 7] },
  { id := "sa-v-thep", concept := "am-thanh",
    statement := ⟨"Âm truyền trong thép với tốc độ khoảng $6100\\,\\mathrm{m/s}$.", "Sound travels in steel at about $6100\\,\\mathrm{m/s}$."⟩,
    quantity := some ⟨61, 2, "m/s"⟩, sources := [ly 7] },
  { id := "sa-tan-so-nghe-min", concept := "am-thanh",
    statement := ⟨"Tai người nghe được âm có tần số từ khoảng $20\\,\\mathrm{Hz}$.", "The human ear hears sounds from about $20\\,\\mathrm{Hz}$ upward."⟩,
    quantity := some ⟨20, 0, "Hz"⟩, sources := [ly 7] },
  { id := "sa-tan-so-nghe-max", concept := "am-thanh",
    statement := ⟨"Tai người nghe được âm có tần số đến khoảng $20\\,000\\,\\mathrm{Hz}$; trên đó là siêu âm, dưới $20\\,\\mathrm{Hz}$ là hạ âm.", "The human ear hears up to about $20\\,000\\,\\mathrm{Hz}$; above that is ultrasound, below $20\\,\\mathrm{Hz}$ is infrasound."⟩,
    quantity := some ⟨2, 4, "Hz"⟩, sources := [ly 7] },
  { id := "sa-i0", concept := "am-thanh",
    statement := ⟨"Cường độ âm nhỏ nhất tai nghe được là $I_0 = 10^{-12}\\,\\mathrm{W/m^2}$; mức cường độ âm $L = 10\\log_{10}(I/I_0)$ tính bằng đê-xi-ben (dB).", "The quietest sound the ear can hear has intensity $I_0 = 10^{-12}\\,\\mathrm{W/m^2}$; the sound level $L = 10\\log_{10}(I/I_0)$ is measured in decibels (dB)."⟩,
    quantity := some ⟨1, -12, "W/m²"⟩, sources := [lyB 12 10] },
  { id := "sa-nguong-dau", concept := "am-thanh",
    statement := ⟨"Âm ở mức khoảng $130\\,\\mathrm{dB}$ gây đau tai.", "A sound at about $130\\,\\mathrm{dB}$ causes pain in the ear."⟩,
    quantity := some ⟨130, 0, "dB"⟩, sources := [lyB 12 11] },
  { id := "sa-cao-thap", concept := "am-thanh",
    statement := ⟨"Độ cao của âm do tần số quyết định, độ to do biên độ (mức cường độ) quyết định, âm sắc do dạng của sóng (các họa âm).", "Pitch is set by frequency, loudness by amplitude (sound level), and timbre by the shape of the wave (its overtones)."⟩,
    sources := [lyB 12 11] }
]

def lesson : Option Lesson := some {
  slug := "song-va-am-thanh"
  description := ⟨"Dùng v = λf để tính bước sóng âm, vì sao âm truyền nhanh nhất trong chất rắn và tần số, biên độ quyết định độ cao, độ to.", "Use v = λf to find a sound's wavelength, see why sound travels fastest in solids, and how frequency and amplitude set pitch and loudness."⟩
  lead := ⟨"Vì sao chớp đến trước rồi mới nghe tiếng sấm, còn giọng hát cao và giọng trầm lại khác nhau rõ rệt? Cả hai câu trả lời bắt đầu từ một công thức: $v = \\lambda f$.", "Why do you see the flash before hearing the thunder, and why do a high voice and a low voice sound so different? Both answers start from one formula: $v = \\lambda f$."⟩
  concepts := ["song-co", "am-thanh"]
  core := [
    ⟨"Sóng cơ là dao động lan truyền trong môi trường: nó mang năng lượng chứ không mang theo vật chất. Với mọi sóng, $v = \\lambda f$, trong đó $v$ là tốc độ, $\\lambda$ là bước sóng và $f$ là tần số.", "A mechanical wave is an oscillation that travels through a medium: it carries energy, not matter along with it. For every wave, $v = \\lambda f$, where $v$ is speed, $\\lambda$ wavelength and $f$ frequency."⟩,
    ⟨"Âm là sóng cơ nên cần môi trường, không truyền trong chân không. Âm truyền nhanh nhất trong chất rắn, rồi đến lỏng, rồi đến khí: khoảng $340$, $1500$ và $6100\\,\\mathrm{m/s}$ trong không khí, nước và thép.", "Sound is a mechanical wave, so it needs a medium and cannot travel through a vacuum. It moves fastest in solids, then liquids, then gases: about $340$, $1500$ and $6100\\,\\mathrm{m/s}$ in air, water and steel."⟩,
    ⟨"Tần số quyết định độ cao của âm, còn biên độ quyết định độ to; tai người nghe được từ khoảng $20\\,\\mathrm{Hz}$ đến $20\\,000\\,\\mathrm{Hz}$.", "Frequency sets pitch and amplitude sets loudness; the human ear hears from about $20\\,\\mathrm{Hz}$ to $20\\,000\\,\\mathrm{Hz}$."⟩,
    ⟨"Mức cường độ âm tính theo lôgarit: cứ tăng $10\\,\\mathrm{dB}$ là cường độ gấp $10$ lần; âm khoảng $130\\,\\mathrm{dB}$ đã gây đau tai.", "The sound level is logarithmic: each $+10\\,\\mathrm{dB}$ means ten times the intensity; a sound near $130\\,\\mathrm{dB}$ causes pain."⟩,
    ⟨"Các sóng chồng chất khi gặp nhau: trên dây đàn có sóng dừng với tần số $f_n = n f_1$, còn hai âm gần tần số tạo ra phách với tần số $|f_1 - f_2|$.", "Waves superpose when they meet: a vibrating string has standing waves at $f_n = n f_1$, and two close frequencies produce beats at $|f_1 - f_2|$."⟩]
  sections := [
    { heading := ⟨"Bước sóng: $\\lambda = v/f$", "Wavelength: $\\lambda = v/f$"⟩, paras := [
      ⟨"Sóng là dao động lan truyền, như sóng trên dây thừng hay con sóng trên mặt nước: mỗi phần tử môi trường chỉ dao động quanh vị trí cân bằng (sóng trên dây: lên xuống; sóng âm: tới lui dọc theo phương truyền) còn năng lượng đi xa. Với sóng hình sin trong môi trường đồng nhất có tốc độ $v$ không đổi, ta có công thức:",
       "A wave is a travelling disturbance, like a rope wave or a wave on water: each particle only oscillates about its resting place (up and down on a rope; back and forth along the direction of travel in sound) while the energy travels on. For a sine wave in a uniform medium with constant speed $v$:"⟩,
      ⟨"$\\lambda = \\dfrac{v}{f}$", "$\\lambda = \\dfrac{v}{f}$"⟩,
      ⟨"Trong đó $v$ là tốc độ truyền sóng ($\\mathrm{m/s}$), $f$ là tần số ($\\mathrm{Hz}$) và $\\lambda$ là bước sóng ($\\mathrm{m}$), tức khoảng cách giữa hai đỉnh liên tiếp. Ví dụ: âm có $f = 340\\,\\mathrm{Hz}$ trong không khí ($v = 340\\,\\mathrm{m/s}$) có $\\lambda = 340/340 = 1\\,\\mathrm{m}$.",
       "Here $v$ is the wave speed ($\\mathrm{m/s}$), $f$ the frequency ($\\mathrm{Hz}$) and $\\lambda$ the wavelength ($\\mathrm{m}$), the distance between successive crests. Example: a $340\\,\\mathrm{Hz}$ sound in air ($v = 340\\,\\mathrm{m/s}$) has $\\lambda = 340/340 = 1\\,\\mathrm{m}$."⟩] },
    { heading := ⟨"Âm thanh và tai người", "Sound and the human ear"⟩, paras := [
      ⟨"Âm là sóng cơ với tốc độ phụ thuộc vào môi trường. Tốc độ thường gặp:",
       "Sound is a mechanical wave whose speed depends on the medium. Typical speeds:"⟩],
      table := some {
        caption := ⟨"Tốc độ âm trong một số môi trường", "Speed of sound in some media"⟩,
        header := [⟨"Môi trường", "Environment"⟩, ⟨"Tốc độ (m/s)", "Speed (m/s)"⟩],
        rows := [
          [⟨"Không khí", "Air"⟩, ⟨"$340$", "$340$"⟩],
          [⟨"Nước", "Water"⟩, ⟨"$1500$", "$1500$"⟩],
          [⟨"Thép", "Steel"⟩, ⟨"$6100$", "$6100$"⟩]] }
    },
    { heading := ⟨"To, nhỏ và đê-xi-ben", "Loud, quiet and decibels"⟩, paras := [
      ⟨"Mức cường độ âm $L = 10\\log_{10}(I/I_0)$ với $I_0 = 10^{-12}\\,\\mathrm{W/m^2}$. Với $I = 100\\,I_0$ thì $L = 10\\log_{10}(100) = 20\\,\\mathrm{dB}$; với $I = 10^{13}\\,I_0$ (khoảng ngưỡng đau, $130\\,\\mathrm{dB}$) thì cường độ gấp $10^{13}$ lần ngưỡng nghe. Mô hình này giả định âm lan truyền đều, không tính hấp thụ của môi trường.",
       "The sound level is $L = 10\\log_{10}(I/I_0)$ with $I_0 = 10^{-12}\\,\\mathrm{W/m^2}$. For $I = 100\\,I_0$, $L = 10\\log_{10}(100) = 20\\,\\mathrm{dB}$; at $130\\,\\mathrm{dB}$ the intensity is $10^{13}$ times the hearing threshold. The model assumes the sound spreads evenly and ignores absorption by the medium."⟩,
      ⟨"Sóng âm mang [năng lượng](lesson:nang-luong) vào tai bạn, và mức cường độ cho biết lượng năng lượng đó mạnh đến đâu.",
       "Sound waves carry [energy](lesson:nang-luong) into your ear, and the sound level tells how strong that energy flow is."⟩] },
    { heading := ⟨"Sóng dừng và phách", "Standing waves and beats"⟩, paras := [
      ⟨"Trên dây đàn có hai đầu cố định nên sóng dừng chỉ tồn tại với các tần số $f_n = n f_1$: hai đầu là nút, và số nút bên trong bằng $n - 1$. Hai âm có tần số $440\\,\\mathrm{Hz}$ và $444\\,\\mathrm{Hz}$ chồng lên nhau tạo ra phách $|440 - 444| = 4$ lần mỗi giây.",
       "A string fixed at both ends supports standing waves only at $f_n = n f_1$, with nodes at both ends and $n - 1$ nodes in between. Two tones at $440\\,\\mathrm{Hz}$ and $444\\,\\mathrm{Hz}$ superpose to give $|440 - 444| = 4$ beats per second."⟩] } ]
  confusions := [
    ⟨"Âm không truyền trong chân không, còn ánh sáng thì có: vì vậy ta thấy chớp trước rồi mới nghe tiếng sấm.", "Sound cannot cross a vacuum, but light can; that is why you see the lightning flash before you hear the thunder."⟩,
    ⟨"Âm to không có nghĩa là tần số cao: độ to gắn với biên độ, còn độ cao gắn với tần số.", "A loud sound is not a high-pitched one: loudness goes with amplitude, pitch with frequency."⟩,
    ⟨"Tăng $10\\,\\mathrm{dB}$ nghĩa là cường độ gấp $10$ lần. Cảm giác to gấp đôi chỉ là gần đúng, không phải định nghĩa.", "A $+10\\,\\mathrm{dB}$ step means ten times the intensity. Feeling that a sound is twice as loud is only an approximation, not the definition."⟩]
  selfCheck := [
    { q := ⟨"Sét đánh cách bạn $1\\,\\mathrm{km}$ thì bao lâu sau bạn nghe thấy tiếng sấm? Lấy $v = 340\\,\\mathrm{m/s}$ và coi ánh chớp đến gần như ngay lập tức.", "Lightning strikes $1\\,\\mathrm{km}$ away. How long until you hear the thunder? Take $v = 340\\,\\mathrm{m/s}$ and treat the flash as instant."⟩,
      a := ⟨"Thời gian là $t = s/v = 1000/340 \\approx 2.9\\,\\mathrm{s}$, khoảng $3\\,\\mathrm{s}$.", "The time is $t = s/v = 1000/340 \\approx 2.9\\,\\mathrm{s}$, about $3\\,\\mathrm{s}$."⟩ },
    { q := ⟨"Sóng âm $1000\\,\\mathrm{Hz}$ trong nước có bước sóng bao nhiêu?", "What is the wavelength of a $1000\\,\\mathrm{Hz}$ sound wave in water?"⟩,
      a := ⟨"$\\lambda = v/f = 1500/1000 = 1.5\\,\\mathrm{m}$.", "$\\lambda = v/f = 1500/1000 = 1.5\\,\\mathrm{m}$."⟩ },
    { q := ⟨"Cường độ âm tăng $100$ lần thì mức cường độ tăng bao nhiêu đê-xi-ben?", "By how many decibels does the sound level rise when the intensity increases $100$ times?"⟩,
      a := ⟨"$\\Delta L = 10\\log_{10}(100) = 20\\,\\mathrm{dB}$.", "$\\Delta L = 10\\log_{10}(100) = 20\\,\\mathrm{dB}$."⟩ }]
  scene := {
    alt := ⟨"Hàng hạt không khí dồn và giãn: kéo tần số để thấy bước sóng thay đổi.", "Rows of air particles bunching and spreading: drag the frequency to see the wavelength change."⟩
    altLong := ⟨"Hàng hạt không khí dồn lại rồi giãn ra dọc phương truyền; đồ thị bước sóng λ theo tần số f trong không khí, có điểm đánh dấu tại 340 Hz.", "A row of air particles bunches up and spreads along the direction of travel; a graph of wavelength λ against frequency f in air marks the point at 340 Hz."⟩
    caption := ⟨"Kéo tần số $f$ từ $50$ đến $1000\\,\\mathrm{Hz}$ để thấy bước sóng $\\lambda = 340/f$ trong không khí; tại $f = 340\\,\\mathrm{Hz}$ thì $\\lambda = 1\\,\\mathrm{m}$. Khoảng cách giữa hai chỗ dồn là một bước sóng; khung hình dài $5\\,\\mathrm{m}$ và hình vẽ đứng yên tại một thời điểm. Tốc độ $340\\,\\mathrm{m/s}$ là giá trị gần đúng trong không khí.", "Drag the frequency $f$ from $50$ to $1000\\,\\mathrm{Hz}$ to see the wavelength $\\lambda = 340/f$ in air; at $f = 340\\,\\mathrm{Hz}$, $\\lambda = 1\\,\\mathrm{m}$. The gap between two bunches is one wavelength; the frame is $5\\,\\mathrm{m}$ long and the picture is a snapshot. The $340\\,\\mathrm{m/s}$ speed is an approximate value for air."⟩
    labels := [⟨"first", ⟨"f (Hz)", "f (Hz)"⟩⟩, ⟨"result", ⟨"λ (m)", "λ (m)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.SongVaAmThanh
