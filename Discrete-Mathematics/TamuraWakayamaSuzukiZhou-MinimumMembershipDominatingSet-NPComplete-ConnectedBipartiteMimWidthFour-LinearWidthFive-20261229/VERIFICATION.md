# Verification

Primary frozen proof 11,553 bytes (connected bipartite, supplied width 5/linear 6) and exact stronger 3,497-byte addendum (saturated clause hub gives width 4/linear 5) both independently cold hard-passed by the research director and prior-review lane. The publication integrates only the strongest proof. Review covered all closed membership counts and both directions, bipartition/connectivity, dense crossing matching bound, four saturated/complete-neighborhood hubs excluded in dense cuts, and grouped block decomposition.

Source primary verified arXiv:2611.13392v1 §1.3 (literal XP mim-width-alone question) and IPEC 2026 DOI10.4230/LIPIcs.IPEC.2026.21. The source's forced-star method and known leafage/asteroidal and w+cap results credited; prior bounded clique-width polynomial work is adjacent, not hardness. Exact own repo and direct WRS source/topic checks yielded no match, and targeted current/historical query yielded source and adjacent work only; bounded priority check not certification of novelty.

`verify.js`: deterministic tiny formulas; exact exhaustive candidate core subset search with provably forced centers chosen and degree-one leaves unnecessary; compare against brute-force SAT. On 12 samples exactly compute maximum induced crossing matchings for each prefix and every subset of each block (superset of grouped branch-tree cuts). 40 formula cases, 3,277,508 core subsets examined, 6,314 exact cut checks, max observed linear and grouped widths 3. These checks are not the universal proof; the width bounds and hardness follow from the mathematical argument.

Two warning-free pdfLaTeX passes; every page visually inspected. No full Lean formalization or external expert endorsement claimed.
