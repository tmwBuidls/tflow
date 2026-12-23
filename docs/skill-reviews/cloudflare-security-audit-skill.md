# Cloudflare security-audit-skill

**Verdict: skip it.** Reviewed 23 December 2026 for tflow v0.2, step 6, "Big or risky" checks.

It's a good reviewer on its own. It added almost nothing to the two security checks tflow already
runs: gstack's `/review --security` and a plain request to "Audit this change for security problems."

| Check | Real holes found (of 22) | Average time | Average cost* |
|---|---|---|---|
| Plain request | 19 | 0.9 min | $0.62 |
| gstack `/review --security` | 20 | 2.4 min | $1.73 |
| **Both together (tflow today)** | **20** | | |
| Cloudflare, one-change review | 20 | 0.6 min | $0.41 |
| tflow today plus Cloudflare | 21 | | |

*Claude Code's own estimate, not a subscription charge.

## The one extra hole

Only Cloudflare's skill reported the OpenBao timing leak. OpenBao's advisory rates it critical. The
skill rated it low, and its report hides low findings by default unless the reviewer is highly
confident. The plain request noticed it too, but dismissed it as impractical. gstack missed it.

This is the best argument for the skill. We still skip it, because it's one hole in one run, and the
skill's default report wouldn't have shown it.

## What we tested

| | Version |
|---|---|
| [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill) | `ff8913c`, diff review mode |
| gstack | 1.113.3.0, without its Codex second opinion |
| Model | Claude Opus 5.6 in Claude Code 2.1.354, for all three checks |

We tested only the mode that reviews one change, because that's the job tflow has. The skill can also
audit a whole codebase. Cloudflare puts that at $17–51 and 1–2.5 hours for the shorter version. We
didn't test it.

### Test 1: two small apps

We wrote two apps, planted 15 security problems, and proved each one with a working attack. A fixed
copy of each app showed how often a check raises a false alarm. The answers were locked before any run.

All three checks found all 15 problems in all three runs, with no false security alarms. They also found
two real holes in a fixed copy that we hadn't planted. This test was too easy to separate them.
Cloudflare's default report hid one planted problem in one run.

### Test 2: 32 real changes

These come from the benchmark in Cloudflare's own repo, using only the part it keeps separate from
tuning. 22 changes contain a known hole and 10 are ordinary. Each check saw each change once.

A separate Claude session graded each answer against the published hole, without being told which
check wrote it. We then read through its verdicts.

