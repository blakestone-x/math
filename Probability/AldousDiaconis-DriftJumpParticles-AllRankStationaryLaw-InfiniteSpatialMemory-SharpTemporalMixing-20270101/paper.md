# Sharp stationary absolute-regularity asymptotics for Aldous's drift-jump particles, with an independent reconstruction of the known stationary law

Blake Stone — January 1, 2027

## Abstract

In the drift-jump process introduced by Aldous and Diaconis in their 1993 notes on patience sorting, ordered particles drift exponentially rightward and Poisson points move the nearest particle on their right to the point. Aldous's 2018 open-problem page asks for a fairly explicit description of the stationary distribution. The old notes already identify the stationary law as Poisson order statistics with indices given by limiting patience-sort top-card ranks, and explicitly calculate its two-particle density. The all-rank stationary density, infinite-order spatial memory obstruction and exact deterministic-start total-variation coefficient have already been established in the December papers of He [HD,H] and Stone [S24,S29]. We include an independent reconstruction of these known results via killed Poissonized Plancherel growth and dilation of gamma mixtures. Our distinct result is the stationary process's exact absolute-regularity asymptotic at rate \(e^{-t}\), whose constant incorporates rare small-first-particle initial conditions, together with uniformity of the deterministic-start leading asymptotic over initial configurations bounded away from the left boundary. For one particle the two constants are \(1/e\) and \(1+1/e\), respectively. The main new feature is the first-coordinate boundary layer in the stationary temporal dependence; the earlier all-rank density and spatial-memory questions are not claimed as new here.

## 1. Model and exact source scope

Fix \(k\ge1\). On
\[
 \mathcal C_k=\{0<x_1<\cdots<x_k<\infty\}
\]
let \((X_1(t),\ldots,X_k(t))\) evolve according to the following rules. Between jumps \(dX_i/dt=X_i\). A unit-rate space-time Poisson point at \((z,t)\) moves the least-indexed particle satisfying \(X_i(t-)>z\) to \(z\); if there is no such particle the event is ignored. A point exactly on a particle has probability zero. The first \(k\) particles evolve independently of any particles to their right, so these finite processes are consistent. The process from a finite initial configuration is well-defined because \(X_k(t)\le e^t X_k(0)\) and the number of Poisson points in this envelope on any finite interval is finite.

This is exactly the historical question on David Aldous's website [A]: the one-dimensional drift-jump particle process, posted in February 2018 and still listed on the current open-problem index. In [AD93, §4.1, equations (41)–(42)] the authors express the stationary ordered positions as \((\Gamma(B(1)),\ldots,\Gamma(B(k)))\), where \(\Gamma\) is an independent unit-rate Poisson arrival sequence and \(B(i)\) are limiting top-card ranks in patience sorting. Their §4.2, equations (45)–(48), explicitly treats the first two particles, and the remark immediately thereafter suggests the spatial Markov property is probably false. Lemma 33 of their notes proves almost-sure eventual coupling. Zixuan He's December 2026 paper [H] proves that the stationary sequence is not Markov of order one, resolving that specific remark. He [HD] had separately already obtained explicit stationary prefix densities and tableau/truncation formulas. More significantly, the December 24 manuscript [S24] already gives the all-rank determinantal joint law and proves that both the location sequence and the gap sequence have no finite spatial Markov order. The December 29 manuscript [S29] already proves the exact deterministic-start coefficient and its independence of the initial configuration, by an exact dilation comparison. Sections 2–5 below independently reconstruct those known results; the formulas and spatial-memory obstruction are not claimed as new. The new temporal refinement in Section 5 is uniformity over starts with first coordinate bounded below and a sharper bound on the derivative norm; Section 6 is the main new result, the exact stationary absolute-regularity coefficient. In particular we do not claim any of [HD,H,S24,S29]'s results as first proofs.

Write \(\pi_k\) for the stationary probability measure on \(\mathcal C_k\), \(P_t(x,\cdot)\) for the transition law, and \(\|\mu-\nu\|_{\mathrm{TV}}=\sup_B|\mu(B)-\nu(B)|\). For a density \(p\) this is half of the \(L^1\) density difference.

## 2. Poisson representation, now with finite-time comparison

For a locally finite point set in a rectangle \((0,y]\times(0,s]\), define \(L(y,s)\) to be the largest number of points in a sequence increasing strictly in both coordinates. Consider a unit-rate Poisson process on the entire positive quadrant. At each fixed \(s>0\), let \(Y_i(s)\) be the least \(y\) such that \(L(y,s)\ge i\). Almost surely these are finite, positive, strictly increasing; finiteness follows by splitting arbitrarily large rectangles into \(i\) disjoint increasing subrectangles. Each new point at time coordinate \(s\) replaces the first larger top-card position, adding a new pile if none exists. One direct induction gives the usual patience-sort characterization: the \(i\)-th top card is the least ending coordinate of an increasing sequence of length \(i\). This remains valid for the countably many points on the infinite strip by restriction to finite rectangles.

