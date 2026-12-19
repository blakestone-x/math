---
title: 'Limiting Betti numbers of random projective monomial curves'
subtitle: 'A fixed-degree limit law and the exact four-mark Cohen--Macaulay density'
date: 'Internal review draft | 19 December 2026'
geometry: 'margin=27mm'
fontsize: 11pt
documentclass: article
colorlinks: true
linkcolor: blue
urlcolor: blue
---

**Abstract.** Fix the number of marks in a primitive projective monomial curve and choose the interior exponents uniformly at each integer degree. We prove joint convergence in total variation of the ordinary Betti vector, over any fixed coefficient field, and convergence in law of the rescaled multigraded Betti counting measures. Both limits are given by a finite fiber algorithm on a Haar-random lattice with independent continuous weights. With probability tending to one, every positive Betti bidegree has a single contribution of rank one, and the multigraded Betti numbers do not depend on the coefficient field. For four marks, this answers the existence question of Li and Roberts about the law of the number of generators, with no mass at infinity. The limiting proportion of arithmetically Cohen--Macaulay curves is exactly \(3/\pi^2\). The same fraction has three minimal defining equations. The new limit theorem does not evaluate the individual masses above three or give a growth rate for the divergent mean.

# Model and results

Let \(k=m+2\ge4\) be fixed, \(b\) tend through the positive integers, and choose uniformly
\[
0=p_0<p_1<\cdots<p_m<p_{m+1}=b,\qquad
\gcd(p_1,\ldots,p_m,b)=1 .
\]
Over a field \(F\), let \(R_b\) be the homogeneous coordinate ring of the curve parametrized by \(U^{b-p_i}V^{p_i}\). Give \(X_i\) bidegree \((1,p_i)\), so the two coordinates of a monomial of exponent \(q\) are \((\sum_i q_i,\sum_i p_iq_i)\). Write \(\beta_{j,(h,a)}\) for its multigraded Betti ranks as a module over \(F[X_0,\ldots,X_{m+1}]\). For \(j\ge1\), put
\[
\mathcal B_{j,b}=\sum_{h,a}\beta_{j,(h,a)}
 \delta_{(h/b^{1/m},\,a/b^{1+1/m})}.
\]
The Betti numbers in homological degree zero are deterministic, with a single unit at the origin.

**Theorem 1 (all fixed numbers of marks).** The ordinary Betti vector converges in total variation over each fixed field, and the vector of finite measures \((\mathcal B_{j,b})_{1\le j\le k-1}\) converges jointly in distribution for the weak topology of finite measures. The limit described in Section 3 is almost surely finite and is independent of the field. With probability tending to one, at each positive bidegree the finite curve has either no Betti contribution or a single contribution of rank one in one homological degree, over every field simultaneously. No rate or moment convergence is asserted.

**Theorem 2 (four marks).** In \(\mathbb P^3\), the limiting arithmetically Cohen--Macaulay (ACM) probability is \(3/\pi^2\). The number of minimal homogeneous equations has a limiting probability distribution on the finite integers, with masses zero at two and \(3/\pi^2\) at three. For limiting normalized interior marks \(0<x<y<1\), the conditional ACM probability is
\[
\frac{\log P\,\log(1-P)+2\operatorname{Li}_2(P)}{2\zeta(2)},
\qquad P=\frac{x(1-y)}{y(1-x)} .
\]
Conditioning is in the sense of the joint limit, or equivalently averaging over fixed weight windows with null boundary and positive volume; it is not a deterministic assertion about individual weight sequences.

Li and Roberts posed the fixed-\(\mathbb P^3\) density and generator-distribution questions explicitly in their presentations [1--3]. Their numerical ACM evidence was about \(30\)--\(31\%\), compared with our \(30.396355\ldots\%\). Their separate experiments for the other masses and for the median and mean are not exact evaluations in this paper. We do show that the limiting mean is infinite. The fixed-dimension model is different from Reid and Roberts's count allowing the embedding dimension to vary [1,4].

# The joint fixed-degree lattice model

