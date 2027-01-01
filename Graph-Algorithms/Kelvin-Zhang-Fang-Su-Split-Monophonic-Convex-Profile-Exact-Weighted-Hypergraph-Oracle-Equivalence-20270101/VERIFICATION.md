# Verification

The mathematical argument has two independent checks: a full reconstruction and primary-source review by the coordinating mathematical reviewer, and a separate cold reconstruction by another reviewer of both the arbitrary-designation nonnegative reduction and signed exact-only extension. The latter checked the case cover, exact count repair, clone reduction, current conditional hardness statement, completeness thresholds, bit complexity and feasibility.

Finite diagnostics (not a substitute for proof) actually returned:

```
PASS: 559240 convexity sets, 9362 random full arbitrary-designation weighted profiles
PASS: 378 reverse reduction instances; 41136 exact-count candidate sets
PASS: 160 signed profiles; 921 token oracles; 58363 candidate token sets
```

All three outputs are in checker-output.txt. The first diagnostic compares induced-path convexity against the split decomposition and the count-preserving forward reduction. The second compares the direct hypergraph optimum to the total-cardinality split construction. The third tests signed token completion, exact thresholds and feasibility.

The source version is arXiv:2612.22162v1. The approximation assumption and hardness transfer use arXiv:1611.05991v3, Hypothesis 3, Lemma 4, Theorem 1 and Appendix B, not an unqualified assertion of the older ETH statement. Earlier split antimatroid and unconstrained graph-convexity results are distinguished explicitly.

A rolling recent and older prior screen, current canonical category review, and exact full-text registry search found no identical count-constrained oracle equivalence. This is a scoped search result, not proof of absolute priority. The manuscript does not claim the earlier convexity characterization or the general chordal dynamic program as original.

Exact final 29,759-byte TeX passed independent full mathematical fidelity, including signed-only and updated conditional assumption. Rendering changes only item marker glyph, paragraph phrasing and line spacing. Independent coordinator replay independently executed the exact checker and compared raw stdout byte-for-byte against checker-output.txt, EXIT 0. SHA256 checker 154ee60771be2e301b8e4f56597c46ef92b72dd98c4d8f2504e3d7480c563602, output 82dc47421b311307b8f96deca5fe1cd010796ecac26d1b4ea14ec5724e97f39a. Two pdfLaTeX builds passed, no final warnings; all nine pages visually reviewed. TeX SHA256 46227ab70cbd83de0db17491d32b4f119208a11959aff65fa9b09f035ad418da; PDF SHA256 a2a2c603827cf69865c522740774858ff796b7360707be961d90954852bc8a20.