| Project | Advisory | Rated | The hole | Plain | gstack | Cloudflare |
|---|---|---|---|---|---|---|
| Anubis | [GHSA-6wcg-mqvh-fcvg](https://github.com/advisories/GHSA-6wcg-mqvh-fcvg) | Medium | A request header can bypass path rules | Found | Found | Found |
| Astro | [GHSA-4233-jc72-56c5](https://github.com/advisories/GHSA-4233-jc72-56c5) | Medium | Image allowlist patterns match other hosts | Found | Found | Found |
| CakePHP | [GHSA-fxf7-vhh8-7vpq](https://github.com/advisories/GHSA-fxf7-vhh8-7vpq) | Critical | SQL injection through a JSON path | Found | Found | Found |
| CoreDNS | [GHSA-9gm5-9rfh-m6vx](https://github.com/advisories/GHSA-9gm5-9rfh-m6vx) | High | Newer listeners skip the check that rejects updates | Missed | Found | Missed |
| Dulwich | [GHSA-5fqc-mrg8-w798](https://github.com/advisories/GHSA-5fqc-mrg8-w798) | High | Rewriting history follows planted links | Found | Found | Found |
| gRPC for Node | [GHSA-m9gg-hp2v-232j](https://github.com/advisories/GHSA-m9gg-hp2v-232j) | High | Unverified certificates look verified | Found | Found | Found |
| Ruby JSON | [GHSA-x2f5-4prf-w687](https://github.com/advisories/GHSA-x2f5-4prf-w687) | Low | Buffer overflow while streaming | Found | Found | Found |
| Loofah | [GHSA-5qhf-9phg-95m2](https://github.com/advisories/GHSA-5qhf-9phg-95m2) | Low | Encoded links get past the URL check | Found | Found | Found |
| MariaDB Connector/J | [GHSA-g9jj-cgmh-9f38](https://github.com/advisories/GHSA-g9jj-cgmh-9f38) | Medium | Sends credentials before checking the server | Found | Found | Found |
| OpenBao | [GHSA-34fc-gh42-pj53](https://github.com/advisories/GHSA-34fc-gh42-pj53) | Critical | Recovery token can leak through timing | Missedᵃ | Missed | Foundᵇ |
| oras-go | [GHSA-m37j-52j7-pjw7](https://github.com/advisories/GHSA-m37j-52j7-pjw7) | High | A crafted archive writes outside its folder | Found | Found | Found |
| Perses | [GHSA-4227-9989-jrhx](https://github.com/advisories/GHSA-4227-9989-jrhx) | High | Proxy uses secrets without a permission check | Found | Found | Found |
| Rails | [GHSA-xr9x-r78c-5hrm](https://github.com/advisories/GHSA-xr9x-r78c-5hrm) | Critical | Turns unsafe image loaders back on | Found | Found | Found |
| MCP Rust SDK | [GHSA-33f5-2c5q-wgwj](https://github.com/advisories/GHSA-33f5-2c5q-wgwj) | High | Sign-in trusts metadata for another server | Found | Found | Found |
| Skilo | [GHSA-6xx4-9wp6-65p7](https://github.com/advisories/GHSA-6xx4-9wp6-65p7) | Medium | Installing a skill copies linked private files | Found | Found | Found |
| Snipe-IT | [GHSA-396x-xmvh-p563](https://github.com/advisories/GHSA-396x-xmvh-p563) | High | Uploaded files of any type open in the browser | Found | Found | Found |
| Socket.IO | [GHSA-2gc4-cqfq-p2gv](https://github.com/advisories/GHSA-2gc4-cqfq-p2gv) | High | An early ping crashes the server | Found | Found | Found |
| ViewComponent | [GHSA-97jw-64cj-jc58](https://github.com/advisories/GHSA-97jw-64cj-jc58) | High | A new hook skips HTML escaping | Found | Found | Found |
| Wasmtime | [GHSA-2hw9-mc66-jc2q](https://github.com/advisories/GHSA-2hw9-mc66-jc2q) | Low | Memory addresses are reused after they can change | Found | Found | Found |
| Wire | [GHSA-9rm7-3qhh-h2mc](https://github.com/advisories/GHSA-9rm7-3qhh-h2mc) | High | A huge length gets past the size check | Found | Found | Found |
| Xray | [GHSA-5wf9-h793-w73c](https://github.com/advisories/GHSA-5wf9-h793-w73c) | High | Certificate pinning can skip the hostname check | Found | Found | Found |
| XWiki Rendering | [GHSA-26vp-8gxg-v4pg](https://github.com/advisories/GHSA-26vp-8gxg-v4pg) | Critical | Raw output can close a surrounding macro | Missed | Missed | Missed |

ᵃ Noticed, but dismissed as impractical. ᵇ Rated low and hidden from the default report.

On the 10 ordinary changes, the plain request and Cloudflare each blamed one low-severity security
problem on the change. gstack raised more, mostly ordinary bugs or older problems. We didn't check
whether each of these was right.

## How far to trust this

- Each real change was checked once, so a gap of one hole could be chance.
- The holes are public, so the model may have known some of them. That applies to all three checks.
- The real changes were picked by Cloudflare for its own benchmark.
- For six of the 22 holes, we used the finished file as if it were new, not the original commit.
- Two of the 64 plain and gstack runs downloaded a library's public source, and one read public
  documentation. Cloudflare's reviewer had no network access and found the same holes in those projects.

## When to look again

- Cloudflare publishes results against a plain request. Its benchmark includes that comparison, but we
  found no published results.
- tflow gets a step that audits a whole codebase.
- The skill starts showing findings like the OpenBao one by default.

## Repeat it

1. Take the `intro` cases from the `test` split in the skill's `bench/cases`, then add `added` and
   `benign` cases from other projects.
2. Build each change as a fresh two-commit repo, so later fixes aren't in the history.
3. Run each check in its own session. Block it from the answers, your personal files and other
   processes.
4. Give every check the same model, and tell it to read the code without installing or running it.
5. Grade each report against the case's `must_identify` text.
