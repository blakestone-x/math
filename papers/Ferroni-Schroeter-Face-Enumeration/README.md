# Two answers to Ferroni–Schröter's face enumeration questions

These are manuscript packages for internal review, not journal submissions. Proofs have passed independent internal mathematical audits; no external peer review or formal Lean proof is claimed.

The source questions are in Luis Ferroni and Benjamin Schröter, *Face enumeration for split matroid polytopes*, Combinatorics, Probability and Computing 34 (2025), 528–544, [DOI](https://doi.org/10.1017/S0963548325000021), [preprint](https://arxiv.org/abs/2310.05487).

- **Problem 3.5:** No fixed number of initial face entries reconstructs the full face vector, including same rank/size connected graphic examples; fixed rank three among simple cosimple connected real-representable examples; exact first distinguishing index, arbitrary matching final segment. The integrated paper combines the three audited arguments without substantive mathematical changes.
- **Problem 3.1:** Exact binomial-sum face polynomial for independence polytopes of connected split matroids, using the existing base-face formula; extends via direct sums. The accompanying checker independently deduplicates all face vertex sets and computes exact integral affine rank for seven small cases.

Compile each TeX file independently with `pdflatex` twice. Run `node check-split-independence.js` to replay seven exact checks. Individual receipts accompany the proof sources; integrated formatting not an external mathematical review.


- [Integrated Problem 3.5 paper](Problem-3-5-Face-Vector-Reconstruction.pdf) · [TeX](Problem-3-5-Face-Vector-Reconstruction.tex)
- [Problem 3.1 paper](Problem-3-1-Split-Independence-Face-Formula.pdf) · [TeX](Problem-3-1-Split-Independence-Face-Formula.tex)
- [Independent integration audit](integrated-cold-audit.md) and [independent checker replay](independent-root-replay.txt).
