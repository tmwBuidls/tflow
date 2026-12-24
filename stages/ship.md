# Ship

Only after the user said to. `/gstack-ship` ships every uncommitted change it finds, so give it
only this job's changes. Read the full diff first. Check that it holds no secrets, and ask about
anything in it that you didn't write or the reviewer didn't get to see.

- **The folder was clean when you started:** commit on a feature branch, then run `/gstack-ship`.
- **The user had other changes:** leave their folder alone. Take a `snap` now. Make a branch from
  the starting commit in a new folder with `git worktree add -b`. There, use `git apply --index` on
  `git diff --binary <first snap> <this snap>`. Run the project's checks, commit, and run
  `/gstack-ship` from there. If it doesn't apply, stop and ask.

`/land-and-deploy` and `/canary` each need their own yes.

## `snap`

It prints an ID for the code as it is now, new files included, and changes nothing. If it fails or
prints nothing, there is no snapshot. Say so.

```bash
snap() (
  i=$(mktemp) && trap 'unlink "$i"' EXIT && cp "$(git rev-parse --git-path index)" "$i" || exit 1
  export GIT_INDEX_FILE="$i"; git add -A && git write-tree
)
```
