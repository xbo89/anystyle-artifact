# Style baseline — the Anystyle baseline as the floor

The Anystyle baseline is the **calm baseline** for every artifact this skill produces. It can be **deviated from** when the brief warrants, but the deviation has to be intentional, scoped, and preserve the baseline's core principles (one accent, 1px borders, whisper shadows, restrained voice).

The full system is in `design-systems/anystyle/` — read `README.md` there for the full token list and rationale. This file is the rulebook for *when* and *how* to deviate.

---

## What you always keep (even when deviating)

These survive every deviation:

1. **One accent color.** The brief specifies it; everything else neutral. No three-color compositions.
2. **1px borders, three tones.** Sharper than "border: 1px solid lightgray".
3. **Whisper-level shadows.** Never colored, never heavy. Use `--as-shadow-card`, `-float`, or `-menu`.
4. **No `text-shadow` on text sitting on glass surfaces.** The frosted backdrop + tint are what provide contrast — adding a drop shadow muddies the type and signals lack of confidence in the material. If text is hard to read on glass, fix the composition (move the loud bg away from under the text, deepen the glass tint, or strengthen the backdrop blur). Never reach for `text-shadow` as a patch.
5. **Restrained voice.** Sentence case copy. No exclamation marks in chrome. Under-claim.
6. **Less is more.** Same elimination test as `principles.md`.
7. **Performance + a11y.** Always.

## What you may deviate from

These are the levers you can pull when the brief justifies it:

| Lever | Baseline default | Allowed deviation | When |
|---|---|---|---|
| Background | Warm off-white `#F3F1F1` | Any solid / gradient / image bg | Topic demands an environment (night, water, archive paper, painterly bg) |
| Type | Inter only | Inter + **one** expressive cut | Type is the lever — editorial → Playfair / Fraunces, retro → Space Mono, display → Anton. **Serif guardrail:** internet-product surfaces (banners, OG cards, launch promos, in-product graphics) default to Inter; serif is a deliberate editorial / literary / luxury lever, not a fallback. On these surfaces, presence comes from weight × scale × tracking — not from a serif. |
| **Type-size contrast** | **5-step scale, mid sizes** | **Hero ≥ 32px paired with meta ≤ 12px (≥ 3× ratio)** | **The card / poster / banner where one bold phrase carries the piece. Tame "mid + mid + mid" stacks aggressively.** |
| Accent color | The signature warm red `#E95151` | Any single accent | Brief specifies; topic has a brand world |
| Motion duration | 150 ms ease-out | spring (damping ≥ 20) / 300–800 ms with longer travel | This is a creative artifact, not a strict-baseline product surface |
| Animation curve | ease-out only | Spring / power / back / elastic-once | Topic itself is playful, mechanical, organic |
| Surface | Translucent white + 24px backdrop blur | Liquid glass / noise overlay / paper grain | Surface IS the lever — texture is the moment of craft |
| Iconography | Lucide 1.5px stroke | Other stroke set / filled / illustrated | Brief demands a specific icon voice |
| Casing | Sentence case | Title Case / ALL CAPS | Editorial title / poster / brand-driven |

### Inter heavy needs negative tracking

Whenever you go to Inter 700 / 800 / 900 (the deviation lever "Inter + one expressive cut" pulled all the way to Inter Black for display use), the default tracking reads as "spaced out" — confidence loss. Inter Heavy at large sizes wants the corners pulled in. Apply negative `letter-spacing`:

| Inter weight | Size range | Recommended `letter-spacing` |
|---|---|---|
| 500-600 | 14-22 px | `-0.005em` to `-0.01em` |
| 700 | 24-32 px | `-0.02em` to `-0.025em` |
| 800-900 | 32-48 px | `-0.03em` to `-0.04em` |
| 800-900 | 48+ px | `-0.035em` to `-0.05em` |

`em` is correct here — it keeps tracking proportional as the size changes. This is what makes modern sans (Inter, Geist, Pretendard) feel "sharp" instead of "blocky" at hero scale.

The opposite applies to small caps / eyebrows / meta labels at 9-11 px: open them up with positive tracking (`0.16em` to `0.22em`) to make the small text read as a "label" rather than as compressed body copy.

