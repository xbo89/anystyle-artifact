# Anti-tics — avoiding the same-y look

> Every visible string must trace back to the brief or to the chosen lever's native vocabulary. Default decorative scaffolding (chip / lockup / eyebrow / fake meta) to **OFF**.

Read this **before stage 1** of the workflow if you've made more than one artifact in this skill. The same-y output problem isn't subtle — it's that I have a reflex to scaffold every artifact with the same 3-4 ornaments, and the ornaments don't come from the brief.

---

## The two harms

1. **Same-y output.** Chip + lockup + fake meta + 1 lever = four decorations on every piece, three of which are identical across all pieces. The skill ends up looking like one template even when the topic and canvas vary.
2. **Misleading fidelity.** Fabricated state labels — `● NOW SHIPPING`, `● AVAILABLE NOW`, `Hero · 01 / 04`, `· 2026` — read as authentic UI but are invented. When the artifact gets screenshotted and forwarded to a stakeholder, those labels become factual claims the brief never made.

---

## The brief-fidelity rule

**Before writing any HTML, list every string the artifact will contain.** Cross-reference against the user's brief. If a string can't be traced to:

- the user's brief (verbatim or near-verbatim), OR
- design-vocabulary native to the chosen lever (e.g. contact-sheet frame numbers belong to a contact sheet),

…then cut it. Don't pad visual density with fake UI.

The brief is what the user gave you in the request. If they said:

> "✨ Introducing E-commerce Product Listing. You can now generate high-quality e-commerce creatives from a single product image. From hero sections to product specs, detail layouts, and social posts — the tool helps you quickly create a full set of visually consistent assets. 🚀 Available now."

…then the strings available to you are: *Introducing*, *E-commerce Product Listing*, *generate high-quality e-commerce creatives*, *single product image*, *hero / specs / detail / social*, *full set of visually consistent assets*, *Available now*. Use these. Don't invent *NEW · PRODUCT LISTING*, *Hero · 01 / 04*, *Product Listing · 2026* — they aren't there.

---

## Default flips

Old defaults (from `operations-mode.md` early drafts) had chip ON, lockup ON, eyebrow ON. **Flip them to OFF** and require justification to turn each on:

| Element | Old default | New default | Turn ON when |
|---|---|---|---|
| Eyebrow chip with pulse-dot | ON ("NEW · X") | OFF | Brief contains "new / launch / shipping / available / 上线 / 发布"; chip text comes verbatim from those words. Pulse dot only when artifact represents an active state. |
| Brand lockup (logo + wordmark) | ON (top-left/center) | OFF | Canvas is OG / social-share / marketing-banner where brand presence IS the purpose. In-feed cards, product tiles, editorial pieces, lookbook tiles: no lockup. |
| Corner meta tag (`Hero · 01`, `01 / 04`) | ON (bottom-left of each tile) | OFF | The chosen lever has native counter semantics (contact sheet, slide deck, Polaroid). Then use it honestly — `01–06` on six contact-sheet frames is fine; `Hero · 01 / 04` on a single banner is fabrication. |
| Date stamp (`· 2026`, `· May 2026`) | sometimes ON | OFF | Brief explicitly names a date. Otherwise cut it. |
| Composer-pill mock | ON in product-mock canvases | conditional | Only when the brief is about a product surface that *contains* a composer. Don't stage a composer just to fill the bottom of a card. |
| Footer underline ornament (`— X —`) | ON | OFF | Generally cut. Italian-restaurant menu energy. |

---

## Decoration tax — how to budget

If you do reach for decoration after the rules above, treat it as taxing your one allowed lever:

| Element added | Cost (lever-fraction) |
|---|---|
| Eyebrow chip with pulse | 0.5 |
| Brand lockup | 0.3 |
| Corner meta tag | 0.2 (each — they stack) |
| Date stamp | 0.1 |
| Composer-pill mock | 0.6 |

The chosen creative lever (gradient, type, surface, motion, etc.) is **1.0** by itself. **Total budget across an artifact: ≤ 1.5.** A piece with chip (0.5) + lockup (0.3) + corner tag (0.2) + lever (1.0) = 2.0 is two artifacts wearing each other's clothes.

---

## Banned fabrications (the recurring ones)

Stop generating these unless they're in the brief. They've shown up across nearly every artifact:

- `● NEW`, `● NEW · X`, `● NOW SHIPPING`, `● AVAILABLE NOW`, `● Now Available`
- `Hero · 01`, `Detail · 02`, `01 / 04`, `Frame 01`
- `Product Name · 2026`, `· 2026`, `· May 2026`
- `Try X →`, `Now Available →`, `Get Started →` (unless the brief contains a CTA)
- `Drop a product photo…`, `Describe your campaign…` (unless the brief explicitly stages composer UI)
- `Source · 1 image`, `Generates ↓` (fake input/output labels)

---

## Legitimate design-vocabulary labels (NOT fabrications)

The opposite test: when the chosen lever has its own native string vocabulary, those strings are honest.

| Lever | Native vocabulary | Fabricated equivalent (avoid) |
|---|---|---|
| Contact sheet | `01`, `02`, `03` next to frames; red wax-pencil mark on selected frame | `Hero · 01`, `Frame 1 of 4` |
| Polaroid | One-line handwritten-style caption strip below the photo | `01 / 04` corner tag |
| Magazine spread | Folio (page number, magazine name) at top corner | `Product Name · 2026` lockup |
| Swiss color-block | Margin numerals, tiny grid coordinates | `01 / 04` corner tag |
| Filmstrip | Sprocket holes, frame edge marks | `Now Shipping` chip |
| Index card | Card number, archive code | `Hero · 01` tag |

The test: is the string *part of the chosen design form* (legit) or *mimicking the product UI* (fabricated)?

---

## What to do when you have nothing to say in a corner

You don't have to fill it. Three honest moves:

1. **Leave it empty.** A confident corner of empty space reads as intentional restraint.
2. **Let the photo / surface speak.** If there's an Unsplash photo or a textured surface, give it more room.
3. **Bigger hero.** If a corner feels empty, the hero element is too small for the canvas. Grow it.

Padding empty space with fake UI labels is the wrong fix.

---

## Cross-references

- Memory: [[feedback-brief-fidelity-no-fabrication]] — the source incident and reasoning
- `style-baseline.md` § Anti-tics — one-paragraph pointer
- `operations-mode.md` § Design judgment calls — defaults table reflects new flips
- `checklists/before-ship.md` § Anti-tic audit — one-line check before declaring done
- `effect-techniques.md` — picking the *one* lever (chip / lockup decisions follow from this)
