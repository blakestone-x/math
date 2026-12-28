# Universal Levinger concavity on prescribed symmetric support patterns

Candidate theorem, independent audits pending. Source Lee Altenberg and Joel E. Cohen, “Nonconcavity of the spectral radius in Levinger's theorem,” Linear Algebra Appl. 606 (2020), 201–218, DOI 10.1016/j.laa.2020.07.028, https://arxiv.org/html/2007.02618v4, final paragraph of §5, asks characterization of concave matrix families and concavity ranges.

Mandatory priority: Zixuan He, “Exact concavity ranges of the Levinger Perron homotopy,” WRS-P004679-v1, first published December 10, 2026, https://worldresearchstate.com/research/papers/WRS-P004679/v/1/. He proves general arbitrary-matrix signed curvature criterion and algebraic interval isolation (Theorems 1–3), exact dimension-three monotone inverse curvature and endpoint test (Theorem 4), the known Fiedler midpoint formula (Theorem 5), and no uniform positive midpoint concavity radius (Theorem 6). The existing repository December 27 packet, commit b9fdd04cacb454c0d61db1020bef645cca3d6ce7, Linear-Algebra/Altenberg-Cohen-Levinger-Curvature-Classification-20261227/paper.md, independently overlaps He exactly in its core dimension-three theorem. Its exact prescribed smooth transition locations are a separate refinement; no first dimension-three solution claim. This support-pattern theorem is a different classification, quantified over every weighting of each graph, and its proof below does not invoke He's individual-matrix endpoint characterization. He and the internal packet are credited.

## 1. Exact statement

Let G be a finite connected simple undirected graph with n vertices, and L a subset of the vertices. Define the admissible matrices A≥0 by

* A_ij=A_ji=0 if {i,j}∉E(G), i≠j;
* A_ij+A_ji>0 if {i,j}∈E(G);
* A_ii>0 if i∈L and A_ii=0 otherwise.

One may alternatively require all allowed directed entries A_ij,A_ji>0 on every edge, or allow any subset of the diagonal entries in L to vanish. The classification is unchanged. Let r_A(t)=ρ((1−t)A+tAᵀ) on [0,1]. We call (G,L) universally concave if every admissible A has concave r_A.

**Theorem.** For n≥3, the following are equivalent:

1. (G,L) is universally concave.
2. No two edges of G are vertex-disjoint, and no allowed diagonal position is disjoint from an edge (i.e., for each i∈L, every edge of G contains i).
3. Either G is a star and L⊆{its center}, or G=K_3 and L=∅.

For n=1 or n=2, every support pattern above is universally concave. On the affinely parametrized interior t∈(0,1), in every universally concave case the profile is either constant or strictly concave.

In every excluded pattern, the failure is robust in that the violating matrix can have every allowed arc positive, every allowed diagonal positive, and hence be irreducible. Indeed for every t0∈(0,1/2) and every neighborhood I of t0 in [0,1/2], some strictly admissible A has a strict midpoint-concavity violation inside I. By transposition symmetry, the same holds on the right half. There is no one fixed neighborhood of t=1/2 that works for all weights of such a pattern.

This is a full classification for a natural graph support family with both arc directions available and independent magnitudes. It is not the classification of arbitrary fixed directed patterns in which one arc is forbidden, nor of disconnected graph supports, nor necessarily of all possible parametric matrix families. Individual-matrix concavity ranges are already characterized by He's algebraic procedure.

## 2. Preliminary facts and support obstruction

Write B(t)=(1−t)A+tAᵀ. It is irreducible for 0<t<1 by connectedness of G, and r_A(t)=r_A(1−t) by transposition. Even when A itself is reducible, continuity extends interior concavity to the closed interval. We use the classical monotonicity from Levinger's theorem (credited in Altenberg–Cohen introduction): r_A increases weakly for t∈[0,1/2]. For possibly reducible A this follows by a positive perturbation and then continuity.

Altenberg–Cohen §2.1 already introduces the crucial direct-sum maximum mechanism, scalar-plus-2×2 Eq. (1), two 2×2 blocks Eq. (3), and preservation of failure under positive perturbation. We use their mechanism within any prescribed allowed graph pattern.

Suppose G has disjoint edges e and f. On e assign a symmetric two-vertex block of radius c>0, namely [[0,c],[c,0]]. On f assign an asymmetric block [[0,a],[b,0]] with a>b>0, of radius function

g(t)=sqrt[(a+(b−a)t)(b+(a−b)t)]
    =sqrt[ab+(a−b)^2 t(1−t)].

This function is strictly increasing for t∈(0,1/2). Set all other entries initially zero. Choose c=g(t0), where t0∈(0,1/2). Then B(t) has radius max(c,g(t)). For any sufficiently small η>0, t0±η belong to I, and

[max(c,g(t0−η))+max(c,g(t0+η))]/2
= [c+g(t0+η)]/2 > c = max(c,g(t0)).

Thus strict midpoint failure. Perturb all allowed but still zero arcs and all allowed but still zero diagonal positions to the same sufficiently small positive ε; forbidden entries stay zero. Continuity at the three fixed matrices preserves the strict defect. Every edge now carries both arcs, the positive diagonal pattern is exactly L, and connectedness gives irreducibility.

If some loop position i∈L is disjoint from an edge f, instead put scalar c at i, the same asymmetric 2×2 block on f and all else zero. Exactly the same argument applies. Hence universal concavity implies (2). In particular, arbitrary examples violating concavity can occur arbitrarily close to the midpoint in these excluded support classes, although every one irreducible nonconstant A has a neighborhood whose concavity follows from Fiedler's classical result.