## Two-track motion rule (resolves the baseline no-spring ↔ "spring feels premium" tension)

**Track A — Strict house baseline** (product-surface mock, in-app UI, a baseline-faithful marketing piece):

- 150 ms `ease-out`, opacity + short-distance translate only.
- No springs, no bounces, no overshoot.
- Hover = opacity wash (`rgba(26,26,26,0.05)`), no scale.

**Track B — General creative artifact** (banner, hero, lookbook tile, micro-interaction demo, anything where strict baseline fidelity is not the point):

- Spring allowed: `damping ≥ 20`, `stiffness ≤ 280`, **single** overshoot.
- Stagger reveals (50–80 ms between siblings) welcome.
- Scroll-driven scenes, character-split text, scale-up entrances welcome.
- Avoid: elastic infinite loops, sustained jiggle, cartoon squash-and-stretch.

Pick the track at the start of stage 4 of the workflow and stick with it. **Don't mix tracks within a single artifact.**

---

## Deviation budget

You get **one** deviation per artifact. Two is a smell, three is a different brand.

Examples of legitimate single-deviation artifacts:
- Anystyle baseline + a single painterly gradient hero bg (deviating on **Background only**)
- Anystyle baseline + a serif headline (deviating on **Type only**)
- Anystyle baseline + a glass-surfaced card with subtle inner glow (deviating on **Surface only**)
- Anystyle baseline + a confident spring entrance and stagger reveal (deviating on **Motion only**)

A piece that uses a serif **and** a painterly bg **and** a spring **and** a non-red accent is no longer an on-baseline artifact — and that's fine if the user asked for off-baseline / free creative. But the core tokens (1px borders, whisper shadows, voice) still apply.

---

## Anti-tics — extracting from the brief, not padding

A separate concern from "one lever per artifact": **same-y output across artifacts**. Even when the lever changes, the *scaffolding* repeats — every piece ends up with a `● NEW · X` chip, a brand lockup, and `Hero · 01 / 04` corner tags, none of which came from the user's brief.

**The rule:** every visible string in the artifact must trace back to (a) the user's brief, or (b) the chosen lever's native vocabulary (e.g. contact-sheet frame numbers belong to a contact sheet). Anything else — cut it.

**Default flips:** chip, lockup, corner-meta, date-stamp all default to **OFF**. Turn on **only when the brief itself calls for brand-stamping** (a launch announcement, a credits row, a version stamp the user named). The canvas type alone — even OG / social / hero / marketing — does *not* license the chrome layer; a "welcome page with simple welcome copy + one CTA" on a hero canvas still has zero fabricated meta. Full rules + decoration tax + banned-fabrication list in **`anti-tics.md`**.

If you find yourself adding a label "to fill visual density," that's the signal — redesign the composition instead (more white space, bigger hero, tighter type). Padding empty space with fake UI is the wrong fix.

## Shadow — wide and soft beats narrow and dark

The default reflex for elevation is "drop a tight dark shadow" — `0 4px 12px rgba(0,0,0,0.4)` or similar. On a hero / glass / refined surface, that reads as **sticker** or **dribbble illustration**: the shadow becomes a visible band right under the element instead of a light interruption you can't quite point to.

The Apple / Vercel / Linear sensibility is the opposite: shadows are **wide blur, low alpha, slight Y offset, often layered**. The element appears to *displace ambient light* rather than to *carry a dark band*.

