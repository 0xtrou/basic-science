import Knowledge.Basic
namespace Knowledge.Data.ThauKinhVaMat
open Knowledge

private def ly (lop : Nat) : Source := { subject := .ly, lop }
private def ext (subject : Subject) (cite : String) : Source := { subject, lop := 0, ext := some cite }

def facts : List Fact := [
  { id := "tk-cong-thuc", concept := "thau-kinh",
    statement := ⟨"Công thức thấu kính mỏng: $\\dfrac{1}{f} = \\dfrac{1}{d} + \\dfrac{1}{d'}$ ($d$ khoảng cách vật, $d'$ khoảng cách ảnh, $f$ tiêu cự; ảnh thật có $d' > 0$, ảnh ảo có $d' < 0$).", "Thin-lens formula: $\\dfrac{1}{f} = \\dfrac{1}{d} + \\dfrac{1}{d'}$ ($d$ object distance, $d'$ image distance, $f$ focal length; a real image has $d' > 0$, a virtual image has $d' < 0$)."⟩,
    sources := [ly 11] },
  { id := "tk-do-tu", concept := "thau-kinh",
    statement := ⟨"Độ tụ $D = 1/f$ đo bằng đi-ốp ($\\mathrm{m^{-1}}$); thấu kính hội tụ có $D > 0$, phân kì có $D < 0$.", "Optical power $D = 1/f$ is measured in dioptres ($\\mathrm{m^{-1}}$); a converging lens has $D > 0$, a diverging lens has $D < 0$."⟩,
    quantity := some ⟨1, 0, "m⁻¹"⟩, sources := [ly 11] },
  { id := "tk-cuc-can", concept := "mat-va-kinh",
    statement := ⟨"Mắt bình thường nhìn rõ vật cách mắt từ khoảng $25\\,\\mathrm{cm}$ (điểm cực cận) đến vô cực (điểm cực viễn).", "A normal eye sees clearly from about $25\\,\\mathrm{cm}$ (the near point) out to infinity (the far point)."⟩,
    quantity := some ⟨25, -2, "m"⟩, sources := [ly 9] },
  { id := "tk-vong-mac", concept := "mat-va-kinh",
    statement := ⟨"Trong mô hình mắt rút gọn, võng mạc nằm cách điểm nút của mắt khoảng $17\\,\\mathrm{mm}$.", "In the reduced-eye model, the retina lies about $17\\,\\mathrm{mm}$ behind the eye's nodal point."⟩,
    quantity := some ⟨17, -3, "m"⟩, sources := [ext .ly "Hecht, E. (2002). Optics, 4th ed. Addison-Wesley."] },
  { id := "tk-mat-can", concept := "mat-va-kinh",
    statement := ⟨"Mắt cận chỉ nhìn rõ vật gần: điểm cực viễn hữu hạn; đeo kính phân kì có tiêu cự bằng khoảng cách từ kính đến điểm cực viễn (kính sát mắt).", "A myopic eye sees only nearby objects clearly: its far point is finite. A diverging lens with focal length equal to the distance from the lens to the far point (lens close to the eye) corrects it."⟩,
    sources := [ly 9] },
  { id := "tk-mat-lao", concept := "mat-va-kinh",
    statement := ⟨"Mắt lão không nhìn rõ vật gần: điểm cực cận xa hơn $25\\,\\mathrm{cm}$; đeo kính hội tụ.", "A presbyopic eye cannot see near objects well: its near point is farther than $25\\,\\mathrm{cm}$; a converging lens corrects it."⟩,
    sources := [ly 9] }
]

