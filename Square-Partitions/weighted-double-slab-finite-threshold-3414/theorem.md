# A finite surface-tension transition throughout the central Double Slab range

This is an addendum to [*The Double Slab persists across all scalar slab ties on the cubic three-torus*][S]. Its new two-wall argument uses only BV reflection and single-chamber isoperimetry, not Taylor cones or regularity of competing partitions.

Let \(T^3=\mathbb R^3/\mathbb Z^3\) and prescribe volumes \((a,b,d)\) for three labels \((A,B,E)\), all positive and summing to one. Let \(P\) be the interface area counted once and \(P_E\) the full perimeter of \(E\). Consider the volume domain
\[
 \mathcal D=\{(a,b,d):\,1/\pi<d<1/2,\quad
                  1/\pi\le a/(a+b)\le1-1/\pi\}.
\]
A Double Slab means three consecutive coordinate slabs, with \(P=3,\ P_E=2\). The domain includes the equal-volume section \((u,u,1-2u)\) for all \(1/4<u<(1-1/\pi)/2\), and in particular the coexistence range \(u_C\le u_*<1/\pi\) of [S, §3].

**Theorem.**
1. For all \((a,b,d)\in\mathcal D\), if \(P_E=2\) and \(P\le3\), an arbitrary finite-perimeter partition is a Double Slab. On any compact \(J\subset\mathcal D\) there is a uniform \(\gamma(J)>0\) such that every non-slab partition with these fractions and \(P\le3\) has \(P_E-2\ge\gamma(J)\).
2. At every fixed triple in \(\mathcal D\) for which the isotropic minimum is below \(3\), the weighted minimum
   \[
                    F(q)=\inf_{\mathcal E}\{P+q(P_E-2)\},
                    \qquad q\ge0,
   \]
   has a threshold \(0<q_*<\infty\). It is \(<3\) below \(q_*\), and \(=3\) on \([q_*,\infty)\). Above \(q_*\) only Double Slabs minimize. At \(q_*\) Double Slabs and a non-slab coexist, and the left derivative of \(F\) is the positive number
   \[
        F'_-(q_*)=\max\{P_E-2:\mathcal E
                           \text{ minimizes the weighted area at }q_*\};
        \qquad F'_+(q_*)=0.
   \]
   Every sequence of weighted minimizing partitions with \(q\uparrow q_*\) from below stays a positive mismatch distance from the Double Slab family for those fractions.
The physical tensions are \(1+q\) on both interfaces against \(E\) and \(1\) on the remaining interface; the subtraction \(2q\) only normalizes the Double Slab value. This is not an isotropic derivative claim.

## 1. A flat exterior can be tested by reflection

The exact cubic single-volume classification [O, Theorem 1.1] gives \(P_E\ge2\) at the stated \(d\), with equality only for a coordinate slab. Suppose \(P_E=2\). The complementary slab is \(T^2\times[0,H]\) up to its boundary, with \(H=a+b=1-d>1/2\). In it \(A\) has volume \(a\) and relative perimeter \(P_{AB}=P-P_E\). Indeed the open complement contains only labels \(A,B\), and the outer flat faces count in the boundary of the \(E\) label, not the \(A,B\) interface; the finite-perimeter partition structure counts exactly two phases at almost every reduced interface point. There is no restriction on the \(A,B\) traces on the faces.

Reflect the set \(A\) to \(T^2\times[-H,H]\) and identify the ends to obtain \(\widehat A\) in the rectangular torus with periods \(1,1,2H\). Its fraction is \(a/H\) and \(P(\widehat A)=2P_{AB}\). By the BV gluing formula, at \(0\) and \(\pm H\) the traces coincide with their own reflected values, so no jump term is added. This applies even if the traces vary along the faces.

