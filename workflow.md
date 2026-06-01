# Six-stage production workflow

Run these in order. Each stage answers one question; do not skip ahead.

> **If you're in operations mode** (see `operations-mode.md` — user is marketing / 运营 with copy + size in hand, doesn't know HTML), most of these stages are answered by defaults. You still walk the six stages mentally, but you don't ask the user about them — you decide and build. Operations mode collapses stage 1-5 into a single judgment pass, then runs stage 6 normally.

---

## 1 · Composition (layout / grid / canvas)

**Question to answer:** *On what canvas does this idea live, and how is its visual hierarchy organized?*

- Pick a canvas from `canvas-presets.md`. The canvas size dictates the grid.
- Choose a grid: 12-col for landscape (banner, hero), 8-col for portrait (card, story), or a single centered column for a tight card.
- Map a hierarchy: one **hero element**, one **support element**, optional **caption / meta**. If you can name more than three, you have too much.
- Establish white space: anything important needs at least 1× its own height of breathing room around it.
- Reference inspiration: `reference-images/01-composition/`.

**Output of this stage:** a tiny ASCII sketch in your head (or a comment block) like:

```
+----------------+
|  [meta]        |
|                |
|  Headline -->  |
|  body body…    |
|  [tag] [tag]   |
+----------------+
```

### Named composition moves

A small library of compositional patterns that go beyond "headline-left, art-right." Pick at most one — they're not stackable.

**Visual element as type divider.** When the artifact's lever produces a horizontal element (a beam, a sweep, a divider gradient, a horizon line), don't fight it — *let it pass between* the H1's lines. Layout the two lines with an explicit gap matched to the element's vertical extent. The visual cuts through the type instead of competing with it.

```css
/* For a beam at canvas-Y ≈ 0.50 on an ~840px-tall canvas */
.hero-title .line-1 { display: block; margin-bottom: 86px; }
.hero-title .line-2 { display: block; }
```

The same move applies to a vertical accent (long blade-of-light, painted column) splitting a card laterally — body copy wraps to one side of it, with the heading bridging the gap.

**Inverted weight axis.** Standard hero composition puts heaviest mass (headline) at the top-left and lightest (meta) at the bottom-right. Invert when the brief is contemplative / editorial: meta at top, hero copy bottoming the canvas with breathing room above. The eye drops into the artifact instead of skimming off it.

---

## 2 · Typography

**Question to answer:** *What does the type alone say, before any color or motion?*

- Default family is **Inter** (the baseline default). Five sizes: 36 / 22 / 16 / 14 / 12. Weights 400 / 500.
- For off-baseline creative work, you may pull **one** alternative family from Google Fonts when type is the lever (e.g. a serif for the editorial card, a display for the poster). Never mix two custom families with Inter — Inter + one expressive cut, max.
- For Chinese, fall back to **PingFang SC** / **Noto Sans SC**.
- Letter-spacing for body: `+0.015em`. For headlines ≥ 24px: `+0.005em`. Tiny meta ≤ 12px: `-0.030em`.
- Reference inspiration: `reference-images/02-typography/`.

**Don't:**

- Pull two display fonts.
- Set body text below 12px.
- Render long text in white-on-color without verifying 4.5:1 contrast.

### Concept closure — let the type *be* what the visual narrates

When the artifact's lever narrates a transformation ("one prompt → spectrum," "single voice → chorus," "input → bloom"), the H1's typography should **visibly embody** the destination, not merely name it. Word `spectra` printed in white when the canvas is doing a rainbow refraction is a missed beat — paint that word with the spectrum gradient (`background-clip: text`) so the visual and the type close on the same idea.

```css
.hero-title .line-2 {
  background: linear-gradient(96deg,
    #FFD9C8 0%, #FFA28C 14%, #FFC36C 28%,
    #C7F08D 44%, #7CDFFF 60%, #8FA6FF 76%, #C99AFF 92%);
  -webkit-background-clip: text;
          background-clip: text;
  -webkit-text-fill-color: transparent;
}
```

Use sparingly — *one* word or *one* line out of the H1 carries the concept. If both lines get the treatment, the move is no longer accent, it's wallpaper.

---

## 3 · Color & surface

**Question to answer:** *Where does the eye land first, second, third?*

- Start from the baseline's warm off-white canvas `#F3F1F1`, body text `#5D5D5D`, title `#1A1A1A`.
- Pick **one accent**. Default is the signature warm red `#E95151`. If the brief calls for a different accent, use **only that one**; everything else stays neutral.
- Gradient is allowed but must be a **single instance** in the piece — backdrop *or* surface *or* type, not all three. Read the heightmap-gradient method by ChatGPT's designer Justin Jay Wang: <https://justinjay.wang/methods-for-random-gradients/#heightmap>.
- Surfaces: panels are translucent white with `backdrop-filter: blur(24px)` and a 1px hairline. Shadows are whisper-only (see `colors_and_type.css` for `--as-shadow-card / -float / -menu`). Never use colored shadows.
- Reference inspiration: `reference-images/03-color-gradient/`, `reference-images/04-texture-surface/`.

