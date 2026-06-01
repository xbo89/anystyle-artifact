# Effect techniques — named recipe families

A catalog of **named effects** with minimum recipes. Each one is "one expressive lever" you can pick in stage 4 of `workflow.md`. The goal is to give the artifact a recognizable craft moment without re-inventing the technique.

> **One lever per artifact.** Don't stack two of these on the same piece (e.g. holographic + liquid glass + parallax → "designed for showcase" gloss that fights brand calm). Pick one and execute it well.

> **All recipes here are minimum viable.** Adapt freely. Don't paste verbatim; understand the principle, tune to the brief.

---

## Table of contents

| # | Family | Lever | Best for |
|---|---|---|---|
| 1 | Parallax | Depth + scroll | Lookbook, multi-section card, scroll-narrative |
| 2 | Holographic | Hue-shifting reflective surface | "Premium artifact," trading-card hero, badge |
| 3 | Liquid glass | Apple-style refractive surface | Hero panel, floating widget over imagery |
| 4 | CSS 3D | Card flip, depth layering, planar rotation | Product reveal, "show another side" |
| 5 | Bento layout | Grid-of-tiles, varied sizes | Lookbook, feature summary, content garden |
| 6 | SVG filters | feTurbulence, feColorMatrix, feDisplacementMap | Texture overlay, painterly, animated mask |
| 7 | Particles | Drift / spawn / flow fields | Ambient backdrop, hero motion bed |
| 8 | Physics | Gravity, springs, constraints | Playful demo, drag-to-disturb interaction |
| 9 | Kinetic typography | Per-char / per-word reveals | Hero text, headline craft |
| 10 | Marker highlights | Sweep, circle, underline, scribble | Per-word emphasis in editorial text |
| 11 | Prism / light dispersion | Beam in → focal element → spectrum fan out | AI/generative hero, "one input → infinite outputs" narrative |

---

## 1 · Parallax

**Lever:** depth through differential motion. Foreground moves more than background.

**When to pick:** scroll-driven artifact, multi-layer lookbook, hero card where one image should feel "behind glass."

**Two flavors:**

### 1a. CSS-only scroll parallax (zero JS)

```html
<div class="hero">
  <img class="bg" src="city.jpg">
  <h1 class="title">Spring Lookbook</h1>
</div>

<style>
  .hero { position: relative; height: 100vh; overflow: hidden; perspective: 1px; transform-style: preserve-3d; }
  .bg   { position: absolute; inset: 0; object-fit: cover; transform: translateZ(-2px) scale(3); }
  .title{ position: relative; transform: translateZ(0); padding: 40vh 0 0 40px; }
</style>
```

`perspective + translateZ + scale` is the original CSS parallax — battle-tested, no JS.

### 1b. simpleParallax for one or two images

```html
<script src="https://cdn.jsdelivr.net/npm/simple-parallax-js@6/dist/simpleParallax.min.js"></script>
<img src="hero.jpg" class="hero">
<script>new simpleParallax(document.querySelector('.hero'), { scale: 1.4, delay: 0.4 });</script>
```

See `lib-catalog.md` § 20.

### 1c. GSAP ScrollTrigger for choreographed parallax

When the parallax is layered with text reveals, scaling, and pinning:

```js
gsap.registerPlugin(ScrollTrigger);
gsap.to('.bg',    { yPercent: -30, ease: 'none', scrollTrigger: { trigger: '.hero', scrub: 1 } });
gsap.to('.title', { yPercent:  20, ease: 'none', scrollTrigger: { trigger: '.hero', scrub: 1 } });
```

Pair with **Lenis** (`lib-catalog.md` § 9) for smooth native-feel scrolling.

**Don't:** overdo Z-depth. Two layers usually beats five. Honor `prefers-reduced-motion`.

---

## 2 · Holographic card (Pokémon-style)

**Lever:** hue-shifting reflective surface that tracks the cursor / device tilt.

