# Goozz UI notes (owner's own MIT library, copyright 0xtrou) — for release 2 look

Package: `@goozz-ui/ui@0.27.2` (npm). CSS-only use is supported:
  dist/fonts.css (12K) + dist/goozz.css (384K) + dist/fonts/*.woff2 (Goozz Sans Text/Display, Goozz Paper; SIL OFL 1.1, Reserved Font Name — redistribute unmodified with licence).
  Downloaded copy: /tmp/claude-0/s/849508895067/scratchpad/goozz-pkg/package/dist (re-download with `npm pack @goozz-ui/ui@0.27.2`).
Palette: `<html data-palette="village|meadow|lotus|river|lantern">`; Plastic material = default (no data-material). Village default: page #F3E7C9, surface #FBF4E2, outline #5A3A28, text #3B2618, primary #B04A2C, secondary #E9C77E, success #4F7330, reward #E2A93A, danger #9E3A2C, info #5D7486, accent #BFE3EE. Lantern = dark (for prefers-color-scheme: dark).
Language: every control is a face on a solid wall (wall ≈ one step darker, --gz-depth-lift 7px, press sinks to 1px with small squash), 3px ink outline, radii 8/12/16/22, satin plastic gradient + specular glint, motion 140ms ease cubic-bezier(0.2,0.8,0.2,1), bounce/spring easings, touch size 44px.
Relevant classes in goozz.css: gz-button(--primary/secondary/reward/success/outline/ghost/sm/lg/icon), gz-card, gz-badge(--*), gz-tabs, gz-toggle-group, gz-toggle, gz-switch, gz-slider, gz-accordion, gz-breadcrumb, gz-alert, gz-progress, gz-gauge, gz-statbar, gz-table, gz-tooltip, gz-separator, gz-label, gz-sr-only, gz-motion-(pop|jelly|bounce-in|rise|float|wiggle). Read goozz.css for exact markup each class expects.
3D plastic (from dist/spatial/materials.js): plastic {roughness .62, metalness .05}; wall {roughness .38, metalness .04}; glass uses MeshPhysicalMaterial clearcoat 1. Spatial components are React Three Fiber only → port the look (materials, chunky bevelled meshes, ink outline) into vanilla three.js.
Sound: Goozz synthesises press/hover/tick/success sounds with Web Audio (no files). We write a tiny vanilla Web Audio "tick/press" synth, off by default or honouring a mute toggle.
Screenshot: ref/goozz-home.png.
