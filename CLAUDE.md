# Working on tflow

tflow builds on hardened workflows and skills. It structures the flow and picks between them.

- Before writing a new skill or rule, look for one in pstack, Impeccable or elsewhere.
- Before testing a skill, check whether we already did in `docs/skill-reviews/`.
- Write our own only when something is lacking, and show that it beats what exists on the same task.
- Fix the checks that matter and leave the rest to the agent's judgement.
- Keep the stages short. If a rule never changes what an agent does, remove it.
- After changing `setup`, run `bash tests/setup.sh`.
- When the flow changes, update `stages/`, `README.md` and both diagrams in `docs/` together.
