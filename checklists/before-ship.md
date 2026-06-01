# Before-ship checklist

Run all of these before saying "done."

## Visual

- [ ] **Opened in a browser** — not just code-reviewed. Eyes on the actual pixels.
- [ ] **Resized the viewport** at least twice. Content survives 360, 768, 1280 widths if responsive; the fixed stage stays centered if fixed.
- [ ] **One accent color only.** Audit: count distinct hues used on visible elements. If > 2 (accent + neutrals), trim.
- [ ] **One expressive lever.** Audit: is there exactly one moment of craft, or did I accidentally stack two?
- [ ] **White space breathes.** No element feels cramped against the canvas edge.
- [ ] **Borders are 1px**, neutral-toned, not heavy.
- [ ] **Shadows are whisper-level**, never colored.
- [ ] **Continuous-material smoothness** (only for chrome / glass / plasma / liquid effects): no visible "lumps churning," no hue-jumps. If you see them, audit per `principles.md` § Continuous materials — usually it's `atan` driving the palette, or stacked specular/CA/bloom on the same surface.
- [ ] **No action label wraps to a second line.** Pills, chips, buttons all have `white-space: nowrap`. If "Build slides" or any CTA label has wrapped, fix the chip width / add `flex-shrink: 0` — never accept a two-line action label.
- [ ] **Pointer / cursor reads fill-heavy, hairline halo.** Stroke ≤ 1.5 px. If the stroke is 3 px+, it's a sticker — thin it and rely on `drop-shadow` for separation. See `principles.md` § Banner abstraction → fill-vs-stroke.
- [ ] **No off-scale spacing remains.** Grep the file for `padding:` / `gap:` / `margin:` and confirm every value snaps to `2 / 4 / 6 / 8 / 12 / 16 / 24 / 32`. `5 / 7 / 11 / 14` are smells.
- [ ] **No compositional void between elements.** Look at the rendered piece — if there's an unexplained empty rectangle between a card and its CTA, the CTA is too small. Grow the higher-priority element into the void.
- [ ] **Element sizing matches the canvas tier.** If you wrote 6 px placeholder lines on a 1920-wide hero (Large tier expects 2-3 px), or 36 px chips on a 296-wide card with an 8 px placeholder (mismatched tiers), audit per the calibration table in `principles.md` § Scaling abstraction across canvas sizes.
- [ ] **No two visible elements overlap unintentionally.** Especially when using `position: absolute` with edge anchors (`top: …`, `bottom: …`, `right: …`) — two elements anchored to different edges can collide in the middle. Audit every absolute-positioned element against its neighbors. If a long footer label and a chip share the bottom row, either shorten the label, narrow the chip, or stack them vertically — never let them physically intersect.
- [ ] **Frosted-glass surfaces don't use a naive 1 px white border.** A border like `border: 1px solid rgba(255,255,255,.6)` reads as a sticker outline. Use `border: 0` + layered `box-shadow: inset 0 1px 0 …` (top hairline) + `inset 0 0 0 1px …` (faint perimeter). See `principles.md` § Glass material — the border problem.

## Anti-tic audit

- [ ] **Every visible string traces to the brief or to the chosen lever's native vocabulary.** Scan the rendered artifact. For each piece of text — headline, sub, eyebrow chip, corner tag, footer, lockup — ask: did the user write this, or did I? If I wrote it, is it design vocabulary native to the lever (contact-sheet frame number, polaroid caption, magazine folio)? If neither, cut it. Full rule + banned-fabrication list in `anti-tics.md`.
- [ ] **No fabricated state labels.** Search the file for `NEW`, `NOW SHIPPING`, `AVAILABLE NOW`, `· 2026`, `Hero · 01`, `01 / 04`. Each occurrence must be either (a) in the user's brief verbatim, or (b) honestly describing a real series (e.g. `01` on the first of six contact-sheet frames). Otherwise delete.
- [ ] **Lockup is canvas-appropriate.** A brand lockup belongs on OG / social-share / marketing-banner canvases where brand presence is the literal purpose. In-feed cards, product tiles, lookbook frames, polaroids, contact sheets: the lockup is dead weight. Cut it.
- [ ] **Decoration tax under budget.** Chip + lockup + corner-meta + date-stamp + 1 lever should sum to ≤ 1.5 (see `anti-tics.md`). If you're over budget, the artifact is wearing two artifacts' worth of clothes.

## Glass surfaces

- [ ] **No `text-shadow` on text sitting on a glass card.** If readability is bad, fix the composition (move the loud bg out from under the text) or deepen the glass tint — never patch with a drop shadow.

## Type

