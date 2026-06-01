# Working with iterative feedback

This skill is used in tight iteration loops — the user shows a reference, you build, they push back, you tune, repeat. The single most common mistake is **treating feedback literally instead of triangulating what they actually value**.

## The core move: triangulate, don't regress

A user's mid-iteration feedback is rarely the full picture. They are reacting to **what they see right now** versus **what they saw before**. Two examples from real sessions:

### Example 1 — "Go back to the previous version"

> "原来的 04、05 单色融合的效果就挺好的，现在这种效果没有达到预期。"
> ("The original monochrome blending in 04, 05 was actually good — the current version isn't meeting expectations.")

**Wrong read:** revert to the previous version.

**Right read:** the user is pointing at **one property** of the previous version they want preserved (smooth monochrome blending), not endorsing the previous version wholesale. The current version probably also has properties they like (e.g. higher saturation, more contrast) — they just want both, not one-or-the-other. The earlier "too gray / too pale" feedback hasn't been forgotten.

**Action:** keep the new color saturation, but kill the warm pink band / hue-rotation / chromatic aberration / whatever introduced the visible "color separation" they're reacting against. Bake the smooth blending property back in *without* losing the depth the previous iteration added.

### Example 2 — "It's too bright" (right after "make it brighter")

Earlier feedback: "光太弱了" (light too weak). User responds to v4 with: "光太强了，遮挡了文字" (light too strong, blocking the text).

**Wrong read:** the user is fickle.

**Right read:** the user wants **a specific region** to be bright (the beam plume, outside the pill) and **another specific region** to be dim (the area covering the text inside the pill). They're describing a spatial constraint, not a global brightness setting.

**Action:** introduce a **spatially scoped parameter** — a fade-in ramp over the pill area, or a per-region multiplier — that lets the beam be bright where they want and dim where they want, independently.

## The triangulation procedure

When the user pushes back, before changing code:

1. **Re-read the last 2–3 rounds of feedback as one chain**, not as a series of unrelated comments. Users carry context across messages.
2. **Identify the property the user wants preserved** from a previous state ("the X was good") and the property they want fixed in the current state ("but Y is wrong").
3. **Look for spatial / temporal / scope qualifiers** — "this area," "at the source," "right next to," "after the cursor." Those words mean a **scoped** change, not a global one. Match the change scope to the language.
4. **Don't literally regress.** Almost never the right move. The user is pointing at a target you haven't visited yet — somewhere between the previous and current state, often with a new constraint added.

## Phrases that mean "scope, don't globalize"

- "这里" / "this part" / "right at" — change is local, not global
- "只有这个位置" / "only this area" — definitely scoped
- "其他地方不要受影响" / "without affecting other places" — explicit scope guard
- "顶部 / 中间 / 边缘" / "top / middle / edge" — spatial qualifier

When you hear these, default to: **add a new parameter or mask that targets the named region**, rather than tuning an existing global value.

## Phrases that mean "you're stacking too much"

- "几坨在搅动" / "looks like clumps churning"
- "生理不适" / "slightly uncomfortable"
- "太花了" / "too busy"
- "不够高级" / "not premium enough"

These almost always indicate the artifact has too many simultaneous effects (e.g. iridescent palette + chromatic aberration + bloom + multi-light specular on the same surface). The fix is to **subtract**, not to retune any single layer. See `principles.md` § Continuous materials.

## Phrases that mean "size hierarchy is off"

- "字号大小的对比也是设计的一部分" / "type-size contrast IS part of the design"
- "字太小" / "too small," "都差不多" / "all the same size"
- "不够分明" / "not strong enough hierarchy"

Default response: pick the hero text and 2x its size; pick the meta text and ½× it. Stop adding mid-sized type. See `style-baseline.md` § Type-size contrast.

## When to ask vs when to just iterate

In an active iteration loop, prefer **iterating once on your best read of the feedback** over asking a clarifying question. The user has limited tolerance for "what do you mean by X?" mid-flight. Ask only when the feedback is genuinely ambiguous between two opposite directions you couldn't pre-resolve. Otherwise: make the call, ship, and let them redirect on the next pass.

A useful self-test: if you can write a one-sentence rationale ("the user wants X-with-Y-preserved") that fits all prior feedback, just build it. If you can't, asking is fine.