**When to pick:** "premium artifact" brief — badge, trading card, hero callout, OG card with brand mark.

**Reference:** <https://poke-holo.simey.me/>

**Recipe:**

```html
<div class="holo">
  <img src="card-art.jpg">
  <div class="shine"></div>      <!-- conic gradient layer -->
  <div class="glare"></div>      <!-- specular highlight -->
</div>

<style>
  .holo { position: relative; border-radius: 16px; overflow: hidden; isolation: isolate;
          transform-style: preserve-3d; transition: transform .2s ease-out; }
  .holo img { display: block; width: 100%; }
  .shine, .glare { position: absolute; inset: 0; pointer-events: none; }

  /* Hue-shifting holographic sheen */
  .shine {
    background: conic-gradient(from var(--ang, 0deg) at 50% 50%,
      hsl(0   100% 70% / .6),
      hsl(60  100% 70% / .6),
      hsl(120 100% 70% / .6),
      hsl(180 100% 70% / .6),
      hsl(240 100% 70% / .6),
      hsl(300 100% 70% / .6),
      hsl(360 100% 70% / .6));
    mix-blend-mode: color-dodge;
    opacity: var(--shine-op, 0);
    transition: opacity .2s;
  }

  /* Specular highlight that follows the cursor */
  .glare {
    background: radial-gradient(circle at var(--mx, 50%) var(--my, 50%),
      rgba(255,255,255,.55) 0%, rgba(255,255,255,0) 40%);
    mix-blend-mode: overlay;
  }
</style>

<script>
  const card = document.querySelector('.holo');
  card.addEventListener('pointermove', (e) => {
    const r = card.getBoundingClientRect();
    const x = (e.clientX - r.left) / r.width;
    const y = (e.clientY - r.top)  / r.height;
    const rx = (y - .5) * -14;     // tilt: y -> rotateX
    const ry = (x - .5) *  14;     // tilt: x -> rotateY
    card.style.transform = `perspective(800px) rotateX(${rx}deg) rotateY(${ry}deg)`;
    card.style.setProperty('--mx', `${x * 100}%`);
    card.style.setProperty('--my', `${y * 100}%`);
    card.style.setProperty('--ang', `${x * 360}deg`);
    card.style.setProperty('--shine-op', .9);
  });
  card.addEventListener('pointerleave', () => {
    card.style.transform = '';
    card.style.setProperty('--shine-op', 0);
  });
</script>
```

**Key principles:**

- **Conic gradient** for the hue cycle, not animated `hue-rotate` (which lags on lower-end devices).
- **`mix-blend-mode: color-dodge` for shine, `overlay` for glare** — gives the metallic sheen vs the wet highlight.
- **`isolation: isolate`** on the card so blends don't bleed into the page.
- The cursor angle drives `--ang` on the conic gradient, not the cursor position alone — that's what makes it feel reflective rather than "spotlight following cursor."
- **`color-dodge` needs a non-white base to lift.** Dodge over pure white returns white — the sheen disappears. Before the `.shine` layer, add a `.pearl` layer with a soft pastel wash (multiple low-opacity radial gradients in pink / lavender / teal / peach over a near-white linear base). Dodge then has surface to brighten into rainbow. Without this, holographic cards on white backgrounds look broken in static screenshots.
- **Idle auto-shimmer.** Static screenshots (OG cards, PDFs, headless renders) won't capture cursor interaction. Use CSS `@property` to register `--ang`, `--mx`, `--my` as animatable, then a slow `@keyframes` cycle so the holo is visible at any moment. Cursor handler removes the `idle` class to take over.

**Touch:** swap `pointermove` for `deviceorientation` on mobile (where supported), or fall back to a slow auto-rotation.

---

## 3 · Liquid glass (refractive surface)

**Lever:** Apple-style frosted refractive panel that bends what's behind it.

**When to pick:** floating hero widget over imagery / colorful background. Goes flat over plain canvas — needs visual content to refract.