The map from physical space-time \((z,r)\) to \((y,s)=(e^{-r}z,e^r)\) has Jacobian determinant one. Thus from a Poisson process on all physical times \(r\in\mathbb R\) we obtain the unit-rate Poisson process on the positive quadrant. The stationary representation is
\[
 \bigl(X_i(r)\bigr)_{i\le k}
 =\bigl(e^rY_i(e^r)\bigr)_{i\le k}.
 \tag{1}
\]
The map preserves order at each time and produces the deterministic drift between jump points. Stationarity follows by the area-preserving scaling \((y,s)\mapsto(e^{-r}y,e^rs)\) of the quadrant. The process is a time-homogeneous Markov process because future physical Poisson points are independent of the past and the first \(k\) positions suffice to update the first \(k\) particles. In particular the law of \((Y_1(1),\ldots,Y_k(1))\) is \(\pi_k\).

We use a stronger finite-time comparison below. Set
\[
 \delta=e^{-t},\qquad a_t=1-\delta.
\]
At final physical time \(t>0\), transform a point at time \(r\in[0,t]\) and position \(z\) into final-coordinate \(y=e^{t-r}z\) and strip-time coordinate \(s=e^{r-t}-\delta\). The Jacobian is again one. The initial positions become \(x_i/\delta\); the new points form a unit-rate process on \((0,\infty)\times(0,a_t)\). The resulting patience insertion at the top cards \(x_i/\delta\) gives exactly \(P_t(x,\cdot)\). If instead there are no initial particles (top cards all at infinity), the final \(k\)-particle law is
\[
 \pi_{k,t}:=\mathcal L(a_t^{-1}X),\qquad X\sim\pi_k,
 \tag{2}
\]
by the area-preserving strip rescaling.

Couple the two final configurations with the same new Poisson points. Their configurations confined to \(y<x_1/\delta\) coincide, by locality of patience insertion: the evolution of all top cards lying below a given fixed position is determined only by previous points and initial cards below that position. If the empty-start configuration produces \(k\) particles in this range, the configurations agree in their first \(k\) positions. Consequently
\[
 \|P_t(x,\cdot)-\pi_{k,t}\|_{\rm TV}
   \le \Pr_{\pi_k}\!\left(X_k\ge (e^t-1)x_1\right).
 \tag{3}
\]
We also have the elementary tail bound
\[
 \Pr_{\pi_k}(X_k>u)\le \min(1,k e^{-u/k^2}) \qquad (u\ge0).
 \tag{4}
\]
Indeed split \((0,u]\times(0,1]\) into \(k\) pairwise disjoint successive diagonal squares in the normalized coordinates, of area \(u/k^2\) each. A point in each gives an increasing sequence of length \(k\). The events that some square is empty have total probability at most \(k e^{-u/k^2}\). Equality at a deterministic endpoint has probability zero since all top cards occur among the countable Poisson spatial coordinates. The bound implies moments of all finite orders, and in particular \(E_{\pi_k}X_k\le k^2(1+\log k)\). Equations (2)–(4) also show uniqueness of the stationary law once its density is established below: \(\pi_{k,t}\to\pi_k\) in total variation by continuity of dilations on \(L^1\), and (3) tends to zero for every fixed \(x\). Integration against any other invariant law then forces equality.

## 3. Exact all-rank Young-diagram law

Sort the points in the unit-height strip by their first (spatial) coordinate. Their positions are independent Poisson arrival times
\[
 \Gamma_b=E_1+\cdots+E_b,\qquad b\ge1,
\]
where the \(E_i\) are iid unit exponentials. The time coordinates attached to these positions are iid uniform on \((0,1)\), independent of all arrival times. Write \(\Lambda_b\) for the Robinson–Schensted insertion shape of the first \(b\) time coordinates, with \(\Lambda_0=\varnothing\). Its first-row length is the maximum length of an increasing sequence in the spatial prefix. Define the successive first-row birth indices
\[
 B_i=\min\{b\ge1:(\Lambda_b)_1=i\},\qquad B_0=0.
 \tag{5}
\]
Since the width grows by at most one, these are strictly increasing, \(B_1=1\), and are almost surely finite. This is precisely the top-card rank representation (42) of [AD93], now viewed via the shape of prefixes in increasing spatial order. In particular
\[
 (X_1,\ldots,X_k)\sim\pi_k
 \quad\Longleftrightarrow\quad
 (X_1,\ldots,X_k)\stackrel d=(\Gamma_{B_1},\ldots,\Gamma_{B_k}).
 \tag{6}
\]
The birth indices depend only on the uniform time-coordinate sequence and are independent of the exponential spacings.

