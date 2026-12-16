# SOW R3-30: Cross-link pass and final release export (last step, sequential)

Runs after all five content waves (SOW 01 to 29) are merged and green. One implementer. Read `brief-r3.md` sections 0, 1, 3 (link rule) and 6.
Why: lesson SOWs may link only to the 14 originals, earlier waves and their own pair, so links to lessons that did not yet exist were left out. This pass adds them and fixes the old hard-coded numbering.

## Files you may edit
Only the lesson data files `Knowledge/Data/Lessons/*.lean` (all 71), and only the `paras`, `bullets`, `lead`, `confusions` text and doc comments (`/-- ... -/`). **Do not** change facts, quantities, ids, concept lists, `core`, `selfCheck` meaning, scene specs, or any shared file (`Basic`, `Check`, `All`, `Plan`, `Concepts`, `Datasets`, `Main`, `Verify`, render and check scripts, templates, CSS). If a needed change is outside this list, stop and report it.

## Task 1: replace hard-coded numbering (existing 14 lessons and any new text)
Per-course order changed (for example `kim-loai-dan-dien-va-chat-tro` was "Bài 4" overall and is now course lesson 4 in Hóa but the global numbers no longer mean anything). Run
`grep -rn "\[Bài [0-9]*\](lesson:\|\[Lesson [0-9]*\](lesson:\|Bài [0-9]\+\b\|Lesson [0-9]\+\b" Knowledge/Data/Lessons/*.lean`
and for every hit inside learner-visible text replace the link label by the target lesson's title, keeping the link target: `[Bài 4](lesson:kim-loai-dan-dien-va-chat-tro)` becomes `[Kim loại, dẫn điện và chất trơ](lesson:kim-loai-dan-dien-va-chat-tro)` with the exact Vietnamese title from the plan row (registry section B and I5; for the 14 originals use the existing `Plan.lean` title); English: `[Lesson 4](...)` becomes `[<English title>](...)`. Plain-text "Bài N" without a link becomes the lesson title in quotes, or is reworded without a number. Doc comments of the form `(Bài 13, môn Sinh học, giai đoạn 2)` are rewritten to `(môn Sinh học, giai đoạn 2)`; do not renumber them.
Known hits from the draft: `BangTuanHoan.lean` (line about noble gases, link to lesson 4), `ChatBanDanVaChip.lean` (link to lesson 4), `AxitBazoMuoi.lean`, `DayHoatDongHoaHoc.lean`, `DienTu.lean`, `DongDienVaDienTro.lean` (text hits to check one by one: some are "Bài N" inside a quoted source or unit text, leave those if they are textbook `bai` references).

## Task 2: add cross-links to later lessons
Add at most **1 or 2** links per lesson (never more than 3), each inside an existing sentence or one short added sentence ("Xem thêm ..."), using the link syntax `[title](lesson:slug)` in both languages with the same slug. Only link where the target is a real prerequisite, application or the very same idea. Use the table below (source lesson on the left; an arrow to the target lesson). Skip an entry if the sentence does not fit naturally, and report skipped ones.