- [ ] **No font below 12px.**
- [ ] **Contrast checked** on body text (≥ 4.5:1) and on tags / meta (≥ 3:1 for large, 4.5:1 for small).
- [ ] **Sentence case** in chrome unless a deviation is explicitly justified.
- [ ] **No exclamation marks** in chrome, no marketing voice.
- [ ] Letter-spacing applied per `workflow.md` stage 2.
- [ ] **Serif used only when the brief justifies it.** Internet-product banners, OG cards, launch graphics, in-product surfaces default to Inter. Serif (Fraunces / Instrument Serif / Playfair) is a deliberate "editorial / literary / luxury" lever — never a default. If a serif slipped in by reflex, swap to Inter and earn presence through weight × scale × tracking instead.

## Motion

- [ ] **Track choice (A strict-baseline / B creative) honored.** No springs in Track A.
- [ ] **`prefers-reduced-motion` fallback works.** Toggle the OS-level setting (or DevTools rendering panel) and verify.
- [ ] **No infinite jiggle.** Loops are limited or scroll-driven, not perpetual.
- [ ] **Tab through interactive elements** — visible focus rings, sensible tab order.
- [ ] **Ambient motion is visible within 5 seconds of viewing.** Drift / breathe / float cycles in the **8-13 s** range. If the period is 20s+ the motion reads as static. Travel range scales with canvas — see `principles.md` § Ambient motion must be visible for per-tier ranges. Record a 5-second screen capture and verify at least one full cycle is perceptible.

## Performance

- [ ] **Lighthouse / DevTools Performance** spot-check: first paint < 1s on a fresh load.
- [ ] **Network panel:** total transferred ≤ 200 KB for the artifact (including CDN libs and fonts), 1 font family, no oversized images.
- [ ] **No console errors / warnings from your own code.** Third-party-library noise — Tweakpane's "form field should have id/name" a11y warning, browser-internal `[Violation]` notices on long handlers, font loader info logs — are out of scope; do not chase them. Anything originating from your shader code, JS, or stylesheets must be clean.
- [ ] **`<title>`, `<meta name="description">`, `<link rel="icon">`** at minimum present. The favicon can be a tiny inline `data:image/svg+xml,...` if you don't have an asset — see `templates/single-html-tweakpane-tuner.html` for the inline `data:,` pattern.

## Shaders (only if you wrote GLSL / WGSL)

- [ ] **Shader source is ASCII-only.** Run `grep -nP '[^\x00-\x7F]'` against the file and verify nothing inside the `frag = \`...\`` / `vert = \`...\`` template literals is flagged. Em-dashes (`—`), bullets (`•`), `≈`, `∈`, smart quotes, Chinese chars in comments — all of these cause GLSL to fail compilation with a misleading "line 1 `'0'` : syntax error" (the GLSL parser counts bytes, not characters). Comments in HTML/CSS outside the shader literal are fine.
- [ ] **Compiled cleanly** — `getShaderParameter(sh, gl.COMPILE_STATUS)` returns true, no `INVALID_OPERATION: useProgram: program not valid` follow-up errors.
- [ ] **Uniforms are non-null.** If a `gl.getUniformLocation` returns null, the shader either doesn't declare the uniform or the linker stripped it as unused.
- [ ] **DOM-anchored source positions recomputed after `document.fonts.ready`** and on `window.resize`. Pre-font-load coordinates are wrong.

## Output hygiene

- [ ] **File path** matches `demo/NN_YYYYMMDD_<slug>/index.html`.
- [ ] **All assets co-located** in that folder (no `../../` references unless intentional).
- [ ] **No dev-only artifacts** left: no commented-out code blocks, no `TODO` notes for yourself, no debug `console.log`. **Intentional `console.log` calls** (e.g. an "if clipboard write fails, log JSON so the user can still recover their tuned params" fallback) are fine, but **must be annotated with an inline `// Intentional: …` comment** explaining why — so a future reviewer doesn't strip them.
- [ ] **If Tweakpane is used,** the panel is collapsed by default — **including every sub-folder** (`addFolder({ expanded: false })`), not just the root pane. A pane with `expanded: false` that contains folders with `expanded: true` still opens with content covering the composition on first paint. Audit every `expanded:` occurrence.
- [ ] **Tweakpane panel positioned** where it doesn't cover the main composition (default: top-right, fixed).
- [ ] **If Tweakpane controls ≥ 3 tunable parameters,** a "Copy params (JSON)" button is present at the bottom of the panel. Without it the user's tuning evaporates on reload. See `templates/single-html-tweakpane-tuner.html` (shader variant) or `templates/single-html-css-tweakpane-tuner.html` (CSS-vars variant) + `tweakpane-css-tuning.md`.
- [ ] **Reset to defaults button** present alongside Copy params. Backed by a `structuredClone(PARAMS)` snapshot taken at module init.
- [ ] **First-paint truth honored** — if the artifact has JS-hydrated parameters, the CSS defaults (`:root { ... }`) and the JS `PARAMS` literal describe the *same* look. Reload the page and watch for any "wrong look → right look" flash in the first 100 ms. A flash means the two sources of truth disagree. See `principles.md` § First-paint truth.

## Communication

- [ ] Reported to the user: file path, what was built, which lever was used, any deviations from the baseline, and one suggestion for what they could tweak.
