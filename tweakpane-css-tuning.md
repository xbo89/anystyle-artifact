# Tweakpane CSS-vars tuning pattern

The variant of the Tweakpane tuner used when the artifact is built with HTML / CSS / SVG / DOM (no WebGL shader). All tunable values become CSS custom properties on `:root`, and a single `apply()` function pushes `PARAMS` → root style.

For the shader-uniforms variant (artifact uses WebGL), see `templates/single-html-tweakpane-tuner.html` and § Tunable parameters in `principles.md`.

## When to use this variant

- Artifact is a banner / hero / OG / dialog / card built with HTML + CSS (and optionally SVG / Canvas2D).
- 10+ tunable values across multiple aspects (palette, geometry, motion timing, material, layout).
- The user will want to A/B several looks and lock one in.

## The eight load-bearing pieces

### 1. PARAMS — single source of truth, grouped by element role

```js
const PARAMS = {
  palette:      { orange: '#F5663B', ink: '#1A1A1A', /* ... */ },
  bg:           { driftMul: 1, blobAColor: '#F5663B', blobAAlpha: 0.95, /* ... */ },
  card:         { width: 264, height: 80, radius: 12, /* ... */ },
  placeholders: { height: 6, gap: 8, color: '#E4DFD8', /* ... */ },
  // one group per visual subsystem — palette / bg / card / placeholders / tag /
  // actions / chips / active / dispersion / cursor / anim
  anim:         { loopDur: 6.0 },
};

const DEFAULTS = structuredClone(PARAMS);  // snapshot for Reset
```

Group by **element role** (palette / background / card / chips / cursor), not by property type (all colors / all sizes). Folders in Tweakpane mirror these groups, so the user can find a control by "which thing am I tuning."

### 2. apply() — PARAMS → CSS custom properties on `:root`

A single function pushes every value to a CSS custom property on `document.documentElement`:

```js
function apply() {
  const r = document.documentElement.style;
  const p = PARAMS;

  r.setProperty('--orange',         p.palette.orange);
  r.setProperty('--card-w',         p.card.width + 'px');
  r.setProperty('--card-bg-alpha',  p.card.bgAlpha);     // unitless, for use in color-mix / rgba
  r.setProperty('--blob-a-color',   p.bg.blobAColor);
  r.setProperty('--blob-a-alpha',   p.bg.blobAAlpha);    // unitless number
  r.setProperty('--loop-dur',       p.anim.loopDur + 's');
  // ... one setProperty per leaf field
}
apply();                                // initial sync
pane.on('change', () => apply());       // live tuning
```

Two rules:
- Numeric dimensions get `+ 'px'`, `+ 's'`, `+ '%'`.
- Alpha values stay **unitless** — they need to be usable inside `color-mix()` / `rgba()` / `box-shadow`.

### 3. CSS reads everywhere from `var()`

Every tunable property in your stylesheet uses `var(--name)`:

```css
.card {
  width: var(--card-w);
  height: var(--card-h);
  border-radius: var(--card-radius);
  background: rgba(255, 255, 255, var(--card-bg-alpha));
}
```

Provide sensible fallbacks via `var(--name, default)` only if the artifact must render before `apply()` runs. Otherwise the `:root` defaults (see § First-paint truth, principle 8) are the single source.

### 4. `color-mix()` for tunable color × alpha gradients

Hardcoded `rgba(R, G, B, a)` in a gradient can't be tuned by a separate "color" and "alpha" variable. The workaround is `color-mix()`:

```css
.blob-a {
  background: radial-gradient(circle at 40% 40%,
    color-mix(in srgb, var(--blob-a-color) calc(var(--blob-a-alpha) * 100%), transparent) 0%,
    color-mix(in srgb, var(--blob-a-color) calc(var(--blob-a-alpha) * 60%),  transparent) 28%,
    transparent 70%);
}
```

This composes the hex color with the unitless alpha at every stop. Tweaking either via Tweakpane re-renders the gradient live.

Browser support: Chrome 111+, Safari 16.2+, Firefox 113+ — all stable from mid-2023. For artifacts that target older browsers, fall back to rebuilding the gradient string in JS.

### 5. `var()` inside `@keyframes` updates live

Animations using `var(--alpha)` inside `rgba()` or `box-shadow` re-evaluate as the variable changes. This means **pulse alpha**, **press radius**, **send-button color** — anything that needs to be tunable in mid-animation — works:

```css
@keyframes chip-click {
  56% {
    box-shadow:
      inset 0 1px 0 rgba(255,255,255,0.7),
      0 0 0 4px rgba(238, 90, 42, var(--pulse-alpha)),
      0 1px 4px -2px rgba(40,30,25,.18);
  }
  66% {
    box-shadow:
      inset 0 1px 0 rgba(255,255,255,0.7),
      0 0 0 var(--pulse-radius) rgba(238, 90, 42, 0),
      0 2px 6px -2px rgba(40,30,25,.12);
  }
}
```

Tuning `--pulse-alpha` or `--pulse-radius` takes effect on the next iteration of the loop — typically within a second.

### 6. A single `--loop-dur` threads every loop animation