For a finite-perimeter set in a rectangular torus with side lengths \(\ell_i\), pulling back to the unit cube torus and dividing area by \(V/L\) gives the norm \(\sqrt{\sum_i (L/\ell_i)^2\nu_i^2}\), where \(V=\prod_i\ell_i,\ L=\max_i\ell_i\). Here \(L=V=2H>1\), so the area is at least the unit-cubic area at the same volume fraction. In the scalar slab range \(1/\pi\le a/H\le1-1/\pi\) this is at least \(2\). If equality holds, the horizontal components of the normal vanish by strictness of the norm in those coordinates; hence \(\widehat A\) depends only on the vertical circle, and perimeter \(2\) makes it a single interval on that circle. In particular no scalar endpoint tube is an equality case after this anisotropic comparison. Reflection in \(t=0\) fixes that interval up to null sets, so its midpoint is either \(0\) or \(H\) modulo \(2H\). Consequently its restriction to \([0,H]\) is one end slab of length \(a\); \(B\) is the other. Since \(P\le3\) implies \(P_{AB}\le1\), equality holds, proving the Double Slab classification.

For the uniform gap, otherwise take a sequence of non-slabs with \(P\le3\), volumes in \(J\), and \(P_E\to2\). By compactness the fractions and a subsequence of partitions converge, and the limiting partition has \(P\le3\), \(P_E=2\): lower semicontinuity gives \(P_E\le2\), and [O] at the limiting \(d\) gives the reverse. The limit is a Double Slab by the preceding reflection argument. This contradicts the explicit BV basin [S, §2], which applies without fixing the competing volumes. Thus \(\gamma(J)>0\). This also gives an alternative, purely BV proof of the positive \(P_E-2\) for the non-slab coexisting minimizers in [S, §5].

## 2. A finite threshold and both one-sided slopes

Fix the prescribed fractions. Since \(P_E\ge2\), the function \(F(q)\) is nondecreasing and concave as an infimum of affine functions of \(q\), and is at most \(3\). Minima are attained, because the weighted perimeter is the sum of three chamber perimeters with coefficients \(1/2,1/2,1/2+q\) and a constant subtraction. The threshold has the exact variational characterization
\[
                q_*=\sup_{\mathcal E:P<3}
                           \frac{3-P}{P_E-2}.
\]
The isotropic hypothesis makes this strictly positive. The uniform gap makes it finite. For \(q<q_*\) some competitor has cost \(<3\); for \(q\ge q_*\) every competitor has cost at least \(3\). For \(q>q_*\) equality requires \(P=3,\ P_E=2\), hence only Double Slabs minimize.

Take \(q_j\uparrow q_*\) and minimizing partitions. Each has \(P<3\), so \(P_E-2\ge\gamma>0\) and by the explicit basin they are separated from all Double Slabs of those fractions. By BV compactness, after a subsequence they converge to a non-slab. Their areas evaluated at \(q_*\) tend to \(3\): finite concavity gives continuity at \(q_*>0\), and \(P_E\le2P<6\) bounds the difference of the two objective values. Lower semicontinuity at \(q_*\) makes the limit a minimizer. Since all three chamber coefficients at \(q_*\) are positive and their weighted sum converges to its value at the limit, each chamber perimeter converges separately. In particular the limit keeps \(P_E-2\ge\gamma\). The same convergence argument at fixed \(q_*\) shows that the maximum \(D_*\) of \(P_E-2\) on its minimizing set is attained.

Using a maximizing minimizer as a trial for \(q<q_*\) gives \((F(q)-3)/(q-q_*)\ge D_*\). Conversely for minimizers \(\mathcal E_j\) at \(q_j<q_*\) the difference quotient equals
\[
 \frac{P(\mathcal E_j)+q_*(P_E(\mathcal E_j)-2)-3}{q_j-q_*}
                         +(P_E(\mathcal E_j)-2).
\]
The first term is nonpositive. The second term tends along a subsequence to \(P_E-2\) of a threshold minimizer, at most \(D_*\), by the preceding compactness and equality of all chamber perimeters. The claimed positive left derivative follows. The right derivative is zero by the plateau.

For example, all equal-volume triples with \(u\) just below \(u_C\) satisfy the strict isotropic premise using the explicit Cylinder String [S, §3]; no classification of their isotropic minimizers is needed. Nor does this weighted result resolve whether the unweighted Double Slab onset is \(u_C\), or whether any particular Cylinder String is globally minimizing strictly below onset. It supplies a robust family of first-order tension transitions at fixed fractions.

[O]: https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/build/paper.tex

[S]: https://github.com/blakestone-x/math/blob/a164ad28b801cb4a02a254321af95ccfebba8655/Square-Partitions/cubic-double-slab-coexistence-3409/theorem.md