For a partition \(\lambda\), write \(f^\lambda\) for its number of standard Young tableaux, given by the hook-length formula \(f^\lambda=|\lambda|!/\prod_{c\in\lambda}h_\lambda(c)\), including \(f^\varnothing=1\). The classical discrete Plancherel growth transition is
\[
 p(\lambda,\mu)=\frac{f^\mu}{(|\lambda|+1)f^\lambda}
       \quad\text{if \(\mu\) is obtained from \(\lambda\) by adding one box,}
 \tag{7}
\]
and zero otherwise. Here is a reminder why this is the actual shape-chain law, rather than an artificial chain with the same marginal distributions. Relative ranks of the first \(b\) uniforms form a uniform permutation. The Robinson–Schensted bijection pairs standard tableaux of the same shape, so every particular recording tableau \(Q_b=q\) of shape \(\lambda\) has probability \(f^\lambda/b!\). The recording tableau for a prefix is the restriction of that for a longer prefix to its initial labels. Hence the conditional probability of any admissible one-box extension \(q'\) of \(q\) is \((f^\mu/(b+1)!)/(f^\lambda/b!)\), which depends only on the two shapes. The recording tableau encodes its entire history of shapes. This proves (7) and the Markov property with respect to that history.

Let \(P_j\) be the substochastic restriction of (7) to diagrams of width exactly \(j\) (width means first-row length). Let \(J_j\) be its transition from width \(j\) to width \(j+1\); the only allowed new box is the rightmost extension of the first row. For \(s\ge0\) put
\[
 K_j(s)=e^{-s}\sum_{m\ge0}\frac{s^m}{m!}P_j^m.
 \tag{8}
\]
It is the killed transition semigroup of the rate-one Poissonized shape chain, killed at its next first-row birth. Its entries have an explicit combinatorial closed form. For \(\lambda,\mu\) of width \(j\), with \(\lambda\subseteq\mu\), \(m=|\mu|-|\lambda|\),
\[
 (K_j(s))_{\lambda\mu}
   = e^{-s}\frac{s^m}{m!}\,
      f^{\mu/\lambda}\frac{f^\mu|\lambda|!}{f^\lambda|\mu|!}.
 \tag{9}
\]
Otherwise the entry is zero. The \(m\)-step path count is \(f^{\mu/\lambda}\), the number of standard skew tableaux, and the successive probabilities (7) telescope to \(f^\mu|\lambda|!/(f^\lambda|\mu|!)\). Every such path stays at width \(j\) because the endpoints have width \(j\) and widths never decrease.

For computational use the skew tableau number in (9) can also be obtained by the standard determinantal formula (Aitken's formula)
\[
 f^{\mu/\lambda}=m!\det_{1\le a,b\le j}
 \left[\frac{1}{(\mu'_a-\lambda'_b-a+b)!}\right],
 \tag{10}
\]
where primes denote transpose diagrams, a negative factorial contributes zero, and \(j\) rows of the transpose suffice. This identity follows, for example, from the skew Jacobi–Trudi determinant evaluated at the specialization \(h_d=1/d!\); the coefficient of the square-free monomial in the skew Schur function counts standard tableaux, equivalently this specialization equals \(f^{\mu/\lambda}/m!\). The identity concerns only the classical skew tableau count; one can instead use the direct Young-lattice recurrence, avoiding (10) entirely.

**Theorem 1 (known density, reconstructed).** Put \(g_i=x_i-x_{i-1}\) for \(1\le i\le k\), \(x_0=0\), and \(b_0=0\). The stationary measure has density on \(\mathcal C_k\)
\[
 \boxed{
 p_k(x_1,\ldots,x_k)
 = e^{-x_k}
   \sum_{1=b_1<b_2<\cdots<b_k}
        \Pr(B_1=b_1,\ldots,B_k=b_k)
        \prod_{i=1}^k
         \frac{g_i^{\,b_i-b_{i-1}-1}}{(b_i-b_{i-1}-1)!}.}
 \tag{11}
\]
Its coefficients are explicit finite rationals, determined by (7); equivalently
\[
 \boxed{
 p_k(x)=e^{-x_1}\,\mathbf e_{(1)}^T
 K_1(g_2)J_1 K_2(g_3)J_2\cdots
 K_{k-1}(g_k)J_{k-1}\mathbf 1 .}
 \tag{12}
\]
For \(k=1\) the product is empty and \(p_1(x)=e^{-x}\). For each \(N\ge k\), truncation of (11) to \(b_k\le N\) has nonnegative pointwise error bounded by
\[
 e^{-x_k}\sum_{m>N-k}\frac{x_k^m}{m!}.
 \tag{13}
\]
The error in total integral is \(\Pr(B_k>N)\), bounded by \(k(1-k^{-2})^N\) for \(k\ge2\), and zero for \(k=1,N\ge1\). The density is strictly positive throughout \(\mathcal C_k\) and its expression extends real analytically to the boundary faces \(g_i=0\). For fixed \(k,N\), evaluating the truncated formula needs only the diagrams of width at most \(k\) and total size at most \(N\); the full count of these diagrams is at most \((N+1)^k\), by transposition.

*Proof.* Condition (6) on the birth-index vector. The successive gaps \(g_i\) are then independent gamma variables with shapes \(b_i-b_{i-1}\) and rate one. Their product density gives (11). Given the initial birth at \(x_1\), the shape is \((1)\). The independent unit-rate Poisson clock and (7) constitute a continuous-time Markov chain in the spatial parameter. From width \(j\), the density in its next birth time and shape is \(K_j(s)J_j\), since the pending transition at that time is a rate-one jump with probabilities (7), after any finite number of jumps remaining at width \(j\). Iterated conditioning gives (12); bounded total transition mass ensures this is valid for countable-state kernels. Alternatively, expanding (8) proves it term-by-term from (11).

For (13), all coefficient probabilities are at most one, and for any total \(m=\sum_i(b_i-b_{i-1}-1)=b_k-k\), summing the gap monomials over all compositions of \(m\) yields \(x_k^m/m!\) by the multinomial formula. Dropping the restriction \(b_1=1\) only enlarges this upper bound. The complex absolute analogue with \(\sum_i|g_i|\) in place of \(x_k\) proves locally uniform convergence of the power series before the entire exponential factor, including on the boundary; in particular all derivatives on compact sets converge. Exact integral error follows from the mixture of gamma densities. For the stated bound on that error, represent the first \(N\) time ranks as those of \(N\) independent unordered uniform points in the unit square sorted by spatial coordinate. Their resulting time-coordinate sequence is iid uniform. If all \(k\) successive diagonal boxes of area \(1/k^2\) contain a point, their points yield an increasing sequence of length \(k\). The probability some box is empty is at most \(k(1-k^{-2})^N\). For positivity the first \(k\) time coordinates are in increasing order with probability \(1/k!>0\); the corresponding \(b_i=i\) term in (11) is \(e^{-x_k}/k!\). Finally there are finitely many diagrams in the truncated calculation, with at most \(k\) column lengths in \(\{0,\dots,N\}\). \(\square\)

The explicit two-particle specialization is useful for checking the formula. Width is one until the first nondecreasing pair of chronological time coordinates. Equivalently the first \(b-1\) ranks must be decreasing, and the new rank must not be the smallest. Therefore
\[
 q_b:=\Pr(B_2=b)=\frac{1}{b(b-2)!},\qquad b\ge2.
 \tag{15}
\]
Thus with \(g=x_2-x_1\),
\[
 p_2(x_1,x_2)=e^{-x_2}\sum_{b\ge2}
       \frac{g^{b-2}}{b\,((b-2)!)^2}.
 \tag{16}
\]
This reproduces precisely [AD93, (45)–(48)]. Their explicit formula for \(k=2\) is a check and a prior, not a contribution of the present paper.

Since \(B_1=1\) and the exponential clock is independent of the birth indices, \(X_1=E_1\) is independent of the entire sequence of subsequent spacings \((X_{i+1}-X_i)_{i\ge1}\). This independence will be useful both for spatial memory and the temporal mixing rate. Theorem 1 independently reconstructs the stationary density already made explicit in [HD,S24], using the shape-chain semigroup notation in (12), and determines every finite marginal by integration. The one-coordinate CDF is the classical Poissonized Plancherel sum obtained from \(X_k>u\iff L(u,1)<k\):
\[
 \Pr(X_k>u)=e^{-u}\sum_{b\ge0}\frac{u^b}{(b!)^2}
                 \sum_{\lambda\vdash b:\,\lambda_1<k}(f^\lambda)^2.
 \tag{17}
\]
We include this for comparison; the all-rank joint formula gives information not contained in the individual CDFs (17).

## 4. The stationary positions have infinite spatial memory

Here "Markov of order \(r\)" refers to the law of the ordered sequence \(X_1,X_2,\ldots\) in particle index, not to evolution in time. In particular it would mean the conditional distribution of \(X_{j+1}\), given \(X_1,\ldots,X_j\), depends only on the last \(r\) positions whenever \(j\ge r\). We allow these transition laws to depend on the index \(j\).

**Theorem 2 (known location obstruction, alternate proof).** The stationary sequence is not Markov of any fixed finite positive order.

*Proof.* Fix \(j\ge2\). Under the positive real-analytic joint density, the instantaneous hazard of a further first-row birth at \(x_j\), given the first \(j\) positions, is
\[
 H_j(x_1,\ldots,x_j)
 =\lim_{h\downarrow0}\frac{\Pr(X_{j+1}-X_j\le h\mid
                 X_1=x_1,\ldots,X_j=x_j)}{h}
 =\frac{p_{j+1}(x_1,\ldots,x_j,x_j)}
             {p_j(x_1,\ldots,x_j)} .
 \tag{18}
\]
This is a continuous positive version of the conditional hazard. The final equality follows from continuity of the density in the last variable, and the right side defines it also at \(g_3=\cdots=g_j=0\) as long as \(0<x_1<x_2\), since the denominator there remains positive. We evaluate the hazard on this boundary, then use continuity to infer strict variation at genuine interior points.

Put \(g=x_2-x_1>0\). At \(g_3=\cdots=g_j=0\), only the terms with \(B_i-B_{i-1}=1\) for \(3\le i\le j\) survive in (11). Conditional on \(B_2=b\), immediately after its birth the tableau shape is the hook \((2,1^{b-2})\), because the preceding shape is the single column of size \(b-1\). After these \(j-2\) successive births the shape is \((j,1^{b-2})\). Such a hook has \(n=b+j-2\) boxes and \(f^{(j,1^{b-2})}=\binom{n-1}{j-1}\). Its probability of extending the first row in the next step, by (7), equals
\[
 r_j(b)=\frac{\binom{n}{j}}{(n+1)\binom{n-1}{j-1}}
       =\frac{b+j-2}{j(b+j-1)}.
 \tag{19}
\]
For every \(j\ge2\) this is strictly increasing in \(b\ge2\).

The boundary hazard in (18) is therefore the average of \(r_j(b)\) under weights proportional to
\[
 w_b(g)=
 \frac{q_b\,g^{b-2}}{(b-2)!}\prod_{i=2}^{j-1}r_i(b),
 \qquad b=2,3,\ldots .
 \tag{20}
\]
Indeed these are the exact weights in the denominator expansion with immediate births, and the numerator additionally imposes the immediate \(j+1\)-st birth, giving the extra factor \(r_j(b)\). The common exponential factor cancels. Each weight is strictly positive for \(g>0\). For \(0<g<g'\), their likelihood ratio \(w_b(g')/w_b(g)=(g'/g)^{b-2}\) strictly increases in \(b\). It follows that the average of \(r_j(b)\) is strictly larger with \(g'\). To see the strictness without an appeal to a general stochastic-order theorem, let \(b,b'\) be independent with the normalized \(w(g)\)-law; the covariance of \(r_j(b)\) and \((g'/g)^{b-2}\) is half of the expected product of their differences at \(b,b'\). Both factors are strictly increasing, and the event \(b\ne b'\) has positive probability. The sums are finite by the factorial coefficients in (15), so this covariance is strictly positive. This proves strict dependence on \(x_2-x_1\) at the boundary.

Now fix any \(x_2>0\), and choose \(0<x_1<x_1'<x_2\). The two boundary hazards differ strictly. The same difference persists upon choosing the later positions \(x_3,\ldots,x_j\) with sufficiently small positive successive spacings, by continuity of (18). In particular for the same fixed \(x_2,\ldots,x_j\) there are two first coordinates with different hazards. If the sequence were Markov of order \(r=j-1\), its conditional law, and its conditional hazard (18), would be independent of \(x_1\), for almost every vector of the first \(j\) positions. This cannot occur: the density is strictly positive on the chamber and the hazard is continuous, so Fubini's theorem and the open neighborhoods of the two strictly different hazard values give a set of last positions of positive Lebesgue measure with a nonconstant continuous hazard as a function of \(x_1\). More explicitly, order-\(r\) conditional laws imply equality of the conditional small-interval probabilities for a countable sequence of positive \(h\downarrow0\), outside a common null set; their limit is (18). That limit then contradicts strict variation. Taking \(j=r+1\) for every fixed \(r\ge1\) proves the theorem. \(\square\)

For \(r=1\), the boundary argument does not need any vanishing later gaps. In this case the conditional distribution of \(B_2=b\) given \(X_1=x_1,X_2=x_2\) has weights \(q_b g^{b-2}/(b-2)!\), and the instantaneous third birth probability is \(b/[2(b+1)]\). This is already a strict non-Markov result for the first three stationary positions, recovering the first-order negative result of He [H] for the particular remark in [AD93, §4.2]. The general hook argument recovers the all-finite-order location obstruction already proved in [S24, Section 4]; that earlier proof also treats the successive gap sequence and is strictly stronger in that respect.

## 5. Sharp total-variation convergence from deterministic states

Define
\[
 D_k(x)=k p_k(x)+\sum_{i=1}^k x_i\partial_{x_i}p_k(x),
 \qquad
 C_k=\frac12\int_{\mathcal C_k}|D_k(x)|\,dx .
 \tag{21}
\]
The differential operator is the generator of dilations of densities. The integral is finite and strictly positive.

**Theorem 3 (known sharp rate, with uniformity refinement).** For every \(x\in\mathcal C_k\),
\[
 \lim_{t\to\infty}e^t\|P_t(x,\cdot)-\pi_k\|_{\rm TV}=C_k .
 \tag{22}
\]
The convergence is uniform over \(x_1\ge a\) for every fixed \(a>0\) (with no upper bound on other coordinates). The constant satisfies
\[
 \frac1e\le C_k\le\frac12\sqrt{E X_k},\qquad C_1=1/e .
 \tag{23}
\]

*Proof.* For a birth-index vector \(b\), let \(p_b\) be the product gamma density in (11) including the \(e^{-x_k}\) factor, but not its coefficient. Its homogeneous polynomial factor in gaps has degree \(b_k-k\). Thus
\[
 k p_b+\sum_i x_i\partial_i p_b=(b_k-x_k)p_b .
 \tag{24}
\]
Under \(p_b\), the total position \(X_k\) has gamma law of shape \(b_k\) and rate one, so the \(L^1\) norm of (24) is at most \(\sqrt{b_k}\) by variance. The expectation \(E B_k=E X_k<\infty\) follows from (6) and (4) by Tonelli/conditioning on the independent exponentials. Consequently the sum of the \(L^1\) derivative norms weighted by the birth probabilities in (11) is bounded by \(\sqrt{E X_k}\).

For precise differentiation, write \(\mathcal S_s f(x)=e^{ks}f(e^s x)\) for \(s\in\mathbb R\). It preserves the \(L^1\) norm and is strongly continuous there by ordinary dilation continuity (first for compactly supported continuous functions and then by density). For each \(p_b\) its strong derivative at zero is (24), either by direct gamma density differentiation or the fundamental theorem of calculus followed by strong continuity on the derivative. Moreover
\[
 \left\|\frac{\mathcal S_s p_b-p_b}{s}\right\|_1
 \le\|(b_k-x_k)p_b\|_1.
\]
Indeed integrate the strong derivative \(\mathcal S_u((b_k-x_k)p_b)\) from \(0\) to \(s\); its norm is constant. Dominated summation using the bound just proved gives the strong \(L^1\) derivative \(D_k\) of \(p_k\), with \(\|D_k\|_1\le\sqrt{E X_k}\). It agrees with the analytic pointwise derivative (21), either by locally uniform termwise differentiation or integration against test functions. Since (2) has density \(a_t^k p_k(a_t x)=\mathcal S_{\log a_t}p_k(x)\), \(\log a_t=-e^{-t}+O(e^{-2t})\) gives
\[
 e^t\|\pi_{k,t}-\pi_k\|_{\rm TV}\longrightarrow C_k .
 \tag{25}
\]

The discrepancy from deterministic-start law (3), bounded by (4), is \(o(e^{-t})\) uniformly over \(x_1\ge a>0\). The triangle inequality and its reverse applied to (25) prove (22). Finally projecting to the first coordinate cannot increase total variation, and the first-coordinate marginal is \(\operatorname{Exp}(1)\), dilated in \(\pi_{k,t}\) by \(1/a_t\). Its derivative \((1-x)e^{-x}\) has half-\(L^1\) norm \(1/e\), from \(\int_0^1(1-x)e^{-x}\,dx=e^{-1}\). This establishes the positive lower bound and \(k=1\) equality. \(\square\)

The exact exponent and common deterministic-start coefficient in (22) are precisely the main prior result of [S29], independently reconstructed here. In the notation of [S29], formula (24) also shows that \(C_k=\tfrac12E|E[B_k\mid X]-X_k|\), agreeing with that manuscript's coefficient. The uniformity over \(x_1\ge a\) and bound \(C_k\le\tfrac12\sqrt{EX_k}\) in (23) are refinements of the preceding estimates. The next theorem quantifies the distinct contribution of initial states arbitrarily close to the left boundary \(x_1=0\) to stationary temporal dependence.

## 6. Exact stationary absolute-regularity rate

For \(u>0\), define \(\pi_k^{[u]}\) as the first \(k\) final top-card positions obtained by starting with the single finite top card \(u\) (all further cards at infinity), and running unit-rate Poisson insertion on the strip \((0,\infty)\times(0,1)\). Equivalently insert one deterministic point at \((u,0)\) before the ordinary strip points. No equality with a stationary probability measure is asserted. This explicit law can be sampled from the same Poisson geometry as (6) by adding the single specified point. It may have singular mass on configurations containing \(u\). Subsequent top-card positions are positive and distinct almost surely, because the Poisson process almost surely does not have spatial coordinate \(u\). Empty and singleton configurations agree below \(u\) under the natural coupling; whenever the empty configuration produces \(k\) positions below \(u\) they agree in their first \(k\) coordinates. In particular
\[
 d_k(u):=\|\pi_k^{[u]}-\pi_k\|_{\rm TV}
       \le \Pr_{\pi_k}(X_k\ge u),
 \tag{26}
\]
so this function is integrable. Measurability of \(d_k(u)\) follows by using a countable generating algebra of Borel sets to calculate total variation between the measurable probability kernels (finite Radon measures on the open Euclidean chamber).

Let the stationary process of \(k\) particles be extended to all physical times via (1). Its absolute-regularity coefficient, with the convention taking values in \([0,1]\), is
\[
 \beta_k(t)=\int_{\mathcal C_k}
        \|P_t(x,\cdot)-\pi_k\|_{\rm TV}\,\pi_k(dx).
 \tag{27}
\]
This is also the expected total-variation distance between the conditional law of the entire future path from time \(t\), given the history through time zero, and its unconditional law. The Markov property implies that this conditional law is \(P_t(x,\cdot)\) followed by the common future transition kernel; data processing gives at most the distance on the right of (27), and projection to the state at time \(t\) gives the reverse inequality.

**Theorem 4.**
\[
 \boxed{\displaystyle
   \lim_{t\to\infty} e^t \beta_k(t)
       = C_k+\int_0^\infty d_k(u)\,du .}
 \tag{28}
\]
The coefficient is finite, strictly positive, and in the one-particle case equals \(1+1/e\). In particular the stationary process has absolute-regularity decay \(\Theta_k(e^{-t})\).

*Proof.* Write \(b_t=\|\pi_{k,t}-\pi_k\|_{\rm TV}\). By (3), for any starting state \(x\),
\[
 \left|\|P_t(x,\cdot)-\pi_k\|_{\rm TV}-b_t\right|
  \le \Pr_{\pi_k}(X_k\ge (e^t-1)x_1).
 \tag{29}
\]
By Section 3, under \(\pi_k\), \(X_1\) is unit exponential and independent of the positive vector of later spacings. Let \(G=(g_2,\ldots,g_k)\) denote that vector, with law \(\nu\); for \(k=1\) use the empty vector with unit mass. Write \(x(x_1,G)\) for the state with that first coordinate and these gaps. Substitute \(x_1=\delta u\), with \(\delta=e^{-t}\), in (27) and subtract \(b_t\). Then
\[
 \frac{\beta_k(t)-b_t}{\delta}
 =\int_0^\infty \int e^{-\delta u}
   \bigl(\|P_t(x(\delta u,G),\cdot)-\pi_k\|_{\rm TV}-b_t\bigr)
     \nu(dG)\,du .
 \tag{30}
\]
For \(\delta\le1/2\), (29) bounds the absolute integrand by \(\Pr(X_k\ge u/2)\), which is integrable by (4).

For each fixed \(u>0\) and each fixed positive \(G\), we claim that
\[
 P_t(x(\delta u,G),\cdot)\ \longrightarrow\
                 \pi_k^{[u]}\quad\text{in total variation.}
 \tag{31}
\]
The first initial top-card coordinate in final units is \(u\); all the other initial top-card coordinates tend to infinity, since \(g_2>0\) if \(k>1\). The new strip has height \(1-\delta\). Couple it with the unit-height strip by restriction. For any fixed cutoff \(R>u\), for sufficiently small \(\delta\) the other initial cards all exceed \(R\), and the two point sets in \((0,R]\times(0,1)\) coincide unless there is a point in the last strip of area \(R\delta\). This latter event has probability at most \(R\delta\). By local evolution below \(R\), the two systems' configurations agree there whenever the point sets agree. With probability tending arbitrarily close to one as \(R\to\infty\), the singleton unit-strip system has at least \(k\) particles below \(R\): adding a single point cannot decrease the maximum number of increasing points, so its \(k\)-th position is at most that of the empty system, and (4) applies. If the two systems agree below \(R\) and the singleton system has \(k\) particles there, their first \(k\) positions are exactly equal. Hence their mismatch probability is at most \(R\delta+\Pr_{\pi_k}(X_k>R)\) for sufficiently small \(\delta\). First send \(\delta\to0\) then \(R\to\infty\). This proves (31) including any singular atom at \(u\), without needing continuity of the law in the initial position.

As \(b_t\to0\), the integrand in (30) tends to \(d_k(u)\) for each fixed \(u,G\). Dominated convergence using (29) now gives (28) in conjunction with (25). The integral is finite by (26); in fact it is at most \(EX_k\). The positivity follows already from \(C_k>0\).

For \(k=1\), Poisson insertion with the initial singleton \(u\) gives \(\min(u,E)\) for \(E\sim\operatorname{Exp}(1)\). Its law agrees with the exponential density below \(u\), replaces the entire remaining tail mass by an atom at \(u\), and hence has TV distance \(e^{-u}\) from the exponential law. Integrate this to obtain \(1\), and add \(C_1=1/e\). This proves the claimed exact constant. \(\square\)

The two sharp constants have different origins. The common deterministic-state constant \(C_k\) is the amount of stationary density displaced by the missing early strip. At stationarity an additional \(e^{-t}\)-scale fraction of initial states have their first particle at distance \(O(e^{-t})\) from the origin. Those retain a visible initial singleton at time \(t\); their precise effect is the integral in (28). Replacing stationary averaging by a uniform fixed-state estimate would miss this term.

## 7. Scope and exact comparisons

Theorem 4 gives the exact first-order absolute-regularity coefficient of the stationary process. The preceding joint density, finite arithmetic formula and truncation, and infinite-order location obstruction and deterministic-start sharp exponent are independent reconstructions of [HD,S24,S29]; they are retained to specify the full setting of the new temporal result. It does not claim a finite-dimensional Markov representation solely in the particle positions considered as a sequence of spatial ranks. Such a claim is expressly ruled out by Theorem 2. The auxiliary shape process is Markov with countably many diagram states. We do not claim that its finite-state truncation is an exact finite-state model.

The exact stationary representation, the top-card compatibility, and qualitative coupling are classical within this model. The RSK growth probabilities and skew determinant are also classical in their own right. The main distinct contribution here is the boundary-layer mixing formula (28); formulas (11)–(13), the all-finite-order spatial obstruction and the fixed-start dilation formula (22) have exact earlier antecedents in [HD,S24,S29] and are not presented as discoveries. The conditional hook likelihood-ratio proof is an alternate derivation of the position-index obstruction of [S24]. We make no universality claim about different jump kernels, other drift speeds, or the original unscaled whole-line equilibrium Hammersley process.

An exact combinatorial diagnostic enumerates all permutations through size eight, compares their complete first-row birth-index patterns to those obtained by Young-lattice paths weighted by the hook dimension of the terminal diagram, and checks (19) for \(j=2\) and \(2\le b\le20\). The independent finite arithmetic is only a supplement to the proofs. The diagnostic does not establish convergence or infinite spatial memory by experiment.

## References

[A] David Aldous, *A one-dimensional drift-jump particle process*, Open research problems page (posted February 2018), https://www.stat.berkeley.edu/~aldous/Research/OP/left_Hamm.html . The page explicitly asks for a fairly explicit stationary distribution and refers to the following notes. Its index is https://www.stat.berkeley.edu/~aldous/Research/OP/index.html .

[AD93] David Aldous, Persi Diaconis, *Patience Sorting, Longest Increasing Subsequences and a Continuous Space Analog of the Simple Asymmetric Exclusion Process*, unfinished unpublished notes, July 8, 1993, https://www.stat.berkeley.edu/~aldous/Research/OP/patience.pdf . Actual §1.5 introduces the recording-tableau distribution; §4.1 equations (41)–(42) give the stationary order-statistic representation, Lemma 33 gives a qualitative coupling result, and §4.2 equations (45)–(48) give the exact first-two-rank density and the immediately subsequent remark questions the spatial Markov property. These are direct antecedents and are not claimed as new.

[HD] Zixuan He, *Explicit stationary prefix densities for the drifting Hammersley process*, WRS-P004220-v1, 2026, https://worldresearchstate.com/research/papers/WRS-P004220/v/1/ . Gives explicit stationary prefix densities, tableau weights and truncation control; the full stationary-prefix density question is already addressed there.

[S24] B. Stone, *Stationary joint determinants and infinite particle-index memory for the left Hammersley drift–jump process*, December 24, 2026. Actual immutable source: https://github.com/blakestone-x/math/blob/3eeed573cb0d1bec1f590c04e93927a8a7fe1294/Probability/Aldous-Left-Hammersley-Explicit-Stationary-Determinants-Infinite-Memory-20261224/paper.tex . Its two main theorems establish the all-rank determinant density with certified truncation, and the stronger infinite-order non-Markov theorem for both positions and gaps. Its quantitative time coupling also precedes the present construction. Theorems 1–2 here are independent reconstructions, with no first-proof claim.

[S29] B. Stone, *Exact first-order total-variation mixing for finite drifting Hammersley particles*, December 29, 2026. Actual immutable source: https://github.com/blakestone-x/math/blob/3eeed573cb0d1bec1f590c04e93927a8a7fe1294/Probability/Aldous-Diaconis-Drifting-Hammersley-Exact-TV-Mixing-20261229/manuscript.tex . Its main theorem gives the same deterministic-start asymptotic and coefficient by comparison with the exact dilation of the gamma-gap mixture. Section 5 here reconstructs that established result, with the uniform-on-bounded-away-starts statement and derivative upper bound noted above; Section 6 concerns the different stationary absolute-regularity average and its boundary-layer contribution.

[H] Zixuan He, *Spatial memory in the stationary patience-sorting particle process*, WRS-P007990 v1, December 12, 2026, https://worldresearchstate.com/research/papers/WRS-P007990/v/1/paper.pdf . Actual Theorem 1 proves the first-order non-Markov statement, that \(X_1\) and \(X_3\) are not conditionally independent given \(X_2\). Its spacing-dependence argument uses the differing next-birth probabilities at \(B_2=2,3\), via a Laplace-mixture comparison. His final Section 3, p.4 explicitly leaves open whether more spatial history restores a Markov description. This establishes the first-order negative answer to the original remark; we explicitly do not claim that order-one conclusion as new. The infinite-order position obstruction reconstructed here was already established in [S24], whose scope also includes the gap sequence.

[AD95] David Aldous, Persi Diaconis, *Hammersley's interacting particle process and longest increasing subsequences*, Probability Theory and Related Fields 103 (1995), 199–213. The classical half-line Hammersley graphical process and local bulk limiting Poisson law are prior.

[AD99] David Aldous, Persi Diaconis, *Longest increasing subsequences: from patience sorting to the Baik–Deift–Johansson theorem*, Bulletin of the American Mathematical Society 36 (1999), 413–432, https://www.stat.berkeley.edu/users/aldous/Papers/me86.pdf . The survey's Section 5.2 mentions the leftmost pile model and credits the original patience sorting and Hammersley theory.

[RSK] Classical Robinson–Schensted correspondence, Young-lattice Plancherel growth, hook-length formula, and skew Jacobi–Trudi specialization (Aitken's determinant for skew standard tableaux). For the proof (7), [AD93, §1.5, equations (10)–(11)] already supplies the recording-tableau distribution from which the transition follows.

[PL] Mikołaj Marciniak, Łukasz Maślanka and Piotr Śniady, *Poisson limit theorems for the Robinson–Schensted correspondence and for the multi-line Hammersley process*, Advances in Applied Mathematics 145 (2023), 102478, DOI 10.1016/j.aam.2022.102478, arXiv:2005.13824, primary publisher article https://www.sciencedirect.com/science/article/abs/pii/S0196885822001622 . Its local bulk Poisson limit results for the row coordinates and relation to scaled Hammersley jumps are distinct asymptotic results. The present fixed-rank stationary law is not a new local bulk limit theorem.

The refined priority comparison recovered the exactly preceding stationary-density, infinite-order memory and deterministic-start mixing results [HD,H,S24,S29]. The original representation, two-particle density and qualitative coupling remain directly attributed to [AD93]. The scope of the present manuscript's new quantitative conclusion is the exact stationary absolute-regularity coefficient (28), rather than those already established results.
