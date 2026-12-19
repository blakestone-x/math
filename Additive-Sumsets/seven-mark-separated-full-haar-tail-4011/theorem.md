# Seven-mark fixed-weight shell improvement via shared polar flags

Use the notation and normalized chart of [3991](../fixed-weight-haar-moments-above-two-3991/theorem.md), [3997](../regular-maximal-first-dual-cusp-tail-3997/theorem.md), and the [two-scale flag proof](../seven-mark-comparable-rank-two-joint-tail-4010/theorem.md). Fix a compact separated weight window, dimension \(d=5\), and a chart/sign split with both supports of size at least two (singleton sector bounded). Order sizes so \(S_B\) is larger. Uniformly conditional on weights in the window,
\[
 {\mathbb P}(G>N)\ll N^{-68/33}(1+\log N)^{O(1)} .
\]
Moreover, for every fixed \(c>0\), the maximal-count event \(G_{\rm chart,sign}\ge cR^5\) in a shortest-dual shell \(R\) has Haar mass \(O_c(R^{-35/3}\log^2(2R))\), with no compactness restriction on the hyperplane shape. This latter upper exponent matches the known maximal-count lower construction on a feasible separated patch from 3912/3997, though not for each fixed weight vector.

## Two-scale shell improvement

The deterministic count cap gives \(R\gtrsim N^{1/5}\). Set \(m=c_0N/R^4\), with \(c_0\) sufficiently small. In the \(R,M\) shell notation of the comparable proof, its pointwise rank-two strip and primitive flag estimates give
\[
 \mathbb P(G>N; R,M\text{ shells})\ll N^{-1}R^{-7/3}M^{-13/3}.
\]
If \(M\ge \epsilon m\), dyadic summation in \(M\) gives \(O(N^{-16/3}R^{15})\); this uses \(m=c_0N/R^4\), and fixed \(\epsilon>0\).

For \(M<\epsilon m\) the covering radius of \(L_0\) is \(O(M)\ll m\) by transference. The intrinsic row-relative strip argument of 3991 then gives a generator with every coordinate above \(m\) times its restricted row norm: the at-most-seven strips otherwise have total at most \(C R^4(m+M)<N\). The constants \(c_0,\epsilon\) can ensure this and make \(h=C M/m\) arbitrarily small for the graph charts below. All points are in \(O(1)\) first-dual layers with determinant \(\asymp R^{-1}\); their radius is \(O(R)\).

For each sign support \(S\) of size at least three, write \(W_S\) for the supported relation space, \(k=7-|S|\) for outside size, \(\rho_S=\|P_{W_S}\nu\|\), \(\nu=u/\|u\|\). By the inward ellipsoid and dual transference of 3991, there is a centered convex polar region with a nonzero planar dual \(y_S\), volume \(O(m^{-4}\rho_S^{-(k-1)})\), radius \(O((m\rho_S)^{-1})\). The full-space estimate of 3997 also gives \(\|P_{W_S}y_S\|\ll m^{-1}\). Indeed the primal ellipsoid in \(H\) contains \(c m P_H w\) for every unit \(w\in W_S\): its orthogonal map to the outside coordinates has norm \(O(\rho_S)\) on \(P_H w\) because it vanishes on \(w\). Its complementary component has uniformly bounded norm there. Membership in the polar bounds the pairing with \(w\) by \(O(m^{-1})\). As \(\lambda_1(L_0^*)=1/M\), necessarily \(\rho_S\le h\). Null zero angles can be discarded. For the split \((3,4)\), \(W_A,W_B\) are orthogonal of dimensions 1 and 2. For \((2,5)\), there is only the larger support and its supported space has dimension 3.

### Two independent polars, split \((3,4)\)
At fixed marks and \(\nu\), after primitive \(u\) unfolding, independent-tuple Rogers' formula in dimension four yields conditional cost \(O(\lambda_A\lambda_B)\), with \(\lambda_S=R^{-1}m^{-4}\rho_S^{-(k-1)}\). Separate Siegel and trivial probability 1 give the stronger product of capped costs \(O(\min(1,\lambda_A)\min(1,\lambda_B))\), using the minimum of four upper bounds. The projections onto \(W_A,W_B\) have joint bounded density (spherical complement dimension two), so write \(x=\rho_A,y=\rho_B\) and upper angular integration by \(dx\, y\,dy\) on the full unit square. For \(B_*=R^{-1}m^{-4}\), the two integrals of \(\min(1,B_* x^{-3})\) and \(y\min(1,B_* y^{-2})\) are \(O(B_*^{1/3})\) and \(O(B_*\log(2+B_*^{-1}))\), respectively, valid also for \(B_*>1\). Multiply by the first radial \(R^{-5}\) to get \(O(N^{-16/3}R^{15}\log(2+R+N))\). This branch is counted only once across all small \(M\) shells, since no \(M\) is used.

