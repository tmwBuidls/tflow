# UI design context

Read this when the work changes a user-visible interface: copy, interactions, states,
layout, or visual assets. Backend-only work skips it. Keep the effort proportional: a label
fix needs nearby context, a new surface needs a broader baseline.

## Establish the baseline (before the first UI worker)

Find the product and visual design context for the affected app: PRODUCT.md, a visual
DESIGN.md (not an architecture doc with that name), tokens, components, and representative
screens when runnable. Reuse research where it exists. Assess product and design separately
and record a short working baseline in the outline:

- **Current**: documents match the implementation and recent decisions. Reuse them as-is.
- **Greenfield**: draft the minimum context from the request (users, task, constraints,
  voice) and a modest visual direction. Label it provisional; invent no research or strategy.
- **Undocumented**: describe the patterns the code and screens actually use, separating
  observation from inferred intent. Don't redesign.
- **Stale or conflicting**: record the material discrepancies with evidence. An explicit
  user instruction or approved migration sets direction; consistent implementation is
  evidence, not approval. Don't enshrine bugs or one-offs as rules.

Missing or stale documents don't add a checkpoint. Make reversible choices, state
assumptions, and bundle any material unknowns into the outline checkpoint. If you couldn't
render the UI, say the baseline is source-derived.

If doctor found Impeccable, read that skill and load its context once per session.
For new or restructured surfaces, use `shape` for discovery when needed. Bring
its brief to the plan checkpoint for confirmation; never ask a builder to approve it.
If unavailable, state that and use existing components, tokens and rendered examples.
Neither missing Impeccable nor a missing detector waives gstack review or UI sign-off.

## Building UI slices

Give the worker the baseline, document paths, and assumptions. When available read
Impeccable's craft floor before editing. Explicit user choices and the established
design system beat generic aesthetic preferences.

Before that slice's final `/build-check` and demo, run gstack's
`/design-review --build <local preview URL>`. It checks every state at desktop and phone
width while the UI is still being built. Report its final `DESIGN_BUILD:` line; only
`clean` or `waived` counts as passed, so list anything else as a gap. If
anything changes afterwards, including when slices are combined, check the receipt with
`gstack-design-build check` and rerun the final pass if it's stale. Keep preview
fixtures out of the diff unless the repo already has a place for them. Skip it for small
edits. If there's no local preview, say so. It doesn't replace the design review after QA
or my sign-off.

## After QA

Run gstack design-review inline. Report whether Impeccable's optional detector ran;
the skill and the detector engine are separate installs. If unavailable, disclose the
gap and continue the rendered design audit. Use suggested handoffs where available. Apply only
the suggestions that fall within the feature's scope, recheck what they touched, and keep
the final screenshots for visual sign-off.

## Docs

Update PRODUCT.md or DESIGN.md only for behavior or reusable rules this task actually
changed, with narrow, evidence-backed edits. Keep unconfirmed direction provisional until
its checkpoint settles it; leave unrelated historical drift recorded, not fixed.