### Real imagery — when to dispatch a stock-photo MCP

Default surface is hand-drawn (CSS gradients, SVG, abstract product shapes). Reach for a real photo only when **abstraction would weaken the idea** — typical cases:

- Lookbook / concept piece that needs a believable product context (a chair on a real floor, a bottle on a real shelf).
- Ambient hero backdrop where the lever is "atmosphere," not "graphic" (warm window light, woven fabric, paper grain at scale).
- Internal review mock where the team will mentally substitute the real product later.

When you decide imagery is right, ask the user **one short question** before dispatching:

> "要我从 Unsplash 拉几张候选图，还是你给一张产品图我嵌进去？"

If the user has a real product photo → use it; never override with stock. If they say "用 Unsplash" → dispatch the MCP (see `inspiration-catalog.md` § 6).

**Workflow when using the MCP:**

1. Query with topic + mood (e.g., `query="ceramic bottle, warm light, neutral background"`, `orientation="portrait"`, `per_page=6`).
2. Pick 1-3 candidates. Save to `demo/<slug>/assets/` with the Unsplash photo ID in the filename (`unsplash-<id>.jpg`).
3. In the HTML, reference via `<img src="assets/unsplash-<id>.jpg">`.
4. Add an attribution line in a tiny meta block at the foot of the file (Unsplash license requires it for redistribution):
   ```html
   <!-- Photo by <Photographer Name> on Unsplash · unsplash.com/photos/<id> -->
   ```
   In operations-mode deliverables that will be screenshotted, render the attribution as a 9px caption row outside the `.stage` (so it's preserved in source but not in the exported PNG — the user is responsible for crediting on the actual publishing surface).

**The hard boundary:**

| OK to use stock | NOT OK |
|---|---|
| Internal demo / concept / lookbook | Client-facing product campaign banner |
| Ambient backdrops, textures, environments | A specific named product the customer sells |
| Template preview, design exploration | A launch announcement that names a real SKU |
| Inspiration moodboard inside the artifact | The hero image of a paid ad |

For the **NOT OK** column, push back: "Stock photo isn't the right call here — the banner names the actual product. Can you share the product photo, or should I leave a placeholder slot for art-direction to drop in?"

---

## 4 · Interaction & motion

**Question to answer:** *Where is the moment of craft, and what does it tell?*

- Decide whether this artifact has any interactivity. If static, skip to stage 5 and use a single subtle entrance animation only.
- For motion: pick **one moment**. The hero slides up, or the type splits in, or the card flips on tap, or particles drift — not all of these.
- **Strict-baseline work** → 150 ms `ease-out`, opacity-only or short-distance translate, no springs, no bounces. See `style-baseline.md`.
- **General creative work** → spring allowed (`damping ≥ 20`, single overshoot), staggered reveals welcome, scroll-driven scenes welcome. Never elastic infinite-bouncy.
- Honor `prefers-reduced-motion: reduce` — wrap motion in a media-query guard, fall back to opacity fade.
- Reference inspiration: `reference-images/06-motion-cue/`.

---

## 5 · Technical realization

**Question to answer:** *What is the smallest, most direct way to ship this idea on the web?*

- Default packaging: one HTML file from `templates/`.
- Decide the engine:
  - No motion → none.
  - UI motion only → GSAP or Motion (see `lib-catalog.md`).
  - Fullscreen shader background → OGL.
  - 3D scene → three.js (vanilla) or R3F (React).
  - Physics → matter-js.
- Pull the lib's Context7 ID and verify the API before writing more than 10 lines against it. (`/greensock/gsap-skills`, `/websites/motion_dev`, etc.) — current snippets live in `lib-catalog.md`.
- Embed the baseline tokens: link `design-systems/anystyle/colors_and_type.css` or paste the relevant `--ds-*` / `--as-*` vars into a `<style>` block to keep the file portable.
- Don't pull Tailwind unless you actually need utility classes — handwritten CSS is often shorter.
- Performance budget: first paint < 1s on broadband. JS bundle (third-party CDN included) < 150 KB. Use 1 font family with `&display=swap`. No `will-change: *`.

---

## 6 · Debug & tune

**Question to answer:** *Can the user (or future-you) adjust this without re-reading the code?*

- If the artifact has tunable parameters (speed, color, count, seed), wire in **Tweakpane** (`templates/tweakpane-controls.html`). One panel, top-right, collapsible.
- Open the file in a browser. Eyeball it. Resize the window twice. Tab through interactive elements — visible focus rings?
- Run `checklists/before-ship.md`.
- If the user invoked Chrome DevTools MCP, take one screenshot + a Lighthouse pass for performance + a11y.
