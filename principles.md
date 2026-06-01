# Principles — what this skill is and isn't

## This is NOT

- **Not a slide / PPT generator.** Decks have title slide, agenda, sections, exit slide. We make single surfaces.
- **Not a landing page generator.** No "hero + features × 3 + pricing + testimonial + footer" templates.
- **Not a marketing artifact.** No "Sign up now!", no "Limited time!", no exclamation marks, no urgency. Calm, under-claim, second-person.
- **Not a full app or product.** No routing, no state management, no auth, no backend.
- **Not an icon factory or asset pipeline.** We use existing icon systems (Lucide is the baseline default).

## This IS

- A small, calm, expressive HTML artifact. A card. A banner. A hero frame. A widget. A lookbook tile. A demo of one interaction. One file.
- The visual voice of the Anystyle baseline: restrained palette, Inter, 1px borders, whisper shadows, one accent.
- One moment of craft per piece — a type treatment, a gradient, a glassy surface, a single motion idea, a small 3D scene. **Pick one.**

## Style benchmark

The reference is Vercel · Linear · ChatGPT · Claude · Apple — products that combine restraint with one well-chosen creative move. Not products that look "designed" by stacking effects.

## Less is more

If you can remove an element without losing the idea, remove it. The brief survives when stripped: headline + one visual move + one support element + one tiny meta line. Anything beyond that should justify itself.

## When references contain "production UI"

Some reference images show small UI patterns — a button group, a notification stack, a topic picker. Treat the **structure** as inspiration, simplify aggressively:

- Concept-level UI, not pixel-accurate.
- Icons bumped up in size, spacing widened.
- Drop anything unrelated to the brief (status badges, secondary nav, action overflow menus).
- Use skeletons, white space, and simple geometry to summarize what would normally be detailed.

## Banner abstraction — product UI becomes a promotional surface

Promotional banners / OG cards / launch graphics often re-stage real product UI (a chat composer, a chip picker, a notification stack). The temptation is to copy the product's visual dimensions 1:1. **Don't.** Promo surfaces follow different rules than the product surface — they have no real text, no real interaction, and one job: read confidently in 1 second from across the room.

The product's "be quiet" rule **inverts** on the banner: be loud, be confident, be a poster.

### Hierarchy also inverts

When the source reference is a product surface, **the information priority itself flips**:

| Element | Product UI hierarchy | Banner hierarchy |
|---|---|---|
| Container card (composer / panel) | Primary surface (where work happens) | Supporting context (shows the workspace) |
| Action chip / pill | Secondary — a tag or filter | **Hero — this IS the action being promoted** |
| Submit button | Primary affordance | Secondary — illustrative ("what happens next") |
| Cursor | OS chrome, passive | **Apex affordance — the guidance** |

Size the chip + cursor with the most visual weight. The card carries less. Don't replicate the product's internal hierarchy on the banner — invert it.

### Calibration — Small / Mini-card tier (~280–720 px wide)

These are the **starting ranges for the Small tier** (mini-card, og-card, in-product-rail, tall in-app banner). For other canvas sizes, see § Scaling abstraction across canvas sizes below.

| Element | Real product UI | **Banner abstraction (Small tier)** | Why |
|---|---|---|---|
| Placeholder line | 1–2 px tall | **6–8 px tall** | On the real surface, placeholder must whisper so it doesn't compete with text. On a banner there IS no text — the line IS the content, and must read |
| Chip / pill | 24–28 px tall | **36–44 px tall** | A banner chip is the CTA, not a tag. Must look clickable from 2 m away |
| Send / submit button | 24–28 px | **28–36 px** | Apex affordance — reads as decisive black mass |
| Pointer / cursor | 14–16 px (OS native) | **28–36 px** | Cursor IS the guidance, not a UI element. Larger reads as intention, not as system chrome |
| Body / headline | 14–16 px | **18–42 px** for hero copy | Headline must earn presence on a small canvas |

### The fill-vs-stroke rule for pointers and apex CTAs

A pointer / cursor / primary CTA on a banner reads as **majority FILL, hairline STROKE**:

- Stroke 1–1.5 px (just enough to separate from the background).
- Fill carries the visual weight.
- Use a multi-layer `drop-shadow` (e.g. `drop-shadow(0 4px 10px rgba(28,18,12,.32)) drop-shadow(0 1px 2px rgba(28,18,12,.22))`) for depth.

A 3 px+ stroke "halo" eats into the fill and reads as toy / sticker / dribbble illustration. Match the real native cursor — fill-heavy, hairline stroke, soft shadow.

### Action labels never wrap

A pill / chip / button whose label wraps to two lines is a layout bug, not a typography problem. Apply:

- `white-space: nowrap` on the label.
- `flex-shrink: 0` on the chip whose full label is load-bearing.
- Let decorative / frosted sibling chips absorb the leftover with `flex: 1 1 auto; min-width: 0`.

If "Build slides" wraps to two lines, widen the chip or shrink the frosted siblings — never accept a two-line action label.

## Scaling abstraction across canvas sizes

The pixel ranges in § Banner abstraction above are calibrated for the **Small / Mini-card tier** (~280–720 px wide). They do **not** scale linearly to larger canvases — an 8 px placeholder on a 1920-wide hero reads as a structural beam.

The actual principle is an **abstraction multiplier that shrinks as the canvas grows**:

| Canvas tier | Width range | Abstraction multiplier (× product UI baseline) |
|---|---|---|
| Tiny  | ≤ 320 px      | **3-4×** — every element must shout |
| Small | 320 – 720 px  | **2-3×** — chip is hero, placeholder is a thick stripe |
| Medium| 720 – 1280 px | **1.5-2×** — closer to product, still amplified |
| Large | > 1280 px     | **1-1.5×** — close to product; canvas does the lifting |

> **Note — Medium / Large columns unverified.** The boundaries (320, 720, 1280) and the Medium / Large numbers were extrapolated from Small-tier experience. Validate against a real Medium / Large brief and refine. Until then, treat them as starting heuristics. See memory `feedback_canvas_tier_scaling.md`.

### Per-tier calibration table

| Element | Product baseline | Tiny ≤320 | Small 320-720 | Medium 720-1280 | Large >1280 |
|---|---|---|---|---|---|
| Placeholder thickness | 1-2 px | 6-8 | 5-7 | 3-4 | 2-3 |
| Chip / pill height    | 24-28 | 36-44 | 40-52 | 48-64 | 56-80 |
| Cursor size           | 14-16 | 30-36 | 36-48 | 48-60 | 56-72 |
| Send / primary CTA    | 24-28 | 28-36 | 32-40 | 40-52 | 48-64 |
| Hero copy             | 14-16 | 22-32 | 28-44 | 38-64 | 56-96 |

### What scales linearly with canvas, what doesn't

Not every property follows the same scaling law. Use the right unit for each:

| Property | Scaling behavior | Best unit |
|---|---|---|
| Headline / hero font-size | Sublinear (caps fast) | `clamp(min, ratio-vw, max)` |
| Chip / button height | Sublinear (saturates ≈ 64-80 px) | px from calibration table |
| Internal padding (inside type elements) | Linear with font-size | `em` |
| Letter-spacing on heavy type | Linear with font-size | `em` (e.g. `-0.03em`) |
| Gap between sibling elements | Linear with canvas | `cqw` / `cqh` |
| Background blob travel range | Linear with canvas | `cqw` |
| Shadow blur radius | Near-constant | `px` |
| Hairline borders, inset highlights | Near-constant | `px` |
| Border-radius | Per radius-language layer | `px` from the radius scale |

**For a single-canvas artifact:** use `px` + the calibration table. Simple and explicit.

**For a responsive artifact** (one source rendering at multiple canvas sizes): use `cqw` / `cqh` for layout dims, `em` for type-relative spacing, `clamp()` for type sizes, and `px` for hairlines / shadows / radius.

## Ambient motion must be visible

