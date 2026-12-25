# Restored maximum-outdegree FPT for directed Multipacking

**Internally audited theorem:** If n≥36max(2,d)^k, where d is maximum out-degree, a size-k directed multipacking exists and can be constructed deterministically in polynomial time. This restores the stronger conference FPT theorem withdrawn in the 2021 journal because of an incorrect directed-path lemma; the published maximum-degree theorem and error correction themselves are prior. Gives a graph-order kernel, not polynomial kernel in k+d; no general DAG k-only FPT claim.

[Manuscript](manuscript.md) ([PDF](paper.pdf)) · [audited v1](v1-audited.md) · [director audit](audit-director.md) · [independent audit](audit-worker.md) · [SHA256SUMS](SHA256SUMS).

[Foucaud et al., 2021 Theorem27 footnote3](https://doi.org/10.1007/s00453-021-00828-5). Direct WRS and conventional prior checks provisional. V2 adds direct prior query only; exact proof unchanged. No human peer review or Lean.
