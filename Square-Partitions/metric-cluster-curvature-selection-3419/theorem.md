# Curvature selection for small clusters and the scalar stress of quadratic diagrams

## Abstract

For clusters of prescribed small volumes on a closed Riemannian
manifold, with arbitrary metric surface tensions, the first curvature
coefficient of the minimum is a finite minimization over **Euclidean
minimizers**, points and frames. Here "finite" refers to the number
of clusters in a competing family, not the number of possibilities.
Separation into distinct concentration points is allowed. No smoothness
of the minimizing interfaces or quantitative Euclidean stability is
needed. When the Euclidean cluster has quadratic Voronoi scores, a
distributional stress identity collapses the curvature contraction
to scalar curvature alone. This gives a uniform expansion and selection
of scalar-curvature maxima for ordinary standard bubbles in the
classification range specified below, even with degenerating volume
ratios.

## 1. Profile and coefficient

Use [L] for the localization theorem. Let \(M\) be a connected
closed smooth Riemannian \(n\)-manifold, \(n\ge2\). The labels are
\(0,1,\ldots,m\), with \(0\) exterior, and the matrix of constant
tensions \(\sigma_{ij}\) is a metric on these labels, allowing
triangle equalities. The profiles \(I_M,I_*\) on \(M,\mathbb R^n\)
respectively minimize
\[
 \sum_{i<j}\sigma_{ij}\mathcal H^{n-1}
                    (\partial^*E_i\cap\partial^*E_j)
\]
over finite-perimeter partitions with the prescribed volumes of
labels \(1,\ldots,m\). Write \(P(U)\) for Euclidean cost and
\(\mu_U\) for its measure. Use the closed simplex
\(\mathcal S=\{\mathbf p\ge0:\sum_i p_i=1\}\). Put
\[
  D_r(\mathbf p)
    =\frac{r^{1-n}I_M(r^n\mathbf p)-I_*(\mathbf p)}{r^2}.
\]

At \(a\in M\) choose an orthonormal frame \(A:\mathbb R^n\to T_aM\).
Use curvature in this frame with positive sectional curvature on
the unit sphere. Set
\[
 \begin{aligned}
 \mathcal R_{ij}(y)&=\mathrm{Rm}(e_i,y,e_j,y),\\
 B(y)&=\tfrac16 e_n\int_0^{y_n}
                    \mathrm{Ric}((y',z),(y',z))\,dz,\\
 H(y)&=-\tfrac13\mathcal R(y)+DB(y)+DB(y)^T .
 \end{aligned}                                                   \tag{1}
\]
Thus \(\operatorname{tr}\mathcal R(y)=\mathrm{Ric}(y,y)\)
and \(\operatorname{tr}H=0\). For a bounded Euclidean cluster
(meaning bounded occupied support) define
\[
  K(a,A,U)=\tfrac12\int (I-\nu\otimes\nu):H(y)\,d\mu_U(y),        \tag{2}
\]
where \(\nu\) is either choice of interface normal and the colon is
matrix contraction.

An admissible family consists of finitely many bounded Euclidean
clusters \(U_h\), each of positive total volume, with points and
frames \((a_h,A_h)\), satisfying
\[
        \sum_h\mathbf v(U_h)=\mathbf p,\qquad
        \sum_h P(U_h)= I_*(\mathbf p).                           \tag{3}
\]
Here \(\mathbf v\) denotes the vector of finite volumes. Every member
is individually minimizing at its volumes by disjoint placement
and replacement. Points \(a_h\) need not be distinct. Write
\[
           \kappa_M(\mathbf p)=
               \min_{\text{families (3)}}\sum_h K(a_h,A_h,U_h). \tag{4}
\]

