# Handoff: ảnh minh họa cho 48 bài mới

**Trạng thái:** 48 bài (mỗi môn 12, gồm hai đợt) chưa có ảnh. File này chỉ là yêu cầu mô tả; chưa tạo ảnh nào.

## Yêu cầu chung

- **File:** `web/static/assets/img/lessons/<slug>.webp`, 640 × 640, WebP chất lượng 82. Đặt đúng tên là trang tự hiện ảnh, không phải sửa code.
- **Phong cách:** giống các ảnh đang có (`te-bao.webp`, `adn-di-truyen.webp`, `axit-bazo-muoi.webp`): 3D tinh tế, thủy tinh, kim loại xước, gốm mờ, ánh sáng studio dịu, nền kem ấm trơn. Một vật chính ở giữa, tối đa bốn vật phụ.
- **Prompt = "Prompt" của bài + nguyên văn hằng `STYLE`** trong `scripts/gen-images.mjs`. `STYLE` đã cấm chữ, số, logo, mặt hoạt hình.
- **Script hiện chỉ gửi tên bài và tóm tắt**, chưa đọc file này. Người tạo ảnh phải đưa prompt dưới đây vào.
- **Ảnh hiển thị nhỏ** trên thẻ bài học: vật chính phải nhận ra được ở cỡ 160 px.
- **Duyệt từng ảnh** theo dòng "Phải đúng". Sai một ý là tạo lại. Loại ảnh có chữ, số hoặc ký hiệu giả.

# Đợt 1

## Toán

### `phan-tram-va-ti-le`: Phần trăm và tỉ lệ
- **Ảnh:** ba cột gốm: cột gốc cao nhất, cột sau khi giảm thấp nhất, cột sau khi tăng lại vẫn thấp hơn gốc.
- **Prompt:** Three square ceramic columns on a wooden base: the left one tall, the middle one clearly shorter, the right one between the two, just a little shorter than the left.
- **Phải đúng:** cột phải thấp hơn cột trái một chút; cột giữa thấp nhất.

### `ham-so-bac-nhat-va-do-thi`: Hàm số bậc nhất và đồ thị
- **Ảnh:** sáu cột kính cao dần đều trên khối đế bằng nhau, thanh đồng thẳng đặt lên các đỉnh, cạnh đó là mô hình taxi kim loại nhỏ.
- **Prompt:** A row of six slim glass columns whose tops rise by equal steps, with a straight brass rod resting along the tops; every column stands on the same small terracotta base block. A small brushed-metal model taxi beside them.
- **Phải đúng:** bậc tăng đều nhau; thanh đồng thẳng; khối đế bằng nhau.

### `dinh-ly-pytago`: Định lý Pytago
- **Ảnh:** tam giác vuông bằng đồng, mỗi cạnh gắn một khay ô vuông chứa khối nhỏ.
- **Prompt:** A right triangle in brushed brass lying flat, sides in the ratio 3 to 4 to 5, with a tray of small cubes attached to each side: a 3 by 3 tray, a 4 by 4 tray and a 5 by 5 tray.
- **Phải đúng:** góc vuông thật; khay có đúng 9, 16 và 25 khối.

### `ti-so-luong-giac`: Sin, cos, tan trong tam giác vuông
- **Ảnh:** mô hình cây trên đất phẳng, ống ngắm nghiêng lên ngọn, sợi chỉ căng nối hai chỗ.
- **Prompt:** A model tree on flat ground, a small brass sighting tube on a tripod some distance away tilted up toward the treetop, a taut thread running from the tube to the top of the tree.
- **Phải đúng:** sợi chỉ thẳng từ ống ngắm tới ngọn cây; mặt đất phẳng, cây thẳng đứng.

### `phong-to-dien-tich-the-tich`: Diện tích, thể tích và tỉ lệ phóng to
- **Ảnh:** hai chiếc pizza nhìn từ trên xuống; phụ là khối lập phương nhỏ và khối gấp đôi cạnh ghép từ khối nhỏ.
- **Prompt:** Two round pizzas seen from above on wooden boards, the right one one and a half times as wide as the left; beside them a small cube and a cube twice as wide made of eight small cubes.
- **Phải đúng:** đường kính gấp rưỡi, cùng độ dày; khối lớn gồm đúng 8 khối nhỏ.

