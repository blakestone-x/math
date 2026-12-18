---
title: "Random iterated sumsets at the collision scale"
subtitle: "A marked lattice limit, the sharp beta regime, and frequency bounds"
author: "Blake Stone research repository"
date: "18 December 2026 | Review draft"
geometry: "margin=0.92in"
fontsize: 11pt
toc: true
toc-depth: 1
numbersections: true
colorlinks: true
linkcolor: blue
urlcolor: blue
abstract: >-
  For a uniform fixed-cardinality integer set, we identify the joint critical-scale limit of its normalized iterated sumset size and its entire histogram of representation counts. The limit is a functional of an embedded random lattice with an explicit gcd mixture. The marked process of primitive active relations is not Poisson, and the conditional beta law for the first relation persists exactly in the dilute regime. The size law is absolutely continuous away from the maximum, and an integer-diameter variational constant gives its atom threshold. Rank-two incidence estimates and an exact three-point modal transition distinguish frequency questions from collision probabilities.
---

# Introduction

Let \(A\) be a uniformly selected \(k\)-element subset of \([q]\), and let \(hA\) consist of the sums of \(h\) elements of \(A\) with repetitions allowed. The \(\binom{h+k-1}{k-1}\) weak compositions of \(h\) provide potential labels. Distinct labels can agree, and the distribution of these agreements changes at the scale \(h^{k-2}\asymp q\).

Use \(d=k-1\), \(m=k-2\) and write \(\lambda=h^m/q\). There are three distinct questions. The first concerns the size of the random set \(hA\) and the multiplicities of its elements. The second concerns the individual sizes most often observed at finite \(q\). The third counts configurations that admit a particular difference \(t\). They are not interchangeable: a weak size limit cannot by itself decide the relative frequencies of two adjacent integer sizes.

The main results are:

- In the critical window, an embedded random lattice determines the normalized sumset size, the entire representation histogram, and the probability of no collision.
- The critical active-relation point process is not Poisson. The first-relation beta law holds in the joint limit exactly when \(h^m=o(q)\). These answer the two questions of [Shin, Remark 11.13](https://arxiv.org/abs/2609.01690).
- The dilute probability has a uniform rank-two error bound. In [Awan et al., Questions 1--3](https://arxiv.org/html/2611.07303v2), the frequency threshold is exact for three points and has an improved upper bound in larger dimensions; the fixed-order normalized collision rate need not be eventually monotone; the local difference counts have explicit residue limits, even though the overall law converges weakly.

**Prior results and scope.** Shin's the preceding regularity result1.6 and Proposition 11.8 already give the fixed-order section-volume counts and the asymptotic aggregate coefficient. His the preceding regularity result1.9 and Corollary 11.10 give the finite rank-one histogram and the conditional beta law with iterated limits. We credit these and prove the uniform joint and critical results below. [Horesh and Karasik](https://arxiv.org/abs/2012.04508) supply the embedded lattice equidistribution. [Gadagkar](https://aixiv.online/abs/2612.03488) solved Awan et al.'s separate Question 4 about multiplicities of sum labels; we do not claim it. This paper does not determine the full four-point spectrum or a sharp popular-set onset in higher dimensions.

# The critical random lattice and representation counts

Fix \(k\ge3\), put \(d=k-1\), \(m=k-2\), and let \(A\) be uniformly sampled from the \(k\)-subsets of \([q]\). Suppose \(h/q^{1/m}\to\tau\in(0,\infty)\). Write \(T_h=\binom{h+d}{d}\), and let \(C_j(A,h)\) count the sums with exactly \(j\) representations by weak compositions of \(h\) on \(A\). Draw independent \(X,G\) with laws
\[
 \mathbb P(X\in dx)=k!(1-x_d)\mathbf1_{0<x_1<\cdots<x_d<1}\,dx,
 \qquad \mathbb P(G=g)=\frac1{\zeta(d)g^d}.
\]
Given \(X\), take the Haar probability law of covolume-one lattices \(M\) in \(X^\perp\), in an orthonormal frame, independently of \(G\) and the radial coordinate of \(X\). In dimension one this is the lattice of spacing one. Use
\[
 \mathcal L=\frac{(\|X\|/G)^{1/m}}{\tau}\,M,\qquad
 \Delta=\{y\in\mathbb R^d:y_i\ge0,\ \sum_i y_i\le1\},\qquad
 r_{\mathcal L}(y)=\#((y+\mathcal L)\cap\Delta).
\]

**Theorem.** Jointly, as \(q\to\infty\),
\[
 \left(\frac{C_j(A,h)}{T_h}\right)_{j\ge1}
 \ \Longrightarrow\
 \left(\frac{d!}{j}\operatorname{vol}_d\{y\in\Delta:r_{\mathcal L}(y)=j\}\right)_{j\ge1}
 \quad\text{in }\ell^1.
\]
The same assertion holds with both arrays multiplied entrywise by \(j\), giving the probability law seen from a uniform composition rather than a uniform sum. In particular,
\[
 \frac{|hA|}{T_h}\ \Longrightarrow\
 d!\int_\Delta\frac{dy}{r_{\mathcal L}(y)}.
\]
The exact probability of no collisions converges to \(\mathbb P(\mathcal L\cap(\Delta-\Delta)=\{0\})\). The next section determines the full critical point process of the primitive active directions and the sharp joint range of the dilute beta law asked about in [Shin, Remark 11.13](https://arxiv.org/abs/2609.01690).

## Distribution of the embedded integer relation lattice

Write the positive increasing gap vector \(z=(a_2-a_1,\ldots,a_k-a_1)=gp\), with \(p\) primitive and \(g>0\). Each gap vector occurs for exactly \(q-z_d\) translations. The saturated orthogonal lattice \(\Lambda_p=p^\perp\cap\mathbb Z^d\) has covolume \(\|p\|\): append to a basis of its kernel an integer Bézout vector \(u\) with \(p\cdot u=1\). The resulting integral basis has determinant of magnitude one and perpendicular height \(1/\|p\|\).

We use the rank-\((d-1)\) case of [Horesh-Karasik, Theorem 3.2(3) and Lemma 2.5(2)](https://arxiv.org/pdf/2012.04508) for these oriented primitive hyperplane lattices. Give each lattice the orientation corresponding to its signed normal \(p/\|p\|\). The theorem for full homothety classes, not just rotationally identified shapes, gives spherical direction together with the Haar fiber of full covolume-one lattices. Radial interval differences from the covolume cutoffs supply the factor \(r^{d-1}dr\); the constant for signed primitive vectors is the Euclidean volume factor divided by \(\zeta(d)\). Equivalently the invariant fiber volume \(\prod_{i=2}^{d-1}\zeta(i)\) cancels all but \(\zeta(d)\) in their ambient constant. These facts also follow from their [primitive-vector theorem B(3)](https://arxiv.org/pdf/1903.01560). For \(d=2\) the rank-one fiber is deterministic and elementary primitive-vector Riemann sums suffice.

At each fixed \(g\), apply this convergence to \(p/(q/g)=z/q\) in the increasing cone, weighted by \(1-z_d/q\). Convergence on radial, direction and fiber rectangles with null boundaries gives this bounded weight by approximation; an origin cutoff can first be discarded using the elementary ball count. The \(g\)-th contribution divided by \(\binom qk\) tends to
\[
 \frac{k!}{\zeta(d)g^d}(1-x_d)\,dx
\]
times the Haar fiber probability. There is no escape in \(g\), since the probability of \(g>B\) is \(O_k(\sum_{g>B}g^{-d})\) by the count of multiples and their at most \(q\) translations. Hence \(X=z/q\), the gcd and the normalized embedded lattice have the joint limit stated above. Dividing the original lattice by \(h\) multiplies the normalized fiber by \(\|p\|^{1/m}/h\), which tends to \((\|X\|/G)^{1/m}/\tau\). Keeping the embedded rotations is important: the simplex is fixed in ambient coordinates.

## Exact grid fibers and convergence of all representation counts

Delete the first weak-composition coordinate, which is determined by the others. Scaled compositions are exactly \(\Delta\cap h^{-1}\mathbb Z^d\). The fiber through grid point \(y\) is precisely the set \((y+h^{-1}\Lambda_p)\cap\Delta\), since the differences are integral before scaling and orthogonal to \(z\). Thus the number of fibers of size \(j\) is the sum of \(1_{\{r(y)=j\}}/j\) over grid points; summing \(1/r(y)\) gives the number of all fibers.

For any compact set of full lattices in this space of embedded hyperplanes and scales, their shortest vector lengths are bounded below. Only uniformly finitely many lattice vectors can meet the compact set \(\Delta-\Delta\). In a local frame, lattice bases can be chosen continuously, and coordinates of all vectors in a slightly larger fixed ball are uniformly bounded. Off finitely many translated simplex facets, the membership of each such translated point is stable under lattice convergence, giving continuity of all the relevant integrals by bounded convergence. For the grid, each possible translate adds only \(d+1\) affine hyperplanes of discontinuity, bounding the number of grid cells intersecting any discontinuity by \(O(h^{d-1})\) uniformly on that compact set. One way to see uniformity is to fix all grid coordinates except a largest-normal coordinate, leaving a bounded number of choices meeting the hyperplane. The normalization \(T_h\sim h^d/d!\) then gives \(O(1/h)\) normalized Riemann error. On the same compact sets only a uniformly bounded collection of \(j\)'s can occur, so the grid error and continuity also hold in \(\ell^1\) for the probability array multiplied by \(j\). Tightness of the lattice laws yields both claims. For the distinct-fiber array a universal tail bound is also available: all fibers larger than \(J\) use at least \(J+1\) compositions each, hence their normalized count sums to at most \(1/(J+1)\).

There is an exact finite expression for the limiting histogram as a function of the lattice. Put \(\mathcal V=\{v\in\mathcal L\cap(\Delta-\Delta):v\ne0\}\), and for \(S\subseteq\mathcal V\) write
\[
 H(S)=\sum_i\max_{v\in S\cup\{0\}}(-v_i)
          +\max_{v\in S\cup\{0\}}\sum_i v_i .
\]
Then
\[
 \sum_{j\ge1}d!\operatorname{vol}\{r_{\mathcal L}=j\}z^{j-1}
   =\sum_{S\subseteq\mathcal V}(z-1)^{|S|}\big(1-H(S)\big)_+^d .
\]
Indeed, expand the product of \(1+(z-1)\mathbf1_{\Delta-v}(y)\) over \(v\ne0\). The intersection with \(\Delta\) is a translated simplex of linear scale \(1-H(S)\) when nonempty. For the exact grid version with \(\mathcal L=h^{-1}\Lambda_p\), use \(\binom{h-hH(S)+d}{d}/T_h\) in its place when \(hH(S)\le h\), and zero otherwise. The thresholds and translation are integral at grid scale.

## Exact collision probabilities and the three-point law

Define \(\rho(v)=\max(\sum_i v_i^+,\sum_i v_i^-)\), with \(v_i^-=\max(-v_i,0)\). Then \(\Delta-\Delta=\{\rho\le1\}\). A nonzero integral displacement of gauge at most \(h\) yields a collision by taking its positive and negative parts and padding the first composition coordinate; the converse is immediate. The indicator of no collision is continuous at lattices with no nonzero point of gauge exactly one, because short lattice vectors vary in local bases. Its discontinuity has probability zero: condition on \(G\), the direction of \(X\), and the Haar lattice in that plane. The remaining radial variable has a continuous density and a given nonzero vector lies on the boundary at at most one scale. This proves the no-collision probability without inferring atom convergence from the size ratio.

For \(k=3\), write gap pair \((a,b)\), \(0<a<b\), and \(B=b/\gcd(a,b)\). The sole primitive relation direction has degree \(B\). In each fiber the points along this direction are a contiguous arithmetic progression. The number of pairs of points \(j\) steps apart in the positive orientation is \(E_j=\binom{h-jB+2}{2}\) for \(h\ge jB\), and zero otherwise, by removing the displacement and padding. A fiber of size \(u\) contributes \((u-j)_+\). Therefore
\[
 |hA|=\binom{h+2}{2}-E_1,\qquad
 C_j=E_{j-1}-2E_j+E_{j+1}.
\]
This finite rank-one mechanism is also in [Shin, the preceding regularity result1.9](https://arxiv.org/abs/2609.01690); the joint critical limiting laws below use the gcd mixture. If \(R=X_2\), its density is \(6r(1-r)\) on \((0,1)\) and the limiting deficit fraction is \((1-R/(G\tau))_+^2\). The limiting histogram is the corresponding sequence of second differences of \((1-jR/(G\tau))_+^2\). For \(z\in[0,1)\), put \(s=\tau(1-\sqrt z)\), \(n=\lfloor1/s\rfloor\), and \(H_n^{(2)}=\sum_{i=1}^n i^{-2}\) (zero if \(n=0\)). The deficit survival function is
\[
 1-\frac{H_n^{(2)}-3ns^2+n(n+1)s^3}{\zeta(2)}.
\]
Indeed the conditional span threshold is \(\min(1,gs)\), with span CDF \(3r^2-2r^3\), and summing separately for \(g\le n\) gives the formula. At \(h/q\to1/2\) the collision probability is \(1-3/\pi^2\).

Run `node check.cjs` for 9,072 exact full-histogram replays and three weighted finite collision counts along \(h=q/2\). This finite check tests the exact three-point identities, not the equidistribution input. Literature context includes [Shin §11](https://arxiv.org/abs/2609.01690) for fixed-order section and rank-one limits, and [Marklof](https://arxiv.org/abs/0902.3557) for an earlier use of random lattices in a different Frobenius statistic. Targeted literature check dated December 18, 2026. No claim of external peer review or priority.

# The marked process and the sharp beta regime

Keep the notation of the previous section. For a nonzero balanced integer relation \(v\) on \(A\), its degree \(\rho_k(v)\) is the sum of its positive coordinates. In the deleted-coordinate parametrization \(v=(-\sum_i w_i,w)\) it equals \(\rho(w)=\max(\sum w_i^+,\sum w_i^-)\). A primitive line means a pair of primitive vectors \(\pm v\), where primitivity excludes integer multiples. Let \(D(A)\) be the smallest nonzero relation degree; \(A\) is not \(B_h\) exactly when \(D(A)\le h\).

**Theorem.**

1. At \(h^m/q\to\lambda\in(0,\infty)\), the point process of all primitive active directions modulo sign, marked by degree divided by \(h\), converges to the primitive lattice vectors in \(\mathcal L\cap(\Delta-\Delta)\) other than zero \(\) modulo sign, marked by \(\rho\). Here \(\tau=\lambda^{1/m}\), and directions can equivalently be mapped back by \(w\mapsto(-\sum_i w_i,w)\). This full marked-direction process is **not Poisson**.
2. For every fixed \(k\ge3\) and every joint sequence \(q,h\to\infty\), conditional on \(D(A)\le h\), the variable \(D(A)/h\) tends to the \(\operatorname{Beta}(m,1)\) law **if and only if** \(h^m=o(q)\). At positive finite critical parameter \(\lambda\) its conditional limiting CDF is \(p_k(\lambda t^m)/p_k(\lambda)\) for \(0\le t\le1\), where \(p_k(\lambda)=\mathbb P(\mathcal L\cap(\Delta-\Delta)\ne\{0\})\) and \(p_k(0)=0\). At \(h^m/q\to\infty\) the conditional limit is the point mass at zero.

## Critical point process and non-Poisson dependence

A scaled primitive relation is primitive in the scaled lattice: the unscaled integer kernel is saturated, so divisibility there is equivalent to divisibility in the ambient integer lattice. In local convergent bases, primitivity of the integer coefficient vector is unchanged. The finitely many vectors in a compact ball around the gauge unit ball thus give continuously varying marked points unless some vector meets the gauge-one boundary. The latter event has probability zero by radial continuity, established in the companion theorem. This proves convergence as finite point measures (and convergence of total count). The marks and directions recover the vectors modulo sign.

For \(m=1\), the number of primitive lines is at most one and has positive chance to be nonzero, which is not a Poisson count. For \(m\ge2\), the total intensity is finite and absolutely continuous in ambient projective vector coordinates away from zero after selecting a representative of each sign class. Indeed the [primitive Siegel mean-value formula](https://www.aimsciences.org/article/doi/10.3934/jmd.2025015) makes the conditional intensity proportional to ordinary \(m\)-dimensional measure on \(X^\perp\). The plane normal has a spherical density. Averaging measures in these planes charges no ambient Lebesgue null set: by polar coordinates, averaging uniform spherical directions in each plane over all uniformly sampled plane normals yields uniform ambient spherical directions; the radial weights \(r^{d-2}\) and \(r^{d-1}\) are mutually absolutely continuous on \(r>0\). The finite mean also follows explicitly below.

All points lie in a single random hyperplane, yet there is positive probability of at least \(d=m+1\) distinct primitive classes: take \(G\) sufficiently large to make the scale small, and choose a Haar neighborhood of the standard lattice with basis vectors and the sum of the first two all inside the gauge ball under scaling. The Haar neighborhood has positive measure, the ball contains a Euclidean neighborhood of zero, and the vectors are distinct and primitive. A Poisson process with the same absolutely continuous intensity almost surely has no linearly dependent \(d\)-tuple of distinct points, by its product factorial moment measure. Thus this lattice process cannot be Poisson. We do not infer this for an arbitrary projection that forgets directions.

## Critical conditional law and why it is never beta

For each \(0<t\le1\), the event \(D(A)/h\le t\) is exactly failure of \(B_{\lfloor th\rfloor}\). The critical collision limit therefore gives the stated ratio, with a positive denominator. Equivalently this counts primitive vectors of gauge at most \(t\) by radial rescaling. Continuity in the parameter follows from the same radial null-boundary argument. In the dilute joint regime \(\lambda\to0\), the uniform counts of [3811](https://github.com/blakestone-x/math/blob/67cd7f007c917e3cd707a7f5cb2e407b6bb432ce/Additive-Sumsets/rank-two-incidence-and-thresholds-3811/theorem.md) give the ratio \(t^m\) for each \(t>0\); the endpoints follow by monotonicity. In addition those uniform error bounds imply
\[
 p_k(s)=C_k s+O_k(s^2)\qquad(s\downarrow0).
\]
Indeed the main term uses \(c_{h,k}\sim C_k h^m\) and the uniform probability error is \(O_k((h^m/q)^2)\). For \(k=4\) the condition \(q\ge C h^2\) on that error holds for sufficiently small \(s\), and for higher \(k\) it follows eventually. For \(k=3\) the bound follows from the rank-one uniform error \(O(h^2q)\) for raw counts and can also be read directly from the explicit CDF.

We show strictly \(p_k(\lambda)<C_k\lambda\) for every \(\lambda>0\). For \(m\ge2\), apply the primitive Siegel formula with signs paired:
\[
 \mathbb E\,\#\{\text{primitive active classes of }\mathcal L\}
 =\frac{\lambda}{2\zeta(m)}
     \mathbb E G\ \mathbb E_X
     \frac{\operatorname{vol}_m((\Delta-\Delta)\cap X^\perp)}{\|X\|}.
\]
Here \(\mathbb E G=\zeta(m)/\zeta(d)\), and the remaining expectation is finite by the integrable radial factor \(1/\|X\|\). This equals \(C_k\lambda\). To see the identification exactly, translate the first coordinate in the ordered chamber, writing the others as a gap vector \(x\). The unimodular change of coordinates leaves the relation equation \(w\cdot x=0\); the free translation interval has length \(1-x_d\). Thus the section weight for a primitive projected normal \(w\) is
\[
 \int_{\{0<x_1<\cdots<x_d<1\}\cap w^\perp}
     \frac{1-x_d}{\|w\|}\,dS_x .
\]
The primitive normal Riemann sum for the sparse coefficient integrates this weight over \(w\in\Delta-\Delta\) with prefactor \(k!/(2\zeta(d))\). Interchange the two section integrations by applying coarea to \(w\cdot x\) in either variable, first with a nonnegative smooth approximate delta. The bounded slices give integrable majorants \(O(1/\|w\|)\) and \(O(1/\|x\|)\), so the same limit is \((2\zeta(d))^{-1}\mathbb E_X[\operatorname{vol}_m((\Delta-\Delta)\cap X^\perp)/\|X\|]\). This is the same \(C_k\) as in the earlier sparse theorem. There is positive chance of multiple primitive classes as proved above, so the probability of at least one is strictly less than its mean.

For \(k=3\), \(m=1\), the explicit formula instead gives
\[
 \frac{p_3(\lambda)}{\lambda}
 =\frac{\lambda}{\zeta(2)}\sum_{g\ge1} f(g\lambda),\qquad
 f(x)=\begin{cases}3-2x,&0<x\le1,\\x^{-2},&x\ge1.\end{cases}
\]
The function is strictly decreasing and has integral 3, so this right Riemann sum is strictly less than \(3/\zeta(2)=C_3\). This handles every \(\lambda>0\), including the range in which collision probability is one.


![Three points at the critical parameter \(\lambda=1/2\): the conditional first-relation CDF is not the uniform CDF of the dilute limit. The solid curve is computed from the exact span and gcd law, not a simulation.](critical-cdf.pdf){width=82%}

Consequently at any finite positive critical parameter the conditional CDF near zero is asymptotic to \((C_k\lambda/p_k(\lambda))t^m\), whose coefficient is strictly larger than one. It is never the beta CDF. In the supercritical regime, for each fixed large critical parameter \(\lambda_0\) choose \(H\sim(\lambda_0 q)^{1/m}\); eventually \(H\le th\) for every fixed \(t>0\). As \(\lambda_0\to\infty\), the limiting lattice scale tends to zero for each outcome, so \(p_k(\lambda_0)\to1\). Thus \(D(A)\le th\) with probability tending to one, establishing the degenerate limit. Finally any non-dilute joint sequence has a subsequence with positive finite or infinite limiting parameter, on which beta convergence is impossible. This proves the iff claim.

This is the sharp range for the conditional first degree in the joint limit with \(h,q\to\infty\). It is not a theorem about which sumset cardinalities have the highest frequency, nor about the support of the four-point spectrum. No external review or historical priority claim.

# Regularity of the critical size law and the diameter threshold

Use the lattice of Section 2, with \(d=k-1\), \(m=k-2\), \(\lambda=h^m/q\), and the gauge ball \(C=\Delta-\Delta\). Write \(Y=d!\int_\Delta r_{\mathcal L}(y)^{-1}dy\).

## The only possible atom is at one

The law of Y on [0,1) is absolutely continuous, and the mass at 1 equals the exact limiting \(B_h\)-probability. The mean of Y is strictly decreasing with \(\lambda\). For every critical sequence the supremum of the probability of any single exact cardinality strictly below the maximum tends to zero. Whenever the limiting mass at 1 is positive, the maximal cardinality is eventually uniquely most frequent.

Fix a plane with positive orthogonal normal, a full lattice M in it and a linear functional \(\eta\) not vanishing on any nonzero vector of M; such \(\eta\) exists by a countable hyperplane avoidance argument. For \(s>0\), every finite nonempty orbit fiber \((y+sM)\cap\Delta\) has a unique point minimizing \(\eta\). Let K_s be the measurable set of these representatives inside \(\Delta\). Its complement in \(\Delta\) is the union of the intersections \(\Delta\cap(\Delta-sv)\) over \(\eta(v)<0\) in M, since precisely those vectors can lower the functional. All sums below are finite after restricting v by \(sv\in\Delta-\Delta\). The identity \(Y(s)=d!\operatorname{vol}_d(K_s)\) follows by integrating \(1/r(y)=\sum_{v:\,y+sv\in\Delta}\mathbf1_{K_s}(y+sv)/r(y)\), then changing variables y+sv=x in each term: the denominator is constant on the fiber, and the number of allowed terms for x is r(x).

For each negative-ordered v, the forbidden intersection is given by
\[
 y_i\ge s v_i^-,\qquad \sum_i y_i\le1-s\left(\sum_i v_i\right)^+.
\]
It shrinks by inclusion as s grows and has positive volume precisely when \(s\rho(v)<1\). Suppose \(s_1<s_2\) and the larger scale has at least one such nondegenerate simplex. Choose one whose value \(b=\sum_i v_i^-\) is smallest among the finitely many nondegenerate simplices at \(s_2\). Then \(b>0\), since a nonzero vector orthogonal to the positive normal has both signs. All larger-scale forbidden simplices, up to null sets, have \(\sum y_i\ge s_2b\). The chosen simplex at \(s_1\) has a strictly positive-volume part with \(s_1b<\sum y_i<s_2b\) because its upper sum bound strictly exceeds \(s_1 b\). It follows that \(Y(s_1)<Y(s_2)\). If \(s_2\) has no nondegenerate simplex, then \(Y(s_2)=1\), and the inequality is strict unless \(Y(s_1)=1\). A fixed vector with \(\eta\)(v)<0 gives a forbidden simplex whose volume tends to that of \(\Delta\) as \(s\downarrow0\), so \(Y(s)\to0\); for each s>0 the finite fiber count is bounded, hence \(Y(s)>0\).

On a fixed compact scale interval separated from zero, only finitely many forbidden simplices enter. Inclusion-exclusion expresses their union volume using intersections with lower-coordinate maxima and upper-sum minimum. Thus \(Y(s)\) is a continuous, finitely piecewise polynomial function of s there, since each intersection volume equals \(d!^{-1}(1-sb_S)_+^d\) for an explicit constant \(b_S\). Strict monotonicity of the nonconstant pieces implies that their derivatives vanish only at finitely many interior points per compact interval. Such a mapping sends an absolutely continuous scale variable to an absolutely continuous law on \(Y<1\): discard the countable breakpoints and critical points and cover the remaining domain by intervals of locally Lipschitz inverse. Conditional on the direction of X, G and the Haar lattice (in an oriented frame), the radial law of X is absolutely continuous; this gives the claimed unconditional statement by mixing. The plateau \(Y=1\) is equivalent to the absence of nonzero gauge-<1 points. Boundary gauge=1 events have probability zero by radial continuity of the scale, so its atom matches exactly the no-collision limit in 3812.

For strict monotonicity of the mean, couple the outcomes with the same (X,G,M) as \(\lambda\) varies. The scale decreases strictly as \(\lambda\) grows. There is positive probability that at both of two prescribed \(\lambda\) values, Y<1: for each plane and lattice M fixed, the radial interval of X extends to zero and has positive density there, hence s is small enough with positive probability. The deterministic strict comparison then proves the strict decrease in expectation.

For the maximum-frequency consequence, let the exact normalized size have law \(\mu\)_q, and let p_q denote \(\mathbb P(B_h)\). Batch 3812 gives \(\mu_q\Rightarrow\mu\) and \(p_q\to\mu\{1\}\); thus the subprobability measure \(\mu_q-p_q\delta_1\), on colliding sets, converges weakly to an atom-free finite measure. If an exact submaximal cardinality retained probability bounded below on a subsequence, take a convergent subsequence of that cardinality divided by the total number of compositions, then use portmanteau on every closed neighborhood of its limit to get an atom. This contradicts atom-freeness. In particular if \(\mu\{1\}>0\), the maximal cardinality eventually strictly beats any other single cardinality. This argument does not rank submaximal cardinalities or give their rate.

## The diameter constant and sharp atom cutoff

For a centrally symmetric convex body B in an m-dimensional Euclidean space let \(\operatorname{cd}(B)\) be the infimum of covolumes of full lattices avoiding \(\operatorname{int}(B)\) except zero. Define
\[
 C_*=\inf_{0<\xi_1<\cdots<\xi_d=1}
 \frac{\operatorname{cd}(C\cap\xi^\perp)}{\|\xi\|}.
\]
Then the minimum diameter \(D_k(h)\) of an integer k-element \(B_h\) set satisfies
\[
 \lim_{h\to\infty}\frac{D_k(h)}{h^{k-2}}=C_*.
\]
The atom at 1 in the preceding regularity result is positive precisely when \(\lambda<1/C_*\); at equality it vanishes. In particular there is a sharp critical-mode regime below the diameter cutoff, with no conclusion about the other popular values. By the previously known exact diameter formulas \(C_*=1\) for k=3 and \(C_*=\tfrac12\) for k=4 (the latter by Shin’s A227589 result, [Shin](https://arxiv.org/abs/2609.01690)). The infimum is a variational constant, not claimed explicit in higher dimension.

Each section contains a fixed Euclidean ball in its plane, hence Minkowski's convex-body theorem applied to that ball gives a uniform positive lower bound for the admissible covolumes; \(\|\xi\|\le\sqrt d\). Finiteness follows by scaling any full lattice in any one section. Translate a finite \(B_h\) set to zero, with gap vector z, gcd g and diameter D=z_d. Exact collision avoidance means that \(h^{-1}(z^\perp\cap\mathbb Z^d)\) has no nonzero point of gauge <=1. Its covolume is \(\|z\|/(g h^m)=(D/h^m)\|\xi\|/g\), where \(\xi=z/D\). Therefore \(D/h^m\ge C_*\) without any limiting assumption.

If \(\lambda<1/C_*\), choose \(\xi\) in the strict cone and a lattice in \(\xi^\perp\) avoiding the interior of C and with covol strictly less than \(\|\xi\|/\lambda\). This is possible directly from the double infimum. Taking \(t<1\) sufficiently close to one, its covol is still below \(t\|\xi\|/\lambda\). Dilate to this target covol; then its nonzero vectors have gauge strictly greater than one. This gives a valid sample \(X=t\xi\), G=1 and a lattice shape from the Haar bundle of 3812. It is an interior support point of that law (the X density is strictly positive there, Haar has full support and G=1 has positive mass), and strict avoidance persists in an open neighborhood by local lattice bases and finite short-vector enumeration. Therefore the limiting \(B_h\) probability is positive. Take q integer with \(h^m/q\to\lambda\); for every sufficiently large h some \(B_h\) set occurs in [q], so \(\limsup D_k(h)/h^m\le1/\lambda\). Let \(\lambda\uparrow1/C_*\) and combine with the pointwise lower bound.

When \(\lambda\ge1/C_*\), each sampled X=t\(\xi\) with t=X_d<1 and G>=1 gives covol \(t\|\xi\|/(G\lambda)<C_*\|\xi\|\le\operatorname{cd}(C\cap\xi^\perp)\). There must be a nonzero lattice point strictly inside C, including at equality of the parameters. This proves the threshold assertion. The method concerns rank-(k-2) sublattices and integer diameter. Related simplex-packing constants for finite groups are a different problem, see [Kovačević-Tan](https://arxiv.org/abs/1610.01341).


## Further consequences: support at and above the threshold

For each fixed direction \(\xi\), G and normalized embedded M, the conditional scale has strictly positive density on a nonempty interval \((0,s_{\max})\), because \(X_d\in(0,1)\) with positive conditional radial density. Thus by continuity, \(Y(s)\to0\) at zero, and monotonicity, its conditional support is a closed interval starting at zero. Their mixture also has support \([0,y_*]\), where \(y_*=\operatorname{ess\,sup}Y\): every interval contained in \((0,y_*)\) receives positive conditional mass for a positive-measure collection of conditional parameter choices, chosen to have upper endpoint above the interval.

Write \(\lambda_*=1/C_*\). For \(\lambda>\lambda_*\) the upper support is strictly separated from one:
\[
 y_*\le 1-\left(1-(\lambda_*/\lambda)^{1/m}\right)^d<1.
\]
Indeed if a lattice has covolume D and smallest nonzero gauge r, scaling it by \(1/r\) gives a lattice admissible for the interior of C, so \(r\le (D/\operatorname{cd}(C\cap X^\perp))^{1/m}\). Here that ratio is at most \(\lambda_*/\lambda\). Taking the negative-oriented representative of a shortest vector gives one excluded simplex of normalized volume \((1-r)^d\), proving the bound. For \(\lambda<\lambda_*\), the atom at one already gives \(y_*=1\).

At \(\lambda=\lambda_*\), although the atom vanishes, \(y_*=1\) still. In the model coupled with any \(\lambda'<\lambda_*\), the event that \(Y_{\lambda'}=1\) has positive probability and at \(\lambda_*\) the rescaled lattice then has minimal gauge at least \(t=(\lambda'/\lambda_*)^{1/m}\). For \(t\ge1/2\), all lattice vectors in C are separated by a uniform positive Euclidean distance, by equivalence of the gauge and Euclidean norm, and the Euclidean boundedness of C gives a uniform finite bound \(O_d(1)\) on their number. Each excluded simplex has normalized volume at most \((1-t)^d\), so \(Y_{\lambda_*}\ge1-O_d((1-t)^d)\) on a positive-probability event. Take \(\lambda'\uparrow\lambda_*\). Thus the regime boundary is visible both in the atom and in the support.

# Fixed-order collision density and the parity obstruction

## Question 2: positive rational limit, not eventually monotone

Let \(h\ge2,\ k\ge3\) be fixed, and \(N(q)\) count the \(k\)-subsets of \([q]\) that are not \(B_h\), i.e. two different weak \(k\)-compositions of \(h\) yield the same sum. Let \(P=\{x:0<x_1<\cdots<x_k<1\}\) and let \(\mathcal D\) be the primitive integer vectors up to sign with \(\sum_i d_i=0,\ 1\le\sum_i d_i^+\le h\) and \(d^\perp\cap P\ne\varnothing\). Then
\[
 \lim_{q\to\infty}\frac{qN(q)}{\binom qk}
 = k!\sum_{d\in\mathcal D}
 \frac{\operatorname{vol}_{k-1}(d^\perp\cap P)}{\|d\|_2}.
\]
The limit is finite positive and rational. To prove it, cancel the common summands from any collision and replace the resulting vector by its primitive multiple; conversely every relation of this degree pads to a collision. Distinct vectors in \(\mathcal D\) define distinct hyperplanes, whose pair intersections contain \(O(q^{k-2})\) points in the box by solving for two coordinates. A section meeting \(P\) has full relative dimension; counting its lattice points in \(qP\) gives a leading term equal to the displayed section volume divided by the covolume \(\|d\|_2\) (the primitive normal ensures this), with \(O(q^{k-2})\) boundary error by fixed lattice fundamental cells. Replacing the upper strict inequality by \(\le q\) only costs \(O(q^{k-2})\), since any \(d^\perp\) in the sum meets the interior and is not the top face. Relations that do not meet \(P\) can never appear on strictly increasing positive tuples even with last coordinate \(q\): scaling the tuple by \(1/(q+1)\) puts it in \(P\). A rational polytope's normalized volume is rational by triangulation in a rational lattice basis. Positivity follows already from the hyperplane \(2x_2=x_1+x_3\).

For \((h,k)=(2,4)\), the resulting convergent sequence is not eventually monotone. The five relations listed in Question 2 correspond, on positive consecutive gaps \(x,y,z\), to the three pair-equalities and two sum-equalities \(x=y+z\) and \(z=x+y\). In the equalities' union, the three pairwise intersections and the triple intersection are the same all-equal triple. The two sum cases are disjoint; each intersects only the equality of its two smaller gaps, at span \(4t\) for \(t\ge1\). A fixed span \(s\) has \(q-s\) placements. The exact generating function is therefore
\[
 \sum_{q\ge0}N(q)t^q=
 \frac{t}{(1-t)^2}\left[
 \frac{3t^3}{(1-t)(1-t^2)}
 +\frac{2t^4}{(1-t^2)^2}
 -\frac{2t^3}{1-t^3}-\frac{2t^4}{1-t^4}\right].
\]
At \(t=1\) the first two polar terms are \(2(1-t)^{-4}-(101/12)(1-t)^{-3}\); at \(t=-1\) its double term is \(-\frac18(1+t)^{-2}\), and all other roots of unity contribute at most simple poles. Hence
\(N(q)=q^3/3-53q^2/24+(C-(-1)^q/8)q+O(1)\) for a constant \(C\). In particular \(f(q)=qN(q)/\binom q4=8-5/q+(D-3(-1)^q)/q^2+O(q^{-3})\), so \(f(q+1)-f(q)=(5+6(-1)^q)/q^2+O(q^{-3})\). The signs eventually alternate: the answer is negative even to eventual monotonicity. The limit 8 itself was already calculated in the source.


## Exact periodic decision procedure

For every fixed (h,k), N(q) is an exact quasipolynomial. Apply finite inclusion-exclusion to the relation hyperplanes within the ordered simplex with strict lower and adjacent inequalities and inclusive top. Each intersection is counted by taking its closed rational section and excluding the disallowed facets by inclusion-exclusion, even if an intersection lies in one of those facets. Each term is an Ehrhart quasipolynomial. Their periods have a computable common multiple from their vertices. On each residue modulo this period, multiply the difference of consecutive f values by the two positive binomial denominators. The result is a fixed polynomial in q, whose eventual sign is determined by its leading nonzero term (or identically zero). Thus the eventual sign pattern of all increments is periodic and decidable for each fixed (h,k), even though monotonicity does not hold in general.

Run [the exact finite replay](https://github.com/blakestone-x/math/blob/3bc9bf8dc2288d46bb85eaf44c569b31c9c2faa5/Additive-Sumsets/collision-density-and-parity-3803/check.cjs) with Node.js to compare inclusion-exclusion with direct counting through q=35. It is not used for the infinite proofs. Related-text comparison dated 18 December 2026. Gadagkar's [aiXiv preprint](https://aixiv.online/abs/2612.03488) addresses the separate multiplicity problem in Question 4; we make no novelty claim for its independent rediscovery.

# Uniform dilute counting

Independently cold audited. This extends [the fixed-order answer](https://github.com/blakestone-x/math/blob/3bc9bf8dc2288d46bb85eaf44c569b31c9c2faa5/Additive-Sumsets/collision-density-and-parity-3803/theorem.md), not an unrestricted growing-h theorem about frequency rankings.

Companion strengthening of the fixed-order answer to [Awan et al. Question 2](https://arxiv.org/html/2611.07303v2). Let \(k\ge3\) be fixed and \(N_{h,k}(q)\) count \(k\)-sets in \([q]\) that are not \(B_h\). Let \(c_{h,k}\) be the constant of the fixed-order section formula. We prove
\[
 c_{h,k}\sim C_k h^{k-2}\quad(h\to\infty),\qquad
 \frac{N_{h,k}(q)}{\binom qk}\sim \frac{C_kh^{k-2}}q
 \quad(h\to\infty,\ h^k=o(q)).
\]
This is the total non-\(B_h\) density, not a claim about consecutive most frequent cardinalities when \(h\) grows.

Put \(V=\{v\in\mathbb R^k:\sum_i v_i=0\}\), \(\Lambda=V\cap\mathbb Z^k\), \(d=k-1\), \(K=\{v\in V:\sum_i v_i^+\le1\}\), and \(P=\{x:0<x_1<\cdots<x_k<1\}\). Endow \(V\) with Lebesgue measure \(\lambda_\Lambda\) normalized so a fundamental cell of the lattice \(\Lambda\) has volume 1. For \(v\ne0\), write \(F(v)=\operatorname{vol}_{k-1}(P\cap v^\perp)/\|v\|_2\), with Euclidean section volume, and define
\[
 C_k=\frac{k!}{2\zeta(k-1)}\int_K F(v)\,d\lambda_\Lambda(v).
\]
This integral is finite and positive. In fact \(F(v)\ll_k\|v\|^{-1}\); and an open set of directions near \((1,-2,1,0,\ldots,0)\) has section interior and positive volume. The factor 2 passes from signed vectors to relation lines.

## Primitive Riemann sum

The function \(F\) is homogeneous of degree -1. Away from zero it is continuous except potentially when its section lies in a facet of the closed ordered simplex (equivalently at normals parallel to specific facet normals). To see this, project a section locally along a coordinate where the normal is bounded away from zero; solve for that coordinate, and use dominated convergence on the projection box. The boundary inequalities can be equalities on a set of positive projected volume only if their facet contains the full section hyperplane. This gives Riemann integrability away from zero, including the cut-off at the polytope \(K\). The singularity at zero does not affect the Riemann limit: dyadic annuli and lattice cell comparison show \(\sum_{0<\|v\|\le R,v\in\Lambda}\|v\|^{-1}\ll_k R^{d-1}\) for \(R\ge1\), and \(d\ge2\). Applying the ordinary Riemann sum to \(F(v/T)\) off a small ball about zero and then letting that ball shrink gives
\[
 A(T):=\sum_{v\in\Lambda,\ 0<\sum v_i^+\le T} F(v)
 = T^{d-1}\left(\int_K F(v)\,d\lambda_\Lambda(v)+o(1)\right),
 \qquad A(T)\ll_k T^{d-1}.
\]
The primitive means ordinary coordinate gcd one, equivalently indivisibility in \(\Lambda\) since it is saturated. Möbius inversion and homogeneity give a primitive signed sum \(\sum_{\ell\le h}\mu(\ell)\ell^{-1}A(h/\ell)\). After division by \(h^{d-1}\), terms are dominated by \(O_k(\ell^{-d})\), and each fixed \(\ell\) has the Riemann limit above times \(\mu(\ell)/\ell^d\). Therefore the primitive limit picks up \(1/\zeta(d)\). Now \(c_{h,k}=k!/2\) times the primitive signed sum by the fixed-order result, proving the first equivalent.

## Uniform estimate for relation hyperplanes

For \(2\le h\le q\) we have the actual error bound
\[
 N_{h,k}(q)=\frac{c_{h,k}}{k!}\,q^{k-1}
             +O_k(h^{2k-2}q^{k-2}).
\]
There are \(O_k(h^{k-1})\) primitive relation directions of degree at most \(h\), since one coordinate is determined by the others and all are bounded by \(h\). Distinct relations intersect in \(O_k(q^{k-2})\) points, uniformly, by assigning all but the two coordinates determined by an invertible minor. It suffices to bound the one-plane lattice count uniformly to the same per-plane error.

For a primitive normal \(u\), project by deleting a coordinate of maximal size \(D=\max|u_i|\), \(1\le D\le h\). Points integral after recovering that coordinate are those satisfying one linear congruence in the retained \(k-1\) coordinates modulo \(D\). That congruence is surjective because \(\gcd(u_i)=1\). Thus the projected lattice consists of \(D^{k-2}\) residue classes modulo the rectangular sublattice \(D\mathbb Z^{k-1}\). The projected section is a bounded polytope in \([0,q]^{k-1}\) with at most \(k+1\) facets. For any residue class, counting by cubes of side \(D\) yields volume divided by \(D^{k-1}\) with error \(O_k((1+q/D)^{k-2})\): a boundary facet lies on one affine hyperplane, and cubes meeting it have only a bounded number of choices along its largest normal coordinate after specifying the other cube coordinates. This is uniform in all slopes and covers missing or included boundary faces. Hyperplanes missing the open ordered simplex contribute exactly zero as in the fixed-order proof. Summing over classes gives error \(O_k(q^{k-2})\) since \(D\le q\). The projected volume equals the Euclidean section volume times \(D/\|u\|\), and the projected lattice density is \(1/D\), giving the stated main term. Pairwise intersection errors yield the uniform bound above. Dividing by the main term \(h^{k-2}q^{k-1}\) leaves relative error \(O_k(h^k/q)\); also \(\binom qk\sim q^k/k!\).

The source's most-frequent-count theorem operates under a separate growing-order regime and does not give this limiting total-density constant. No priority claim.

For k=3 and k=4, [the improved low-dimensional incidence bound](https://github.com/blakestone-x/math/blob/3bc9bf8dc2288d46bb85eaf44c569b31c9c2faa5/Additive-Sumsets/most-frequent-thresholds-question-one-3808/theorem.md) extends the equivalent to h=o(q) and \(h^2\)=o(q), respectively. In the first case the source's k=3 exact constants also give \(C_3=3/\zeta(2)\). Related-text and attribution check 18 December 2026.

# Rank two and the most-frequent-size threshold

## Basic single-relation counting and the exact three-point threshold

A nonzero relation is a balanced vector \(u\in\mathbb Z^k\) with \(u\cdot A=0\); active means primitive up to sign and degree \(d(u)=\sum_i u_i^+\le h\). If there is exactly one active primitive line of degree \(s\), translation by its primitive vector along each fiber connects all degree-\(h\) representations on that line. Indeed the allowed lattice points along that line form an interval, by nonnegativity. Its unit edges, across all fibers, are exactly the \(M_{h-s,k}\) common paddings. Hence \(|hA|=M_{h,k}-M_{h-s,k}=P_{h-s+1}\); if no line is active the cardinality is \(P_0\). All outsider cardinalities require at least two active lines. This is also the source's Lemma 3.6.

For \(k=3\), normalize \(A=\{0,a,b\}\) with \(\gcd(a,b)=1\). There is only one primitive relation line; its degree is \(b\) from \(b a=a b\), or directly from coefficients \((b-a,-b,a)\). Thus all possibly attained cardinalities are precisely the \(h\) proposed ones. For \(q\ge h+2\), taking \(\{1,2,s+1\}\) for \(2\le s\le h+1\) realizes all of them. For \(q=h+1\) normalized diameter is at most \(h\) and \(P_0\) is absent. This proves exactness.

## Many primitive relation planes of each degree

For \(k\ge4\), and large \(s\ge2\), choose positive integers \(p,r\) in a fixed small interval around \(s/2\), and take
\[
 p x_1+(s-p)x_4=r x_2+(s-r)x_3
\]
with all additional coefficients zero. Each has degree \(s\) and is primitive exactly when \(\gcd(p,r,s)=1\). The planes are different for different such ordered pairs because their positive/negative pattern is fixed and their degree is the same. Write \(T\asymp s\) for the number of integers in the interval. The number of pairs failing primitivity is at most \(\sum_{\ell\mid s,\ \ell\ {\rm prime}}(T/\ell+1)^2\). Since \(\sum_{n\ge2}1/n^2<1\) and the correction is \(O(T\log s+\log s)\), at least \(c s^2\) pairs are primitive for all sufficiently large \(s\), uniformly in its prime factors.

For parameters \(p/s,r/s\) in a sufficiently small fixed neighborhood of \(1/2\), every plane has section volume bounded below uniformly on the open increasing simplex \(P=\{0<x_1<\cdots<x_k<1\}\). At \(p=r=s/2\), take a strictly increasing interior point with first four coordinates equally spaced and the rest above the fourth. Solve the linear equation for the first coordinate in a small fixed box in the remaining coordinates; strict order and interior margins persist by continuity in the coefficients, giving a uniform projected \((k-1)\)-volume. The normalized volume \(\operatorname{vol}_{k-1}(P\cap u^\perp)/\|u\|_2\) is therefore \(\gg_k 1/s\). For finitely many smaller \(s\), the primitive relation vector \((s-1,-s,1,0,\ldots)\) has positive section volume. The total normalized sectional volume of selected planes of every degree \(2\le s\le h\) is thus at least a fixed positive constant depending only on \(k\).

The per-degree witness bound is used with the stronger rank-two incidence estimate below. The exact three-point threshold follows from the rank-one classification without an incidence estimate.

Independently reconstructed in two parallel proofs and cold audited. This strengthens the earlier [threshold bounds](https://github.com/blakestone-x/math/blob/3bc9bf8dc2288d46bb85eaf44c569b31c9c2faa5/Additive-Sumsets/most-frequent-thresholds-question-one-3808/theorem.md); the [growing-order constant](https://github.com/blakestone-x/math/blob/3bc9bf8dc2288d46bb85eaf44c569b31c9c2faa5/Additive-Sumsets/growing-order-collision-density-3809/theorem.md) is unchanged.

This strengthens the companion answer to [Awan et al. §5.2 Question 1](https://arxiv.org/html/2611.07303v2). For fixed \(k\ge4\) we prove
\[
 q_0(h,k)=O_k(h^{2k-4}).
\]
In addition for every fixed \(k\ge3\), \(h\to\infty\) and \(h^{k-2}=o(q)\) suffice for
\[
 \frac{N_{h,k}(q)}{\binom qk}\sim \frac{C_k h^{k-2}}q
\]
with the companion primitive-integral constant. The exact \(k=3\) popular-size threshold remains \(h+2\). These are not sharpness claims about \(q_0\) at \(k\ge4\). This proof uses many relation planes per degree and the one-plane volume estimate from the companions.

## Counting rank-two saturated sublattices by height

For \(n\ge3\) let \(L\) range over saturated rank-two sublattices of \(\mathbb Z^n\) (integer points of rational planes), and write \(D(L)\) for the Euclidean covolume in the plane. Then
\[
 \#\{L:D(L)\le X\}\ll_n X^n,\qquad
 \sum_{D(L)\le X}D(L)^{-2}\ll_n X^{n-2}\quad(X\ge1).
\]
For an elementary proof, choose a shortest nonzero \(u\in L\); it is primitive in \(L\), and extends to a lattice basis. Choose a companion \(v\) completing that basis, and shift by integer multiples of \(u\) so \(|v_\parallel|\le |u|/2\) along \(u\). Then \(|v_\perp|=D(L)/|u|\); also \(|v|\ge|u|\), so \(|v_\perp|\ge(\sqrt3/2)|u|\). Thus \(|u|\ll\sqrt X\). For dyadic \(R\le|u|<2R\), there are \(O_n(R^n)\) choices for \(u\). Each \(v\) is in a cylinder along \(u\), longitudinal size \(O(R)\) and transverse radius \(O(X/R)\), so there are \(O_n(R(X/R)^{n-1})\) integer choices by enclosing the unit cubes at the candidate lattice points in the enlarged cylinder. Both dimensions are bounded below at this scale, so enlargement changes only constants. Every \(L\) appears among these bases, and summing \(O_n(X^{n-1}R^2)\) over dyadic \(R\ll\sqrt X\) proves the first bound. The second follows by dyadic summation since \(n-2>0\); all heights are at least 1 as witnessed by a nonzero integral minor of the basis.

## Orthogonal integer counts and incidence

Fix \(k\ge4\) and put \(n=k-1\). An increasing \(k\)-set \(A\subset[q]\) is specified by its translation \(a_1\) and translated coordinates \(x=(a_2-a_1,\ldots,a_k-a_1)\) with \(0<x_1<\cdots<x_n<q\). Delete the first coordinate of each balanced relation vector, obtaining an integer normal in \(\mathbb Z^n\), of length \(O_k(h)\) if active. This identification is invertible because the deleted coordinate is minus the sum of all the retained ones. Distinct primitive lines remain distinct.

A set with at least two active lines supplies a saturated rank-two plane \(L\) generated over the reals by any pair of such lines. Each such plane has \(D(L)\ll_k h^2\) by the area of the parallelogram of the two active vectors. For any fixed plane admitting two such independent short vectors, the number of active lines lying in it is \(O_k(h^2/D(L))\): use the two vectors' sublattice with fundamental cells of diameter \(O_k(h)\), count points in each index-coset by area of cells in an enlarged radius-\(O_k(h)\) disk, and multiply by the index.

For each such plane, all possible \(x\) lie in \(L^\perp\). Let \(B\) be the two-row matrix of an integral basis of \(L\). Its largest absolute \(2\)-minor \(\Delta\) satisfies \(\Delta\asymp_n D(L)\) by the sum-squares formula for the area. Delete the corresponding two coordinates to project \(L^\perp\). The image of the integer lattice \(L^\perp\cap\mathbb Z^n\) is a sublattice of \(\mathbb Z^{n-2}\) of index exactly \(\Delta\), containing \(\Delta\mathbb Z^{n-2}\): if \(M\) is the corresponding \(2\times2\) invertible block, the other coordinates \(y\) must satisfy \(Ny=0\) in \(\mathbb Z^2/M\mathbb Z^2\), and then the omitted two are uniquely determined integers. The latter congruence is surjective, since the rows forming \(L\) are an integral basis of a primitive sublattice and extend to the rows of a unimodular matrix, so \(B:\mathbb Z^n\to\mathbb Z^2\) is surjective. The quotient has order \(\Delta\), proving both assertions. For \(q\ge\Delta\), count by residue classes modulo \(\Delta\) to obtain \(O_n(q^{n-2}/\Delta)\) possible projected points, even without imposing increasing order. Indeed there are \(\Delta^{n-3}\) classes and each has \(O_n((q/\Delta)^{n-2})\) points of the box. The unprojected tuple is unique, and the translation has at most \(q\) choices. Hence the plane is met by \(O_k(q^{k-2}/D(L))\) sets.

Every active line of every set with at least two active lines belongs to at least one such plane for that set. Counting line incidences via planes therefore overcounts, which is safe. When \(q\ge C_k h^2\), the previous bounds give total incidence on such sets
\[
 O_k\!\left(h^2 q^{k-2}
      \sum_{D(L)\le C_k h^2}D(L)^{-2}\right)
 =O_k(h^{2k-4}q^{k-2}).
\]

## Consequences

For each degree \(2\le s\le h\), the companion threshold proof supplies selected primitive planes of that degree with total normalized ordered section volume uniformly bounded below. Their summed incidence is at least \(c_k q^{k-1}-O_k(h^{k-1}q^{k-2})\) by the uniform single-plane estimate. Subtract the incidence bound above to leave one-line sets. Each degree is represented more often than any outsider once \(q\) exceeds a sufficiently large constant times \(h^{2k-4}\), since the total number of all outsiders is bounded by the same multi-line incidence. The no-line size is also more frequent, since the union of relation planes has \(O_k(h^{k-1}q^{k-1})\) points by fixing all but one coordinate, much smaller than \(\binom qk\) after choosing the constant (for \(k=4\) and higher, \(2k-4\ge k-1\)). This proves the new threshold.

For aggregate density, the same incidence bound gives
\[
 N_{h,k}(q)=\frac{c_{h,k}}{k!}q^{k-1}
   +O_k(h^{2k-4}q^{k-2})
\]
for \(k\ge4\) and \(q\ge C_k h^2\), combining the boundary errors \(O_k(h^{k-1}q^{k-2})\). Divide by the main term, using \(c_{h,k}\sim C_k h^{k-2}\), to obtain relative error \(O_k(h^{k-2}/q)\). The case \(k=3\) has no multiple-line sets and its error is \(O(h^2q)\) as previously noted. Thus every fixed dimension has the natural sparse regime in the stated sense.

# Local and global laws for differences

Addresses both the local counting and distributional parts of [Awan, Miller, Nguyen, Senger and Wong, §5.2 Question 3](https://arxiv.org/html/2611.07303v2), for fixed \(h\ge2,k\ge3\). The already-solved Question 4 about multiplicities is distinct. Independently cold audited. No priority or external-review claim.

Write \(D_h=\{v\in\mathbb Z^k:\sum_i v_i=0,\ 0<d(v):=\sum_i v_i^+\le h\}\), and let \(U_h\subset D_h\) be the primitive vectors, **with both signs**, where primitive means \(\gcd(v_i)=1\). Let \(P=\{x\in\mathbb R^k:0<x_1<\cdots<x_k<1\}\), and set
\[
 S_u(y)=\frac{\operatorname{vol}_{k-1}(P\cap\{x:u\cdot x=y\})}{\|u\|_2}.
\]
For every integer \(t\ne0\), uniformly in \(t\) and \(q\ge k\), the source's count satisfies
\[
 N_{h,k}(t;q)=q^{k-1}
 \sum_{u\in U_h}
 \sum_{\substack{1\le c\le \lfloor h/d(u)\rfloor\\ c\mid t}}
 S_u\!\left(\frac{t}{cq}\right)+O_{h,k}(q^{k-2}).
\]
At \(t=0\), replace the inner sum by one term at \(y=0\) and retain one sign representative of every primitive line. The open simplex convention matters at zero.

**Proof.** The possible differences of distinct weak compositions are exactly \(D_h\), since any nonzero balanced vector of allowed degree may be padded by a common weak composition. For each \(v=c u\), the equation \(v\cdot a=t\) admits integer solutions only when \(c\mid t\), and then its vectors lie in an affine translate of \(\Lambda_u=\{a\in\mathbb Z^k:u\cdot a=0\}\). Primitivity gives an integer translator via Bézout, and the covolume of \(\Lambda_u\) in its hyperplane is \(\|u\|_2\). For \(t\ne0\) all planes from this signed list are distinct, even parallel ones, since a different positive multiplier for a fixed primitive normal has different nonzero offset. At zero deduplicate as stated. Distinct nonparallel planes have \(O(q^{k-2})\) common points in the integer box \([1,q]^k\) by solving linearly for two coordinates. Thus union versus sum costs \(O_{h,k}(q^{k-2})\).

For a fixed section, count using cells of the affine lattice, of fixed diameter. The only discrepancy between \(q^{k-1}S_u(t/(cq))\) and the section count comes from cells intersecting its boundary and cells on the optional face \(x_k=q\). Each section's boundary facets lie in intersections with the finitely many fixed simplex facet hyperplanes scaled by \(q\), giving a boundary strip of volume \(O_{h,k}(q^{k-2})\) in the section plane, uniformly in translating the section; for distinct parallel facet and slice their intersection is empty. A slice could coincide with a simplex facet only at \(t=0\) and when \(u\) is an adjacent equality normal (balanced \(u\) cannot be parallel to the exterior faces at \(x_1=0\) or \(x_k=q\)); the counting and open section both vanish in this case. If the slice is lower dimensional at an extreme, its count is \(O(q^{k-2})\). This proves the uniform formula.

Each \(S_u\) is piecewise polynomial of degree at most \(k-1\). One way to compute it is to slice the closed ordered simplex, then omit faces wholly excluded by strict ordering. Between successive values of \(u\cdot x\) at the simplex vertices, the section's vertices are affine functions of the slice parameter, found by intersecting the edges; triangulate its constant combinatorial type. All candidate breakpoint values are the integers \(0,\sum_{i=j}^k u_i\), including repeats. For nonzero \(y\) the section volume is continuous, including at breakpoints: an endpoint jump in section volume would require an entire parallel facet, impossible here away from zero (interior continuity also follows from Brunn concavity of section volume). All formulas are finite for fixed \(h,k\).

## Local residue profiles, universal failure of the unconditioned limit

Let \(L=\operatorname{lcm}(1,\ldots,h)\), \(0<|\sigma|<h\), and \(t_q=\lfloor\sigma q\rfloor\). On any infinite subsequence with \(t_q\equiv b\pmod L\), the normalized counts \(q^{-(k-1)}N_{h,k}(t_q;q)\) converge to the displayed sum with \(c\mid b\) and slice arguments \(\sigma/c\). These conditional profiles are piecewise polynomial. The unconditioned normalized sequence does **not** converge at any such \(\sigma\).

For irrational \(\sigma\), residues of \(\lfloor\sigma q\rfloor\) hit every class modulo \(L\) infinitely often, by density modulo one of \(\sigma q/L\). For rational \(\sigma=u/v\) in lowest terms, residues recur periodically with period \(vL\), and residue zero occurs. Some residue is not divisible by \(h\), either since \(0<|\sigma|<h\) when \(\sigma\) is integral, or since the increments take two consecutive values when it is not integral. Compare residue zero with a residue not divisible by \(h\): all terms are nonnegative, all are present at zero, and a strictly positive term for \(c=h\), \(u=\pm(e_k-e_1)\) with sign of \(\sigma\) is lost in the other residue (its slice corresponds to \(0<x_k-x_1=|\sigma|/h<1\)). The loss from this one term is at least \((1-|\sigma|/h)(|\sigma|/h)^{k-2}/(k-2)!\), obtained by integrating the free first coordinate and the ordered interior coordinates at fixed span. Thus the two limits differ. The method also gives fixed-nonzero-\(t\) limits via the corresponding one-sided slices as \(t/q\to0^\pm\), with zero separate.

## Random difference point measures and their expectations

For a uniform \(k\)-set \(A\subset[q]\) write the scaled counting measure of distinct differences as \(\mu_q=\sum_{s\in hA-hA}\delta_{s/q}\). Let \(U\) be the increasing order statistics of \(k\) i.i.d. uniform variables on \([0,1]\). Then as random finite measures in the weak topology,
\[
  \mu_q\ \Rightarrow\
  \delta_0+\sum_{v\in D_h}\delta_{v\cdot U}.
\]
Indeed the normalized order statistics converge (by grid Riemann sums, or by sampling independently from the grid and conditioning on no repeats). For any two vectors in \(D_h\cup\{0\}\), coincidence of their dotted values cuts a hyperplane, and hence has probability zero for \(U\) and probability \(O_{h,k}(1/q)\) for the integer sample by solving for one coordinate. Outside the finite union of exceptional events, each vector contributes one distinct atom. The map from \(U\) to the displayed finite sum is continuous when using multiplicities, so convergence follows. Expected measures converge too, by the uniform bound \(|D_h|+1\). Apart from the atom at zero, the limiting expected measure has density \(k!\sum_{v\in D_h}S_v(y)\) (use the same section definition for any nonzero \(v\)); this is the coarea formula for the order-statistics density \(k!\) on \(P\). The local arithmetic nonconvergence therefore persists even though the distributional measure converges.

Prior-art search: source gives an \(O(q^{k-1})\) upper bound but asks these dependences. Targeted December 18 check found earlier Question 4 answers [Nistal](https://nist.al/projects/conjecture-lab/) and [Gadagkar](https://aixiv.online/abs/2612.03488), not the Question 3 result stated here. Techniques are standard fixed-dimensional lattice counting, and no historical priority is asserted.

# Exact modal transition for three points

Let \(A\) be uniform among three-element subsets of \([q]\), let \(h\ge2\), and let the frequency of a cardinality be the number of such \(A\) giving that size of \(hA\). Let \(D_h=\binom{h+2}{2}\) be the maximum possible size; a *mode* is a cardinality with maximum frequency (ties allowed). As \(h\to\infty\), the first integer \(q\) at which \(D_h\) is a mode, and the first integer \(q\) from which it remains a mode, both equal
\[
 h+\sqrt{\zeta(2)h}+O(\log h).
\]
In fact for all sufficiently large \(h\) these two onset integers coincide: as \(q\) grows the maximum cardinality enters the modes exactly once, thereafter staying the unique mode except possibly at that entry. In contrast, the unordered list of all \(h\) intended cardinalities is already realized at \(q=h+2\), as in 3808; their ordering by frequency was not part of that threshold.

More precisely, uniformly in integer \(h\ge 2\sqrt q\) as \(q\to\infty\), the most frequent *nonmaximal* label has frequency
\[
 \frac{q^2}{2}-q^{3/2}+o(q^{3/2}).
\]
Every maximizer among the nonmaximal labels comes from a prime normalized diameter \(b\sim \sqrt q\).

## Exact labels and their counting formula

Every three-set uniquely has the form \(s+g\{0,a,b\}\) with \(0<a<b\), \(\gcd(a,b)=1\), and integers \(s,g\ge1\). Its weak-composition fiber relation has primitive displacement \((b,-a)\) in the two nonzero coordinates (interchanging their names if needed); its degree is \(b\). The edges joining two compositions a primitive step apart number \(\binom{h-b+2}{2}\) when \(b\le h\), and zero otherwise, by padding the two disjoint-support endpoint vectors. Each fiber is an interval along the primitive line and these edges are a path, so the deficit from \(D_h\) is exactly that number. Equivalently this is the classical three-point rank-one formula, also in [Shin, the preceding regularity result1.9](https://arxiv.org/html/2609.01690v1). In particular distinct \(2\le b\le h\) give distinct nonmaximum cardinalities.

There are \(\varphi(b)\) choices for \(a\), and for each \(g\) exactly \((q-gb)_+\) choices for \(s\). Thus the frequencies of the exact nonmaximal label for \(b\le h\) and the maximum label are respectively
\[
 f_b(q)=\varphi(b)\sum_{g\ge1}(q-gb)_+,\qquad
 A_h(q)=\sum_{b>h} f_b(q).
\]
Awan et al., Remark 5.2, already use the normalized-span enumeration for aggregate \(B_h\) frequency. We use it here to compare individual modes.

## Prime diameters support the nonmaximum mode

Let \(\theta=\{q/b\}\) and \(W_b=q^2/2-qb/2+b^2\theta(1-\theta)/2\). Summing the arithmetic progression gives \(f_b=(\varphi(b)/b)W_b\). For \(2\le b\le q\), \(W_b\le q^2/2-3qb/8\), as \(b^2\theta(1-\theta)/2\le qb/8\). Also \(f_b\le(1-1/b)q^2/2\) since every \(b\ge2\) has a prime divisor at most \(b\). By Bertrand's postulate there is a prime \(b\in[\sqrt q,2\sqrt q]\) for all sufficiently large \(q\) (taking an integer floor in the postulate if necessary and using \(b>\lfloor\sqrt q\rfloor\)). For \(h\ge2\sqrt q\) it is admissible, and directly \(f_b=q^2/2-O(q^{3/2})\). The two upper bounds imply each maximizing \(b\) is between positive constant multiples of \(\sqrt q\). A composite \(b\) has a prime divisor at most \(\sqrt b\), so \(f_b\le(1-1/\sqrt b)q^2/2\), which loses \(\gg q^{7/4}\) in that range. Thus the maximizing label comes from a prime.

In the comparable range \(b\asymp\sqrt q\) a prime has
\[
 f_b=\frac{q^2}{2}-\frac{q^2}{2b}-\frac{qb}{2}+O(q)
 =\frac{q^2}{2}-\frac{q^{3/2}}{2}\left(\frac{\sqrt q}{b}+\frac b{\sqrt q}\right)+O(q).
\]
The prime number theorem ensures an available prime \(b=(1+o(1))\sqrt q\). Indeed for every fixed \(\epsilon>0\) a prime occurs between \(\sqrt q\) and \((1+\epsilon)\sqrt q\) eventually, so the least one above \(\sqrt q\) has the claimed ratio. The elementary inequality \(u+u^{-1}\ge2\) and its strictness away from \(u=1\) prove both asymptotics. The estimates just used are uniform across all \(h\ge2\sqrt q\), since the upper bounds do not use \(h\) and the same prime benchmark is admissible for all such \(h\).

## Sharp modal onset and permanence

Near onset \(q=h+L<2(h+1)\), so only dilation \(g=1\) is possible for \(b>h\), yielding \(A_h(q)=\sum_{h<b<q}\varphi(b)(q-b)\). For real \(q\) use the same formula with \((q-b)_+\). The elementary estimates, uniformly for \(1\le L\le q/2\), are
\[
 A_h(q)=\frac{qL^2}{2\zeta(2)}+O(q L\log(2q)+L^3),\qquad
 \sum_{h<b<q}\varphi(b)=\frac{qL}{\zeta(2)}+O(q\log(2q)+L^2).
\]
For completeness, insert \(\varphi(b)=b\sum_{d\mid b}\mu(d)/d\). For weight \(w(b)=b(q-b)\), the count along one residue class modulo \(d\) differs from \(d^{-1}\) times the total integer sum by \(O(qL)\): the discrepancy of the residue count on any initial segment of integers is \(\le1\), and summation by parts bounds the weighted error by the endpoint weight plus its total variation, both \(O(qL)\). (The weight is nonnegative and decreasing in this window.) With weight \(w(b)=b\) the error is \(O(q)\). Summing after multiplication by \(1/d\) gives the displayed logarithmic errors. Replacing the truncated sum \(\sum_{d\le q}\mu(d)/d^2\) by \(1/\zeta(2)\) changes each main term by \(O(1/q)\) times the total weight. Finally the elementary unrestricted weighted sums are \(qL^2/2+O(qL+L^3)\) and \(qL+O(q+L^2)\).

At \(L=\sqrt{\zeta(2)h}\pm C\log h\), taking fixed sufficiently large \(C\), these estimates give
\[
 A_h(q)\gtrless q^2/2\ \text{by at least a constant times }q^{3/2}\log q
\]
with the corresponding upper/lower sign. The conclusion follows by writing the main gap as \(\frac{q}{2\zeta(2)}(L^2-\zeta(2)q)\), noting \(q-h=O(\sqrt h)\). At the upper benchmark \(A_h\) beats all competitors, since \(f_b\le q^2/2\). At the lower benchmark it loses to the prime benchmark. Integer rounding of the benchmarks is harmless.

There is no later loss or earlier appearance outside the benchmark interval. For fixed \(b\), \(f_b(q)/q^2\) is nondecreasing for all real \(q>0\) and, wherever differentiable,
\[
 0\le\frac{d}{dq}\frac{f_b(q)}{q^2}
   =\frac{\varphi(b)\lfloor q/b\rfloor\big(b(\lfloor q/b\rfloor+1)-q\big)}{q^3}
 \le\frac1q .
\]
The last inequality follows from \(\lfloor q/b\rfloor b\le q\) and \(\varphi(b)\le b\le q\) whenever the derivative is nonzero. Its continuous pieces join at multiples of \(b\). The same monotonicity holds for \(A_h(q)/q^2\), as a locally finite sum. Thus it stays above \(1/2\) beyond the upper benchmark. Below the lower benchmark its normalized value is at most \(1/2-c\log h/\sqrt h\). For \(h<q\) in this lower region the prime benchmark yields a competitor at least \(1/2-O(h^{-1/2})\) in normalized frequency, uniformly, since \(q\sim h\). For \(q\le h\) no maximum label occurs.

Inside the benchmark interval, at all noninteger \(q\),
\[
 (A_h/q^2)'=q^{-2}\sum_{h<b<q}\varphi(b)-2 A_h/q^3 \gg q^{-1/2}.
\]
For large \(h\) this exceeds \(1/q\) throughout the interval. By the piecewise derivative bounds the gap between the normalized maximum label and the maximum over all competitor labels is strictly increasing there. In detail, partition any interval at the finitely many breakpoint integers, where all functions are continuous, and apply the common upper derivative bound to every competitor and the strict common lower bound to \(A_h/q^2\). Thus the gap crosses zero once on the real interval. This proves the assertion for integer \(q\) including possible equality at one integer only. No complete ordering among the remaining exact labels is asserted.

## Context

Source check 18 December 2026: [Awan et al., arXiv:2611.07303v2, Remark 5.2 and Question 1](https://arxiv.org/html/2611.07303v2) derive the three-point aggregate failure constant and study the unordered popular values. [Shin, §11](https://arxiv.org/html/2609.01690v1) has the fixed-order label coefficients and rank-one deficits. These are prior and do not supply the moving-order exact mode comparison above. No priority or external-review claim. Nothing here determines a four-point frequency ranking.

# References and exact replays

1. Saad A. Awan, Steven J. Miller, Linh Nguyen, Steven Senger and Elvis Wong. [Gaps in the Most Frequent Sizes of Integer Sumsets](https://arxiv.org/abs/2611.07303), v2, 2026. See the questions in Section 5.2.
2. Henry Shin. [Iterated-sumset spectra: The complete exponent law and its rank geometry](https://arxiv.org/abs/2609.01690), 2026. Section 11, especially the preceding regularity result1.6, Proposition 11.8, the preceding regularity result1.9, Corollary 11.10, and Remark 11.13.
3. Tal Horesh and Yakov Karasik. [Equidistribution of primitive lattices in Euclidean space](https://arxiv.org/abs/2012.04508), v2, 2021. Theorem 3.2(3) and Lemma 2.5(2). Also [Equidistribution of primitive vectors and the shortest solutions to their GCD equations](https://arxiv.org/abs/1903.01560), Theorem B(3).
4. Jens Marklof. [The asymptotic distribution of Frobenius numbers](https://arxiv.org/abs/0902.3557), for related random-lattice methods in a different statistic.
5. Rajath Gadagkar. [Resolution of Question 4 on Sumset Multiplicity Limits](https://aixiv.online/abs/2612.03488), December 2026.

The [critical companion packet](https://github.com/blakestone-x/math/blob/3bc9bf8dc2288d46bb85eaf44c569b31c9c2faa5/Additive-Sumsets/critical-window-random-lattice-law-3812/theorem.md) gives exact independent arithmetic tests of 9,072 three-point histograms. The [parity check](https://github.com/blakestone-x/math/blob/3bc9bf8dc2288d46bb85eaf44c569b31c9c2faa5/Additive-Sumsets/collision-density-and-parity-3803/check.cjs) counts all four-element examples through (q=35); the [three-point threshold check](https://github.com/blakestone-x/math/blob/3bc9bf8dc2288d46bb85eaf44c569b31c9c2faa5/Additive-Sumsets/most-frequent-thresholds-question-one-3808/check.cjs) verifies finite samples of the onset. These computational tests are not hypotheses of the infinite laws. The figure is evaluated from the closed formula in the text. Repository review version, not external peer review or publication priority.
