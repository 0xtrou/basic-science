# Handoff: ảnh minh họa cho 31 bài mới

**Trạng thái:** 31 bài (Vật lý 8, Hóa học 9, Sinh học 14) đã có trên site, chưa có ảnh. File này chỉ là yêu cầu mô tả; chưa tạo ảnh nào.

## Yêu cầu chung

- **File:** `web/static/assets/img/lessons/<slug>.webp`, 640 × 640, WebP chất lượng 82. Đặt đúng tên là trang tự hiện ảnh, không phải sửa code.
- **Phong cách:** giống các ảnh đang có (`te-bao.webp`, `adn-di-truyen.webp`, `axit-bazo-muoi.webp`): 3D tinh tế, thủy tinh, kim loại xước, gốm mờ, ánh sáng studio dịu, nền kem ấm trơn. Một vật chính ở giữa, tối đa bốn vật phụ.
- **Prompt = "Prompt" của bài + nguyên văn hằng `STYLE`** trong `scripts/gen-images.mjs`. `STYLE` đã cấm chữ, số, logo, mặt hoạt hình.
- **Script hiện chỉ gửi tên bài và tóm tắt**, chưa đọc file này. Người tạo ảnh phải đưa prompt dưới đây vào.
- **Ảnh hiển thị nhỏ** trên thẻ bài học: vật chính phải nhận ra được ở cỡ 160 px.
- **Duyệt từng ảnh** theo dòng "Phải đúng". Sai một ý là tạo lại. Loại ảnh có chữ, số hoặc ký hiệu giả.

## Vật lý

### `ap-suat-va-luc-day`: Áp suất và lực đẩy Ác-si-mét
- **Ảnh:** bể kính có quả cầu gỗ nổi, quả cầu thép chìm dưới đáy; cạnh đó là bình có ba tia nước phun ra ở ba độ cao.
- **Prompt:** A clear glass water tank with a wooden ball floating half submerged at the surface and a steel ball of the same size resting on the bottom. Beside it, a tall glass cylinder of water with three small side holes at different heights, each letting out a thin jet; the lowest jet leaves with the greatest speed.
- **Phải đúng:** gỗ nổi, thép chìm hẳn; tia thấp nhất ra mạnh nhất; mặt nước nằm ngang.

### `nhiet-va-nhiet-do`: Nhiệt và nhiệt độ
- **Ảnh:** cốc nước có đá đang tan, cắm nhiệt kế; bên cạnh là ấm nước sôi bốc hơi.
- **Prompt:** A glass beaker of water with melting ice cubes floating at the surface and a plain unmarked glass thermometer with a low red column standing in it. Beside it, a brushed steel kettle on a small burner releasing soft steam, with a second unmarked thermometer whose red column is high.
- **Phải đúng:** đá nổi; cột nhiệt kế ở cốc đá thấp, ở ấm cao; nhiệt kế không có vạch số.

### `mach-dien-noi-tiep-song-song`: Mạch điện nối tiếp và song song
- **Ảnh:** hai mạch để cạnh nhau, cùng loại pin và bóng: mạch nối tiếp sáng mờ, mạch song song sáng rõ.
- **Prompt:** Two small tabletop circuits side by side, each with one identical battery and two identical filament bulbs joined by neat copper wires. In the left circuit the two bulbs sit one after the other on a single loop and glow dimly. In the right circuit each bulb sits on its own branch across the battery and both glow brightly.
- **Phải đúng:** bên trái chỉ một vòng dây; bên phải hai nhánh riêng nối vào hai đầu pin; mọi mạch khép kín; bên phải sáng hơn.

### `thau-kinh-va-mat`: Thấu kính và con mắt
- **Ảnh:** thấu kính hội tụ gom chùm tia song song vào một điểm; bên cạnh là mô hình mắt cắt dọc và cặp kính.
- **Prompt:** A large biconvex glass lens on a brushed metal stand. Five thin parallel beams of warm light enter from the left and meet at a single point on the right, then spread again. Beside it, a cutaway ceramic and glass model of a human eye showing cornea, lens and retina, and a pair of plain spectacles.
- **Phải đúng:** thấu kính dày ở giữa, mỏng ở rìa; các tia gặp nhau tại đúng một điểm; thủy tinh thể ở phía trước, võng mạc ở phía sau mắt.