### `duong-tron-va-so-pi`: Đường tròn và số π
- **Ảnh:** vòng đồng có lục giác nằm khít bên trong; phụ là bánh xe gốm với dải ruy băng trải ra từ vành.
- **Prompt:** A brass hoop lying flat with a copper hexagon fitted inside it, corners touching the hoop; next to it a ceramic wheel with a ribbon unrolled from its rim, a little longer than three wheel widths.
- **Phải đúng:** lục giác đều, sáu đỉnh chạm vòng; dải ruy băng dài hơn 3 lần đường kính một chút.

### `luy-thua-logarit-lai-kep`: Lũy thừa, logarit và lãi kép
- **Ảnh:** mười hai chồng xu cao dần theo đường cong, phần dưới bạc là vốn, phần trên vàng là lãi.
- **Prompt:** A row of twelve coin stacks rising in a smooth curve, the last about twice the first; in each stack the bottom part is silver and equal in height, the top part gold and growing.
- **Phải đúng:** phần bạc bằng nhau; phần vàng tăng nhanh dần; đồng xu trơn.

### `trung-binh-va-trung-vi`: Trung bình, trung vị và ngoại lệ
- **Ảnh:** chín cột thấp bằng nhau và một cột rất cao, tấm kính nằm ngang ở mức trung bình.
- **Prompt:** Ten ceramic columns in a row, nine equally short and one very tall, a thin glass sheet resting level at about twice the short height.
- **Phải đúng:** đúng 9 cột thấp và 1 cột cao; tấm kính nằm ngang, cao hơn 9 cột thấp.

## Vật lý

### `chuyen-dong-nem`: Chuyển động ném
- **Ảnh:** quả bóng ném ngang và quả bóng thả rơi, chụp nhiều vị trí cách đều thời gian.
- **Prompt:** A strobe-style view of a white ball thrown sideways from a wooden table edge and an identical ball dropped straight down, each shown as five translucent copies at equal time steps, matching pairs at the same height.
- **Phải đúng:** từng cặp bóng ngang hàng nhau; khoảng cách dọc tăng dần; khoảng cách ngang đều.

### `dong-luong-va-va-cham`: Động lượng và va chạm
- **Ảnh:** hai xe trượt trên ray, một nhỏ một lớn, dính vào nhau sau va chạm.
- **Prompt:** Two gliders on a straight metal air track, a small one and a larger one locked together after a collision, with crumpled soft bumpers between them.
- **Phải đúng:** hai xe dính nhau trên cùng một đường ray; cả hai cục đệm đều móp.

### `don-bay-va-momen`: Đòn bẩy và mômen lực
- **Ảnh:** tấm ván cân bằng trên nêm, khối đá lớn sát nêm, khối nhỏ ở đầu xa.
- **Prompt:** A wooden plank balanced level on a brass wedge, a large stone block close to the wedge on one side and a much smaller block far out on the other side.
- **Phải đúng:** tấm ván nằm ngang; khối nặng gần trục, khối nhẹ ở xa.

### `truyen-nhiet`: Truyền nhiệt: dẫn, đối lưu, bức xạ
- **Ảnh:** phích nước cắt dọc lộ hai lớp thành tráng bạc; phụ là áo len gấp và chiếc thìa trong cốc nóng.
- **Prompt:** A cutaway vacuum flask with a double silvered glass wall and hot tea inside, next to a folded knitted wool sweater and a metal spoon in a steaming cup.
- **Phải đúng:** thành bình có hai lớp và khe trống ở giữa, nối nhau ở miệng.

### `tinh-dien-va-tu-dien`: Tĩnh điện và tụ điện
- **Ảnh:** hai quả cầu nhẹ treo chỉ đẩy nhau ra; phụ là bóng bay hút vụn giấy và hai bản tụ song song.
- **Prompt:** Two light metal-coated balls hanging on threads from one stand and pushed apart, a rubbed balloon lifting small paper scraps, and a pair of parallel metal plates on glass feet.
- **Phải đúng:** hai quả cầu tách ra hai phía bằng nhau; vụn giấy bị hút về bóng; hai bản tụ không chạm nhau.

### `dien-xoay-chieu-va-bien-ap`: Điện xoay chiều và máy biến áp
- **Ảnh:** lõi sắt vuông với một cuộn dây ít vòng to và một cuộn nhiều vòng mảnh; xa phía sau là cột điện.
- **Prompt:** A closed square iron core with a coil of few thick copper turns on one leg and a coil of many thin turns on the other, a small model of transmission pylons behind.
- **Phải đúng:** hai cuộn không nối dây với nhau; lõi sắt khép kín; số vòng khác nhau rõ.

