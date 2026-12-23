# M37 rules: pairrun on 15 public apps

Written on 23 Dec 2026, before any app was looked for. After an app's first counted run, its rules don't change. Any change is a deviation, listed at the bottom with its date and reason.

## 1. Questions

On real public apps in the languages pairrun added since 1.3.0:

1. What do `pairrun init` and a run without a `pairrun.yml` make of the app, before any help by hand?
2. How often does pairrun block or warn when nothing changed, and how often is it unsure?
3. Does it find a planted N+1 and a planted slow handler, and name the right line?
4. On recent real pull requests: are its ⛔ and ⚠️ right?

## 2. What is tested

- pairrun **1.4.0**, the Action pinned at commit `99a59b3aad90600bb88e4dbcd3afe7298ebcfcd6` with `pairrun-version: 1.4.0`.
- Full mode, default settings, one machine, no `noise:` block, `ubuntu-26.04` (deviation 1), GitHub's free machines. The CPU model is recorded.
- Stacks in this order: Laravel, Rails, Django, Spring Boot, then Express (after M36, which changes setup for Node apps). If Express is measured with a later version, its row says so and it isn't pooled with the rest.

## 3. Picking the apps

3 for each stack. `pick/candidates.sh` finds them; every one it lists stays in `pick/<stack>.tsv` with the reason it was or wasn't taken.

Must have, checked by the script:

- the stack's framework as a dependency, and the stack's language as the repository's main or second language;
- an OSI-approved licence, 200 stars or more, not archived, not a fork;
- 10 or more pull requests by people (not bots) merged in the last 180 days that change more than docs, tests, CI or translations.

Must have, checked by reading the README and the code:

- a web app that people run themselves, with pages in a browser made or served by this repository. No library, framework, plug-in, starter, tutorial or demo;
- its main pages work with free programs on one machine: no paid service, account or key.

Left out: apps already used while building pairrun's support for the stack (`pick/seen.txt`), because it was tuned on them.

The database isn't a reason to leave an app out. It is written down.

Sizes, by GitHub's byte count of the stack's language: small under 500 KB, medium 500 KB to 2 MB, large over 2 MB. In each size, the app with the most stars that passes. If a size has none, the most stars of any size.

An app that pairrun can't set up **stays in the table with the reason** and isn't swapped. "Can't" means: after 12 tries (a try is one start of `pairrun doctor` or a run that ends with an error), there's still no full run with a result.

## 4. For each app, in this order

1. **Untouched:** `init --yes`, then what it wrote as it is; and a run with no `pairrun.yml`. Recorded: works, works with a warning, refuses (with its reason), or fails (where).
2. **Set up by hand:** the smallest change that works. Every change to `init`'s result is listed, with the kind: pairrun should have known, the guide says it, or only the app's people can know.
3. **Three flows,** chosen by this rule: the first page a user gets, the app's main list, one item of that list. With a login if the app needs one. The data is made by the app's own seed if it has one, else by a fixed script; at least 30 rows in the main list when the page shows that many.
4. **A/A runs:** the same commit against itself. 34, 33 and 33 for a stack's three apps, in order of size (the small one gets 34). If an app can't be set up, the others share its runs, so a stack still has 100.
5. **Two plants,** each a patch committed with the expected file and line before it is run: an N+1 (an eager load removed or a query moved into the list's loop, 20 or more extra queries) and a slow handler (work added to one page's handler that takes 50 ms or half of the page's LCP, whichever is more, measured once on the laptop or a GitHub machine). One run each.
6. **10 pull requests:** the newest merged ones by people that change more than docs, tests, CI and translations. Base is the commit before the merge. A pull request whose base doesn't build with our setup is recorded as such and not swapped.

## 5. What counts

- **Valid run:** pairrun gave `pass`, `inconclusive` or `regression`, and both sides built, started and seeded.
- **False ⛔ / false ⚠️:** on an A/A run, any blocking or warning finding.
- **Unsure (❔):** the run's outcome is `inconclusive`.
- **Error run:** everything else, reported apart with its cause. One caused by something outside pairrun and the app (a registry, GitHub) is run again, and both are recorded. An error is never run again quietly.
- **Plant found:** the planted metric has a ⛔ (or ⚠️ if it can only warn). **Right line:** the file and line written down before, or, for the N+1, the line that sends the query.
- **PR finding right:** the diff and the raw numbers explain it, and for a doubtful one a second run shows it again. **Wrong:** nothing in the diff can cause it, or it goes away. **Can't tell** is an allowed answer.
- If more than 10% of a day's runs are error runs, that app is paused until the cause is known.

## 6. Numbers

For each app and stack: valid runs, false ⛔, false ⚠️ (and which checks), ❔, median and 90th percentile of minutes, error runs by cause. Rates have a Wilson 95% interval. A stack's 100 runs come from 3 apps, so the rate for each app is shown next to the pooled one.

## 7. When it stops

After the runs in section 4. No runs are added because of a result.

## 8. Care

Forks only (`pairrun-replay-<app>`), the project's own workflows removed. Nothing is sent to the real projects: no issues, pull requests, comments or stars. At most 8 jobs at a time while M36 is being built, so its checks don't wait. No write-up is published before the user has read it.

## Deviations

1. **23 Dec 2026, before any counted run:** the machine is `ubuntu-26.04`, not `ubuntu-24.04`. The workflow `pairrun init` writes uses `ubuntu-latest`, which is 26.04, so this is what users get. 24.04 has PHP 8.3 and all three Laravel apps need 8.4 or newer. Noticed after starting the untouched step on 24.04; it was started again on 26.04, and the 24.04 results are kept in `results/<app>/untouched-24.04`.
2. **23 Dec 2026, Heimdall's first A/A runs stopped after a few:** the app sent no spans, so pairrun counted no queries, and the setup wasn't the one meant to be measured. Noticed in the first two results (both `pass`). They are kept in `results/heimdall/aa-no-spans` and not counted; all 34 are run again once the setup is right. From here on, an app's A/A runs start only after one trial run shows queries counted.
