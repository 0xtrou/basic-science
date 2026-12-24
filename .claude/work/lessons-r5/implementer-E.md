# Lesson sheet E (wave 2)

Follow `brief.md`. In your practice and image file names, <letter> is E.

## chuoi-fourier

- Titles: Chuỗi Fourier / Fourier series. File `Knowledge/Data/Lessons/ChuoiFourier.lean`. Concept `chuoi-fourier`.
- Labels: `first` n / n · `result` Sₙ(π/2) / Sₙ(π/2). Slider 1 to 40. Example: 5 gives 1.0631.
- Model: square wave of height 1 built from the first n odd sines, S_n(x) = (4/π)·Σ_{k=1..n} sin((2k−1)x)/(2k−1), read at the middle of the flat top x = π/2: S_n = (4/π)(1 − 1/3 + 1/5 − …) with n terms, limit 1.
- Cover: n = 1 gives 4/π ≈ 1.2732 and n = 2 gives 0.8488, so the sum swings around 1 and closes in; sines of different frequencies are orthogonal, which is how each coefficient is found by an integral; timbre of an instrument is its mix of harmonics; JPEG uses the closely related cosine transform and drops weak high frequencies.
- Often misremembered: sóng có góc không thể ghép từ sóng sin; cộng thêm số hạng thì cái vọt ở chỗ nhảy biến mất; chuỗi Fourier chỉ dùng cho âm thanh.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `cf-khai-trien` | Hàm tuần hoàn đủ đều đặn viết được thành tổng các sóng sin và cos có tần số là bội nguyên của tần số gốc | none | ext:Tolstov, G. P. (1962). Fourier Series. Prentice-Hall. |
| `cf-song-vuong` | Sóng vuông biên độ 1 có chuỗi (4/π)(sin x + sin 3x/3 + sin 5x/5 + …) | none | ext:Tolstov, G. P. (1962). Fourier Series. Prentice-Hall. |
| `cf-n5` | Tại x = π/2, tổng 5 sóng sin lẻ đầu tiên là khoảng 1.0631, còn giới hạn là 1 | `⟨10631, -4, ""⟩` | ext:Tolstov, G. P. (1962). Fourier Series. Prentice-Hall. |
| `cf-gibbs` | Sát chỗ nhảy, tổng riêng luôn vọt quá khoảng 9 % độ lớn bước nhảy dù cộng bao nhiêu số hạng (hiện tượng Gibbs) | `⟨9, 0, "%"⟩` | ext:Hewitt, E. and Hewitt, R. E. (1979). The Gibbs-Wilbraham phenomenon: An episode in Fourier analysis. Archive for History of Exact Sciences 21, 129-160. |

## xich-markov

- Titles: Xích Markov / Markov chains. File `Knowledge/Data/Lessons/XichMarkov.lean`. Concept `xich-markov`.
- Labels: `first` n / n · `result` P(nắng) / P(sunny). Slider 0 to 15. Example: 3 gives 0.688.
- Model: illustrative weather chain: sunny after sunny 0.8, sunny after rainy 0.4, today is sunny: P_{n+1} = 0.8P_n + 0.4(1 − P_n), so P_n = 2/3 + (1/3)·0.4^n.
- Cover: table of n = 0..3: 1, 0.8, 0.72, 0.688; starting from a rainy day gives 0, 0.4, 0.56, 0.624, heading for the same 2/3; the balance is about long-run share, single days still flip; uses: board games, queues, and ranking web pages by a random surfer.
- Often misremembered: mưa nhiều ngày rồi thì mai chắc chắn phải nắng; cân bằng nghĩa là thời tiết ngừng thay đổi; điểm xuất phát quyết định mãi về sau.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `mk-dinh-nghia` | Xích Markov: xác suất của trạng thái kế tiếp chỉ phụ thuộc trạng thái hiện tại | none | ext:Norris, J. R. (1997). Markov Chains. Cambridge University Press. |
| `mk-ma-tran` | Phân phối sau một bước bằng phân phối hiện tại nhân ma trận chuyển, mỗi hàng của ma trận có tổng bằng 1 | none | ext:Norris, J. R. (1997). Markov Chains. Cambridge University Press. |
| `mk-ba-ngay` | Với xác suất 0.8 và 0.4, hôm nay nắng thì sau 3 ngày xác suất nắng là 0.688 | `⟨688, -3, ""⟩` | ext:Norris, J. R. (1997). Markov Chains. Cambridge University Press. |
| `mk-can-bang` | Phân phối dừng thỏa p = 0.8p + 0.4(1 − p), cho p = 2/3 dù bắt đầu từ trạng thái nào | none | ext:Norris, J. R. (1997). Markov Chains. Cambridge University Press. |