**Reference:** <https://kube.io/blog/liquid-glass-css-svg/>

**Two flavors:**

### 3a. CSS-only (no displacement)

The Anystyle baseline. Cheap, ships everywhere:

```css
.glass {
  background: rgba(255,255,255,.55);
  backdrop-filter: blur(24px) saturate(1.4);
  -webkit-backdrop-filter: blur(24px) saturate(1.4);
  border: 1px solid rgba(255,255,255,.6);
  border-radius: 20px;
  box-shadow: 0 16px 40px rgba(0,0,0,.08), inset 0 1px 0 rgba(255,255,255,.5);
}
```

### 3b. SVG-displaced (true refraction)

When you need it to feel like real liquid glass — distorts what's behind:

```html
<svg style="position:absolute;width:0;height:0">
  <filter id="liquid">
    <feTurbulence type="fractalNoise" baseFrequency="0.012 0.018" numOctaves="2" seed="3" result="noise"/>
    <feDisplacementMap in="SourceGraphic" in2="noise" scale="14" xChannelSelector="R" yChannelSelector="G"/>
    <feGaussianBlur stdDeviation="6"/>
  </filter>
</svg>

<div class="liquid-glass">
  <h2>Anystyle</h2>
</div>

<style>
  .liquid-glass {
    background: rgba(255,255,255,.45);
    backdrop-filter: blur(20px);
    filter: url(#liquid);
    border-radius: 24px;
    padding: 36px;
  }
</style>
```

**Warnings:**

- Safari renders SVG filters differently from Chrome — test both before shipping.
- The displaced version is **expensive** — fine for a hero card, never for many tiles.
- Always provide a static fallback for `prefers-reduced-transparency`.

---

## 4 · CSS 3D — card flip, depth panels

**Lever:** rotate a card in 3D to reveal another side, or float panels at depth.

**When to pick:** product reveal ("front / back"), comparison ("before / after"), playful "show me the inside" moments.

**Recipe — card flip:**

```html
<div class="flip">
  <div class="face front">Front</div>
  <div class="face back">Back</div>
</div>

<style>
  .flip { position: relative; width: 320px; height: 200px; transform-style: preserve-3d;
          transition: transform .8s cubic-bezier(.7, 0, .15, 1);
          cursor: pointer; }
  .flip:hover { transform: rotateY(180deg); }
  .face { position: absolute; inset: 0; backface-visibility: hidden;
          border-radius: 16px; display: grid; place-items: center;
          background: rgba(255,255,255,.85); border: 1px solid rgba(109,110,146,.18); }
  .back { transform: rotateY(180deg); background: #E95151; color: white; }
</style>
```

**Recipe — depth panels (3 stacked):**

```html
<div class="scene">
  <div class="panel p1"></div>
  <div class="panel p2"></div>
  <div class="panel p3"></div>
</div>

<style>
  .scene { perspective: 1200px; transform-style: preserve-3d; }
  .panel { position: absolute; width: 320px; height: 200px; border-radius: 16px;
           background: rgba(255,255,255,.85); border: 1px solid rgba(109,110,146,.18); }
  .p1 { transform: translateZ(0px)   rotateY(0deg); }
  .p2 { transform: translateZ(-60px) translateX(20px) rotateY(-6deg); }
  .p3 { transform: translateZ(-120px) translateX(40px) rotateY(-12deg); }
</style>
```

**Pair with:** **Atropos** for cursor-tilt instead of static depth (see `lib-catalog.md` § 18).

---

## 5 · Bento layout

**Lever:** an irregular grid of tiles, each with one strong element. Originally Apple's "lookbook of features."

**When to pick:** multi-item summary (4-6 features), product showcase, end-of-year recap card, feature-grid OG.

**Recipe:**