### `song-va-am-thanh`: Sóng và âm thanh
- **Ảnh:** âm thoa đang rung, quanh nó là các lớp hạt không khí dày rồi thưa; phụ là chậu nước có gợn sóng tròn.
- **Prompt:** A polished steel tuning fork standing on a wooden resonance box. To its right, fine translucent beads fill the air in alternating dense and sparse vertical bands, evenly spaced, showing a sound wave. In front, a shallow glass dish of water with evenly spaced circular ripples spreading from the centre.
- **Phải đúng:** âm là các dải dày và thưa cách đều, không vẽ thành đường lượn sóng; gợn nước tròn đồng tâm.

### `chat-khi-va-nhiet-dong-luc`: Chất khí và nhiệt động lực học
- **Ảnh:** hai xi lanh kính có pít tông, cùng số hạt khí: một bên nén, một bên giãn.
- **Prompt:** Two identical upright glass cylinders with brushed metal pistons, holding the same number of small glowing gas beads. In the left cylinder the piston is high and the beads are widely spaced. In the right cylinder the piston is pushed low by a stack of plain metal weights and the beads are crowded. A plain unmarked pressure gauge sits on each cylinder.
- **Phải đúng:** số hạt hai bên gần bằng nhau; hạt trải khắp thể tích, không lắng xuống đáy; kim áp kế bên nén lệch nhiều hơn.

### `song-dien-tu-va-quang-pho`: Sóng điện từ và quang phổ
- **Ảnh:** lăng kính tách tia sáng trắng thành dải cầu vồng; phụ là ăng-ten và phim chụp X-quang bàn tay.
- **Prompt:** A triangular glass prism on a stone plinth. One narrow white beam enters from the left and leaves on the right as a smooth fan of colours from red through orange, yellow, green and blue to violet, falling on a matte ceramic screen. In the background, a small metal radio antenna on one side and a framed X-ray film of a hand on the other.
- **Phải đúng:** đỏ lệch ít nhất, tím lệch nhiều nhất về phía đáy lăng kính; đủ thứ tự màu; bàn tay có năm ngón.

### `hat-nhan-va-phong-xa`: Hạt nhân và phóng xạ
- **Ảnh:** mô hình hạt nhân gồm hai loại hạt, một cụm nhỏ đang bay ra; phụ là bốn khay hạt sáng giảm dần một nửa.
- **Prompt:** A large cluster of closely packed matte spheres in two colours, terracotta and pale grey, as a model of an atomic nucleus on a metal stand, with a small group of two terracotta and two grey spheres flying away from it. In front, a row of four identical shallow trays of small beads in which the share of glowing beads halves from each tray to the next: all, half, a quarter, an eighth.
- **Phải đúng:** cụm bay ra có đúng 2 + 2 hạt (hạt alpha); hạt sáng giảm một nửa qua từng khay, tổng số hạt mỗi khay như nhau; không dùng biển cảnh báo.

## Hóa học

### `phan-ung-hoa-hoc`: Phản ứng hóa học và bảo toàn khối lượng
- **Ảnh:** bình kín chứa dải magie đang cháy sáng, đặt trên cân đĩa đang thăng bằng.
- **Prompt:** A classic brass two-pan balance, perfectly level. On the left pan, a sealed round glass flask in which a thin magnesium ribbon burns with a brilliant white light and leaves white powder. On the right pan, an identical sealed flask with an unburnt silvery magnesium ribbon.
- **Phải đúng:** hai đĩa cân ngang nhau; cả hai bình đều đậy kín; ngọn cháy trắng chói, không phải lửa vàng.

### `mol-va-tinh-toan-hoa-hoc`: Mol và tính toán hóa học
- **Ảnh:** bốn đĩa chất khác nhau, mỗi đĩa một mol, khối lượng khác hẳn nhau.
- **Prompt:** Four identical shallow ceramic dishes in a row on a stone surface, each holding a visibly different amount of a different substance: a small pile of black carbon powder, a small mound of yellow sulfur powder, a larger heap of white table salt, and a small stack of copper pellets. Behind them, a plain laboratory balance with a blank display.
- **Phải đúng:** thể tích ước chừng cho 1 mol: cacbon 12 g, lưu huỳnh 32 g, muối 58,5 g, đồng 64 g; đống đồng nhỏ vì đồng rất đặc; màn hình cân để trống.

### `oxi-khong-khi-su-chay`: Oxi, không khí và sự cháy
- **Ảnh:** nến cháy ngoài trời bên cạnh cây nến vừa tắt trong cốc úp.
- **Prompt:** Two identical white candles on a stone slab. The left one burns with a steady warm flame in open air. The right one stands under an upturned clear glass jar and has just gone out, with a thin wisp of smoke rising from its wick inside the jar. A small pan with its metal lid sits behind them.
- **Phải đúng:** nến trong cốc đã tắt, khói nằm trong cốc; cốc úp sát mặt đá, không hở.

