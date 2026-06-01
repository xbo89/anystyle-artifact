# Anystyle baseline

> Warm-neutral, glassy, calm — a quiet, confident surface that does a lot of work out of sight. This is the house design language the `anystyle-artifact` skill builds on: a restrained baseline you deviate from deliberately, one expressive lever at a time.

## What this is

A small, opinionated design language expressed as **design tokens** (color, type, radii, spacing, shadow) plus a set of **preview cards** that show each token group in context. It is intentionally minimal: almost no color except a single warm-red accent, a glassy off-white canvas, soft 1px borders, and Inter everywhere. Nothing here is tied to a specific product — treat it as a calm default you can dress up or override.

## Index

```
/
├─ README.md             (this file)
├─ colors_and_type.css   (design tokens — CSS vars for color, type, radii, shadow)
├─ fonts/                (Inter Variable + Italic, OFL)
└─ preview/              (one small HTML card per concept — colors, type, spacing, components)
```

Link the tokens from any artifact:

```html
<link rel="stylesheet" href="design-systems/anystyle/colors_and_type.css">
```

…or paste the handful of `--ds-*` / `--as-*` vars you need into an inline `<style>` to keep a single-file artifact portable.

## Tokens — two layers, one source of truth

`colors_and_type.css` defines two layers. Pick whichever is more ergonomic for the file you're writing; they're equivalent.

- **Source tokens `--as-*`** — the raw scales (`N` neutrals, `I` accent ramp, `B` blue, `R` red, `G` green) plus semantic roles (`--as-text-title`, `--as-line-l3`, `--as-bg-body`, `--as-fill-primary`, `--as-shadow-card`, …).
- **Convenience aliases `--ds-*`** — ergonomic shortcuts used by the preview cards (`--ds-bg`, `--ds-fg`, `--ds-accent`, `--ds-line`, `--ds-r-lg`, `--ds-sp-6`, `--ds-shadow-card`, …). Every alias resolves to a source token.

### Palette

- **Neutrals** `N00 → N950` (15 steps). `N100 #F3F1F1` = canvas · `N200 #E8E8E8` = default line · `N400 #999999` = placeholder · `N600 #5D5D5D` = icon default + body-2 · `N950 #1A1A1A` = title.
- **Accent** `I50 → I900` — **`I500 #E95151`** is the signature warm red (`--as-primary-color`). The one color in the system; everything else is neutral.
- **Blue** `B50 → B900` — `B500 #3B74EA` for links, info, insert indicators.
- **Red** `R50 → R900` — `R500 #E04040` for destructive / danger (kept distinct from the accent red).
- **Green** `G50 → G900` — `G500 #2BBC6B` for success.

| Role | Token | Resolves to |
|---|---|---|
| Title text | `--as-text-title` | `N950` |
| Body text | `--as-text-body` | `N600` |
| Caption / placeholder | `--as-text-caption`, `--as-text-placeholder` | `N400` |
| Disabled | `--as-text-disabled`, `--as-icon-disabled` | `N350` |
| Link | `--as-text-link-normal` | `B500` |
| Line · default (1px) | `--as-line-l3` | `N200` |
| Line · emphasis | `--as-line-l4` | `N250` |
| Line · focus | `--as-line-l5` | `N350` |
| Canvas bg | `--as-bg-body` | `N100` |
| Panel bg | `--as-bg-base` | `white` |
| Floating panel bg | `--as-bg-float-base` | 85% white |
| Modal scrim | `--as-bg-mask` | `rgba(26,26,26,.40)` |
| Fill · hover / pressed | `--as-fill-hover`, `--as-fill-pressed` | `rgba(26,26,26,.05 / .08)` |
| Fill · primary | `--as-fill-primary` → `-hover` → `-pressed` → `-disabled` | `I500 → I600 → I700 → I200` |

## Type

**Inter** throughout, at five sizes: **36** (greeting) · **22** (section title) · **16** (body) · **14** (nav, labels) · **12** (meta, footnote) · 10 (tag, caption). Weights are 400 regular and 500 medium; 600/700 appear rarely on headings and labels. Letter-spacing `+0.015em` for body, `+0.005em` for large type, `-0.030em` on tiny tags. No serifs in the baseline (a serif is a valid *deviation* lever, not the default). Suggested CJK fallback: PingFang SC / system sans.

## Surfaces & materials

- **Backgrounds.** The whole surface sits on a warm off-white (`#F3F1F1`). Panels float on it in translucent white with `backdrop-filter: blur(24px)` and a faint `rgba(255,255,255,0.3)` inner border. No photography in chrome, no full-bleed images, no repeating textures.
- **Borders.** Always 1px, in three tones: strong `rgb(224,224,224)`, default `rgb(232,232,232)`, faint cool-tinted `rgba(109,110,146,0.21)` for outer frames.
- **Radii.** A strict scale: 4 (tag), 6, 8 (buttons, nav), 12 (cards), 16 (panels), 20 (large cards), and **999** for inputs, avatars, and pills.
- **Shadows.** Three whisper-level tiers, never colored, never stacked on one element:

| Tier | Token | Value | Used on |
|---|---|---|---|
| `card` | `--as-shadow-card` | `0 8 24 rgba(28,28,32, 4%)` | cards, citation tiles |
| `float` | `--as-shadow-float` | `0 0 2 rgba(…,16%) + 0 8 16 rgba(…,8%)` | composer, toasts, floating panels |
| `menu` | `--as-shadow-menu` | `0 6 24 rgba(0,0,0, 6%)` | dropdowns, tooltips |

- **Capsules vs chips.** Primary action surfaces (inputs, balance pills) are pill-shaped (radius 999); secondary surfaces (cards, nav) are rounded rectangles (8–20). Tags are tiny 4px-radius rectangles with a 1px border.

## Motion

Understated. Opacity fades for hover chrome (0 → 1). No bounces, no spring easing. Transitions ~150 ms, ease-out. Hover is a light wash (`rgba(26,26,26,0.05)`) inside rounded pills; the target area darkens, not the glyph. Honor `prefers-reduced-motion`.

## Tone (when the artifact carries copy)

Calm, under-claim, second-person. Sentence case everywhere. No exclamation marks, never shouty. Short, task-oriented sentences. Essentially no emoji in chrome.

## Icons

The baseline ships **no bundled icon set**. When an artifact needs glyphs, use inline SVG or a permissively-licensed set such as [Lucide](https://lucide.dev) at a 1.5px stroke with rounded caps, colored `#5D5D5D` (default) / `#1A1A1A` (active) / `#B2B2B2` (disabled), sized 14–22px to match context.

## Fonts

**Inter** (Variable + Italic) is bundled in `fonts/` under the SIL Open Font License and wired up via `@font-face` in `colors_and_type.css`. No other font files are needed.