When multiple loop animations need to stay in sync (cursor entry, chip press, send-button bounce, card float, tag fade-in), tie them all to one variable:

```css
.cursor      { animation: cursor-loop var(--loop-dur) cubic-bezier(.55,.05,.45,1) infinite; }
.chip.is-hi  { animation: chip-click  var(--loop-dur) ease-in-out infinite; }
.send        { animation: send-bounce var(--loop-dur) ease-in-out infinite; }
.card        { animation: card-float  var(--loop-dur) ease-in-out infinite; }
.tag         { animation: tag-appear  var(--loop-dur) ease-in-out infinite; }
```

One Tweakpane slider then controls "how fast the whole story plays" — the choreography stays in sync regardless of speed.

### 7. Panel structure — folders by role, two buttons at the bottom

```js
const pane = new Pane({ title: 'Tune · <canvas size> banner', expanded: false });
Object.assign(pane.element.style, {
  position: 'fixed', top: '24px', right: '24px',
  width: '280px', zIndex: '9999',
  maxHeight: 'calc(100vh - 48px)', overflow: 'auto',
});

// one folder per element subsystem, all collapsed
const fPal = pane.addFolder({ title: 'Palette',       expanded: false });
const fBg  = pane.addFolder({ title: 'Background',    expanded: false });
const fCard= pane.addFolder({ title: 'Composer card', expanded: false });
// ...

pane.addBlade({ view: 'separator' });
const resetBtn = pane.addButton({ title: 'Reset to defaults' });
const copyBtn  = pane.addButton({ title: 'Copy params (JSON)' });

resetBtn.on('click', () => {
  const restore = (dst, src) => {
    for (const k of Object.keys(src)) {
      if (typeof src[k] === 'object' && src[k] !== null) restore(dst[k], src[k]);
      else dst[k] = src[k];
    }
  };
  restore(PARAMS, DEFAULTS);
  pane.refresh();
  apply();
});

copyBtn.on('click', async () => {
  const json = JSON.stringify(PARAMS, null, 2);
  try { await navigator.clipboard.writeText(json); }
  catch { console.log('Tweakpane params (clipboard unavailable):\n' + json); }
});
```

Both the root pane and every folder use `expanded: false`. Otherwise the panel covers the artifact on first paint and the user has to collapse it before seeing what they're tuning.

### 8. First-paint truth — `:root` defaults and `PARAMS` must agree

There are **two sources of truth** for what the artifact looks like:

1. The CSS `:root { ... }` block — what the browser paints before any JS runs.
2. The `PARAMS = { ... }` literal — what the script applies once Tweakpane runs.

If they disagree, the user sees a flash: the CSS look paints, then ~80 ms later the JS hydrates and "snaps" to a different look. Confusing and unprofessional.

**Rule:** when locking in a tuned look (see § Lock-in cycle below), update **both** sides at once. They describe the same artifact at two moments in time; they must match.

## Lock-in cycle

1. User tunes via Tweakpane.
2. User clicks **Copy params (JSON)**.
3. User pastes JSON into chat.
4. You update **both**:
   - The `const PARAMS = { ... }` JS literal.
   - The matching `:root { ... }` CSS variable defaults.

A single value in two places. Both must be updated atomically; updating one and not the other recreates the first-paint flash.

## Loading Tweakpane v4 in a single-file artifact

```html
<script type="module">
  // ... PARAMS, apply() ...

  try {
    const { Pane } = await import('https://cdn.jsdelivr.net/npm/tweakpane@4.0.5/+esm');
    const pane = new Pane({ /* ... */ });
    // ... bindings, buttons ...
    pane.on('change', () => apply());
  } catch (err) {
    console.warn('Tweakpane failed to load — artifact still renders with default params.', err);
  }
</script>
```

The `+esm` suffix on the JSDelivr URL produces a clean ESM build that works inside `<script type="module">`. The dynamic `import()` runs after first paint, so Tweakpane never blocks the artifact's initial render.

Wrap in `try / catch`: if the CDN is unreachable, the artifact still renders with the CSS defaults; only the panel is missing.

## Anti-patterns

- ❌ **Editing individual element styles in `apply()`.** `element.style.background = ...` in a loop is slow and scattered. Use CSS vars + `var()` in stylesheets — one DOM property set per param, regardless of how many elements consume it.
- ❌ **Rebuilding gradient strings in JS.** If you find yourself stringifying `radial-gradient(...)` to update a color, you forgot `color-mix()`. Use the CSS-side composition.
- ❌ **Folders with `expanded: true` by default.** The user can't see what they're tuning if a 12-folder pane is open on first paint.
- ❌ **Forgetting `structuredClone(PARAMS)`.** If `DEFAULTS = PARAMS` (a shared reference), the Reset button does nothing — both sides mutate together.
- ❌ **Skipping the `:root` update on lock-in.** Causes the first-paint flash. Two sources of truth must match.

## Reference implementation

The Build-slides banner at `demo/19_20260528_build-slides-chip-banner/index.html` (in the parent skill workspace) implements this pattern at full scale: ~60 tunable params, 11 folders, color-mix() backgrounds, `--loop-dur`-threaded animations, locked-in defaults. Use it as a working example to copy from.
