// Self-contained bilingual True/False checks for each core science and maths lesson.
export const practice = {
  'dao-ham': [false, {
    vi: 'Với $f(t)=t^2$, độ dốc cát tuyến từ $t=2$ đến $t=2+h$ là $D(h)=4+h$, nên tại $h=0{,}1$ ta có $D(0{,}1)=4{,}01$.',
    en: 'For $f(t)=t^2$, the secant slope from $t=2$ to $t=2+h$ is $D(h)=4+h$, so $D(0.1)=4.01$.',
  }],
  'tich-phan': [true, {
    vi: 'Diện tích chính xác dưới đường cong $f(t)=t^2$ trên đoạn $[0,1]$ là $\\int_0^1 t^2\\,dt=\\frac{1}{3}$.',
    en: 'The exact area under $f(t)=t^2$ on $[0,1]$ is $\\int_0^1 t^2\\,dt=\\frac{1}{3}$.',
  }],
  'dai-so-tuyen-tinh': [false, {
    vi: 'Khi định thức $\\det A<0$, diện tích hình bình hành ảnh $S=\\lvert\\det A\\rvert$ cũng là số âm.',
    en: 'When $\\det A<0$, the area $S=\\lvert\\det A\\rvert$ of the transformed parallelogram is also negative.',
  }],
  'bat-dinh-do': [true, {
    vi: 'Khi lấy hiệu hai phép đo $Z=X-Y$, nếu $X$ và $Y$ lệch cùng chiều ($\\operatorname{Cov}(X,Y)>0$) thì độ không đảm bảo giảm: $u_Z^2<u_X^2+u_Y^2$.',
    en: 'For a difference $Z=X-Y$, positive shared error ($\\operatorname{Cov}(X,Y)>0$) partially cancels so $u_Z^2<u_X^2+u_Y^2$.',
  }],
  'he-mat-troi': [false, {
    vi: 'Quanh Mặt Trời, nếu bán trục lớn $a$ của hành tinh tăng gấp đôi thì chu kỳ quay $T$ cũng tăng đúng gấp đôi.',
    en: 'Around the Sun, doubling a planet’s orbital distance $a$ also exactly doubles its orbital period $T$.',
  }],
  'ban-do-va-toa-do': [true, {
    vi: 'Độ dài $1^\\circ$ kinh độ ở vĩ độ nam $-\\varphi$ bằng đúng độ dài $1^\\circ$ kinh độ ở vĩ độ bắc $\\varphi$: $s(-\\varphi)=s(\\varphi)$.',
    en: 'One degree of longitude has the same length at southern latitude $-\\varphi$ as at northern latitude $\\varphi$: $s(-\\varphi)=s(\\varphi)$.',
  }],
  'trai-dat-tu-quay': [false, {
    vi: 'Vì Trái Đất tự quay $15^\\circ$ mỗi giờ, chênh lệch $15^\\circ$ kinh độ tương ứng với $15$ phút giờ Mặt Trời.',
    en: 'Because Earth turns $15^\\circ$ per hour, a $15^\\circ$ difference in longitude equals $15\\,\\mathrm{min}$ of solar time.',
  }],
  'trai-dat-quay-mat-troi-mua': [true, {
    vi: 'Tại vĩ độ $\\varphi=40^\\circ\\,\\mathrm{B}$, vào ngày xuân phân hay thu phân ($\\delta=0^\\circ$), độ cao Mặt Trời lúc giữa trưa là $\\alpha=50^\\circ$.',
    en: 'At latitude $\\varphi=40^\\circ\\,\\mathrm{N}$, on an equinox ($\\delta=0^\\circ$) the noon Sun stands at altitude $\\alpha=50^\\circ$.',
  }],
  'kien-tao-mang': [false, {
    vi: 'Tốc độ tách mảng $3\\,\\mathrm{cm/n\\breve{a}m}$ tương đương với $3\\,\\mathrm{km}$ trong mỗi triệu năm.',
    en: 'A plate spreading speed of $3\\,\\mathrm{cm/yr}$ equals $3\\,\\mathrm{km/Myr}$.',
  }],
  'dong-dat-va-nui-lua': [true, {
    vi: 'Từ cùng một tâm động đất ở khoảng cách $d>0$, vì sóng P nhanh hơn sóng S ($v_P>v_S>0$) nên sóng P luôn tới trạm đo trước ($t_P<t_S$).',
    en: 'From an earthquake at distance $d>0$, because $v_P>v_S>0$, P waves always arrive before S waves ($t_P<t_S$).',
  }],
  'khi-quyen': [false, {
    vi: 'Theo công thức khí áp $p(z)=p_0e^{-z/H}$, khi lên cao đúng một độ cao đặc trưng $z=H$ thì áp suất giảm đúng một nửa ($p_0/2$).',
    en: 'Under $p(z)=p_0e^{-z/H}$, climbing one scale height $z=H$ reduces atmospheric pressure by exactly half ($p_0/2$).',
  }],
  'khi-hau-va-dai-khi-hau': [true, {
    vi: 'Khi tia nắng chiếu là là song song mặt đất ($\\theta=90^\\circ$), thông lượng bức xạ chiếu lên mặt ngang bằng $0$: $F(90^\\circ)=0$.',
    en: 'When sunlight grazes parallel to a flat surface ($\\theta=90^\\circ$), the irradiance on that surface drops to zero: $F(90^\\circ)=0$.',
  }],
  'vong-tuan-hoan-nuoc': [true, {
    vi: 'Trong mô hình lưu vực có bốc hơi $ET=60\\,\\mathrm{mm}$ và dòng chảy $Q=35\\,\\mathrm{mm}$, trữ lượng nước giữ nguyên ($\\Delta S=0$) khi lượng mưa $P=95\\,\\mathrm{mm}$.',
    en: 'In a catchment with $ET=60\\,\\mathrm{mm}$ and runoff $Q=35\\,\\mathrm{mm}$, water storage stays unchanged ($\\Delta S=0$) when rainfall $P=95\\,\\mathrm{mm}$.',
  }],
  'thuy-trieu-va-dong-bien': [false, {
    vi: 'Với mực nước triều $\\eta(t)=A\\cos(2\\pi t/T)$, tại thời điểm $t=T/4$ mực nước xuống tới mức thấp nhất $-A$.',
    en: 'For a tidal wave $\\eta(t)=A\\cos(2\\pi t/T)$, at $t=T/4$ the water level reaches its lowest point $-A$.',
  }],
  'dat-va-sinh-quyen': [true, {
    vi: 'Độ ẩm thể tích $\\theta$ (tỉ lệ thể tích nước trên tổng thể tích đất) luôn nằm trong khoảng $0\\le\\theta\\le\\phi<1$, với $\\phi$ là độ rỗng của đất.',
    en: 'Volumetric soil moisture $\\theta$ (water volume per bulk soil volume) always satisfies $0\\le\\theta\\le\\phi<1$, where $\\phi$ is soil porosity.',
  }],
  'dan-so-va-do-thi': [false, {
    vi: 'Trong mô hình tăng trưởng logistic có sức chứa $K$, khi quần thể đạt $N=K$ thì tốc độ tăng dân số vẫn lớn hơn $0$.',
    en: 'In logistic growth with carrying capacity $K$, once the population reaches $N=K$ its growth rate is still greater than $0$.',
  }],
  'bien-doi-khi-hau': [true, {
    vi: 'Nếu Trái Đất phản xạ nhiều ánh sáng Mặt Trời hơn (albedo $\\alpha$ tăng) mà không có thay đổi khác, nhiệt độ cân bằng bức xạ $T$ sẽ giảm.',
    en: 'If Earth reflects more sunlight (higher albedo $\\alpha$) with nothing else changing, its radiative equilibrium temperature $T$ decreases.',
  }],
  'gio-mua': [false, {
    vi: 'Với cùng lượng nhiệt hấp thụ, nếu độ sâu lớp nước biển trộn đều $H$ tăng gấp đôi thì độ tăng nhiệt độ $\\Delta T$ cũng tăng gấp đôi.',
    en: 'For the same heat input, doubling the ocean mixed-layer depth $H$ also doubles the temperature rise $\\Delta T$.',
  }],
  'giao-thoa-anh-sang': [true, {
    vi: 'Khi hai sóng ánh sáng kết hợp cùng biên độ lệch pha nhau nửa chu kỳ ($\\phi=180^\\circ=\\pi$), chúng triệt tiêu nhau tạo vân tối ($I=0$).',
    en: 'When two coherent, equal-amplitude light waves are half a cycle out of phase ($\\phi=180^\\circ=\\pi$), they cancel to darkness ($I=0$).',
  }],
  'quang-dien-va-photon': [false, {
    vi: 'Ánh sáng tím bước sóng $\\lambda=400\\,\\mathrm{nm}$ có năng lượng photon $E\\approx 1240/400\\,\\mathrm{eV}$ lớn hơn $4\\,\\mathrm{eV}$.',
    en: 'Violet light at $\\lambda=400\\,\\mathrm{nm}$ carries photon energy $E\\approx 1240/400\\,\\mathrm{eV}$ greater than $4\\,\\mathrm{eV}$.',
  }],
  'nguyen-tu-bo-quang-pho': [true, {
    vi: 'Trong nguyên tử Hydro, bước nhảy $n=4\\to 2$ giải phóng nhiều năng lượng hơn $n=3\\to 2$ nên phát ra bước sóng ngắn hơn ($\\lambda_{4\\to 2}<\\lambda_{3\\to 2}$).',
    en: 'In hydrogen, the $n=4\\to 2$ transition releases more energy than $n=3\\to 2$, emitting a shorter wavelength ($\\lambda_{4\\to 2}<\\lambda_{3\\to 2}$).',
  }],
  'luong-tinh-song-hat': [false, {
    vi: 'Nếu tăng hiệu điện thế gia tốc electron $U$ lên gấp $4$ lần thì bước sóng de Broglie $\\lambda\\propto 1/\\sqrt{U}$ giảm đi $4$ lần.',
    en: 'Increasing an electron’s accelerating voltage $U$ by $4\\times$ reduces its de Broglie wavelength $\\lambda\\propto 1/\\sqrt{U}$ by $4\\times$.',
  }],
  'nguyen-ly-bat-dinh': [false, {
    vi: 'Theo nguyên lý bất định Heisenberg, mọi trạng thái lượng tử đều có tích $\\Delta x\\,\\Delta p$ bằng đúng $\\hbar/2$.',
    en: 'According to Heisenberg’s uncertainty principle, every quantum state has $\\Delta x\\,\\Delta p$ equal to exactly $\\hbar/2$.',
  }],
  'hat-trong-hop': [true, {
    vi: 'Với hạt trong hộp rộng $L$, nếu mở rộng hộp lên $2L$ thì mức năng lượng $E_n\\propto 1/L^2$ giảm còn một phần tư: $E_n(2L)=E_n(L)/4$.',
    en: 'For a particle in a box of width $L$, doubling the box to $2L$ drops every energy level $E_n\\propto 1/L^2$ to one quarter: $E_n(2L)=E_n(L)/4$.',
  }],
  'obitan-va-bang-tuan-hoan': [false, {
    vi: 'Phân lớp $p$ ($\\ell=1$) chứa tối đa $8$ electron theo công thức $N_{\\max}=2(2\\ell+1)$.',
    en: 'A $p$ subshell ($\\ell=1$) holds at most $8$ electrons by $N_{\\max}=2(2\\ell+1)$.',
  }],
  'hieu-ung-duong-ham': [true, {
    vi: 'Vì xác suất xuyên hầm giảm theo hàm mũ $e^{-2\\kappa L}$, tăng gấp đôi bề dày rào thế sẽ bình phương hệ số suy giảm: $e^{-2\\kappa(2L)}=(e^{-2\\kappa L})^2$.',
    en: 'Because tunnelling decays as $e^{-2\\kappa L}$, doubling the barrier width squares the attenuation factor: $e^{-2\\kappa(2L)}=(e^{-2\\kappa L})^2$.',
  }],
  'dai-nang-luong-va-led': [false, {
    vi: 'Đèn LED có khe năng lượng $E_g$ lớn gấp đôi sẽ phát ra ánh sáng có bước sóng $\\lambda\\approx 1240/E_g$ dài gấp đôi.',
    en: 'An LED with twice the band gap $E_g$ emits light of twice the wavelength $\\lambda\\approx 1240/E_g$.',
  }],
  'laze': [true, {
    vi: 'Vì hai gương cộng hưởng phản xạ không hoàn hảo ($0<R_1R_2<1$), hệ số khuếch đại ngưỡng laser phải lớn hơn hệ số suy hao môi trường ($g_{\\rm th}>\\alpha$).',
    en: 'Because cavity mirrors have $0<R_1R_2<1$, threshold laser gain must exceed internal medium loss ($g_{\\rm th}>\\alpha$).',
  }],
  'may-tinh-luong-tu': [false, {
    vi: 'Trên cầu Bloch, tại cực nam $\\theta=180^\\circ$ ($\\pi$), xác suất đo được trạng thái $|1\\rangle$ bằng $0$.',
    en: 'On the Bloch sphere, at the south pole $\\theta=180^\\circ$ ($\\pi$), the probability of measuring $|1\\rangle$ is $0$.',
  }],
  'chuyen-dong-va-luc': [false, {
    vi: 'Một xe khối lượng $2\\,\\mathrm{kg}$ chịu hợp lực $6\\,\\mathrm{N}$ sẽ thu gia tốc $a=F/m=6\\,\\mathrm{m/s^2}$.',
    en: 'A $2\\,\\mathrm{kg}$ cart pushed by a net force of $6\\,\\mathrm{N}$ accelerates at $a=F/m=6\\,\\mathrm{m/s^2}$.',
  }],
  'nang-luong': [true, {
    vi: 'Khi bỏ qua lực cản, một vật rơi tự do có thế năng giảm bao nhiêu thì động năng tăng đúng bấy nhiêu để tổng cơ năng không đổi.',
    en: 'Ignoring air resistance, whatever potential energy a falling object loses turns into an equal gain in kinetic energy, keeping mechanical energy constant.',
  }],
  'dong-dien-va-dien-tro': [false, {
    vi: 'Theo định luật Ôm $I=U/R$, khi giữ nguyên điện áp $U$ và tăng điện trở dây $R$ lên gấp đôi thì cường độ dòng điện $I$ tăng gấp đôi.',
    en: 'By Ohm’s law $I=U/R$, keeping voltage $U$ fixed and doubling resistance $R$ doubles the current $I$.',
  }],
  'anh-sang-khuc-xa': [false, {
    vi: 'Khi tia sáng đi xiên từ không khí ($n_1\\approx 1$) vào nước ($n_2\\approx 1{,}33$), góc khúc xạ lớn hơn góc tới ($r>i$).',
    en: 'When a ray enters water ($n_2\\approx 1.33$) obliquely from air ($n_1\\approx 1$), the refracted angle is larger than the incident angle ($r>i$).',
  }],
  'dien-tu': [true, {
    vi: 'Nếu giữ nam châm đứng yên hoàn toàn bên trong cuộn dây thì từ thông không đổi và không có dòng điện cảm ứng chạy qua dây.',
    en: 'Holding a magnet completely still inside a coil keeps magnetic flux constant, so no induced current flows.',
  }],
  'chat-ban-dan-va-chip': [false, {
    vi: 'Vàng được dùng làm dây nối siêu mảnh trong chip điện tử vì vàng là chất cách điện tốt.',
    en: 'Gold is used for tiny bonding wires inside microchips because gold is an electrical insulator.',
  }],
  'nguyen-tu-electron': [true, {
    vi: 'Một nguyên tử trung hòa khi mất đi $1$ electron sẽ có nhiều proton hơn electron nên trở thành ion dương mang điện tích $+1$.',
    en: 'When a neutral atom loses $1$ electron, it has one more proton than electrons and becomes a positive $+1$ ion.',
  }],
  'bang-tuan-hoan': [false, {
    vi: 'Các nguyên tố nằm cùng một hàng ngang (chu kì) luôn có tính chất hóa học giống nhau hơn các nguyên tố cùng một cột dọc (nhóm).',
    en: 'Elements in the same horizontal row (period) share more similar chemical properties than elements in the same vertical column (group).',
  }],
  'lien-ket-hoa-hoc': [true, {
    vi: 'Trong phân tử nước $\\mathrm{H_2O}$, nguyên tử oxi và hai nguyên tử hiđro dùng chung cặp electron tạo liên kết cộng hóa trị.',
    en: 'In a water molecule $\\mathrm{H_2O}$, oxygen and hydrogen atoms share electron pairs to form covalent bonds.',
  }],
  'kim-loai-dan-dien-va-chat-tro': [false, {
    vi: 'Vàng được gọi là kim loại \"trơ\" về mặt hóa học nên vàng dẫn điện kém hơn sắt.',
    en: 'Because gold is chemically inert, it conducts electricity more poorly than iron.',
  }],
  'axit-bazo-muoi': [false, {
    vi: 'Dung dịch có $\\mathrm{pH}=3$ có tính bazơ mạnh hơn nước tinh khiết ($\\mathrm{pH}=7$).',
    en: 'A solution with $\\mathrm{pH}=3$ is more basic than pure water ($\\mathrm{pH}=7$).',
  }],
  'day-hoat-dong-hoa-hoc': [true, {
    vi: 'Vì sắt ($\\mathrm{Fe}$) đứng trước đồng ($\\mathrm{Cu}$) trong dãy hoạt động hóa học, sắt đẩy được đồng ra khỏi dung dịch $\\mathrm{CuSO_4}$.',
    en: 'Because iron ($\\mathrm{Fe}$) sits ahead of copper ($\\mathrm{Cu}$) in the reactivity series, iron displaces copper from $\\mathrm{CuSO_4}$ solution.',
  }],
  'te-bao': [false, {
    vi: 'Cả tế bào động vật lẫn tế bào thực vật đều có thành tế bào xenlulôzơ và lục lạp để quang hợp.',
    en: 'Both animal cells and plant cells have cellulose cell walls and chloroplasts for photosynthesis.',
  }],
  'adn-di-truyen': [true, {
    vi: 'Trên chuỗi xoắn kép ADN, bazơ $\\mathrm{A}$ luôn bắt cặp bổ sung với $\\mathrm{T}$, còn $\\mathrm{G}$ bắt cặp với $\\mathrm{C}$.',
    en: 'In a DNA double helix, base $\\mathrm{A}$ always pairs with $\\mathrm{T}$, and $\\mathrm{G}$ always pairs with $\\mathrm{C}$.',
  }],
  'ap-suat-va-luc-day': [true, {
    vi: 'Ở độ sâu $h = 20\\,\\mathrm{m}$ trong nước đứng yên, áp suất cao hơn mặt thoáng $196\\,000\\,\\mathrm{Pa}$.',
    en: 'At a depth of $h = 20\\,\\mathrm{m}$ in still water, the pressure is $196\\,000\\,\\mathrm{Pa}$ higher than at the surface.',
  }],
  'nhiet-va-nhiet-do': [false, {
    vi: 'Đun $1\\,\\mathrm{kg}$ nước đá từ $-10\\,^\\circ\\mathrm{C}$ đến khi tan hết cần $355\\,\\mathrm{kJ}$, và nhiệt độ đứng yên ở $0\\,^\\circ\\mathrm{C}$ trong suốt quá trình đó.',
    en: 'Heating $1\\,\\mathrm{kg}$ of ice from $-10\\,^\\circ\\mathrm{C}$ until it is fully melted takes $355\\,\\mathrm{kJ}$, and the temperature stays at $0\\,^\\circ\\mathrm{C}$ throughout.',
  }],
  'mach-dien-noi-tiep-song-song': [true, {
    vi: 'Hai điện trở $60\\,\\Omega$ mắc song song có điện trở tương đương $30\\,\\Omega$.',
    en: 'Two $60\\,\\Omega$ resistors connected in parallel have an equivalent resistance of $30\\,\\Omega$.',
  }],
  'thau-kinh-va-mat': [false, {
    vi: 'Với thấu kính hội tụ $f = 10\\,\\mathrm{cm}$, vật đặt cách thấu kính $5\\,\\mathrm{cm}$ cho ảnh thật, ngược chiều và lớn hơn vật.',
    en: 'For a converging lens with $f = 10\\,\\mathrm{cm}$, an object placed $5\\,\\mathrm{cm}$ from the lens gives a real, inverted image larger than the object.',
  }],
  'song-va-am-thanh': [true, {
    vi: 'Âm có tần số $1000\\,\\mathrm{Hz}$ truyền trong không khí có bước sóng khoảng $0.34\\,\\mathrm{m}$.',
    en: 'A sound of frequency $1000\\,\\mathrm{Hz}$ travelling in air has a wavelength of about $0.34\\,\\mathrm{m}$.',
  }],
  'chat-khi-va-nhiet-dong-luc': [false, {
    vi: 'Ở thể tích không đổi, nếu nhiệt độ khí lí tưởng tăng từ $27\\,^\\circ\\mathrm{C}$ lên $54\\,^\\circ\\mathrm{C}$ thì áp suất cũng tăng gấp đôi.',
    en: 'At constant volume, if the temperature of an ideal gas rises from $27\\,^\\circ\\mathrm{C}$ to $54\\,^\\circ\\mathrm{C}$, its pressure doubles.',
  }],
  'song-dien-tu-va-quang-pho': [true, {
    vi: 'Tia X có bước sóng nằm trong khoảng $10^{-11}\\,\\mathrm{m}$ đến $10^{-8}\\,\\mathrm{m}$, nên mọi tia X đều có tần số cao hơn ánh sáng tím.',
    en: 'X-rays have wavelengths between $10^{-11}\\,\\mathrm{m}$ and $10^{-8}\\,\\mathrm{m}$, so every X-ray has a higher frequency than violet light.',
  }],
  'hat-nhan-va-phong-xa': [false, {
    vi: 'Sau $4$ chu kì bán rã, mẫu phóng xạ còn lại khoảng $25\\%$ số hạt nhân ban đầu.',
    en: 'After $4$ half-lives, a radioactive sample retains about $25\\%$ of its original nuclei.',
  }],
  'phan-ung-hoa-hoc': [false, {
    vi: 'Khi cân bằng phương trình, có thể đổi chỉ số dưới để $\\mathrm{H_2O}$ thành $\\mathrm{H_2O_2}$ khi cần cho hai vế bằng nhau.',
    en: 'When balancing an equation, you may change a subscript, turning $\\mathrm{H_2O}$ into $\\mathrm{H_2O_2}$ if that makes both sides equal.',
  }],
  'mol-va-tinh-toan-hoa-hoc': [true, {
    vi: 'Ở điều kiện tiêu chuẩn, $2.24\\,\\mathrm{L}$ khí bất kì chứa $0.1\\,\\mathrm{mol}$ phân tử.',
    en: 'At standard conditions, $2.24\\,\\mathrm{L}$ of any gas contains $0.1\\,\\mathrm{mol}$ of molecules.',
  }],
  'oxi-khong-khi-su-chay': [true, {
    vi: 'Nếu cắt được hết chất cháy, đám cháy tắt dù vẫn còn đủ oxi và nhiệt độ vẫn cao.',
    en: 'If all the fuel is cut off, the fire goes out even though there is still enough oxygen and the temperature is high.',
  }],
  'nuoc-va-dung-dich': [false, {
    vi: 'Ở $20\\,^\\circ\\mathrm{C}$, $100\\,\\mathrm{g}$ nước hòa tan được tối đa khoảng $50\\,\\mathrm{g}$ NaCl.',
    en: 'At $20\\,^\\circ\\mathrm{C}$, $100\\,\\mathrm{g}$ of water dissolves at most about $50\\,\\mathrm{g}$ of NaCl.',
  }],
  'hidrocacbon-va-nhien-lieu': [true, {
    vi: 'Với mọi ankan $\\mathrm{C_nH_{2n+2}}$ có $n \\geq 1$, đốt cháy hoàn toàn $1\\,\\mathrm{kg}$ nhiên liệu thải ra ít hơn $3.15\\,\\mathrm{kg}$ $\\mathrm{CO_2}$.',
    en: 'For every alkane $\\mathrm{C_nH_{2n+2}}$ with $n \\geq 1$, complete combustion of $1\\,\\mathrm{kg}$ of fuel releases less than $3.15\\,\\mathrm{kg}$ of $\\mathrm{CO_2}$.',
  }],
  'toc-do-phan-ung-va-can-bang': [false, {
    vi: 'Chất xúc tác làm tăng hằng số cân bằng $K$, nên hiệu suất của phản ứng thuận nghịch cao hơn.',
    en: 'A catalyst raises the equilibrium constant $K$, so the yield of a reversible reaction is higher.',
  }],
  'oxi-hoa-khu-va-pin-dien': [false, {
    vi: 'Trong điện phân, anot là cực âm và là nơi xảy ra quá trình khử.',
    en: 'In electrolysis the anode is the negative electrode and is where reduction happens.',
  }],
  'ancol-axit-este': [true, {
    vi: 'Trong cân bằng este hóa của $1$ mol axit axetic với $1$ mol etanol, khoảng một phần ba lượng axit còn lại khi đạt cân bằng.',
    en: 'In the esterification of $1$ mol of acetic acid with $1$ mol of ethanol, about one third of the acid is left at equilibrium.',
  }],
  'polime-va-vat-lieu': [false, {
    vi: 'Cao su được lưu hóa bằng cách cắt ngắn các mạch polime để cao su mềm hơn.',
    en: 'Rubber is vulcanised by cutting the polymer chains short so that the rubber becomes softer.',
  }],
  'phan-tu-cua-su-song': [true, {
    vi: 'Nối hai glucôzơ thành mantôzơ làm mất một phân tử nước, nên khối lượng mantôzơ là $2 \\times 180 - 18 = 342\\,\\mathrm{g/mol}$.',
    en: 'Joining two glucose units into maltose releases one water molecule, so maltose has a mass of $2 \\times 180 - 18 = 342\\,\\mathrm{g/mol}$.',
  }],
  'van-chuyen-qua-mang': [false, {
    vi: 'Trong dung dịch NaCl $0.9\\,\\%$, hồng cầu phồng lên vì bên trong tế bào đặc hơn dung dịch.',
    en: 'In $0.9\\,\\%$ NaCl, red cells swell because the inside of the cell is more concentrated than the solution.',
  }],
  'enzim-va-atp': [true, {
    vi: 'Theo phương trình Michaelis–Menten với $K_m = 2\\,\\mathrm{mM}$, khi $[S] = 2\\,\\mathrm{mM}$ enzim đạt đúng một nửa tốc độ tối đa.',
    en: 'In the Michaelis–Menten equation with $K_m = 2\\,\\mathrm{mM}$, at $[S] = 2\\,\\mathrm{mM}$ the enzyme reaches exactly half its maximum rate.',
  }],
  'quang-hop': [false, {
    vi: 'Theo mô hình $A = 30I/(I + 200) - 2$, khi không có ánh sáng ($I = 0$) lá có tốc độ quang hợp ròng dương bằng $2$.',
    en: 'In the model $A = 30I/(I + 200) - 2$, with no light ($I = 0$) the leaf has a positive net photosynthesis rate of $2$.',
  }],
  'ho-hap-te-bao': [true, {
    vi: 'Khi tỉ lệ hiếu khí là $100\\,\\%$, mô hình cho khoảng $31$ ATP mỗi glucôzơ.',
    en: 'When the aerobic share is $100\\,\\%$, the model gives about $31$ ATP per glucose.',
  }],
  'phan-bao': [false, {
    vi: 'Sau $3$ lần nguyên phân liên tiếp từ một tế bào, số tế bào con là $6$.',
    en: 'After $3$ successive rounds of mitosis from one cell, there are $6$ daughter cells.',
  }],
  'gen-protein-va-dot-bien': [true, {
    vi: 'Một đoạn mARN gồm $12$ bazơ tính từ bộ ba AUG, kể cả bộ ba kết thúc ở cuối, mã hóa $3$ axit amin.',
    en: 'An mRNA stretch of $12$ bases counted from the AUG codon, including the final stop codon, codes for $3$ amino acids.',
  }],
  'thuc-vat-nuoc-va-khoang': [false, {
    vi: 'Theo mô hình, không khí càng khô thì $\\mathrm{VPD}$ càng nhỏ và lá thoát hơi nước càng ít.',
    en: 'In the model, drier air gives a smaller $\\mathrm{VPD}$, and the leaf loses less water.',
  }],
  'tieu-hoa-va-dinh-duong': [true, {
    vi: 'Theo hệ số làm tròn trên nhãn ($4$, $4$, $9$), $25\\,\\mathrm{g}$ gluxit và $10\\,\\mathrm{g}$ lipit cho $190\\,\\mathrm{kcal}$.',
    en: 'With the label factors ($4$, $4$, $9$), $25\\,\\mathrm{g}$ of carbohydrate and $10\\,\\mathrm{g}$ of lipid give $190\\,\\mathrm{kcal}$.',
  }],
  'tuan-hoan-va-ho-hap': [false, {
    vi: 'Với nhịp tim $75$ nhịp mỗi phút và $70\\,\\mathrm{mL}$ mỗi nhịp, lưu lượng tim là $7.5\\,\\text{L/phút}$.',
    en: 'With a heart rate of $75$ beats per minute and $70\\,\\mathrm{mL}$ per beat, cardiac output is $7.5\\,\\text{L/min}$.',
  }],
  'than-kinh-va-giac-quan': [true, {
    vi: 'Với sợi có bao miêlin dẫn xung $100\\,\\mathrm{m/s}$, xung đi hết $1\\,\\mathrm{m}$ trong khoảng $10\\,\\mathrm{ms}$.',
    en: 'In a myelinated fibre conducting at $100\\,\\mathrm{m/s}$, an impulse crosses $1\\,\\mathrm{m}$ in about $10\\,\\mathrm{ms}$.',
  }],
  'vi-sinh-vat-va-mien-dich': [false, {
    vi: 'Một vi khuẩn phân đôi mỗi $20$ phút, sau $1$ giờ có $6$ con.',
    en: 'One bacterium that divides every $20$ minutes has $6$ cells after $1$ hour.',
  }],
  'tien-hoa': [true, {
    vi: 'Với $q_0 = 0.5$, sau $4$ thế hệ tần số alen lặn gây chết là khoảng $0.167$.',
    en: 'With $q_0 = 0.5$, the lethal recessive frequency after $4$ generations is about $0.167$.',
  }],
  'he-sinh-thai': [false, {
    vi: 'Nếu hiệu suất truyền là $20\\%$, năng lượng ở bậc $4$ của chuỗi bắt đầu từ $10\\,000\\,\\mathrm{kcal}$ ở cỏ chỉ còn $10\\,\\mathrm{kcal}$.',
    en: 'If transfer efficiency is $20\\%$, the energy at level $4$ of a chain starting with $10\\,000\\,\\mathrm{kcal}$ of grass is only $10\\,\\mathrm{kcal}$.',
  }],
  'phan-tram-va-ti-le': [false, {
    vi: 'Giảm $25\\%$ rồi tăng $25\\%$ thì giá cuối bằng đúng giá gốc.',
    en: 'A cut of $25\\%$ followed by a rise of $25\\%$ returns the price exactly to its original value.',
  }],
  'ham-so-bac-nhat-va-do-thi': [true, {
    vi: 'Đường $y = 12 + 15x$ cắt trục tung tại điểm có tung độ $12$.',
    en: 'The line $y = 12 + 15x$ crosses the vertical axis at the point with height $12$.',
  }],
  'dinh-ly-pytago': [false, {
    vi: 'Tam giác có ba cạnh $6$, $8$, $9$ là tam giác vuông, vì $6^2 + 8^2$ bằng bình phương cạnh dài nhất.',
    en: 'A triangle with sides $6$, $8$, $9$ is right-angled, because $6^2 + 8^2$ equals the square of its longest side.',
  }],
  'ti-so-luong-giac': [true, {
    vi: 'Với góc nhọn $\\alpha = 60^\\circ$, tỉ số cạnh đối chia cạnh kề của tam giác vuông bằng $\\sqrt{3}$.',
    en: 'For an acute angle $\\alpha = 60^\\circ$, the opposite side divided by the adjacent side of a right triangle equals $\\sqrt{3}$.',
  }],
  'phong-to-dien-tich-the-tich': [true, {
    vi: 'Bánh pizza đường kính $40$ cm có diện tích gấp $4$ lần bánh $20$ cm.',
    en: 'A pizza $40$ cm across has $4$ times the area of a $20$ cm pizza.',
  }],
  'duong-tron-va-so-pi': [false, {
    vi: 'Đường tròn có chu vi $10$ cm thì đường kính dài $10\\pi$ cm.',
    en: 'A circle with circumference $10$ cm has a diameter of $10\\pi$ cm.',
  }],
  'luy-thua-logarit-lai-kep': [true, {
    vi: 'Gửi $50$ triệu đồng với lãi kép $4\\%$ mỗi năm, sau $1$ năm được $52$ triệu đồng.',
    en: '$50$ million VND at $4\\%$ compound interest a year becomes $52$ million VND after $1$ year.',
  }],
  'trung-binh-va-trung-vi': [false, {
    vi: 'Dãy $1, 2, 3, 50$ có trung vị là $3$, còn trung bình là $14$.',
    en: 'The list $1, 2, 3, 50$ has median $3$ and mean $14$.',
  }],
  'chuyen-dong-nem': [true, {
    vi: 'Ném xiên với $v=10\\,\\mathrm{m/s}$, bỏ qua sức cản: góc $30^\\circ$ và góc $60^\\circ$ cho cùng tầm xa, khoảng $8.84\\,\\mathrm{m}$.',
    en: 'Thrown at $v=10\\,\\mathrm{m/s}$ with no drag, launch angles $30^\\circ$ and $60^\\circ$ give the same range, about $8.84\\,\\mathrm{m}$.',
  }],
  'dong-luong-va-va-cham': [false, {
    vi: 'Trong va chạm mềm, hai xe dính nhau, nên động năng của hệ sau va chạm bằng động năng trước va chạm.',
    en: 'In a soft collision where two cars lock together, the system kinetic energy after the collision equals that before it.',
  }],
  'don-bay-va-momen': [true, {
    vi: 'Tải $600\\,\\mathrm{N}$ đặt cách trục $0.5\\,\\mathrm{m}$ được cân bằng bởi lực $300\\,\\mathrm{N}$ đặt cách trục $1\\,\\mathrm{m}$ trên cùng một thanh nhẹ.',
    en: 'A $600\\,\\mathrm{N}$ load placed $0.5\\,\\mathrm{m}$ from the pivot is balanced by a $300\\,\\mathrm{N}$ force placed $1\\,\\mathrm{m}$ from the pivot on the same light bar.',
  }],
  'truyen-nhiet': [false, {
    vi: 'Với cùng một tấm xốp, nếu chiều dày tăng từ $5\\,\\mathrm{cm}$ lên $10\\,\\mathrm{cm}$ thì công suất nhiệt truyền qua tăng gấp đôi.',
    en: 'For the same foam sheet, if its thickness rises from $5\\,\\mathrm{cm}$ to $10\\,\\mathrm{cm}$, the heat power passing through doubles.',
  }],
  'tinh-dien-va-tu-dien': [true, {
    vi: 'Nếu hai điện tích $1\\,\\mu\\mathrm{C}$ đẩy nhau với lực $0.899\\,\\mathrm{N}$ ở khoảng cách $10\\,\\mathrm{cm}$, thì ở $20\\,\\mathrm{cm}$ lực chỉ còn khoảng $0.225\\,\\mathrm{N}$.',
    en: 'If two $1\\,\\mu\\mathrm{C}$ charges repel with $0.899\\,\\mathrm{N}$ at $10\\,\\mathrm{cm}$, at $20\\,\\mathrm{cm}$ the force is only about $0.225\\,\\mathrm{N}$.',
  }],
  'dien-xoay-chieu-va-bien-ap': [false, {
    vi: 'Máy biến áp lí tưởng nâng điện áp từ $10\\,\\mathrm{kV}$ lên $20\\,\\mathrm{kV}$ thì công suất đầu ra gấp đôi công suất đầu vào.',
    en: 'An ideal transformer that raises the voltage from $10\\,\\mathrm{kV}$ to $20\\,\\mathrm{kV}$ delivers output power twice the input power.',
  }],
  'hinh-dang-phan-tu-va-lien-ket-hidro': [false, {
    vi: 'Liên kết hiđro nằm bên trong phân tử nước và mạnh hơn liên kết cộng hóa trị $\\mathrm{O{-}H}$.',
    en: 'The hydrogen bond lies inside the water molecule and is stronger than the covalent $\\mathrm{O{-}H}$ bond.',
  }],
  'nhiet-phan-ung': [true, {
    vi: 'Theo mô hình trong bài, đốt cháy $32\\,\\mathrm{g}$ metan tỏa khoảng $1780\\,\\mathrm{kJ}$.',
    en: 'In the lesson model, burning $32\\,\\mathrm{g}$ of methane releases about $1780\\,\\mathrm{kJ}$.',
  }],
  'tach-chat': [true, {
    vi: 'Với $K = 3$, chiết hai lần, mỗi lần bằng thể tích nước, còn lại $6.25\\%$; con số này thấp hơn $14.29\\%$ của một lần chiết với dung môi gấp đôi.',
    en: 'With $K = 3$, two extractions each equal to the water volume leave $6.25\\%$, which is less than the $14.29\\%$ left by one extraction with twice the solvent.',
  }],
  'nuoc-cung-da-voi-hang-dong': [false, {
    vi: 'Đun $100\\,\\mathrm{L}$ nước có độ cứng tạm thời $200\\,\\mathrm{mg/L}$ luôn để lại đúng $25\\,\\mathrm{g}$ cặn.',
    en: 'Boiling $100\\,\\mathrm{L}$ of water with temporary hardness of $200\\,\\mathrm{mg/L}$ always leaves exactly $25\\,\\mathrm{g}$ of scale.',
  }],
  'sat-thep-va-su-gi': [true, {
    vi: 'Nếu quặng chứa $60\\%$ $\\mathrm{Fe_2O_3}$ và thu hồi hết sắt, mỗi tấn quặng cho khoảng $420\\,\\mathrm{kg}$ sắt.',
    en: 'If the ore contains $60\\%$ $\\mathrm{Fe_2O_3}$ and all the iron is recovered, each tonne of ore gives about $420\\,\\mathrm{kg}$ of iron.',
  }],
  'xa-phong-va-chat-giat-rua': [false, {
    vi: 'Theo công thức trong bài, $1\\,\\mathrm{kg}$ tristearin cần khoảng $120\\,\\mathrm{g}$ NaOH.',
    en: 'By the formula in this lesson, $1\\,\\mathrm{kg}$ of tristearin needs about $120\\,\\mathrm{g}$ of NaOH.',
  }],
  'nhom-mau-va-di-truyen-lien-ket-gioi-tinh': [true, {
    vi: 'Hai bố mẹ đều nhóm máu AB không thể sinh con nhóm O, vì mỗi người chỉ truyền $I^A$ hoặc $I^B$ và không có alen $i$.',
    en: 'Two parents who are both group AB cannot have a group O child, because each passes on $I^A$ or $I^B$ and carries no $i$ allele.',
  }],
  'cay-lon-len-ra-hoa': [false, {
    vi: 'Theo mô hình, ở $30\\,\\mathrm{°C}$ cây chín sau $25$ ngày.',
    en: 'In the model, at $30\\,\\mathrm{°C}$ the plant ripens after $25$ days.',
  }],
  'than-va-can-bang-nuoc': [true, {
    vi: 'Nếu GFR là $60\\,\\mathrm{mL/min}$ suốt $24$ giờ, lượng dịch lọc khoảng $86\\,\\mathrm{L}$ mỗi ngày.',
    en: 'If GFR stays at $60\\,\\mathrm{mL/min}$ for $24$ hours, the filtrate is about $86\\,\\mathrm{L}$ a day.',
  }],
  'hoocmon-va-duong-huyet': [false, {
    vi: 'Với đường huyết $12\\,\\mathrm{mmol/L}$ và $5\\,\\mathrm{L}$ máu, lượng đường trong máu khoảng $12\\,\\mathrm{g}$.',
    en: 'With blood sugar of $12\\,\\mathrm{mmol/L}$ and $5\\,\\mathrm{L}$ of blood, the sugar in the blood is about $12\\,\\mathrm{g}$.',
  }],
  'sinh-san-nguoi': [true, {
    vi: 'Theo mô hình với $20\\,\\%$ mỗi chu kì, khả năng cộng dồn sau $2$ chu kì là $36\\,\\%$.',
    en: 'In the model with $20\\,\\%$ per cycle, the cumulative chance after $2$ cycles is $36\\,\\%$.',
  }],
  'co-xuong-va-van-dong': [false, {
    vi: 'Với vật $5\\,\\mathrm{kg}$, $L = 35\\,\\mathrm{cm}$ và $d = 7\\,\\mathrm{cm}$, lực cơ khoảng $300\\,\\mathrm{N}$.',
    en: 'With a $5\\,\\mathrm{kg}$ load, $L = 35\\,\\mathrm{cm}$ and $d = 7\\,\\mathrm{cm}$, the muscle force is about $300\\,\\mathrm{N}$.',
  }],
  'chuoi-fourier': [true, {
    vi: 'Tổng $10$ số hạng đầu $S_{10}(\\frac{\\pi}{2}) \\approx 0.9682$ nhỏ hơn $1$, nên tại điểm giữa đỉnh phẳng tổng riêng vẫn nằm dưới mức $1$.',
    en: 'The sum of the first $10$ terms, $S_{10}(\\frac{\\pi}{2}) \\approx 0.9682$, is below $1$, so at the middle of the flat top the partial sum still sits under the level $1$.',
  }],
  'xich-markov': [false, {
    vi: 'Hôm nay nắng thì xác suất nắng sau $2$ ngày bằng $0.8$, vì xác suất nắng giữ nguyên $0.8$ qua mỗi ngày.',
    en: 'If today is sunny, the chance of sun after $2$ days is $0.8$, because the chance of sun stays at $0.8$ each day.',
  }],
  'mat-ma-khoa-cong-khai': [true, {
    vi: 'Với $n = 33$ và $e = 3$, tin $m = 4$ được mã thành $c = 31$, vì $4^{3} = 64 = 33 + 31$.',
    en: 'With $n = 33$ and $e = 3$, the message $m = 4$ is encoded as $c = 31$, because $4^{3} = 64 = 33 + 31$.',
  }],
  'entropy-va-thong-tin': [false, {
    vi: 'Đồng xu có xác suất ngửa $0.9$ có entropy lớn hơn đồng xu cân, vì đồng xu lệch luôn cho nhiều thông tin hơn mỗi lần tung.',
    en: 'A coin with heads probability $0.9$ has larger entropy than a fair coin, because a biased coin always gives more information per toss.',
  }],
  'chuyen-dong-tron-va-ve-tinh': [false, {
    vi: 'Vệ tinh ở độ cao $400\\,\\mathrm{km}$ bay với vận tốc khoảng $7.67\\,\\mathrm{km/s}$ thì một vòng quanh Trái Đất mất khoảng $60$ phút.',
    en: 'A satellite at $400\\,\\mathrm{km}$ moving at about $7.67\\,\\mathrm{km/s}$ takes about $60$ minutes for one lap of the Earth.',
  }],
  'vi-sao-may-bay-bay-duoc': [true, {
    vi: 'Với cùng cánh $S = 120\\,\\mathrm{m^2}$ và cùng hệ số $C = 1.5$, máy bay ở $140\\,\\mathrm{m/s}$ có lực nâng gấp bốn lần ở $70\\,\\mathrm{m/s}$.',
    en: 'With the same wing $S = 120\\,\\mathrm{m^2}$ and the same coefficient $C = 1.5$, an aircraft at $140\\,\\mathrm{m/s}$ has four times the lift it has at $70\\,\\mathrm{m/s}$.',
  }],
  'tan-sac-va-mau-sac': [false, {
    vi: 'Thủy tinh có chiết suất lớn hơn với ánh sáng đỏ, nên tia đỏ bị lệch nhiều hơn tia tím khi đi qua lăng kính.',
    en: 'Glass has a larger refractive index for red light, so the red ray bends more than the violet ray through a prism.',
  }],
  'dao-dong-va-cong-huong': [true, {
    vi: 'Con lắc đơn dài $1\\,\\mathrm{m}$ có chu kì khoảng $2\\,\\mathrm{s}$, và khi thay quả nặng bằng quả nặng khác khối lượng thì chu kì này không đổi.',
    en: 'A simple pendulum $1\\,\\mathrm{m}$ long has a period of about $2\\,\\mathrm{s}$, and replacing the bob with one of a different mass leaves this period unchanged.',
  }],
  'dong-co-nhiet-va-tu-lanh': [false, {
    vi: 'Với nguồn nóng $600\\,\\mathrm{K}$ và nguồn lạnh $300\\,\\mathrm{K}$, một động cơ có hiệu suất $60\\%$ là khả thi về nguyên tắc.',
    en: 'With a hot source at $600\\,\\mathrm{K}$ and a cold source at $300\\,\\mathrm{K}$, an engine with $60\\%$ efficiency is possible in principle.',
  }],
  'thuyet-tuong-doi-hep': [true, {
    vi: 'Ở tốc độ $0.1c$, hệ số $\\gamma$ xấp xỉ $1.005$, nên hiệu ứng giãn thời gian nhỏ nhưng vẫn khác không.',
    en: 'At a speed of $0.1c$, the factor $\\gamma$ is about $1.005$, so the time-dilation effect is small but not zero.',
  }],
  'clo-iot-va-halogen': [false, {
    vi: 'Ở $\\mathrm{pH} = 8.5$, khoảng $50\\%$ clo tự do ở dạng $\\mathrm{HOCl}$.',
    en: 'At $\\mathrm{pH} = 8.5$, about $50\\%$ of the free chlorine is $\\mathrm{HOCl}$.',
  }],
  'luu-huynh-va-mua-axit': [true, {
    vi: 'Nước mưa sạch có $\\mathrm{pH}$ khoảng $5.6$ vì hòa tan $\\mathrm{CO_2}$ trong không khí, nên vẫn thấp hơn $7$.',
    en: 'Clean rain has $\\mathrm{pH}$ about $5.6$ because it dissolves $\\mathrm{CO_2}$ from air, so it is still below $7$.',
  }],
  'thuy-tinh-gom-xi-mang': [false, {
    vi: 'Nung $100\\,\\mathrm{kg}$ đá vôi nguyên chất thải tối đa $100\\,\\mathrm{kg}$ $\\mathrm{CO_2}$.',
    en: 'Heating $100\\,\\mathrm{kg}$ of pure limestone releases at most $100\\,\\mathrm{kg}$ of $\\mathrm{CO_2}$.',
  }],
  'dong-phan': [true, {
    vi: 'Ankan $\\mathrm{C_4H_{10}}$ có $2$ đồng phân cấu tạo, còn $\\mathrm{C_3H_8}$ chỉ có $1$.',
    en: 'The alkane $\\mathrm{C_4H_{10}}$ has $2$ structural isomers, while $\\mathrm{C_3H_8}$ has only $1$.',
  }],
  'chuan-do-va-dung-dich-dem': [false, {
    vi: 'Dung dịch đệm giữ $\\mathrm{pH}$ không đổi tuyệt đối dù thêm bao nhiêu axit hoặc bazơ.',
    en: 'A buffer keeps its $\\mathrm{pH}$ exactly constant however much acid or base is added.',
  }],
  'nito-amoniac-phan-bon': [false, {
    vi: 'Bao phân $50\\,\\mathrm{kg}$ ghi 16-16-8 chứa $16\\,\\mathrm{kg}$ $\\mathrm{P_2O_5}$.',
    en: 'A $50\\,\\mathrm{kg}$ bag labelled 16-16-8 contains $16\\,\\mathrm{kg}$ of $\\mathrm{P_2O_5}$.',
  }],
  'dieu-hoa-gen': [false, {
    vi: 'Với mô hình $A = 100x^2/(1+x^2)$, khi $x = 3$ thì mức bật $A$ đạt khoảng $96\\%$.',
    en: 'With the model $A = 100x^2/(1+x^2)$, when $x = 3$ the activity $A$ reaches about $96\\%$.',
  }],
  'cong-nghe-gen': [true, {
    vi: 'Với hiệu suất $E = 50$, số bản sau $30$ chu kì PCR từ một phân tử là $1.5^{30} \\approx 1.9 \\times 10^5$.',
    en: 'With efficiency $E = 50$, the number of copies after $30$ PCR cycles from one molecule is $1.5^{30} \\approx 1.9 \\times 10^5$.',
  }],
  'ung-thu': [false, {
    vi: 'Theo mô hình $R(t) = (t/40)^6$, tỉ lệ ở tuổi $50$ so với tuổi $40$ là khoảng $10$ lần.',
    en: 'In the model $R(t) = (t/40)^6$, the rate at age $50$ compared with age $40$ is about $10$ times.',
  }],
  'cay-phat-sinh-su-song': [true, {
    vi: 'Nếu hai nhánh ADN ti thể khác nhau $6\\%$ các vị trí, công thức $T = d/2$ cho thời gian tách khoảng $3$ triệu năm.',
    en: 'If two mitochondrial DNA lineages differ at $6\\%$ of sites, the formula $T = d/2$ gives a split about $3$ million years ago.',
  }],
  'chu-trinh-cacbon-va-nito': [false, {
    vi: 'Mỗi $1$ ppm mức tăng $\\mathrm{CO_2}$ tương ứng với khoảng $4.2$ tỉ tấn C ở lại khí quyển.',
    en: 'Each $1$ ppm rise in $\\mathrm{CO_2}$ corresponds to about $4.2$ billion tonnes of C staying in the air.',
  }],
  'da-dang-sinh-hoc': [true, {
    vi: 'Với $z = 0.25$, nếu còn $25\\%$ diện tích rừng thì mô hình cho khoảng $71\\%$ số loài còn lại.',
    en: 'With $z = 0.25$, if $25\\%$ of the forest area remains, the model gives about $71\\%$ of species remaining.',
  }],
};
