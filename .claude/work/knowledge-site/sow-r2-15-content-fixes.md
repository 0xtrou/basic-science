# SOW-R2-15: apply LLM review fixes (errors) to Lean lesson data

Input: `.claude/work/knowledge-site/review/<slug>.json` (findings from scripts/review.mjs) and `review/REPORT.md`.

## Do
1. For EVERY finding with `"severity": "error"` (15 total, in adn-di-truyen, anh-sang-khuc-xa, bang-tuan-hoan, day-hoat-dong-hoa-hoc, dien-tu, dong-dien-va-dien-tro, kim-loai-dan-dien-va-chat-tro, lien-ket-hoa-hoc, nang-luong): edit the matching field in `Knowledge/Data/Lessons/<Module>.lean`, BOTH `vi` and `en` sides, following the finding's `suggestion` (adapt wording to the plain, warm, general-public tone and pre-2016 textbook terms; keep meaning exact). Where the finding says the same error repeats in another field/fact ("Lỗi lặp lại ở…", "Sửa cả…"), fix those too.
2. Keep every `{q:...}` placeholder and `[..](lesson:..)` link working; keep list lengths within lesson-shape rules (core 3–5, selfCheck 2–3, confusions ≥1).
3. Warnings/notes: apply ONLY those that fix a factual error or an overgeneralisation that would mislead (same tone rules). Skip pure style/wording preferences. List each warning you applied or skipped (one line each, with reason) in your reply.
4. `lake build && lake exe export --release` must pass. Then `node scripts/render.mjs && node scripts/check.mjs --home-only`.

## Do not touch
Basic.lean, Check.lean, All.lean, Concepts.lean, Plan.lean, Datasets.lean, any JS/CSS/templates/scripts, scene `labels` keys (texts may change, keys not), scene `facts`/`data`.
