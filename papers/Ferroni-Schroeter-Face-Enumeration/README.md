# Ferroni–Schröter face enumeration: prior answers and restricted strengthenings

**Priority correction, 23 December 2026.** Both original Problems 3.1 and 3.5 have earlier solutions by Zixuan He. [Exact prior-art comparison](PRIORITY-CORRECTION.md). This package is a reviewed reconstruction and collection of separately scoped strengthenings, not two new named solutions. Historical proof PDFs, LaTeX, internal audits and checker outputs are preserved; any older priority wording is superseded.

These are manuscript packages for internal review, not journal submissions. Proofs have passed independent internal mathematical audits; no external peer review or formal Lean proof is claimed.

The source questions are in Luis Ferroni and Benjamin Schröter, *Face enumeration for split matroid polytopes*, Combinatorics, Probability and Computing 34 (2025), 528–544, [DOI](https://doi.org/10.1017/S0963548325000021), [preprint](https://arxiv.org/abs/2310.05487).

- **Problem 3.5 (prior He; restricted extensions):** [Zixuan He, *Equal ordinary face vectors and different flag vectors for connected split matroid base polytopes*, 5 December 2026, WRS-P003485-v2](https://worldresearchstate.com/research/papers/WRS-P003485/v/2/) ([DOI](https://doi.org/10.5281/zenodo.24873560)), Theorem 2, already proves arbitrarily long identical initial face coefficients with different full vectors for connected simple rank-three split matroids of the same size. The present package gives a distinct connected graphic construction for any number of different vectors sharing prescribed initial and final segments, and a fixed-rank-three construction with explicit simple, cosimple, connected real-representable hypotheses, specified first distinguishing index and matching final segment. The graphic/suffix/multiplicity and quantitative refinements are the scoped extensions; priority remains provisional, especially where the earlier rank-three construction could imply additional properties.
- **Problem 3.1 (independent rediscovery):** [Zixuan He, *Face and flag enumeration for split matroid independence polytopes*, 8 December 2026, WRS-P004375-v1](https://worldresearchstate.com/research/papers/WRS-P004375/v/1/) ([DOI](https://doi.org/10.5281/zenodo.24958899)), Theorem 2, already gives the connected split independence-polytope face polynomial and direct-sum extension by the same base-facet and below-rank cut mechanism. Its Theorem 4 also proves stronger flag/CD-index results. The present binomial formula is retained as an internally reviewed reconstruction, with an independent seven-case exact face-enumeration checker, not a new solution.

Compile each TeX file independently with `pdflatex` twice. Run `node check-split-independence.js` to replay seven exact checks. Individual receipts accompany the proof sources; integrated formatting not an external mathematical review.


- [Integrated Problem 3.5 paper](Problem-3-5-Face-Vector-Reconstruction.pdf) · [TeX](Problem-3-5-Face-Vector-Reconstruction.tex)
- [Problem 3.1 paper](Problem-3-1-Split-Independence-Face-Formula.pdf) · [TeX](Problem-3-1-Split-Independence-Face-Formula.tex)
- [Independent integration audit](integrated-cold-audit.md) and [independent checker replay](independent-root-replay.txt).
