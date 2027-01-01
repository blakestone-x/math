# A phase-dependent law of the entire inverse totient fiber

## Abstract

Under the structural and counting propositions reported in OpenAI's September 25, 2026 manuscript *An asymptotic formula for the number of totients*, the entire inverse fiber of a uniformly chosen distinct totient has a phase-dependent limit law. The law of the finite vector of ratios of all preimages to the least preimage converges in total variation; the joint law including all preimages normalized by the totient converges weakly in a natural finite-vector metric. Both laws vary continuously with the phase, and every realizable relative inverse-fiber profile has positive mass uniformly in phase. The size of the sampled totient divided by the sampling bound converges jointly to an independent uniform random variable. Consequently the complete set of preimages divided by the sampling bound has a limit along every phase subsequence, with simultaneous interval-query probabilities. These conclusions concern the whole inverse fiber rather than only its least member. The scalar asymptotic for distinct totients, fixed-threshold counts, and the phase quotient concerning Erdős Problem 417 are antecedents, not new claims here.

## 1. Scope and inputs

Write \(\mathcal V=\{\phi(n):n\ge1\}\), \(V(x)=|\mathcal V\cap[1,x]|\), and list the inverse fiber of \(v\in\mathcal V\) in increasing order as
\[
 \phi^{-1}(v)=\{n_1(v)<\cdots<n_{r(v)}(v)\}.
\]
It is nonempty and finite. Define its scale-invariant profile and reciprocal normalized profile by
\[
 C(v)=(1,n_2(v)/n_1(v),\ldots,n_{r(v)}(v)/n_1(v)),
 \qquad B(v)=(v/n_1(v),\ldots,v/n_{r(v)}(v)).
\]
The entries of \(B\) are in \((0,1]\), in decreasing order. Let \(\mathcal C=\{C(v):v\in\mathcal V\}\), a countable set, equipped with the discrete metric. For inverse vectors use the complete separable space
\[
 \mathcal B=\bigsqcup_{r\ge1}\{b\in[0,1]^r:b_1\ge\cdots\ge b_r\},
\]
with distance one across lengths and supremum distance within lengths. Let \(\mathcal B_+\) be its positive-coordinate subspace. On \(\mathcal S=\mathcal C\times\mathcal B\) take the maximum product metric (bounded by one). We use total variation on \(\mathcal C\) and bounded-Lipschitz distance on \(\mathcal S\), with tests \(0\le h\le1\), Lipschitz constant at most one; either usual constant convention gives an equivalent metric.

Our only substantial arithmetic input is the collection of structural and counting propositions in [1], for which this paper is a conditional consequence. We do not independently certify those propositions or claim their original results. We retain [1]'s notation \(B=\log\log x\) in source formulas only (the bold or functional \(B(v)\) above is a different object), \(m=\lfloor(\log B-\log\log B)/\lambda\rfloor\), \(\theta(x)\) its fractional part, \(\lambda=\log(1/\rho)>0\), \(R=m-H,\ L=m-\lfloor\log\log H\rfloor,\ G_m\) its normalization. The cut \(H\) is a sufficiently large fixed integer before \(x\to\infty\); only thereafter does \(H\to\infty\). Put \(Z(x)=xG_m/\log x\).

Here are the exact inputs used, and their roles:

1. [1, Proposition 3.3 and its proof (3.11), pp. 9, 13] discard a set of \(o_H(1)Z(x)+o_{x;H}(Z(x))\) values so that every preimage of each remaining value is basic. A basic witness \(n=p_0\cdots p_R w\) has bounded arithmetic tail \(w\) (in terms of \(H\)), with \(\log w<\exp(.89b_R)\), and prime \(p_R\) in prescribed band \(\log_2 p_R\ge .9\tilde b_R\). The parameters in (3.2), p. 7 satisfy \(\tilde b_R/b_R=1+o_{x;H}(1)\) and \(b_R=\alpha H\rho^{-H}\), with \(\alpha\) uniformly bounded above and away from zero.
2. [1, Proposition 5.3, p. 27] for \(t=x\) or \(x/c\), \(c>1\) fixed, with common parameters from \(x\), gives an exceptional set \(E^*(t)\) of values and counts of tuples over it both bounded by \((\epsilon_H+o_{x;H}(1))Z(x)\), \(\epsilon_H\to0\). Outside it there is exactly one tuple \((p_0,\ldots,p_R,d)\) of value \(v=d\prod_i(p_i-1)\), and every preimage has that same prefix and remaining factor of totient \(d\). The distinct prefix primes are larger than the basic tail.
3. [1, Section 6.1, (6.1)–(6.3), Proposition 6.1 and proof pp. 28–29] sums over data \((d,p_1,\ldots,p_R)\in D_H(x)\) (each datum once), with weight \(1/(d\prod_{i=1}^R(p_i-1))\). The unweighted mass is \(\ll K_HG_m\), \(K_H=H^{o(1)}\). Given the datum and \(D=d\prod_{i=1}^R(p_i-1)\), the eligible \(p_0\) are precisely primes \(x^{.9}\le p_0\le1+t/D\). Their count is \(t(1+o_{x;H,c}(1))/(D\log x)\) uniformly in data.
4. [1, Lemmas 6.3–6.4, Proposition 6.5 and proof pp. 29–33] replace the arithmetic mass by a finite-cut coefficient. The possible tail witnesses form a finite universe for fixed \(H\), uniformly in phase. The approximation error normalized by \(G_m\) is bounded by \(\epsilon_H+o_{x;H}(1)\), independent of phase and bounded nonnegative weight. The coefficient is expressed as a nonnegative weighted sum of finite-union probabilities, (2.7)–(2.8).
5. [1, Lemma 6.6 and Theorem 2.1] provide exact phase sequences tending to infinity for every phase, and \(V(x)/Z(x)=A(1;\theta(x))+o(1)\), where the limiting coefficient is bounded above and away from zero uniformly in phase. [1, Lemma 7.2, pp. 36–37] records the full-fiber propagation theorem from Ford [2], for each fixed seed \(d\): a positive proportion (constant depending on \(d\)) of all distinct totients \(\le x\), for every sufficiently large \(x\), have inverse fiber exactly \(b\phi^{-1}(d)\) for some integer \(b\).

The first four inputs are statements about actual arithmetic data, not an assumed stochastic model. We explicitly extend their scalar calculation to arbitrary functions of the discrete tail in Section 3.

### Theorem

There exist probability measures \(\nu_s\) on \(\mathcal C\) and \(\pi_s\) on \(\mathcal S\), for phases \(s\in\mathbb R/\mathbb Z\), such that the following hold. Draw \(v\) uniformly from \(\mathcal V\cap[1,x]\), and define \(U_x=v/x\).

(a) The law of \(C(v)\) differs from \(\nu_{\theta(x)}\) by \(o(1)\) in total variation. The law of \((C(v),B(v))\) differs from \(\pi_{\theta(x)}\) by \(o(1)\) in bounded-Lipschitz distance. Its first marginal is \(\nu_s\), and \(\pi_s\) is supported on pairs satisfying \(B\in\mathcal B_+\) and \(C_i=B_1/B_i\) in corresponding coordinates.

(b) Both \(s\mapsto\nu_s\) (total variation) and \(s\mapsto\pi_s\) (bounded-Lipschitz) are continuous on the phase circle. Every \(c\in\mathcal C\) satisfies \(\inf_s\nu_s(\{c\})>0\).

