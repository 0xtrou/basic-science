# Common brief for scene SOWs R2-07..12

You are an implementer in a git worktree of /home/user/knowledge-solo-engineer, branched from main at commit 03ccb53 or later. That commit includes the content fixes (SOW-15) in the lesson .lean files. Your work starts from that text: edit only what your SOW names, and keep every review fix already in place.

1. Read your SOW fully, plus the plan-r2.md sections it names. Edit only the files listed under "Files you own". Other SOWs are running in parallel on other lessons.
2. For library code, read and reuse web/static/assets/js/scene-runner.js and models.js. Copy the look of the reference scene dien-tu.js: plastic and wall materials, outline, contact shadow.
3. Build and test with PATH=$HOME/.elan/bin:$PATH:
   - `lake build && lake exe export --release && node scripts/render.mjs && node scripts/check.mjs --only <your slugs comma-separated>`
   - `npm test`
   - Playwright is pre-installed. Do not install it.
   - Take a screenshot of each of your scenes into /tmp/claude-0/s/849508895067/scratchpad/r2-scenes/<slug>.png at deviceScaleFactor 1, and look at it yourself.
4. If a model .glb is missing, the scene must still be complete with its built-in fallback mesh.
5. Never print environment variable values. Write no Claude, Anthropic or model names in any file.

COMMIT DIRECTIVE (overrides anything in the plan saying Opus commits): when done, commit only your owned files:
`git -c user.name=0xtrou -c user.email=109982124+0xtrou@users.noreply.github.com commit`
Use the message "<SOW id>: <short summary>", then a blank line, then exactly these trailers:
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_014FMJ3JunTmz7jrmj3SYC8B

Report back:
- the commit hash
- the check result lines and npm test result
- the screenshot paths
- anything in the SOW you could not do, and why
