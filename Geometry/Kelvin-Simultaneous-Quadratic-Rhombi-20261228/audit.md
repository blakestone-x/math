# Verification and prior-art record — 28 December 2026

**Internal mathematical verification:** two independent workers began with the theorem statement and consulted the primary incidence and spread-independent-set sources before reading the proposed proof. Both reconstructed the whole argument and then compared it with the final proof.

## Independent reconstruction 1 — PASS
Different conic parametrization: after fixing completions (v,w), put (a=(v+w)/2), (d=(v-w)/2), (x=a-c). The two rhombus constraints become (Q_i(x)=Q_i(d)) and (Q_j(x-d)=Q_j(d)). Distinct centers and nonsingular homogeneous matrices give no common conic component; Bézout yields at most four candidates. Reconstructed trimming, degree codegrees, and Guo–Warnke assumptions using $f=n^{\varepsilon/4}$ rather than $n^{\varepsilon/6}$; both work. All constants uniform, and final thinning only uses first moments.

## Independent reconstruction 2 — PASS
Relabeled the triple by (v+a=b+c), (w+b=a+c), deriving (c=(v+w)/2), (d=(w-v)/2), and two ellipses for (b) centered at (v,c). Verified unique labeling, no missing multiplicities, all rich-line and ellipse bounds, uniform asymptotic estimates for $f=n^{\varepsilon/6}$, and finite-small-(n) treatment. Rechecked the exact Guo–Warnke common-triple definition and all hypotheses, not merely ordinary codegrees. The source theorem's probability estimate applies because each bad edge is independent in the good 4-uniform hypergraph.

## Exact finite computation
`python -B check.py` executed with Python 3.12.16, deterministic seed. It enumerates the 18,424 triples of the 49 integer points in $[-3,3]^2$, using 37 distinct positive-definite integer forms. It verifies every triple has at most three completions and every fixed ordered pair of forms and completion points has at most four shared triples.
Actual counts: 2,159 union edges; 13,128 completion-pair/metric keys; maximum fixed-pair/forms count 2; maximum union common-triple count 16. Edge-set digest `af889c2df11ebe144c3dfb0e3df6d9621199748e512a6cb9c71c29d8e32d6e73`. This is supplementary finite evidence only, not the proof.

## Prior art and limits
The [primary Euclidean paper](https://arxiv.org/html/2606.05841v1), 4 June 2026, asks the removal of a rich-line condition for one metric in §5. The [repository Euclidean proof](../Clemen-Fuhrer-RocheNewton-Geometric-Sidon-Rhombus-Free-All-Planar-20261228/README.md) and its previous exact geometric incidence checks are credited; the current theorem is not that original named question. The [Guo–Warnke original manuscript](https://heguo.site/files/papers/ISET.pdf), 5 June 2025, provides Theorems 2 and 5. Two scoped searches spanning the current public repo, arXiv, proof registries and variant phrases for simultaneous metrics and quadratic forms found no matching extension. Search-index freshness is limited, so novelty remains provisional. No external acceptance or exhaustive priority assertion. No whole-proof Lean verification. The LaTeX source is provided; compiler format/cache initialization failed in the available environment, so no PDF is asserted.