(c) Uniformly for bounded-Lipschitz tests on \([0,1]\times\mathcal S\), the law of \((U_x,C(v),B(v))\) differs by \(o(1)\) from \(\operatorname{Unif}[0,1]\otimes\pi_{\theta(x)}\). More strongly, the joint cumulative distribution of \(U_x\) and the discrete profile satisfies
\[
 \sup_{0\le u\le1}\sup_{A\subseteq\mathcal C}
 \left|\Pr(U_x\le u,C(v)\in A)-u\nu_{\theta(x)}(A)\right|\longrightarrow0.
\]

(d) For any sequence \(x_j\to\infty\) with phase tending to \(s\) on the circle, the complete ordered vector
\[
 (n_1(v)/x_j,\ldots,n_{r(v)}(v)/x_j)
\]
converges in distribution on the disjoint union of finite positive ordered real vectors to \((U/b_1,\ldots,U/b_r)\), where \((C,b)\sim\pi_s\) and \(U\) is independent uniform. The cardinality \(r\) and the relative profile converge jointly as well. In particular any fixed finite set of interval-count queries with interval endpoints in \([0,\infty]\) have a joint limiting law. The same describes the probability that at least one, exactly \(k\), or all of the preimages belong to a specified fixed scaled interval.

## 2. Upgrading common-prefix existence to exact fiber factorization

For all positive integers \(z\), \(\phi(z)\ge\sqrt{z/2}\). Indeed, for each prime power \(p^a\), \(p^{a-1}(p-1)/p^{a/2}\ge1\) except \(p^a=2\), for which it equals \(1/\sqrt2\): for odd \(p\) already \(p-1\ge\sqrt p\), and for \(p=2,a\ge2\) the ratio is \(2^{a/2-1}\). Multiply the factors. Consequently every solution of \(\phi(z)=d\) obeys \(z\le2d^2\).

Take fixed sufficiently large \(H\), then sufficiently large \(x\), and a value outside the exceptional set of input 2. Its unique datum supplies a basic witness with tail \(w\) and \(d=\phi(w)\). For large \(x\) the lower band gives \(\log p_R\ge\exp(.895b_R)\), whereas \(2\log w+\log2<2\exp(.89b_R)+\log2\). Since \(b_R\to\infty\) uniformly as \(H\to\infty\), the latter is strictly less than the former. Thus
\[
 \max\phi^{-1}(d)\le2d^2\le2w^2<p_R.
\]
Every member of this tail fiber is coprime to the prefix product \(Q=\prod_{i=0}^R p_i\). Multiplicativity of \(\phi\) gives \(\phi(Qz)=v\) for each \(z\) in the full tail inverse fiber. Input 2 proves the opposite inclusion. We obtain the exact equality
\[
 \phi^{-1}(v)=Q\,\phi^{-1}(d).                                      \tag{1}
\]
No comparison of least preimages alone would imply the reverse inclusion; the stronger uniform tail bound is essential.

In particular
\[
 C(v)=C(d),\qquad B(v)=a_QB(d),\qquad
 a_Q=\prod_{i=0}^R(1-p_i^{-1}).                                    \tag{2}
\]
The same geometric-band estimate used in [1, Section 7.1] for the reciprocal prefix product gives
\[
 \sup_{\text{allowed tuples}}(1-a_Q)\le \sup\sum_{i=0}^R p_i^{-1}
 \le\eta_H+o_{x;H}(1),\qquad \eta_H\to0.                            \tag{3}
\]
For clarity, the smallest prefix prime has \(\log p_R\ge\exp(.895b_R)\); going upward through the indexed bands, the lower centers grow geometrically in the distance from \(R\). Thus the sum of reciprocal primes is dominated by a convergent sum with first term tending to zero, independent of the number \(R\); the largest prime contributes at most \(x^{-.9}\). This is also the uniform prefix estimate explicitly employed in the source's proof after its Lemma 7.3, pp. 36–37.

## 3. The discrete tail coefficient is a measure

