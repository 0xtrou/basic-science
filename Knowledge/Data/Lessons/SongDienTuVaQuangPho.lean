import Knowledge.Basic
namespace Knowledge.Data.SongDienTuVaQuangPho
open Knowledge

private def dia (lop : Nat) : Source := { subject := .dia, lop }
private def lyB (lop bai : Nat) : Source := { subject := .ly, lop, bai := some bai }
private def ext (subject : Subject) (cite : String) : Source := { subject, lop := 0, ext := some cite }

def facts : List Fact := [
  { id := "sd-song-dien-tu", concept := "song-dien-tu",
    statement := ⟨"Sóng điện từ là điện trường và từ trường biến thiên lan truyền trong không gian, kể cả chân không, với tốc độ ánh sáng.", "An electromagnetic wave is a changing electric and magnetic field travelling through space, including a vacuum, at the speed of light."⟩,
    sources := [lyB 12 22] },
  { id := "sd-nhin-thay-min", concept := "quang-pho",
    statement := ⟨"Ánh sáng nhìn thấy có bước sóng từ khoảng $380\\,\\mathrm{nm}$ (tím).", "Visible light has wavelengths from about $380\\,\\mathrm{nm}$ (violet)."⟩,
    quantity := some ⟨380, -9, "m"⟩, sources := [lyB 12 24] },
  { id := "sd-nhin-thay-max", concept := "quang-pho",
    statement := ⟨"Ánh sáng nhìn thấy có bước sóng đến khoảng $760\\,\\mathrm{nm}$ (đỏ).", "Visible light has wavelengths up to about $760\\,\\mathrm{nm}$ (red)."⟩,
    quantity := some ⟨760, -9, "m"⟩, sources := [lyB 12 24] },
  { id := "sd-tia-x-min", concept := "quang-pho",
    statement := ⟨"Tia X có bước sóng cỡ từ $10^{-11}\\,\\mathrm{m}$.", "X-rays have wavelengths from about $10^{-11}\\,\\mathrm{m}$."⟩,
    quantity := some ⟨1, -11, "m"⟩, sources := [lyB 12 26] },
  { id := "sd-tia-x-max", concept := "quang-pho",
    statement := ⟨"Tia X có bước sóng đến cỡ $10^{-8}\\,\\mathrm{m}$.", "X-rays have wavelengths up to about $10^{-8}\\,\\mathrm{m}$."⟩,
    quantity := some ⟨1, -8, "m"⟩, sources := [lyB 12 26] },
  { id := "sd-wifi", concept := "quang-pho",
    statement := ⟨"Wi-Fi thông dụng dùng sóng vô tuyến tần số $2.4\\,\\mathrm{GHz}$, bước sóng khoảng $12.5\\,\\mathrm{cm}$.", "Common Wi-Fi uses radio waves at $2.4\\,\\mathrm{GHz}$, with a wavelength of about $12.5\\,\\mathrm{cm}$."⟩,
    quantity := some ⟨24, 8, "Hz"⟩, sources := [ext .ly "IEEE Std 802.11, Wireless LAN Medium Access Control and Physical Layer specifications."] },
  { id := "sd-mat-trang", concept := "song-dien-tu",
    statement := ⟨"Mặt Trăng cách Trái Đất khoảng $3.84 \\times 10^8\\,\\mathrm{m}$, ánh sáng mất chừng $1.3\\,\\mathrm{s}$ để đi quãng đường này.", "The Moon is about $3.84 \\times 10^8\\,\\mathrm{m}$ from Earth, and light takes roughly $1.3\\,\\mathrm{s}$ to cover that distance."⟩,
    quantity := some ⟨384, 6, "m"⟩, sources := [dia 6] },
  { id := "sd-n-do", concept := "quang-pho",
    statement := ⟨"Thủy tinh crao N-BK7 có chiết suất $1.5143$ với ánh sáng đỏ (bước sóng $656.3\\,\\mathrm{nm}$).", "Crown glass N-BK7 has refractive index $1.5143$ for red light (wavelength $656.3\\,\\mathrm{nm}$)."⟩,
    quantity := some ⟨15143, -4, ""⟩, sources := [ext .ly "SCHOTT AG, N-BK7 optical glass datasheet."] },
  { id := "sd-n-lam", concept := "quang-pho",
    statement := ⟨"Thủy tinh N-BK7 có chiết suất $1.5224$ với ánh sáng lam (bước sóng $486.1\\,\\mathrm{nm}$).", "N-BK7 glass has refractive index $1.5224$ for blue light (wavelength $486.1\\,\\mathrm{nm}$)."⟩,
    quantity := some ⟨15224, -4, ""⟩, sources := [ext .ly "SCHOTT AG, N-BK7 optical glass datasheet."] },
  { id := "sd-bs-do", concept := "quang-pho",
    statement := ⟨"Bước sóng ánh sáng đỏ dùng để tính chiết suất ở trên: $656.3\\,\\mathrm{nm}$.", "The wavelength of the red light used for the index above: $656.3\\,\\mathrm{nm}$."⟩,
    quantity := some ⟨6563, -10, "m"⟩, sources := [ext .ly "SCHOTT AG, N-BK7 optical glass datasheet."] },
  { id := "sd-bs-lam", concept := "quang-pho",
    statement := ⟨"Bước sóng ánh sáng lam dùng để tính chiết suất ở trên: $486.1\\,\\mathrm{nm}$.", "The wavelength of the blue light used for the index above: $486.1\\,\\mathrm{nm}$."⟩,
    quantity := some ⟨4861, -10, "m"⟩, sources := [ext .ly "SCHOTT AG, N-BK7 optical glass datasheet."] },
  { id := "sd-quang-pho", concept := "quang-pho",
    statement := ⟨"Có ba loại quang phổ: liên tục (vật rắn nóng sáng), vạch phát xạ (khí loãng nóng sáng), vạch hấp thụ (ánh sáng trắng đi qua khí lạnh).", "There are three kinds of spectra: continuous (a hot solid glowing), emission lines (a hot thin gas glowing) and absorption lines (white light passing through a cool gas)."⟩,
    sources := [lyB 12 26] }
]

