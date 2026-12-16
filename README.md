# Kiến thức khoa học cơ bản · Basic science knowledge

Short bilingual (Vietnamese and English) lessons on basic physics, chemistry and biology. Each lesson has an interactive Three.js illustration. Site: https://knowledge.solo.engineer

## How it works

The Lean 4 files in `Knowledge/` are the only source of lesson facts and text. `lake exe export` writes `build/knowledge.json`, and `scripts/render.mjs` turns that into static HTML in `dist/`. There is no framework and no npm dependency.

## Commands

```
export PATH="$HOME/.elan/bin:$PATH"
npm run build      # lake build, export the JSON, render dist/
npm run check      # headless browser checks of dist/ (Playwright)
npm run release    # build, then check
node scripts/render.mjs --selftest
```

## Add a lesson

1. Fill `Knowledge/Data/Lessons/<Module>.lean` with the facts and the lesson text (both `vi` and `en`).
2. Add the scene `web/static/assets/scenes/<slug>.js` (the `ctx` API is in `web/static/assets/js/scene-runner.js`).
3. Run `npm run release`.

## Deploy

```
npx wrangler pages deploy dist
```

Set `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID` in the environment. Never commit them.

## Credit

Co-authored with Claude (Anthropic).