For \(g:\mathcal V\to[0,1]\), arbitrary, define
\[
 M_g(x;H)=\sum_{(d,p_1,\ldots,p_R)\in D_H(x)}
          \frac{g(d)}{d\prod_{i=1}^R(p_i-1)}.
\]
Source (6.1) uses \(g(d)=f(\ell(d)/d)\). We require arbitrary \(g\), and cannot infer this extension merely by selecting \(f\), since different \(d\)'s can have identical least-preimage ratios. Instead inspect the proof: Lemma 6.3 bounds the possible tails and witnesses for fixed \(H\). Lemma 6.4 associates to each \(d\) the union of prefix regions indexed by its witnesses, not a sum over their multiplicities, and replaces prime sums by exponential-volume expressions. Every contribution is multiplied by the same fixed factor \(g(d)/d\); the total absolute error is bounded with \(g\equiv1\). In the proof of Proposition 6.5, finite inclusion-exclusion of a witness union writes its intersections in terms of
\[
 C_T(h)=\max_{\eta\in T}D(h,\eta),\qquad
 S_T=\sum_{h\ge H}\rho^h C_T(h).
\]
These depend on witnesses and parameters, not on \(g\). The replacement of the corresponding finite simplex term by its exponential limit has error \(o_{x;H}(1)\) uniform in phase, and the number of terms is finite uniformly in phase. Multiplying them by \(0\le g(d)\le1\) preserves the same uniform convergence. Thus the very calculation proving source (6.11) proves
\[
 \sup_{0\le g\le1}\left|M_g(x;H)/G_m-A_H(g;\theta(x))\right|
 \le\epsilon_H+o_{x;H}(1),                                         \tag{4}
\]
where
\[
 A_H(g;s)=\rho^{H(H-1)/2}(\gamma/\alpha_s)^H
 \sum_d\frac{g(d)}d
           \Pr\Big(\bigcup_{\eta\in W_{H,s}(d)}E_\eta\Big).          \tag{5}
\]
Here \(W_{H,s}(d)\), \(E_\eta\), and \(\alpha_s\) are precisely the witnesses, exponential events, and phase scale of [1, (2.7)–(2.8)]. In particular (5) is a finite positive measure on the discrete tail values \(d\), with finite support independent of \(s\). The union is crucial; a witness-counting weight would generally overcount a datum and is not used.

Let \(\sigma_H(s)\) denote its pushforward under \(d\mapsto (C(d),B(d))\). Its first marginal is denoted \(\xi_H(s)\); both have total mass \(A_H(1;s)\). The finite support is independent of phase. The coefficient for \(g\equiv1\) is the source's original coefficient.

## 4. Uniform weighted approximation

Fix \(0<u\le1\) (write \(t=ux\)). First let \(h:\mathcal C\to[0,1]\) be arbitrary. For every good value \(v\le t\) equation (1) gives the exact weight \(h(C(d))\). On exceptional values and their incident tuples the total possible error is at most their two counts, each \(\ll(\epsilon_H+o_{x;H,u}(1))Z(x)\). Consequently the sum over values weighted by \(h(C(v))\) can be replaced by the sum over all tuples weighted by \(h(C(d))\), uniformly in all such \(h\). The source's uniform prime count in input 3 and bound \(M_1\ll K_HG_m\) replace the latter, after division by \(Z(x)\), by \(u M_{h\circ C}(x;H)/G_m+o_{x;H,u}(1)\). Apply (4) to obtain
\[
 \sup_{0\le h\le1}
 \left|\frac1{Z(x)}\sum_{v\le ux,\ v\in\mathcal V}h(C(v))
       -u\int h\,d\xi_H(\theta(x))\right|
 \le e_H+o_{x;H,u}(1),\qquad e_H\to0.                              \tag{6}
\]
The coefficient error is uniform over all subsets of the countable profile space, not merely each fixed subset.

