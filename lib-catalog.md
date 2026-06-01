# Lib catalog — 20 curated libraries + legacy pointers

Organized by **"I want to do X, use Y"**, not by alphabetical name. Each entry has: one-line capability · when-to-pick / when-not · CDN snippet · minimal working code. Core snippets validated via Context7 against the official docs.

> **Use Context7 first.** Before writing non-trivial code with any of these libs, query Context7 with the listed `Library ID`. Your training cutoff may be older than the lib's latest API.

> **Diversity over default.** The hazard with a lib catalog is that every artifact ends up being "GSAP + OGL + Tweakpane." Browse the whole catalog before picking — Pixi for sprite-heavy moments, Paper for boolean vector work, Theatre for time-driven choreography, Atropos for a card hover, etc. The goal is rich, non-homogeneous output.

---

## 1. GSAP — the swiss-army knife of web animation

- **Library ID:** `/greensock/gsap-skills` (Anthropic skill, freshest) · `/llmstxt/gsap_llms_txt` (full docs)
- **Use for:** sequenced UI animations, scroll-driven reveals, SVG paths/morphs, character-split text. Picks up CSS, SVG, Canvas, anything numeric.
- **Skip if:** you only need one CSS transition (use CSS) or you're already inside R3F (use motion or r3f animation hooks).
- **CDN:** `<script src="https://cdn.jsdelivr.net/npm/gsap@3/dist/gsap.min.js"></script>`
- **With plugins:** `<script src="https://cdn.jsdelivr.net/npm/gsap@3/dist/ScrollTrigger.min.js"></script>` · SplitText is now free since GSAP 3.13.

```html
<script type="module">
  import gsap from 'https://cdn.skypack.dev/gsap';
  const tl = gsap.timeline({ defaults: { duration: 0.5, ease: 'power2.out' } });
  tl.from('.title',    { y: 40, autoAlpha: 0 })
    .from('.subtitle', { y: 30, autoAlpha: 0 }, '-=0.2')   // 0.2s overlap
    .from('.cta',      { scale: 0.8, autoAlpha: 0 }, '+=0.1');
</script>
```

```js
// Character flight-in (SplitText, GSAP 3.13+)
gsap.registerPlugin(SplitText);
const split = SplitText.create('.heading', { type: 'chars, words' });
gsap.from(split.chars, { y: 40, autoAlpha: 0, stagger: 0.02, ease: 'back.out(1.7)' });

// Scrub a timeline to scroll
gsap.registerPlugin(ScrollTrigger);
gsap.to('.hero', { yPercent: -30, scrollTrigger: { trigger: '.hero', scrub: 1 } });
```

---

## 2. Motion (formerly Framer Motion) — declarative React animation

- **Library ID:** `/websites/motion_dev`
- **Use for:** React components with springs, gestures (drag/hover/tap), layout animations, shared element transitions, exit animations. Best ergonomics in React.
- **Skip if:** plain HTML/vanilla JS (use GSAP) or non-React framework (motion has Vue/Svelte ports but ecosystems are thinner).
- **CDN (vanilla flavor):** `<script type="module"> import { animate } from "https://cdn.jsdelivr.net/npm/motion@latest/+esm";</script>`
- **React via esm.sh:** `import { motion, AnimatePresence } from 'https://esm.sh/motion/react';`

```jsx
// Spring on appear + exit
<AnimatePresence>
  {open && (
    <motion.div
      key="card"
      initial={{ opacity: 0, y: 8 }}
      animate={{ opacity: 1, y: 0 }}
      exit={{ opacity: 0, y: 8 }}
      transition={{ type: 'spring', damping: 22, stiffness: 220 }}
    />
  )}
</AnimatePresence>

// Shared layout (FLIP) — magic moves the underline between tabs
<motion.li layout>
  {label} {active && <motion.div layoutId="underline" />}
</motion.li>
```

> **Strict-baseline work:** prefer `transition={{ duration: 0.15, ease: 'easeOut' }}`. **Creative/off-baseline work:** spring is allowed with `damping ≥ 20`, single overshoot only. See `style-baseline.md`.

---

## 3. anime.js v4 — lightweight tween + SVG morph

- **Library ID:** `/juliangarnier/anime`
- **Use for:** small bundle, no-React JS animations, easy SVG path-draw and morph. ~14 KB.
- **Skip if:** you already pulled GSAP for this artifact — don't duplicate.
- **CDN:** `<script type="module"> import { animate, createTimeline, stagger, svg } from "https://cdn.jsdelivr.net/npm/animejs@4/+esm";</script>`

```js
import { createTimeline, stagger } from 'animejs';

createTimeline({ defaults: { duration: 600, ease: 'outExpo' } })
  .add('.tile', { scale: [0, 1], opacity: [0, 1], rotate: [-12, 0] },
       stagger(50, { grid: [4, 4], from: 'center' }));

// SVG path draw
import { svg, animate } from 'animejs';
animate(svg.createDrawable('#logo path'), { draw: ['0 0', '0 1'], duration: 1500 });
```

---

## 4. three.js — 3D / WebGL fullscreen scenes