```html
<div class="bento">
  <div class="cell hero">  <span class="num">01</span><h2>Hero feature</h2></div>
  <div class="cell tall">  <h3>Tall</h3></div>
  <div class="cell square"><h3>Square</h3></div>
  <div class="cell wide">  <h3>Wide</h3></div>
  <div class="cell small"> <h3>Small</h3></div>
</div>

<style>
  .bento {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    grid-auto-rows: 200px;
    gap: 16px;
    padding: 32px;
  }
  .cell { background: rgba(255,255,255,.92); border: 1px solid var(--ds-line, #E8E8E8);
          border-radius: 20px; padding: 24px; display: flex; flex-direction: column;
          justify-content: space-between; }
  .hero   { grid-column: 1 / 3; grid-row: 1 / 3; background: #1A1A1A; color: white; }
  .tall   { grid-column: 3 / 4; grid-row: 1 / 3; }
  .square { grid-column: 4 / 5; grid-row: 1 / 2; }
  .wide   { grid-column: 1 / 3; grid-row: 3 / 4; }
  .small  { grid-column: 3 / 5; grid-row: 3 / 4; }
</style>
```

**Rules:**

- **Hero cell is 2× the others** in at least one dimension. Without a hero, it's just a grid.
- **Vary cell sizes** — bento with all-equal cells is just a grid.
- **One accent cell** (dark, colored, or with an image) — the rest stay neutral.
- Keep to **5-7 cells max** for a single artifact. More than that and the eye loses anchor.

---

## 6 · SVG filters — texture, painterly, animated mask

**Lever:** SVG filter primitives (`feTurbulence`, `feColorMatrix`, `feDisplacementMap`, `feGaussianBlur`, `feMorphology`) produce GPU-accelerated effects that work on **any** DOM element — text, images, divs.

**When to pick:** painterly texture overlay, animated mask reveals, distortion effects, color separation.

### 6a. Grain texture overlay (anti-banding)

```html
<svg style="position:absolute;width:0;height:0">
  <filter id="grain">
    <feTurbulence baseFrequency="0.9" numOctaves="2" seed="4"/>
    <feColorMatrix values="0 0 0 0 1   0 0 0 0 1   0 0 0 0 1   0 0 0 .15 0"/>
  </filter>
</svg>
<div class="hero" style="filter: url(#grain) blend(multiply);"></div>
```

For pure overlay, prefer the CSS data-URI pattern (used in many demos in this skill) — but SVG filters animate.

### 6b. Animated heat-haze / displacement

```html
<svg style="position:absolute;width:0;height:0">
  <filter id="haze">
    <feTurbulence baseFrequency="0.02" numOctaves="3" seed="1">
      <animate attributeName="baseFrequency" values="0.02;0.025;0.02" dur="6s" repeatCount="indefinite"/>
    </feTurbulence>
    <feDisplacementMap in="SourceGraphic" scale="8"/>
  </filter>
</svg>
<h1 class="hero-text" style="filter: url(#haze);">Anystyle</h1>
```

### 6c. Color separation / RGB split

```html
<svg style="position:absolute;width:0;height:0">
  <filter id="rgb-split">
    <feColorMatrix in="SourceGraphic" type="matrix"
      values="1 0 0 0 0   0 0 0 0 0   0 0 0 0 0   0 0 0 1 0" result="r"/>
    <feOffset in="r" dx="-2" dy="0" result="r-off"/>
    <feColorMatrix in="SourceGraphic" type="matrix"
      values="0 0 0 0 0   0 1 0 0 0   0 0 0 0 0   0 0 0 1 0" result="g"/>
    <feColorMatrix in="SourceGraphic" type="matrix"
      values="0 0 0 0 0   0 0 0 0 0   0 0 1 0 0   0 0 0 1 0" result="b"/>
    <feOffset in="b" dx="2" dy="0" result="b-off"/>
    <feMerge><feMergeNode in="r-off"/><feMergeNode in="g"/><feMergeNode in="b-off"/></feMerge>
  </filter>
</svg>
<h1 class="hero-text" style="filter: url(#rgb-split);">Anystyle</h1>
```

