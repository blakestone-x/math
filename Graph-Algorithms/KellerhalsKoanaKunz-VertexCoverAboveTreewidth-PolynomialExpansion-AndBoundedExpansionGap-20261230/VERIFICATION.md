# Verification

The mathematical proof was independently reconstructed and checked by two research reviewers. The checks include the shallow-star contraction count, clique-neighborhood compression, treedepth anchor-chain lift, separator recursion, parameter transfer even on NO instances, Nemhauser–Trotter reduction, and the dyadic expectation/conditional-expectation argument.

Two exact implementation diagnostics supplement, rather than replace, the arguments:

- `python verify.py`: 3,000 random elimination forests, 10,569 low-neighborhood representatives, 2,267 high vertices, 33,089 edges. All anchor-lift checks pass.
- `python verify-gap.py`: 500 random cover instances, 3,658 conflict edges, 758 high outsiders, total separator savings 1,031. Exact rational conditional-expectation checks pass.

The included logs record the deterministic runs. The six-page PDF was compiled twice and visually inspected.

## Source and priority

The target is Kellerhals, Koana and Kunz, *Vertex Cover and Feedback Vertex Set Above and Below Structural Guarantees*, IPEC 2022, DOI [10.4230/LIPIcs.IPEC.2022.19](https://doi.org/10.4230/LIPIcs.IPEC.2022.19), especially the concluding discussion of Vertex Cover above treewidth. The ordinary input and target-budget parameter are distinguished from the actual optimum gap throughout.

The manuscript credits the classical minor-free grid-minor theorem, neighborhood-complexity theorem for bounded expansion, separator characterization of polynomial expansion, Nemhauser–Trotter kernel, and Korhonen treewidth approximation, as well as prior VC-parameter exact width algorithms. In particular, the fixed-minor-free corollary does not require the new proof.

A direct source/topic search of the contemporary 14,045-entry WRS registry, the existing research repository, and targeted historical/current indexed literature found no matching broader separator-class theorem or actual-gap result. This is a bounded priority check, not an exhaustive literature guarantee.
