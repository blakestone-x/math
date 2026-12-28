# Sharp star centers and convex images of isometries

**28 December 2026 · Proposed results for specialist review**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Research handoff](HANDOFF.md) · [Independent checks](reviews/README.md) · [Lean scope](formal/README.md) · [Companion paper](../README.md)

## A sharp rank

Consider a list of $m\ge2$ Hermitian matrices. Record their simultaneous scalar readings on a $d$-dimensional subspace, requiring that each matrix have the same mean on every unit vector in that subspace. Write $\Lambda_d$ for the set of readings. Which higher rank $K$ guarantees that the entire segment from **any** rank-$K$ reading to **any** rank-$d$ reading is in $\Lambda_d$?

Write $r=m-1$ and $\beta=1,2,4$ for the reals, complex numbers and quaternions, respectively. The proposed minimum $K=N_{\mathbb F}(r,d)$, universal over all ambient dimensions, is

| Rank | Real | Complex | Quaternionic |
| --- | --- | --- | --- |
| $d=1$ | $r+1$ | $\lfloor r/2\rfloor+1$ | $\lfloor r/4\rfloor+1$ |
| $d\ge2$ | $rd+1$ | $\min(rd,(r+1)(d-1)+\lceil r/2\rceil)$ | $\min(rd,(r+1)(d-1)+\lceil r/4\rceil)$ |