## Hóa học

### `hinh-dang-phan-tu-va-lien-ket-hidro`: Hình dạng phân tử và liên kết hiđro
- **Ảnh:** mô hình một phân tử nước gấp khúc bằng thủy tinh, cạnh ly nước có viên đá nổi.
- **Prompt:** A large glass model of one bent water molecule, one red sphere with two smaller white spheres at an angle slightly wider than a right angle, and a glass of water with a floating ice cube.
- **Phải đúng:** phân tử gấp khúc, không thẳng; đá nổi, phần lớn khối đá chìm dưới nước.

### `nhiet-phan-ung`: Nhiệt phản ứng
- **Ảnh:** ngọn lửa gas xanh đun nồi nhỏ; phía trước là túi sưởi tay cắt mở lộ bột sắt.
- **Prompt:** A clean blue gas flame heating a small steel pot, and in front an air-activated hand warmer pouch cut open to show dark iron powder.
- **Phải đúng:** lửa xanh ở dưới nồi; bột sắt không có lửa.

### `tach-chat`: Tách chất: chưng cất, chiết, sắc ký
- **Ảnh:** phễu chiết hai lớp chất lỏng; phụ là bình chưng cất có ống ngưng và dải giấy sắc ký.
- **Prompt:** A pear-shaped separating funnel on a stand holding two clear layers of liquid, a simple distillation flask with a sloping condenser, and a strip of paper with separated colour bands standing in a little solvent.
- **Phải đúng:** hai lớp chất lỏng phân ranh nằm ngang; ống ngưng dốc xuống bình hứng; vệt màu nằm trên mực dung môi.

### `nuoc-cung-da-voi-hang-dong`: Nước cứng, đá vôi và hang động
- **Ảnh:** ấm đun nước cắt dọc có cặn trắng, cạnh mặt cắt hang đá vôi có nhũ và măng.
- **Prompt:** A cutaway electric kettle with a white mineral crust on the bottom, beside a small cross-section of a limestone cave with stalactites above stalagmites and one hanging drop.
- **Phải đúng:** nhũ trên trần thẳng hàng với măng dưới nền; cặn bám chỗ nước đun.

### `sat-thep-va-su-gi`: Sắt, thép và sự gỉ
- **Ảnh:** quặng sắt nâu đỏ, bánh răng thép sáng, chiếc đinh gỉ một nửa và thìa inox xếp thành hàng.
- **Prompt:** A lump of red-brown iron ore, a bright steel gear, a half-rusted nail, and a shiny stainless spoon in a row on stone.
- **Phải đúng:** gỉ màu nâu đỏ, xốp; thìa inox sáng.

### `xa-phong-va-chat-giat-rua`: Xà phòng và chất giặt rửa
- **Ảnh:** giọt dầu vàng trong nước, xung quanh cắm kín phân tử xà phòng; phía sau là bánh xà phòng.
- **Prompt:** A golden oil droplet in clear water surrounded on all sides by pin-shaped molecules, round glassy heads facing out to the water and thin tails stuck into the oil; a bar of soap behind.
- **Phải đúng:** đầu tròn quay ra nước, đuôi cắm vào dầu ở mọi phía.

## Sinh học

### `nhom-mau-va-di-truyen-lien-ket-gioi-tinh`: Nhóm máu và di truyền liên kết giới tính
- **Ảnh:** bốn mô hình hồng cầu ứng với bốn nhóm máu; phía sau là cặp nhiễm sắc thể X và Y.
- **Prompt:** Four smooth red blood cell models in a row: one with round studs, one with square studs, one with both kinds, one bare; behind them a pair of ceramic chromosomes, one large and one much smaller.
- **Phải đúng:** đủ bốn kiểu bề mặt; hồng cầu lõm hai mặt, không nhân; nhiễm sắc thể Y nhỏ hơn X rõ.

### `cay-lon-len-ra-hoa`: Cây lớn lên, ra hoa và kết quả
- **Ảnh:** cây non trong chậu cong về phía cửa sổ, cạnh cây cùng loài đã có hoa và quả non.
- **Prompt:** A potted young plant bending toward a sunlit window, next to it the same kind of plant upright with an open flower and one small green fruit.
- **Phải đúng:** ngọn cong về phía ánh sáng; hoa và quả cùng một loài.