**Theorem 1.** The minimum in (4) exists. At fixed proportions
\(\mathbf p\in\mathcal S\),
\[
 I_M(r^n\mathbf p)=r^{n-1}
       \big[I_*(\mathbf p)+r^2\kappa_M(\mathbf p)+o(r^2)\big].      \tag{5}
\]
More generally
\[
       \liminf_{r\downarrow0,\,\mathbf p'\to\mathbf p}
                          D_r(\mathbf p')\ge\kappa_M(\mathbf p). \tag{6}
\]
Every family has at most \(m\) members. If
\(\sigma_{ij}<\sigma_{i0}+\sigma_{j0}\) for distinct finite labels,
there is just one member. At fixed proportions any limiting collection
of nonvanishing rescaled components of minimizing clusters, extracted
as in §3, attains (4).

**Theorem 2.** Suppose all tensions between different labels are
one, with \(1\le m\le\min(4,n)\). There is a continuous positive
function \(\beta:\mathcal S\to(0,\infty)\), depending only on the
Euclidean standard bubbles, such that **uniformly** on \(\mathcal S\),
\[
 I_M(r^n\mathbf p)=r^{n-1}\left[
 I_*(\mathbf p)-r^2\beta(\mathbf p)\max_M\mathrm{Scal}+o(r^2)
                                      \right].                  \tag{7}
\]
Every point of the occupied support of every minimizer tends in
distance to the scalar-curvature maximum set, uniformly in these
proportions. In particular the expansion does not select a preferred
axis at this order. For the formula for \(\beta\), see (14) and §5.

## 2. The metric expansion and normal convergence

In normal coordinates \(x\) at \((a,A)\), the metric is
\(I-\mathcal R(x)/3+O(|x|^3)\). Indeed the differential of the
exponential in a direction \(v\), parallel transported back, is
\(v-\mathcal R(x)v/6+O(|x|^3)|v|\) by the Jacobi equation with
initial position zero and velocity \(v\). Thus the volume density
is \(1-\mathrm{Ric}(x,x)/6+O(|x|^3)\). Use the exact
volume coordinates
\[
 u'=x',\qquad u_n=\int_0^{x_n}\sqrt{\det g(x',z)}\,dz .
\]
Inverting gives \(x=u+B(u)+O(|u|^4)\), with derivative error
\(O(|u|^3)\) by smooth Taylor expansion. On setting \(u=ry\)
and removing the factor \(r^2\) from the metric, it becomes
\[
                        I+r^2H(y)+O(r^3).                       \tag{8}
\]
All errors are uniform for bounded \(y\) and all points and frames.
Volume in \(y\) is **exactly** scaled by \(r^n\). Restriction
of (8) to any tangent hyperplane gives the area multiplier
\(1+\frac12r^2(I-\nu\otimes\nu):H+O(r^3)\) in scaled units.
Consequently transferring a bounded cluster by this chart gives
scaled cost
\[
                 P(U)+r^2 K(a,A,U)+O(r^3)P(U).                  \tag{9}
\]
This uses the area formula at reduced boundaries only.

We detail why (2) passes to limits even for tensions permitting
intermediate films at zero leading cost. Suppose \(U_j\to U\) in
measure, supported in a common bounded set, with \(P(U_j)\to P(U)\).
The weighted measures converge weakly by localized lower
semicontinuity and equality of masses. So do the matrix measures
\[
               (\nu\otimes\nu)\mu_{U_j}\ \longrightarrow\
                            (\nu\otimes\nu)\mu_U.                \tag{10}
\]
In fact choose smooth compactly supported fields \(Y_i\) with
\(|Y_i-Y_k|\le\sigma_{ik}\) and volume flux
\(\sum_i\int_{U_i}\operatorname{div}Y_i\) within \(\epsilon\)
of \(P(U)\), using the dual test in [L, §2]; here \(U_i\)
denotes label \(i\) of \(U\). For any partition \(W\) use the same
fields and write \(\delta(W)\) for its cost minus this flux.
On interface \(i,k\), with \(\nu\) outward from \(i\), put
\(q=(Y_i-Y_k)/\sigma_{ik}\). Then \(|\nu-q|^2\le2(1-q\cdot\nu)\).
It follows by Cauchy–Schwarz that the matrix measure for \(W\)
differs from
\[
                    -\sum_i Y_i\otimes D\chi_{W_i}
\]
in total variation by at most \(\sqrt{2P(W)\delta(W)}\).
These last linear measures converge weakly by BV compactness, and
\(\delta(U_j)\to\delta(U)\le\epsilon\). Sending \(\epsilon\) to
zero proves (10). Thus \(K\) converges also with varying points
and frames converging in the frame bundle. No convergence of the
individual pair areas is required.

## 3. Upper construction, splitting and the lower bound

For a fixed admissible family insert each member by (9). When
several points coincide, move them by \(O(\sqrt r)\) in distinct
fixed normal-coordinate directions before insertion and transport
the frames continuously. The images then have mutually disjoint
closures of their occupied sets, and the change in (2) is \(o(1)\).
Volumes are exact. Hence
\[
          \limsup_{r\downarrow0} D_r(\mathbf p)
               \le\sum_h K(a_h,A_h,U_h)                          \tag{11}
\]
for every family. At least one family exists by [L, Theorem A].

We justify the bound on the number of members. Place the clusters
at positive distances apart in Euclidean space. By (3) their union
is minimizing. For each member choose a topmost occupied point
along a common direction. At a simultaneous sequence of scales
each such point has a blowup with one finite label below and
exterior above by the exposed half-space argument in [L, §5].
That argument up to the contact comparison uses no strict triangle
inequality. Two chosen labels \(i,k\) must obey
\(\sigma_{ik}=\sigma_{i0}+\sigma_{k0}\): otherwise reflect one
member to put its chosen point at the bottom, translate to contact,
and the two-piece argument there lowers cost. Other members can
be placed far away. This rules out repeated labels, giving at
most \(m\) members, and rules out two members under strictness
through exterior.

For (6), take any sequence \(r_j\downarrow0,\ \mathbf p_j\to\mathbf p\)
realizing the liminf, which is finite by [L, Theorem A]. Use
minimizers and order their finitely many connected components by
decreasing volume. Divide component volumes by \(r_j^n\) and
denote the resulting vectors by \(\mathbf w_{h,j}\) and their
sums by \(s_{h,j}\). Pad with zeros. Each nonempty component has
diameter \(O(r_j s_{h,j}^{1/n})\) by [L]. Map each separately into
the volume coordinates of §2 at one of its support points, on a
chart with room to spare, and divide by \(r_j\), obtaining bounded
Euclidean clusters \(U_{h,j}\) supported in
\(B_{C s_{h,j}^{1/n}}\). Their volume vectors are exactly
\(\mathbf w_{h,j}\). Write \(P_{h,j},K_{h,j}\) for their costs
and (2), with the corresponding points and frames. Empty entries
contribute zero. The placements in Euclidean space need not
respect original separations. Since the pieces have positive
gaps for each fixed \(j\), their costs add before mapping.
Consequently
\[
 \begin{aligned}
 r_j^{1-n}I_M(r_j^n\mathbf p_j)
       &=\sum_h P_{h,j}+r_j^2\sum_h K_{h,j}
                                      +O(r_j^3)\sum_h P_{h,j},\\
 \sum_h P_{h,j}&\ge I_*(\mathbf p_j),\qquad
          |K_{h,j}|\le C s_{h,j}^{2/n} P_{h,j}.                \tag{12}
 \end{aligned}
\]
The middle bound follows by placing the finite list disjointly.
The last follows from homogeneity of \(H\). From (12) and [L],
\(\sum_h P_{h,j}\) is uniformly bounded and tends to
\(I_*(\mathbf p)\) by continuity. Since
\(P_{h,j}\ge c s_{h,j}^{(n-1)/n}\), the total normalized volume
in indices \(h>N\) is at most \(C N^{-1/n}\), using
\(s_{h,j}\le1/h\). The sum of absolute curvature terms there is
at most \(C N^{-2/n}\).

After diagonal extraction, all vectors converge. For each positive
limiting mass, extract convergence of points and frames and BV
compactness of the corresponding clusters, giving \(U_h\).
The volume vectors sum to \(\mathbf p\) by the tail bound. By
lower semicontinuity \(\sum_h P(U_h)\le I_*(\mathbf p)\);
the reverse follows by placing all these bounded clusters in
mutually distant balls in Euclidean space. Even a countable such
placement would be a valid partition with finite cost, since the
balls can be chosen locally finite. Equality must hold. Infinitely
many positive members would now give an unbounded-support
Euclidean minimizer, excluded by [L, Theorem A]. Thus this is an
admissible finite family. Equality also forces
\(P_{h,j}\to P(U_h)\) for each positive member by lower
semicontinuity for all the others. Formula (10) and the tail
estimate give convergence of the whole curvature sum; any fixed
index with zero limiting mass contributes zero in the limit
by (12).

Crucially the possible excess
\(\sum_h P_{h,j}-I_*(\mathbf p_j)\) is **nonnegative before
division by \(r_j^2\)**. Discarding it gives a lower bound by the
sum of (2) for the limiting family, not just an \(o(1)\)
approximation at the leading scale. With fixed \(\mathbf p\),
(11) now shows that the infimum is attained and proves (5);
the same squeeze works on every extracted subsequence, proving
selection and in fact an \(o(r_j^2)\) leading-cost excess at
fixed proportions. With variable proportions we have proved (6).

## 4. Quadratic diagrams have scalar stress

Consider a bounded Euclidean cluster with active labels given
by the unique smallest score a.e., with scores
\[
         f_i(y)=\tfrac12 k_i|y|^2+b_i\cdot y+d_i,\qquad
         f_0=0,\qquad f=\min_i f_i .
\]
Require \(|\nabla f_i-\nabla f_j|=\sigma_{ij}\) almost everywhere
on every occupied pair interface, including those with exterior.
This is a condition on the diagram, not a consequence assumed for
arbitrary minimizers. The function \(f\) is locally Lipschitz,
nonpositive and compactly supported: it is zero almost everywhere
outside a ball, hence identically zero there by continuity. For
nonzero occupied volume it is strictly negative on a set of
positive volume, by strict preference to exterior.

On the interface of \(i,j\) we have \(f_i=f_j\) and the exterior
normal from \(i\) is
\(\nu_i=(\nabla f_i-\nabla f_j)/\sigma_{ij}\). Indeed both sides
have positive density and the nonzero gradient orients the level
surface toward increasing \(f_i-f_j\). Write
\(k(y)=\sum_i k_i\chi_{U_i}(y)\). Differentiating the a.e. gradient
\(\nabla f=\sum_i\chi_{U_i}\nabla f_i\) distributionally, with
\(D\chi_{U_i}=-\nu_i\,dS\) on reduced boundaries, gives
\[
 \begin{aligned}
 D^2 f&=k(y)I\,dy-(\nu\otimes\nu)\mu_U,\\
 \Delta f&=n k(y)\,dy-\mu_U,\\
 D^2 f-I\Delta f
       &=(I-\nu\otimes\nu)\mu_U-(n-1)k(y)I\,dy .                \tag{13}
 \end{aligned}
\]
Each interface occurs once after combining the two oriented
contributions. There is no separate rim measure. The last
quantity is the area stress with the isotropic volume term
removed; its divergence is zero by commutation of derivatives.
In particular (13) itself requires no optimality.

Because \(\operatorname{tr} H=0\), the isotropic term pairs to
zero in (2). Integrating (13) twice, with any cutoff equal to one
on a neighborhood of the support, yields
\[
            K(a,A,U)=\tfrac12\int f
                \big(\partial_i\partial_j H_{ij}
                                      -\Delta\operatorname{tr}H\big)\,dy
                       = \tfrac12\,\mathrm{Scal}(a)\int f\,dy , \tag{14}
\]
with repeated indices summed. Indeed the operator annihilates
\(DB+DB^T\). With
\(\mathcal R_{ij}=\mathrm{Rm}_{ikjl}y_k y_l\),
\(\partial_i\partial_j\mathcal R_{ij}=-\mathrm{Scal}\)
by curvature symmetries, and
\(\Delta\operatorname{tr}\mathcal R=2\mathrm{Scal}\). The
factor \(-1/3\) in (1) therefore gives exactly
\(\mathrm{Scal}\), positive on the round sphere in our convention.
This proves the claimed cancellation, with no choice of a preferred
frame or origin. Formula (14) computes the correction of the
specified diagram. For a **minimum** one still needs (3)–(5) and
the relevant information on Euclidean minimizers.

As a normalization check, for a single unit-tension ball of radius
\(s\) the potential is
\(\min(0,(|y|^2-s^2)/(2s))\). Its integral is
\(-\omega_n s^{n+1}/(n+2)\), yielding the classical single-region
coefficient at volume one
\(-\mathrm{Scal}/(2(n+2)\omega_n^{1/n})\); here \(\omega_n\)
is unit ball volume. Compare [N, Theorem 7].

## 5. Ordinary clusters in the classified range

Delete zero-volume labels. With \(q\) labels including exterior,
[MN, Theorem 1.13] applies for \(2\le q\le\min(5,n+1)\). All
Euclidean minimizers are standard and unique up to isometries
with the prescribed labels. We spell out the score normalization.

By [MN, Definitions 1.1 and 1.4, Corollary 10.3], the spherical
diagram before stereographic projection has affine scores
\(c_i\cdot X+\ell_i\) on \(S^n\), the smallest one winning, with
\[
                |c_i-c_j|^2-(\ell_i-\ell_j)^2=1
\]
on adjacent pairs. In fact its oriented unit normal on a tie
is \(c_i-c_j+(\ell_i-\ell_j)X\). In coordinates
\(X=(2y,1-|y|^2)/(1+|y|^2)\), multiplying every score by
\((1+|y|^2)/2\) gives quadratic scores with
\(k_i=\ell_i-c_{i,n+1}\), \(b_i=c_{i,1:n}\),
\(d_i=(\ell_i+c_{i,n+1})/2\). Subtract the score of the
exterior and relabel it \(0\). The invariant
\[
        |b_i-b_j|^2-2(k_i-k_j)(d_i-d_j)=1
\]
is unchanged and equals the squared gradient difference on every
tie. Similarities of the Euclidean chart preserve this form by
composing scores with the inverse similarity and multiplying
by its positive length scale. Thus §4 applies in our normalization.

By (2) of [L], strictness through exterior holds; hence a family
in (3) has only one member. Define
\[
                 \beta(\mathbf p)=-\tfrac12\int f(y)\,dy>0
\]
for a standard diagram of volumes \(\mathbf p\). Euclidean
isometries preserve this number. It is also independent of any
choice of scores: evaluate (14) with the curvature of the unit
sphere and use that (2) depends only on the actual cluster.
Consequently (4) is exactly
\(-\beta(\mathbf p)\max_M\mathrm{Scal}\).

To check continuity across disappearing labels, take packed
Euclidean minimizers along any converging sequence of proportions.
After extraction they converge in measure to a Euclidean minimizer
at the limiting proportions with convergence of costs by [L].
Apply (10) to (2) using the same auxiliary unit sphere. Formula
(14) for both the sequence and the limit gives continuity of
\(\beta\); in particular it has a positive minimum. No bounded
pressure of a disappearing label is needed.

For any \(r_j\downarrow0,\ \mathbf p_j\to\mathbf p\), the lower
bound (6) and continuity give the required lower estimate for
(7). For the upper bound insert the packed standard minimizer at
\(\mathbf p_j\) by (9) at a scalar-curvature maximum, with the
uniform support bound from [L]. This proves (7) by compactness of
the simplex. Finally, the same lower argument centered at **any**
occupied support point of the minimizing cluster, possible by the
diameter estimate and connectedness in [L], gives in the limit
\(-\beta(\mathbf p)\mathrm{Scal}(a)\) as a lower bound for \(D_r\)
if those points tend to \(a\). Since \(\beta>0\), (7) forces \(a\)
to maximize scalar curvature. This proves Theorem 2.

## 6. Comparisons and limits of the calculation

There is a distinction between minimizing perimeter at prescribed
volumes and producing stationary double bubbles at prescribed mean
curvatures. The latter is studied in [DM]; its (1.1) concerns a
reduced functional, not \(I_M\). We do not use that expansion or
infer any statement about existence or multiplicities of its
critical points. The following elementary trace check helps to
distinguish the calculations. In the passage from the metric to
the surface element (compare [DM, (3.17)–(3.20)]), the trace
required for area is **tangential**, not the full ambient Ricci
contraction. For example, in curvature \(+1\), prior to the
volume-coordinate change, the metric perturbation is
\(-(|x|^2 I-x\otimes x)/3\). The difference of half its
tangential trace and half its ambient trace on a translated
Euclidean spherical cap \(x=C+s\nu\) is
\[
                  \frac{|C|^2-(C\cdot\nu)^2}{6}.
\]
It need not vanish for \(C\ne0\). Thus one cannot substitute the
ambient trace alone for this area calculation. The derivation
(8)–(14) is independent of that comparison.

Theorem 1 accepts arbitrary numbers of labels and metric costs,
but its coefficient is variational; it is not a classification
of Euclidean minimizers. The proof of Theorem 2 also works in
any further unit-tension range in which the standard-bubble
classification with uniqueness, including all lower-dimensional
volume faces in the same ambient dimension, is available. Recent
preprints [W, LWXZ, X] announce wider classifications; none is
needed for the range asserted here. Neither a single stationary
diagram nor existence of one minimizing diagram rules out other
lower corrections from competing Euclidean minimizers.

## References

* [L] [Small clusters with metric surface tensions: a uniform
  Euclidean comparison and a sharp connectedness criterion](https://github.com/blakestone-x/math/blob/2c18d4d12a5afd7d79abdada9567d704daf0f5d4/Square-Partitions/small-metric-cluster-localization-and-connectedness-3415/theorem.md),
  SHA-256 4c0b1ee25b7779c1cd95f92330b74762803053dec23849b381015f3c470e6dda,
  Theorems A–B, §§2–5. This is a dependency, including localization
  at arbitrary volume ratios.
* [MN] E. Milman and J. Neeman,
  [The Structure of Isoperimetric Bubbles on Euclidean Space and the Sphere](https://arxiv.org/pdf/2205.09102),
  Definitions 1.1 and 1.4, Theorem 1.13, Corollary 10.3.
* [N] S. Nardulli,
  [The isoperimetric profile of a compact Riemannian manifold for small volumes](https://arxiv.org/pdf/0710.1396).
* [NP] S. Nardulli and A. Pratelli,
  [Connectedness properties of small minimal clusters in Riemannian or Finsler manifolds](https://arxiv.org/pdf/2504.20587v2),
  Theorem 1.1 on the leading small-volume profile.
* [DM] G. Di Matteo and A. Malchiodi,
  [Double Bubbles with High Constant Mean Curvatures in Riemannian Manifolds](https://arxiv.org/pdf/2112.08269),
  preprint numbering.
* [W] Z. Wang, [arXiv:2612.10723](https://arxiv.org/abs/2612.10723).
* [LWXZ] C. Lu, G. Wang, C. Xia and X. Zhang,
  [arXiv:2612.11573](https://arxiv.org/abs/2612.11573).
* [X] Z.-F. Xu, [arXiv:2612.13811](https://arxiv.org/abs/2612.13811).

Literature screen December 17, 2026: small-volume profile
expansions, scalar and Ricci selection, constant-mean-curvature
double bubbles, weighted clusters and Euclidean classifications.
No claim of historical priority, peer review or formal verification.
