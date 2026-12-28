# Full local occupation fluctuation phase diagram for first-passage resetting gas

Source: Biroli–Majumdar–Schehr, [*First-passage resetting gas*](https://arxiv.org/abs/2512.00440v2), EPL 153 (2026). A source-specific extension of classical renewal-reward theory, not resolution of a named conjecture. Two independent cold mathematical audits plus director reconstruction; priority provisional; no peer review or Lean claim.

The mathematical result identifies the limiting errors in time-averaged local measurements in every integer particle-number regime. A single heavy renewal-count mode drives the largest fluctuations when N=1,2,3,4. Removing the expected reward per completed cycle times actual count exposes a smaller Gaussian reward fluctuation. For N=1 its Brownian driver is independent of the inverse-stable clock, but the evaluated reward is not independent of the count.

| Particle count | Count fluctuations | Count-corrected reward |
|---|---|---|
| 1 | inverse 1/2-stable, t^(1/2) | t^(1/4), Brownian evaluated at inverse clock |
| 2 | critical 1-stable correction of order t/log²t, exact truncated-mean centering | sqrt(t/log t), independent Brownian |
| 3 | centered 3/2-stable, t^(2/3) | sqrt(t), independent Brownian |
| 4 | sqrt(t log t), Gaussian | sqrt(t), independent Brownian |
| ≥5 | sqrt(t), Gaussian | sqrt(t), generally correlated Gaussian |

- [N ≥ 3 stationary proof](Stationary.md) · [N = 1,2 null-recurrent proof](Null-Recurrent.md)
- [Independent audit](Audit-Prior.md) · [Director audit](Audit-Director.md). Other independent audit is appended to each proof.

Exact constants and hypothesis: bounded Borel observables controlled by one-coordinate bounded-support functions, independent Brownian coordinates with collective first-passage resets, finite-dimensional time laws. No stationary law for N≤2; no unrestricted path-topology or nonlocal-observable claim. Classical domains of attraction, inverse renewal, Kac moment formula, Glynn–Whitt and cited one-time critical laws are prior.

**Earlier repository scope:** our [December 26 critical-aging and stationary-heavy-tail paper](../Biroli-Majumdar-Schehr-First-Passage-Resetting-Gas-Critical-Aging-Stationary-HeavyTails-20261226/main.md) already proves the N=1 leading count/path limit and the N=2 leading count asymptotic (plus one- and two-time marked aging and stationary laws); the [dynamic companion](../Biroli-Majumdar-Schehr-First-Passage-Resetting-Gas-Critical-Aging-Stationary-HeavyTails-20261226/dynamic.md) treats large-N dynamics. Those results are not counted anew. Here the distinct additions are the joint count-corrected local reward laws at the smaller fluctuation scale, the critical N=2 second-order stable correction, and the N≥3 all-N local occupation decomposition.
