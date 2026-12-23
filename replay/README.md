# pairrun replay harness

This fork exists to replay the upstream project's recently merged pull requests with [pairrun](https://github.com/abhinav077/pairrun), to see what pairrun would have said on each (pairrun's M37, rules in RULES.md). Nothing here is sent upstream: no issues, no pull requests, no comments.

How it works:

- `replay/pairs.tsv`: one line per pull request: an id, the PR number, its base commit, its merge commit, its title. `select-prs.sh` writes it. Lines starting `aa` compare a commit with itself (A/A: anything found there is a false alarm).
- `replay/overlay/`: pairrun's settings, flows and seed, copied over the app's files on both commits. `replay/patches/*.patch`, if any, are applied to both.
- `make-commits.sh`: makes the two commits a replay compares (base + overlay, merged + overlay), so pairrun's diff is exactly the pull request's.
- `.github/workflows/replay.yml`: run it from the Actions tab (or `gh workflow run replay.yml -f ids=aa`). One job per line, a few at a time; each runs pairrun 1.4.0 and uploads its results. A last job commits a summary per line to the `data` branch (`runs.jsonl`, `results/<id>/comment.md`).
- `.github/workflows/replay-doctor.yml`: checks the overlay on one commit with `pairrun doctor`.

The upstream project's own workflows are removed from this branch and from every replayed commit, so none of them run here.

Lessons from the umami pilot:

- A window of 100 pull requests can span months, and old commits may need an older package manager, Node or Go. Pick versions per commit in a small wrapper script in the overlay (umami's `perf/pnpm.sh` reads `engines.pnpm`, then `packageManager`, else pnpm 10), and call tools by path rather than by package.json script name, since script names change too.
- Check the overlay with the doctor on the oldest pair's base commit, not only the newest.