def lesson : Option Lesson := some {
  slug := "thau-kinh-va-mat"
  description := ⟨"Dùng 1/f = 1/d + 1/d′ để tìm ảnh qua thấu kính hội tụ, và vì sao kính cận, kính lão giúp mắt nhìn rõ hơn.", "Use 1/f = 1/d + 1/d′ to locate images through a converging lens, and see why glasses for myopia and presbyopia help the eye focus."⟩
  lead := ⟨"Kính lúp phóng to con kiến, còn kính cận làm vật ở xa hiện rõ hơn. Cả hai đều là thấu kính, nhưng một cái hội tụ, một cái phân kì. Vậy thấu kính tạo ảnh như thế nào?", "A magnifying glass enlarges an ant, while glasses for myopia make distant things sharp. Both are lenses, but one converges and the other diverges. How does a lens make an image?"⟩
  concepts := ["thau-kinh", "mat-va-kinh"]
  core := [
    ⟨"Thấu kính hội tụ làm chùm tia song song chụm lại tại tiêu điểm; thấu kính phân kì làm chùm tia tỏa ra.", "A converging lens brings a parallel beam to a focus; a diverging lens spreads the beam out."⟩,
    ⟨"Với thấu kính mỏng: $\\dfrac{1}{f} = \\dfrac{1}{d} + \\dfrac{1}{d'}$ và độ phóng đại $k = -\\dfrac{d'}{d}$.", "For a thin lens, $\\dfrac{1}{f} = \\dfrac{1}{d} + \\dfrac{1}{d'}$ and the magnification is $k = -\\dfrac{d'}{d}$."⟩,
    ⟨"Vật xa hơn tiêu cự cho ảnh thật, ngược chiều, hứng được trên màn; vật gần hơn tiêu cự cho ảnh ảo, cùng chiều và lớn hơn, như kính lúp.", "An object beyond the focal length gives a real, inverted image that can be caught on a screen; an object inside the focal length gives an upright, enlarged virtual image, as in a magnifier."⟩,
    ⟨"Mắt là một thấu kính có tiêu cự thay đổi (điều tiết) để ảnh luôn rơi đúng võng mạc; điểm cực cận của mắt bình thường khoảng $25\\,\\mathrm{cm}$.", "The eye is a lens whose focal length changes (accommodation) so the image always lands on the retina; a normal eye's near point is about $25\\,\\mathrm{cm}$."⟩,
    ⟨"Cận thị: ảnh rơi trước võng mạc, cần kính phân kì. Viễn thị: ảnh rơi sau võng mạc, cần kính hội tụ; lão thị cũng được sửa bằng kính hội tụ.", "Myopia: the image falls in front of the retina, corrected with a diverging lens. Hypermetropia: the image falls behind the retina, corrected with a converging lens; presbyopia is also corrected with a converging lens."⟩]
  sections := [
    { heading := ⟨"Công thức ảnh: $1/f = 1/d + 1/d'$", "The image formula: $1/f = 1/d + 1/d'$"⟩, paras := [
      ⟨"Xét một thấu kính hội tụ mỏng, đặt trong không khí, và chỉ xét tia gần trục chính với ánh sáng đơn sắc. Khi đó vị trí ảnh được tính bằng:",
       "Take a thin converging lens in air, considering only rays close to the axis and monochromatic light. The image position is then:"⟩,
      ⟨"$\\dfrac{1}{f} = \\dfrac{1}{d} + \\dfrac{1}{d'}$, do đó $d' = \\dfrac{fd}{d - f}$", "$\\dfrac{1}{f} = \\dfrac{1}{d} + \\dfrac{1}{d'}$, so $d' = \\dfrac{fd}{d - f}$"⟩,
      ⟨"Trong đó $f$ là tiêu cự ($\\mathrm{cm}$), $d$ là khoảng cách từ vật đến thấu kính ($\\mathrm{cm}$) và $d'$ là khoảng cách từ ảnh đến thấu kính ($\\mathrm{cm}$). Ví dụ: với $f = 10\\,\\mathrm{cm}$ và $d = 30\\,\\mathrm{cm}$, $d' = \\dfrac{10 \\times 30}{30 - 10} = 15\\,\\mathrm{cm}$. Độ phóng đại là $k = -15/30 = -0.5$: ảnh nhỏ bằng nửa vật và ngược chiều.",
       "Here $f$ is the focal length ($\\mathrm{cm}$), $d$ the object distance ($\\mathrm{cm}$) and $d'$ the image distance ($\\mathrm{cm}$). Example: with $f = 10\\,\\mathrm{cm}$ and $d = 30\\,\\mathrm{cm}$, $d' = \\dfrac{10 \\times 30}{30 - 10} = 15\\,\\mathrm{cm}$. The magnification is $k = -15/30 = -0.5$: the image is half the object's size and inverted."⟩] },
    { heading := ⟨"Ba tia đặc biệt và ảnh thật, ảnh ảo", "Three special rays, and real or virtual images"⟩, paras := [
      ⟨"Để vẽ ảnh, dùng ba tia: tia đi qua quang tâm truyền thẳng; tia song song trục chính đi qua tiêu điểm ảnh; tia đi qua tiêu điểm vật thì ló ra song song trục chính. Giao của các tia thật là ảnh thật. Nếu các tia kéo dài gặp nhau ở phía trước thấu kính, đó là ảnh ảo.",
       "To draw an image, use three rays: the ray through the optical centre goes straight; a ray parallel to the axis passes through the image focus; a ray through the object focus leaves parallel to the axis. Where real rays meet is a real image. If the rays only meet when extended backwards, the image is virtual."⟩] },
    { heading := ⟨"Mắt: một máy ảnh sống", "The eye: a living camera"⟩, paras := [
      ⟨"Mắt gồm thấu kính (thể thủy tinh) và võng mạc đóng vai màn ảnh. Để nhìn vật gần, cơ mắt làm thể thủy tinh phồng lên, tăng độ tụ; đó là điều tiết. Khi đọc sách đặt cách mắt $30\\,\\mathrm{cm}$, ảnh của trang sách lùi xa thấu kính hơn, nên mắt phải điều tiết mạnh hơn để ảnh rơi đúng võng mạc.",
       "The eye is a lens (the crystalline lens) with the retina acting as the screen. To see near objects, the ciliary muscle makes the lens bulge and increases its power; this is accommodation. Reading a page held $30\\,\\mathrm{cm}$ away pushes its image farther back, so the eye accommodates harder to put the image on the retina."⟩] },
    { heading := ⟨"Cận thị, viễn thị và kính", "Myopia, hypermetropia and glasses"⟩, paras := [
      ⟨"Mắt cận có điểm cực viễn gần, ví dụ $50\\,\\mathrm{cm}$. Muốn vật ở vô cực hiện ảo tại $50\\,\\mathrm{cm}$ trước mắt, kính phải có $f = -0.5\\,\\mathrm{m}$, tức độ tụ $D = 1/f = -2$ đi-ốp.",
       "A myopic eye with a far point at $50\\,\\mathrm{cm}$ needs a lens that makes distant objects appear to sit at $50\\,\\mathrm{cm}$. That requires $f = -0.5\\,\\mathrm{m}$, so the power is $D = 1/f = -2$ dioptres."⟩] } ]
  confusions := [
    ⟨"Ảnh thật trên màn bị ngược chiều. Ảnh trên võng mạc cũng ngược, nhưng não diễn giải để bạn thấy vật đứng đúng; đó không phải lỗi của thấu kính.", "A real image on a screen is inverted. The image on the retina is inverted too, but the brain interprets it so you see the object upright; that is not a fault of the lens."⟩,
    ⟨"Kính cận dùng thấu kính phân kì, không phải hội tụ: nó làm chùm tia tỏa ra để mắt cận nhìn được vật ở xa.", "Myopia glasses use a diverging lens, not a converging one: they spread the rays so a myopic eye can see distant objects."⟩,
    ⟨"Số đo kính $+2.0$ nghĩa là độ tụ $2$ đi-ốp, tiêu cự $0.5\\,\\mathrm{m}$ (tức $50\\,\\mathrm{cm}$), không phải $2\\,\\mathrm{cm}$.", "A lens marked $+2.0$ has a power of $2$ dioptres and a focal length of $0.5\\,\\mathrm{m}$ ($50\\,\\mathrm{cm}$), not $2\\,\\mathrm{cm}$."⟩]
  selfCheck := [
    { q := ⟨"Vật cách thấu kính hội tụ $f = 20\\,\\mathrm{cm}$ một khoảng $40\\,\\mathrm{cm}$ thì ảnh nằm ở đâu, và có đặc điểm gì?", "Where is the image of an object $40\\,\\mathrm{cm}$ from a converging lens with $f = 20\\,\\mathrm{cm}$, and what kind of image is it?"⟩,
      a := ⟨"Từ $1/d' = 1/20 - 1/40 = 1/40$ suy ra $d' = 40\\,\\mathrm{cm}$. Ảnh thật, cách thấu kính $40\\,\\mathrm{cm}$, có $k = -40/40 = -1$: ngược chiều và bằng vật.", "From $1/d' = 1/20 - 1/40 = 1/40$, $d' = 40\\,\\mathrm{cm}$. It is a real image $40\\,\\mathrm{cm}$ from the lens with $k = -40/40 = -1$: inverted and the same size as the object."⟩ },
    { q := ⟨"Mắt cận có điểm cực viễn cách mắt $1\\,\\mathrm{m}$ cần kính bao nhiêu đi-ốp?", "A myopic eye has its far point $1\\,\\mathrm{m}$ from the eye. How many dioptres of glasses does it need?"⟩,
      a := ⟨"Kính phải có $f = -1\\,\\mathrm{m}$, nên $D = 1/f = -1$ đi-ốp.", "The lens must have $f = -1\\,\\mathrm{m}$, so $D = 1/f = -1$ dioptre."⟩ },
    { q := ⟨"Vì sao mắt phải điều tiết khi đọc sách?", "Why must the eye accommodate when reading a book?"⟩,
      a := ⟨"Sách ở gần hơn vật ở vô cực, nên ảnh của nó nằm xa thấu kính hơn. Thể thủy tinh phải tăng độ tụ để kéo ảnh về đúng võng mạc.", "A book is closer than an object at infinity, so its image lies farther from the lens. The crystalline lens must increase its power to bring the image back onto the retina."⟩ }]
  scene := {
    alt := ⟨"Thấu kính hội tụ 3D: kéo vật để thấy ảnh thật ngược chiều và đồ thị khoảng cách ảnh theo khoảng cách vật.", "3D converging lens: drag the object to see an inverted real image and a graph of image distance against object distance."⟩
    altLong := ⟨"Thấu kính 3D với tiêu cự 10 cm: mũi tên xanh là vật, mũi tên cam là ảnh thật ngược chiều, kèm đồ thị d' theo d.", "A 3D lens with a 10 cm focal length: the cyan arrow is the object, the amber arrow is the inverted real image, beside a graph of d' against d."⟩
    caption := ⟨"Kéo khoảng cách vật $d$ từ $12$ đến $60\\,\\mathrm{cm}$. Với $f = 10\\,\\mathrm{cm}$, ảnh luôn là ảnh thật; tại $d = 30\\,\\mathrm{cm}$ thì $d' = 15\\,\\mathrm{cm}$, theo $d' = fd/(d - f)$. Khoảng cách và chiều cao ảnh đã nén lại để vừa khung hình; tiêu cự $10\\,\\mathrm{cm}$ là giá trị chọn để minh họa.", "Drag the object distance $d$ from $12$ to $60\\,\\mathrm{cm}$. With $f = 10\\,\\mathrm{cm}$ the image is always real; at $d = 30\\,\\mathrm{cm}$, $d' = 15\\,\\mathrm{cm}$, from $d' = fd/(d - f)$. Distances and image height are compressed to fit the frame; the $10\\,\\mathrm{cm}$ focal length is chosen for illustration."⟩
    labels := [⟨"first", ⟨"d (cm)", "d (cm)"⟩⟩, ⟨"result", ⟨"d′ (cm)", "d′ (cm)"⟩⟩]
    data := []
  }
}
end Knowledge.Data.ThauKinhVaMat