Next let \(h:\mathcal S\to[0,1]\) have Lipschitz constant at most one. For good values use (2)–(3) to compare \(h(C(v),B(v))\) with \(h(C(d),B(d))\). Their difference is at most \(\eta_H+o_{x;H}(1)\), because the same length and same first coordinate profile are being compared. There are at most \(V(x)=O(Z(x))\) good values. The exceptional counts and prime summation work just as before, now with \(g(d)=h(C(d),B(d))\). Thus
\[
 \sup_{h\in{\rm BL}_1(\mathcal S)}
 \left|\frac1{Z(x)}\sum_{v\le ux,\ v\in\mathcal V}h(C(v),B(v))
        -u\int h\,d\sigma_H(\theta(x))\right|
 \le e'_H+o_{x;H,u}(1),\qquad e'_H\to0.                            \tag{7}
\]
The \(o(1)\)'s here are uniform in tests, because each source error either bounds all tuples without weights or has a finite uniformly bounded witness universe. They are not claimed uniform as \(u\downarrow0\). That is unnecessary.

## 5. Limiting measures and phase uniformity

For any phase \(s\in[0,1)\), input 5 supplies an exact phase sequence \(x_i\to\infty\) satisfying \(\theta(x_i)=s\). Compare (6) at \(u=1\) for two cuts along this sequence; the comparison quantity is independent of the cuts. Hence
\[
 \sup_s\sup_{0\le h\le1}\left|\int h\,d(\xi_H(s)-\xi_K(s))\right|
 \le e_H+e_K.
\]
Finite measures on the countable discrete space form a complete space in total variation. Therefore \(\xi_H(s)\to\xi(s)\) uniformly in phase in total variation. Similarly the total masses converge uniformly to the same positive coefficient \(A(1;s)\) of [1], since the source proves its convergence with \(g=1\).

For the full measures, the analogous comparison from (7) makes \(\sigma_H(s)\) uniformly Cauchy in bounded-Lipschitz distance. One may invoke the completeness of the Prokhorov metric on finite measures with bounded masses over a complete separable metric space: bounded-Lipschitz and Prokhorov distances have uniform implications (for the nonnegative tests used here, a Lipschitz approximation to \(1_F\) for a closed set with transition width \(\delta\) gives the usual \(\delta^{-1}\) factor). Thus the Cauchy sequence has a finite-measure limit \(\sigma(s)\) and convergence is uniform in phase. Alternatively this follows directly from uniform tightness: for large fixed \(H\), its finite support controls the discrete profile and finite dimensions; the remaining factor \(\mathcal B\) in any one of those dimensions is compact. A test depending only on \(C\) is Lipschitz whenever its values lie in \([0,1]\), so mass outside those finitely many profiles is uniformly negligible for all sufficiently large cuts. This proves tightness and the same conclusion without using metric completeness.

The first marginal of \(\sigma(s)\) is \(\xi(s)\) by testing on the first coordinate. Its mass is \(A(1;s)\). Define \(\nu_s=\xi(s)/A(1;s)\), \(\pi_s=\sigma(s)/A(1;s)\). This denominator is positive uniformly in phase. Dividing (6)–(7) by \(V(x)/Z(x)\) and then taking \(H\to\infty\) proves, for every fixed \(u>0\),
\[
 \sup_{A\subseteq\mathcal C}|\Pr(U_x\le u,C(v)\in A)-u\nu_{\theta(x)}(A)|\to0,
\]
and the corresponding bounded-Lipschitz assertion on \(\mathcal S\). In particular \(u=1\) gives (a)'s convergence; a finite partition of \([0,1]\) and monotonicity in \(u\) gives the claimed uniform cumulative statement including \(u=0\).

Every realizable profile is an atom: fix \(d\) with \(C(d)=c\). Ford's propagation (input 5) gives \(\Pr(C(v)=c)\ge\eta_d>0\) for every large \(x\). Along an exact phase sequence use total variation convergence to obtain \(\nu_s(\{c\})\ge\eta_d\) for every \(s\). No uniform lower bound across different \(c\)'s is asserted.

### Positive coordinates and profile compatibility