| Trait | Reflex (sticker) | Correct (atmospheric) |
|---|---|---|
| Blur radius | 12–24 px | **48–72 px** (≥ 3× the element's height for floating UI) |
| Alpha | 0.35–0.6 | **0.16–0.28** |
| Y offset | small (2–8 px) | small (16–32 px) — large in absolute terms but small relative to blur |
| Spread | 0 or positive | **negative** (`-10` to `-14`) — pinches the perimeter so the shadow hugs the element |
| Layers | 1 | **2** — a wider faint pass + a smaller tighter pass for the close contact |

**Recipe (for floating glass / pill UI on a dark canvas):**

```css
box-shadow:
  /* Glass border (inset, as in principles.md § Glass material) */
  inset 0 1px 0 rgba(255,255,255,0.10),
  inset 0 0 0 1px rgba(255,255,255,0.06),
  /* Ambient — wide diffuse displacement */
  0 24px 60px -12px rgba(0,0,0,0.28),
  /* Contact — a tighter shadow for the close ground plane */
  0 6px 18px -8px rgba(0,0,0,0.16);
```

For a white pill on a dark canvas (CTA button), use the same recipe but **tint the shadow toward the pill's color** — a faint white glow around a white pill reads as the pill is its own light source. Drop the alpha further (`0.16 / 0.12`).

**Why two layers help:** a single shadow with `60px blur` and `0.28 alpha` looks like the element is floating high but disconnected from the ground. Adding the second layer (`18px blur` / `0.16 alpha`) re-anchors the contact point. Together they read as "elevated but real," not "stuck on top."

**Don't:**
- Reach for a colored shadow (`rgba(120, 60, 200, 0.4)`) for "atmosphere." Colored shadows almost always read as toy. If the canvas needs a colored glow, use a separate radial-gradient pseudo-element with `filter: blur()`, not box-shadow.
- Stack the ambient with `filter: drop-shadow()` for the same surface — they don't compose linearly, and you end up with a doubled muddy halo. Pick box-shadow or drop-shadow, not both.
- Use `text-shadow` on text sitting on glass — same hazard as colored shadow plus it muddies the type (see § What you always keep).

This rule supersedes the older "use `--as-shadow-card / -float / -menu` tokens" guidance for **dark** canvases. Those tokens are calibrated for the baseline's warm off-white ground (4% / 8% alpha) and are too faint to register on dark grounds. For dark, hand-roll using the recipe above.

---

## Chrome on hero canvases — two failure modes

Chrome here means the persistent UI shell on a hero canvas: top nav, brand mark, auth pill, footer meta. It has two opposite failure modes, and the right level is the narrow middle.

| Failure mode | What it looks like | Why it fails |
|---|---|---|
| **Under-designed chrome** | Naked text links in a row, brand wordmark with no treatment, no visible state | Reads as "unfinished mockup." Even on a quiet canvas, the chrome row needs *some* designed surface — a glass-pill nav, a divider, a status indicator, a hover/active state |
| **Over-decorated chrome** | Eyebrow pills, brand badges (`SPECTRUM`, `BETA`, `v1.0`), corner-cap meta (`Vol. I — 2026`), tiny "Design Studio" lockups | Each is a fabrication tax — the viewer registers them as content, then realizes they're decorative. Reads as "designed in a hurry to fill space" |

**The middle:** design the chrome elements that the brief actually requires (nav, brand, auth, CTA) with care — glass treatment, subtle dividers, hover/active feedback, a status dot if it earns its place — and omit *everything else*. If the brief is "welcome page," the chrome layer is nav + brand + auth. No eyebrow, no badge, no corner-cap.

**Sanity check before ship:** name every visible chrome element out loud and trace it to a sentence in the brief. If you can't, cut it.

## Tokens to link or paste

```html
<!-- Link the full token sheet -->
<link rel="stylesheet"
      href="../design-systems/anystyle/colors_and_type.css">

<!-- Or paste the essentials inline for a portable single file -->
<style>
:root {
  --ds-bg: #F3F1F1; --ds-fg: #1A1A1A; --ds-body: #5D5D5D;
  --ds-placeholder: #999999; --ds-line: #E8E8E8; --ds-line-strong: #B2B2B2;
  --ds-accent: #E95151;
  --ds-shadow-card: 0 8px 24px rgba(28,28,32,.04);
  --ds-shadow-float: 0 0 2px rgba(28,28,32,.16), 0 8px 16px rgba(28,28,32,.08);
  --ds-radius-card: 12px; --ds-radius-panel: 16px; --ds-radius-pill: 999px;
}
body { background: var(--ds-bg); color: var(--ds-body);
  font: 400 16px/1.5 Inter, "PingFang SC", system-ui, sans-serif;
  letter-spacing: 0.015em; }
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after { animation-duration: .001ms !important;
    transition-duration: .001ms !important; }
}
</style>
```
