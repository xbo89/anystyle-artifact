# Inspiration catalog — visual references, shader collections, MCPs

A curated index of **external sources of taste**, organized by what they're good for. Most lib catalogs ship code; this one ships *eyes*. Browse here at stage 1 (composition) and stage 3 (color / surface) of the workflow to break out of same-y output.

> **The baseline outranks these.** The Anystyle baseline always wins on conflict. These sites are for *style cues* — composition, type, gradient, surface, motion vocabulary — never for whole-piece copying. See `checklists/reference-image.md`.

> **The hazard.** Pulling from one source repeatedly makes every artifact look like that source. Rotate. If the last three pieces all leaned on Codrops, pull from doodles / Shadertoy / curations.supply next.

---

## How to use this file

1. After stage 1 of `workflow.md` you have a **canvas + topic + mood**.
2. Pick **one or two** sources from below that fit the mood.
3. Open them, screenshot one or two frames, paste into context (not output).
4. Identify the **one transferable lever** (a specific gradient pattern, a type pairing, a layout idea, a motion gesture).
5. Walk into stage 2-4 with that one lever as the creative move; everything else stays Anystyle baseline.

---

## 1 · Curation & moodboard sites

The "have I seen everything good lately" feeds. Use to calibrate taste before a piece, not to copy.

| Source | URL | What it's good for |
|---|---|---|
| **Codrops — All Posts** | <https://tympanus.net/codrops/all-posts/> | Web-craft experiments, scroll-driven scenes, micro-interactions, shader case studies. The deepest archive of "how did they do that on the web." |
| **Curations.supply** | <https://curations.supply/> | Designer-curated visual links — typography, posters, identity, motion. Read it weekly. |
| **styles.refero.design** | <https://styles.refero.design/> | Pattern reference grouped by visual style ("editorial," "y2k," "swiss"). Use to **name** a style so you can communicate it back to the user. |
| **Mobbin** | <https://mobbin.com/> · MCP: <https://github.com/pdcolandrea/mobbin-mcp> | Real shipping product UI screens. Use when the brief is "what does X feature look like in modern AI apps?" The MCP lets you query screens by app / flow. |
| **CodePen** | <https://codepen.io/> · MCP: search by community | Single-file demos for any technique. When you see one you like, **read the pattern, don't copy the markup** — usually written ad-hoc with quirks. |
| **Google Doodles** | <https://doodles.google/search/> | The gold standard for "playful, technically clever, simple visual." When the brief is "make it delightful," browse 5-10 doodles first. |

---

## 2 · Shader & GPU galleries

When the lever is "fullscreen iridescence, plasma, glass, beam, fluid, fractal." Read code, port the *idea* (palette, motion, blend) to your OGL / three / raw WebGL implementation.

| Source | URL | Notes |
|---|---|---|
| **Shadertoy** | <https://www.shadertoy.com/> · MCP: <https://github.com/wilsonchenghy/ShaderToy-MCP> | The largest GLSL shader gallery on the web. Use the MCP to query by keyword ("iridescence," "noise," "raymarching"). **Always translate** — Shadertoy uses `iTime` / `iResolution` / `iMouse` — adapt to your uniforms. |
| **Framer Shaders** | <https://framershaders.framer.ai/> | Curated, browser-runnable shader set with the GLSL exposed. Easier mental load than Shadertoy. |
| **shadcn shaders** | <https://www.shadcn.io/shaders#categories> | Drop-in React shader components — clean palette presets that fit a calm AI-product aesthetic. |
| **CineShader** | <https://cineshader.com/gallery> | Cinematic / depth-of-field-friendly shader gallery. Use for hero backgrounds with mood. |
| **Ghostty Shaders** | <https://github.com/0xhckr/ghostty-shaders> | Terminal-shader effects (scanlines, CRT, glitch, retro). Pull these when the topic is "developer tooling" or "retro-tech." |

> **Buttery rules apply** — when porting any shader, re-read `principles.md` § Continuous materials. Many gallery shaders use angular palette rotation that reads as "lumpy churning" — adapt the color path before shipping.

---

## 3 · Gradient & color treatments

| Source | URL | Why |
|---|---|---|
| **Methods for random gradients — Justin Jay Wang** | <https://justinjay.wang/methods-for-random-gradients/#heightmap> | The reference document for our gradient philosophy (cited in `workflow.md` stage 3 and the user's design principles). The **heightmap method** is the default starting point for any non-trivial gradient. |
| **CSS Gradient pattern explorations on Codrops** | <https://tympanus.net/codrops/?s=gradient> | Search results — many are too "designed," but useful for seeing variation. |

**Rules** (lifted from the methodology doc):

- One gradient instance per piece — backdrop *or* surface *or* type. Not all three.
- Heightmap > linear > radial for non-trivial work. Linear is the lazy default.
- When the gradient *is* the artifact (e.g., an OG card hero), spend extra cycles on it. When it's a backdrop, restraint wins.

---

## 4 · Surface treatments — glass, holographic, liquid, atmospheric

These are *named effects* with reference implementations. When the brief is "make the card feel premium," pick one and execute it well.

