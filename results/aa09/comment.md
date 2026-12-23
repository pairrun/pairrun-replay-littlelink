<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 8 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | TTFB | 10 ms | 10 ms | +3% (±0 ms) (−4% … +11%) | Inconclusive |

ℹ️ LCP in "home" rose with run order on PR only (τ +0.51), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ FCP in "home" rose with run order on PR only (τ +0.51), not on base: likely PR's own behaviour, such as something that grows with each run.

ℹ️ TTFB in "home" fell with run order on PR only (τ −0.44), not on base: likely PR's own behaviour, such as something that grows with each run.

<details><summary>8 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +5% (+4 ms) (−4% … +14%) | 13.9% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +5% (+4 ms) (−4% … +14%) | 13.9% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−2% … +1%) | 5.0% |
| ✅ | home | Server CPU | +2% (+2 ms) (−10% … +24%) | 32.4% |
| ✅ | home | Requests in all | 22, unchanged (every run) | any change in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
| ✅ | home | Server memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

20 pairs (checked at 20: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V74 80-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
Base: `6219b7d96de5a9e87f3cde4195be474a6c5a7196` at merge base `6219b7d`; PR: `6219b7d96de5a9e87f3cde4195be474a6c5a7196` at `6219b7d`. Started with plain commands; the side not being measured was paused.
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
Server memory: after each of those loops the app's Node processes also collected garbage and reported their heap, compared the same way.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Took 2 min 46 s · raw samples: `result.json in the pairrun-results artifact`
</details>