Put \(w=(p_1/b,\ldots,p_m/b)\), \(W=(0,w,1)\), and
\[
\Gamma_p=\{v\in\mathbb Z^m:p\cdot v=0\bmod b\},
 \qquad L_b=b^{-1/m}\Gamma_p .
\]
Primitivity gives index \(b\), hence \(L_b\) has covolume one. For all integer degrees tending to infinity, \((w,L_b)\) converges to independent ordered uniforms and Haar probability on unimodular lattices. For \(m=2\) use Lee--Marklof, Theorem 1.2 [5]; for \(m\ge3\) use El-Baz--Huang--Lee, Theorem 1.1 [6]; the underlying qualitative theorem is due to Einsiedler--Mozes--Shah--Shapira [7]. To see the projection, use the affine-lattice block form of their horosphere quotient: the projection onto the first \(m\) coordinates of the integer row lattice before the affine part is forgotten is
\[
 b^{1/m}\mathbb Z^m+b^{1/m-1}\mathbb Zp .
\]
Its dual is \(b^{-1/m}\Gamma_p\) by pairing first with \(b^{1/m}\mathbb Z^m\) and then the additional generator. Projection pushes the invariant affine measure to Haar on the base; duality preserves Haar. The ordered open simplex has positive volume and null boundary, permitting the restriction. In particular, the theorem is not restricted to prime degrees and is not a degree-averaged result.

# Betti numbers from a finite collection of fibers

## The kernel lattice and simplicial complexes

For a general lattice \(L\) and weights \(W=(0,w,1)\) write
\[
T_W v=\bigl(-(1-w)\cdot v,\ v_1,\ldots,v_m,\ -w\cdot v\bigr),
 \qquad M=T_WL .
\]
The image of \(T_W\) is the Euclidean subspace \(K_W=\ker(\mathbf 1,W)\); \(M\) is a full lattice in it. In the finite arithmetic model, \(M=b^{-1/m}(K_W\cap\mathbb Z^k)\), because the endpoint coordinates are forced by the two equalities and integral precisely for the congruence lattice. Thus a monomial fiber, in scaled coordinates, is exactly
\[
 \mathcal F(q)=(q+M)\cap\mathbb R_{\ge0}^k
\]
for \(q\) on the nonnegative scaled integer mesh. Its points share height \(H=\mathbf 1\cdot q\) and value \(A=W\cdot q\); these are the coordinates of the rescaled Betti measure. Distinct cosets may have the same real \((H,A)\) for a general \(M\). The measure definition below sums over cosets rather than requiring their real values to be distinct.

For each fiber take the union of simplices on the supports of its points, where the support is the set of strictly positive coordinates. The standard squarefree divisor complex formula gives the rank at that bidegree as the dimension of reduced homology in degree \(j-1\) [8,9]. Indeed the bidegree part of the Koszul complex has one basis vector for each subset of \(j\) variables whose product divides some fiber monomial; its coefficient in the semigroup ring is unique when it exists. The differential deletes elements with the ordinary incidence signs. This proves the formula, including in positive characteristic.

## Locally uniform height bound

If a positive-height fiber has nonzero reduced homology, it has no strictly positive point (which would supply the full simplex), and for every coordinate there is a point missing it (else the support complex is a cone at that vertex). In a compact chart of weights and lattices with distinct weights, take \(R\ge1\) uniformly bounding the Euclidean covering radius of \(M\) in \(K_W\). Such a bound follows, for example, by half the sum of the lengths of a continuously varying basis. Let \(\eta>0\) be a uniform lower bound for the separation of distinct \(W_i\).

