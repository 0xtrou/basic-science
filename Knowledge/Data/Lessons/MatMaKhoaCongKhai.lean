import Knowledge.Basic
namespace Knowledge.Data.MatMaKhoaCongKhai
open Knowledge

private def rsaSrc : Source := { subject := .toan, lop := 0, ext := some "Rivest, R. L., Shamir, A. and Adleman, L. (1978). A method for obtaining digital signatures and public-key cryptosystems. Communications of the ACM 21(2), 120-126." }

def facts : List Fact := [
  { id := "rsa-khoa", concept := "mat-ma-rsa",
    statement := ⟨"Khóa công khai là cặp $(n, e)$ với $n = pq$; khóa riêng $d$ thỏa $ed \\equiv 1 \\pmod{(p - 1)(q - 1)}$.", "The public key is the pair $(n, e)$ with $n = pq$; the private key $d$ satisfies $ed \\equiv 1 \\pmod{(p - 1)(q - 1)}$."⟩,
    sources := [rsaSrc] },
  { id := "rsa-ma-giai", concept := "mat-ma-rsa",
    statement := ⟨"Mã hóa $c = m^{e} \\bmod n$, giải mã $m = c^{d} \\bmod n$.", "Encryption is $c = m^{e} \\bmod n$, decryption is $m = c^{d} \\bmod n$."⟩,
    sources := [rsaSrc] },
  { id := "rsa-vi-du", concept := "mat-ma-rsa",
    statement := ⟨"Với $n = 33$ và $e = 3$, tin $7$ thành $13$ vì $343 = 10 \\times 33 + 13$; giải lại $13^{7} \\bmod 33 = 7$.", "With $n = 33$ and $e = 3$, the message $7$ becomes $13$ because $343 = 10 \\times 33 + 13$; decrypting gives $13^{7} \\bmod 33 = 7$."⟩,
    quantity := some ⟨13, 0, ""⟩,
    sources := [rsaSrc] },
  { id := "rsa-do-kho", concept := "mat-ma-rsa",
    statement := ⟨"Độ an toàn dựa trên việc phân tích $n$ thành $p$ và $q$ là quá lâu khi hai số nguyên tố đủ lớn và chưa có thuật toán nhanh trên máy tính thường.", "Security rests on factoring $n$ into $p$ and $q$ being far too slow when both primes are large, with no fast algorithm known on ordinary computers."⟩,
    sources := [rsaSrc] }
]