Continuous background motion (drifting blobs, breathing gradients, parallax washes) only earns its place when the viewer perceives it within **~3-5 seconds** — the typical attention budget for a banner / promo surface. A 25 s drift cycle reads as static; the eye gives up before the loop completes.

| Motion property | Recommended | Notes |
|---|---|---|
| Cycle period (drift / breathe / float) | **8-13 s** | Canvas-independent — based on human visual perception, not on canvas size |
| Travel range (Tiny) | 12-18% of canvas's larger dim | At 296 wide → ±35-53 px |
| Travel range (Small) | 8-12% | At 720 wide → ±58-86 px |
| Travel range (Medium) | 6-9% | At 1200 wide → ±72-108 px |
| Travel range (Large) | 5-7% | At 1920 wide → ±96-134 px |
| Scale breathe | 0.85 → 1.15 | Canvas-independent |
| Opacity breathe | 0.7 → 1.0 | Canvas-independent |
| Card / chip float | 4-8 s, ±1-2% of canvas height | Subtler, slower |

Below the period: jittery / cheap. Above: invisible. Aim mid-range, then record a 5-second screen capture — if you can't see at least one full cycle, slow it down (i.e. shorten the period).

The exception is hero / landing-page surfaces where the loop intentionally exceeds the viewer's stay time (60-120 s ambient noise). For banner / promo / OG, viewers are gone in 3-5 seconds; motion must register inside that window.

## First-paint truth

Any artifact whose final look depends on JS-hydrated state (Tweakpane apply(), shader uniforms uploaded after fonts load, React state initialized from localStorage) has **two sources of truth**:

1. **CSS defaults** — what the browser paints before any JS runs.
2. **JS initial values** — what gets applied once the script executes.

These must match. If `:root { --orange: #F5663B; }` but `PARAMS.palette.orange = '#d2491f'`, the first paint shows the orange, then 80 ms later it flickers to the dark red — a visible "wrong-then-right" flash.

Rule: when locking in a tuned look, update **both** sides simultaneously. Treat the CSS defaults as "first-paint truth" and the JS PARAMS as "hydrated truth"; they describe the same artifact at two moments in time and must agree.

## Glass material — the border problem

A naive frosted-glass surface usually fails on its border. Reaching for `border: 1px solid rgba(255,255,255,.6)` produces a hard, opaque white outline that reads as **sticker** or **dribbble illustration**, not as actual frosted glass. Real glass catches a hairline of light at the top edge and has a barely-there perimeter — nothing solid.

**Refined glass border recipe:**

```css
.chip {
  border: 0;
  background: rgba(255,255,255,0.40);
  backdrop-filter: blur(14px) saturate(1.15);
  -webkit-backdrop-filter: blur(14px) saturate(1.15);
  box-shadow:
    inset 0 1px 0 rgba(255,255,255,0.55),     /* top edge catches light */
    inset 0 0 0 1px rgba(255,255,255,0.18),   /* faint full perimeter */
    0 2px 10px -3px rgba(40,30,25,.10);       /* outer drop */
}
```

The visible "border" comes from layered inset shadows, not from a real `border`. Top edge is brighter than the perimeter (light comes from above). The perimeter is < 20% white — barely perceptible but enough to define the surface against the bg.

On dark variants, halve the inset intensities (`0.10` top, `0.06` perimeter) since the dark bg already provides contrast.

## Radius is a language, not a constant

Don't pick "the" radius for the artifact. Use a **layered language**, snapped to the Anystyle radius scale:

| Level | Radius | Token | Use for |
|---|---|---|---|
| Outer surface | 16–20 px | `--ds-r-xl` / `--ds-r-2xl` | Stage, banner shell, OG card outer corner |
| Mid surface | 12 px | `--ds-r-lg` | Inner card on the stage, dialog body, citation |
| Action | 8 px | `--ds-r-md` | Buttons (when not pill), input fields, nav items |
| Atom | 999 px | `--ds-r-pill` | Chips, tags, avatars, placeholders, all small pills |

The artifact feels consistent because it *uses rounded corners everywhere* — not because every corner is the same number. **Outer-larger → atom-pill** is the consistent gradient.

