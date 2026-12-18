# Regularity and phase boundary of the critical random sumset-size law

December 18, 2026. Independently cold audited. Read with [the full embedded-lattice model](../critical-window-random-lattice-law-3812/theorem.md). No external review or priority claim. Here d=k−1, m=k−2, λ=h^m/q is the finite positive critical parameter, C=Δ−Δ for the standard simplex Δ⊂R^d, and the gauge of C is ρ(v)=max(Σv_i^+,Σv_i^-). The limiting random lattice \(\mathcal L=sM\) has \(s=(\|X\|/(G\lambda))^{1/m}\) in \(X^\perp\), with (X,G,M) as in 3812. Write \(Y=d!\int_\Delta 1/r_{\mathcal L}(y)\,dy\).

## Theorem 1: the only possible atom is at one

The law of Y on [0,1) is absolutely continuous, and the mass at 1 equals the exact limiting \(B_h\)-probability. The mean of Y is strictly decreasing with λ. For every critical sequence the supremum of the probability of any single exact cardinality strictly below the maximum tends to zero. Whenever the limiting mass at 1 is positive, the maximal cardinality is eventually uniquely most frequent.

Fix a plane with positive orthogonal normal, a full lattice M in it and a linear functional η not vanishing on any nonzero vector of M; such η exists by a countable hyperplane avoidance argument. For \(s>0\), every finite nonempty orbit fiber \((y+sM)\cap\Delta\) has a unique point minimizing η. Let K_s be the measurable set of these representatives inside Δ. Its complement in Δ is the union of the intersections \(\Delta\cap(\Delta-sv)\) over \(\eta(v)<0\) in M, since precisely those vectors can lower the functional. All sums below are finite after restricting v by \(sv\in\Delta-\Delta\). The identity \(Y(s)=d!\operatorname{vol}_d(K_s)\) follows by integrating \(1/r(y)=\sum_{v:\,y+sv\in\Delta}\mathbf1_{K_s}(y+sv)/r(y)\), then changing variables y+sv=x in each term: the denominator is constant on the fiber, and the number of allowed terms for x is r(x).

For each negative-ordered v, the forbidden intersection is given by
\[
 y_i\ge s v_i^-,\qquad \sum_i y_i\le1-s\left(\sum_i v_i\right)^+.
\]
It shrinks by inclusion as s grows and has positive volume precisely when \(s\rho(v)<1\). Suppose \(s_1<s_2\) and the larger scale has at least one such nondegenerate simplex. Choose one whose value \(b=\sum_i v_i^-\) is smallest among the finitely many nondegenerate simplices at \(s_2\). Then \(b>0\), since a nonzero vector orthogonal to the positive normal has both signs. All larger-scale forbidden simplices, up to null sets, have \(\sum y_i\ge s_2b\). The chosen simplex at \(s_1\) has a strictly positive-volume part with \(s_1b<\sum y_i<s_2b\) because its upper sum bound strictly exceeds \(s_1 b\). It follows that \(Y(s_1)<Y(s_2)\). If \(s_2\) has no nondegenerate simplex, then \(Y(s_2)=1\), and the inequality is strict unless \(Y(s_1)=1\). A fixed vector with η(v)<0 gives a forbidden simplex whose volume tends to that of Δ as \(s\downarrow0\), so \(Y(s)\to0\); for each s>0 the finite fiber count is bounded, hence \(Y(s)>0\).

On a fixed compact scale interval separated from zero, only finitely many forbidden simplices enter. Inclusion–exclusion expresses their union volume using intersections with lower-coordinate maxima and upper-sum minimum. Thus \(Y(s)\) is a continuous, finitely piecewise polynomial function of s there, since each intersection volume equals \(d!^{-1}(1-sb_S)_+^d\) for an explicit constant \(b_S\). Strict monotonicity of the nonconstant pieces implies that their derivatives vanish only at finitely many interior points per compact interval. Such a mapping sends an absolutely continuous scale variable to an absolutely continuous law on \(Y<1\): discard the countable breakpoints and critical points and cover the remaining domain by intervals of locally Lipschitz inverse. Conditional on the direction of X, G and the Haar lattice (in an oriented frame), the radial law of X is absolutely continuous; this gives the claimed unconditional statement by mixing. The plateau \(Y=1\) is equivalent to the absence of nonzero gauge-<1 points. Boundary gauge=1 events have probability zero by radial continuity of the scale, so its atom matches exactly the no-collision limit in 3812.

