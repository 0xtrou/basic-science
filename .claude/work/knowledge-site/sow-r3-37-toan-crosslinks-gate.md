# SOW R3-37: Toán học, liên kết chéo, độ phủ định lý và cổng cuối (after SOW 31 to 36)

Run after all of SOW 31 to 36 are accepted and committed. Read `brief-r3.md` and `sow-r3-00f-math-registry.md` (sections 4 and 9). This SOW changes **no scene, no sim and no fact**. It only adds links in lesson text, runs the theorem-coverage pass and the final math gate. One implementer (Haiku class), one commit by the coordinator.

## 1. Files you may touch
- All 16 math lesson files `Knowledge/Data/Lessons/{SoNguyenVaSoNguyenTo,PhanSoVaPhanTram,BieuThucVaPhuongTrinh,HamSoBacNhatVaDoThi,GocTamGiacVaDienTich,DinhLyPytago,TamGiacDongDang,DuongTronVaSoPi,LuongGiac,PhuongTrinhBacHai,LuyThuaVaLogarit,DaySoVaCapSo,ToHopVaXacSuat,ThongKeVaPhanPhoi,DaoHam,TichPhan}.lean` (check the actual module names in the tree before editing): only `Text` strings in `lead`, `core`, `sections` (add `{link:slug}` markers in the existing link form of the repo; copy the form from an existing lesson that already links).
- The physics, chemistry and quantum lessons listed in section 3 below (links only, one added sentence each at most).
- Nothing else. Do not edit `Check.lean`, `Plan.lean`, `Concepts.lean`, scenes, sims, tests, facts or `lessonConcepts`.

## 2. Links inside math (add, one short sentence each, only where it reads naturally)
Check each slug exists in `Knowledge/Data/Plan.lean`, and that the target's stage is not higher than the source's stage for a `prereq`-style link (links in text have no such rule, but stay sensible).

| from | to | sentence idea (vi) |
|---|---|---|
| tam-giac-dong-dang | dinh-ly-pytago, goc-tam-giac-va-dien-tich | "Phóng to tam giác vuông vẫn thỏa Pytago." / "Diện tích tam giác như đã biết." |
| luong-giac | dinh-ly-pytago, tam-giac-dong-dang, duong-tron-va-so-pi | sin² + cos² = 1 là Pytago; tỉ số không đổi vì đồng dạng; đường tròn đơn vị. |
| duong-tron-va-so-pi | dinh-ly-pytago, goc-tam-giac-va-dien-tich | khoảng cách tới tâm bằng Pytago; diện tích. |
| phuong-trinh-bac-hai | bieu-thuc-va-phuong-trinh, ham-so-bac-nhat-va-do-thi, dinh-ly-pytago | từ bậc nhất sang bậc hai; đồ thị; căn thức. |
| luy-thua-va-logarit | phan-so-va-phan-tram, phuong-trinh-bac-hai | phần trăm và lãi; hàm bậc hai so với hàm mũ. |
| day-so-va-cap-so | luy-thua-va-logarit, phan-so-va-phan-tram | cấp số nhân là lũy thừa; số thập phân vô hạn tuần hoàn. |
| to-hop-va-xac-suat | luy-thua-va-logarit, phan-so-va-phan-tram | 2¹⁰ chuỗi; xác suất là phân số. |
| thong-ke-va-phan-phoi | to-hop-va-xac-suat, day-so-va-cap-so | Galton dùng tam giác Pascal; trung bình. |
| dao-ham | ham-so-bac-nhat-va-do-thi, phuong-trinh-bac-hai | độ dốc đường thẳng; đỉnh parabol là nơi đạo hàm bằng 0. |
| tich-phan | dao-ham, day-so-va-cap-so | phép ngược; tổng bình phương và cấp số. |
| so-nguyen-va-so-nguyen-to, phan-so-va-phan-tram, bieu-thuc-va-phuong-trinh, ham-so-bac-nhat-va-do-thi | the next lesson in the course where the text already says "ở bài sau" | optional; skip if no natural sentence exists |

