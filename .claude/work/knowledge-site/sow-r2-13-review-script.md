# SOW R2-13: `scripts/review.mjs` (LLM fact check of every lesson)

Read `plan-r2.md` section 1 and 10 (questions 1 and 3), `build/knowledge.json` (JSON contract in `plan.md` section 4) and `web/static/assets/js/format.js`. Independent of every other release-2 SOW; it only needs `build/knowledge.json` (`lake exe export`). Node 22, no dependencies, global `fetch`.

## Purpose
For each lesson ask a strong model to fact-check the Vietnamese and the English text against the pre-2016 Vietnamese textbooks (chương trình 2006) and standard science. Output findings and a report. It never edits Lean, never touches `dist/` or `web/`. Opus reads the report and edits Lean.

## Interface
```
node scripts/review.mjs [--in build/knowledge.json] [--out build/review] [--only slug1,slug2]
                        [--concurrency 2] [--timeout-s 240] [--backoff-ms 1000] [--api-url URL] [--selftest]
```
Environment: `SOLO_ENGINEER_API_URL` (here `https://llm.solo.engineer/v1`; a full `…/chat/completions` URL is also accepted: strip a trailing `/chat/completions` and trailing slashes to get the base, then call `base + '/chat/completions'`), `SOLO_ENGINEER_API_KEY` (sent as `Authorization: Bearer <key>`; never printed, never written, never in a thrown message: pass every string that may reach stdout, stderr or a file through `redact(s)` which replaces the key by `***`), `REVIEW_MODEL` (default `"auto/best-reasoning"`). `--api-url` overrides the env URL (used by the selftest).

## Behaviour
1. Read the JSON; `--only` filters `lessons` by slug (unknown slug: print a warning, continue).
2. Per lesson build the messages:
   - system (fixed string in the script): `You are a careful science editor. You check one bilingual (Vietnamese and English) lesson written for general readers against the pre-2016 Vietnamese textbooks (chương trình 2006: Vật lý 6-12, Hóa học 8-12, Sinh học 6-12) and against standard science. Check the Vietnamese text, the English text, and that they say the same thing. Report only real problems: wrong facts, wrong numbers or units, misleading simplifications, terminology that differs from the pre-2016 textbooks, translation mismatches. Do not report style or taste. Answer with ONLY a JSON object {"findings":[{"lessonSlug":string,"severity":"error"|"warning"|"note","field":string,"claim":string,"problem":string,"suggestion":string}]}. "field" is a path such as core[1].vi or sections[0].paras[2].en or confusions[0].en or selfCheck[1].a.vi. Use an empty list when you find no problem.`
   - user: JSON text of `{ slug, title, lead, core, sections, confusions, selfCheck, caption, facts }` where every `Text` is kept as `{vi,en}` (so the model can cite `field` paths), `{q:id}` placeholders are replaced by the formatted quantity of the fact in each language (`formatQuantity`), inline markup is simplified (`**x**` → `x`, `[label](lesson:slug)` → `label`), and `facts` is the list of facts of the lesson's concepts plus facts named in `scene.facts`, each `{ id, statement:{vi,en}, quantity: "<formatted vi> | <formatted en>" or null }`.
3. Request body: `{ model, messages }` only (no temperature, no response_format: the gateway model may reject them). Timeout `AbortSignal.timeout(timeout-s × 1000)`.
4. Retries: up to 4 attempts. Retry on network errors, timeouts, HTTP 429 and any 5xx. Delay `backoff-ms × 2^attempt` plus up to 25 % jitter, capped at 30 s; if the response has `Retry-After` (seconds) use `min(that, 60) s` instead. Other 4xx: no retry, status `error`. After the last attempt: status `error` with a short redacted reason.
5. Parse: `choices[0].message.content` string; strip a leading ```` ```json ```` fence and trailing ```` ``` ````; parse from the first `{` to the last `}`. Normalise every finding: force `lessonSlug` to the lesson slug; `severity` not in the allowed set becomes `note`; non-string fields become `""`; drop entries without `problem`. A parse failure is status `error` ("model answer was not valid JSON") and the raw answer (redacted, max 2000 chars) is stored in the per-lesson file under `raw`.
6. Concurrency: a simple worker pool, 2 at a time by default.
7. Files: `<out>/<slug>.json` = `{ lessonSlug, model, status: "ok"|"error", error?, raw?, findings: [...], reviewedAt: ISO string }`; `<out>/REPORT.md` (below). Create `<out>` if needed. Existing files are overwritten.
8. `REPORT.md` structure: `# Lesson review`; line `Model: <model>; lessons reviewed: X of Y; errors: Z`; if env vars are missing: `Not run: SOLO_ENGINEER_API_URL / SOLO_ENGINEER_API_KEY are not set.`; if every lesson ended in `error`: `The gateway was unreachable or rejected every request; no review was done.`; a table `| lesson | status | errors | warnings | notes |`; then per lesson with findings, sorted errors first: `## <slug>` and bullets `- [severity] field: claim, problem. Suggestion: …`.
9. Console: one line per lesson (`ok  nang-luong: 0 findings`, `ok  axit-bazo-muoi: 2 findings`, `ERR dien-tu: HTTP 503 after 4 attempts`), final line `review done: N findings in M lessons (report: build/review/REPORT.md)`.
10. Exit code 0 in every case where the script ran (also when the gateway is down or the env vars are missing). Exit 1 only for an unreadable/missing input JSON or an unknown flag.

## `--selftest` (no network, no key needed)
Starts a local `node:http` mock on an ephemeral port; builds a two-lesson sample `knowledge` in memory (write it to a temp dir, pass via `--in`), sets `SOLO_ENGINEER_API_KEY=SECRET-KEY-123` for the child run, `--backoff-ms 1`. Mock script: lesson A: first request → 429 with `Retry-After: 0`, then 200 with content wrapped in a ```` ```json ```` fence containing one finding with severity `"warning"` and one with severity `"bogus"`; lesson B: always 500. Assertions: A has status `ok`, two findings, the bogus severity became `note`, `lessonSlug` forced; B has status `error`; the mock saw `Authorization: Bearer SECRET-KEY-123` and never received a `temperature` field; `REPORT.md` exists and contains the table; the string `SECRET-KEY-123` appears in neither captured stdout/stderr nor any file under the temp output dir; exit code 0; a run with an empty `SOLO_ENGINEER_API_URL` and `--api-url` absent exits 0 and the report contains `Not run`. Print `SELFTEST OK` or `SELFTEST FAILED: <reason>` (exit 1).
Run the selftest by spawning `process.execPath` on this same file with the real arguments (so the real code path is tested).

## Acceptance
```
cd /home/user/knowledge-solo-engineer
node scripts/review.mjs --selftest                 # SELFTEST OK
node scripts/review.mjs --only nang-luong          # with the real env: writes build/review/nang-luong.json and REPORT.md; exit 0 even if the gateway answers 429/5xx
echo $?                                            # 0
grep -c "$SOLO_ENGINEER_API_KEY" build/review/* | grep -v ':0' ; echo "leak check done"   # no file listed before "leak check done"
```
If the real gateway is reachable, report the findings it produced for `nang-luong` (do not edit Lean). If it answers `429` with a usage limit, say so.

## Do not touch
Any file other than `scripts/review.mjs`. No dependency, no `package.json` change (Opus adds an npm script if wanted). Do not print or store the key. Do not commit.
