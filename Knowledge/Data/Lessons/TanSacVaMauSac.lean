import Knowledge.Basic
namespace Knowledge.Data.TanSacVaMauSac
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }

def facts : List Fact := [
  { id := "ts-tan-sac", concept := "tan-sac",
    statement := ⟨"Ánh sáng trắng là hỗn hợp nhiều ánh sáng đơn sắc; lăng kính tách chúng vì chiết suất phụ thuộc bước sóng.", "White light is a mixture of many monochromatic lights; a prism separates them because the refractive index depends on wavelength."⟩,
    sources := [ly 12] },
  { id := "ts-589", concept := "tan-sac",
    statement := ⟨"Theo mô hình, thủy tinh quang học có chiết suất khoảng $1.517$ với ánh sáng vàng $589\\,\\mathrm{nm}$.", "In the model, optical crown glass has a refractive index of about $1.517$ for yellow light at $589\\,\\mathrm{nm}$."⟩,
    quantity := some ⟨1517, -3, ""⟩, sources := [ly 12] },
  { id := "ts-tim-do", concept := "tan-sac",
    statement := ⟨"Chiết suất của thủy tinh với ánh sáng tím lớn hơn với ánh sáng đỏ nên tia tím lệch nhiều hơn.", "Glass has a larger refractive index for violet light than for red, so violet bends more."⟩,
    sources := [ly 12] },
  { id := "ts-mau-vat", concept := "tan-sac",
    statement := ⟨"Vật có màu nào là do nó phản xạ hoặc cho truyền qua ánh sáng màu ấy nhiều hơn các màu khác.", "An object looks a given colour because it reflects or transmits that colour more than the others."⟩,
    sources := [ly 9] }
]

