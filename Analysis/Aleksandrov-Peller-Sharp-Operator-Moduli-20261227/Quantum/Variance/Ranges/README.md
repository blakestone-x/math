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

## Verification

From this directory run

    latexmk -pdf -halt-on-error paper.tex
    python3 -B verify.py | diff -u checks.txt -

[Exact SymPy checks](verify.py) test the dimension and spanning conditions of the lower construction for $1\le d\le6$, $1\le r\le10$, every $d\le K<N$, and all three fields. For the six-level sphere family they compute the readings and real differential rank at four spinors, including both poles. They supplement the uniform proofs. [Lean](formal/README.md) checks the matrix identities, numerical deductions and final connectedness argument. Priority searches and reviews are internal. The manuscripts have not received external peer review.