Choose \(x\) in the fiber and \(i\) with \(x_i\ge H/k\). Choose \(y\) missing \(i\); some \(j\ne i\) has \(y_j\ge H/k\). Their midpoint has coordinates \(i,j\) at least \(H/(2k)\). Set the remaining \(k-2\) entries of a perturbation to \(2R\) and choose its \(i,j\) entries to make its sum and weighted sum zero. In the two-by-two system the determinant has magnitude at least \(\eta\); the two entries have magnitude at most \(2R(k-2)/\eta\), since all \(W_\ell\) lie in \([0,1]\). If
\[
 H>2k\bigl(R+2R(k-2)/\eta\bigr),
\]
the perturbed point has every coordinate greater than \(R\). It lies in \(x+K_W\), so its nearest point in \(x+M\) is strictly positive, a contradiction. The bound depends only on the local chart, not on the mesh or coefficient field.

## Reconstruction and stability

For almost all \((W,L)\), every coordinate of every nonzero \(T_Wv\), \(v\in L\), is nonzero. Each condition for a fixed integer basis label is a proper hypersurface in a local lattice chart (each linear functional is nonzero for interior weights); the union is countable. Fix such a generic point. On a neighborhood choose \(B\) continuously with \(L=B\mathbb Z^m\); write \(D=T_W B\). Height and bounded local inverses imply a uniform finite bound on integer labels of differences of two points of any fiber with nonzero reduced homology. To avoid height constraints at the stability boundary, take a bound with strict slack and use the same finite label box throughout a smaller neighborhood.

At the generic point, a contributing fiber has a unique point \(q^{(i)}\) missing coordinate \(i\): two points missing it would differ by a nonzero kernel vector with zero coordinate. Using \(q=q^{(0)}\), let \(q^{(i)}=q+Dn_i\), with \(n_0=0\). It follows that
\[
 q_i=-(Dn_i)_i \quad (0\le i\le m+1).
\]
Enumerate the finitely many possible tuples of labels \(n_i\), reconstruct \(q\), and test feasibility of the selected points and of the other labels \(n\) with \(q+Dn\ge0\). More precisely, first restrict to reconstructed heights at most a fixed threshold strictly above the uniform necessary bound and not equal to any of the finitely many reconstructed heights at the given generic point. Then a second, possibly larger fixed finite box contains all feasible labels, since any point has coordinates between zero and its height. For every candidate point and tested label,
\[
 (q+Dn)_i=\bigl(D(n-n_i)\bigr)_i.
\]
A zero is therefore forced by the labels alone when \(n=n_i\); all other signs at the generic point are strict and persist nearby. This also handles finite arithmetic instances approaching that point: \(D\) takes integer labels into their scaled integer mesh, hence reconstructed \(q\) lies on that mesh. Within the finite boxes, the uniqueness on each coordinate face persists. The tuple and anchor therefore identify a contributing coset uniquely, both at the limit and in these nearby arithmetic models.

For \(H>0\) the missing sets of the distinct points of a contributing fiber are consequently disjoint nonempty blocks partitioning the \(k\) coordinates. If there are \(r\) points, their \(r\) support simplices have nonempty common vertex for each proper nonempty subcollection, but none for the full collection. The nerve is the boundary of an \((r-1)\)-simplex. The nerve lemma applies because every nonempty simplex intersection is contractible. Thus this fiber contributes one unit in homological degree \(r-1\) and none elsewhere, over every field. Conversely, whenever all coordinate faces have representatives and there is no fully positive point, this block argument gives a unit for \(H>0\). The origin contributes only to degree zero; a tuple of all-zero labels gives \(q=0\), and cannot introduce a spurious positive-height fiber.

This is the promised finite algorithm. Betti ranks are locally constant, and the finitely many atom locations vary continuously. On the full-measure set just analyzed, nearby arithmetic inputs also have the asserted simultaneous field-independence. Applying the joint limit of Section 2 (or taking an almost-sure coupling in the metrizable parameter space) proves weak convergence of the finite measures and pointwise convergence of the probability of every ordinary vector. The limiting vector has finite entries almost surely. Truncating its countable support at any finite subset of mass arbitrarily close to one yields total variation. In particular there is no escaping probability placed at an infinite number of equations.

# The exact four-mark atom

