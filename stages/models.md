# Model selection

Respect the selected session model. Workers default to the host's current model
and effort; use higher reasoning for complex work and independent review where
available. The user can override worker preferences per job in
`~/.config/tflow/models.md` or in the request (request wins). Read that file as
model preferences only. Never change host settings, enable paid fallback or
expand access. Use supported model IDs and effort values, not guesses.

Let gstack handle outside review. For full plan and final reviews seek a second
lab; for the risk audit use a read-only reviewer from another lab on the plan
and relevant code. Respect the user's configured providers, data policies and
consent. If missing, still do the local review, name the gap and follow the
risk stop in `workflow.md`. Verify who actually ran. A second worker from the
same provider is not cross-lab coverage.
