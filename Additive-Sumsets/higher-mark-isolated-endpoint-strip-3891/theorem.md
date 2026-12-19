# Vanishing one-near-endpoint strip for ordinary monomial-curve generators

December 19, 2026 UTC. Independently internally audited. Fix \(d\ge3\), \(0<\eta<1/2\) and \(0<u<1\). In the primitive ordered fixed-degree model, put \(a=p_1\), and restrict to
\[
\mathcal E_b=\{a\le b^{1-u},\quad\eta b\le p_2<\cdots<p_d\le(1-\eta)b\}.
\]
Then for every \(\epsilon>0\),
\[
 \mathbb E[G_b\mathbf1_{\mathcal E_b}]
 \ll_{d,\eta,u,\epsilon} b^{-u/d+\epsilon}
\]
at every integer degree with a nonempty sample. Reflection gives the corresponding upper-endpoint assertion. No gap condition between \(p_2,\ldots,p_d\) is imposed. A separate extension below handles one near mark at each endpoint. Clusters containing several near marks at the same endpoint are not controlled.

## Two deterministic covering scales

Use the actual integer-exponent coordinates (height \(H\), total mark weight). As in 3889, choose a spanning tree of support components in every disconnected fiber, and a monomial on each side of each component edge. Their supports are disjoint; each chosen difference determines its endpoints and fiber. Put
\[
 R=\max(1,\lambda_d(b^{-1/d}\ker(p\cdot\bmod b))),\qquad X=R b^{1/d}.
\]
Rounding an active displacement by the degree-\(b\) lattice costs \(O_d(X)\) in every lifted exponent coordinate. The true-endpoint balancing proof of 3889 bounds \(H\ll_d X/(a/b)\) for all choices with \(a/b<\eta\). The same proof individually shows that any interior coordinate with weight between \(\eta b\) and \((1-\eta)b\) is \(O_{d,\eta}(X)\) in each edge difference: at the midpoint, if that individual coordinate is \(>C_{d,\eta}X\), add \(C_dX\) to every other coordinate, add nonnegative mass at 0 or \(b\) to set the weighted mean of the increment equal to this selected weight, and subtract the total increment from the selected coordinate. The total spent is \(O_{d,\eta}(X)\). Rounding the perturbation gives a fully positive monomial, impossible. In particular all \(u_i\), \(2\le i\le d\), obey this bound. Also
\[
 |u_{d+1}| \le (a/b)|u_1|+\sum_{i=2}^d (p_i/b)|u_i|\ll_{d,\eta}X
\]
by the height bound. If \(H\le C_{d,\eta}X\), count all differences in a base ball; the standard successive minima point bound, Minkowski's second theorem, and unimodularity give \(O_{d,\eta}(R^d)\). Otherwise the far entries \(u_2,\ldots,u_d,u_{d+1}\) together can supply only \(O_{d,\eta}(X)\) of either endpoint's height. Thus each side has one of the two remaining coordinates \(0,1\) with exponent at least \(H/2\), when the threshold constant is chosen sufficiently large; disjointness forces different such positions on the two sides. The large coefficients correspond precisely to marks \(0,a\).