- **Library ID:** `/mrdoob/three.js`
- **Use for:** 3D models, fullscreen shader backgrounds, particle systems, post-FX. The ecosystem standard.
- **Skip if:** you only need one shader on a quad (use OGL — 1/30 the size) or you're building UI animations (use GSAP/motion).
- **CDN (importmap):**

```html
<script type="importmap">
{ "imports": { "three": "https://cdn.jsdelivr.net/npm/three@0.160.0/build/three.module.js" } }
</script>
<script type="module">
  import * as THREE from 'three';
  const camera = new THREE.OrthographicCamera(-1, 1, 1, -1, 0, 1);
  const scene  = new THREE.Scene();
  const uniforms = { iTime: { value: 0 }, iRes: { value: new THREE.Vector2() } };
  const mat = new THREE.ShaderMaterial({
    uniforms,
    fragmentShader: `
      uniform float iTime; uniform vec2 iRes;
      void main(){
        vec2 uv = gl_FragCoord.xy / iRes;
        vec3 col = 0.5 + 0.5*cos(iTime + uv.xyx*6.28 + vec3(0,2,4));
        gl_FragColor = vec4(col, 1.0);
      }`,
  });
  scene.add(new THREE.Mesh(new THREE.PlaneGeometry(2,2), mat));
  const renderer = new THREE.WebGLRenderer({ canvas: document.querySelector('#c') });
  function tick(t){ uniforms.iTime.value = t*0.001; uniforms.iRes.value.set(innerWidth, innerHeight); renderer.setSize(innerWidth, innerHeight, false); renderer.render(scene, camera); requestAnimationFrame(tick); }
  requestAnimationFrame(tick);
</script>
```

---

## 5. React Three Fiber (R3F) — three.js as React components

- **Library ID:** `/pmndrs/react-three-fiber`
- **Use for:** React-first 3D, declarative scene graphs, integrates with motion/leva/drei.
- **Skip if:** non-React project. Also note: heavier bundle than vanilla three.

```jsx
import { Canvas, useFrame } from '@react-three/fiber';
import { OrbitControls } from '@react-three/drei';

function Cube() {
  const ref = useRef();
  useFrame((_, dt) => { ref.current.rotation.y += dt * 0.4; });
  return <mesh ref={ref}><boxGeometry /><meshStandardMaterial color="#E95151" /></mesh>;
}
<Canvas camera={{ position: [0,0,3] }}>
  <ambientLight intensity={0.6} /><directionalLight position={[2,2,2]} />
  <Cube /><OrbitControls />
</Canvas>
```

> **Drei** (`@react-three/drei`) ships hundreds of premade R3F components — Environment, OrbitControls, Text3D, MeshTransmissionMaterial — pull it in whenever you go past one mesh.

---

## 6. OGL — minimal WebGL, 1/30 the size of three

- **Library ID:** `/oframe/ogl`
- **Use for:** a single full-bleed shader background, blob/aura/gradient, lightweight hero. ~20 KB.
- **Skip if:** you need geometry loaders, lighting, gltf — use three.
- **CDN:** `import { Renderer, Program, Mesh, Triangle } from 'https://cdn.skypack.dev/ogl';`

```js
import { Renderer, Program, Mesh, Triangle } from 'https://cdn.skypack.dev/ogl';
const renderer = new Renderer({ canvas: document.querySelector('#c') });
const gl = renderer.gl; gl.clearColor(1,1,1,1);
const geometry = new Triangle(gl);  // covers the screen
const program = new Program(gl, {
  vertex:   `attribute vec2 position; void main(){ gl_Position = vec4(position, 0, 1); }`,
  fragment: `precision highp float; uniform float uT; uniform vec2 uR;
             void main(){ vec2 uv = gl_FragCoord.xy/uR;
               vec3 c = 0.5 + 0.5*cos(uT + uv.xyx*3.0 + vec3(0,2,4));
               gl_FragColor = vec4(c,1.); }`,
  uniforms: { uT: { value: 0 }, uR: { value: [innerWidth, innerHeight] } },
});
const mesh = new Mesh(gl, { geometry, program });
function tick(t){ renderer.setSize(innerWidth, innerHeight);
  program.uniforms.uT.value = t*0.001; program.uniforms.uR.value = [innerWidth, innerHeight];
  renderer.render({ scene: mesh }); requestAnimationFrame(tick); }
requestAnimationFrame(tick);
```

---

## 7. p5.js — creative coding, generative sketches

- **Library ID:** `/processing/p5.js` (latest is v2)
- **Use for:** quick generative-art sketches, particles, noise fields, education-feeling demos. Lowest friction creative coding API on the web.
- **Skip if:** you need DOM integration with complex state (p5 owns its own DOM). For production UI, use three/OGL with raw JS.
- **CDN:** `<script src="https://cdn.jsdelivr.net/npm/p5@2/lib/p5.js"></script>`

```js
let particles = [];
function setup(){ createCanvas(windowWidth, windowHeight); noStroke();
  for(let i=0;i<200;i++) particles.push({x:random(width), y:random(height), r:random(1,3)}); }
function draw(){ background(243,241,241,40);     // baseline canvas with trail
  fill(233,81,81);                               // accent red
  for(const p of particles){
    p.x += noise(p.y*0.005, frameCount*0.005)*2 - 1;
    p.y -= 0.5;
    if(p.y < 0) p.y = height;
    circle(p.x, p.y, p.r*2);
  } }
```