One must not infer positive support of the limit solely from positive coordinates of finite-cut measures. Fix any small \(\varepsilon>0\). Choose \(H\) so large that the exceptional proportion for sampling up to \(x\) is less than \(\varepsilon\) for all sufficiently large \(x\), and that \(a_Q\ge1/2\) for each good tuple. The possible tail values are finite for this \(H\); their inverse fibers are finite and positive, so all good full profiles belong to a fixed finite set \(F_H\subset\mathcal C\), have fixed compatible lengths, and have their smallest reciprocal normalized coordinate at least some \(\delta_H>0\). The set of pairs with these properties and \(c_i=b_1/b_i\) is closed in \(\mathcal S\): there are finitely many discrete first coordinates, and division is continuous for \(b_i\ge\delta_H\). It receives mass at least \(1-\varepsilon\) in the empirical law, and therefore also in \(\pi_s\), by exact phase sequences and the closed-set Portmanteau inequality. This holds for every \(s\) with the same set. Letting \(\varepsilon\downarrow0\) proves that the limiting reciprocal vector lies in \(\mathcal B_+\), has compatible length and correct profile almost surely, with uniform tightness away from zero in this stated sense.

## 6. Phase-circle continuity

For fixed \(H\), (5) has finite support, and the phase-dependent weights have one-sided limits everywhere on \([0,1)\), also at the right endpoint \(1^-\). This follows directly from the finite witness conditions (2.5) of [1]: each fixed witness has band constraints \(0.9\alpha_s h\rho^{-h}\le v_h\le1.1\alpha_s h\rho^{-h}\) and \(\log a\le\exp(2\alpha_s P\rho^{-P})\); the other inequalities are phase-independent. Since \(\alpha_s=\lambda e^{\lambda s}\) is continuous strictly increasing on the cut-open phase interval, each such witness can enter or leave at only finitely many threshold points, and each exponential-union term (2.8) is continuous on intervals where the witness set is constant. Thus the finite coefficient is therefore piecewise continuous with finitely many possible witness transitions. We need only one-sided limits, not their agreement. This finite-cut phase regularity and the adjacent-scale method are also used for the scalar quotient in Plasma AI [4]. We give the measure-level argument, which avoids needing a formula for the normalizing jump at phase wrap.

For sufficiently large \(H\), \(A_H(1;s)\) is uniformly bounded below by the limiting positive lower bound. Hence the normalized coefficients \(\xi_H(s)/A_H(1;s)\) and \(\sigma_H(s)/A_H(1;s)\) have one-sided limits in their respective metrics. Their uniform convergence implies that \(\nu_s,\pi_s\) have one-sided limits too, including from \(1^-\). It remains to identify them with the actual value at each phase and check the wrap.

Fix any \(s_0\). Along an exact phase sequence \(x_j\to\infty\), compare the *normalized empirical probability measures* with sampling bounds \(x_j-1,x_j,x_j+1\). These measures differ in total variation by \(O(1/V(x_j))\): a single step changes the count of distinct integer totient values by at most two, and the observed profile pair \((C(v),B(v))\) does not depend on the sampling bound. The quantity \(V(x_j)\to\infty\). The unwrapped phase function \((\log\log\log x-\log\log\log\log x)/\lambda\) is strictly increasing for sufficiently large \(x\), and its difference between adjacent bounds tends to zero. Thus the three phases approach \(s_0\) from below, exactly, and from above on the circle, with \(1^-\) as the left side if \(s_0=0\). The proved approximations at every bound identify their respective limits as the one-sided phase laws and the exact phase law. The vanishing empirical measure differences force agreement. This proves both metric continuities. In particular the argument does not assume continuity of the scalar unnormalized source coefficient through a phase wrap.

## 7. Independence of size and the full inverse vector

