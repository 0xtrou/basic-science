# Design guidelines

The look and the layout rules of Basic Science. The site uses **Goozz UI** (MIT, vendored in `web/static/vendor/goozz/`): plastic material, Village palette, Lantern for dark mode. Components first, custom CSS only where Goozz has nothing. Write for adults: calm, clear, never childish.

## 1. Principles

1. **Learning first**: the first screen of a lesson shows the lab (title, 3D, a control). Text supports the model, not the other way round.
2. **One idea per screen section**; short measures (about 72 characters per line).
3. **Everything works without 3D, without JS where possible, and without a mouse.**
4. **Tokens, not values**: colours, radii, spacing, shadows and fonts come from `--gz-*` variables. No new hex colour, ever.
5. **Respect people's settings**: colour scheme, reduced motion, text size, touch.

## 2. Goozz usage

- Load order in every page: `fonts.css`, `goozz.css`, `style.css`, then feature CSS (`learn.css`, `playground.css`). Do not edit the vendored files.
- `<html data-palette>` is not set: Village light by default, Lantern is applied by `prefers-color-scheme: dark` through the Goozz tokens. Test both for every change.
- Buttons `gz-button` (variants `primary` for the one main action, `outline`/`ghost` for others, `sm` for toolbars); cards `gz-card`; badges `gz-badge--<tone>`; toggles `gz-toggle` and `gz-toggle-group`; accordions `gz-accordion`; progress `gz-progress`; tables `gz-table` in `gz-table-wrap`; dialogs `gz-dialog`; radios `gz-radio`; tabs `gz-tabs`; breadcrumbs `gz-breadcrumb`; screen-reader text `gz-sr-only`. Read `goozz.css` for the exact markup before using a class; do not guess.
- Custom components use the prefix `kn-` or a feature name (`guide__`, `formula__`, `map__`); style a component by its own class, never by its parent, so markup can move.
- Sounds: press and tick sounds are opt-in through the header toggle; never autoplay.

## 3. Layout grid

- Page wrapper: `--wrap: 1680px`, padding `--pad: clamp(16px, 3vw, 40px)`, header height `--header-h: 64px`.
- Breakpoints (rem, container-aware where possible): `40rem` (phones to tablets), `48rem`, `64rem` (sidebar appears), `90rem` (table of contents appears).
- Lesson page: `< 64rem` single column with a sticky stage; `64rem` sidebar 280px + content; `90rem` sidebar + content + 220px outline. Reading column max `72ch`; stage and cards may use the full content width.
- Stage: frame aspect 4:3 on narrow, 16:10 on wide, `max-height: 78dvh`; controls panel beside it (`≥ 46rem` container) or below it; readouts in a strip under the canvas, never hidden by scrolling; guide and formulas under the stage (two columns when the container is `≥ 60rem`).
- Spacing uses `--gz-space-*` (1 to 6); section rhythm 2 to 2.5rem; never use margin hacks to line things up.
- Course and lab cards: grid of 1, 2, 3 columns at `< 40rem`, `< 64rem`, above; cards of equal height; lesson art is always square (1:1) and keeps its ratio.

## 4. Typography

Goozz Sans Text for body (18px, line height 1.65), Goozz Sans Display for headings (700, line height 1.25). Muted text uses `--gz-text-muted` and only for secondary information. Do not set font sizes below 14px (0.85rem for badges and captions at the smallest). Use real headings in order (one `h1`).

## 5. Colour and contrast

- Text on page and surface: `--gz-text`; secondary: `--gz-text-muted`; both pass AA in Village and Lantern. Text on tinted backgrounds uses `--gz-text`.
- Tone mapping for courses is data: each course row in `scripts/lib/courses.mjs` names a Goozz token (`info`, `reward`, `success`, `accent`, `primary`, ...). Tone colours are for bars, markers, outlines and badges, **not** for body text; always pair a colour with a second cue (label or shape).
- Required contrast: 4.5:1 for text, 3:1 for icons, outlines and chart marks. `check.mjs` verifies the main components in both palettes.
- Meaning: success tint for "done", reward (amber) tint for "watch out" (e.g. "Dễ nhầm"), danger only for real errors. Never rely on red versus green.
- 3D scenes take colours from palette roles (`ctx.palette`), which read the same tokens.

## 6. Motion

- Standard timing: 140 ms, `cubic-bezier(0.2, 0.8, 0.2, 1)`; bounce and spring only for press feedback.
- `prefers-reduced-motion: reduce` turns off transitions, `gz-motion-*` classes, smooth scrolling and canvas animation (one static frame is drawn). Every new component adds its rule to the reduced-motion block of its stylesheet.
- No motion that carries information alone; no auto-playing loops outside the canvas; no flashing.

## 7. Components (what exists, when to use it)

| need | use |
|---|---|
| main action | `gz-button gz-button--primary` (one per view) |
| secondary action | `gz-button--outline` or `--ghost` |
| choose one of few | `gz-toggle-group` (stage controls), `gz-radio` (questions) |
| numeric control | `kn-range` slider inside the stage controls (44px touch target, `aria-valuetext`) |
| live number | readout strip (`data-role=readouts`) |
| guided steps | `guide` card (ordered steps, prediction, why) |
| live equation | `formulas` card |
| progress | `gz-progress` with text alternative |
| status message | `role="status"` text, or `gz-alert`; no pop-up alerts |
| onboarding | dismissible strip, remembered in `localStorage` |
| empty state | quiet card with one sentence and one action |

## 8. Accessibility checklist (for every change)

- Keyboard: everything reachable and operable; visible focus (3px ring from `--gz-ring`); no keyboard traps; the canvas is focusable and orbits with arrow keys.
- Names: every control has a label; icon buttons have `aria-label`; the canvas has `role="img"` with `aria-label` and a described-by caption.
- Live regions announce events, not every slider tick (at most once per second for readouts).
- Touch: targets at least 44px; no hover-only information; no gesture without an alternative.
- Zoom to 200 percent and a 320px viewport must not break the layout or hide content.
- Page text language matches `<html lang>`; both languages have equal content.

## 9. Imagery

Lesson art is generated in a refined editorial 3D style: clean, calm, grown-up; no toys, no mascots, no text in the picture, always square (1:1). Broken or off-style images are dropped, not shipped. 3D scenes follow the same restraint: moulded-plastic look, one to three hero objects, honest scale.

## 10. Do and don't

| Do | Don't |
|---|---|
| use tokens and Goozz classes | add hex colours, new fonts or a CSS framework |
| design the 390px layout first | hide controls below the canvas on phones |
| keep copy short, concrete, adult | use childish tone, emoji, exclamation marks |
| give every state a design (loading, empty, error, fallback) | leave blank areas |
| show numbers with units and sources | invent numbers or hard-code constants in scenes |
| respect reduced motion | animate for decoration |
| test light, dark, 390, 1280, 1920 | judge by one screenshot |
| derive course lists from the course table | write a list of subjects in code |
| mention what is exact and what is illustrative | claim precision the model does not have |
| keep text free of school-book or grade references | cite "SGK", "textbook" or "lớp N" on a page |

## 11. Reviewing a UI change

Take screenshots at 390x844, 1280x800, 1920x1080, light and dark, of every page type you touched; run `node scripts/check.mjs`; confirm there is no horizontal scroll at 390; confirm the first screen of a lesson at 1280x800 shows the title, the stage and a control; confirm keyboard and screen-reader paths by tabbing through once.