---

## 8. matter-js — 2D rigid-body physics

- **Library ID:** `/websites/brm_io_matter-js`
- **Use for:** "drop the cards onto the floor", "bag of letters", playful Newtonian demos. 2D only.
- **Skip if:** you want UI bounce (use motion spring) or 3D physics (use react-three-rapier).
- **CDN:** `<script src="https://cdn.jsdelivr.net/npm/matter-js@0.20/build/matter.min.js"></script>`

```js
const { Engine, Render, Runner, Bodies, Composite, Mouse, MouseConstraint } = Matter;
const engine = Engine.create();
const render = Render.create({ element: document.body, engine,
  options: { wireframes: false, background: '#F3F1F1', width: 800, height: 600 } });
const ground = Bodies.rectangle(400, 590, 800, 20, { isStatic: true, render: { fillStyle: '#E8E8E8' } });
const boxes = Array.from({ length: 8 }, (_, i) =>
  Bodies.rectangle(120 + i*60, 50, 56, 56, { chamfer: { radius: 12 }, render: { fillStyle: '#E95151' } }));
Composite.add(engine.world, [ground, ...boxes,
  MouseConstraint.create(engine, { mouse: Mouse.create(render.canvas) })]);
Render.run(render); Runner.run(Runner.create(), engine);
```

---

## 9. Lenis — smooth scroll (modern, no jank)

- **Library ID:** `/darkroomengineering/lenis`
- **Use for:** any scroll-driven artifact where native scroll feels too jumpy; pairs cleanly with GSAP ScrollTrigger.
- **Skip if:** the artifact has no scroll (a card, a banner).
- **CDN:**

```html
<link rel="stylesheet" href="https://unpkg.com/lenis@1.3/dist/lenis.css">
<script src="https://unpkg.com/lenis@1.3/dist/lenis.min.js"></script>
<script>new Lenis({ autoRaf: true, anchors: true });</script>
```

**With ScrollTrigger** — let Lenis drive RAF:

```js
const lenis = new Lenis();
lenis.on('scroll', ScrollTrigger.update);
gsap.ticker.add((t) => lenis.raf(t * 1000));
gsap.ticker.lagSmoothing(0);
```

---

## 10. Splitting.js — CSS-only text split (no JS animation engine needed)

- Repo: <https://splitting.js.org/> · ~6 KB
- **Use for:** when you want char-by-char CSS animations without bundling GSAP. Adds `--char-index`, `--word-index` CSS custom properties.
- **Skip if:** you already have GSAP — use SplitText, which is integrated with timelines.
- **CDN:**

```html
<link rel="stylesheet" href="https://unpkg.com/splitting/dist/splitting.css">
<script src="https://unpkg.com/splitting/dist/splitting.min.js"></script>
<script>Splitting();</script>
<style>
  [data-splitting] .char {
    display: inline-block;
    transform: translateY(40px); opacity: 0;
    animation: rise .5s var(--char-index, 0) calc(var(--char-index, 0) * 30ms) ease-out forwards;
  }
  @keyframes rise { to { transform: none; opacity: 1; } }
</style>
```

---

## 11. Tweakpane — user-tunable parameters (replaces dat.gui)

- **Library ID:** `/cocopon/tweakpane`
- **Use for:** ship the artifact with a small floating panel so the user can scrub colors/durations/seeds without editing code. Critical when the artifact is meant to be tuned.
- **Skip if:** the artifact is final and not meant for tweaking.
- **CDN:**

```html
<script type="module">
import { Pane } from 'https://cdn.jsdelivr.net/npm/tweakpane@4/dist/tweakpane.min.js';
const PARAMS = { speed: 1.0, hue: '#E95151', count: 200 };
const pane = new Pane({ title: 'Tune' });
pane.addBinding(PARAMS, 'speed', { min: 0, max: 3, step: 0.01 });
pane.addBinding(PARAMS, 'hue',   { view: 'color' });
pane.addBinding(PARAMS, 'count', { min: 0, max: 1000, step: 1 });
const f = pane.addFolder({ title: 'Advanced', expanded: false });
// pane.on('change', () => /* re-render */);
</script>
```

### Copy-params pattern — always include for ≥ 3 controls

When the user is tuning, they need a way to **persist** the look they land on. Without an export button, their work evaporates on page reload. Always add a Copy button at the bottom of the panel:

```html
<script type="module">
pane.addBlade({ view: 'separator' });
const copyBtn = pane.addButton({ title: 'Copy params (JSON)' });
copyBtn.on('click', async () => {
  const json = JSON.stringify(PARAMS, null, 2);
  try {
    await navigator.clipboard.writeText(json);
    copyBtn.title = 'Copied';
    setTimeout(() => { copyBtn.title = 'Copy params (JSON)'; }, 1400);
  } catch (e) {
    console.log('Copy failed:\n' + json);
  }
});
</script>
```

The user pastes the JSON back over the `PARAMS = { ... }` defaults block to lock in their tuned look as the new baseline. Canonical scaffold: `templates/single-html-tweakpane-tuner.html`.