**Warnings:**

- SVG filters can be **expensive** on large surfaces — favor them on small elements (text, badges, single cards), not whole pages.
- Test Safari — some filter chains render differently than Chrome.

---

## 7 · Particles — drift, spawn, flow fields

**Lever:** many small moving things create ambience without competing with content.

**Three flavors by scale:**

### 7a. CSS keyframes (handful of particles, no JS)

```css
.dot { position: absolute; width: 3px; height: 3px; border-radius: 999px;
       background: #E95151; opacity: .5; animation: drift 12s linear infinite; }
.dot:nth-child(2) { animation-duration: 16s; animation-delay: -3s; left: 60%; }
.dot:nth-child(3) { animation-duration: 9s;  animation-delay: -7s; left: 30%; }
@keyframes drift {
  from { transform: translate3d(0, 110vh, 0); }
  to   { transform: translate3d(40px, -20vh, 0); }
}
```

### 7b. Canvas 2D (50-500 particles, JS only)

```js
const canvas = document.querySelector('canvas');
const ctx = canvas.getContext('2d');
canvas.width = innerWidth; canvas.height = innerHeight;

const N = 200;
const ps = Array.from({length: N}, () => ({
  x: Math.random() * canvas.width,
  y: Math.random() * canvas.height,
  vx: (Math.random() - .5) * .4,
  vy: (Math.random() - .5) * .4,
  r: Math.random() * 1.5 + .5,
}));

(function tick() {
  ctx.fillStyle = 'rgba(243,241,241,.15)';  // baseline canvas with trail
  ctx.fillRect(0, 0, canvas.width, canvas.height);
  ctx.fillStyle = '#E95151';
  for (const p of ps) {
    p.x = (p.x + p.vx + canvas.width)  % canvas.width;
    p.y = (p.y + p.vy + canvas.height) % canvas.height;
    ctx.beginPath(); ctx.arc(p.x, p.y, p.r, 0, Math.PI * 2); ctx.fill();
  }
  requestAnimationFrame(tick);
})();
```

### 7c. PixiJS or WebGL instanced (1k+ particles)

When density passes ~500 use **PixiJS** sprites (`lib-catalog.md` § 13) or instanced WebGL. Don't push Canvas 2D past 500 — paint cost explodes.

**Flow-field variation:** drive `p.vx, p.vy` from a noise function (`noise(p.x*.005, p.y*.005, t*.01)`) instead of a constant — gives "wind through reeds" motion.

---

## 8 · Physics — playful, draggable, satisfying

**Lever:** Newtonian feel — things have weight, fall, stack, bounce.

**When to pick:** playful demo, interactive moment ("drag the cards"), tactile feedback. Out of place for serious / editorial content.

**Recipe:** see `lib-catalog.md` § 8 (matter-js) for full snippet.

**Key principles:**

- **Restitution + friction tuning are the entire vibe** — `restitution: 0.6, friction: 0.08` gives a "rubber" feel; `restitution: 0.1, friction: 0.6` is "heavy." Experiment with Tweakpane bindings.
- **MouseConstraint** is what makes physics demos feel alive — without drag, it's just gravity.
- **Camera-frame the action** — invisible walls at the edges. Don't let things fall off screen unless that's the bit.
- For 3D physics in R3F, use **react-three-rapier** (the modern successor to cannon-es).

---

## 9 · Kinetic typography

**Lever:** characters / words enter individually, not as a block.

**When to pick:** hero text, headline craft, any moment where the type *is* the artifact.

**Recipe — GSAP SplitText (3.13+, free):**

```js
gsap.registerPlugin(SplitText);
const split = SplitText.create('.headline', { type: 'chars,words' });
gsap.from(split.chars, {
  y: 60, opacity: 0, rotateX: -60,
  stagger: 0.025,
  duration: 0.7,
  ease: 'back.out(1.4)',
});
```

