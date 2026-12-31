# Verification and priority record

## Proof scope
- Exact Poisson correction and independent Gaussian/Poisson joint limit, with all polynomial moments, for fixed 0<c≤e. The convergence includes giant-component and critical cases.
- Explicit all-c stochastic sandwich from local stable-zero and stable-one certificates; no exact c>e law claimed.
- Moving c_n→c∈(0,e] extension for correction law and moments only, not unconditional moving-parameter Gaussian claim.

## Analytic audit
Root independently reconstructed the proof and reported PASS. A fresh independent cold audit also passed, independently reconstructing the joint limit, stable certificate bounds, all moments and moving-parameter scope, and replaying the complete six-vertex checker. No external expert review or proof-assistant certification claimed.

## Exact executable evidence
Author raw checker: `verify.js`. Run with Node.js; no dependencies. Exhaustive labeled six-vertex replay:
- 32,768 graphs;
- 196,608 exact vertex deletion recursions;
- 20,940 exact triangle costs in stable deletion configurations;
- 3,210 complete correction identities, 700 contributing units;
- 14,130 full deterministic sandwich checks, including 8,100 ambiguous boundary configurations.
All passed. Earlier raw `kelvin-guo-wang-poisson-matching-correction-author-exhaustive-six-vertex-checker-20261231.js` is a subset diagnostic. All probabilistic conclusions rely on the analytic proof, not finite extrapolation.

## Prior art and timestamps
- [Guo–Wang, arXiv:2612.48642v1](https://arxiv.org/abs/2612.48642), submitted 30 Dec 2026; latest version directly verified 31 Dec. Source Section 6.3 lines 588–613 proves tight matching error, isolated triangle lower bound, equality of the colouring parameters w.h.p., and Gaussian transfer. No exact correction distribution stated there.
- Surya–Warnke, arXiv:2201.00906v2, EJC 31 (2024) P1.44, earlier matching approximation.
- [Glasgow–Kwan–Sah–Sawhney, JLMS e70101, Theorem 1.2](https://doi.org/10.1112/jlms.70101), direct full-text checked 31 Dec, matching CLT and variance Θ(n) for fixed c, including c=e.
- Bordenave–Lelarge–Salez, arXiv:1102.0712, zero-temperature matching recursions and local-tree distributions.
- Karp–Sipser (1981), Aronson–Frieze–Pittel (1998), critical threshold e.
- [Kozik–Micek–Zhu, arXiv:1111.5458v2, Theorem 7](https://arxiv.org/pdf/1111.5458v2), direct PDF checked, online Ohba theorem for independence number at most 3 and n≤2χ.
- Yan, arXiv:2405.13914v2 and 2609.12700v2, higher clique windows and dense graph fluctuation laws; no exact matching-window correction claim.

Rolling 90-day and older searches used the exact source ID/title, matching-window triangle Poisson correction, sparse matching deletion/cavity and dense graph colouring. Direct ProofXiv 69-paper/449-line list searched Guo, paint number, matching window (no matching text). WRS public library was accessible and listed 14,045 papers; its direct search/query and full JSON index endpoints were inaccessible through the web tool, so this is **not negative evidence** of absence. Indexed WRS searches did not reveal a match. Exact latest canonical source-ID search was zero at selection and at follow-up 09:24 UTC (observed canonical revision e18788a67d51011db268e3bbec394f77d6749c6f); broad queries returned unrelated results. Recheck main and latest source before publication. Priority remains provisional.