### One primitive polar line, not the shortest line
If the two polars in split \((3,4)\) are collinear, their common primitive generator up to sign belongs to both since the regions are symmetric convex. In split \((2,5)\), use the primitive generator in the sole region. Write \(W=W_A\oplus W_B\) in the balanced split and \(W=W_B\) otherwise, always dimension three. Any shared witness \(z\) satisfies \(\|P_W z\|\ll1/m\); the radius is \(O(1/(m\,\rho_{\max}))\), with \(\rho_{\max}=\max(\rho_A,\rho_B)\) or the single \(\rho_B\). When all angles are \(\le h\), \(P_W|_H\) has its three nonzero singular values bounded below because \(P_W\nu\) is small. The volume of the resulting region in dimension four is \(O(m^{-4}/\rho_{\max})\). The same conclusion for the sole polar follows directly from its \(k=2\) volume estimate. If the primitive witness is independent of the shortest \(y_0\in L_0^*\), apply Rogers in physical determinant \(\asymp R\) under first-vector unfolding to the two independent planar duals; the ball/annulus for \(y_0\) costs \(R^{-1}M^{-4}\), and the witness \(R^{-1}m^{-4}/\rho_{\max}\). Integrating the latter angular factor over both radii \(\le h\) costs \(O(h^2)\) since combined projection dimension is 3; dyadic shells of the maximum or the direct spherical integral give it. The result, including \(R^{-5}\), is
\[
 O(R^{-7}m^{-6}M^{-2}) .
\]
Minkowski in the dimension-four projected dual of determinant \(\asymp R\) gives \(M\gtrsim R^{-1/4}\), so summing all such dyadic \(M\)'s gives \(O(R^{-13/2}m^{-6})=O(N^{-6}R^{35/2})\).

### One primitive polar line, equal to the shortest line
If the primitive witness is collinear with the shortest \(y_0\), it equals it up to sign. The orthonormal frame \(\nu,y_0/\|y_0\|\) of \(D\) now has each projection to \(W\) of norm \(O(h)\), by the necessary angles and the full-space thinness. Thus \(D\) is a graph over \(V=W^\perp\) of a \(3\times2\) linear map \(T:V\to W\) of norm \(O(h)\); the uniform Grassmann measure there has bounded density in the six entries. Choose the larger sign support, so \(U=W_B^\perp\) is the outside row span, and the rank-two strip imposes \(\sigma_{\min}(P_{W_B}|_D)=\delta\ll Q_2/m\). In graph coordinates \(P_{W_B}|_D\) is the \(W_B\) block of \(T\) followed by an invertible domain change of bounded norm (identify \(D\) by the normalized graph map \((I,T)(I+T^TT)^{-1/2}\)). If \(\dim W_B=3\), retain any two of its rows; its smallest singular value cannot increase on removing a row. Thus in either sign split a fixed \(2\times2\) block \(B\) of \(T\) satisfies \(\sigma_{\min}(B)\le C Q_2/m\).

In boxes of entry size \(O(h)\), the \(2\times2\) volume where \(\sigma_{\min}(B)\le s\) is \(O(h^4\min(1,s/h))\). Proof: when \(s<h\), the determinant magnitude is \(O(hs)\); condition on the first row of norm \(r\), so the second row lies in a strip of width \(O(hs/r)\) in its \(O(h)\) disk. Integrating the area \(O(h^2\min(1,s/r))\) against \(O(r\,dr)\) up to \(O(h)\) gives \(O(h^3s)\). Multiply by the other two graph entries to obtain angular cost \(O(h^6\min(1,Q_2/(mh)))\), hence also \(O(h^5Q_2/m)\).

Now two successive primitive unfoldings, dropping shortestness only after deterministic flag constraints, give radial mass \(O(R^{-6}M^{-4})\) with normalized quotient Haar independent of orientation and therefore \(\mathbb E Q_2\ll(RM)^{-1/3}\), as in the comparable proof. Multiplying gives \(O(R^{-19/3}M^{2/3}m^{-6})\). Sum over \(M<\epsilon m\) using the positive \(2/3\) exponent to get \(O(R^{-19/3}m^{-16/3})=O(N^{-16/3}R^{15})\).

Consequently the all-shape shell bound is
\[
 O\left(N^{-16/3}R^{15}\log(2+R+N)+N^{-6}R^{35/2}\right).
\]
At \(N=cR^5\) its first exponent is \(R^{-35/3}\) and its second is \(R^{-25/2}\).

## Full conditional bound
For \(R\le N^{12/55}\), dyadic sum this new shell bound: the exponents obtained are \(68/33\) and \(24/11\), respectively, up to logarithms. For \(R>N^{12/55}\), the 3991/3947 shell bound with \(p_*=4/3\) is \(N^{-4/3}R^{-10/3}\operatorname{polylog}N\), whose dyadic sum is \(O(N^{-68/33}\operatorname{polylog}N)\). Conditional charts are uniformly finite on compact separated windows. This is sharper than the existing conditional explicit exponent, does not claim exact unrestricted cutoff, and does not yet yield that same exponent after all near collisions. Angles, rank-two quotient shape, and Rogers marked-point estimates are used only under positive unfolding and not as independence of chosen shortest vectors.

Primary geometry-of-numbers sources: Rogers, [Acta Math. 94 (1955), 249–287](https://doi.org/10.1007/BF02392493), independent-tuple restatement in [Kim Theorem 2](https://arxiv.org/pdf/2005.10874v3), same paper Lemma 10 and flags section for two successive primitive quotient unfoldings. Internal chart, generator and ellipsoid inputs 3880, 3947, 3991, 3997. Independent cold audit checked the ellipsoid polarity and full-space bound, independent and shared primitive-line cases, graph-coordinate angular gain, and dyadic sums. No external priority or peer review claim.