**Recipe — Splitting.js + CSS only** (when GSAP is overkill):

See `lib-catalog.md` § 10.

**Effect variants:**

- **Rise:** `y: 40 → 0, opacity: 0 → 1`. Default workhorse.
- **Flip-in:** `rotateX: -90 → 0`. Dramatic; use sparingly.
- **Stretch:** `scaleX: 0 → 1, transformOrigin: 'left'`. Reads as "unfurling."
- **Magnetic-cursor:** chars displace toward cursor — drop-in for a hero treatment.

**Don't:**

- Animate more than ~20 characters at a time (lag on lower-end devices).
- Use elastic / bouncy easings on long words — reads as silly.

---

## 10 · Marker highlights — sweep, circle, underline, scribble

**Lever:** per-word emphasis — a marker sweep, a hand-drawn circle, an underline that draws itself.

**When to pick:** editorial copy where one or two words need emphasis without changing color (color shouts; a marker says "look here").

**Recipe — sweep highlight:**

```html
<p>The new feature is <span class="sweep">finally here</span>.</p>

<style>
  .sweep { position: relative; }
  .sweep::after {
    content: '';
    position: absolute; left: -2px; right: -2px; top: 60%; bottom: -2px;
    background: rgba(233,81,81,.28);
    transform-origin: left;
    transform: scaleX(0);
    z-index: -1;
    animation: sweep 0.6s ease-out 0.4s forwards;
  }
  @keyframes sweep { to { transform: scaleX(1); } }
</style>
```

**Recipe — drawn underline (SVG stroke-dashoffset):**

```html
<p>Try <span class="ul-word">Anystyle <svg viewBox="0 0 120 12"><path d="M2 8 Q 60 -2, 118 8" stroke="#E95151" stroke-width="2" fill="none" pathLength="100" stroke-dasharray="100" stroke-dashoffset="100"/></svg></span> today.</p>

<style>
  .ul-word svg { position: absolute; left: 0; right: 0; bottom: -4px; width: 100%; }
  .ul-word svg path { animation: draw 0.8s ease-out 0.6s forwards; }
  @keyframes draw { to { stroke-dashoffset: 0; } }
</style>
```

**Recipe — hand-drawn circle / scribble:**

For full deterministic SVG circle / scribble / sketchout reveals see the **hyperframes** skill's `references/css-patterns.md` — those patterns are seek-friendly and battle-tested.

---

## 11 · Prism / light dispersion — beam in, spectrum fan out

**Lever:** a horizontal beam enters from the canvas edge, strikes a focal element (gem, crystal, logo-as-glass), and exits as a chromatic rainbow fan. The composition has a strong left-right axis. Often paired with a typographic move where the beam passes *between* the two lines of the hero — the visual cuts through the type rather than competing with it.

**When to pick:** "from one prompt, infinite outputs" / "decompose / refract / discover" / any AI- or generative-product narrative where a single input becomes a spectrum of results.

**Anatomy — three independent layers, each tunable in isolation:**

1. **Incoming beam.** A narrow gaussian streak from the edge, truncated *before* the focal element so it visually "enters" the crystal. Use the **spotlight recipe** in `lib-catalog.md § Shader recipes`.
2. **Focal element.** Two grades:
   - **2D shader rhombus / SDF** — cheap, no Three.js, good for a first pass / static hero.
   - **Three.js `MeshPhysicalMaterial` crystal** with `transmission` + `dispersion` — required if the brief calls for "real glass." See `lib-catalog.md § Three.js recipes — SVG path → 3D extruded logo crystal` when the focal element is a brand mark.
3. **Outgoing spectrum fan.** N chromatic-shifted gaussian beams emerging from the right side of the focal element, each at a slightly different angle (dispersion bias). 7–12 bands reads as a complete spectrum; below 5 reads as "stripes," above 16 muddies into a wash.

