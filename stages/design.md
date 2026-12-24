# UI work

Skip this for work nobody sees. Keep it in proportion: a label fix needs a look at the
screen, a new page needs more.

**Before building.** Find the design that's really in use: tokens, components, similar screens,
and any PRODUCT.md or DESIGN.md. Take screenshots at desktop and phone width as the baseline.
If documents and code disagree, follow the user's instructions first, then the code. If nothing
exists yet, propose a modest direction in the plan. Save screenshots
outside the repo, in a folder that lasts, not `/tmp`.

**While building.** Read Impeccable's `craft-floor` if it's installed. The project's own design
and the user's choices beat general taste. Cover loading, empty, error, disabled and long-text
states, keyboard use, phone width and controls that are easy to tap (about 44px high).

**`shape`** ends by asking the user to confirm. Bring its brief to the plan approval. Don't
let a worker answer it.

**Checking.** For a new or reworked screen, run Impeccable `critique` with its two separate
assessments, using the fixed list of findings and skipping its closing question. Fix what's real
with `polish`. Without Impeccable, use only the audit in `/design-review`, phases 1 to 6, and skip
its clean-tree question. For a smaller UI change, give the reviewer the before and after
screenshots instead.

**At the end.** Show final screenshots beside the baseline. Reading the code isn't seeing the
screen. If you couldn't render it, say so.

Change PRODUCT.md or DESIGN.md only for something this job changed.
