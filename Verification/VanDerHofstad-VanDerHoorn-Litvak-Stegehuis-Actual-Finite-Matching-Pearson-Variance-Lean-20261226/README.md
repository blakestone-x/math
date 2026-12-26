# Actual finite matching and Pearson variance identities in Lean

Two modules formalize finite stub marks, involutive matchings, row-centered rank-one Frobenius sums, the exact doubled-loop statistic and conditional matching mean and variance identities. The uniform probability moment premises remain hypotheses; this is not a formal proof of their combinatorial counting, the asymptotic Pearson CLT, or the erased-edge theorem.

- [Rank-one algebra](CMRankOne.lean) · [Finite matching](CMMatching.lean) · [Importer checks](Check.lean)
- [Pinned build](build.sh) · [Actual root build receipt](root-build.txt) · [Independent semantic and importer audit](independent-audit.md)

Local exact-source build and independent imported-object replay passed, with 44 combined check/axiom reports in each run and only standard axioms. Public clean-checkout CI has not been independently replayed.
