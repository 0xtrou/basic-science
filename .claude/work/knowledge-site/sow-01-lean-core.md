# SOW-01: Lean core (types, checks, concepts, plan, datasets, registry, export)

Read first: `plan.md` sections 1 to 4. Depends on: nothing. Parallel-safe: yes (with SOW-02; they share no files).
This SOW is a **verified copy**: the Lean files in `.claude/work/knowledge-site/ref/lean/` were compiled and negative-tested by the architect. Do not rewrite them; copy, build, test.

## Create (copy exactly, byte for byte)

From `/home/user/knowledge-solo-engineer/.claude/work/knowledge-site/ref/lean/` into `/home/user/knowledge-solo-engineer/`:
`lakefile.toml`, `lean-toolchain`, `Main.lean`, `Knowledge.lean`, and the whole `Knowledge/` folder (Basic, Check, Verify, All, Data/Concepts, Data/Plan, Data/Datasets, Data/Lessons/*.lean: 14 stubs).

```
cd /home/user/knowledge-solo-engineer
cp -r .claude/work/knowledge-site/ref/lean/. .
```
Also create `/home/user/knowledge-solo-engineer/.gitignore` if SOW-02 has not (content: `dist`, `build`, `.lake`, `node_modules`, `.wrangler`, `*.log`, `.DS_Store`, one per line); if it exists, only make sure those lines are present.

## Do not touch

`.claude/`, `web/`, `scripts/`, `package.json`. Do not edit any copied file except in the negative tests below (and restore them).

## Steps

1. `export PATH="$HOME/.elan/bin:$PATH"`; confirm `lean --version` prints 4.37.0.
2. Copy as above. 3. `lake build`. 4. `lake exe export`. 5. Negative tests (restore the file after each with `git checkout` is not available (no commits yet), so copy it back from `ref/lean`).

## Acceptance

```
cd /home/user/knowledge-solo-engineer && export PATH="$HOME/.elan/bin:$PATH"
lake build 2>&1 | tail -1
# expect: Build completed successfully (74 jobs).   (job count may differ by a few)
lake exe export
# expect: wrote build/knowledge.json (0 lessons)
python3 - <<'PY'
import json
d=json.load(open('build/knowledge.json'))
print(len(d['plan']), len(d['concepts']), len(d['facts']), sorted(d['datasets']))
r={x['key']:x['resistivity']['value'] for x in d['datasets']['resistivity']}
print(r['au'])
PY
# expect: 14 29 9 ['activitySeries', 'elements', 'media', 'reactions', 'resistivity', 'solutions']
#         2.44e-08
lake exe export --release; echo "exit=$?"
# expect: KIỂM TRA THẤT BẠI: ... "thiếu bài: nguyen-tu-electron" ... and exit=1
# Negative test A: break the resistivity order
sed -i 's|⟨"au", "Au", ⟨"Vàng", "Gold"⟩, ⟨244, -10|⟨"au", "Au", ⟨"Vàng", "Gold"⟩, ⟨144, -10|' Knowledge/Data/Datasets.lean
lake build 2>&1 | grep -E "KIỂM TRA|  - " ; cp .claude/work/knowledge-site/ref/lean/Knowledge/Data/Datasets.lean Knowledge/Data/Datasets.lean
# expect: KIỂM TRA DỮ LIỆU THẤT BẠI: and "  - điện trở suất phải tăng dần"
# Negative test B: reorder the activity series (swap the Zn and Fe lines)
python3 - <<'PY'
p='Knowledge/Data/Datasets.lean'; s=open(p).read()
a=[l for l in s.split('\n') if l.startswith('  ⟨"Zn"')][0]; b=[l for l in s.split('\n') if l.startswith('  ⟨"Fe", ⟨"Sắt"')][0]
s=s.replace(a,'@@A').replace(b,a).replace('@@A',b); open(p,'w').write(s)
PY
lake build 2>&1 | grep -E "  - " ; cp .claude/work/knowledge-site/ref/lean/Knowledge/Data/Datasets.lean Knowledge/Data/Datasets.lean
# expect: "  - dãy hoạt động sai thứ tự" (and maybe the câu nhớ line)
lake build 2>&1 | tail -1
# expect: Build completed successfully
diff -r .claude/work/knowledge-site/ref/lean/Knowledge Knowledge && echo IDENTICAL
# expect: IDENTICAL
```
Report in your reply: the Lean version, build time, and the output of both negative tests.
