<!-- pairrun -->
## pairrun · ⛔ 1 regression · ⚠️ 2 warnings · ✅ 6 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ⛔ | home | LCP | 104 ms | 158 ms | +50% (+52 ms) (+42% … +59%) | Regression |
| ⚠️ | home | FCP | 104 ms | 158 ms | +50% (+52 ms) (+42% … +59%) | Slower |
| ⚠️ | home | TTFB | 14 ms | 71 ms | +446% (+60 ms) (+402% … +499%) | Slower |

🖼️ **home:** LCP element `div.container > div.row > div.column > img.avatar` · `/icons/github.svg` (base: `div.container > div.row > div.column > img.avatar` · `/icons/github.svg`)

ℹ️ Environment drift: TTFB in "home" fell with run order on both sides (τ −0.64 base, −0.78 PR). Pairing cancels drift both sides share, but the machine wasn't steady.

<details><summary>6 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | Main-thread CPU | −1% (−1 ms) (−2% … ±0%) | 5.0% |
| ✅ | home | Server CPU | −1% (−2 ms) (−10% … +21%) | 24.1% |
| ✅ | home | Requests in all | 22, unchanged (every run) | any change in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
| ✅ | home | Server memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>Screenshots of the slower flows</summary>

In the results folder, next to result.json:

- home · open: base `diagnostics/home-base-42.step-1.png`, PR `diagnostics/home-pr-43.step-1.png`
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
All flows ran: there's no flow coverage for this merge base yet (the warm workflow on the default branch records it).
Base: `6219b7d96de5a9e87f3cde4195be474a6c5a7196` at merge base `6219b7d`; PR: `8c496130015272789bcbca9f1e739b973896b117` at `8c49613`. Started with plain commands; the side not being measured was paused.
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
Server memory: after each of those loops the app's Node processes also collected garbage and reported their heap, compared the same way.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Took 2 min 54 s · raw samples: `result.json in the pairrun-results artifact`
</details>
