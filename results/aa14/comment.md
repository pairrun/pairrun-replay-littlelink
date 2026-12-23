<!-- pairrun -->
## pairrun · ❔ 1 inconclusive · ✅ 8 passed

| | Flow · step | Metric | Base | PR | Change | Verdict |
|---|---|---|---|---|---|---|
| ❔ | home | Server CPU | 110 ms | 114 ms | +6% (+7 ms) (−6% … +37%) | Inconclusive |

ℹ️ LCP in "home" rose with run order on base only (τ +0.37), not on PR: likely base's own behaviour, such as something that grows with each run.

ℹ️ FCP in "home" rose with run order on base only (τ +0.37), not on PR: likely base's own behaviour, such as something that grows with each run.

<details><summary>8 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | LCP | +2% (+2 ms) (−5% … +9%) | 11.1% |
| ✅ | home | CLS | ±0.000 (±0.000 … ±0.000) | 0.020 |
| ✅ | home | FCP | +2% (+2 ms) (−5% … +9%) | 11.1% |
| ✅ | home | TTFB | −2% (±0 ms) (−8% … +4%) | 10.0% |
| ✅ | home | Main-thread CPU | ±0% (±0 ms) (−1% … +1%) | 5.0% |
| ✅ | home | Requests in all | 22, unchanged (every run) | any change in every run |
| ✅ | home | Memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
| ✅ | home | Server memory growth | ±0.0 MB/loop (±0.0 … ±0.0); base ±0.0 MB/loop, PR ±0.0 MB/loop | 0.5 MB/loop |
</details>

<details><summary>How this was measured</summary>

30 pairs (checked at 20 and 30: every blocking metric decided), alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 7763 64-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
Base: `6219b7d96de5a9e87f3cde4195be474a6c5a7196` at merge base `6219b7d`; PR: `6219b7d96de5a9e87f3cde4195be474a6c5a7196` at `6219b7d`. Started with plain commands; the side not being measured was paused.
Paired Wilcoxon + Hodges-Lehmann with a bootstrap interval; Holm-corrected for LCP and CLS, Benjamini-Hochberg for the rest.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Memory: "home" looped 6 times in one page (back to its start page through the app's own links), 5 runs per side; after each loop, garbage collection, then the JS heap. Growth per loop is the slope over loops 2–6; it warns when the PR grows more than base, significantly and by at least 0.5 MB per loop, and never blocks.
Server memory: after each of those loops the app's Node processes also collected garbage and reported their heap, compared the same way.
The diagnostic runs also recorded CPU profiles (a sample every 250 µs, browser and Node server). A function counts as slower when both PR runs spent more time in it than both base runs, by at least 5 ms and 20%; it explains a CPU result but never decides one. Those runs record coverage too, which keeps V8 from optimizing, so a function's times there are larger than in the timed runs: compare base's with the PR's.
Took 3 min 13 s · raw samples: `result.json in the pairrun-results artifact`
</details>