### `than-va-can-bang-nuoc`: Thận và cân bằng nước
- **Ảnh:** mô hình một quả thận cắt dọc, có mạch máu vào và niệu quản ra.
- **Prompt:** A cutaway ceramic model of one human kidney showing outer cortex, cone-shaped pyramids and a central pelvis leading to a ureter, with a red and a blue vessel entering at the notch.
- **Phải đúng:** mạch máu và niệu quản cùng ở chỗ lõm; các tháp thận hướng đỉnh vào trong.

### `hoocmon-va-duong-huyet`: Hoocmôn và đường huyết
- **Ảnh:** mô hình tuyến tụy với một đảo tụy phóng to; phụ là mạch máu kính chứa tinh thể đường.
- **Prompt:** A model of a pancreas in matte ceramic with one round islet of cells enlarged beside it, a glass blood vessel running past and small white sugar crystals inside the vessel.
- **Phải đúng:** đảo tụy là cụm tế bào tròn trong tuyến tụy; đường nằm trong mạch máu.

### `sinh-san-nguoi`: Sinh sản và phát triển ở người
- **Ảnh:** tế bào trứng lớn trong mờ, vài tinh trùng nhỏ đang tiến tới.
- **Prompt:** A large translucent glass sphere representing an egg cell with a soft outer layer, a few much smaller tadpole-shaped sperm cells approaching from one side.
- **Phải đúng:** trứng lớn hơn đầu tinh trùng rất nhiều; mỗi tinh trùng một đuôi. Không vẽ người.

### `co-xuong-va-van-dong`: Cơ, xương và vận động
- **Ảnh:** mô hình xương cánh tay gập vuông góc, bắp tay đỏ, bàn tay cầm quả tạ.
- **Prompt:** An anatomical model of a human arm bent at a right angle, upper arm bone, two forearm bones, a red biceps attached just past the elbow, a plain dumbbell in the skeletal hand.
- **Phải đúng:** gân bắp tay bám vào cẳng tay sát khuỷu; cẳng tay có hai xương; bàn tay năm ngón.

# Đợt 2

## Toán

### `chuoi-fourier`: Chuỗi Fourier
- **Ảnh:** tấm thép khắc rãnh sóng vuông, phía trên là ba sợi dây đồng uốn hình sin ngày càng ngắn và thấp.
- **Prompt:** A brushed steel plate with a groove shaped like exactly one period of a square wave; above it three separate brass wires bent into smooth sine waves, each with a shorter wavelength and a smaller height than the one before.
- **Phải đúng:** rãnh chỉ một chu kì; ba dây có 1, 3 và 5 chu kì trên cùng chiều dài; biên độ giảm dần.

### `xich-markov`: Xích Markov
- **Ảnh:** hai đĩa gốm, một đựng mặt trời, một đựng đám mây mưa, nối nhau bằng các đường ray cong.
- **Prompt:** Two round ceramic dishes, one holding a small golden sun ornament and one a glass rain cloud, joined by two curved brass tracks in opposite directions; each dish also has a small looping track back to itself.
- **Phải đúng:** đủ bốn đường: hai đường qua lại, hai đường quay về chính nó.

### `mat-ma-khoa-cong-khai`: Mật mã khóa công khai RSA
- **Ảnh:** hàng ổ khóa mở giống nhau, một hộp thép đã khóa và chiếc chìa duy nhất trên đệm.
- **Prompt:** A row of identical open brass padlocks free to take, a closed steel box locked with one of them, and a single distinctive key resting on a velvet cushion.
- **Phải đúng:** nhiều ổ khóa mở giống nhau, đúng một chìa.

### `entropy-va-thong-tin`: Entropy và lượng thông tin
- **Ảnh:** đồng xu đứng trên cạnh ở giữa; một bên hạt đen trắng lộn xộn, một bên xếp hàng gọn.
- **Prompt:** A plain coin balanced on its edge at the centre, on one side a messy scatter of black and white beads, on the other the same kinds of beads sorted into two neat rows.
- **Phải đúng:** hai bên cùng số hạt; một bên lộn xộn, một bên xếp gọn.

## Vật lý

### `chuyen-dong-tron-va-ve-tinh`: Chuyển động tròn và vệ tinh
- **Ảnh:** quả cầu Trái Đất bằng kính, trạm vũ trụ trên vòng sát bề mặt và vệ tinh trên vòng rất xa.
- **Prompt:** A glass globe of the Earth with a thin brass ring close around it, a tiny space station model on the ring and a second small satellite on a much wider ring.
- **Phải đúng:** quỹ đạo đồng tâm với Trái Đất; trạm rất sát bề mặt so với vệ tinh xa.