Eliminate the latter two coordinates in the relation equations. The \(d\)-dimensional far vector \(y=(u_2,\ldots,u_d,u_{d+1})\) lies in
\[
 K_a=\{y\in\mathbb Z^d: (p_2,\ldots,p_d,b)\cdot y=0\bmod a\},
\]
with index \(a\) because the full sample is primitive. It determines the full difference. Set \(S=\max(1,\lambda_d(a^{-1/d}K_a))\) and \(Y=a^{1/d}S\). Rounding far shifts in \(K_a\) costs \(O_d(Y)\); the error in either eliminated coordinate is \(O_d(bY/a)\) by its explicit linear formula. From the midpoint of a long edge, add \(C_dY\) to every far coordinate and adjust only the two fat eliminated positions to preserve height and weighted sum, costing \(O_d(bY/a)\). At \(H>C'_dbY/a\), rounding in the original fiber from one endpoint using \(K_a\) would retain strict positivity. Hence every such edge satisfies \(H\ll_dbY/a\). This yields an extra slab constraint \(|(p_2/b,\ldots,p_d/b,1)\cdot y|\ll_d Y\), since the linear form equals \(-a u_1/b\). All far coordinates already lie in the ball of radius \(O_{d,\eta}(X)\). Voronoi cells of \(K_a\) have volume \(a\) and radius \(O_d(Y)\), so thickening the slab and ball bounds the number of far vectors by \(O_{d,\eta}((X+Y)^{d-1}Y/a)\). The slab form has Euclidean norm at least one because its last coefficient is 1. Distinct chosen edges have distinct differences; thus pointwise on the stated sector,
\[
 G_b\ll_{d,\eta}R^d+S^d+(b/a)^\gamma R^{d-1}S,\qquad \gamma=(d-1)/d. \tag{1}
\]

## Conditional arithmetic moment lemma with one fixed coefficient

Let \(n\ge1\), coefficient \(c\) fixed, and the other \(d-1\) integer coefficients be independent, with densities modulo each \(\ell\mid n\) bounded by \(C/\ell\). Write \(g=\gcd(c,n)\). Count only primitive tuples, in an unconditioned expectation with this indicator. For \(T=\max(1,\lambda_d(n^{-1/d}\ker(\boldsymbol q\cdot\bmod n)))\) on that event,
\[
\mathbb E[T^d;\ \boldsymbol q\textrm{ primitive}]
 \ll_{d,C}\tau(n)\log(2n)(1+g^2/n). \tag{2}
\]
For \(n=1\) it is immediate. By successive-minima transference a large last minimum \(T\) requires a nonzero dual vector of norm \(O_d(1/T)\). The exact rational order \(\ell\mid n\) of that vector gives representation \(n^{1/d} y/\ell\), where \(\|y\|_\infty\le U=C_d\ell/(T n^{1/d})\) and \(y\equiv h\boldsymbol q\bmod\ell\) for a unit \(h\bmod\ell\). The assertion follows because the primitive tuple generates a cyclic group of exact order \(n\), so elements of order \(\ell\) are exactly those unit multiples divided by \(\ell\). Ignore orders with \(U<1\). The fixed-coordinate congruence requires \(y_{\rm fixed}\equiv hc\bmod\ell\). For nonzero integer values of \(y_{\rm fixed}\) in \([-U,U]\), there are \(O(U/f)\) choices, where \(f=\gcd(\ell,c)\); for each such value at most \(f\) possible \(h\), so altogether \(O(U)\). If \(y_{\rm fixed}=0\), no choices unless \(\ell\mid c\), when at most \(\ell\) multipliers occur. Other coordinates have \(O_d(U^{d-1})\) integer choices and joint matching probability \(O_{d,C}(\ell^{-(d-1)})\). Thus each order contributes at most
\[
 O_{d,C}\big( T^{-d}\ell/n+
 \mathbf1_{\ell\mid c}\mathbf1_{T\le C_d\ell/n^{1/d}}\,
 T^{-(d-1)}\ell/n^{(d-1)/d}\big)
\]
to the large-\(T\) probability. The deterministic bound \(T\ll_dn^{1-1/d}\) follows from the \(d\) vectors \(n e_i\) in the congruence lattice after scaling. Integrating the first term against \(dT^{d-1}dT\) costs \(O(\log(2n))\) per order. Integrating the extra term up to \(C_d\ell/n^{1/d}\) costs \(O(\ell^2/n)\), and \(\ell\le g\) there. This proves (2) without assuming that the conditioned gcd-\(1\) event is itself uniformly distributed.

## Average over the thin strip

Fix the designated first mark \(a\). Sample the other \(d-1\) active marks independently from \(\mathbb Z/b\) and use an indicator for all original conditions (primitivity, ordering, and the interior bounds). For original \(R\), apply (2) with \(n=b,c=a\). For \(S\), apply it with \(n=a,c=b\); for divisors \(\ell\mid a\) each mark chosen modulo \(b\) has residue density at most \(2/\ell\) because \(b\ge\ell\). The primitive-event indicators for the two applications coincide. Thus with \(g=\gcd(a,b)\), both conditional \(d\)-th moments are bounded by \(L_b(1+g^2/a)\), with \(L_b=b^{o(1)}\) uniform over \(a\le b\) by the divisor estimate and a logarithm. Hölder yields the same bound for \(\mathbb E[R^{d-1}S;\mathrm{primitive}]\). The weighted sum cleanly absorbs the exceptional composite orders:
\[
\begin{aligned}
 \frac1b\sum_{a\le A}(b/a)^\gamma &\ll_d (A/b)^{1-\gamma},\\
 \frac1b\sum_{a\le A}(b/a)^\gamma\frac{\gcd(a,b)^2}{a}
 &\le b^{\gamma-1}\sum_{\substack{g\mid b\\g\le A}}g^{1-\gamma}
       \sum_{k\ge1}k^{-1-\gamma}
 \ll_d \tau(b)(A/b)^{1-\gamma}.
\end{aligned}
\]
Here set \(a=gk\) and only enlarge the summation by removing coprimality and the bound on \(k\). As \(b/a\ge1\), these weighted sums bound the unweighted terms in (1) too. The number of primitive sorted samples is \(\gg_d b^d\): full primitive residues have density at least \(1/\zeta(d)\), dropping zero/repeated coordinates removes \(O_d(b^{d-1})\), and sorting costs factor \(d!\). Dividing by this sample size instead of \(b^d\) costs only a constant. Take \(A=\lfloor b^{1-u}\rfloor\), use \(1-\gamma=1/d\), and absorb all divisor/log factors into \(b^\epsilon\). Finitely many degrees with \(a/b\ge\eta\) in the observational sector are absorbed into the constant.

References: the component-edge and positive-fiber characterizations are as in Li–Patil–Roberts (https://doi.org/10.1080/00927872.2010.526678); 3889 supplies the endpoint balancing argument; 3883 supplies the exact dual order representation and general shape cusp context; transference as in Banaszczyk (https://doi.org/10.1007/BF01445125). No novelty or external peer-review claim. The proof is only for one near endpoint against a fixed outer interior window; it does not fully close unrestricted mean convergence.

## Explicit margins and simultaneous light endpoint clusters

The proof above gives \(O_d(\eta^{-d} (A/b)^{1/d}b^\epsilon)\) when \(a\le A\le\eta b/2\) and the other gaps obey the indicated \(\eta\) bounds. Indeed take the individual far cap \(O_d(X/\eta)\); the old coarse height estimate \(H\ll_d X/(a/b)\) makes the coefficient at \(b\) at most \(O_d(X/\eta)\) as well. The threshold for short edges is \(C_dX/\eta\); their cap is \(O_d(\eta^{-d}R^d)\). For long ones the projected ball expands by \(1/\eta\) but the slab width \(O_d(Y)\) and the \(O_d(bY/a)\) pivot cost in the two-coordinate rounding are unchanged, so (1) holds with an overall factor \(\eta^{-d}\). In particular with \(A=b^{1-u}\), \(\eta=b^{-v}\), the bound still vanishes whenever \(dv<u/d\).

There is also a two-sided version allowing one interior mark within \(A\) of each true endpoint, with every remaining mark in \([\eta b,(1-\eta)b]\), assuming \(A\le\eta b/2\) and \(\eta\le1/4\). Short edges have the same \(\eta^{-d}R^d\) bound. In an edge of height \(H\gg_d X/\eta\), each component must have a fat exponent (at least \(H/(d+2)\)), and no interior mark in the central window can be fat by individual endpoint balancing. Two fat midpoint coordinates in opposite endpoint clusters would have normalized weight gap at least \(1-\eta\); adding margins to all other coordinates and correcting them would give a positive fiber point, contradiction. Thus the two selected fat entries lie in the same cluster, which must contain its true endpoint and its only near interior mark, with the fat entries carrying opposite signs. Every coordinate outside that cluster is \(O_d(X/\eta)\): pairing such a coordinate with one fat pivot gives weight gap at least \(\eta/2\); if both have margin above \(C_dX/\eta\), the ordinary two-coordinate correction and rounding give positivity. Apply the same \(K_a\) bound to edges in the lower cluster and the reflected \(K_{a'}\) bound to those in the upper cluster, where \(a'=b-p_d\). In expectation one may enlarge each applicable sum to all unrestricted far weight choices with that single \(a\) or \(a'\) fixed (for short edges restrict to the union of both strips). The two conditional moment lemmas therefore still apply with no other changes. This also bounds edges dominated by a singleton near endpoint cluster when the opposite cluster has multiple close marks, but does not bound edges dominated by that multiple-mark cluster.

`node check-fixed-order.cjs` checks the fixed-coordinate order estimate on 510,708 exact instances. The arithmetic expectation bound follows from the analytic proof, not the finite regression.