Vật lý
- `chuyen-dong-va-luc` → `ap-suat-va-luc-day` (pressure is force per area); `nang-luong` → `nhiet-va-nhiet-do`; `dong-dien-va-dien-tro` → `mach-dien-noi-tiep-song-song`; `anh-sang-khuc-xa` → `thau-kinh-va-mat`; `dien-tu` → `song-dien-tu-va-quang-pho`; `do-luong-va-don-vi` → `chuyen-dong-va-luc`; `nhiet-va-nhiet-do` → `chat-khi-va-nhiet-dong-luc`; `song-va-am-thanh` → `song-dien-tu-va-quang-pho`; `chat-ban-dan-va-chip` → `dai-nang-luong-va-led`; `hat-nhan-va-phong-xa` → `nguyen-tu-electron`.
Hóa học
- `nguyen-tu-electron` → `obitan-va-bang-tuan-hoan` ; `bang-tuan-hoan` → `obitan-va-bang-tuan-hoan`; `phan-ung-hoa-hoc` → `mol-va-tinh-toan-hoa-hoc`; `oxi-khong-khi-su-chay` → `hidrocacbon-va-nhien-lieu`; `nuoc-va-dung-dich` → `axit-bazo-muoi`; `day-hoat-dong-hoa-hoc` → `oxi-hoa-khu-va-pin-dien`; `hidrocacbon-va-nhien-lieu` → `ancol-axit-este`; `phan-ung-hoa-hoc` → `toc-do-phan-ung-va-can-bang`; `ancol-axit-este` → `polime-va-vat-lieu`; `hidrocacbon-va-nhien-lieu` → `bien-doi-khi-hau`.
Sinh học
- `te-bao` → `phan-tu-cua-su-song`, `van-chuyen-qua-mang`; `adn-di-truyen` → `gen-protein-va-dot-bien`; `phan-bao` → `adn-di-truyen`; `quang-hop` → `he-sinh-thai`; `ho-hap-te-bao` → `tuan-hoan-va-ho-hap`; `enzim-va-atp` → `tieu-hoa-va-dinh-duong`; `gen-protein-va-dot-bien` → `tien-hoa`; `vi-sinh-vat-va-mien-dich` → `tien-hoa`.
Địa lý
- `he-mat-troi` → `trai-dat-quay-mat-troi-mua`; `trai-dat-tu-quay` → `ban-do-va-toa-do`; `khi-quyen` → `khi-hau-va-dai-khi-hau`; `kien-tao-mang` → `dong-dat-va-nui-lua`; `vong-tuan-hoan-nuoc` → `thuy-trieu-va-dong-bien`; `khi-hau-va-dai-khi-hau` → `dat-va-sinh-quyen`, `thien-nhien-viet-nam`; `dat-va-sinh-quyen` → `he-sinh-thai`; `bien-doi-khi-hau` → `nhiet-va-nhiet-do`.
Lượng tử
- `giao-thoa-anh-sang` → `luong-tinh-song-hat`; `quang-dien-va-photon` → `nguyen-tu-bo-quang-pho`; `nguyen-tu-bo-quang-pho` → `luong-tinh-song-hat`, `hat-trong-hop`; `luong-tinh-song-hat` → `nguyen-ly-bat-dinh`; `hat-trong-hop` → `obitan-va-bang-tuan-hoan`; `nguyen-ly-bat-dinh` → `hieu-ung-duong-ham`, `may-tinh-luong-tu`; `obitan-va-bang-tuan-hoan` → `bang-tuan-hoan` (back-link to the Hóa course, one link); `dai-nang-luong-va-led` → `laze`; `laze` → `quang-dien-va-photon`; `may-tinh-luong-tu` → `nguyen-ly-bat-dinh`.
Cross-course links are allowed here only when both slugs are in the lists above. Do not link a lesson to itself, and never add a link inside a `selfCheck` question or a fact statement.

## Task 3: pending `scene.facts`
Grep each new scene's declared `facts` and `data` in the Lean `scene` blocks against the existing ids (`lake build` already fails on unknown ids; this step is only to confirm nothing was left with a TODO). If any lesson SOW left a note "TODO crosslink" or a placeholder string such as `TODO` or `XXX`, resolve it per the SOW text or report it: `grep -rn "TODO\|XXX\|FIXME" Knowledge/Data/Lessons/ web/static/assets/scenes web/static/assets/sim`.

## Task 4: final verification and release export
```
export PATH="$HOME/.elan/bin:$PATH"; cd /home/user/knowledge-solo-engineer
lake build
lake exe export --release
node scripts/render.mjs
npm test
node scripts/check.mjs
```
Expected: `lake build` no errors; release export succeeds (it fails if any lesson is still a stub); `build/knowledge.json` has 71 plan entries (Lý 15, Hóa 15, Sinh 16, Địa 14, Lượng tử 11), 71 lessons and 143 concepts; `render.mjs` produces every `/<course>/<slug>/` page in both languages with no broken `lesson:` links; `npm test` passes (all sim tests); `check.mjs` (needs network for the three.js CDN) passes for all slugs (report any scene that fails with the page error text). Also run `grep -rn "Claude\|Anthropic" Knowledge web scripts tests` and `grep -rnP "[\x{1F300}-\x{1FAFF}]" Knowledge web` and expect no hits.

## Report
Counts of links added per course, the skipped entries with the reason, files changed, and the output lines of the five commands. No commit.