## Information-priority audit (do this BEFORE you size anything)

Every element in the composition has (a) a role and (b) a priority rank. Before you size anything, write the list:

```
1. Cursor       → apex affordance (guidance / "click here")
2. Chip "X"     → hero (the actionable element)
3. Send button  → secondary affordance (what happens after click)
4. Card surface → context for what gets built
5. Mic, X, icon → supporting detail
6. Background   → mood / atmosphere
```

Then size by rank — primary gets the most visual weight, secondary less, decorative least. **An unexplained empty gap in the layout is the red flag**: either a high-priority element is too small (and should grow into the void), or the layout itself is wrong. Decorative voids are not "breathing room" — breathing room is intentional negative space around a strong element, not a hole between two weak elements.

## Performance is not optional

The artifact must feel instant on a fresh page load — under 1 second to first paint, under 150 KB of JS (CDN libs included). If WebGL is involved, gate it behind `prefers-reduced-motion` and provide a static fallback. Long load times and janky animation undermine the entire premise.

## No artificial limits

Within these principles, no rule constrains creativity. HTML / CSS / SVG / Canvas / WebGL / Web Animations API / View Transitions / CSS Houdini — all on the table. Combine freely. The web's full surface is the medium.

## Default assumptions

| Decision | Default | Override when |
|---|---|---|
| Brand style | Anystyle baseline | User says "off-baseline", brief demands a specific brand world |
| Output format | Single HTML | User says "make this a React component" or asks for production code |
| Font | Inter (+ optional one expressive cut) | Topic demands a specific type voice (editorial → serif, retro → monospace) |
| Accent | The signature warm red `#E95151` | Brief specifies brand color, or theme demands a different accent |
| Motion | A single ease-out entrance | Topic is itself about motion / craft / playfulness |
| Engine | None / CSS | Motion brief warrants GSAP / Motion / OGL / three / matter |
| Tunable panel | Off | Artifact is meant to be tuned by user later (then Tweakpane) |

## Continuous materials (chrome, glass, plasma, smoke, liquid metal)

When the brief is "one continuous expressive material" — iridescent chrome, liquid metal, glass blobs, plasma, smoke plume — strict rules apply, because the failure mode (color that "churns" / multiple visible lumps merging) reads as physically wrong and can cause mild visual discomfort.

1. **Form: SDF + smooth-min, not metaball sums.**
   Use signed-distance fields blended via exponential `smin` (`-log2(exp2(-k·a) + exp2(-k·b)) / k`, with `k ≈ 24–32`). Avoid `Σ r²/|p−c|²` metaball-style addition — even with a tight iso threshold, you can still see the constituent shapes "rolling" through the surface. SDF + smin produces one continuous body that breathes.
2. **Color: drive by a smooth scalar, never by an angle.**
   Map palette progress to (a) lighting dot product `n · L`, or (b) screen-space position gradient, or (c) signed-distance depth. **Never** use `atan(n.y, n.x)` or any wrap-around angular function as the palette parameter — angle has tangential discontinuities, and the eye reads the discontinuities as hue-jumps even when the math is "right."
3. **Palette: 2–3 stops, mid-tones own the surface.**
   For monochromatic-feeling materials, weight smoothsteps so the saturated middle stop dominates the visible surface, not the dark endpoint and not the bright endpoint. The dark and bright stops are corners; they shouldn't be the dominant color.
4. **One specular, one rim, max.**
   A single directional light gives one specular lobe. Adding a second fill light, plus chromatic aberration, plus a bloom term, plus palette rotation, compounds into noise. Pick at most two of {single spec, single rim, single CA edge, soft bloom}; resist the urge to layer all four.

> Failure signature: user says "it looks like a few balls churning," "几坨在搅动," or the colors feel "noisy" / "uncomfortable." Diagnose by checking the four rules above in order.

## Emissive materials (spotlight, beam, plume, energy)

When the brief is "something emits / radiates" — flashlight beam, laser plume, energy field, smoke trail, comet tail — model the **source → far-field gradient explicitly**. A real light source has:

