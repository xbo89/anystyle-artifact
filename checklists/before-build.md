# Before-build checklist

Run through these before generating a single line of code. They take 60 seconds.

## Direction

- [ ] **Topic & purpose** stated in one sentence. ("This card communicates X to Y.")
- [ ] **Canvas chosen** from `canvas-presets.md` — size locked in.
- [ ] **Strict-baseline or general creative?** Track A or Track B for motion (see `style-baseline.md`).
- [ ] **One expressive lever picked** — typography, gradient, surface, motion, or 3D. Just one.
- [ ] **One accent color picked.** Default is the signature warm red unless brief overrides.
- [ ] **Deviation budget at most one** (see `style-baseline.md`).

## Reference

- [ ] **1–3 reference images consulted** from `reference-images/`. Identified what is borrowed (composition / type / color / surface / motion cue) and what is **not** copied.
- [ ] None of the references are being used wholesale — they inform, not template.

## Composition

- [ ] **Canvas tier named** (Tiny ≤ 320 / Small 320–720 / Medium 720–1280 / Large > 1280). The tier determines which row of the calibration table you use for sizing — see `principles.md` § Scaling abstraction across canvas sizes. Don't pick element sizes by reflex; pick the tier row first, then derive.
- [ ] **Information-priority audit done** (see `principles.md` § Information-priority audit). Write the ranked list of elements with their role and priority *before* sizing anything. Don't go to code until this list exists.
- [ ] **Hierarchy named**: hero element + support + meta (max 3 things). If the source is product UI being re-staged on a banner, **invert** the product's hierarchy (chip ≫ card, cursor ≫ chrome) — see `principles.md` § Banner abstraction → Hierarchy also inverts.
- [ ] **Size by priority and by canvas tier.** Highest-priority element gets the most weight; lowest-priority the least. Any compositional void between elements means a high-priority element should grow into it, or the layout is wrong.
- [ ] **White space honored**: hero element has ≥ 1× its own height of intentional breathing room.
- [ ] **Modular spacing scale** — snap every value to `2 / 4 / 6 / 8 / 12 / 16 / 24 / 32 / 48 / 64 / 96 / 128`. No `5 / 7 / 11 / 14 / 18`. Off-scale values read as accidental.
- [ ] **Banner abstraction ratios applied** if the piece stages product UI on a promo surface, using the canvas-tier row of the calibration table (placeholder thickness, chip height, cursor size, hero copy size). See `principles.md` § Banner abstraction + § Scaling abstraction across canvas sizes.
- [ ] **Radius language layered**: outer surface (16–20) → mid card (12) → action (8) → atom (pill). See `principles.md` § Radius is a language.

## Engine

- [ ] **Smallest engine for the job picked.** No CSS-only piece pulls GSAP. No single-quad shader pulls three.js.
- [ ] If using a lib, **its Context7 ID is queried** for current API. (`lib-catalog.md` has all 12 IDs.)
- [ ] No two animation engines in the same file unless absolutely necessary.

## Performance

- [ ] **JS budget** ≤ 150 KB including CDN libs (estimate from `lib-catalog.md` sizes).
- [ ] **Single font family** (or Inter + one expressive cut). `&display=swap` set.
- [ ] **No `will-change: *`** unless I'm sure why.
- [ ] **`prefers-reduced-motion`** has a fallback path planned.

## Output

- [ ] Path decided: `demo/NN_YYYYMMDD_<slug>/index.html` (write the file directly; don't run a shell script).
- [ ] Template chosen: vanilla, React, or Tweakpane-enabled.

If all boxes check, build. If any is fuzzy, ask the user one more question — don't guess.