## 3. Links to and from the originals (math lesson to original; original to math, one sentence each)
Original slugs (verified in `Plan.lean`): `do-luong-va-don-vi`, `chuyen-dong-va-luc`, `nang-luong`, `song-va-am-thanh`, `axit-bazo-muoi`, `hat-nhan-va-phong-xa`, and the quantum lessons `nguyen-ly-bat-dinh`, `hat-trong-hop` (re-check the quantum slugs; pick the one whose text mentions probability).
| math lesson | link to | sentence idea |
|---|---|---|
| ham-so-bac-nhat-va-do-thi | chuyen-dong-va-luc | đồ thị quãng đường theo thời gian là đường thẳng khi vận tốc không đổi. |
| luong-giac | song-va-am-thanh | đường sin là hình dạng sóng. |
| phuong-trinh-bac-hai | chuyen-dong-va-luc | ném bóng là chuyển động có gia tốc. |
| luy-thua-va-logarit | axit-bazo-muoi, hat-nhan-va-phong-xa | pH là logarit; chu kì bán rã là lũy thừa của 1/2. |
| to-hop-va-xac-suat | the quantum lesson on probability | xác suất trong cơ học lượng tử. |
| thong-ke-va-phan-phoi | do-luong-va-don-vi | sai số đo và độ lệch chuẩn. |
| dao-ham, tich-phan | chuyen-dong-va-luc, nang-luong | vận tốc là đạo hàm của quãng đường; công là diện tích dưới đồ thị lực. |
Reverse links (the original lesson points to the math lesson): add one sentence to `chuyen-dong-va-luc` (hàm bậc nhất, đạo hàm), `song-va-am-thanh` (lượng giác), `axit-bazo-muoi` (logarit), `hat-nhan-va-phong-xa` (lũy thừa) and the quantum lesson (xác suất). Edit only the lesson text of those files; keep every fact, scene and concept untouched. Write the vi sentence and a faithful en sentence; never use a textbook word.

## 4. Theorem coverage pass
Run `lake exe export` and read `build/knowledge.json`: for each math lesson list `claims` (1 to 3). Verify:
1. Each claim's `note` says in plain words what the theorem states, and does not claim more than the statement proves (for example `riemann_lt` must not say "converges"; `compound_10` must not say "exactly").
2. Each lesson page shows the block "Đã kiểm chứng bằng Lean / Checked in Lean" (look at the rendered HTML: `grep -c 'lean-claim' dist/bai/<slug>/index.html`).
3. `statement` strings are legible (no huge terms). Report any statement longer than 200 characters; the lesson note must then explain it.
4. No claim uses a theorem whose name suggests a different statement.
Report a table lesson / claims / statement lengths. Do not change theorem statements here; if one is wrong, report it to the coordinator.

## 5. Final math gate
```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
npm run release
node scripts/check.mjs
grep -rln "sách giáo khoa\|SGK\|textbook\|school book" dist | head
grep -rn "Lớp [0-9]\|Grade [0-9]" dist/toan-hoc dist/en/math dist/bai | grep -v "^Binary" | head
```
Expected: export shows 87 plan entries and 87 lessons (Lý 15, Hóa 15, Sinh 16, Địa 14, Lượng tử 11, Toán 16); `CHECK PASSED` in both languages; six course cards on the home page; the course page `/toan-hoc/` and `/en/math/` list 16 lessons in order; both greps print nothing; sim tests all green (`npm test`). Then a link check: for each `{link:slug}` added here, the target page exists (the build already fails on a bad slug; confirm it did not warn).

Screenshots at 1280 and 390: `/toan-hoc/`, the home page and two math lessons of your choice. Look for: the card tone, the badge colour, no layout break from the six-card grid, a `.lean-claim` block present. Report as in `brief-r3.md` section 7, plus the coverage table.