def lesson : Option Lesson := some {
  slug := "tan-sac-va-mau-sac"
  description := ⟨"Vì sao lăng kính tách ánh sáng trắng thành dải màu, vì sao chiết suất phụ thuộc màu và vì sao trộn ánh sáng khác trộn sơn.", "Why a prism splits white light into bands of colour, why refraction depends on colour, and why mixing light differs from mixing paint."⟩
  lead := ⟨"Vì sao sau cơn mưa, khi nắng chiếu xiên, bạn thấy cầu vồng; còn một miếng thủy tinh hình lăng kính cũng tách ánh sáng trắng thành dải màu? Hai hiện tượng này có chung một lý do: mỗi màu bị bẻ một góc hơi khác nhau.", "Why does a rainbow appear after rain when the sun is low, and why does a glass prism do the same to white light? Both come from one fact: each colour bends by a slightly different angle."⟩
  concepts := ["tan-sac"]
  core := [
    ⟨"Ánh sáng trắng là hỗn hợp của nhiều màu. Thủy tinh có chiết suất hơi khác nhau theo màu, nên mỗi màu bị bẻ một góc khác nhau và trải ra thành dải màu.", "White light is a mix of colours. Glass has a slightly different refractive index for each colour, so each colour bends by a different angle and the light spreads into bands."⟩,
    ⟨"Với thủy tinh quang học, chiết suất gần đúng là $n(\\lambda) = 1.5046 + \\dfrac{4200}{\\lambda^2}$, với $\\lambda$ tính bằng $\\mathrm{nm}$: bước sóng càng ngắn thì chiết suất càng lớn.", "For optical crown glass the index is roughly $n(\\lambda) = 1.5046 + \\dfrac{4200}{\\lambda^2}$, with $\\lambda$ in $\\mathrm{nm}$: the shorter the wavelength, the larger the index."⟩,
    ⟨"Ở $400\\,\\mathrm{nm}$ (tím), chiết suất khoảng $1.531$; ở $700\\,\\mathrm{nm}$ (đỏ), khoảng $1.513$. Chênh lệch khoảng $0.018$ là đủ để tạo ra cả một dải màu.", "At $400\\,\\mathrm{nm}$ (violet) the index is about $1.531$; at $700\\,\\mathrm{nm}$ (red) about $1.513$. The difference of about $0.018$ is enough to make a full spectrum."⟩,
    ⟨"Trộn ánh sáng là cộng màu: đỏ với lục thành vàng, còn đỏ, lục và lam cộng lại thành trắng. Trộn sơn thì ngược lại: mỗi chất màu hấp thụ thêm ánh sáng, nên hỗn hợp càng trộn càng tối.", "Mixing light adds colours: red and green make yellow, and red, green and blue together make white. Mixing paint works the other way: each pigment absorbs more light, so the mixture gets darker."⟩]
  sections := [
    { heading := ⟨"Ánh sáng trắng gồm nhiều màu", "White light contains many colours"⟩, paras := [
      ⟨"Sau cơn mưa, cầu vồng xuất hiện khi mặt trời ở sau lưng bạn và các giọt nước ở phía trước. Trong mỗi giọt, ánh sáng bị khúc xạ, phản xạ ở mặt sau rồi khúc xạ thêm lần nữa. Các màu thoát ra với góc hơi khác nhau, nên đỏ nằm ở mép ngoài của vòng cầu vồng và tím nằm ở mép trong.",
       "After rain, a rainbow forms when the sun is behind you and the drops are in front. Inside each drop, light refracts, reflects off the back and refracts again. The colours leave at slightly different angles, so red sits on the outside of the bow and violet on the inside."⟩,
      ⟨"Lăng kính làm việc tương tự với một chùm sáng trắng: hai mặt của nó không song song, ánh sáng bị bẻ ở cả hai mặt và mỗi màu thoát ra theo góc riêng của nó.",
       "A prism does the same to a white beam: its two faces are not parallel, the light bends at both, and each colour leaves at its own angle."⟩] },
    { heading := ⟨"Chiết suất phụ thuộc bước sóng", "The refractive index depends on wavelength"⟩, paras := [
      ⟨"Chiết suất là tỉ số giữa tốc độ ánh sáng trong chân không và tốc độ của nó trong môi trường. Với thủy tinh quang học, người ta dùng công thức Cauchy gần đúng:",
       "The refractive index is the ratio of the speed of light in vacuum to its speed in the medium. For optical crown glass, a Cauchy approximation is used:"⟩,
      ⟨"$n(\\lambda) = 1.5046 + \\dfrac{4200}{\\lambda^2}$", "$n(\\lambda) = 1.5046 + \\dfrac{4200}{\\lambda^2}$"⟩,
      ⟨"Trong đó $n$ là chiết suất (không có đơn vị) và $\\lambda$ là bước sóng tính bằng $\\mathrm{nm}$, trong dải từ $400$ đến $700\\,\\mathrm{nm}$. Mô hình giả định thủy tinh đồng nhất và chỉ dùng trong dải ánh sáng nhìn thấy.",
       "Here $n$ is the refractive index (dimensionless) and $\\lambda$ is the wavelength in $\\mathrm{nm}$, within $400$ to $700\\,\\mathrm{nm}$. The model assumes uniform glass and is used only across the visible range."⟩,
      ⟨"Ví dụ: với ánh sáng vàng $\\lambda = 589\\,\\mathrm{nm}$, $n = 1.5046 + 4200/589^2 \\approx 1.5167$, làm tròn là $1.517$. Ba màu trong bảng dưới cho thấy chiều của hiệu ứng.",
       "Example: for yellow light at $\\lambda = 589\\,\\mathrm{nm}$, $n = 1.5046 + 4200/589^2 \\approx 1.5167$, rounded to $1.517$. The three colours in the table show the trend."⟩],
      table := some {
        caption := ⟨"Chiết suất của thủy tinh với vài màu", "Refractive index of glass for a few colours"⟩,
        header := [⟨"Màu", "Colour"⟩, ⟨"Bước sóng $\\lambda$ ($\\mathrm{nm}$)", "Wavelength $\\lambda$ ($\\mathrm{nm}$)"⟩, ⟨"Chiết suất $n$", "Refractive index $n$"⟩],
        rows := [
          [⟨"Tím", "Violet"⟩, ⟨"$400$", "$400$"⟩, ⟨"$1.531$", "$1.531$"⟩],
          [⟨"Vàng", "Yellow"⟩, ⟨"$589$", "$589$"⟩, ⟨"$1.517$", "$1.517$"⟩],
          [⟨"Đỏ", "Red"⟩, ⟨"$700$", "$700$"⟩, ⟨"$1.513$", "$1.513$"⟩]] } },
    { heading := ⟨"Vì sao ta thấy được màu của vật", "Why we see colours on objects"⟩, paras := [
      ⟨"Quả táo đỏ không tự phát ra ánh sáng đỏ. Nó hấp thụ phần lớn các màu khác và phản xạ mạnh màu đỏ vào mắt bạn. Màu của vật là những gì nó trả lại, nên ánh sáng chiếu vào vật cũng quyết định màu bạn thấy.",
       "A red apple does not emit red light. It absorbs most other colours and reflects red strongly to your eyes. An object's colour is what it returns, so the light falling on it also decides what you see."⟩,
      ⟨"Mắt người có ba loại tế bào hình nón nhạy với đỏ, lục và lam. Một màn hình chỉ cần bật đỏ và lục là não tạo ra cảm giác vàng, nên không cần phát đúng bước sóng màu vàng.",
       "The human eye has three kinds of cone cells, sensitive to red, green and blue. A screen that turns on only red and green makes the brain perceive yellow, so it does not need to emit yellow light at all."⟩] }
  ]
  confusions := [
    ⟨"Trộn ánh sáng không giống trộn sơn. Ánh sáng đỏ, lục và lam cộng lại thành trắng, còn sơn trộn lẫn thường ra màu tối, gần đen.", "Mixing light is not like mixing paint. Red, green and blue light add up to white, while mixed paints usually go dark, toward black."⟩,
    ⟨"Lăng kính không nhuộm màu cho ánh sáng. Nó không thêm màu nào; nó chỉ bẻ các màu có sẵn trong ánh sáng trắng những góc khác nhau.", "A prism does not dye light. It adds no colour; it only bends the colours already present in white light by different amounts."⟩,
    ⟨"Vật đỏ không phát ra ánh sáng đỏ riêng. Vật trông đỏ vì nó phản xạ hoặc cho truyền qua màu đỏ nhiều hơn các màu khác, dưới ánh sáng chiếu vào nó.", "A red object does not emit its own red light. It looks red because it reflects or transmits red more than other colours, under the light that falls on it."⟩]
  selfCheck := [
    { q := ⟨"Theo mô hình, chiết suất của thủy tinh với ánh sáng $500\\,\\mathrm{nm}$ là bao nhiêu, và tia tím hay tia đỏ lệch nhiều hơn?", "In the model, what is the refractive index of glass for light at $500\\,\\mathrm{nm}$, and which bends more, violet or red?"⟩,
      a := ⟨"$n = 1.5046 + 4200/500^2 = 1.5046 + 0.0168 = 1.5214 \\approx 1.521$. Tia tím có chiết suất lớn hơn nên lệch nhiều hơn tia đỏ.", "$n = 1.5046 + 4200/500^2 = 1.5046 + 0.0168 = 1.5214 \\approx 1.521$. Violet has the larger index, so it bends more than red."⟩ },
    { q := ⟨"Chênh lệch chiết suất giữa $400\\,\\mathrm{nm}$ và $700\\,\\mathrm{nm}$ là bao nhiêu? Con số đó có đủ để tách màu không?", "What is the difference in refractive index between $400\\,\\mathrm{nm}$ and $700\\,\\mathrm{nm}$? Is it enough to separate colours?"⟩,
      a := ⟨"$1.5309 - 1.5132 \\approx 0.018$. Chênh lệch này nhỏ nhưng đủ để tạo ra một dải màu rõ khi các tia đi đủ xa sau lăng kính.", "$1.5309 - 1.5132 \\approx 0.018$. The difference is small but enough to produce a clear band of colours once the rays have travelled some distance past the prism."⟩ },
    { q := ⟨"Vì sao lá cây trông xanh dưới ánh sáng trắng?", "Why do leaves look green under white light?"⟩,
      a := ⟨"Lá phản xạ mạnh ánh sáng lục và hấp thụ phần lớn ánh sáng đỏ và lam, nên mắt bạn nhận chủ yếu màu lục.", "Leaves reflect green light strongly and absorb most red and blue, so your eyes receive mainly green."⟩ }]
  scene := {
    alt := ⟨"Lăng kính 3D nhận tia trắng và tách thành dải màu; tia dày là bước sóng được chọn. Đồ thị n theo λ bên cạnh.", "A 3D prism takes in a white ray and splits it into colours; the thick ray is the chosen wavelength, beside a graph of n against λ."⟩
    altLong := ⟨"Lăng kính tam giác trong suốt nhận tia trắng từ bên trái. Các tia mảnh đại diện nhiều bước sóng bị tách ra theo những góc khác nhau; tia dày là bước sóng bạn chọn. Đồ thị bên cạnh vẽ n theo λ từ 400 đến 700 nm.", "A transparent triangular prism receives a white ray from the left. Thin rays show several wavelengths fanning out at different angles; the thick ray is the wavelength you choose. A graph beside it plots n against λ from 400 to 700 nm."⟩
    caption := ⟨"Kéo bước sóng $\\lambda$ từ $400$ đến $700\\,\\mathrm{nm}$ để thấy chiết suất giảm khi bước sóng tăng. Tại $\\lambda = 589\\,\\mathrm{nm}$, $n = 1.5046 + \\dfrac{4200}{589^2} \\approx 1.517$. Độ tách của lăng kính được vẽ phóng đại cho dễ nhìn; công thức coi thủy tinh đồng nhất và chỉ đúng trong dải ánh sáng nhìn thấy.", "Drag the wavelength $\\lambda$ from $400$ to $700\\,\\mathrm{nm}$ to see the index fall as the wavelength rises. At $\\lambda = 589\\,\\mathrm{nm}$, $n = 1.5046 + \\dfrac{4200}{589^2} \\approx 1.517$. The prism's spread is exaggerated for visibility; the formula treats the glass as uniform and holds only for visible light."⟩
    labels := [⟨"first", ⟨"λ (nm)", "λ (nm)"⟩⟩, ⟨"result", ⟨"Chiết suất", "Refractive index"⟩⟩]
    data := []
  }
}
end Knowledge.Data.TanSacVaMauSac