### `nuoc-va-dung-dich`: Nước và dung dịch
- **Ảnh:** ba cốc nước: tan hết, bão hòa có muối đọng đáy, và tinh thể muối kết tinh.
- **Prompt:** Three glass beakers of clear water in a row. The first is perfectly clear with a few salt grains falling in. The second is clear with a small heap of undissolved white salt resting on the bottom. The third has a thread hanging from a glass rod with clean cube-shaped salt crystals grown on it. A small ceramic bowl of coarse salt stands in front.
- **Phải đúng:** dung dịch trong suốt, không đục như sữa; tinh thể NaCl hình lập phương; muối thừa nằm ở đáy.

### `hidrocacbon-va-nhien-lieu`: Hiđrocacbon và nhiên liệu
- **Ảnh:** mô hình phân tử metan lớn; phía sau là bếp gas lửa xanh và lọ xăng.
- **Prompt:** A large ball-and-stick model of a methane molecule: one dark grey sphere in the centre joined to four smaller white spheres pointing to the corners of a tetrahedron. Behind it, a small gas burner with a clean blue flame and a sealed glass bottle of pale amber liquid fuel.
- **Phải đúng:** đúng 1 cacbon, 4 hiđro, xếp tứ diện chứ không phẳng hình chữ thập; lửa xanh.

### `toc-do-phan-ung-va-can-bang`: Tốc độ phản ứng và cân bằng hóa học
- **Ảnh:** cùng một viên sủi trong cốc nước lạnh và cốc nước nóng.
- **Prompt:** Two identical glasses of water, each with an identical white effervescent tablet. The left glass is cold, with ice cubes floating and only a few slow bubbles rising from an almost whole tablet. The right glass is hot, with light steam above it, a vigorous column of bubbles and a tablet that is nearly gone.
- **Phải đúng:** bên nóng sủi mạnh hơn và viên còn nhỏ hơn; đá nổi ở bên lạnh.

### `oxi-hoa-khu-va-pin-dien`: Oxi hóa – khử và pin điện hóa
- **Ảnh:** pin kẽm – đồng hai cốc, có cầu muối, nối với một vôn kế kim lệch.
- **Prompt:** Two glass beakers side by side joined by an inverted U-shaped glass salt bridge that dips into both liquids. The left beaker holds a colourless solution with a dull grey zinc strip. The right beaker holds a clear blue solution with a reddish copper strip. A wire runs from each strip up to a plain unmarked voltmeter between them, its needle deflected.
- **Phải đúng:** kẽm trong dung dịch không màu, đồng trong dung dịch xanh lam; cầu muối nhúng vào cả hai cốc; hai thanh kim loại không chạm nhau. Dùng vôn kế vì một pin 1,10 V không thắp sáng được LED.

### `ancol-axit-este`: Ancol, axit hữu cơ và este
- **Ảnh:** ba lọ thủy tinh gắn với ba nguồn quen thuộc: men rượu từ nho, giấm từ táo, mùi thơm từ chuối.
- **Prompt:** Three elegant stoppered glass bottles in a row. The first holds a colourless liquid with a small bunch of grapes beside it. The second holds pale amber vinegar with a halved apple beside it. The third, a small perfume-style bottle, holds a colourless liquid with a ripe banana and a slice of pineapple beside it.
- **Phải đúng:** không có nhãn, không gợi quảng cáo rượu, không ly rượu, không người uống.

### `polime-va-vat-lieu`: Polime và vật liệu
- **Ảnh:** chuỗi hạt dài làm mạch polime, quanh nó là túi nhựa, dây cao su và cuộn sợi.
- **Prompt:** A very long, loosely coiled chain of many identical linked beads, alternating amber and teal, arranged on a stone plinth as a model of a polymer. Around it, a folded translucent plastic bag, a stretched natural rubber band between two metal pins, and a spool of fine nylon thread.
- **Phải đúng:** mạch là một sợi liền, hạt lặp lại đều; không rẽ nhánh, không đứt.

## Sinh học

### `phan-tu-cua-su-song`: Phân tử của sự sống
- **Ảnh:** bốn mô hình phân tử tiêu biểu cạnh bốn thực phẩm: chuỗi đường, chất béo, prôtêin cuộn, xoắn kép ADN.
- **Prompt:** Four small sculptural models on matching plinths: a straight chain of identical hexagonal units, a fat molecule shown as a short head with three long parallel tails, a ribbon folded into a compact protein with coils and flat strands, and a short right-handed DNA double helix. In front of them, a bowl of rice, a small dish of olive oil and an egg.
- **Phải đúng:** chất béo có đúng ba đuôi; ADN là xoắn kép thuận tay phải; các mắt xích đường giống nhau.