def lesson : Option Lesson := some {
  slug := "mat-ma-khoa-cong-khai"
  description := ⟨"Giải thích RSA: khóa công khai (n, e) dùng để mã hóa, khóa riêng d để giải mã, và vì sao phân tích số lớn giữ được bí mật.", "Explain RSA: the public key (n, e) encrypts, the private key d decrypts, and why factoring big numbers keeps the secret safe."⟩
  lead := ⟨"Làm sao gửi một tin nhắn bí mật qua mạng cho người chưa từng gặp, mà kẻ nghe lén không đọc được? RSA trả lời bằng số học: công bố ổ khóa, nhưng giữ riêng chìa.", "How do you send a secret message over the internet to someone you have never met, so an eavesdropper cannot read it? RSA answers with arithmetic: publish the padlock, but keep the key private."⟩
  concepts := ["mat-ma-rsa"]
  core := [
    ⟨"Khóa công khai là cặp $(n, e)$ với $n = pq$ là tích của hai số nguyên tố; ai cũng có thể dùng nó để mã hóa.", "The public key is the pair $(n, e)$, where $n = pq$ is the product of two primes; anyone can use it to encrypt."⟩,
    ⟨"Mã hóa là $c = m^{e} \\bmod n$, còn giải mã là $m = c^{d} \\bmod n$ với khóa riêng $d$ chỉ chủ khóa biết.", "Encryption is $c = m^{e} \\bmod n$, and decryption is $m = c^{d} \\bmod n$ using the private $d$, known only to the key owner."⟩,
    ⟨"Bí mật nằm ở chỗ: biết $n$ mà không biết $p$ và $q$ thì rất khó tìm được $d$. Khi $p$ và $q$ đủ lớn, phân tích $n$ thành thừa số là quá lâu.", "The secret lies here: knowing $n$ without $p$ and $q$ makes $d$ very hard to find. When $p$ and $q$ are large, factoring $n$ takes far too long."⟩,
    ⟨"Ví dụ rất nhỏ $n = 33$, $e = 3$: tin $m = 7$ được mã thành $c = 13$, và $13^{7} \\bmod 33 = 7$ trả lại tin gốc.", "In the tiny example $n = 33$, $e = 3$: the message $m = 7$ becomes $c = 13$, and $13^{7} \\bmod 33 = 7$ returns the original."⟩]
  sections := [
    { heading := ⟨"Mã hóa và giải mã bằng lũy thừa dư", "Encryption and decryption with modular powers"⟩, paras := [
      ⟨"Hãy tưởng tượng một chiếc đồng hồ có $33$ số: lũy thừa rồi quay về số dư, con số lại vòng về chỗ cũ. Đó là số học đồng dư, và RSA dùng nó để biến tin $m$ thành mã $c$ rồi quay lại tin gốc.",
       "Imagine a clock with $33$ positions: raise a number to a power, then keep only the remainder, and the count wraps around. That is modular arithmetic, and RSA uses it to turn a message $m$ into a code $c$ and back."⟩,
      ⟨"$c \\equiv m^{e} \\pmod{n}, \\qquad m \\equiv c^{d} \\pmod{n}$", "$c \\equiv m^{e} \\pmod{n}, \\qquad m \\equiv c^{d} \\pmod{n}$"⟩,
      ⟨"Trong đó $m$ là tin (một số nguyên từ $0$ đến $n - 1$), $c$ là mã, $n = pq$ là môđun, $e$ là số mũ công khai và $d$ là số mũ riêng. Hai số mũ gắn với nhau bởi $ed \\equiv 1 \\pmod{(p - 1)(q - 1)}$. Mô hình giả định $p$ và $q$ là số nguyên tố và $m < n$.",
       "Here $m$ is the message (an integer from $0$ to $n - 1$), $c$ is the code, $n = pq$ is the modulus, $e$ is the public exponent and $d$ is the private exponent. The two exponents are linked by $ed \\equiv 1 \\pmod{(p - 1)(q - 1)}$. The model assumes $p$ and $q$ are prime and $m < n$."⟩] },
    { heading := ⟨"Ví dụ với $n = 33$", "Worked example with $n = 33$"⟩, paras := [
      ⟨"Chọn $p = 3$ và $q = 11$, ta có $n = 33$ và $(p - 1)(q - 1) = 2 \\times 10 = 20$. Chọn $e = 3$ vì nó nguyên tố cùng nhau với $20$. Vì $3 \\times 7 = 21 = 1 + 20$, nên $d = 7$.",
       "Choose $p = 3$ and $q = 11$, so $n = 33$ and $(p - 1)(q - 1) = 2 \\times 10 = 20$. Pick $e = 3$, which is coprime to $20$. Since $3 \\times 7 = 21 = 1 + 20$, we get $d = 7$."⟩,
      ⟨"Mã hóa tin $m = 7$: $7^{3} = 343 = 10 \\times 33 + 13$, nên $c = 13$.", "Encrypting $m = 7$: $7^{3} = 343 = 10 \\times 33 + 13$, so $c = 13$."⟩,
      ⟨"Giải mã $c = 13$ cần tính $13^{7} \\bmod 33$. Bình phương dần: $13^{2} \\equiv 4$, $13^{4} \\equiv 16$, $13^{6} = 13^{4} \\cdot 13^{2} \\equiv 16 \\cdot 4 = 64 \\equiv 31$, và $13^{7} = 13^{6} \\cdot 13 \\equiv 31 \\cdot 13 = 403 \\equiv 7$.",
       "To decrypt $c = 13$, compute $13^{7} \\bmod 33$ by repeated squaring: $13^{2} \\equiv 4$, $13^{4} \\equiv 16$, $13^{6} = 13^{4} \\cdot 13^{2} \\equiv 16 \\cdot 4 = 64 \\equiv 31$, and $13^{7} = 13^{6} \\cdot 13 \\equiv 31 \\cdot 13 = 403 \\equiv 7$."⟩,
      ⟨"Kết quả là $7$: tin gốc quay về đúng như cũ. Phép mã hóa là một-một trên các số từ $0$ đến $32$, nên hai tin khác nhau không bao giờ cho cùng một mã.", "The result is $7$: the original message comes back exactly. The encoding is one-to-one on the numbers from $0$ to $32$, so two different messages never share a code."⟩] },
    { heading := ⟨"Vì sao khó bẻ khóa?", "Why breaking it is hard"⟩, paras := [
      ⟨"Kẻ nghe lén thấy $n = 33$ và $e = 3$. Để có $d$, họ cần $(p - 1)(q - 1)$, tức phải phân tích $33 = 3 \\times 11$. Với $33$ việc này nhanh đến mức làm nhẩm được; với khóa thật, $p$ và $q$ có hàng trăm chữ số và chưa có thuật toán nhanh trên máy tính thường.",
       "An eavesdropper sees $n = 33$ and $e = 3$. To get $d$, they need $(p - 1)(q - 1)$, which means factoring $33 = 3 \\times 11$. For $33$ this is quick enough to do in one's head; for a real key, $p$ and $q$ have hundreds of digits and no fast algorithm is known on ordinary computers."⟩],
      table := some {
        caption := ⟨"Ví dụ đồ chơi và khóa thật", "Toy example and real keys"⟩
        header := [⟨"Đại lượng", "Quantity"⟩, ⟨"Ví dụ $n = 33$", "Example $n = 33$"⟩, ⟨"Khóa thật", "Real key"⟩]
        rows := [
          [⟨"Số nguyên tố $p$, $q$", "Primes $p$, $q$"⟩, ⟨"$3$ và $11$", "$3$ and $11$"⟩, ⟨"Đủ lớn để khó phân tích", "Large enough to be hard to factor"⟩],
          [⟨"Môđun $n = pq$", "Modulus $n = pq$"⟩, ⟨"$33$", "$33$"⟩, ⟨"Hàng trăm chữ số", "Hundreds of digits"⟩],
          [⟨"Đệm ngẫu nhiên", "Random padding"⟩, ⟨"Không có", "None"⟩, ⟨"Có", "Yes"⟩]] } },
    { heading := ⟨"RSA dùng trên mạng như thế nào?", "How RSA is used on the internet"⟩, paras := [
      ⟨"Trên web ngày nay, hai bên thường thỏa thuận khóa chung bằng một phương pháp khóa công khai khác (Diffie-Hellman), còn RSA chủ yếu dùng cho chữ ký số để máy chủ chứng minh mình là ai. Phần dữ liệu lớn được mã hóa bằng khóa chung vì cách này nhanh hơn. Khi ký, người ký dùng khóa riêng, còn ai cũng kiểm tra được bằng khóa công khai.",
       "On today's web the two sides usually agree on a shared key with a different public-key method (Diffie-Hellman), while RSA is mainly used for digital signatures that let a server prove who it is. The bulk of the data is encrypted with the shared key because that is faster. To sign, the signer uses the private key, and anyone can check with the public key."⟩,
      ⟨"Một máy tính lượng tử đủ lớn về lý thuyết có thể phân tích $n$ nhanh, và khi đó RSA với khóa đủ dài không còn an toàn.", "A large enough quantum computer could in principle factor $n$ quickly, and then RSA would no longer be secure."⟩] }
  ]
  confusions := [
    ⟨"Biết cách khóa không có nghĩa là biết cách mở: khóa công khai $(n, e)$ chỉ dùng để khóa, muốn mở phải có $d$, mà tìm $d$ đòi hỏi phân tích $n$.", "Knowing how the lock works does not mean you can open it: the public key $(n, e)$ only locks, and opening needs $d$, which requires factoring $n$."⟩,
    ⟨"Giấu thuật toán không phải là mã hóa: thuật toán RSA được công bố từ năm $1978$, còn bí mật chỉ nằm ở khóa riêng $d$.", "Hiding the algorithm is not encryption: RSA was published in $1978$, and its secret lies only in the private key $d$."⟩,
    ⟨"RSA không mã hóa toàn bộ dữ liệu trang web: trên web nó chủ yếu dùng để ký, còn dữ liệu được mã hóa bằng một khóa chung vì cách đó nhanh hơn nhiều.", "RSA does not encrypt all website data: on the web it is mainly used for signatures, and the data is encrypted with a shared key because that is much faster."⟩]
  selfCheck := [
    { q := ⟨"Với $n = 33$ và $e = 3$, tin $m = 2$ được mã thành $c$ bằng bao nhiêu?", "With $n = 33$ and $e = 3$, what is the code $c$ for the message $m = 2$?"⟩,
      a := ⟨"$c = 2^{3} \\bmod 33 = 8$, vì $8 < 33$ nên không cần rút gọn thêm.", "$c = 2^{3} \\bmod 33 = 8$, since $8 < 33$ needs no further reduction."⟩ },
    { q := ⟨"Cũng với $n = 33$ và $d = 7$, giải mã mã $c = 17$ cho ra tin nào?", "Also with $n = 33$ and $d = 7$, which message does the code $c = 17$ decrypt to?"⟩,
      a := ⟨"$17^{7} \\bmod 33 = 8$, nên tin gốc là $m = 8$. Lưu ý $17 = 8^{3} \\bmod 33$.", "$17^{7} \\bmod 33 = 8$, so the original message is $m = 8$. Note that $17 = 8^{3} \\bmod 33$."⟩ },
    { q := ⟨"Vì sao kẻ nghe lén có thể tìm $d$ rất dễ khi $n = 33$, nhưng khó với khóa thật?", "Why can an eavesdropper find $d$ easily when $n = 33$, but not for a real key?"⟩,
      a := ⟨"Vì $33 = 3 \\times 11$ nên $(p - 1)(q - 1) = 20$ và $d = 7$ tìm được ngay. Với khóa thật, phải phân tích $n$ thành $p$ và $q$, việc này chưa có cách nhanh trên máy tính thường.", "Because $33 = 3 \\times 11$, we get $(p - 1)(q - 1) = 20$ and $d = 7$ at once. For a real key, one must factor $n$ into $p$ and $q$, and no fast method is known on ordinary computers."⟩ }]
  scene := {
    alt := ⟨"Hai vòng 33 điểm: tia hồng nối tin m với mã c = m³ mod 33; các tia mờ là những tin khác.", "Two rings of 33 points: a pink ray joins message m to its code c = m³ mod 33, and faint rays show the others."⟩
    altLong := ⟨"Vòng trong là 33 tin có thể gửi, vòng ngoài là 33 mã; tia hồng nối tin đang chọn với mã của nó, cạnh đồ thị c theo m từ 0 đến 32.", "Inner ring: 33 possible messages; outer ring: 33 codes. A pink ray joins the chosen message to its code, beside a graph of c against m from 0 to 32."⟩
    caption := ⟨"Kéo $m$ từ $0$ đến $32$ để thấy $c = m^{3} \\bmod 33$; với $m = 7$ thì $c = 13$. Đây là RSA rất nhỏ với $p = 3$ và $q = 11$ chỉ để minh họa; khóa thật lớn hơn nhiều và có đệm ngẫu nhiên.", "Drag $m$ from $0$ to $32$ to see $c = m^{3} \\bmod 33$; with $m = 7$, $c = 13$. This is a tiny RSA with $p = 3$ and $q = 11$, for illustration only; real keys are far larger and use random padding."⟩
    labels := [⟨"first", ⟨"m", "m"⟩⟩, ⟨"result", ⟨"c", "c"⟩⟩]
    data := []
  }
}
end Knowledge.Data.MatMaKhoaCongKhai
