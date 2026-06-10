# Operations mode — when the user is a marketer / ops, not a builder

Most users of this skill are **operations / marketing folks**. They have:

- a clear **goal** (announce a launch, run an invite event, share a feature update)
- a piece of **copy** in hand (headline, sub, maybe a CTA)
- a **size** in mind (often a real OG / 朋友圈 / in-app banner dimension)
- a **deadline** (usually "today")

What they don't have:

- HTML / CSS knowledge — they won't read your code
- Design vocabulary — they won't say "use the aurora-rose gradient"
- The ability to fix a broken file — you can't hand them something they have to debug
- Time for many follow-up questions

In operations mode, you are **both the designer and the engineer**. Make the calls.

## Detection — when to enter this mode

Enter operations mode when ANY of these is true:

- The user mentions a real marketing/launch concept: 开平卡片 / OG 图 / 宣发 / 推广 / banner / 朋友圈 / 公众号 / 小红书
- The user pastes copy and a size and says "做一张图"
- The user describes a **deliverable**, not a **design**: "做一个新功能发布 banner"
- The user explicitly says they're operations / 运营 / 不懂设计 / 不懂开发

You can also enter operations mode silently — if the brief is concrete enough, just don't ask design questions.

## The intake (≤ 60 seconds, max 1 question)

**Thin brief?** If the user gave a vague one-liner (missing topic / size / context), run
the structured pick-list in `intake.md` (Q1 size · Q2 goal-vs-free · Q3 lever) instead of
free-form questioning — it's faster and gets better input than guessing. **Concrete brief?**
Skip it and keep the confident-default behavior below.

Read what the user gave you and identify what's missing. Ask **at most one** question, and only when something blocks the build. Otherwise default with confidence.

| Missing | Default — don't ask |
|---|---|
| Canvas size | Look at the use case. 开平卡片 → 1264×800. OG/share → 1200×628. 朋友圈/Xiaohongshu → 1200×1200. If truly ambiguous, default to `og-card` (1200×628) and tell the user "I'll start with 1200×628 — if you need a different size, let me know" |
| Brand voice | Anystyle baseline + a soft aurora gradient bg matching the topic mood (rose/blue/mint) |
| Accent color | The signature warm red `#E95151` |
| Headline / sub / CTA | Use what the user pasted, verbatim. Do not rewrite their copy unless asked. Do not invent copy not in the brief (see `anti-tics.md`) |
| Layout | Choose a layout that fits the canvas (banner, OG card, dialog, onboarding sheet) — see `canvas-presets.md` |
| Whether to include a brand logo / lockup (the user's own) | **Canvas-conditional, default OFF.** Include when canvas is OG (1200×628), social-share (1200×1200), wide in-app banner (1264×800), desktop-hero — where brand presence is the literal purpose. **Skip** for in-feed cards, product tiles, lookbook frames, editorial pieces, polaroids, contact sheets, mini-cards. |
| Whether to include an eyebrow chip (`● NEW · X`, `● NOW SHIPPING`) | **Default OFF.** Add only if the brief literally contains words like "new / launch / shipping / available / 上线 / 发布", and use those words verbatim. Pulse dot only when the artifact represents an *active* state. |
| Whether to include corner meta tags (`Hero · 01`, `01 / 04`) | **Default OFF.** Add only when the chosen lever has native counter semantics (contact sheet, slide deck, filmstrip). Then label honestly (`01 / 06` on six frames) — never fabricate a series count. |
| Whether to include an input / composer pill | Yes if the brief is for a product surface (chat / assistant UI) that contains a composer. No if it's a feature announcement, event, invite, holiday card, or any canvas where the composer isn't the subject. |
| Whether to include the mascot | Only on warm, playful, welcoming topics. Skip for data / formal / enterprise topics |

| Worth asking (one short sentence, in Chinese if the brief is in Chinese) | When |
|---|---|
| 这张图主要发哪里？（决定尺寸） | If you genuinely can't infer the placement |
| 你这里给的文案就是最终文案吗？ | If the user's copy contains placeholders like `[xxx]` |

## The build

**Step 0 — brief extraction.** Before writing any HTML, list every string the artifact will display. Cross-reference against the user's brief. Any string that can't be traced to (a) the brief or (b) the chosen lever's native design vocabulary → cut it. See `anti-tics.md` for the full rule + the list of recurring banned fabrications (`● NEW`, `Hero · 01 / 04`, `· 2026`, etc.).

Don't narrate the design process. Just build. The artifact lands in `demo/NN_YYYYMMDD_<slug>/index.html` and you tell the user the path + how to open it.

## The deliverable — what an operations user actually needs

They want to:

1. **See it.** Open the file in a browser, hand the screenshot to a stakeholder.
2. **Tweak the copy.** They will want to edit the headline. Use plain `<h1>` / `<p>` so they can `cmd+F` the text in the HTML and replace it.
3. **Export as an image.** Right-click → Capture node screenshot in Chrome DevTools, OR your output should include a one-line "How to export" comment at the top.
4. **Pass it on.** Hand the screenshot or HTML to a designer/engineer who'll productionize it.

So when you finish, deliver three things in your reply:

```
✓ File: demo/03_20260514_feature-launch-banner/index.html
✓ Size: 1200 × 628 (OG card)
✓ Open it:
    open demo/03_20260514_feature-launch-banner/index.html
✓ Export as image:
    In Chrome DevTools → inspect the `.stage` element → right-click → Capture node screenshot
✓ Edit copy:
    Open the file in any text editor and search for "<the headline>"
```

## Design judgment calls in operations mode

Make these without asking:

1. **Canvas:** snap to `canvas-presets.md` operations / marketing sizes. If the user mentioned a feature name, choose a banner layout that fits it (headline + product mock, or feature-tile grid).
2. **Background:** build one soft aurora gradient by topic mood (CSS radial/linear gradients — no image needed):
   - Warm topic (welcome, invite, holiday, mascot present) → soft rose gradient
   - Productivity / professional / data → soft blue or mint gradient
   - Dark / serious / launch announcement → deep neutral with a subtle radial sheen
3. **Composition:** logo top-center → headline → 4-6 feature tiles (if relevant) → composer pill at bottom. OR: art left + text right (50/50). OR: text top + product mock bottom (60/40).
4. **Type:** Inter, weight 500 for headline, 400 for body. Sentence case. Letter-spacing per `workflow.md`.
5. **Motion:** none, or one 600ms ease-out fade-in for the headline. This is a static deliverable — don't add motion that won't render in the screenshot.

## Common operations briefs and their default builds

| User says | Default build |
|---|---|
| "做一个开平卡片 banner，主题是 X" | 1264×800, dark neutral bg, brand mark top-center, "<headline> — X", 6 feature tiles, input pill, optional mascot right-30% |
| "做一个 OG 图 / 分享卡片，文案是 X" | 1200×628, soft rose gradient bg, brand mark top-left, headline center, input pill bottom |
| "做一张 朋友圈 / Xiaohongshu 图，宣发 X" | 1200×1200, aurora gradient by mood, centered title (top 30%), product mock stack (middle 50%), brand wordmark (bottom 10%) |
| "做一个 X 功能的发布静态图" | 760×428 or 1200×628, headline left (40%) + product mock with cursor right (60%), brand wordmark bottom-left |
| "做一个邀请/拉新弹窗" | 480-560 wide modal: top art (40%) → headline → 2-line body → readonly invite link input → black CTA pill → tertiary link below |
| "做一个引导/onboarding sheet" | 375×800 phone frame on a soft gradient, content card bottom (40%), dot pagination, "Next" black CTA pill |