For fixed \(u>0\), Section 5 already proves the product limit for tests of the form \(1_{[0,u]}(U)h(C,B)\), \(h\) bounded Lipschitz. Differences give any interval in \(U\). To obtain uniform bounded-Lipschitz distance on the product, take a finite mesh of \([0,1]\) of size at most \(\delta\). Replace any test by one which evaluates its \(U\) variable at a chosen point in each bin, holding the other variables fixed. Its uniform error is at most \(\delta\); the resulting finitely many tests of \((C,B)\) are all bounded Lipschitz, so the total approximation error tends to zero at fixed mesh. Let \(\delta\downarrow0\). This proves the stronger phase-uniform weak product law in (c).

The map
\[
 (u,c,b)\longmapsto (c,(u/b_i)_{i=1}^{r})
\]
is continuous on \(u>0\), \(b\in\mathcal B_+\), at compatible pairs, with the disjoint-union convention on dimensions. Its complement has zero limiting measure: \(U\) is uniform, positive almost surely, and Section 5 proved positive coordinates. If \(\theta(x_j)\to s\), continuity of \(\pi_s\) and the product approximation give weak convergence to \(\operatorname{Unif}[0,1]\otimes\pi_s\); apply the continuous mapping theorem. By (2), the mapped empirical vector is precisely \((n_i(v)/x_j)\). A condition \(U/b_i=a\) with fixed finite \(a\) has probability zero, since conditionally on \(b\) the variable \(U\) is continuous. There are only finitely many coordinates almost surely; hence simultaneous interval counts introduce no discontinuity of positive probability, regardless of open or closed endpoint conventions. This proves (d).

## 8. Relation to prior questions and exact limitations

Erdős and Hall's distinct-totient scaling question has the reported solution [1, Theorem 2.1], with fixed-threshold counts linked to the least preimage in Theorem 2.2. Ford's full-fiber propagation for each individual seed is older, already explicitly credited and used in [1, Lemma 7.2]. It supplies support positivity here, not the whole phase law. In particular let \(V_k(x)\) count totients having exactly \(k\) preimages. Ford [2, §1.2, p. 2, Conjecture 1] conjectures that \(V_k(x)/V(x)\) has a limit for every fixed \(k\ge2\); his Theorems 2–3 supply lower bounds for realizable multiplicities and a uniform upper tail. Our theorem gives the more detailed phase-resolved formula \(V_k(x)/V(x)=\nu_{\theta(x)}(\{c:|c|=k\})+o(1)\), with error uniform over multiplicity sets, and positive phase mass for every realizable multiplicity. It does not prove that these phase functions are constant, and thus does not settle Ford's Conjecture 1.

Erdős Problem 417 asks about the relationship between \(V(x)\) and \(V'(x)=|\{\phi(n):1\le n\le x\}|\). This is distinct from the complete fiber law. Our result gives \(V'(x)/V(x)=\int b_1\,d\pi_{\theta(x)}+o(1)\), since the event of some preimage \(\le x\) is \(U_x\le b_1\). One can obtain the phase-uniform error by the fixed mesh argument above (the uniform limiting \(U\) distribution bounds the probability of a strip of width \(2\delta\) around \(u=b_1\)); \(b_1\) is a bounded Lipschitz function on \(\mathcal S\). However, this scalar phase quotient is already present in Plasma AI [3, L65], which uses the weight \(f_0(r)=1/r\); its continuity is treated in [4, L43]. Plasma AI [5, L103] records the common-prefix and least-preimage factorization. Its December 4 research lead [7, lines 138–141] explicitly observes that the proof of Lemma 6.4 and Proposition 6.5 appears to extend to arbitrary bounded weights depending on the discrete tail value and phase, as an additional premise of a proposed scalar cofactor argument. We credit that reading; Section 3 makes it explicit for arbitrary bounded tail weights, and the new result is the measure-valued whole-fiber law. LeanMeanBean [6] gives an explicit bound for the quotient using the scalar least-preimage law. We neither claim a first quotient formula nor prove its phase-independence or nonconstancy. The new scope is the joint entire fiber, metric convergence (total variation on the countable rational profiles), full-support statement, and joint independent cutoff size, conditional on the actual structural and counting results of [1].