For strict monotonicity of the mean, couple the outcomes with the same (X,G,M) as λ varies. The scale decreases strictly as λ grows. There is positive probability that at both of two prescribed λ values, Y<1: for each plane and lattice M fixed, the radial interval of X extends to zero and has positive density there, hence s is small enough with positive probability. The deterministic strict comparison then proves the strict decrease in expectation.

For the maximum-frequency consequence, let the exact normalized size have law μ_q, and let p_q denote \(\mathbb P(B_h)\). Batch 3812 gives \(\mu_q\Rightarrow\mu\) and \(p_q\to\mu\{1\}\); thus the subprobability measure \(\mu_q-p_q\delta_1\), on colliding sets, converges weakly to an atom-free finite measure. If an exact submaximal cardinality retained probability bounded below on a subsequence, take a convergent subsequence of that cardinality divided by the total number of compositions, then use portmanteau on every closed neighborhood of its limit to get an atom. This contradicts atom-freeness. In particular if \(\mu\{1\}>0\), the maximal cardinality eventually strictly beats any other single cardinality. This argument does not rank submaximal cardinalities or give their rate.

## Theorem 2: the diameter constant and sharp cutoff for the atom

For a centrally symmetric convex body B in an m-dimensional Euclidean space, with interior taken relative to that space, let \(\operatorname{cd}(B)\) be the infimum of covolumes of full lattices avoiding \(\operatorname{int}(B)\) except zero. Define
\[
 C_*=\inf_{0<\xi_1<\cdots<\xi_d=1}
 \frac{\operatorname{cd}(C\cap\xi^\perp)}{\|\xi\|}.
\]
Then the minimum diameter \(D_k(h)\) of an integer k-element \(B_h\) set satisfies
\[
 \lim_{h\to\infty}\frac{D_k(h)}{h^{k-2}}=C_*.
\]
The atom at 1 in Theorem 1 is positive if and only if \(\lambda<1/C_*\); at equality it vanishes. In particular there is a sharp critical-mode regime below the diameter cutoff, with no conclusion about the other popular values. By the previously known exact diameter formulas \(C_*=1\) for k=3 and \(C_*=\tfrac12\) for k=4 (the latter by Shin’s A227589 result, [arXiv:2609.01690](https://arxiv.org/abs/2609.01690)). The infimum is a variational constant, not claimed explicit in higher dimension.

Each section contains a fixed Euclidean ball in its plane, hence Minkowski's convex-body theorem applied to that ball gives a uniform positive lower bound for the admissible covolumes; \(\|\xi\|\le\sqrt d\). Finiteness follows by scaling any full lattice in any one section. Translate a finite \(B_h\) set to zero, with gap vector z, gcd g and diameter D=z_d. Exact collision avoidance means that \(h^{-1}(z^\perp\cap\mathbb Z^d)\) has no nonzero point of gauge ≤1. Its covolume is \(\|z\|/(g h^m)=(D/h^m)\|\xi\|/g\), where \(\xi=z/D\). Therefore \(D/h^m\ge C_*\) without any limiting assumption.

If \(\lambda<1/C_*\), choose ξ in the strict cone and a lattice in \(\xi^\perp\) avoiding the interior of C and with covol strictly less than \(\|\xi\|/\lambda\). This is possible directly from the double infimum. Taking \(t<1\) sufficiently close to one, its covol is still below \(t\|\xi\|/\lambda\). Dilate to this target covol; then its nonzero vectors have gauge strictly greater than one. This gives a valid sample X=tξ, G=1 and a lattice shape from the Haar bundle of 3812. It is an interior support point of that law (the X density is strictly positive there, Haar has full support and G=1 has positive mass), and strict avoidance persists in an open neighborhood by local lattice bases and finite short-vector enumeration. Therefore the limiting \(B_h\) probability is positive. Take q integer with \(h^m/q\to\lambda\); for every sufficiently large h some \(B_h\) set occurs in [q], so \(\limsup D_k(h)/h^m\le1/\lambda\). Let \(\lambda\uparrow1/C_*\) and combine with the pointwise lower bound.

When \(\lambda\ge1/C_*\), each sampled X=tξ with t=X_d<1 and G≥1 gives covol \(t\|\xi\|/(G\lambda)<C_*\|\xi\|\le\operatorname{cd}(C\cap\xi^\perp)\). There must be a nonzero lattice point strictly inside C, including at equality of the parameters. This proves the threshold assertion. The method concerns rank-(k−2) sublattices and integer diameter. Related simplex-packing constants for finite groups are a different problem, see [Kovačević–Tan](https://arxiv.org/abs/1610.01341).


## Further consequences: support at and above the threshold

For each fixed direction ξ, G and normalized embedded M, the conditional scale has strictly positive density on a nonempty interval \((0,s_{\max})\), because \(X_d\in(0,1)\) with positive conditional radial density. Thus by continuity, \(Y(s)\to0\) at zero, and monotonicity, its conditional support is a closed interval starting at zero. Their mixture also has support \([0,y_*]\), where \(y_*=\operatorname{ess\,sup}Y\): every interval contained in \((0,y_*)\) receives positive conditional mass for a positive-measure collection of conditional parameter choices, chosen to have upper endpoint above the interval.

Write \(\lambda_*=1/C_*\). For \(\lambda>\lambda_*\) the upper support is strictly separated from one:
\[
 y_*\le 1-\left(1-(\lambda_*/\lambda)^{1/m}\right)^d<1.
\]
Indeed if a lattice has covolume D and smallest nonzero gauge r, scaling it by \(1/r\) gives a lattice admissible for the interior of C, so \(r\le (D/\operatorname{cd}(C\cap X^\perp))^{1/m}\). Here that ratio is at most \(\lambda_*/\lambda\). Taking the negative-oriented representative of a shortest vector gives one excluded simplex of normalized volume \((1-r)^d\), proving the bound. For \(\lambda<\lambda_*\), the atom at one already gives \(y_*=1\).

At \(\lambda=\lambda_*\), although the atom vanishes, \(y_*=1\) still. In the model coupled with any \(\lambda'<\lambda_*\), the event that \(Y_{\lambda'}=1\) has positive probability and at \(\lambda_*\) the rescaled lattice then has minimal gauge at least \(t=(\lambda'/\lambda_*)^{1/m}\). For \(t\ge1/2\), all lattice vectors in C are separated by a uniform positive Euclidean distance, by equivalence of the gauge and Euclidean norm, and the Euclidean boundedness of C gives a uniform finite bound \(O_d(1)\) on their number. Each excluded simplex has normalized volume at most \((1-t)^d\), so \(Y_{\lambda_*}\ge1-O_d((1-t)^d)\) on a positive-probability event. Take \(\lambda'\uparrow\lambda_*\). Thus the regime boundary is visible both in the atom and in the support.


## Supercritical interval filling

Suppose \(h/q^{1/m}\to\infty\), with \(k\) fixed and \(q\to\infty\). Write \(p=z/g\) for the primitive gap vector, and \(p_d\) for its last coordinate. Then
\[
 \frac{|hA|}{h p_d+1}\ \longrightarrow\ 1
 \quad\text{in probability},\qquad
 \frac{|hA|}{hq}\ \Longrightarrow\ \frac{X_d}{G}.
\]
Indeed, the embedded lattice \(q^{-1/m}(p^\perp\cap\mathbb Z^d)\) converges by the same input law before division by \(h\). Its Euclidean covering radius in its plane is bounded in probability: this is true on compact sets of full-rank embedded lattices by local continuous bases, and the laws are tight. Therefore the original covering radius is \(O_{\mathbb P}(q^{1/m})=o_{\mathbb P}(h)\).

Fix \(0<\varepsilon<1/2\). For each integer \(t\) between \(\varepsilon h p_d\) and \((1-\varepsilon)h p_d\), the plane \(p\cdot u=t\) meets the simplex obtained from \(h\Delta\) by contraction of ratio \(1-\varepsilon\) toward its barycenter. This follows by testing the minimum and maximum at the contracted endpoints of the linear functional, whose original values are \(0,h p_d\). The contracted simplex is at least \(c_d\varepsilon h\) from the boundary of \(h\Delta\) for a fixed \(c_d>0\). Since \(p\) is primitive, the plane's integral points form a nonempty translate of the same orthogonal lattice. Whenever its covering radius is less than \(c_d\varepsilon h\), this translate meets \(h\Delta\) simultaneously for every such integer \(t\). The number of possible labels is at most \(h p_d+1\) exactly. Letting \(\varepsilon\downarrow0\) proves the fill fraction; \(p_d/q\Rightarrow X_d/G\) by the input law. This is an interval-filling fraction and not an assertion of literally no missing endpoint values.