For example, with **three complex Hermitian tests** and $d\ge2$ the exact answer is $2d$. [Li and Poon, Theorem 3.1](https://arxiv.org/abs/0812.4772v1) used $5d$ here. Their Proposition 3.5 and reduction in Theorem 3.6 already give the complex $d=1$ answer. At every smaller $K\ge d$ there is a missing midpoint already in dimension $K+d$. The rank condition is distinct from the ambient dimension required to guarantee a nonempty or star-shaped range.

## An equivalent convexity theorem

For arbitrary $K$ by $d$ matrices $F_i$ consider all simultaneous Hermitian parts
$$
  ((F_i^* X+X^* F_i)/2)_{i=1}^r,\qquad X^*X=I_d .
$$
The threshold above is **also** the least $K$ giving convexity for every list of $r$ such maps, even if the $F_i$ are required to be isometries. In the convex regime the exact image is obtained by replacing $X^*X=I_d$ with $X^*X\le I_d$. This gives a semidefinite feasibility test.

[Graph reduction](star.tex) converts line segments into this problem. A two-form argument gives one bound. An [extreme-point and rotation proof](rotation.tex) gives the other. In its equality case all but one column are already isometric. Moving those columns until a square real system becomes singular forces a norm-one solution along the way. The [lower examples](lower.tex) expose a face to fix all but one column, then force the last column to be zero. The paper also improves a sufficient rank in [Lau, Li, Poon and Sze](https://arxiv.org/abs/1710.09555v3) for repeated matrix targets.

## Persistent holes

Let $D=m+1\ge4$ count the identity and $d\ge2$. At **both** $n=D(d-1)+1$ and $n=D(d-1)+2$ there is a nonempty open set of complex lists for which $\Lambda_d$ retracts onto a two-sphere. The [proof](holes.tex) uses unequal spin weights and families of planes whose compression equations remain solvable after arbitrary sufficiently small changes of all the tests. Exact spheres for unperturbed systems were known. The persistence matters when trying to prove [Weaver's dimension conjecture](../README.md) by induction using topology of the sets of readings.

## Allowing the endpoint to be a matrix

A $d$-column isometry $Q$ gives a list of compressed matrices $Q^*A_iQ$. Dropping the condition that these be scalar allows different readings and couplings between the columns. Can every one of these lists be joined by a segment to the scalar center $(a_iI_d)_i$? For $m\ge3$, $d\ge2$ over $\mathbb C$, we propose the **sharp** universal rank condition $a\in\Lambda_K$ with

$$
 K=N_{\mathbb C}(m,d)=\min(md,(m+1)d-\lceil(m+1)/2\rceil).
$$

The [proof of sharpness](matrix-sharp.tex) has to control an unknown invertible matrix even when the endpoint has no symmetry. A signed trace identity forces that matrix close to a scalar, leaving a column that would have to approach both unit length and zero. We exclude a whole family of positive semidefinite corrections, which allows the construction to extend to all larger output sizes. For three tests the two center ranks are $2d$ and $3d$, respectively. [Lau, Li, Poon and Sze, Theorem 2.3](https://arxiv.org/abs/1710.09555v3) gave the sufficient rank $(m+2)d$ for these matrix endpoints.

For two complex tests the interval is $2d-1\le K\le 2d$. A [diagonal pair](two.tex) excludes a whole open segment at rank $2d-2$. The exact answer is $2d-1$ for commuting pairs whose joint spectrum is supported on two lines through the center. The [determinant obstruction](determinant.tex) gives a test for the lower of these two candidate ranks when the two mixed blocks have just one linear relation with independent components. In this situation zero after centering is an interior point, so a failure would have to occur away from the beginning of the segment. For a single possibly non-Hermitian matrix $A$ over any of the three fields, $n\ge2d$ and $\dim\ker A\ge d$ suffice for **every** compression $Q^*AQ$ by a contraction to be achievable by an isometry. Equivalently, adjoining zero blocks cannot enlarge the spatial matricial range. The [proof by degree](degree.tex) preserves the compressed matrix by a rational deformation along the two kernels. This gives a separate condition for two complex Hermitian tests via $A=A_1+i A_2$.

## How large must the ambient space be?

Let $s_m(d)$ be the least size guaranteeing a nonempty star-shaped scalar range at every larger or equal size, and $s_m^{\rm diag}(d)$ the analogous number for diagonal tests. For $m\ge3$, $d\ge2$ over $\mathbb C$, write $N=N_{\mathbb C}(m-1,d)$. Our [bounds](size.tex) are

$$
 (m^2-1)(d-1)+1\le s_m^{\rm diag}(d)\le s_m(d)\le (m+1)N-1,\qquad
 s_m^{\rm diag}(d)\le(m+1)(N-1)+1.
$$

Thus both thresholds are asymptotic to **$(m^2-1)d$**, with relative error at most $1/d$ uniformly in the number of tests. The general upper bound uses [Zhang, Theorem 2.1](https://yuxuanzhang1995.github.io/assets/pdf/agentic/tough-error-models-v2.pdf) and the diagonal one uses Tverberg. For three tests the [companion theorem](../README.md) would narrow the general interval to $8d-7$ through $8d-3$, the interval obtained directly for diagonal tests. [Li and Poon, Theorem 3.4](https://arxiv.org/abs/0812.4772v1) gave the sufficient size $((m+2)d-1)(m+1)^2$.

The lower construction has a reading from which a segment can only start on one side of a plane. Cycling the coordinates forces a center to have only nonpositive coordinates summing to one. These examples keep their obstruction under all sufficiently small Hermitian perturbations. [Regular local extrema](local.tex) and [diagonal proximal normals](conic.tex) show why counting eigenvalues on the forbidden side alone is problematic.

## Verification

From this directory run

    latexmk -pdf -halt-on-error paper.tex
    python3 -B verify.py | diff -u checks.txt -

[Exact checks](verify.py) test the dimension and spanning conditions for $1\le d\le6$, $1\le r\le10$, every $d\le K<N$, and all three fields. They compute the six-level readings and differential rank at four spinors, check the cyclic configurations and verify the matrix trace polynomials in seven parameter pairs. These finite tests supplement the uniform proofs. [Lean](formal/README.md) proves the two-test lower example in quadratic-form coordinates and checks supporting algebra, dimension inequalities and the compactness step. The [reviews](reviews/README.md) record a sign correction and rejected arguments. Originality remains subject to literature review. There has been no external peer review.
