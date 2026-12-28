# Research handoff · 28 December 2026

[Theorems](README.md) · [Editable paper](paper.tex) · [Audit trail](reviews/README.md) · [Full three-test problem](../HANDOFF.md)

## Scalar targets and structured projections

Write $r=m-1$. Pull back the shifted tests by the concatenation of two possibly nonorthogonal frames. For opposite distinct readings this frame is injective, and the first shifted matrix is positive on one summand. Hence every zero plane is a graph. Completing the square and inverting the construction gives equivalence with filling the image of the operator ball by isometries. The first upper bound eliminates all but one mixed matrix and uses two forms. The other comes from an extreme contraction of fixed image. When the dimensions tie, the strict part has one column and rotation gives a singular last system. [Lean](formal/README.md) includes the compactness step. The rejected differential proof has the wrong sign on an image dimension. See [the countercheck](reviews/star-variance.md).

For the lower examples write $p=K-r(d-1)$ and $s=\min(d-1,p)$ when $p>0$. Pin $d-1$ columns by an exposed functional. After imposing the mixed equations, the remaining column is in $\mathbb F^p$. Orthogonality to the pinned frame kills its first $s$ components. Only real parts are available to kill the remaining $p-s$ coordinates. The two independent budgets are $p\le r-1$ and $\beta(p-s)\le r-1$, exactly the strict inequalities below the two upper bounds. See [the slot construction](lower.tex). For the scalar example the missing isometric image persists for a sufficiently small inward radial shrink by compactness.

## Next questions

1. For arbitrary matrix targets the current sufficient rank is $N_{\mathbb F}(m,d)$, while $N_{\mathbb F}(m-1,d)$ is necessary by the scalar examples when $m\ge2$. The gap arises because the spanning-frame proof fixes the right block to $\sqrt t I$. Try varying this block along with the top block. A lower example must obstruct even singular choices.
2. For triples the [sphere theorem](holes.tex) and the proposed [sharp three-test result](../README.md) bracket the least dimension guaranteeing star-shapedness at every larger size between $4d-1$ and $8d-3$. The sharp rank for **every** center does not constrain the rank of a favorably chosen one. Examine the visibility cones from exposed Radon points in the diagonal problem for a possible lower bound.
3. The sphere theorem prevents using generic acyclicity of the full range in the [distinguished-line induction](../depth-lemma.tex). Look for a smaller closed family of possible readings with vanishing cohomology in the necessary degrees. Nonzero degree two alone is compatible with the weaker criterion there.

The priority comparisons are targeted, with sources and limitations in the [reports](reviews/README.md). Follow the repository's AGENTS.md for continuation. Refresh main, preserve concurrent work and publish only the intended mathematics.
