# Verification record

The exact threshold theorem, support-class structural proof, half-integrality, explicit even-spectrum construction, odd-majority rounding, critical spectrum algorithm, and connected balanced fixed-size complexity dichotomy were independently reconstructed by internal mathematical reviewers. Each proof was checked analytically; no finite diagnostic substitutes for the universal argument. No Lean or Mathlib compilation was performed. External expert review and comprehensive novelty remain outstanding.

## Reproducible diagnostics (Node.js)

All three scripts were actually rerun from their frozen source on December 30, 2026. Assertions passed, and counts matched the earlier records.

1. `node parity-example-checker.js`: author checker, 13 cases (k = 2, …, 14). Enumerated every actual multipartite clique by depth-first search, tested exact degree, balance, connectivity and incidence. Totals: 2,600 vertices, 208 cliques, 4,173 DFS states, 2,600 incidence rows and 199,329 integer weight assignments (15,333 per case, t=0 through 8). Exactly one feasible assignment at each even t and none at odd t in every fixture.
2. `node parity-example-independent-checker.js`: separate independent algorithm, same 13 mathematical fixtures (not additional distinct graphs). 2,600 vertices, 57,252 edges, 3,939 DFS states, 208 actual cliques, 2,600 incidence rows, 234 unique pair constraints, 13 connected nonbipartite constraint components. Exact algebra forces equality to t/2 for every t; bounded integer seed propagation additionally tested 1,989 seeds for t=0 through 16, with 117 feasible and zero mismatches. 
3. `node connected-splitter-checker.js`: author checker for connected triangle splitter refinement. 262 deterministic and seeded input fixtures, including 161 uncovered-input rejections. 101 triangle-covered outputs, 149 added bridges, 24,771 vertices, 18,324 actual triangles. 98 yes and 3 no instances, all exact input/output factor comparisons matched; balance, connection, degree cap and precise triangle enumeration passed.

The two parity diagnostics independently rebuild the explicit example, not the universal lower-bound theorem. The third diagnostic tests the bridge refinement, not every fixed-size NP-hardness reduction. The latter statements are proved deductively in the manuscript. Earlier canonical splitters and all-monoid realizations have their own verification records; no duplicate counts are combined here.

## Publication-time overlap check
Canonical main at 1ead670973cdf4a949d0901cd5889461877dd15d was inspected by exact path and latest changed-file comparison. It contains the earlier cap-six and cap-four manuscripts and all-spectrum construction, which are credited; the cap-four manuscript explicitly leaves this last one-degree gap open. No exact matching full threshold, critical spectrum or connected fixed-r dichotomy was found. Targeted recent/older source and formalization-registry searches located the original Magyar–Martin counterexample and the exact 2015 balanced tripartite hardness starting result; no identical present theorem surfaced. This is a bounded screen, not proof of priority.

PDF SHA-256: 7cdd514a531b576ed90aea55215fb11bba610cc0b6afd496ef851c6fee384947
TeX SHA-256: c74ad3b90f51e1ee1cc38133b9a41fc68b6d2e5a64c998c8efedf9f5da83a3bb