### `van-chuyen-qua-mang`: Vận chuyển qua màng tế bào
- **Ảnh:** ba cốc chứa hồng cầu: phồng tròn, bình thường, teo nhăn.
- **Prompt:** Three round glass dishes in a row, each showing one greatly enlarged red blood cell floating in clear liquid. In the left dish the cell is swollen into a smooth sphere. In the middle dish it is a normal disc with a shallow dimple in its centre. In the right dish it is shrunken with a wrinkled, spiky surface.
- **Phải đúng:** ô giữa là đĩa lõm hai mặt, không có lỗ thủng; đúng thứ tự phồng, bình thường, teo.

### `enzim-va-atp`: Enzim và ATP
- **Ảnh:** một enzim lớn có khe vừa khít với cơ chất; cạnh đó là cơ chất đã bị cắt làm hai.
- **Prompt:** A large smooth folded protein sculpture in matte blue ceramic with one deep, precisely shaped pocket. An amber two-part molecule is about to fit exactly into the pocket. To the right, the same protein, unchanged, releases the amber molecule as two separate halves. A small torn piece of bread lies in front.
- **Phải đúng:** hình cơ chất khớp với khe; enzim trước và sau giống hệt nhau; cơ chất tách thành đúng hai phần.

### `quang-hop`: Quang hợp
- **Ảnh:** lá xanh cắt lớp dưới nắng, thấy lục lạp bên trong, bọt oxi nổi lên từ cành rong.
- **Prompt:** A large fresh green leaf lit from above by a warm beam of sunlight, with one corner shown as a magnified cutaway revealing tall green cells packed with small oval chloroplasts. Beside it, a glass jar of water with a sprig of green water plant releasing a stream of tiny bubbles.
- **Phải đúng:** lục lạp hình bầu dục, màu lục, nằm trong tế bào; bọt khí nổi lên từ cây; ánh sáng từ trên xuống.

### `ho-hap-te-bao`: Hô hấp tế bào
- **Ảnh:** ti thể cắt dọc, thấy màng trong gấp nếp; phụ là viên đường và hơi thở đọng trên gương.
- **Prompt:** A large cutaway model of a mitochondrion in warm orange ceramic and glass, oval, with a smooth outer membrane and an inner membrane folded into many deep shelves, softly glowing inside. In front, a few sugar cubes on a small dish and a round mirror partly misted by breath.
- **Phải đúng:** hai lớp màng; chỉ màng trong gấp nếp; không vẽ ngọn lửa thật trong tế bào.

### `phan-bao`: Nguyên phân và giảm phân
- **Ảnh:** bên trái một tế bào thành hai; bên phải một tế bào thành bốn tế bào nhỏ hơn.
- **Prompt:** Translucent glass cells arranged as two branching groups. On the left, one cell containing four rod-shaped chromosomes, two amber and two teal, leads to two cells that each contain the same four chromosomes. On the right, an identical starting cell leads to four smaller cells that each contain only two chromosomes, one of each size.
- **Phải đúng:** nguyên phân 1 thành 2, mỗi tế bào con đủ 4 nhiễm sắc thể; giảm phân 1 thành 4, mỗi tế bào con 2. Nếu mô hình không đếm đúng thì chỉ vẽ một tế bào đang tách đôi với nhiễm sắc thể về hai cực.

### `gen-protein-va-dot-bien`: Từ gen đến prôtêin và đột biến
- **Ảnh:** ribôxôm chạy trên sợi mARN, nối chuỗi axit amin dài dần; một mắt xích khác màu.
- **Prompt:** A two-part ribosome sculpture, a larger rounded piece on top of a smaller one, clamped around a long thin strand with regular short teeth. A chain of round beads grows out of the top piece. All beads in the chain are amber except one, which is clearly teal. A short DNA double helix stands in the background.
- **Phải đúng:** mARN là sợi đơn, không xoắn kép; chỉ một hạt khác màu; chuỗi hạt đi ra từ phần lớn của ribôxôm.

