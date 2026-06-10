# Quick intake — a 30-second guided pick-list for thin briefs

Most users won't read the docs or volunteer design vocabulary. When a brief is
**thin**, don't guess silently and don't interrogate — run this short, structured
pick-list once, then build. When a brief is **already concrete, skip this entirely**
and go straight to a confident build (see the gate below).

This is the one place the skill asks the user to *choose* instead of inferring.
Keep it to the three decisions that actually change the artifact's direction —
**size, goal-vs-free, and the one expressive lever.** Everything else (logo /
eyebrow chip / mascot / composer / accent color / background mood) stays on the
`operations-mode.md` defaults and is inferred from the topic.

## The gate — when to run intake vs skip it

Run intake **only if the brief is missing one of: topic, size/placement, or context.**

| Situation | Do |
|---|---|
| Brief has topic + size/placement + enough context | **Skip intake.** Build with confident defaults. |
| Brief is one vague line ("做张图" / "make me something") | Run intake. |
| User pasted copy but no size/placement | Run intake, but pre-fill what you already know — don't re-ask it. |
| User explicitly named everything incl. the lever | **Skip intake.** They told you; respect it. |

Never run intake twice in one build. Pre-fill any answer the brief already gave;
only ask for the genuinely missing pieces.

## How to render it — host-adaptive, degrade gracefully

Keep this to **≤ 3 questions** — that's the tightest host limit (Codex's
`request_user_input` takes 1–3; Claude Code's `AskUserQuestion` allows 4). The three
questions below are exactly at that ceiling — don't add a fourth.

Render with whatever the host gives you, in this order of preference:

1. **A structured-question tool is available → use it.** Present all three at once.
   - **Claude Code:** `AskUserQuestion`.
   - **Codex:** `request_user_input` (a.k.a. `tool/requestUserInput`; newer builds show a
     tabbed `ask_user_question` UI — same idea). **Only exposed in Plan mode** — in Codex
     *Default* mode the tool is absent by design, so this branch simply won't fire there.
   Both support a per-question **free-text / custom option** → that's the custom-size
   entry for Q1.
2. **No structured tool, but interactive chat → ask one plain-text question, don't dump a
   menu.** Some hosts (notably Codex Default mode) explicitly steer the model to
   assume-and-proceed and *forbid* multiple-choice questions written as plain text. So ask
   **one** concise plain-text question for the single most critical gap (usually size),
   fill the rest from `operations-mode.md` defaults, and build. A short numbered menu is
   acceptable only on hosts with no such guidance (Cursor / Gemini CLI / OpenClaw).
3. **Non-interactive (`codex exec`, cron, headless) → don't ask at all.** These hosts
   strip the human-input tools to avoid hanging. Build entirely from confident defaults.

**Never hardcode "call `AskUserQuestion`".** A capability check ("if the tool is in my
schema") falls through to the right fallback automatically; a hardcoded call silently
fails where the tool isn't present (e.g. Codex Default mode, headless runs).

**Language:** ask in the brief's language. If the brief is in Chinese, the questions
and options are in Chinese (as written below). Keep each option to a few words.

## The three questions (same in operations and builder mode)

---

**Q1 · 尺寸 / 发哪里?** (single-select)

**Custom size is always available.** Users often want a dimension that isn't in the
list — they must be able to type their own. Never force a preset.

Rendering, per host:
- **`AskUserQuestion`** caps each question at **4 options**. Surface the **≤ 4 presets
  most relevant to the brief**; the auto-added **"Other"** option is the free-text
  custom-size entry (e.g. user types `900×1350`). Other presets live behind "Other" too.
- **Text menu** has no cap: list all presets below **plus** a final
  `其他 — 自己写尺寸(如 900×1350)` line.

The optional preview box shows **proportion only** — an empty outline at roughly the
right aspect ratio. It does **not** prescribe a layout; composition is the build's
freedom. If a host can't render previews, the dimension label alone is enough.

Common presets:

- **OG / 分享卡 — 1200×628**
  ```
  ┌──────────────────────────┐
  │                          │
  └──────────────────────────┘
  1200 × 628
  ```
- **朋友圈 / 小红书 — 1200×1200**
  ```
  ┌──────────────┐
  │              │
  │              │
  └──────────────┘
  1200 × 1200
  ```
- **开平 banner — 1264×800**
  ```
  ┌────────────────────┐
  │                    │
  │                    │
  └────────────────────┘
  1264 × 800
  ```
- **邀请 / 拉新弹窗 — ~520 宽**
  ```
  ┌──────────┐
  │          │
  │          │
  └──────────┘
  ~520 宽
  ```
- **引导 / onboarding sheet — 375×800**
  ```
  ┌──────┐
  │      │
  │      │
  │      │
  └──────┘
  375 × 800
  ```

> Whatever size the user types, honor it verbatim. These presets are starting points,
> not a closed set — the custom-size path above is a first-class answer, not a fallback.

---

**Q2 · 有明确目标,还是自由发挥?** (single-select — sets how much creative latitude to take)

- **有明确目标** — 服务一条具体信息 / 场景。设计克制、服务于内容,守住 house baseline。
- **自由发挥** — 放手探索,允许偏离 baseline(仍守"一个杠杆")。

This is the `style-baseline.md` strictness dial. "有明确目标" → stay on-baseline;
"自由发挥" → take the deviation latitude `style-baseline.md` describes.

---

**Q3 · 一个表达杠杆?** (single-select — pick the one craft moment; max 4 options)

- **排版为主** — 大字 / 字体表现作为主视觉。
- **渐变 / 光晕** — aurora、corner glow、emissive 渐变。
- **玻璃 / 材质** — liquid glass、磨砂、表面质感。
- **动效 / 3D** — 视差、kinetic type、CSS 3D、轻 WebGL(导出静态图则取首帧)。

## Parameter panel — on by default, not a question

Don't ask whether the user wants a control panel. **Ship one by default.** Mount a
small Tweakpane panel exposing the artifact's meaningful knobs (accent, spacing, the
lever's parameters, copy where practical).

Why this is safe even for static deliverables: the panel lives **outside the `.stage`
capture node**, and the export flow captures `.stage` only — so the panel never appears
in the exported image. Ops users who don't care can ignore it; anyone who wants to
tweak gets knobs.

See `tweakpane-css-tuning.md` and the tuner templates
(`single-html-css-tweakpane-tuner.html` for CSS/HTML artifacts,
`single-html-tweakpane-tuner.html` for shaders).

**Omit the panel only when:** the user asks for a clean single-purpose file, or the
artifact genuinely has nothing continuous to tune.

## After the picks

Apply the answers, fill every un-asked decision from `operations-mode.md` defaults,
then build. Don't echo the choices back as a summary — just produce the artifact and
deliver the standard closing block (file / size / open / export / edit-copy).