| Treatment | Reference | Notes |
|---|---|---|
| **Holographic card** | <https://poke-holo.simey.me/> (Pokémon TCG holo recreation) | Conic-gradient + `mix-blend-mode: color-dodge` + cursor-tracked angle. Excellent for "trading-card" or "premium artifact" surfaces. The full pattern is captured in `effect-techniques.md` § Holographic. |
| **Liquid glass (CSS+SVG)** | <https://kube.io/blog/liquid-glass-css-svg/> | Apple-style refractive glass surface using SVG `feTurbulence` + `feDisplacementMap` over a backdrop-filter blur. Heavy on Safari, fine on Chrome. Recipe in `effect-techniques.md` § Liquid glass. |
| **Atropos 3D parallax cards** | <https://atroposjs.com/> | The drop-in card hover effect. See `lib-catalog.md` § 18. |
| **Anystyle glassy panels** | `design-systems/anystyle/colors_and_type.css` | The baseline: `rgba(255,255,255,.85)` + `backdrop-filter: blur(24px)` + 1px hairline. Always the safe default for on-baseline work. |

---

## 5 · Typography sources

| Source | URL | Use for |
|---|---|---|
| **Google Fonts** | <https://fonts.google.com/> | The default lookup for "one expressive cut." Filter by category, then preview at the target size. **Pair with Inter**; never two expressive cuts together. |
| **Google Fonts Knowledge** | <https://fonts.google.com/knowledge> | Articles on type pairing, classification, OpenType features. Read once; refer back when justifying a font pick. |
| **Google Fonts skill** | <https://github.com/sliday/google-fonts-skill> | Anthropic skill for browsing / installing Google Fonts in this workflow. Install via the project's install-mcps script if you want it always available. |

**Stage 2 typography defaults** (from `workflow.md`):

- Default: **Inter** (the baseline default).
- Editorial mood → pair Inter body with a **serif display** (e.g., Fraunces, Source Serif 4, Newsreader).
- Retro / dev mood → pair with a **mono** (e.g., JetBrains Mono, Geist Mono, IBM Plex Mono).
- Statement / poster → a **display weight** (e.g., Inter 100/900 stretch, Migra, Bricolage Grotesque).
- Chinese → fall back to **PingFang SC** or **Noto Sans SC**.

> **Never two display families.** Inter + one cut, max.

---

## 6 · MCP servers worth installing

These are opt-in. `scripts/install-mcps.sh` lists the install commands for a human to run (the agent should not execute it). Don't enable all of them — pick the two or three that match your typical workload.

| MCP | Purpose | URL |
|---|---|---|
| **context7** | Library docs lookup — **already integrated, use first for any lib** | (built-in) |
| **Shadertoy MCP** | Query shader gallery by keyword, fetch GLSL | <https://github.com/wilsonchenghy/ShaderToy-MCP> |
| **Mobbin MCP** | Query real shipping product UI screens | <https://github.com/pdcolandrea/mobbin-mcp> |
| **Unsplash MCP** | Pull real photos — product, lifestyle, ambient backgrounds. Free + attribution. **Demo / concept only**; client-facing campaigns must use the customer's real product photo. See `workflow.md` stage 3 § "Real imagery". | <https://github.com/hellokaton/unsplash-mcp-server> |
| **Pexels MCP** | Free stock photography, CC0 (no attribution). Smaller catalog, cleanest license. | <https://www.pexels.com/api/> |
| **CodePen MCP** | Browse the community / search by keyword | (community-built — search the MCP registry) |
| **chrome-devtools-mcp** | Run a real Chrome to take screenshots, run Lighthouse, debug performance | (Anthropic skill — already in your skill index) |
| **Google Fonts skill** | Browse + install Google Fonts on the fly | <https://github.com/sliday/google-fonts-skill> |
| **supabase / cloudflare / etc.** | Not relevant to artifacts — skip for this skill | — |

**Pinterest is intentionally not on this list.** Pinterest deprecated its public content API for most use cases; community "Pinterest MCPs" rely on scraping (brittle) and the pinned content's licensing inherits from the source site — too risky for any artifact the user might publish. For "moodboard" inspiration use **curations.supply** + **styles.refero** + **Are.na** instead (§ 1, § 7); for actual usable photos use **Unsplash** or **Pexels**.

---

## 7 · Type / motion / pattern explorations (more niche)

For when a brief really wants to push the visual:

| Source | Use for |
|---|---|
| **Midjourney ASCII art** (<https://github.com/jerikchan/ascii-art-midjourney>) | Type-as-image — when the brief is "make the text feel like it's made of dots / blocks / characters." Translate the technique to canvas / SVG, not literal MJ output. |
| **Awwwards** (<https://www.awwwards.com/>) | Annual showcase of "designed" sites — useful for benchmarking against full landing pages, but **be careful**: many awwwards sites violate every principle in this skill. Pull *one moment* of craft, never a layout. |
| **Are.na** (<https://are.na/>) | Community-curated visual research. Slower to browse, higher-signal references. |
| **Dribbble shots** (<https://dribbble.com/>) | High noise floor; useful only when the brief is "look like this *specific* thing." Avoid "trends" sections — they're hostile to calm work. |

---

## 8 · The anti-pattern shelf

Sources to **avoid** when building artifacts in this skill:

- **Most "AI marketing landing page" galleries** — they teach you to stack effects, glowy CTAs, "shimmer-on-hover-everything." Out of scope.
- **PPT / slide template sites** — wrong primitive, wrong rules.
- **Generative-art Instagram feeds without context** — beautiful, but most of it doesn't transfer to a calm AI-product surface.
- **Anything tagged "premium," "cyber," "glass-morphism overload"** — these are the antithesis of "calm × one moment of craft."

---

## Cross-references

- **`workflow.md`** — when to consult this catalog (stage 1, 3, 4).
- **`reference-images/_index.md`** — 32 curated frames already stored locally for instant browse.
- **`effect-techniques.md`** — recipes that build on the surface treatments above.
- **`lib-catalog.md`** — the implementation tools that turn inspiration into output.
- **`design-systems/anystyle/`** — the house baseline; always outranks any source on this page.