For a curve, the monomials of a given residue \(p\cdot y\bmod b\), where \(y\) comprises interior exponents, form a module over the endpoint polynomial ring. Its bidegrees identify it, after a translation and division of both endpoint costs by \(b\), with a monomial ideal in two variables. In a residue, the ideal is principal exactly when a representative simultaneously minimizes \(\ell(y)=w\cdot y\) and \(u(y)=(1-w)\cdot y\) among nonnegative representatives. If every ideal is principal, the coordinate ring is free over the endpoints and is ACM. Conversely, if one ideal is not principal, take consecutive minimal exponent pairs \((a,d),(c,e)\) ordered by increasing first exponent and decreasing second, so \(a<c\) and \(d>e\). The monomial \(X^{c-1}Y^d\) in the ideal is not in \(Y\) times the ideal, but its multiple by \(X\) is. Thus the pair of endpoints, a homogeneous system of parameters, is not regular. This proves the criterion directly. The classical homogenized Apery construction is another formulation [9,10].

## A full-measure rank-two chart

Use basis columns \(v_1=(a,-b_0)\), \(v_2=(-c,d)\), with all four parameters positive, \(b_0,c<\min(a,d)\), and \(ad-b_0c=1\). First ignore the weights and use only the single cost \(z_1+z_2\). On this chart, \(a\) is the least positive first coordinate of a mixed-sign lattice vector \((A,-B)\) with \(B>0\) and \(A-B>0\). To see this, write the vector as \(n v_1+j v_2\). If \(n,j\le0\), the sum cost is not positive. If \(n\le0,j>0\), its first coordinate is negative. If \(n>0,j\le0\), its first coordinate is at least \(a\). Finally if \(n,j>0\), its negative second coordinate requires \(j<n\) by \(b_0<d\); its first coordinate is at least \(na-(n-1)c\ge a\). The same characterization with the two coordinates exchanged determines \(d\). In the full-measure class of lattices with no nonzero horizontal or vertical vector, each such extremal coordinate determines its vector uniquely. Hence the chart is injective almost everywhere in the lattice quotient.

The normalized chart density computed below, integrated over \(0<r,s<1,\ s<z<1/r\), has total mass
\[
 \frac1{2\zeta(2)}\int_0^1\int_0^1\frac{-\log(rs)}{(1-rs)^2}\,dr\,ds=1.
\]
Indeed expand \((1-rs)^{-2}\); the \(j\)-th term, indexed with powers \(j\ge0\), integrates to \(2/(j+1)^2\). This establishes full Haar measure without assuming the chart exhaustive.

For this chart the half-open broken rectangle
\[
 D=\bigl([0,a)\times[0,d)\bigr)\ \text{with }[a-c,a)\times[d-b_0,d)\text{ removed.}
\]
has exactly one representative of each coset in the nonnegative orthant. Subtract \(v_1\) if the first coordinate is at least \(a\), \(v_2\) if the second is at least \(d\), or \(v_1+v_2\) in the removed corner. Each step preserves nonnegativity and reduces the sum by a fixed positive amount. Two points of \(D\) cannot have difference \(nv_1+jv_2\ne0\): if the coefficients have opposite signs or one is zero, one coordinate difference has magnitude at least \(a\) or \(d\). If both are positive and unequal, the larger coefficient similarly gives first-coordinate difference at least \(a\) or second-coordinate difference at least \(d\). If both equal a positive integer, the larger point is in the removed corner. Negation handles both negative. Thus the representative is unique and strictly minimizes the sum cost.

With the two costs \(l(z)=xz_1+yz_2\) and \(u(z)=(1-x)z_1+(1-y)z_2\), the same reductions strictly decrease both exactly when \(r=b_0/a<x/y\) and \(s=c/d<(1-y)/(1-x)\). If the first inequality reverses strictly, the coset containing \((a,0)\) and \((0,b_0)\) has no common minimizer: \((0,b_0)\) is in \(D\), hence the unique sum-cost minimizer, while \((a,0)\) is strictly better for one cost. For the other inequality use \((0,d)\) and \((c,0)\). Equality walls carry zero probability under independent continuous weights and Haar. This proves the needed event characterization. In a nearby discrete lattice the two columns have mesh coordinates, as do these axial witnesses. The same strict-inequality argument applies directly to every such lattice; alternatively one can use the generic continuity argument above. The discrete L-shape is classical [10]. The strict ACM and non-ACM decisions exhaust limiting mass, which proves convergence of the ACM indicators and the conditional assertion without a mesh approximation.

