# Linear stability of the regular-graph path partition bound

**Scope:** quantitative refinement of Liu–Gao arXiv:2612.43774v1 (Dec 27, 2026), Theorem 1.1 and Corollary 1.2. They already solve Magnant–Martin and characterize exact equality. For finite simple d-regular G with n vertices, minimum vertex-disjoint path partition count μ, Q actual connected components K_{d+1}, and D=n−(d+1)μ≥0, this manuscript proves
$n-(d+1)Q\le [1+(d+1)(d^2+11d/2+1)/2]D\le(d+1)^3D.$
for d≥2. Degree 0,1 trivial. The proof retains the discarded nonnegative slack in the source rotation proof; zero-slack two-end stages extract isolated clique components, while one-end stages strictly deplete the frontier. No new regular conjecture proof, near-regular conjecture resolution, sharp degree dependence, or polynomial-time solution of minimum path partition. Prior low-degree stronger bounds credited.

**Verification:** two independent analytic internal reviews PASS, including exact source assumptions, all endpoint cases and coefficient. Supplementary checker: 275 graphs, 292 exact slack identities, 131,130 legal rotation attempts, 22,590 reachable states, 29 uncharged two-end clique stages and 263 charged high stages, 275 stability comparisons. No sampled zero-slack one-end or low stages (proved analytically). Not formal Lean or external peer review.

- Primary: https://arxiv.org/html/2612.43774v1
- Standalone manuscript: [manuscript.tex](manuscript.tex) and [manuscript.pdf](manuscript.pdf)
- [Independent audit 1](audit-1.md), [independent audit 2](audit-2.md)
- Exact checker: checker.js, run with Node.js using `node checker.js`.