| Position | Width | Edge sharpness | Intensity |
|---|---|---|---|
| At source | Narrow | Sharp (high gaussian exponent) | High |
| Far away  | Wide   | Diffuse (low gaussian exponent) | Low |

Implement these as **two independent axes** in the shader, not one fudge factor:

- **Geometry:** `coneWidth = startWidth + dx · growth`
- **Sharpness:** `edgeExponent = mix(sharpNear, sharpFar, smoothstep(0, range, dx))`
- **Intensity:** `along = exp(-dx · decay) × truncate(dx)`

When the source is anchored to a DOM element (a cursor, an icon, a focus ring), read its position via `getBoundingClientRect()` and pass it in as a uniform — never duplicate the layout math between CSS and GLSL.

## DOM is the source of truth for layout

When a shader effect must align with HTML elements — light emanating from a cursor, glow centered on an icon, beam pointing at a label — the **DOM is canonical**:

- Read positions with `getBoundingClientRect()` relative to the `.stage` container, normalize to `[0, 1]`, and pass into uniforms.
- Recompute on `window.resize` **and** after `document.fonts.ready` — fonts change layout, and pre-load positions are wrong.
- Never hand-tune pixel offsets in the shader to compensate for layout — fix the source query.

## Tunable parameters (when the artifact will be tweaked)

If an effect has **≥ 3 numeric values that change the look** (cone width, decay, sharpness, brightness, palette stops, particle density, motion timing, etc.), build it parameterized from the start:

1. Every value becomes a shader uniform / JS variable held in a `PARAMS` object.
2. Wire each into Tweakpane (grouped into folders by **element role**, not by property type: palette / background / card / chips / cursor / animation).
3. **Always include a "Copy params (JSON)" button** at the bottom of the panel — without it, the user's tuning work evaporates on reload. The button writes `JSON.stringify(PARAMS, null, 2)` to the clipboard so they can paste the values back over the `PARAMS = { ... }` defaults block.
4. **Include a "Reset to defaults" button** that restores from `structuredClone(PARAMS)` snapshot taken at module init.

### Two variants of the pattern

**Shader-uniforms variant** — artifact uses WebGL:
- PARAMS values → `gl.uniformXf` calls per frame inside `tick()`.
- See `templates/single-html-tweakpane-tuner.html`.

**CSS-vars variant** — artifact uses CSS animations / SVG / layered DOM, no shader:
- All PARAMS values → CSS custom properties on `document.documentElement` via a single `apply()` function.
- All CSS reads from `var(--name)` so changes propagate live, including inside `@keyframes`.
- For runtime-tunable color × alpha gradient stops, use `color-mix(in srgb, var(--c) calc(var(--a) * 100%), transparent)`.
- Thread a single `--loop-dur` variable through every loop animation so "loop speed" is one knob.
- See `tweakpane-css-tuning.md` for the full pattern + `templates/single-html-css-tweakpane-tuner.html` for the scaffold.

### The lock-in workflow

After the user tunes via Tweakpane and is happy with the look:

1. They click **Copy params (JSON)**.
2. They paste the JSON back to you.
3. You update **both** the `PARAMS = { ... }` literal **and** the matching `:root { ... }` CSS defaults — see § First-paint truth above for why both must match.

One without the other means the artifact "flashes" the old look before the script hydrates.

## Lookbook focus discipline

When the brief produces multiple forks (a dark + light pair, three layout variants, four typographic explorations), iterate refinement on **one primary fork**. The other forks remain as exploration breadth, not as parallel deep polish.

**Why:** Iteration cost is per-fork. Polishing four forks to the same micro level is 4× the work for not much more idea-coverage. The primary fork — the one closest to the brief / reference — earns the iteration cycles; the others act as "what if" frames the user can choose between.

**How to apply:** On the first round of feedback, ask (or infer) which fork is the user's lead direction. Apply all subsequent fixes there. Carry minimum-viable parity to the other forks (consistent palette, typography, scale) but don't expect them to be production-ready at the same time as the primary.