## Haar integration

Set \(r=b_0/a,\ s=c/d,\ z=a/d\). Then \(s<z<1/r\), and \(0<r<x/y,\ 0<s<(1-y)/(1-x)\). The two other positive-cost inequalities follow from these since \(x<y\). Use the invariant hypersurface measure from \(da\,db_0\,dc\,dd\,\delta(ad-b_0c-1)\); ambient Lebesgue measure and determinant are invariant under left/right special linear multiplication. The full quotient covolume in this measure is \(\zeta(2)\): write first column \(u\), second \(t u+Ju/\|u\|^2\) where \(J\) rotates by \(+\pi/2\). Tracking the determinant parameter gives \(d^2u\,dt\). With \(\theta=\arg u,\ y_0=1/\|u\|^2\) this is \((1/2)d\theta\,dt\,dy_0/y_0^2\); standard modular reduction puts \(t+iy_0\) in the fundamental region of hyperbolic area \(\pi/3\), and the central matrix \(-I\) reduces angle length from \(2\pi\) to \(\pi\). Hence mass \(\pi^2/6\). No extra sign factor: the basis chart has a fixed positive first and second diagonal and one representative per lattice. Changing variables to \(r,s,z,a d\) yields normalized density
\[
 \frac{dr\,ds\,dz}{2\zeta(2)z(1-rs)^2}.
\]
The \(z\) integral is \(-\log(rs)\). For fixed \(r,s\), the allowed \((x,y)\) form the triangle with vertices \((0,0),(1,1)\), and \((r(1-s)/(1-rs),(1-s)/(1-rs))\). The probability under density 2 is \((1-r)(1-s)/(1-rs)\). Thus
\[
\mathbb P(\mathrm{ACM})=(2\zeta(2))^{-1}
  \int_0^1\int_0^1\frac{(1-r)(1-s)(-\log(rs))}{(1-rs)^3}\,dr\,ds.
\]
Expanding \((1-rs)^{-3}=\sum_{j\ge0}\binom{j+2}{2}(rs)^j\) by Tonelli, the \(j\)-th paired term equals \((j+1)^{-2}-(j+2)^{-2}\). The integral is one. For fixed weights expand \((1-rs)^{-2}\) over \(r\in[0,x/y],s\in[0,(1-y)/(1-x)]\); the integrated term is \(P^j[-\log P/j+2/j^2]\) for \(j\ge1\), giving the indicated dilogarithm.


## Two versus three generators

On a strict ACM chart for the finite integer lattice, restore integer units in \(a,b_0,c,d\). The three reductions by \(v_1,v_2,v_1+v_2\) become homogeneous binomials whose interior pure monomials are \(X_1^a,X_2^d,X_1^{a-c}X_2^{d-b_0}\). The other monomial in each binomial contains endpoint variables: the two strict decreases in the costs are positive multiples of the degree, exactly the two added endpoint powers. Every monomial reduces to one whose interior exponent is the unique same-residue point of \(D\); its two endpoint exponents are then fixed by its semigroup bidegree. Thus these three binomials generate the homogeneous toric ideal.

They are minimal. Every proper divisor of any of their three pure interior monomials has its interior vector in \(D\). This divisor is alone in its semigroup bidegree: any distinct monomial in that bidegree either has the same interior vector and same endpoint exponents (so was not distinct), or reduces from outside \(D\) using at least one reduction, thereby strictly increasing the endpoint exponents, impossible for a pure interior terminal monomial. Therefore such a divisor never occurs with nonzero coefficient in an ideal element. In particular no element of the homogeneous maximal ideal times the toric ideal can have a nonzero coefficient at any of the three pure interior monomials. The three binomials thus give independent classes in the ideal modulo that product. The strict chart is open and has full limiting probability among ACM inputs, as shown above. A non-ACM curve in this model needs more than three ideal generators, by Li and Roberts [3, Section 2(4)]. This proves both generator-count limits.