---

## 12. Leva — controls panel for React (R3F-friendly)

- Repo: <https://github.com/pmndrs/leva>
- **Use for:** the React/R3F equivalent of Tweakpane — `useControls()` hook returns reactive values directly.
- **Skip if:** vanilla JS — use Tweakpane.

```jsx
import { useControls } from 'leva';
function Scene() {
  const { speed, color } = useControls({ speed: { value: 1, min: 0, max: 3 }, color: '#E95151' });
  // ...use speed/color in the render
}
```

---

## 13. PixiJS — 2D WebGL renderer for sprites + filters + particles

- **Library ID:** `/pixijs/pixijs`
- **Use for:** sprite-heavy scenes (many small moving images), 2D particle fields, filter chains (blur / displacement / chromatic), interactive 2D scenes that need 60fps with hundreds of objects. The right pick when "many things drifting" or "playful sticker collage" is the brief.
- **Skip if:** one fullscreen shader (use OGL) · DOM-anchored UI motion (use GSAP) · static SVG (use Paper/SVG.js).
- **CDN:** `<script src="https://cdn.jsdelivr.net/npm/pixi.js@8/dist/pixi.min.js"></script>`

```js
const app = new PIXI.Application();
await app.init({ background: '#F3F1F1', resizeTo: window, antialias: true });
document.body.appendChild(app.canvas);

// 200 drifting dots — accent red on canvas
const dots = [];
for (let i = 0; i < 200; i++) {
  const g = new PIXI.Graphics().circle(0, 0, Math.random() * 3 + 1).fill(0xE95151);
  g.x = Math.random() * app.screen.width;
  g.y = Math.random() * app.screen.height;
  g.vx = (Math.random() - 0.5) * 0.4;
  g.vy = (Math.random() - 0.5) * 0.4;
  app.stage.addChild(g);
  dots.push(g);
}
app.ticker.add(() => {
  for (const d of dots) {
    d.x = (d.x + d.vx + app.screen.width) % app.screen.width;
    d.y = (d.y + d.vy + app.screen.height) % app.screen.height;
  }
});

// Filter chain: blur + chromatic split
import { BlurFilter } from 'https://cdn.jsdelivr.net/npm/pixi.js@8/+esm';
app.stage.filters = [new BlurFilter({ strength: 1.5 })];
```

> **PixiJS v8** uses a new init API (`app.init`) and Graphics fluent chaining. Query Context7 for `pixi.js@8` filter list before pulling esoteric ones.

---

## 14. Paper.js — vector graphics + boolean operations + bezier curves

- **Library ID:** `/paperjs/paper.js`
- **Use for:** procedural vector art (logos, ribbons, smooth curves), boolean operations (unite / subtract / intersect paths), generative bezier work where you need to *operate on* shapes (not just draw them). Excellent for "abstract pattern generator," "type cut from shape," "logo reveal that morphs."
- **Skip if:** raster work (use Pixi/Canvas) · simple SVG construction (use SVG.js, lighter) · static SVG you'll author by hand.
- **CDN:** `<script src="https://cdn.jsdelivr.net/npm/paper@0.12.18/dist/paper-full.min.js"></script>`

```js
paper.setup('canvas');
const { Path, Point, view } = paper;

// Two circles, union, then animate the outline
const a = new Path.Circle({ center: [300, 300], radius: 120, fillColor: '#E95151' });
const b = new Path.Circle({ center: [420, 300], radius: 120, fillColor: '#E95151' });
const union = a.unite(b);
a.remove(); b.remove();
union.fillColor = null;
union.strokeColor = '#1A1A1A';
union.strokeWidth = 2;

view.onFrame = (e) => { union.rotate(0.4, [360, 300]); };
```

---

## 15. Two.js — minimal 2D drawing (SVG / Canvas / WebGL backends)

- **Library ID:** `/jonobr1/two.js`
- **Use for:** tiny code footprint when you just need to draw shapes, lines, groups — no boolean ops, no physics, just "render this primitive geometry." Renders to SVG (default), Canvas, or WebGL with a one-line switch.
- **Skip if:** you need path booleans (use Paper.js) · sprite-heavy scenes (use Pixi).
- **CDN:** `<script src="https://cdn.jsdelivr.net/npm/two.js@latest/build/two.min.js"></script>`

```js
const two = new Two({ fullscreen: true, autostart: true, type: Two.Types.svg }).appendTo(document.body);

const circle = two.makeCircle(two.width / 2, two.height / 2, 80);
circle.fill = '#E95151';
circle.noStroke();

two.bind('update', (frame) => {
  circle.scale = 1 + 0.08 * Math.sin(frame / 30);
});
```

---

## 16. SVG.js — programmatic SVG construction (modern Raphael successor)

- **Library ID:** `/svgdotjs/svg.js`
- **Use for:** SVG-first artifacts (sketchy diagrams, ribbon overlays, hand-drawable shapes), declarative chaining, native SVG output (no canvas tax), built-in animation timeline. Replaces Raphaël for any new work.
- **Skip if:** you need Canvas/WebGL rendering or boolean path math (use Paper).
- **CDN:** `<script src="https://cdn.jsdelivr.net/npm/@svgdotjs/svg.js@3/dist/svg.min.js"></script>`

