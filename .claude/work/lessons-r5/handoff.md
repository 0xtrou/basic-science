# Handoff: ảnh minh họa cho 26 bài mới

**Trạng thái:** 26 bài đợt 1 (Toán 8, Vật lý 6, Hóa học 6, Sinh học 6) chưa có ảnh. File này chỉ là yêu cầu mô tả; chưa tạo ảnh nào.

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
