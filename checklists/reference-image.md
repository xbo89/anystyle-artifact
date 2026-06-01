# Reference image usage rule

References are sources of **style cues** — composition, typography, color, gradient, surface, motion idea — never templates.

## Trust: the baseline is the ceiling

References are a single tier of **style cues** in `reference-images/` — curated outside imagery, used purely for inspiration. They are never templates, and they never outrank the house design language: the **Anystyle baseline** (`design-systems/anystyle/`) always wins on conflict.

**For strict-baseline work:** stay close to the baseline; pull at most one style cue from a reference.
**For general creative work:** lean on references freely, but check the baseline as a sanity ceiling ("is this still calm and confident, or has it gone loud?").

## What to do

1. Open `reference-images/_index.md` and scan the bucket(s) that match the brief.
2. Pick **1–3** images. More dilutes; fewer risks missing inspiration. **Read them as images** with the Read tool.
3. For each picked image, identify **what one thing you are borrowing**:
   - A layout idea (the fanned cards, the arc, the bento)
   - A typography move (image-clipped letters, stencil block letters, serif on painting)
   - A color or gradient (corner glow, aura, blurred letterforms)
   - A surface treatment (glass, ASCII overlay, paper)
   - A UI pattern reduced to its essence (radial hub, notification stack, pill picker)
   - A motion cue (z-depth float, A/B swap)
4. State the borrow explicitly to yourself, e.g. *"I am borrowing the fanned-card composition from `01-composition/02_fanned-cards.png`, but the type, color, and surface will be Anystyle-baseline."*

## What NOT to do

- **Don't copy a reference's color palette wholesale.** The Anystyle baseline + one accent is the floor; deviate intentionally, not by absorbing the reference's whole palette.
- **Don't reproduce the reference's text content** (a real product name in the reference does not become your fake product name).
- **Don't combine multiple references into a Frankenstein.** Two references "for layout, type, and color and surface and motion" is the same as no reference. One image, one borrow.
- **Don't let the reference's brand voice contaminate yours.** A loud cocktail reference does not justify a loud artifact.

## When references conflict with the baseline

The Anystyle baseline **always wins** for strict-baseline work. For general creative work, you may deviate on **one** lever per `style-baseline.md`. If a reference suggests deviating on more than one lever, it's the wrong reference for this brief — pick a different one.

## After building

Before shipping, look at the artifact and the reference side-by-side. If the artifact reads as derivative — same colors, same composition, same surface, same type — go back and strip the layer that's most "lifted."
