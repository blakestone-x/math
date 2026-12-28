# Research handoff · 28 December 2026

[Theorems](README.md) · [Editable paper](paper.tex) · [Audit trail](reviews/README.md) · [Full three-test problem](../HANDOFF.md)

## Scalar targets and structured projections

Write $r=m-1$. Pull back the shifted tests by the concatenation of two possibly nonorthogonal frames. For opposite distinct readings this frame is injective, and the first shifted matrix is positive on one summand. Hence every zero plane is a graph. Completing the square and inverting the construction gives equivalence with filling the image of the operator ball by isometries. The first upper bound eliminates all but one mixed matrix and uses two forms. The other comes from an extreme contraction of fixed image. When the dimensions tie, the strict part has one column and rotation gives a singular last system. [Lean](formal/README.md) includes the compactness step. The rejected differential proof has the wrong sign on an image dimension. See [the countercheck](reviews/star-variance.md).

For the lower examples write $p=K-r(d-1)$ and $s=\min(d-1,p)$ when $p>0$. Pin $d-1$ columns by an exposed functional. After imposing the mixed equations, the remaining column is in $\mathbb F^p$. Orthogonality to the pinned frame kills its first $s$ components. Only real parts are available to kill the remaining $p-s$ coordinates. The two independent budgets are $p\le r-1$ and $\beta(p-s)\le r-1$, exactly the strict inequalities below the two upper bounds. See [the slot construction](lower.tex). For the scalar example the missing isometric image persists for a sufficiently small inward radial shrink by compactness.

## Matrix endpoints

For $m\ge3$ complex Hermitian tests and $d\ge2$, the full matrix threshold is $N_\mathbb C(m,d)$. The graph proof with $m$ tests gives sufficiency. For necessity read [matrix-sharp.tex](matrix-sharp.tex). In the base cases $d\le m$ the variable right block $J$ need not be unitary or bounded. The last test is negative definite at the proposed target and zero on the large frame, so $J$ exists. Use $R=HJH^{-1}$, $\rho=R_{vv}$. The corrected estimate is
$$
 \mathcal R(R)+\|Z_S\|_F^2+\operatorname{Tr}\Omega=2hc^2,\qquad
 \mathcal R(R)\ge\eta c^{-4}\|R-\rho I\|_F^2.
$$
The **negative** signs of the nonzero $B$ coefficients in the paper are essential. Compare the last diagonal and the mixed equations to get $|\rho|^2-1=O(c^3)$. All components of the last column of $Z$ now tend to zero despite its squared length tending to one. Excluding arbitrary positive semidefinite corrections $W$ to the last test allows enlargement from $d=m$ by $\ell$ output columns and $m\ell$ zero columns. Kill the added bottom row block by a graph at finite scaling before passing to the limit. Ignoring the limiting correction would invalidate this step.

The unresolved case here is **two complex tests**. The [diagonal obstruction](two.tex) leaves $2d-1\le K\le2d$. In the two-line class through the center $K=2d-1$ suffices. At $K=2d-2$ both positive parts have rank $d-1$. Singularity of the first compressed positive part forces the final column entirely to the second support. Its target then makes the second compressed positive part invertible, a contradiction throughout the open segment. The following are concrete next operations.

1. At $d=2,K=3$ the unpaired block in the displayed estimate has determinant of the wrong sign for small $c$. Try classifying the extra gauge in the nullspace of its limiting quadratic form. A lower construction excluding all $W\ge0$ in this single case would extend to every $d$.
2. In the opposite direction, compress to the span of the two frames. At $K=2d-1$ a zero compression forces $\operatorname{rank}(A_1+i A_2)\le2d$. In generic ambient dimension $3d-1$ this leaves nullity $d-1$, one short of the [degree theorem](degree.tex). Try completing the remaining column by a separate scalar rotation. Compare the [spanning](span.tex) and [unused-coordinate](unused.tex) tests before seeking a counterexample.
3. The lower examples for arbitrary endpoints do not settle thresholds with a prescribed repeated-block structure. Keep these questions separate.

## Ambient dimension

The [cyclic obstruction](size.tex) and the rank theorem give the leading coefficient $m^2-1$ uniformly. For triples the first unresolved size is $8d-7$. Enlarging the same zero block cannot work by the injectivity count at the end of the proof. At rank two, try four inconsistent local normals on nine diagonal labels. One must exclude at least three labels. The [conic construction](conic.tex) does so, but combining one such normal with three triangle normals imposes the [pair and chord constraints](reviews/pr-star-cone.md). Start with the crossing pair containing the distinguished even ray and enforce the unique negative value of the auxiliary form. A second approach is to use two conic normals. A uniform count of at most $2d-2$ negative eigenvalues at a regular minimum is false by [local.tex](local.tex).

The sphere theorem prevents using generic acyclicity of the full range in the [distinguished-line induction](../depth-lemma.tex). Look for a smaller closed family of possible readings with vanishing cohomology in the necessary degrees. Nonzero degree two alone is compatible with the weaker criterion there.

The priority comparisons are targeted, with sources and limitations in the [reports](reviews/README.md). Follow the repository's AGENTS.md for continuation. Refresh main, preserve concurrent work and publish only the intended mathematics.

## Two-test continuation after the determinant test

Read [determinant.tex](determinant.tex), [the independent calculation](reviews/an-det.md) and [the support calculation](reviews/va-mat-kkt.md). To prove sufficiency of $2d-1$ by approximation it is enough to treat independent frames and generic mixed matrices. For small ambient dimension use the following direct reduction. A nonzero real combination with mixed rank at most $d-1$ is already sufficient. Restrict the zero frame to the orthogonal complement of that mixed image. The one-test lift for the other test costs $d$ columns there, and all added terms for the first combination vanish. When the ambient size is less than $3d-1$ every mixed rank is at most $n-K<d$.

The full mixed case has an initial interval in the matricial range. Choosing a transverse zero frame uses a matrix $N$ with $Nu_2=-u_1$ and spectrum $\{i\}$. Searching for examples that miss *all* small positive multiples in this regime therefore cannot work. At a missing multiplier, minimizing $|\det J|$ gives a rank-one defect and two real two-by-two congruences $T_i$. The quadratic form $aa^T-\sum a_iT_i$ with $a=T_1 e_1+T_2 e_2$ is nonnegative. A definite pencil also gives the reversed sign at a maximum.

**Next operation.** For an independent definite pair at $d=2$, reduce the two target forms by real recombination to the positive rank-one boundary rays. Track the two extremizers *in the same feasible set* as the multiplier varies. Both have $(T_1)_{11}(T_2)_{22}\le(T_1)_{22}(T_2)_{11}$, while both real off-diagonal entries must reverse sign between the extrema. The signs by themselves are consistent, as the [audit](reviews/an-det.md) demonstrates. Keep the mixed Gram constraints and rank-one defect. The local variation in the proof extends over a connected component of the quadratic surface until either the defect vanishes or an extremal inequality fails. A contradiction in either form gives an isometry.

A failed route was to vary the second target by a multiple of the first at a special support functional and differentiate the support there. The locus of potentially nondifferentiable functionals moves with this same perturbation. Including the derivative of the functional cancels the proposed extra constraint. No uniqueness of the maximizing frame has been proved.