def lesson : Option Lesson := some {
  slug := "song-dien-tu-va-quang-pho"
  description := ⟨"Sóng điện từ có c = λf: phổ từ sóng vô tuyến đến tia X, ánh sáng nhìn thấy, lăng kính tán sắc và ba loại quang phổ.", "Electromagnetic waves obey c = λf: the spectrum from radio to X-rays, visible light, prism dispersion and the three kinds of spectra."⟩
  lead := ⟨"Đài FM, lò vi sóng, ánh nắng và tia X đều là sóng điện từ. Vì sao chúng khác nhau rõ rệt về công dụng và mức nguy hiểm, và điều gì thật sự làm chúng khác nhau?", "FM radio, a microwave oven, sunlight and X-rays are all electromagnetic waves. Why do they differ so much in use and danger, and what really sets them apart?"⟩
  concepts := ["song-dien-tu", "quang-pho"]
  core := [
    ⟨"Sóng điện từ là điện trường và từ trường biến thiên, tự lan truyền trong không gian kể cả chân không, với tốc độ ánh sáng $c$. Không cần môi trường như âm thanh.", "An electromagnetic wave is a changing electric and magnetic field that propagates through space, including a vacuum, at the speed of light $c$. Unlike sound, it needs no medium."⟩,
    ⟨"Với mọi sóng điện từ, $c = \\lambda f$: tần số càng cao thì bước sóng càng ngắn.", "For every electromagnetic wave, $c = \\lambda f$: the higher the frequency, the shorter the wavelength."⟩,
    ⟨"Từ sóng vô tuyến đến tia gamma chỉ khác nhau ở bước sóng và cách chúng tương tác với vật chất; ánh sáng nhìn thấy chỉ là một dải hẹp từ khoảng $380$ đến $760\\,\\mathrm{nm}$.", "From radio waves to gamma rays, the only differences are wavelength and how they interact with matter; visible light is a narrow band from about $380$ to $760\\,\\mathrm{nm}$."⟩,
    ⟨"Chiết suất thủy tinh phụ thuộc bước sóng, nên lăng kính tán sắc ánh sáng trắng: tím lệch nhiều nhất, đỏ lệch ít nhất.", "Glass has a refractive index that depends on wavelength, so a prism spreads white light into colours: violet bends the most and red the least."⟩,
    ⟨"Quang phổ liên tục, vạch phát xạ và vạch hấp thụ cho biết thành phần của nguồn sáng, kể cả nguồn ở xa như các ngôi sao.", "Continuous, emission and absorption spectra reveal what a light source is made of, including distant sources such as stars."⟩]
  sections := [
    { heading := ⟨"Điện và từ cùng nhảy múa: $c = \\lambda f$", "Electric and magnetic fields in step: $c = \\lambda f$"⟩, paras := [
      ⟨"Điện trường biến thiên sinh ra từ trường và ngược lại, nên chúng tự duy trì nhau và lan đi. Mô hình ở đây coi sóng là sóng hình sin lan truyền trong chân không, với tốc độ không đổi:",
       "A changing electric field makes a magnetic field and the reverse is also true, so the two keep each other going and spread outward. The model treats the wave as a sine wave travelling in a vacuum at constant speed:"⟩,
      ⟨"$c = \\lambda f$", "$c = \\lambda f$"⟩,
      ⟨"Trong đó $c$ là tốc độ ánh sáng ($\\mathrm{m/s}$), $\\lambda$ là bước sóng ($\\mathrm{m}$) và $f$ là tần số ($\\mathrm{Hz}$). Ví dụ: ánh sáng có bước sóng $500\\,\\mathrm{nm}$ có $f = c/\\lambda = 299\\,792\\,458 / (500 \\times 10^{-9}) \\approx 5.9958 \\times 10^{14}\\,\\mathrm{Hz} = 599.58\\,\\mathrm{THz}$, với $c = 299\\,792\\,458\\,\\mathrm{m/s}$.",
       "Here $c$ is the speed of light ($\\mathrm{m/s}$), $\\lambda$ the wavelength ($\\mathrm{m}$) and $f$ the frequency ($\\mathrm{Hz}$). Example: light with $\\lambda = 500\\,\\mathrm{nm}$ has $f = c/\\lambda = 299\\,792\\,458 / (500 \\times 10^{-9}) \\approx 5.9958 \\times 10^{14}\\,\\mathrm{Hz} = 599.58\\,\\mathrm{THz}$, with $c = 299\\,792\\,458\\,\\mathrm{m/s}$."⟩] },
    { heading := ⟨"Một họ lớn: phổ sóng điện từ", "One family: the electromagnetic spectrum"⟩, paras := [
      ⟨"Sóng vô tuyến, vi sóng, hồng ngoại, ánh sáng nhìn thấy, tử ngoại, tia X và tia gamma đều thuộc một họ. Bảng dưới đây chỉ ghi những vùng có số liệu đã kiểm chứng; các vùng còn lại được mô tả bằng lời.",
       "Radio, microwaves, infrared, visible light, ultraviolet, X-rays and gamma rays all belong to one family. The table lists only the bands with checked figures; the others are described in words."⟩],
      table := some {
        caption := ⟨"Một số vùng của phổ sóng điện từ", "Selected bands of the electromagnetic spectrum"⟩,
        header := [⟨"Vùng", "Band"⟩, ⟨"Bước sóng", "Wavelength"⟩, ⟨"Công dụng", "Use"⟩],
        rows := [
          [⟨"Wi-Fi (sóng vô tuyến, $2.4\\,\\mathrm{GHz}$)", "Wi-Fi (radio, $2.4\\,\\mathrm{GHz}$)"⟩, ⟨"khoảng $12.5\\,\\mathrm{cm}$", "about $12.5\\,\\mathrm{cm}$"⟩, ⟨"mạng không dây", "wireless networking"⟩],
          [⟨"Ánh sáng nhìn thấy", "Visible light"⟩, ⟨"$380$–$760\\,\\mathrm{nm}$", "$380$–$760\\,\\mathrm{nm}$"⟩, ⟨"để nhìn và chiếu sáng", "seeing and lighting"⟩],
          [⟨"Tia X", "X-rays"⟩, ⟨"$10^{-11}$–$10^{-8}\\,\\mathrm{m}$", "$10^{-11}$–$10^{-8}\\,\\mathrm{m}$"⟩, ⟨"chụp X-quang", "X-ray imaging"⟩]] } },
    { heading := ⟨"Ánh sáng trắng qua lăng kính", "White light through a prism"⟩, paras := [
      ⟨"Với thủy tinh N-BK7, chiết suất là $1.5143$ đối với ánh sáng đỏ $656.3\\,\\mathrm{nm}$ và $1.5224$ đối với ánh sáng lam $486.1\\,\\mathrm{nm}$. Ánh sáng lam có chiết suất lớn hơn nên bị bẻ mạnh hơn, và cầu vồng là hệ quả của cùng hiện tượng này trong các giọt nước.",
       "For N-BK7 glass the index is $1.5143$ for red light at $656.3\\,\\mathrm{nm}$ and $1.5224$ for blue light at $486.1\\,\\mathrm{nm}$. Blue light has the larger index, so it bends more, and the rainbow is the same effect inside water droplets."⟩] },
    { heading := ⟨"Ba loại quang phổ và an toàn", "Three kinds of spectra, and safety"⟩, paras := [
      ⟨"Vật rắn nóng sáng cho quang phổ liên tục; khí loãng nóng sáng cho các vạch phát xạ riêng; ánh sáng trắng đi qua khí lạnh bị hấp thụ ở đúng các vạch đó. Tia X và tử ngoại hữu ích nhưng phải đề phòng, vì năng lượng cao có thể làm hỏng mô sống.",
       "A hot solid gives a continuous spectrum; a hot thin gas gives its own emission lines; white light passing through a cool gas loses light at those same lines. X-rays and ultraviolet are useful but must be handled with care, because their high energy can damage living tissue."⟩] } ]
  confusions := [
    ⟨"Tia X, tia gamma và sóng vô tuyến là cùng một họ, chỉ khác bước sóng và cách chúng tương tác với vật chất.", "X-rays, gamma rays and radio waves are one family, differing in wavelength and in how they interact with matter."⟩,
    ⟨"Sóng điện từ khác sóng âm: không cần môi trường, nên ánh sáng từ Mặt Trời đi qua chân không để tới Trái Đất.", "Electromagnetic waves differ from sound: they need no medium, so sunlight crosses the vacuum of space to reach Earth."⟩,
    ⟨"Wi-Fi và lò vi sóng dùng sóng điện từ không ion hóa, khác với tia X, vốn có đủ năng lượng làm đứt liên kết trong phân tử.", "Wi-Fi and microwave ovens use non-ionising electromagnetic waves, unlike X-rays, which carry enough energy to break molecular bonds."⟩]
  selfCheck := [
    { q := ⟨"Sóng FM có tần số $100\\,\\mathrm{MHz}$ thì bước sóng là bao nhiêu?", "What is the wavelength of an FM wave at $100\\,\\mathrm{MHz}$?"⟩,
      a := ⟨"$\\lambda = c/f = 3 \\times 10^8 / 10^8 = 3\\,\\mathrm{m}$.", "$\\lambda = c/f = 3 \\times 10^8 / 10^8 = 3\\,\\mathrm{m}$."⟩ },
    { q := ⟨"Ánh sáng từ Mặt Trăng đến Trái Đất mất bao lâu, biết khoảng cách là $3.84 \\times 10^8\\,\\mathrm{m}$?", "How long does moonlight take to reach Earth, given a distance of $3.84 \\times 10^8\\,\\mathrm{m}$?"⟩,
      a := ⟨"$t = s/c = (3.84 \\times 10^8) / (3 \\times 10^8) = 1.28\\,\\mathrm{s}$, khoảng $1.3\\,\\mathrm{s}$.", "$t = s/c = (3.84 \\times 10^8) / (3 \\times 10^8) = 1.28\\,\\mathrm{s}$, about $1.3\\,\\mathrm{s}$."⟩ },
    { q := ⟨"Trong ánh sáng trắng, màu nào bị lăng kính làm lệch nhiều nhất?", "Among the colours of white light, which one does a prism bend the most?"⟩,
      a := ⟨"Màu tím, vì chiết suất của thủy tinh lớn nhất với bước sóng ngắn nhất.", "Violet, because glass has its largest refractive index at the shortest wavelength."⟩ }]
  scene := {
    alt := ⟨"Dải màu 380 đến 760 nm, cặp sóng điện và từ vuông góc, và đồ thị tần số f theo bước sóng λ.", "A colour strip from 380 to 760 nm, perpendicular electric and magnetic waves, and a graph of frequency f against λ."⟩
    altLong := ⟨"Dải màu chạy từ tím 380 nm đến đỏ 760 nm, kèm cặp sóng vuông góc (điện trường và từ trường) vẽ phóng đại; đồ thị tần số f theo bước sóng λ, đánh dấu tại 500 nm.", "A colour strip runs from violet at 380 nm to red at 760 nm, with a perpendicular pair of waves for the electric and magnetic fields drawn enlarged; a graph of frequency f against wavelength λ marks 500 nm."⟩
    caption := ⟨"Kéo bước sóng $\\lambda$ từ $380$ đến $760\\,\\mathrm{nm}$ để xem tần số $f = c/\\lambda$; tại $\\lambda = 500\\,\\mathrm{nm}$ thì $f = 599.58\\,\\mathrm{THz}$, với $c = 299\\,792\\,458\\,\\mathrm{m/s}$. Hai sóng vẽ phóng đại hàng chục nghìn lần và màu dải chỉ gần đúng; công thức $f = c/\\lambda$ được tính chính xác.", "Drag the wavelength $\\lambda$ from $380$ to $760\\,\\mathrm{nm}$ to read the frequency $f = c/\\lambda$; at $\\lambda = 500\\,\\mathrm{nm}$, $f = 599.58\\,\\mathrm{THz}$, with $c = 299\\,792\\,458\\,\\mathrm{m/s}$. The two waves are drawn tens of thousands of times larger and the strip colours are approximate; $f = c/\\lambda$ itself is computed exactly."⟩
    labels := [⟨"first", ⟨"λ (nm)", "λ (nm)"⟩⟩, ⟨"result", ⟨"f (THz)", "f (THz)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.SongDienTuVaQuangPho