## The mean is not finite in the four-mark limit

The limiting distribution of the number of generators has infinite mean, even when the weights are restricted to a sufficiently small open neighborhood of \((1/3,2/3)\). Consequently the mean of the finite-degree count tends to infinity, as Li and Roberts predicted in [3, Section 3(7)]. The proof does not give its growth rate.

In the rank-two cusp, write the oriented basis as \(v=r e\), \(z=r^{-1}Je+\tau v\), with \(J\) a counterclockwise quarter turn, \(e\) a unit vector near \((1,1)/\sqrt 2\), \(|\tau|<1/4\), and \(r>0\) small. These ranges lie in the interior of the standard modular fundamental region and a fixed angle chart. The quotient Haar density is a constant multiple of \(r\,dr\,d\arg(e)\,d\tau\), as follows either directly from the first-column measure above or by putting the imaginary part of the modular parameter equal to \(r^{-2}\).

For weights near \((1/3,2/3)\) and angles near the stated direction, \(T_Wv\) has signs \((-,+,+,-)\). At the central angle and weight, a positive multiple of \((-3,2)\) is \(Je+t_0 e\) for some \(t_0\) and its lift has signs \((+,-,+,-)\). Both sign patterns persist on fixed small open neighborhoods and for \(t\) in a fixed interval around \(t_0\). For each integer \(n\) with \((n+\tau)r^2\) in that interval, let \(u=T_W(z+n v)\). There are at least \(c_0r^{-2}\) such integers for small \(r\). The two lifts \(u,T_Wv\) are a lattice basis; put \(V=T_Wv\). Every point of the fiber of \(u^+\) is of the form \(u^++i u+jV\) with integers \(i,j\). If \(i\ge1\), on the two negative coordinates of \(u\) the signs of \(V\) are opposite, so no \(j\) makes both nonnegative. If \(i\le-2\), the analogous test uses the positive coordinates of \(u\). For \(i=0\) the negative coordinates force \(j=0\), and for \(i=-1\) the positive coordinates force \(j=0\). The fiber is exactly the two monomials \(u^+,u^-\), contributing one generator. Distinct \(n\) give distinct fibers: identical two-point fibers would have difference vectors equal up to sign, and the coefficient of \(z\) is always \(+1\).

Integrating over \(r\le c_1/\sqrt N\) in this fixed weight and angle window gives \(\Pr(\beta_1\ge N)\ge c_2/N\) for all large \(N\). The harmonic series yields infinite mean, and convergence of bounded truncations followed by their monotone divergence gives \(\mathbb E[\beta_{1,b}]\to\infty\). This is a lower tail bound only, not an asymptotic constant or a statement that the mean grows logarithmically with degree.

# Further consequences and scope

The limiting probability of being ACM exists for every fixed \(m\): the ring has dimension two, is a domain of depth at least one, and by Auslander--Buchsbaum is ACM exactly when \(\beta_{m+1}=0\). Our rank-two integration evaluates that probability for \(m=2\), not for \(m\ge3\).

At a generic fiber contributing in degree one there are exactly two exponents, whose disjoint supports cover all variables. In the finite models the same holds with probability tending to one. Thus, with that probability, the lattice ideal is generic in the sense of Peeva and Sturmfels [11]. Generic lattice ideals already have a deterministic Scarf resolution; the contribution here is their high-probability occurrence and a convergent random Betti law, not a new deterministic resolution theorem.

