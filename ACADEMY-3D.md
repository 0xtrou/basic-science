# Academy · Selene Basin

Phạm vi gồm 29 đồ thị và 14 cảnh có sẵn. Đây là kế hoạch triển khai. Mốc hình ảnh là [Moon Base](https://inhabitats.solo.engineer/guide/) trong Games/Orbit. Dùng bàn thí nghiệm dưới mái vòm kính, khung kim loại sáng, nền địa hình Mặt Trăng và đèn viền xanh. Màu dữ liệu ưu tiên độ tương phản ở cả hai giao diện.

## Thứ tự triển khai

1. Thử nghiệm với định thức, kiến tạo mảng và qubit. Dùng chung scene-runner, bộ điều khiển và hàm evaluate hiện có. Tách hình học khỏi phép tính. Giữ đồ thị định lượng cạnh cảnh và mô tả văn bản khi thiếu WebGL.
2. Chuyển các đồ thị còn lại theo nhóm hình học, hệ Trái Đất và lượng tử. Cho phép xoay, thu phóng, đặt lại, tạm dừng và chọn góc nhìn chuẩn. Chỉ dùng chiều sâu cho đại lượng hoặc hình học có nghĩa.
3. Hiệu chỉnh 14 cảnh cũ theo cột dưới. Đồng bộ nhãn và số đo với bài. Ghi rõ hiệu ứng minh họa, đơn vị và tỉ lệ phóng đại.
4. Nghiệm thu từng cảnh ở đầu, giữa, cuối miền và ví dụ mẫu. Đối chiếu giá trị với mô hình, kiểm tra bàn phím, chạm, giảm chuyển động và hai ngôn ngữ. Tải khi nhìn thấy, dừng khi khuất, giải phóng tài nguyên. Mục tiêu 30 fps trên điện thoại và 60 fps desktop khi tương tác.

| Bài | Hạng mục | Cảnh và thao tác chính |
|---|---|---|
| [dao-ham](https://learn.solo.engineer/bai/dao-ham/) | Chuyển sang 3D | Dải phổ nổi, kéo hai mốc để xoay cát tuyến |
| [tich-phan](https://learn.solo.engineer/bai/tich-phan/) | Chuyển sang 3D | Các cột diện tích dưới đường cong, đổi số lát |
| [dai-so-tuyen-tinh](https://learn.solo.engineer/bai/dai-so-tuyen-tinh/) | Chuyển sang 3D | Lưới biến dạng trên bàn kính, tô hướng pháp tuyến |
| [nguyen-tu-electron](https://learn.solo.engineer/bai/nguyen-tu-electron/) | Nâng cấp | Đám mây xác suất và thang năng lượng ion |
| [bang-tuan-hoan](https://learn.solo.engineer/bai/bang-tuan-hoan/) | Nâng cấp | Lát cắt mật độ xuyên tâm theo nguyên tố |
| [lien-ket-hoa-hoc](https://learn.solo.engineer/bai/lien-ket-hoa-hoc/) | Nâng cấp | Hai thùy obitan có dấu pha, thay mức chiếm |
| [kim-loai-dan-dien-va-chat-tro](https://learn.solo.engineer/bai/kim-loai-dan-dien-va-chat-tro/) | Nâng cấp | Mạng tinh thể và quỹ đạo tán xạ thống kê |
| [chuyen-dong-va-luc](https://learn.solo.engineer/bai/chuyen-dong-va-luc/) | Nâng cấp | Ray xe và biểu đồ lực đồng bộ theo thời gian |
| [nang-luong](https://learn.solo.engineer/bai/nang-luong/) | Nâng cấp | Hai con lắc đồng bộ và vệt chênh pha |
| [dong-dien-va-dien-tro](https://learn.solo.engineer/bai/dong-dien-va-dien-tro/) | Nâng cấp | Dây dẫn cắt lớp, bản đồ mật độ công suất |
| [axit-bazo-muoi](https://learn.solo.engineer/bai/axit-bazo-muoi/) | Nâng cấp | Cốc cân bằng với đồ thị phân bố dạng axit |
| [day-hoat-dong-hoa-hoc](https://learn.solo.engineer/bai/day-hoat-dong-hoa-hoc/) | Nâng cấp | Hai bán pin và mức thế điện hóa |
| [anh-sang-khuc-xa](https://learn.solo.engineer/bai/anh-sang-khuc-xa/) | Nâng cấp | Mặt sóng khúc xạ và trường sát biên |
| [dien-tu](https://learn.solo.engineer/bai/dien-tu/) | Nâng cấp | Vòng quay với mặt tích phân từ thông |
| [te-bao](https://learn.solo.engineer/bai/te-bao/) | Nâng cấp | Đám hạt ngẫu nhiên với mặt cầu RMS |
| [adn-di-truyen](https://learn.solo.engineer/bai/adn-di-truyen/) | Nâng cấp | Khối giao tử ghép cặp và phân bố kiểu gen |
| [chat-ban-dan-va-chip](https://learn.solo.engineer/bai/chat-ban-dan-va-chip/) | Nâng cấp | Mạng silic, bật riêng electron và lỗ trống |
| [bat-dinh-do](https://learn.solo.engineer/bai/bat-dinh-do/) | Chuyển sang 3D | Hai đầu dò với nhiễu chung và riêng |
| [he-mat-troi](https://learn.solo.engineer/bai/he-mat-troi/) | Chuyển sang 3D | Quỹ đạo elip và đường vận tốc xuyên tâm |
| [ban-do-va-toa-do](https://learn.solo.engineer/bai/ban-do-va-toa-do/) | Chuyển sang 3D | Quả cầu và cung vĩ tuyến so với đường trắc địa |
| [trai-dat-tu-quay](https://learn.solo.engineer/bai/trai-dat-tu-quay/) | Chuyển sang 3D | Địa cầu có cọc bóng và hai mặt đồng hồ |
| [trai-dat-quay-mat-troi-mua](https://learn.solo.engineer/bai/trai-dat-quay-mat-troi-mua/) | Chuyển sang 3D | Địa cầu nghiêng và vùng ngày đêm |
| [kien-tao-mang](https://learn.solo.engineer/bai/kien-tao-mang/) | Chuyển sang 3D | Hai mảng trượt, dải từ và thước triệu năm |
| [dong-dat-va-nui-lua](https://learn.solo.engineer/bai/dong-dat-va-nui-lua/) | Chuyển sang 3D | Lát cắt địa cầu với mặt sóng P và S |
| [khi-quyen](https://learn.solo.engineer/bai/khi-quyen/) | Chuyển sang 3D | Cột khí phân tầng và đầu dò di động |
| [khi-hau-va-dai-khi-hau](https://learn.solo.engineer/bai/khi-hau-va-dai-khi-hau/) | Chuyển sang 3D | Chùm tia song song và tấm thu xoay |
| [vong-tuan-hoan-nuoc](https://learn.solo.engineer/bai/vong-tuan-hoan-nuoc/) | Chuyển sang 3D | Địa hình lưu vực và lớp tích nước |
| [thuy-trieu-va-dong-bien](https://learn.solo.engineer/bai/thuy-trieu-va-dong-bien/) | Chuyển sang 3D | Bến cảng với các thành phần sóng bật tắt |
| [dat-va-sinh-quyen](https://learn.solo.engineer/bai/dat-va-sinh-quyen/) | Chuyển sang 3D | Lõi đất phân lớp và mặt cắt lỗ rỗng |
| [dan-so-va-do-thi](https://learn.solo.engineer/bai/dan-so-va-do-thi/) | Chuyển sang 3D | Quần thể điểm và quỹ đạo pha |
| [bien-doi-khi-hau](https://learn.solo.engineer/bai/bien-doi-khi-hau/) | Chuyển sang 3D | Hành tinh với đĩa thu và vỏ phát xạ |
| [gio-mua](https://learn.solo.engineer/bai/gio-mua/) | Chuyển sang 3D | Hai cột nhiệt đất và biển, kéo độ sâu |
| [giao-thoa-anh-sang](https://learn.solo.engineer/bai/giao-thoa-anh-sang/) | Chuyển sang 3D | Hai nguồn kết hợp và màn vân |
| [quang-dien-va-photon](https://learn.solo.engineer/bai/quang-dien-va-photon/) | Chuyển sang 3D | Ống quang điện và thanh thế hãm |
| [nguyen-tu-bo-quang-pho](https://learn.solo.engineer/bai/nguyen-tu-bo-quang-pho/) | Chuyển sang 3D | Thang năng lượng liên kết máy quang phổ |
| [luong-tinh-song-hat](https://learn.solo.engineer/bai/luong-tinh-song-hat/) | Chuyển sang 3D | Mạng tinh thể và màn nhiễu xạ góc |
| [nguyen-ly-bat-dinh](https://learn.solo.engineer/bai/nguyen-ly-bat-dinh/) | Chuyển sang 3D | Hai mặt cắt Fourier liên động |
| [hat-trong-hop](https://learn.solo.engineer/bai/hat-trong-hop/) | Chuyển sang 3D | Giếng thế có nút sóng và mật độ xác suất |
| [obitan-va-bang-tuan-hoan](https://learn.solo.engineer/bai/obitan-va-bang-tuan-hoan/) | Chuyển sang 3D | Obitan xác suất với bảng trạng thái spin |
| [hieu-ung-duong-ham](https://learn.solo.engineer/bai/hieu-ung-duong-ham/) | Chuyển sang 3D | Đầu dò quét và mặt cắt rào thế |
| [dai-nang-luong-va-led](https://learn.solo.engineer/bai/dai-nang-luong-va-led/) | Chuyển sang 3D | Dị cấu trúc và phổ phát xạ |
| [laze](https://learn.solo.engineer/bai/laze/) | Chuyển sang 3D | Buồng cộng hưởng và đường bao cường độ |
| [may-tinh-luong-tu](https://learn.solo.engineer/bai/may-tinh-luong-tu/) | Chuyển sang 3D | Cầu Bloch và histogram phép đo |

## Bản triển khai

43 bài mở trực tiếp trên bàn Selene. Với 14 mô hình cũ, chọn Mô hình gốc bên dưới khung để đổi thí nghiệm. Đồ thị giữ đơn vị thật, hình khối mô tả quan hệ và không theo tỉ lệ. Địa hình dùng [Moon Dusted 02](https://polyhaven.com/a/moon_dusted_02) của Greg Zaal, Rico Cilliers và Jenelle van Heerden, CC0, bản WebP từ Games/Orbit.