### `vi-sao-may-bay-bay-duoc`: Vì sao máy bay bay được
- **Ảnh:** mặt cắt cánh trong ống gió, các sợi khói trắng uốn quanh cánh rồi đi xuống.
- **Prompt:** A cutaway aerofoil in a small wind tunnel with thin white smoke lines; the lines curve over and under the wing and leave the trailing edge heading downward.
- **Phải đúng:** mép trước tròn, mép sau nhọn; luồng khói sau cánh đi xuống.

### `tan-sac-va-mau-sac`: Tán sắc và màu sắc
- **Ảnh:** ba vệt sáng đỏ, lục, lam chồng lên nhau trên màn trắng; phụ là lăng kính nhỏ.
- **Prompt:** Three overlapping round spots of red, green and blue light on a matte white screen, next to a small glass prism that casts a thin rainbow.
- **Phải đúng:** đỏ và lục chồng nhau ra vàng, lục và lam ra xanh lơ, đỏ và lam ra hồng cánh sen, giữa là trắng; tím lệch nhiều nhất.

### `dao-dong-va-cong-huong`: Dao động và cộng hưởng
- **Ảnh:** năm con lắc treo chung một dây ngang, chỉ con lắc cùng chiều dài với con lắc nặng đung đưa mạnh.
- **Prompt:** Five pendulums of different lengths hanging from one horizontal string; the heavy driving pendulum and the one light pendulum of the same length both swing widely while the others barely move.
- **Phải đúng:** đúng một con lắc nhẹ dài bằng con lắc nặng và chỉ nó đung đưa mạnh.

### `dong-co-nhiet-va-tu-lanh`: Động cơ nhiệt và tủ lạnh
- **Ảnh:** động cơ Stirling nhỏ chạy trên cốc nước nóng, cạnh mô hình tủ lạnh có dàn nóng phía sau.
- **Prompt:** A small glass Stirling engine with a flywheel sitting on a cup of steaming hot water, and beside it a tiny open refrigerator model with warm coils glowing faintly at the back.
- **Phải đúng:** bánh đà nối với pít tông; dàn nóng ở phía sau tủ, bên ngoài khoang lạnh.

### `thuyet-tuong-doi-hep`: Thuyết tương đối hẹp
- **Ảnh:** hai đồng hồ đồng giống nhau, một chiếc đứng yên, một chiếc đang bay trong khoang kính.
- **Prompt:** Two identical brass clocks, one resting on a stone base, the other in a small streamlined glass capsule in motion with a soft light trail, its hand slightly behind the first.
- **Phải đúng:** hai đồng hồ giống nhau, mặt trơn không số; kim đồng hồ chuyển động chậm hơn.

## Hóa học

### `clo-iot-va-halogen`: Clo, iot và nhóm halogen
- **Ảnh:** ba bình kín đựng clo, brom, iot; phía trước là lát khoai tây có vết xanh đen.
- **Prompt:** Three sealed glass bulbs in a row: a pale yellow-green gas, a red-brown liquid with brown vapour, and dark shiny crystals with violet vapour; a slice of potato with a blue-black spot in front.
- **Phải đúng:** clo khí vàng lục, brom lỏng nâu đỏ, iot rắn hơi tím; vết trên khoai xanh đen.

### `luu-huynh-va-mua-axit`: Lưu huỳnh và mưa axit
- **Ảnh:** đầu tượng đá vôi bị ăn mòn dưới đám mây mưa, dưới chân là đống lưu huỳnh vàng.
- **Prompt:** A weathered limestone statue head with blurred features under a small dark rain cloud, a heap of bright yellow sulfur crystals at its base.
- **Phải đúng:** lưu huỳnh vàng tươi; bề mặt đá mòn rỗ. Không giống người thật nào.

### `thuy-tinh-gom-xi-mang`: Thủy tinh, gốm và xi măng
- **Ảnh:** bình thủy tinh, bát gốm và khối bê tông; phía trước là ba đống cát, đất sét, đá vôi.
- **Prompt:** A clear glass vase, a glazed ceramic bowl and a small rough concrete cube on a table, with three little piles of sand, clay and crushed limestone in front of them.
- **Phải đúng:** ba nguyên liệu phân biệt được; thủy tinh trong suốt.