## 3. Graph combinatorics

A connected graph on n≥3 without two disjoint edges is a star or triangle. Indeed choose any edge xy. Every other edge contains x or y. If the edge set has no common vertex, both xz and yw with z,w distinct from x,y exist; they must intersect, so z=w. Thus G contains the triangle xyz. Any edge incident with another vertex would be disjoint from at least one of its three edges. Therefore all edges lie in this triangle and connectedness gives G=K_3. If instead all edges share one vertex, connectedness gives a star. In a star with at least two leaves, precisely its center belongs to every edge; no triangle vertex belongs to all edges. Consequently (2) and (3) are equivalent.

## 4. Star and two-vertex sufficiency

On a star, label the center 0, leaves i, and put a_i=A_{0i}, b_i=A_{i0}, d=A_00≥0. At all interior t both oriented entries on each edge are positive. By positive diagonal similarity, the matrix B(t) has a symmetric representative with diagonal d at the center, zeros elsewhere, and edge weights

w_i(t)=sqrt[ a_i b_i + (a_i−b_i)^2 t(1−t) ].

The similarity is obtained independently along each center-leaf edge by choosing the leaf-to-center diagonal ratio as the square root of the reverse-to-forward entry ratio. This symmetric matrix acts on the span of the center and its weighted leaf vector as [[d, W],[W,0]], with W²=Σ_i w_i², and vanishes on the orthogonal complement. Thus its Perron root is

r_A(t)=(d+sqrt[d²+4Σ_i a_i b_i+4Σ_i (a_i−b_i)² t(1−t)])/2.

It is constant if all a_i=b_i; otherwise strictly concave in the interior, because sqrt is increasing and concave on the positive radicand and t(1−t) is strictly concave. Continuity gives the endpoints.

For n=2 arbitrary diagonals d_1,d_2 are allowed; the root is (d_1+d_2)/2+sqrt[(d_1−d_2)^2/4+ab+(a−b)^2t(1−t)], with identical reasoning. Altenberg–Cohen Theorem 2 proves this two-dimensional case already. For n=1 the radius is constant.

## 5. Hollow triangle: strict curvature identity

Write s=1−2t, u=s². Let S=(A+Aᵀ)/2, K=(A−Aᵀ)/2 and use an arbitrary cyclic ordering of the three undirected edges (12),(23),(31). For each edge i, write S_i>0 and K_i∈[−S_i,S_i] for those entries in the cyclic direction, so the reverse entries of S+sK are S_i−sK_i. Both S and K have zero diagonal. Define

P=Σ_i S_i², Q=Σ_i K_i²,
R=2 S_1 S_2 S_3,
T=2(S_1 K_2 K_3+K_1 S_2 K_3+K_1 K_2 S_3).

Direct expansion of the zero-diagonal characteristic polynomial gives

F(λ,u)=λ³−pλ−q=0,
p=P−Qu, q=R+Tu.

The coefficient p is the sum of paired products, and q the sum of the two directed triangular cycle products. For |s|<1 all directed entries on the triangle are positive, so p,q>0. Also |T|≤3R, hence 0<q≤4R and P>0. For the positive Perron root λ=λ(u),

λ²−p=q/λ>0, D=3λ²−p>0.

Let C=Qλ−T. Then differentiation in u gives

λ_u=−C/D,
λ_uu=2C(QD−3λC)/D³.

These formulas hold up to u=0 by the simple root implicit-function theorem. By classical Levinger monotonicity, λ(u) is nonincreasing, so C≥0. This includes u=0 by continuity. Direct differentiation in s now gives

λ_ss=−2C/D+8uC(QD−3λC)/D³
    =−(2C/D³)[D²−4u(3λT−Qp)].

The necessary curvature bracket is strictly positive. To see this, use uT=q−R, uQ=P−p, q=λ(λ²−p). Exact substitution yields

D²−4u(3λT−Qp)
=−3(λ²−p)²+12λR+4Pp.

But

(λ²−p)²=q²/λ² ≤4R q/λ²
=4R(λ²−p)/λ < 4R λ,

the last inequality because p>0. Thus the bracket is greater than 4Pp>0. In particular λ_ss≤0, with equality precisely when C=0.

If C vanishes at any interior u_0, the same λ_0 satisfies F(λ_0,u)=0 for every u, since F(λ,u)=λ³−Pλ−R+(Qλ−T)u. For p,q>0 this polynomial has exactly one positive root, by Descartes' rule or because its derivative has one positive zero and the value at that minimum is negative. Consequently λ is constant throughout 0≤u<1. Otherwise C>0 throughout and λ_ss<0 everywhere on (−1,1), equivalently r_A''(t)<0 on (0,1). Since P, Q, R, T depend directly on the graph weights, constancy can alternatively be tested by Qλ_mid=T, with λ_mid the positive root of λ³−Pλ−R=0. The general constant criterion in terms of symmetric Perron vector is prior (Bapat, Fiedler, Altenberg–Cohen Theorem 11; He Theorem 5).

The hollow triangle result follows, including nonnegative arc weights with one missing direction on some edges and possibly reducible endpoints. Combined with the graph combinatorics and the necessity argument, this completes the theorem.

## 6. Status

Direct source arXiv v4 and journal abstract verified. Direct WRS exact source ID search returns only He P004679; direct full PDF text examined, no support-pattern universal classification was stated there. Conventional exact searches for Levinger concavity support graph star triangle and matching returned the original source and classical results, not this theorem. The internal repo exact Levinger source check identified the December 27 dimension-three and many-switch packet, separately credited above. Current priority remains provisional; any additional direct specialist gate and independent audits should be recorded before public release. No public edit or external communication.