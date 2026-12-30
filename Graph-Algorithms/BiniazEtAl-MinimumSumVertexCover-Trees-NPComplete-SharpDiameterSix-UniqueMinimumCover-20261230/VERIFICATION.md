# Verification and priority

The tree-hardness construction, diameter-five algorithm, and translated unique-cover strengthening were independently cold-audited by the coordinator and a separate mathematical reviewer. The exact frozen scope is the **unweighted** problem (integer positions and unit edge contributions), connected simple trees of diameter six, polynomial time for diameter at most five, and supplied unique ordinary minimum cover supporting at least one optimal sum ordering. No statement about every optimal ordering is needed.

## Reproduce

```sh
node verify.js
```

Deterministic exact diagnostics check:
- 32,680 complete gadget skeleton assignments against the extreme-state normalization, under arbitrary fixed external load vectors.
- 450 X3C instances on universes of size 3, 6, or 9 and all 57,608 associated switch assignments, with the translated thresholds, exact quadratic objective, star tuning, hub offset and exact-cover criterion.
- All 15,727 labelled trees on 3–7 vertices of diameter at most five, comparing the central enumeration algorithm with exhaustive endpoint assignments.

The diagnostic is supplementary; the manuscript proves arbitrary input sizes.

## Source and historical scope

- Biniaz et al., [ISAAC 2026.11](https://doi.org/10.4230/LIPIcs.ISAAC.2026.11), and [arXiv:2609.27117v1](https://arxiv.org/html/2609.27117v1), Section 1, explicitly identify unweighted MSVC complexity on trees as unknown. Their planar hardness and approximation results are antecedents.
- Aute and Panolan, TCS 2025, DOI 10.1016/j.tcs.2024.115032, earlier parameterized results and tree open question.
- Cao, Gai, Liu, Wang, TCS 1049 (2025), 115371, DOI 10.1016/j.tcs.2025.115371, Theorem 1.2: prior general hardness with an optimal first-cover vertex set supplied. The new result strengthens that scope to diameter-six unweighted trees with unique ordinary cover.
- Exact own-repository review verified the Dec28 prior minor-free square-root-exponent packet already covers a different exact running-time theorem and explicitly leaves arbitrary tree complexity open. That earlier result is not repeated here.
- Direct current WRS registry (14,045 entries) exact source and topic yielded no match; historical/current focused searches and own repository screening found no matching unweighted tree hardness or sharp diameter-six classification. Prior local right-degree/endpoint-assignment viewpoint and X3C are credited.
