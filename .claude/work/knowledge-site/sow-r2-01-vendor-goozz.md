# SOW R2-01: vendor the Goozz CSS and fonts

Read `plan-r2.md` sections 1 and 2 first. Owner's own MIT library (copyright 0xtrou); fonts are SIL OFL 1.1.

## Goal
Self-host `@goozz-ui/ui@0.27.2` CSS and only the five font files we use, under `web/static/vendor/goozz/`. No code changes elsewhere.

## Source
`/tmp/claude-0/s/849508895067/scratchpad/goozz-pkg/package/` (called `PKG` below). If it is gone: `mkdir -p /tmp/claude-0/s/849508895067/scratchpad/goozz-dl && cd /tmp/claude-0/s/849508895067/scratchpad/goozz-dl && npm pack @goozz-ui/ui@0.27.2 && tar xzf *.tgz` and use `package/` there. Confirm `PKG/package.json` says `"version": "0.27.2"`.

## Files you create (exactly)
```
web/static/vendor/goozz/goozz.css      byte-for-byte copy of PKG/dist/goozz.css
web/static/vendor/goozz/fonts.css      trimmed (see below)
web/static/vendor/goozz/LICENSE        copy of PKG/LICENSE (MIT)
web/static/vendor/goozz/VERSION        one line: @goozz-ui/ui 0.27.2
web/static/vendor/goozz/fonts/GoozzSansText-Regular.woff2
web/static/vendor/goozz/fonts/GoozzSansText-Italic.woff2
web/static/vendor/goozz/fonts/GoozzSansText-Medium.woff2
web/static/vendor/goozz/fonts/GoozzSansText-Bold.woff2
web/static/vendor/goozz/fonts/GoozzSansDisplay-Bold.woff2
web/static/vendor/goozz/fonts/OFL-GoozzSans.txt     copy of PKG/dist/fonts/OFL-GoozzSans.txt
```
Copy the font files unmodified (SIL OFL Reserved Font Name: no renaming, no editing, licence file shipped).

## fonts.css
Start from `PKG/dist/fonts.css`. Keep the top comment (it names the licence) and exactly these five `@font-face` lines, copied verbatim from the original, nothing else (no Goozz Paper, no other weights):
- Goozz Sans Text 400 normal, 400 italic, 500 normal, 700 normal
- Goozz Sans Display 700 normal

Easy way: `grep` the original for the lines containing `GoozzSansText-Regular.woff2`, `GoozzSansText-Italic.woff2`, `GoozzSansText-Medium.woff2`, `GoozzSansText-Bold.woff2` (not `BoldItalic`), `GoozzSansDisplay-Bold.woff2` (not `BoldItalic`). The `url("./fonts/…")` paths stay as they are (they resolve next to `fonts.css`).

## _headers
Edit `web/static/_headers`: keep the existing rules and append
```
/vendor/*
  Cache-Control: public, max-age=86400
/assets/models/*
  Cache-Control: public, max-age=3600
  Content-Type: model/gltf-binary
```
Careful: `Content-Type: model/gltf-binary` must apply only to `.glb`. Use the pattern `/assets/models/*.glb` for the Content-Type rule and leave `index.json` alone, so write the last block as two blocks: `/assets/models/*` with only the Cache-Control line, and `/assets/models/*.glb` with only the Content-Type line.

## Acceptance (run all, report outputs)
```
cd /home/user/knowledge-solo-engineer
cmp web/static/vendor/goozz/goozz.css /tmp/claude-0/s/849508895067/scratchpad/goozz-pkg/package/dist/goozz.css && echo SAME
grep -c '@font-face' web/static/vendor/goozz/fonts.css          # expect 5
grep -c 'Paper' web/static/vendor/goozz/fonts.css                # expect 0
for f in $(grep -o 'fonts/[A-Za-z-]*\.woff2' web/static/vendor/goozz/fonts.css); do test -s web/static/vendor/goozz/$f && echo ok $f; done   # 5 lines "ok"
du -sh web/static/vendor/goozz                                    # expect roughly 700K
```
Vietnamese glyph coverage test (Playwright is installed for `scripts/check.mjs`; write this as a throwaway file in `/tmp/claude-0/s/849508895067/scratchpad/glyph-test.mjs`, not in the repo, and run it from the repo root with `node`): start a static file server on `web/static` (or open `file://` URLs), load a page with `<link rel=stylesheet href=vendor/goozz/fonts.css>`, wait for `document.fonts.load('16px "Goozz Sans Text"')`, then in the page:
```js
const text = 'ăâđêôơưạảấầẩẫậắằẳẵặẹẻẽếềểễệỉịọỏốồổỗộớờởỡợụủứừửữựỳỵỷỹ₂⁻×·Ω°→';
const w = (fallback) => { const c = document.createElement('canvas').getContext('2d'); c.font = `16px "Goozz Sans Text", ${fallback}`; return c.measureText(text).width; };
console.log(w('serif'), w('monospace'));   // equal widths => every glyph comes from Goozz Sans; different => some glyph is missing
```
Report both numbers. If they differ, also report which characters are missing (test one character at a time) but do not try to fix the font. Opus decides.

## Do not touch
Everything except `web/static/vendor/goozz/**` and `web/static/_headers`. Do not edit `goozz.css`. Do not commit.