### `thuc-vat-nuoc-va-khoang`: Cây hút nước và thoát hơi nước
- **Ảnh:** cây trong bình kính thấy rõ bộ rễ, phía trên phóng to một khí khổng đang mở.
- **Prompt:** A young green plant in a clear glass vessel of soil and water, its branching roots with fine root hairs fully visible, and a faint blue line of water rising through the stem to the leaves. Beside it, a large round magnified view of a leaf surface with one open pore between two bean-shaped green cells and a few tiny droplets leaving it.
- **Phải đúng:** khe hở nằm giữa hai tế bào hình hạt đậu quay mặt lõm vào nhau; nước đi từ rễ lên lá.

### `tieu-hoa-va-dinh-duong`: Tiêu hóa và dinh dưỡng
- **Ảnh:** mô hình ống tiêu hóa của người, phía trước là cơm, cá và dầu.
- **Prompt:** An anatomical model of the human digestive tract in matte ceramic on a metal stand: oesophagus, J-shaped stomach, liver, coiled small intestine framed by the large intestine. In front, a balanced meal in three small dishes: rice, grilled fish and a little oil, with a few leafy greens.
- **Phải đúng:** thực quản, dạ dày, ruột non, ruột già nối liền đúng thứ tự; gan nằm bên phải cơ thể, tức bên trái ảnh khi nhìn từ trước; ruột già bao quanh ruột non.

### `tuan-hoan-va-ho-hap`: Tuần hoàn và hô hấp
- **Ảnh:** mô hình tim và hai lá phổi, mạch đỏ và mạch xanh tách bạch.
- **Prompt:** An anatomical model of a human heart between two lungs, in glass and matte ceramic. The windpipe branches into both lungs. Vessels carrying oxygen-rich blood are red and vessels carrying oxygen-poor blood are blue, including blue arteries from the heart to the lungs and red veins returning from the lungs to the heart. A plain stethoscope lies in front.
- **Phải đúng:** động mạch phổi xanh, tĩnh mạch phổi đỏ (ngược với các mạch khác); mỏm tim chếch về bên trái cơ thể, tức bên phải ảnh.

### `than-kinh-va-giac-quan`: Thần kinh và giác quan
- **Ảnh:** một nơron lớn có bao miêlin, một xung sáng chạy dọc sợi trục.
- **Prompt:** One large neuron sculpture stretching across the frame: a rounded cell body with branching dendrites on the left, a long axon wrapped in separate pale sausage-shaped myelin segments with small bare gaps between them, and branching endings on the right. A single warm glow marks an electrical pulse at one of the gaps.
- **Phải đúng:** bao miêlin đứt quãng, có khe hở; chỉ một điểm sáng, nằm ở khe; nhánh nhận tin ở phía thân.

### `vi-sinh-vat-va-mien-dich`: Vi sinh vật, virut và miễn dịch
- **Ảnh:** đĩa cấy có khuẩn lạc, một virut nhỏ bị kháng thể chữ Y bám quanh, lọ vắc xin.
- **Prompt:** A glass petri dish with several round cream-coloured bacterial colonies. Beside it, a spherical virus model with evenly spaced surface spikes, with several small Y-shaped antibodies attached to the spikes by the tips of their two arms. A plain unlabelled glass vaccine vial and a capped syringe stand behind.
- **Phải đúng:** kháng thể bám bằng hai đầu nhánh của chữ Y, không bám bằng chân; virut không có mặt, không đáng sợ; kim tiêm có nắp.

### `tien-hoa`: Tiến hóa và chọn lọc tự nhiên
- **Ảnh:** bướm sáng và bướm sẫm trên vỏ cây sẫm: con sáng nổi bật, con sẫm khó thấy.
- **Prompt:** A piece of dark, soot-coloured tree bark mounted upright on a stand, with several peppered moths resting on it, wings spread flat. Two pale speckled moths stand out clearly against the bark, while five dark moths of the same size and shape blend into it. A fossil ammonite in stone lies in front.
- **Phải đúng:** hai dạng bướm cùng loài, chỉ khác màu; con sẫm nhiều hơn; không vẽ hình "vượn thành người" xếp hàng.

### `he-sinh-thai`: Hệ sinh thái và quần thể
- **Ảnh:** tháp bốn bậc: cỏ, châu chấu, ếch, rắn; mỗi bậc nhỏ hơn hẳn bậc dưới.
- **Prompt:** A stepped pyramid of four stone tiers, each tier much smaller than the one below. The wide bottom tier is covered in lush green grass, the second holds several grasshoppers, the third holds two frogs, and the small top tier holds one snake. A few mushrooms grow at the base.
- **Phải đúng:** đúng thứ tự cỏ, châu chấu, ếch, rắn từ dưới lên; số con giảm dần; châu chấu có sáu chân.