```js
const draw = SVG().addTo('body').size(800, 400);

const r = draw.rect(120, 60).attr({ fill: '#E95151', rx: 12 }).move(40, 40);
const t = draw.text('Anystyle').font({ family: 'Inter', size: 24, weight: 500 }).move(180, 56);

r.animate(1200).move(640, 40).loop(true, true);   // ping-pong tween
```

> **Raphaël** (https://github.com/DmitryBaranovskiy/raphael) is the historical ancestor — battle-tested SVG, but maintenance has paused and it predates VML removal. Use **SVG.js** for new work, keep Raphaël on the bench only for legacy compatibility audits.

---

## 17. Theatre.js — keyframe-style animation editor with a visual sequencer

- **Library ID:** `/theatre-js/theatre`
- **Use for:** the moment when Tweakpane is not enough — you want to **scrub** through a timeline, set keyframes by eye, and export a JSON state. Great for choreographed multi-element entrances, story scenes, music-video-style beats. Pairs with vanilla JS, three.js, R3F.
- **Skip if:** the artifact has zero motion or one tween (use GSAP directly).
- **CDN (ESM):**

```html
<script type="module">
  import { getProject, types } from 'https://esm.sh/@theatre/core';
  import studio from 'https://esm.sh/@theatre/studio';
  studio.initialize();   // <-- developer overlay; remove or guard for production

  const project = getProject('Hero');
  const sheet   = project.sheet('Hero');
  const obj     = sheet.object('headline', {
    y:       types.number(0, { range: [-200, 200] }),
    opacity: types.number(0, { range: [0, 1] }),
  });
  obj.onValuesChange(({ y, opacity }) => {
    const h = document.querySelector('.headline');
    h.style.transform = `translateY(${y}px)`;
    h.style.opacity   = opacity;
  });
  // Now drag the playhead in the Studio panel and set keyframes by eye.
</script>
```

> **Workflow:** keyframe in Theatre Studio → save state JSON → ship JSON + headless `@theatre/core` for production playback (no studio bundle).

---

## 18. Atropos — 3D parallax card hover (touch & cursor reactive)

- Repo: <https://github.com/nolimits4web/atropos> · Demo: <https://atroposjs.com/>
- **Use for:** "premium card hover" where layered children (image, headline, badge) parallax in 3D on cursor / device tilt. Drop-in, no shader work. Excellent for product / artwork cards.
- **Skip if:** the whole canvas should rotate (use CSS `transform-style: preserve-3d` + matrices yourself) · you need 6-DOF camera motion (use three).
- **CDN:**

```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/atropos@2/atropos.min.css">
<script src="https://cdn.jsdelivr.net/npm/atropos@2/atropos.min.js"></script>

<div class="atropos">
  <div class="atropos-scale"><div class="atropos-rotate"><div class="atropos-inner">
    <img data-atropos-offset="-5" src="bg.jpg">
    <h1 data-atropos-offset="3">Anystyle</h1>
    <span data-atropos-offset="6" class="badge">New</span>
  </div></div></div>
</div>

<script>
  Atropos({ el: '.atropos', activeOffset: 40, shadow: false, highlight: false });
</script>
```

> Disable `shadow` and `highlight` for the Anystyle baseline — both add a "designed for showcase" gloss that fights the baseline's calm.

---

## 19. html-in-canvas — render live DOM into a Canvas/WebGL texture

- Site: <https://html-in-canvas.dev/>
- **Use for:** one hero beat where a real HTML element (a card, an iPhone mockup, a code block) needs to behave like a textured surface — shatter, melt, glassify, refract. The DOM stays live (text selectable, ARIA intact) while a GPU pass treats it as pixels.
- **Skip if:** the whole composition needs the effect (just author it in WebGL) · the element is purely decorative (just use an `<img>` of it).
- **Pattern:** mount a Canvas overlay → on every frame, `drawElementImage(domNode)` into a texture → bind into a shader uniform → composite. The lib hides the dance.
- **HyperFrames users:** the `html-in-canvas-patterns.md` reference in the hyperframes skill has 6 effect recipes (iPhone mockup, liquid glass, magnetic, portal, shatter, text cursor) — use those as templates.
- **Status:** specialized — use for one hero moment per artifact, not as a default. Provide a static fallback for `prefers-reduced-motion`.

---

## 20. simpleParallax.js — declarative scroll parallax on images

- Repo: <https://github.com/geosigno/simpleParallax.js> · Site: <https://simpleparallax.com/>
- **Use for:** a single image or two that drift on scroll in a lookbook / scroll-reveal artifact. Drop-in, no GSAP overhead.
- **Skip if:** you already pulled GSAP ScrollTrigger (do it natively there) · the parallax is layered with text reveals (use ScrollTrigger for the whole choreography).
- **CDN:**

```html
<script src="https://cdn.jsdelivr.net/npm/simple-parallax-js@6/dist/simpleParallax.min.js"></script>
<img src="hero.jpg" class="hero">
<script>new simpleParallax(document.querySelector('.hero'), { scale: 1.4, delay: 0.4 });</script>
```

---

## Legacy & adjacent pointers (don't pick first, but know they exist)

These appear in older codebases or other skill territories. Use the canonical replacement listed unless you're doing a port / audit.

| Library | Status | Use canonical replacement |
|---|---|---|
| **ScrollMagic** (`janpaepke/ScrollMagic`) | Maintenance-only since 2017 | **GSAP ScrollTrigger** (entry #1) |
| **Raphaël** (`DmitryBaranovskiy/raphael`) | Frozen, predates VML removal | **SVG.js** (entry #16) |
| **Barba.js** (`barba.js.org`) | Useful, but for multi-page transitions, not our small-surface artifacts | If you genuinely need page transitions, fine; otherwise out of scope. |
| **Motion Canvas** (`motion-canvas/motion-canvas`) | Desktop video-tool, not browser-runtime | This is a **video authoring tool**, not an HTML artifact lib. For animated HTML use GSAP/Motion; for actual video use the `hyperframes` skill. |
| **Pretext** (`chenglou/pretext`) | Tiny exploratory text experiment | Niche; mention only if the brief explicitly calls for its specific behavior. |
| **Remotion** (`remotion-dev/remotion`) | React video-rendering framework | Off-skill — use the `remotion-to-hyperframes` skill if porting, or the `hyperframes` skill for new video work. |

---

## Quick "I want to do X" lookup

| Goal | Pick |
|---|---|
| UI fade / slide / sequence in a card | **GSAP timeline** (vanilla) or **Motion** (React) |
| Character flight-in headline | **GSAP SplitText** if GSAP in scope, else **Splitting.js** |
| Scroll-driven section reveal | **GSAP ScrollTrigger** + **Lenis** for smooth |
| Single image scroll-parallax | **simpleParallax.js** |
| Fullscreen shader background (single quad) | **OGL** |
| Full 3D scene / glTF / lighting | **three.js** (vanilla) or **R3F** (React) |
| Sprite-heavy 2D scene (hundreds of moving things) | **PixiJS** |
| Procedural vector art + boolean ops | **Paper.js** |
| Tiny declarative shape drawing | **Two.js** |
| Programmatic SVG construction (modern) | **SVG.js** |
| Particles, generative pattern | **p5.js** · **PixiJS** for sprite particles · custom **OGL** instanced quads |
| "Stuff falls and bounces" 2D | **matter-js** |
| Springs / drag / shared layout in React | **Motion** |
| SVG path draw / morph | **anime.js** (small) or **GSAP DrawSVG / MorphSVG** |
| 3D parallax card hover | **Atropos** |
| Live DOM as GPU texture (shatter / liquid / refract) | **html-in-canvas** |
| User parameter panel (real-time scrub) | **Tweakpane** (JS) / **Leva** (React) |
| Keyframe timeline editor (visual) | **Theatre.js** |

> **Don't stack engines.** One animation engine per artifact unless absolutely needed. GSAP + Motion in the same file is a smell; pick the one whose ergonomics fit better.

> **Pick from the back of the catalog sometimes.** If every artifact you make leans on GSAP+OGL, the output starts to feel same-y. Try Pixi for one piece, Paper for another, SVG.js for an editorial card — variety is a feature.

---

## Shader recipes

GLSL snippets that solve recurring problems in this skill's artifact space. Drop into an OGL / three / raw-WebGL fragment shader. **All snippets are ASCII-only** — keep them that way when you paste, see `checklists/before-ship.md` for why.

### Continuous-material blend (chrome / glass / liquid metal)

When you need multiple shape sources to read as **one continuous body** (not "balls merging"), use signed-distance fields and exponential smooth-min, not `1/r²` metaball summation.

```glsl
// Exponential smooth-min — Inigo Quilez. k controls softness (24-32 is sweet spot).
float smin(float a, float b, float k) {
  float h = exp2(-k * a) + exp2(-k * b);
  return -log2(h) / k;
}

// Each blob is a signed distance to a circle of radius r centered at c.
float blob(vec2 p, vec2 c, float r) { return length(p - c) - r; }

// Compose: the entire surface is one continuous SDF.
float shape(vec2 p, float t) {
  float d = blob(p, vec2(0.30, 0.40), 0.18);
  d = smin(d, blob(p, vec2(0.62, 0.55), 0.16), 28.0);
  d = smin(d, blob(p, vec2(0.48, 0.78), 0.15), 28.0);
  return d;
}

// Surface normal from the gradient of d (used for shading).
vec3 surfaceNormal(vec2 p, float t) {
  float eps = 0.006;
  float dx = shape(p + vec2(eps, 0.0), t) - shape(p - vec2(eps, 0.0), t);
  float dy = shape(p + vec2(0.0, eps), t) - shape(p - vec2(0.0, eps), t);
  return normalize(vec3(dx * 18.0, dy * 18.0, 0.20));
}
```

> **Drive color by lighting and/or position — NEVER by `atan(n.y, n.x)`.** Angular palette rotation has tangential discontinuities that read as "lumps churning." Use a smooth scalar (`dot(n, L)` or `uv` gradient) into a 2–3 stop palette. See `principles.md` § Continuous materials.

### Emissive spotlight — source-to-far-field gradient

For lights / beams / plumes emerging from a point. Two independent axes: cone geometry, and edge sharpness that interpolates from "sharp at source" to "diffuse at far".

```glsl
// Source-to-point delta along beam axis (assumed +x; rotate uv first for other dirs).
uniform vec2  uSrc;        // source position in [0,1]² (read from DOM if anchored)
uniform float uConeStart;  // cone width at source        (0.02 - 0.10)
uniform float uConeGrow;   // how fast cone widens        (0.3 - 0.8)
uniform float uSharpNear;  // gaussian exponent at source (3.0 - 6.0, narrow + sharp)
uniform float uSharpFar;   // gaussian exponent far away  (0.5 - 1.5, wide + diffuse)
uniform float uDecay;      // along-beam intensity falloff (0.5 - 2.0)
uniform float uReach;      // start of far-edge truncation (0.6 - 1.0)

float spotlight(vec2 p, vec2 src) {
  vec2 toP = p - src;
  if (toP.x <= 0.0) return 0.0;     // only emit in +x direction

  float dx = toP.x;
  float dy = toP.y;

  // Geometry: cone widens as it travels
  float coneW = uConeStart + dx * uConeGrow;

  // Sharpness: interpolate from sharp-at-source to diffuse-at-far
  float sharpness = mix(uSharpNear, uSharpFar, smoothstep(0.0, 0.5, dx));
  float perp = exp(-pow(dy / coneW, 2.0) * sharpness);

  // Intensity: exponential decay along the beam + clean far-edge truncation
  float along = exp(-dx * uDecay)
              * (1.0 - smoothstep(uReach, uReach + 0.20, dx));

  return perp * along;
}
```

To anchor the source to a DOM element (cursor, icon, focus ring), read its center with `getBoundingClientRect()`, normalize to `[0, 1]` of the stage rect, pass in as `uSrc`. Recompute on `resize` and after `document.fonts.ready`.

### Hash + value noise (anti-banding, dust particles)

```glsl
float hash21(vec2 p) {
  vec3 p3 = fract(vec3(p.xyx) * 0.1031);
  p3 += dot(p3, p3.yzx + 33.33);
  return fract((p3.x + p3.y) * p3.z);
}

float noise2(vec2 p) {
  vec2 i = floor(p), f = fract(p);
  f = f * f * (3.0 - 2.0 * f);
  float a = hash21(i);
  float b = hash21(i + vec2(1.0, 0.0));
  float c = hash21(i + vec2(0.0, 1.0));
  float d = hash21(i + vec2(1.0, 1.0));
  return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

float fbm(vec2 p) {
  float v = 0.0, a = 0.5;
  for (int i = 0; i < 4; i++) { v += a * noise2(p); p *= 2.0; a *= 0.5; }
  return v;
}
```

Use FBM as a **modulation** (e.g. `core *= 0.78 + 0.30 * fbm(...)`) not as a primary signal — high-frequency noise read as primary will create the "stripes" / "churning" artifact users react badly to.

---

## Three.js recipes

When a fragment-shader effect needs to become a real 3D scene — refraction, lighting on geometry, extrusion from a brand mark, env-mapped reflections. These are Three.js-specific patterns that appeared more than once and are worth lifting out.

### 2D shader → Three.js — coord-space conversion

When you've prototyped an effect in a fragment shader using normalized `vec2 uv` in `[0,1]²` and want to upgrade specific elements to real 3D (a refractive crystal, a 3D-extruded logo, a particle system that needs depth), drop the shader onto a fullscreen plane in a Three.js `OrthographicCamera` scene and map the normalized coords this way:

```js
// Ortho camera that spans the canvas, aspect-correct on X
const camera = new THREE.OrthographicCamera(-aspect, aspect, 1, -1, 0.1, 50);
// Background plane carries the existing fragment shader, sized to fill camera frustum
const bgPlane = new THREE.Mesh(
  new THREE.PlaneGeometry(1, 1),
  new THREE.ShaderMaterial({ uniforms, vertexShader, fragmentShader }),
);
bgPlane.scale.set(aspect * 2, 2, 1);
bgPlane.position.z = -8;     // behind everything else in the scene
```

**The conversion rule:** the bg plane spans `[-1, 1]` in world Y, which represents the canvas's `[0, 1]` Y range. So **1 canvas-y unit = 2 world-y units**.

```js
// param in [0,1] canvas-y → world position
worldX = (paramX * 2 - 1) * aspect;
worldY = (paramY * 2 - 1);

// "size" expressed in canvas-y units (e.g. sizeX=0.06 = 6% of canvas height) → mesh scale
// (assuming the geometry is normalized so its max half-extent = 1.0)
meshScale = sizeX * 2;
```

In the fragment shader, reference `varying vec2 vUv` (from `PlaneGeometry`) instead of `gl_FragCoord.xy / iResolution` — that preserves the `[0,1]²` coordinate convention without any DPR / viewport math.

> Three.js's `MeshPhysicalMaterial.transmission` samples the rendered backbuffer for refraction. This means the bg plane **must live in the same scene** as the transmissive mesh — putting it on a separate canvas underneath won't refract.

### SVG path → 3D extruded logo crystal

Use case: turn a brand SVG mark into a beveled 3D solid you can apply `MeshPhysicalMaterial` to (with `transmission` + `dispersion`). Requires the `SVGLoader` + `mergeGeometries` addons.

```js
import { SVGLoader } from 'three/addons/loaders/SVGLoader.js';
import { mergeGeometries } from 'three/addons/utils/BufferGeometryUtils.js';

function makeLogoCrystalGeometry(svgString, { depth = 32, bevel = 5 } = {}) {
  const paths = new SVGLoader().parse(svgString).paths;
  const geos = [];
  for (const path of paths) {
    for (const shape of SVGLoader.createShapes(path)) {
      geos.push(new THREE.ExtrudeGeometry(shape, {
        depth,
        bevelEnabled: true,
        bevelThickness: bevel,
        bevelSize: bevel * 0.6,
        bevelSegments: 1,    // sharp chamfer — crystalline. Bump to 4-8 for polished gem.
        steps: 1,
        curveSegments: 4,
      }));
    }
  }
  let merged = mergeGeometries(geos, false);
  geos.forEach(g => g.dispose());

  // Center on origin
  merged.computeBoundingBox();
  const c = new THREE.Vector3();
  merged.boundingBox.getCenter(c);
  merged.translate(-c.x, -c.y, -c.z);

  // Normalize so max XY half-extent = 1.0, flip SVG Y-down -> world Y-up
  merged.computeBoundingBox();
  const sz = new THREE.Vector3();
  merged.boundingBox.getSize(sz);
  const s = 2.0 / Math.max(sz.x, sz.y);
  merged.applyMatrix4(new THREE.Matrix4().makeScale(s, -s, s));

  merged.computeVertexNormals();
  return merged;
}
```

**Notes that bit in practice:**
- `flatShading: true` on the material is what makes the bevel + extrusion faces read as discrete crystalline planes. Smooth shading turns them into "lacquered plastic."
- Apply a small **base resting tilt** (`mesh.rotation.x ≈ 0.18; rotation.y ≈ 0.32`) before adding spin/tumble. Without it, the silhouette flattens to a thin vertical line every half-rotation under an orthographic camera, and the depth reveal is lost.
- Overlapping sub-paths in the source SVG produce internal triangles in the merged geometry. For perfect refraction you'd `three-bvh-csg`-union them; in practice the merged result reads fine for stylized crystals.
- The normalize-to-half-extent-1.0 convention pairs with the meshScale formula above: `mesh.scale.set(sizeX * 2, sizeY * 2, sizeX * 2)`.

### Palette-matched env map

`MeshPhysicalMaterial` samples its reflections from `scene.environment`. Using Three's built-in `RoomEnvironment` (white photo-studio walls + colored bounce) on a dark-colored / cosmic / branded scene makes the gem reflect *photo-studio* colors and read as "transplanted." Build a custom env scene matching the artifact's palette and bake it once via `PMREMGenerator.fromScene`.

```js
function buildPaletteEnv({ domeTop, domeMid, domeBottom, emitters }) {
  const envScene = new THREE.Scene();

  // back-side sphere with vertical gradient matching the scene's bg
  const dome = new THREE.Mesh(
    new THREE.SphereGeometry(20, 32, 16),
    new THREE.ShaderMaterial({
      side: THREE.BackSide,
      uniforms: {
        uTop:    { value: new THREE.Color(...domeTop) },
        uMid:    { value: new THREE.Color(...domeMid) },
        uBottom: { value: new THREE.Color(...domeBottom) },
      },
      vertexShader: `varying vec3 vN; void main(){ vN=normalize(position); gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.); }`,
      fragmentShader: `
        varying vec3 vN; uniform vec3 uTop, uMid, uBottom;
        void main() {
          float h = vN.y * 0.5 + 0.5;
          vec3 c = mix(uBottom, mix(uMid, uTop, h), smoothstep(0.0, 1.0, h));
          gl_FragColor = vec4(c, 1.0);
        }`,
    }),
  );
  envScene.add(dome);

  // Bright emitter spheres placed where the scene's actual light sources sit.
  // (e.g. one bright blue on -X echoing an incoming beam,
  //  a fan of warm-to-cool emitters on +X echoing a spectrum fan)
  for (const { pos, color, r } of emitters) {
    envScene.add(new THREE.Mesh(
      new THREE.SphereGeometry(r, 12, 8),
      new THREE.MeshBasicMaterial({ color: new THREE.Color(...color) }),
    ));
  }
  return envScene;
}

const pmrem = new THREE.PMREMGenerator(renderer);
pmrem.compileEquirectangularShader();
scene.environment = pmrem.fromScene(buildPaletteEnv({ /* palette */ }), 0.04).texture;
```

**The rule:** the env's brightest patches should sit where the scene's actual bright sources are (so reflections "track" the lighting the viewer sees), and the env's dome should match the scene's bg palette (so unlit faces blend into the background). Color values can be > 1.0 for HDR-style emitters — `MeshBasicMaterial` accepts them and PMREM passes them through.

> When `scene.environment` doesn't match the scene's palette, glass reads as "this gem was photographed in a studio and pasted into this artwork." This is the single biggest reason 3D glass on dark colored canvases looks "white" or "wrong."
