# Anystyle Artifact

> Small, calm, expressive HTML artifacts — cards, banners, hero frames, lookbook tiles, micro-interaction demos. Built on a restrained, calm design baseline with one well-chosen creative lever.

## Install

`anystyle-artifact` is a portable [Agent Skill](https://agentskills.io) — one folder with a `SKILL.md`. It works in **Claude Code, OpenAI Codex, OpenClaw, Cursor, Gemini CLI**, and any other agent that reads the Agent Skills format.

### Easiest — just ask your agent (recommended)

If you use a desktop/CLI agent (the Codex app, Claude Code, …), the most natural way is to **tell it to install the skill.** Just say:

> Install the anystyle-artifact Agent Skill from https://github.com/xbo89/anystyle-artifact

Codex and Claude Code know where Agent Skills live and will clone it into the right place (Codex uses its `$skill-installer`; Claude Code uses `~/.claude/skills`). Approve the one-time clone, then restart the agent so it loads.

If the agent installs it somewhere odd, or asks where to put it, tell it: the folder just needs to sit at **`~/.agents/skills/anystyle-artifact`** (Codex / OpenClaw / Cursor / Gemini) or **`~/.claude/skills/anystyle-artifact`** (Claude Code).

### Or — one terminal command

```bash
curl -fsSL https://raw.githubusercontent.com/xbo89/anystyle-artifact/main/install.sh | bash
```

Installs into every supported agent's skills directory at once. Prefer plain `git`?

```bash
# Codex / OpenClaw / Cursor / Gemini CLI read ~/.agents/skills
git clone https://github.com/xbo89/anystyle-artifact ~/.agents/skills/anystyle-artifact
# Claude Code reads ~/.claude/skills
git clone https://github.com/xbo89/anystyle-artifact ~/.claude/skills/anystyle-artifact
```

### Native per-agent installers (optional)

| Agent | Command (run inside the agent) |
|---|---|
| Codex | `$skill-installer install https://github.com/xbo89/anystyle-artifact` |
| OpenClaw | `openclaw skills install git:xbo89/anystyle-artifact@main` |

### After installing

Restart the agent, then invoke it: in Claude Code type `/anystyle-artifact`; in Codex `$anystyle-artifact`; or just describe what you want — "make a calm OG card for our launch" — and most agents auto-select it from the description.

> **Note on precedence (Codex/OpenClaw):** a project-level `.agents/skills/anystyle-artifact` (inside your working repo) overrides the global `~/.agents/skills` copy. If you installed into a project once, update or delete that copy to pick up a new version.

## What this skill is for

A user gives a topic and an intent, you produce a single-file HTML artifact that delivers the idea with clarity and a single moment of craft. The product surface is small (a card, a poster, a banner, a widget — not a website). Output is web-native: HTML + CSS + JS (+ optional WebGL / SVG / Canvas). Default packaging is one HTML file that runs in any modern browser.

The work draws from four sources in this priority order:

1. **The Anystyle baseline** (`design-systems/anystyle/`) — the house design language. Restrained warm-neutral palette, a single accent, Inter, 1px borders, whisper shadows. Highest trust; everything else bends to it.
2. **The style-inspiration image set** (`reference-images/`) — for style cues only (composition, type, gradient, surface). Never copied whole.
3. **The lib catalog** (`lib-catalog.md`) — 20 curated JS libraries, each looked-up via Context7 before non-trivial use.
4. **The inspiration + effect-techniques catalogs** (`inspiration-catalog.md`, `effect-techniques.md`) — external visual sources (shader galleries, codrops, doodles, MCPs) and named effect recipes (holographic, liquid glass, bento, particles, SVG filters, etc). Use these to break out of same-y output.

## Index

```
SKILL.md                       Entry manifest — read first
README.md                      This file
operations-mode.md             How to operate when the user is marketing/ops (no design/dev skill)
intake.md                      30-second guided pick-list for thin briefs (size / goal / lever)
workflow.md                    Six-stage production workflow (builder mode)
principles.md                  What this skill is and isn't (+ continuous / emissive material rules)
style-baseline.md              Anystyle baseline + deviation rules
canvas-presets.md              Canvas sizes (generic + operations / marketing sizes)
lib-catalog.md                 20 curated libs + shader recipes (smin blend, spotlight cone, fbm noise)
effect-techniques.md           10 named effect families (parallax / holographic / liquid glass / bento / etc)
inspiration-catalog.md         Visual references, shader galleries, MCPs, Google Fonts
tweakpane-css-tuning.md        CSS-vars-driven Tweakpane pattern (for HTML/CSS artifacts, not shaders)
working-with-feedback.md       Triangulating user feedback in iteration loops

checklists/
  before-build.md         Run before generating
  before-ship.md          Run before declaring done
  reference-image.md      How to use reference images (never copy whole)

reference-images/         32 style-inspiration references, sorted by visual lever
  _index.md               Per-image one-line use note
  01-composition/         Layout, white space, hierarchy
  02-typography/          Type as primary expression
  03-color-gradient/      Color and gradient inspirations
  04-texture-surface/     Glass, noise, overlay materials
  05-ui-pattern/          Small UI compositions
  06-motion-cue/          Static frames implying motion

design-systems/
  anystyle/                     The Anystyle baseline (design language)
    README.md                   Tokens, type, surfaces, motion, tone
    colors_and_type.css         Design tokens (CSS vars)
    fonts/                       Inter Variable + Italic (OFL)
    preview/                    One small HTML card per concept (colors / type / spacing / components)

templates/
  single-html-react.html           React + Babel + Tailwind via CDN
  single-html-vanilla.html
  tweakpane-controls.html          CSS-effect with Tweakpane parameter panel
  single-html-tweakpane-tuner.html Parameterized fragment shader + Tweakpane + Copy-params button
  single-html-css-tweakpane-tuner.html CSS-vars-driven artifact + Tweakpane (no shader)

scripts/                  Optional HUMAN helpers — agents should NOT run these;
  install-mcps.sh         create files directly and print commands for the user.
  new-artifact.sh         (Make demo/NN_YYYYMMDD_<slug>/ — agent: just write the file.)
  preview.sh              (Serve current dir on :5173 — agent: tell the user to run it.)
```

## Core philosophy

- **Creativity first, no rules added beyond the ones written here.** The web is the canvas; HTML/CSS/JS/Canvas/SVG/WebGL are the brushes. Use any of them in service of the idea.
- **One lever per artifact.** Each piece carries one expressive move (a gradient, a type treatment, a motion idea, a surface material). Stacking levers reads as desperate.
- **Calm × one moment of craft.** The baseline is quiet and confident; the artifact's job is to add one moment of craft that earns attention without raising its voice.
- **Less is more.** If you can remove an element without losing the idea, remove it.
- **Web-correct.** Honor `prefers-reduced-motion`, keep first paint fast, never block the main thread for animation setup.

## Default output

- Single HTML file with React + Babel runtime via CDN (`templates/single-html-react.html`), or vanilla JS (`templates/single-html-vanilla.html`).
- All baseline tokens available via `<link rel="stylesheet" href="design-systems/anystyle/colors_and_type.css">` (or paste the relevant tokens inline for a portable single file).
- No build step needed. Open the HTML directly (double-click), or serve the folder with any static server (`scripts/preview.sh` is one option — the user runs it, not the agent).
- React component or vanilla module file only when the user explicitly asks for production-ready output.

## License

MIT — see [`LICENSE`](LICENSE). The bundled [Inter](https://github.com/rsms/inter) typeface is under the SIL Open Font License 1.1 (`design-systems/anystyle/fonts/OFL.txt`).
