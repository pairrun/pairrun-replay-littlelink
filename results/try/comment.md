<!-- pairrun -->
## pairrun (quick) · ✅ 1 passed

**Quick mode: counts only, timing not measured.** Requests and errors were counted; page speed needs a full run.

<details><summary>1 passed · smallest change this run could catch</summary>

| | Flow · step | Metric | Change | Could catch |
|---|---|---|---|---|
| ✅ | home | Requests in all | 22, unchanged (every run) | any change in every run |
</details>

<details><summary>How this was measured</summary>

3 runs per side, alternating (base, PR, PR, base…) on one machine (GitHub-hosted, 4 vCPUs, AMD EPYC 9V45 96-Core Processor), one warm-up per side thrown away, fresh browser context every run. Browser: chromium 161.0.8219.4.
Base: `6219b7d96de5a9e87f3cde4195be474a6c5a7196` at merge base `6219b7d`; PR: `6219b7d96de5a9e87f3cde4195be474a6c5a7196` at `6219b7d`. Started with plain commands; the side not being measured was paused.
Requests and errors are exact counts per flow step (each step waits until the network is quiet). A finding is reported only if it shows in every PR run and in no base run; a new error, in at least half of the PR runs and no base run.
Took 1 min 11 s · raw samples: `result.json in the pairrun-results artifact`
</details>