### `dong-phan`: Đồng phân: cùng công thức, khác chất
- **Ảnh:** ba mô hình cùng năm nguyên tử cacbon nối theo ba cách: thẳng, một nhánh, chữ thập.
- **Prompt:** Three ball-and-stick models each made of five identical dark balls: a straight zigzag chain, a chain of four with one branch, and a cross with one ball at the centre.
- **Phải đúng:** mỗi mô hình đúng 5 quả cầu cacbon; ba cách nối khác nhau.

### `chuan-do-va-dung-dich-dem`: Chuẩn độ và dung dịch đệm
- **Ảnh:** ống nhỏ giọt trên bình tam giác, dung dịch vừa chuyển hồng rất nhạt.
- **Prompt:** A glass burette clamped on a stand above a conical flask of liquid that has just turned the faintest pink, one drop about to fall.
- **Phải đúng:** ống nhỏ giọt thẳng đứng, khóa ở dưới; màu hồng rất nhạt.

### `nito-amoniac-phan-bon`: Nitơ, amoniac và phân bón
- **Ảnh:** đống hạt phân trắng, cây lúa non trong chậu kính thấy rễ; phía sau là bình phản ứng thép.
- **Prompt:** A small mound of white fertiliser pellets, a healthy green rice seedling in a clear pot showing its roots, and a steel pressure vessel model behind.
- **Phải đúng:** hạt phân tròn trắng; rễ nằm trong đất.

## Sinh học

### `dieu-hoa-gen`: Điều hòa gen và biệt hóa tế bào
- **Ảnh:** chuỗi ADN bằng thủy tinh có các công tắc, cái sáng cái tắt; hai đầu là tế bào da và tế bào gan.
- **Prompt:** A long glass DNA helix with several small brass switches along it, some lit and some dark; at its two ends a flat skin cell model and a rounder liver cell model.
- **Phải đúng:** xoắn kép xoắn phải; chỉ một số công tắc sáng; hai tế bào khác hình.

### `cong-nghe-gen`: Công nghệ gen: PCR và CRISPR
- **Ảnh:** đoạn ADN ngắn nhân từ một lên hai, bốn, tám; phía trên là prôtêin kẹp vào một sợi ADN.
- **Prompt:** One short glass DNA segment on the left followed by groups of two, four and eight identical segments; above, a rounded protein model closing around a longer DNA strand at one point.
- **Phải đúng:** đúng 1, 2, 4, 8 đoạn; xoắn phải; prôtêin kẹp tại một vị trí.

### `ung-thu`: Ung thư
- **Ảnh:** lớp tế bào gốm đều đặn, một cụm tế bào sẫm méo mó chồng lên và lấn qua màng bên dưới.
- **Prompt:** A tidy layer of pale ceramic cells of equal size, with one cluster of darker irregular cells piling up and pushing through the thin membrane below.
- **Phải đúng:** tế bào thường đều nhau thành một lớp; cụm bất thường vượt qua màng đáy. Không máu me.

### `cay-phat-sinh-su-song`: Phân loại và cây phát sinh sự sống
- **Ảnh:** cây phân nhánh bằng đồng, người và tinh tinh ở hai nhánh chung một chạc; chạc thấp hơn dẫn tới chim, cá, nấm.
- **Prompt:** A branching brass tree on a stone base in which every branch tip ends at the same height; a small human figure and a small chimpanzee figure share the most recent fork, while earlier, deeper forks lead to a bird, a fish and a mushroom.
- **Phải đúng:** mọi đầu nhánh cao bằng nhau; người và tinh tinh tách từ cùng một chạc gần đây nhất; nấm tách ra trước mọi động vật.

### `chu-trinh-cacbon-va-nito`: Chu trình cacbon và nitơ
- **Ảnh:** bể kính kín có cây nhỏ, lá rụng, đất cắt dọc thấy rễ có nốt sần và cục than ở đáy.
- **Prompt:** A sealed glass terrarium with a small legume tree, fallen leaves, soil in cutaway with roots carrying small round nodules, and a lump of coal deep in the bottom layer.
- **Phải đúng:** nốt sần nằm trên rễ; than ở lớp sâu nhất.

### `da-dang-sinh-hoc`: Đa dạng sinh học và bảo tồn
- **Ảnh:** mô hình khu rừng nhìn từ trên: một mảng nguyên vẹn, các mảng nhỏ rời rạc, một hành lang xanh nối hai mảng.
- **Prompt:** A square forest model seen from above, one part whole and dense, the rest cut into small separate patches; one narrow green corridor links two of the patches.
- **Phải đúng:** mảng lớn dày hơn; các mảng nhỏ tách rời; đúng một hành lang nối.