## mat-ma-khoa-cong-khai

- Titles: Mật mã khóa công khai RSA / Public-key cryptography: RSA. File `Knowledge/Data/Lessons/MatMaKhoaCongKhai.lean`. Concept `mat-ma-rsa`.
- Labels: `first` m / m · `result` c / c. Slider 0 to 32. Example: 7 gives 13.
- Model: toy RSA with primes 3 and 11: public key (33, 3), message m from 0 to 32, c = m³ mod 33; private exponent 7 because 3·7 = 21 = 1 + 20 and 20 = (3 − 1)(11 − 1).
- Cover: work 13^7 mod 33 step by step (13² ≡ 4, 13⁴ ≡ 16, 13⁶ ≡ 31, 13⁷ ≡ 7); no two messages share a code because the map is one-to-one; 33 is a toy, real keys have hundreds of digits and add random padding; browsers use public keys to agree on a fast shared key; signatures use the private key first; a large quantum computer would break RSA. Link to dong-du-va-so-hoc-dong-ho.
- Often misremembered: biết cách khóa là biết cách mở; mã hóa là giấu thuật toán; RSA mã hóa toàn bộ dữ liệu trang web.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `rsa-khoa` | Khóa công khai là cặp (n, e) với n = pq; khóa riêng d thỏa ed ≡ 1 (mod (p − 1)(q − 1)) | none | ext:Rivest, R. L., Shamir, A. and Adleman, L. (1978). A method for obtaining digital signatures and public-key cryptosystems. Communications of the ACM 21(2), 120-126. |
| `rsa-ma-giai` | Mã hóa c = mᵉ mod n, giải mã m = cᵈ mod n | none | ext:Rivest, R. L., Shamir, A. and Adleman, L. (1978). A method for obtaining digital signatures and public-key cryptosystems. Communications of the ACM 21(2), 120-126. |
| `rsa-vi-du` | Với n = 33 và e = 3, tin 7 thành 13 vì 343 = 10 · 33 + 13; giải lại 13⁷ mod 33 = 7 | `⟨13, 0, ""⟩` | ext:Rivest, R. L., Shamir, A. and Adleman, L. (1978). A method for obtaining digital signatures and public-key cryptosystems. Communications of the ACM 21(2), 120-126. |
| `rsa-do-kho` | Độ an toàn dựa trên việc phân tích n thành p và q là quá lâu khi hai số nguyên tố đủ lớn và chưa có thuật toán nhanh trên máy tính thường | none | ext:Rivest, R. L., Shamir, A. and Adleman, L. (1978). A method for obtaining digital signatures and public-key cryptosystems. Communications of the ACM 21(2), 120-126. |

## entropy-va-thong-tin

- Titles: Entropy và lượng thông tin / Entropy and information. File `Knowledge/Data/Lessons/EntropyVaThongTin.lean`. Concept `entropy-thong-tin`.
- Labels: `first` p / p · `result` H (bit) / H (bits). Slider 0 to 1. Example: 0.5 gives 1.
- Model: coin landing heads with probability p: H(p) = −p·log₂p − (1 − p)·log₂(1 − p), with 0·log₂0 taken as 0.
- Cover: p = 0.9 gives 0.469 bit, p = 0.25 gives 0.811 bit; choosing one of 8 equally likely boxes takes 3 bits, that is 3 yes/no questions; repetitive text compresses well, random data does not; password strength as entropy when chosen at random; entropy says nothing about meaning.
- Often misremembered: tin càng dài càng nhiều thông tin; entropy cao nghĩa là tin quan trọng; nén mãi thì tệp nhỏ mãi.

| id | fact (vi) | quantity | source |
|---|---|---|---|
| `en-bat-ngo` | Lượng thông tin của một kết quả có xác suất p là −log₂ p bit | none | ext:Shannon, C. E. (1948). A mathematical theory of communication. Bell System Technical Journal 27(3), 379-423. |
| `en-entropy` | Entropy là lượng thông tin trung bình của một nguồn: H = −Σ p log₂ p | none | ext:Shannon, C. E. (1948). A mathematical theory of communication. Bell System Technical Journal 27(3), 379-423. |
| `en-dong-xu` | Đồng xu cân có entropy 1 bit, là lớn nhất trong mọi đồng xu | `⟨1, 0, "bit"⟩` | ext:Shannon, C. E. (1948). A mathematical theory of communication. Bell System Technical Journal 27(3), 379-423. |
| `en-nen` | Không cách nén không mất mát nào đưa được độ dài trung bình xuống dưới entropy của nguồn | none | ext:Shannon, C. E. (1948). A mathematical theory of communication. Bell System Technical Journal 27(3), 379-423. |
