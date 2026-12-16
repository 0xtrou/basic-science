# Basic Science · Kiến thức khoa học cơ bản

Free bilingual (Vietnamese and English) courses in physics, chemistry and biology, checked against the pre-2016 Vietnamese textbooks. Every lesson has an interactive Three.js simulation computed from the lesson's own facts. Site: https://knowledge.solo.engineer

## How it works

The Lean 4 files in `Knowledge/` are the only source of lesson facts and text. `lake exe export` writes `build/knowledge.json`, and `scripts/render.mjs` turns that into static HTML in `dist/`. There is no framework and no npm dependency.

## Commands

```
export PATH="$HOME/.elan/bin:$PATH"
npm run build      # lake build, export the JSON, render dist/
npm run check      # headless browser checks of dist/ (Playwright)
npm run release    # build (release export), unit tests, then check
npm test           # simulation unit tests (tests/sim)
node scripts/render.mjs --selftest
```

## Add a lesson

1. Fill `Knowledge/Data/Lessons/<Module>.lean` with the facts and the lesson text (both `vi` and `en`).
2. Add the scene `web/static/assets/scenes/<slug>.js` (the `ctx` API is in `web/static/assets/js/scene-runner.js`).
3. Run `npm run release`.

## Deploy

```
npx wrangler pages deploy dist --project-name knowledge-solo-engineer --branch main
```

## Optional tools

`scripts/gen-images.mjs` generates one illustration per lesson and `scripts/review.mjs` asks a language model to review each lesson's facts. Both read `SOLO_ENGINEER_API_URL` and `SOLO_ENGINEER_API_KEY` from the environment (any OpenAI-compatible endpoint); neither is needed to build the site.

## License

MIT, see `LICENSE`. Vendored third-party files keep their own licences: Goozz UI (`web/static/vendor/goozz/`, MIT) and the Goozz Sans fonts (SIL Open Font License). Three.js is loaded from a CDN under its MIT licence.

Set `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID` in the environment. Never commit them.

## Credit

Co-authored with Claude (Anthropic).