No priority assertion is made for the underlying reported mathematics. We do not assert that the phase dependence is nontrivial, nor any convergence in total variation for the normalized real inverse coordinates (that is generally impossible when approximating a continuous distribution by discrete ones). There is no assertion of bounded moments of the reciprocal coordinates' inverses.

## References

[1] OpenAI, *An asymptotic formula for the number of totients*, September 25, 2026, family 024, pp. 2–38. Actual primary manuscript: https://raw.githubusercontent.com/openai/math/main/preprints/An-asymptotic-formula-for-the-number-of-totients-September-25-2026/An-asymptotic-formula-for-the-number-of-totients-September-25-2026.pdf . In particular Proposition 3.3, (3.2), (3.11), Proposition 5.3, Lemmas 6.3–6.4, Proposition 6.5, Lemma 6.6, Lemma 7.2. The catalogue's Lean link is https://github.com/openai/math/blob/main/lean/docs/024.md ; we make no claim of independently replaying formal verification of those inputs.

[2] K. Ford, “The distribution of totients,” Ramanujan J. 2 (1998), 67–151; proof of Theorem 2 and Section 7.3 as explicitly identified in [1, Lemma 7.2]. Author's corrected text (directly read), especially §1.2, Theorems 2–3 and Conjecture 1: https://www.ford126.web.illinois.edu/wwwpapers/totients.pdf .

[3] ErdősProblems.ai, Problem 417, including Plasma AI L65: https://erdosproblems.ai/wiki/problems/arithmetic_functions/E0417 . This records previous scalar phase formula and exact scope of the remaining question.

[4] Plasma AI, L43, “Continuous totient phase ratio”: https://erdosproblems.ai/wiki/theory/number_theory/L43_continuous_totient_phase_ratio .

[5] Plasma AI, L103, “Totient tail cofactor factorization”: https://erdosproblems.ai/wiki/theory/number_theory/L103_totient_tail_cofactor_factorization .

[6] LeanMeanBean, *An explicit bound for Erdős problem 417*, October 10, 2026: https://erdosproblems.ai/wiki/library/arithmetic_functions/leanmeanbean_2026_explicit_bound_erdos_problem_417 .

[7] Plasma AI, “The Ratio of the Two Distinct-Totient Counts,” updated December 4, 2026: https://erdosproblems.ai/wiki/research/leads/distinct_totient_preimage_ratio , especially “Tail uniqueness and the cofactor fiber,” lines 128–171 of the currently rendered source (arbitrary bounded-weight observation at lines 138–141).

Audit status: conditional mathematical proof independently cold-checked by the root and two independent reviewers at 26,032 bytes, including the exact common-prefix reverse inclusion, finite measure coefficient extension, total-variation and bounded-Lipschitz convergence, positive-coordinate support, phase wrap, and full product law; all passed. The subsequent changes are attribution only (actual Ford Conjecture 1 and December 4 Plasma lead, directly read). Primary [1] actually read at its numbered propositions and proofs, including Proposition 5.3 and Proposition 6.5. Final live registry gate at 18:44 UTC January 1, 2027: WRS 14,045 entries and AIRR 5,252 entries, no exact whole-fiber profile match (one unrelated GCD-LCM kernel AIRR hit); own untruncated repository snapshot eb5c31656669bfc3b37b270164eb635f4e40481a (87,629 paths) returned only unrelated Totient-doubling/Fibers.lean and associated paper. Current exact searches found Ford, [1], [3–7] and separate finite-cutoff fiber enumeration, credited at their actual scope. This is a conditional consequence of [1], not authentication of those input propositions, not a first solution of Erdős 416 or 417, and not a resolution of Ford's phase-independent Conjecture 1.