**Recipe — outgoing spectrum fan (fragment shader, ASCII only):**

```glsl
// outBand() is the spotlight recipe from lib-catalog (a single gaussian-cone beam).
// spectrum(t) maps t in [0,1] to a ROYGBV stop palette.

vec3 outgoingSpectrum(vec2 p, vec2 tip, float t) {
  vec3 col = vec3(0.0);
  const int N = 12;
  for (int i = 0; i < N; i++) {
    float ti = float(i) / float(N - 1);                  // 0..1 wavelength
    float biased = mix(ti, pow(ti, 1.0 + uBias), 0.6);   // dispersion weight
    float angle = mix(-uSpread, uSpread, biased)
                + sin(t * 0.6 + ti * 6.28) * 0.012;      // tiny shimmer
    col += spectrum(ti) * outBand(p, tip, angle);
  }
  return col * (uBright / float(N));
}
```

The `(uBright / N)` normalization is important — without it, adding bands brightens the whole fan instead of refining its color resolution.

**Composition tip — beam as type divider.**
A horizontal beam at canvas-Y ≈ 0.50 naturally bisects the hero. Layout the two H1 lines with an explicit gap that the beam's vertical extent passes through. The reader perceives the beam *separating* the lines, not crossing through them. Concretely on 800–900 px tall canvases:

```css
.hero-title { font: 900 110px/0.94 Inter; letter-spacing: -0.045em; }
.hero-title .line-1 { display: block; margin-bottom: 86px; } /* slot for the beam */
.hero-title .line-2 { display: block; }                       /* gradient text */
```

The size contrast pattern that pairs naturally with this: line 2 styled with a `background-clip: text` ROYGBV gradient — the spectrum the beam is fanning to.

**Don't:**
- Make the beam too saturated (`inBright > 8`, fully white) at the same time the spectrum fan is at full brightness — the eye reads it as two separate effects, not one transformation. Beam should be cool/blue/dim, the rainbow should be the "after" picture.
- Stack a real 3D refractive crystal on top of an already chromatically dispersing background — pick one source of rainbow. The shader spectrum fan *is* the rainbow; the crystal's job is to add specular sparkle + refract the *behind*, not to add more colors.
- Use `RoomEnvironment` (white photo-studio walls) as the env for a real-glass crystal sitting in a dark colored scene — the crystal will read as "transplanted from another product photo." See `lib-catalog.md § Three.js recipes — palette-matched env`.

**Tunable surface size at this scale:**
The focal crystal works at very small footprints (4–8% of canvas) because the spectrum fan is doing the visual heavy lifting. Reference exemplar: `demo/23_prism-refraction` with the crystal at `sizeX ≈ 0.06` (≈ 50 px on a 838px-tall canvas). Bigger crystals start to compete with the fan for attention.

---

## Stage-4 picker

When you reach stage 4 of `workflow.md`, ask:

1. **Is the topic about motion itself?** → Kinetic typography, particles, or physics. One.
2. **Is the topic about a premium / collectible artifact?** → Holographic, liquid glass, or 3D parallax. One.
3. **Is the topic editorial / informational?** → Marker highlights or subtle parallax. Almost never both.
4. **Is the topic a multi-item summary?** → Bento. With one accent cell.
5. **Is the topic about texture / mood?** → SVG filters or shader background. One.
6. **Is the topic about transformation — one input becoming many outputs?** → Prism / light dispersion. Beam → crystal → spectrum.

If you can't answer any of these clearly, the brief is under-specified — go back to stage 1.

---

## Cross-references

- **`workflow.md`** — these techniques live in stage 4 (interaction & motion) and stage 3 (surface).
- **`lib-catalog.md`** — the libraries that implement these techniques.
- **`inspiration-catalog.md`** — references for each family (poke-holo, kube.io liquid glass, atroposjs, etc).
- **`principles.md`** — the rules that govern continuous materials, DOM-anchored shaders, and the "one lever" discipline.