The statements also hold for a uniform \(k\)-set in \([Q]\), after translating and dividing its differences by their gcd, and scaling by its resulting primitive span \(b\). Each primitive sorted tuple of span \(b\) has \(\sum_{g\ge1:\,gb<Q}(Q-gb)\) lifts, independent of its interior marks. Bounded primitive spans contribute \(O(Q^2)\) lifts and become negligible. Weighted averaging then gives the same limits. Identifying tuples modulo reflection also preserves the limits: at fixed \(b\) only \(O(b^{\lceil m/2\rceil})\) sorted tuples are fixed by reflection, out of \(\gg_m b^m\) primitive sorted tuples. The lower bound follows from the primitive point count \(b^m\prod_{p\mid b}(1-p^{-m})\), removing repeated or zero marks and dividing by \(m!\).

# Verification and outstanding questions

The proofs were independently reconstructed and adversarially checked internally. This is not external peer review or Lean verification. The finite checkers test the discrete scaffold, not convergence and not priority. The pinned [four-mark checker and proof](https://github.com/blakestone-x/math/tree/0519f73588a3236eeb0a5af7194857586880f204/Additive-Sumsets/four-mark-cohen-macaulay-density-3830) compare exact Apery staircases on 11,299 primitive tuples with 4,006 strict-chart decisions. The companion `check-empty-fibers.cjs` compares graph and empty-pair counts exactly on all 493 primitive four-mark tuples through degree 16, on 1,048,840 tested fibers that have no repeated point on a coordinate-zero face. It verifies the first-Betti formula in that scope; it does not test the limiting law or compute higher syzygies. We give no rate of convergence and do not evaluate the atoms above three, the growth rate of the mean, or the limiting median. A targeted literature check on 19 December 2026 did not find a matching probability limit theorem in this model; we do not assert priority.

# References

1. Ping Li and Leslie G. Roberts, *Combinatorics and projective monomial curves*, [slides 12--13](https://www.math.unl.edu/~bharbourne1/slides/aggcaSS/roberts.pdf).
2. Leslie G. Roberts, *The number of generators of the ideal of a projective monomial curve in 3-space*, [Queen's Algebraic Geometry seminar abstract, 23 March 2015](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf).
3. Ping Li and Leslie G. Roberts, *Combinatorics and projective monomial curves*, [2021 PatilFest notes, Sections 2--3 and Table 1](https://siddhartha-gadgil.github.io/DeptWeb/slides/2021-07-PatilFest/slides-Roberts.pdf).
4. Les Reid and Leslie G. Roberts, *Non-Cohen--Macaulay projective monomial curves*, [Journal of Algebra](https://bearworks.missouristate.edu/articles-cnas/993/).
5. Min Lee and Jens Marklof, *Effective equidistribution of rational points on expanding horospheres*, [arXiv:1609.00525, Theorem 1.2](https://arxiv.org/abs/1609.00525).
6. Daniel El-Baz, Bingrong Huang and Min Lee, *Effective joint equidistribution of primitive rational points on expanding horospheres*, [arXiv:1811.04019, Theorem 1.1 and Remark 1.2](https://arxiv.org/abs/1811.04019).
7. Manfred Einsiedler, Shahar Mozes, Nimish Shah and Uri Shapira, *Equidistribution of primitive rational points on expanding horospheres*, [arXiv:1305.2678](https://arxiv.org/abs/1305.2678).
8. Ezra Miller and Bernd Sturmfels, *Combinatorial Commutative Algebra*, Springer, 2005, [Chapter 9, Theorem 9.2](https://pages.uoregon.edu/njp/MS.pdf).
9. Ping Li, D. P. Patil and Leslie G. Roberts, *Bases and ideal generators for projective monomial curves*, [Communications in Algebra 40 (2012), Section 2](https://doi.org/10.1080/00927872.2010.526678).
10. Prashant Chaudhary and Kapil Khandelwal, *Sumsets regularity versus Castelnuovo--Mumford regularity for monomial curves*, [arXiv:2610.24121, Lemma 2.4 and Theorem 4.1](https://arxiv.org/abs/2610.24121).
11. Irena Peeva and Bernd Sturmfels, *Generic lattice ideals*, [J. Amer. Math. Soc. 11 (1998), 363--373](https://doi.org/10.1090/S0894-0347-98-00255-0).

