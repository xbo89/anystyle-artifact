# Canvas presets

Choose a canvas **before** you compose. The canvas defines the grid, the safe area, and the aspect ratio. Don't compose freeform and resize at the end — the result will be off.

## Generic presets

| Preset | Size (px) | Aspect | Use for | Grid | Safe area inset |
|---|---|---|---|---|---|
| `card-portrait` | 480 × 600 | 4:5 | Feature card, product callout, single-message artifact | 8-col, 24px gutter | 32 px |
| `card-square` | 1080 × 1080 | 1:1 | Social card, Instagram post, lookbook tile | 8-col, 32px gutter | 64 px |
| `card-wide` | 720 × 480 | 3:2 | Two-pane card with media + text | 12-col, 24px gutter | 40 px |
| `banner` | 1200 × 630 | ~1.91:1 | OG card, hero banner, header strip | 12-col, 32px gutter | 64 px |
| `hero` | 1440 × 900 | 16:10 | Full hero canvas with one centered idea | 12-col, 80px gutter | 96 px |
| `story` | 1080 × 1920 | 9:16 | Phone-format vertical, story / reel cover | 6-col, 32px gutter | 80 px (top/bottom 160 for safe-zone) |
| `freeform` | 100% × auto | n/a | Responsive single-column artifact, demo widget | max-width 720 | 40 px |

## Operations / marketing presets (real-world ship sizes)

These are common operations / marketing canvas sizes that ship in the wild. **If the user gives a size that matches one of these, snap to it exactly** — don't round.

| Preset | Size (px) | Aspect | What it is | Notes |
|---|---|---|---|---|
| `og-card` | 1200 × 628 | ~1.91:1 | Open Graph social card / chat-app share preview | Headline left, art right; safe area 64px |
| `banner-wide` | 1264 × 800 | 1.58:1 | Open-platform card banner | The "开平卡片 Banner" canvas. Headline + feature tiles + input pill |
| `banner-tall` | 760 × 428 | ~1.78:1 | In-product entry banner | Compact promo strip inside an app surface |
| `social-square` | 1200 × 1200 | 1:1 | Square promo for WeChat moments, Twitter, Xiaohongshu | Centered title; stacked product fragments |
| `in-product-rail` | 928 × 250 | ~3.71:1 | In-product top-of-screen promo strip | Very thin; one short line + one icon row |
| `desktop-hero` | 1920 × 838 | ~2.29:1 | Full-bleed website hero | Use a soft aurora gradient + centered input pill |
| `mini-card` | 296 × 164 | ~1.80:1 | Sidebar / list-card thumbnail | Logo + 1 line; no body copy |
| `side-rail` | 100 × 562 | ~0.18:1 | Narrow vertical rail | Just an icon stack + 1 short label, no full sentences |
| `wide-card-A` | 1000 × 498 | ~2:1 | Mid-size feature card (in-app feed) | One product UI fragment + headline |
| `wide-card-B` | 1000 × 454 | ~2.2:1 | Mid-size feature card (in-app feed, slimmer) | Same as wide-card-A but tighter vertical |
| `custom` | _user-specified_ | _any_ | User dictated exact pixel size | Use exactly what the user provided |

## Small refined presets (the "精致" sizes)

When the user says "make it feel precious / refined / 小一点", default canvas should sit between 280-640 px on its longest side. Below 800 px, the composition reads as a *considered object*, not a *poster*. Above 1000 px, anything short of a full hero composition starts feeling stretched. Use these for inline feature cards, lookbook tiles, "wow but quiet" launch announcements.

| Preset | Size (px) | Aspect | Feels like | Notes |
|---|---|---|---|---|
| `note-card` | 360 × 240 | 3:2 | Archive index card | Smallest "real card" feel; one short headline + one chip |
| `polaroid-card` | 300 × 400 | 3:4 | Object photograph | Single product, one caption — ideal for a tile-style promo |
| `product-tile` | 400 × 500 | 4:5 | Apple shop tile / Pinterest pin | Hero product visual top 60%, label band bottom 40% |
| `feature-card-A` | 480 × 270 | 16:9 | Linear/Notion embedded feature card | Slim widescreen, "click to expand" energy |
| `inline-promo` | 560 × 320 | 7:4 | Spotify episode card | Bigger headroom than feature-card-A, still slim |
| `editorial-mini` | 640 × 400 | 8:5 | Substack hero, blog header | Most generous of the "small" set; type lever shines here |

**Sizing rules at this scale:**

- Hero copy: **20-36 px**. Anything ≥ 40 px starts shouting in a 480 px wide canvas.
- Sub copy: **11-13 px**.
- Meta / eyebrow: **9-10 px** with letter-spacing `0.18em+`.
- Hero element claims **60-70%** of canvas area. The "balanced grid" reflex from large banners makes small canvases feel empty.
- Padding from edge: **16-32 px** (snap to scale). Smaller padding feels editorial-tight; larger reads as "I forgot to fill it."
- One creative lever only — at this scale, two levers is too many.

## Picking the right one quickly

| User says... | Pick |
|---|---|
| "I want to make an OG card / share image" | `og-card` (1200 × 628) |
| "make a banner for an open platform / 开平卡片" | `banner-wide` (1264 × 800) |
| "post for WeChat / Twitter / Xiaohongshu / 朋友圈" | `social-square` (1200 × 1200) |
| "in-product / in-app banner / 入口 banner" | `banner-tall` (760 × 428) or `in-product-rail` (928 × 250) depending on prominence |
| "thumbnail / list card" | `mini-card` (296 × 164) |
| "full website hero / desktop landing 头图" | `desktop-hero` (1920 × 838) |
| "vertical / mobile story" | `story` (1080 × 1920) |
| "a card / 卡片 / 一张图" (no size) | Default to `og-card` (1200 × 628) and confirm in one short sentence |
| User specifies exact px | `custom` — match exactly |

## How to set up the viewport in HTML

## How to set up the viewport in HTML

```html
<style>
  body { margin: 0; min-height: 100vh; display: grid; place-items: center;
         background: var(--ds-bg); }
  .stage { width: 480px; height: 600px; position: relative; overflow: hidden;
           background: white; border: 1px solid var(--ds-line);
           border-radius: 16px; box-shadow: var(--ds-shadow-card); }
</style>
<body>
  <div class="stage"><!-- composition lives here --></div>
</body>
```

For freeform / responsive: drop the fixed width/height on `.stage` and use `max-width` + intrinsic content.

## Grid quick-reference

Most artifacts only need a single column with vertical rhythm. Use a multi-column grid only when you have **three or more peer elements** that need to align horizontally. Reach for `display: grid` over `flex` when proportions matter; `flex` for one-dimensional flows.

### Modular scale for spacing

Use a stepped scale based on the Anystyle radius scale: **4, 8, 12, 16, 24, 32, 48, 64, 96, 128**. Don't sprinkle `padding: 11px` or `margin: 14px` — round to the scale.

## Saving the artifact

If the user wants to export the artifact as an image (for an OG card / social share), give them this snippet to drop into the browser console:

```js
// Requires html-to-image or html2canvas; for simple cases use Chrome DevTools "Capture node screenshot"
// (right-click the .stage element → Capture node screenshot)
```

Or use Chrome DevTools MCP to take the screenshot — `take_screenshot` on the `.stage` element by selector.
