# The complete random law of consecutive-divisor gap measures and continuity of every bounded concave gap statistic

Blake Stone — January 1, 2027

## Abstract

Erdős and Tenenbaum's 1983 theorem gives a limiting distribution for every bounded scalar statistic of consecutive divisor ratios. We identify their entire joint random empirical measure, with convergence in distribution in the total-variation topology on the countable set of possible gaps. In the independent geometric prime-factor model the corresponding measures converge almost surely in total variation. Their weak-topological support is exactly the closure of the finite arithmetic gap measures. Moreover, for every nonzero bounded continuous concave nondecreasing function of the logarithmic gap that vanishes at zero, its normalized arithmetic average has a continuous limiting distribution with full support on \([0,1]\); the same holds jointly in the sense that every nonzero nonnegative linear combination has no atoms and full scalar support after normalization. These assertions build upon the prime-rank smoothing and monotone logarithmic-union framework for dyadic occupancy in our preceding paper, not upon a first existence theorem for scalar distributions.

## 1. Statement and exact antecedents

Order the positive divisors of \(n\ge1\) as \(1=d_1<\cdots<d_{\tau(n)}=n\). Let \(g_i=\log(d_{i+1}/d_i)>0\). Write \(E=[0,\infty]\) with its compact topology (for example via \(x\mapsto x/(1+x)\)). The countable set of possible positive finite gaps is
\[
 \mathcal D=\{\log r:r\in\mathbb Q,\ r>1\}.
\]
For every \(n\) use the probability measure
\[
 \mu_n=\frac{\delta_\infty+\sum_{i<\tau(n)}\delta_{g_i}}{\tau(n)}. \tag{1}
\]
The single extra atom merely gives exact normalization; its mass tends to zero in density as \(\tau(n)\to\infty\).

Erdős and Tenenbaum [1, printed p. 126, Theorem 1 and Eq. (2)] prove that for *every* bounded real function \(\theta\) on \((0,1)\), the normalized sum \(\tau(n)^{-1}\sum_{i<\tau(n)}\theta(d_i/d_{i+1})\) has a limiting distribution in natural density. They discuss several specific cases in pp. 126–127, including the Erdős–Montgomery count and power functions of the ratio. This is the direct antecedent of the distributional questions here; the existence of individual limiting distributions is not new. For the normalized first power-ratio sum in particular, Erdős's 1982 survey [4, pp. 66–67] actually reports a July 1981 proof of a continuous distribution function, while his 1985 survey [5, printed p. 63] subsequently says that continuity had not been proved. We credit the earlier positive report and the later conflicting statement precisely, and make no first-priority claim for continuity of that special case. The general all-power and concave-cone result, full support and random measure topology below are the distinct scope. The additive and gap statistics of the related Balog–Erdős–Tenenbaum paper [3] are also distinguished below.

Our preceding dyadic occupancy paper [2] establishes a monotone independent-prime representation of an associated normalized logarithmic union length, uniform collision tail bounds via zeta sampling, and a Poisson prime-rank smoothing lemma excluding all atoms of that particular law. We use the same notation and explicitly restate the estimates needed for the general result.

**Theorem 1.** Let \(V_p\) be independent geometric prime valuations with \(\mathbb P(V_p\ge j)=p^{-j}\), \(j\ge0\), and \(M_y=\prod_{p\le y}p^{V_p}\). There exists a random probability measure \(\mu_\star\) on \(\mathcal D\) such that:

(a) \(\mu_{M_y}\to\mu_\star\) almost surely in total variation as \(y\to\infty\).

(b) For a uniform integer \(n\le X\), \(\mu_n\) converges in distribution to \(\mu_\star\) in the total-variation topology (equivalently in \(\ell^1(\mathcal D\cup\{\infty\})\)). In particular there is simultaneous distributional convergence of the integrals against any finite collection of bounded real tests on that countable set, and a single random measure realizes all of the scalar limiting laws of [1].

(c) The support of \(\mathcal L(\mu_\star)\) in the weak topology on \(\mathcal P(E)\) is exactly the weak closure of \(\{\mu_m:m\in\mathbb N\}\). We do not assert this closure description in the total-variation topology, where each fixed finite \(\mu_m\) has a nonzero atom at \(\infty\) while \(\mu_\star\) does not.

(d) Let \(\psi:[0,\infty)\to[0,\infty)\) be bounded, nonzero, continuous, nondecreasing and concave, with \(\psi(0)=0\), and define \(\psi(\infty)=\lim_{t\to\infty}\psi(t)=:L>0\). Then
\[
 \frac1{L\tau(n)}\sum_{i<\tau(n)}\psi(g_i)
\]
has a limiting distribution which is continuous and strictly increasing on \([0,1]\). Its random representative is \(\int \psi/L\,d\mu_\star\). In particular this holds for every fixed cap \(\min(t,H)\), and for such functions as \(1-e^{-rt}\) (\(r>0\)). Equivalently the normalized power-ratio average \(\tau(n)^{-1}\sum_{i<\tau(n)}(d_i/d_{i+1})^r\) has a continuous limiting law with full support \([0,1]\), since its difference from one minus the corresponding concave average is \(1/\tau(n)\). Every nonzero nonnegative linear combination of the concave functions obeys the same conclusion after normalization by its limit at infinity. We make no continuity claim for arbitrary bounded nonconcave tests, notably the Erdős–Montgomery indicator.

## 2. Collision control for the whole gap measure

For \(H>0\), put
\[
 U_H(m)=\bigcup_{d\mid m}[\log d-H,\log d),\qquad
 F_H(m)=\frac{|U_H(m)|}{H\tau(m)}
       =\int \min(t/H,1)\,d\mu_m(t). \tag{2}
\]
The equality follows by writing the union length as \(H+\sum_i\min(H,g_i)\). If \((m,r)=1\), the union for \(mr\) is the union of translates of \(U_H(m)\) indexed by the divisors of \(r\), so \(F_H(mr)\le F_H(m)\). Also for \(0<t\le H\),
\[
 |U_t(m)|\ge (t/H)|U_H(m)|. \tag{3}
\]
Thus for any two positive widths the corresponding \(F\)'s are comparable in both directions with positive constants depending only on their widths.

For a prime \(p\nmid m\) define
\[
 B_H(m,p)=\frac1{\tau(m)}
  \#\{(d,d'):d,d'\mid m,\ |\log d-\log d'-\log p|\le H\}.
\]
Section 2.1 of [2] proves the following with \(H=\log2\); its argument uses only that \(H\) is a fixed positive number, so applies verbatim with this \(H\). For all \(s\ge1\), let \(\mathbb P_s(V_p^{(s)}\ge j)=p^{-sj}\) independently, and \(M_{p-}^{(s)}=\prod_{q<p}q^{V_q^{(s)}}\). For any \(\eta>0\),
\[
 \lim_{Y\to\infty}\sup_{s\ge1}
 \mathbb P_s\left(\exists p>Y:V_p^{(s)}\ge2
       \ \ \text{or}\ \
       \sum_{p>Y,V_p^{(s)}=1}B_H(M_{p-}^{(s)},p)>\eta\right)=0. \tag{4}
\]
To specify the almost-sure form, for any \(\log2<a<1\) the proof splits into log-prime bands \(e^T<p\le e^{2T}\), with \(T=2^j\). The probability that the full product through \(e^{2T}\) has divisor count \(>T^a\) is \(O(T^{-\kappa})\) for a fixed \(\kappa>0\), uniformly in \(s\), by exponential moments of the geometric valuations. On the complementary event the expectation of the collision sum in the band is \(O_H(T^{a-1})\): extend each pair by the same extra divisor, condition on the removed prime being absent (cost at most two), and sum \(p^{-s}\) in a fixed-ratio interval, which is \(O_H(1/T)\). These geometric-band bounds are summable. Therefore at \(s=1\), by Borel–Cantelli and finite expected sums of nonnegative truncated quantities, almost surely there are only finitely many bad bands and squares, and
\[
 \sum_{\substack{p\ \mathrm{sufficiently\ large}\\ V_p=1}}
             B_H(M_{p-},p)<\infty. \tag{5}
\]
The same tail estimate (4) holds conditionally on prescribing a fixed finite integer \(m=M_Y\), for all \(Y\) beyond its prime factors and \(Y\to\infty\), since the outside geometric laws do not change and the divisor-count cutoff can be multiplied by the fixed \(\tau(m)\).

The new observation is that the collision estimate controls every short-gap atom simultaneously. If \(p\nmid m\), the logarithms of divisors of \(mp\) are the merge of the two disjoint ordered lists for \(m\) and their translate by \(\log p\). Before merging, each list contributes a copy of the finite gaps of \(m\). A short gap of length at most \(H\) in one list can be destroyed only by a point of the other list strictly between its endpoints. Each such destroyed gap contains a cross pair at distance at most \(H\), which may be chosen as its left endpoint and an intervening point. Each newly created short gap not inherited from one list has endpoints in different lists. Thus the total number of destroyed or created short-gap occurrences is at most three times the number of cross pairs at distance at most \(H\): in bounding destroyed gaps there is at most one charge per cross pair from each of the two lists, and in bounding new gaps at most one more. The normalization of the merged list is \(2\tau(m)\), while that of the two premerge identical gap measures is also \(2\tau(m)\). Consequently, writing \(\|\cdot\|_1\) for the variation norm (sum of absolute coordinate masses),
\[
 \left\|(\mu_{mp}-\mu_m)\big|_{(0,H]}\right\|_1
      \le \tfrac32 B_H(m,p). \tag{6}
\]
We have not counted the extra atom at infinity, which lies outside the restricted range. No estimate on the perturbations of the long gaps is required.

By (5),(6), for each positive integer \(H\), the restrictions of \(\mu_{M_y}\) to the countable set \(\mathcal D\cap(0,H]\) are almost surely Cauchy in variation norm as \(y\to\infty\). The exceptional powers \(p^2\mid M_y\) are finite almost surely and do not affect this conclusion. The countably many limits are compatible. They define a random nonnegative measure on \(\mathcal D\) of total mass at most one.

There is no missing mass at infinity. In fact for any fixed \(m=M_z\),
\[
 \lim_{H\to\infty}\lim_{y\to\infty} F_H(M_y)
     \le \lim_{H\to\infty} F_H(m)=1/\tau(m)
\]
by monotonicity in the prime cutoff. The inside limit exists for every \(H>0\), and its values are nonincreasing in \(H\). Since \(\tau(M_z)\to\infty\) almost surely (independent prime divisibility, \(\sum_p1/p=\infty\)), the double limit is zero. Moreover \(\mu_{M_y}((H,\infty])\le F_H(M_y)\), by (2). Letting first \(y\to\infty\), then \(H\to\infty\), gives total mass one for the compatible countable limit, and variation convergence on the entire countable space. There is also no possible escaped mass at zero, because the variation Cauchy limit on \((0,H]\) is a countably additive measure on the fixed countable set; the space of summable vectors is complete. This proves (a) and in particular
\[
 F_H^\infty:=\lim_y F_H(M_y)=\int\min(t/H,1)\,d\mu_\star(t)
 \quad(H>0). \tag{7}
\]

## 3. Identification in natural density and support

For \(s>1\), \(N_s=\prod_p p^{V_p^{(s)}}\) is finite almost surely and \(\mathbb P(N_s=n)=n^{-s}/\zeta(s)\). By (4),(6), for each fixed finite collection of positive gap atoms, their coordinate masses in \(\mu_{N_s}\) are uniformly approximable in probability by the prime-cutoff masses in \(\mu_{M_Y^{(s)}}\) as \(Y\to\infty\). For fixed \(Y\), the geometric vector converges in total variation as \(s\downarrow1\) to its \(s=1\) counterpart. By (a) these coordinates therefore converge jointly in distribution as \(s\downarrow1\) to those of \(\mu_\star\). The infinity coordinate \(1/\tau(N_s)\) tends to zero in probability, by first restricting to any large finite prime set and then \(s\downarrow1\).

To identify natural density, each finite linear combination of the positive atom coordinates is an instance of [1, Theorem 1], with \(\theta(t)\) a finite linear combination of indicators of rational ratio values in \((0,1)\). Thus its ordinary limiting distribution exists. Such a limit also equals its zeta-Abel limiting distribution, by partial summation: for bounded continuous scalar tests the ordinary partial sums have the form \(x(c+o(1))\), and \(s\int_1^\infty x^{-s-1}x(c+o(1))\,dx/\zeta(s)\to c\). We have already identified the zeta law, so the ordinary limit must be the corresponding linear combination of the coordinates of \(\mu_\star\). Cramér–Wold proves joint convergence for all finite coordinate projections. The extra coordinate at infinity tends to zero in natural density by the elementary CRT argument in [2, §1].

This finite-coordinate convergence upgrades to distributional convergence in \(\ell^1\). For any \(\epsilon>0\), choose a finite set \(J\subset\mathcal D\) with \(\mathbb E\mu_\star(J^c)<\epsilon\), using monotone convergence and total mass one. Finite-coordinate expectation convergence implies that \(\lim_{X\to\infty}\mathbb E_X\mu_n(J^c)=\mathbb E\mu_\star(J^c)\). For bounded Lipschitz tests on \(\ell^1\), replacing each probability vector by its finite coordinate projection onto \(J\) changes its expected test value by at most its Lipschitz constant times the expected omitted mass. The finite-coordinate vector already converges in law. Let \(\epsilon\downarrow0\) to establish (b). This topology in particular makes every bounded relative-gap test an everywhere-continuous linear functional on the countable vectors, even when it is discontinuous in the usual real gap variable.

Part (c) follows from a finite-width conditional tail argument. The functions \(f_H(t)=\min(t/H,1)\), \(H>0\), extend continuously to \(E\), and their integrals determine every probability measure there: \(H\int f_H\,d\mu=\int_0^H\mu((t,\infty])\,dt\), so the survival function is determined by its indefinite integral and right-continuity. This identifies also the atoms at zero and infinity by endpoint limits. In particular rational positive \(H\) suffice by continuity in \(H\). By compactness of \(\mathcal P(E)\), every weak neighborhood of a probability measure contains a neighborhood specified by finitely many such integrals and a positive tolerance (the injective map into the countable product is continuous and has compact domain). For a fixed integer \(m\) and such a neighborhood of \(\mu_m\), condition on \(M_Y=m\) for sufficiently large \(Y\); this is a positive-probability finite cylinder. The conditional form of (4), separately for the finitely many widths, gives positive conditional probability that each subsequent loss of \(F_H\) is arbitrarily small, since \(0\le F_H(a)-F_H(ap)\le B_H(a,p)/2\). By (7), the limiting gap measure belongs to the prescribed neighborhood on this event. Hence every \(\mu_m\) belongs to the weak support. Conversely almost surely \(\mu_\star\) is a limit of finite arithmetic measures by (a), hence belongs to their weak closure. The support, being closed, is exactly that closure.

## 4. All bounded concave statistics

Let \(\psi\) be as in Theorem 1(d). Its nonnegative, nonincreasing right derivative \(D(t)\) on \(t>0\) tends to zero at infinity, and continuity at zero gives \(\psi(x)=\int_0^x D(t)\,dt\). Define the nonnegative Stieltjes measure \(\alpha\) on \((0,\infty)\) by the negative derivative measure of \(D\), so that \(D(t)=\alpha((t,\infty))\) with the right-continuous convention. Tonelli yields
\[
 \psi(x)=\int_0^\infty\min(x,H)\,\alpha(dH),
 \qquad L=\int_0^\infty H\,\alpha(dH).
\]
This remains true when \(D\) is unbounded near zero; the first integral uses the finite area \(\psi(x)\), not finiteness of \(\alpha\) itself. Put \(\rho(dH)=H\,\alpha(dH)/L\), a probability measure on positive finite widths. Then
\[
 \int(\psi/L)\,d\mu_m=\int F_H(m)\,\rho(dH),\qquad
 Z:=\int(\psi/L)\,d\mu_\star=\int F_H^\infty\,\rho(dH). \tag{8}
\]
This representation is why the full concave cone, not just the individual cap functions, admits a common strict-monotonicity proof.

From [2] we know \(F_{\log2}^\infty>0\) almost surely. The comparisons (3) show all fixed positive widths have positive limits on that same event (the comparisons hold simultaneously pointwise), so \(Z>0\) almost surely.

Choose \(H_0>0\) with \(\rho([H_0,\infty))>0\). We now use §3 of [2], with the required close-ratio tolerance \(H_0/2\) replacing \((\log2)/2\). The same proof applies: the fine-log-bin coupling produces ratios \(o(1)\), and the short-ratio support lower bound uses only a fixed-ratio interval of length \(H_0\). In particular for the prime block \(\exp(T^c)<p\le\exp T\) of harmonic mass \(\mu_T\), Poisson ordered-prime sampling of count \(J\) of mean \(\mu_T\) and increment \(h=\lfloor\mu_T^{1/4}\rfloor\) gives with probability \(1-o(1)\) a close divisor ratio from the augmented block \(C_{J+h}\) whose supports differ on at least one new prime in \(C_{J+h}\setminus C_J\). The block law at count \(J\) is within \(o(1)\) total variation of the original geometric block law. Crucially, for every width \(H\ge H_0\) the same single ratio has logarithmic distance \(<H/2\). Thus the deterministic strict-loss proof of [2, Eq. (12)] holds simultaneously at all such widths:
\[
 F_H^\infty(C_{J+h})\le F_H^\infty(C_J)
       -\frac{F_H^\infty(C_J)}{2\tau(P')},
 \qquad P'=\prod_{p\in C_{J+h}}p. \tag{9}
\]
Here the outside prime configuration is held fixed. For the other widths use only monotonicity. Integrating (9) over \(\rho\), the normalized concave statistic strictly decreases whenever the earlier one is positive: positivity of its integral implies some \(F_H^\infty(C_J)>0\), and comparison of all widths by (3) implies positivity of every width, hence positivity of the integral over the positive-\(\rho\)-mass set \([H_0,\infty)\).

Write \(Z_j\) for this integrated statistic with block rank \(j\). Given the outside and the full ordered-prime sequence, \((Z_j)\) is nonincreasing and the Poisson rank \(J\) independent. The preceding argument gives \(\mathbb P(Z_J=Z_{J+h},Z_J>0)=o(1)\). For any \(x>0\) the plateau of ranks where \(Z_j=x\) has at most \(h\) terminal ranks with \(Z_{j+h}\ne x\). Thus
\[
 \sup_{x>0}\mathbb P(Z_J=x)
 \le h\max_j\mathbb P(J=j)+o(1)=o(1)
\]
by the Poisson point-mass bound \(O(\mu_T^{-1/2})\). Passing back to the unmodified geometric model by total variation excludes every positive atom of \(Z\), and \(Z>0\) excludes zero. This proves continuity.

Finally for any \(x\in(0,1)\) choose \(a\ge1\) so that \(u_a=(2a+1)/(a+1)^2<x\). For fixed \(\delta>0\) take \(p,q\to\infty\) primes with \(\log(q/p)\to\delta\); such pairs are supplied by the prime number theorem. The logarithmic divisor positions of \(p^a q^a\) form \(2a+1\) layers by \(i+j\), separated by distances tending to infinity, and within each layer form progressions of spacing tending to \(\delta\). For every fixed width \(H\),
\[
 F_H(p^a q^a)\longrightarrow u_a+(1-u_a)\min(\delta/H,1).
\]
This is the same arithmetic-progression length computation as in [2], allowing disjoint small intervals when \(\delta\ge H\). By dominated convergence, the concave statistic of these finite measures tends to \(u_a+(1-u_a)\int\min(\delta/H,1)\rho(dH)\). As \(\delta\) runs from zero to infinity, this last expression is continuous, starts at \(u_a\) and tends to one. It therefore reaches \(x\) at a strictly positive finite \(\delta\). By (c), the finite arithmetic measures belong to the weak support of the law of \(\mu_\star\); since \(\psi/L\) is continuous on compact \(E\), its pushforward support contains their scalar integrals and their limits. Hence \(x\) belongs to the support of \(Z\). Every open interval in \((0,1)\) has positive mass, yielding strict increase.

Part (b), or the already known scalar existence theorem with this law identified, gives the asserted natural limiting distribution. Finite normalized sums without the extra atom at infinity differ by \(1/\tau(n)\), tending to zero in natural density. The power-ratio statement follows using \(\psi(t)=1-e^{-rt}\). A nonzero nonnegative linear combination of these concave test functions is itself in the same cone, after dividing by its finite positive terminal value. This proves all assertions.

## References and scope

[1] P. Erdős and G. Tenenbaum, *Sur les diviseurs consécutifs d'un entier*, Bulletin de la Société Mathématique de France 111 (1983), 125–145, DOI 10.24033/bsmf.1981. Direct primary PDF https://www.renyi.hu/~p_erdos/1983-29.pdf, printed pp. 125–127, Theorem 1 and Eq. (2) in particular. This already gives the full class of bounded scalar test limiting laws; we identify their common random measure in total variation and prove continuity/full support for the specified concave cone. We do not claim a first distribution theorem for the normalized power-ratio sums; [1] treats those explicitly. The continuity of the first power was also explicitly reported earlier in [4], despite the later wording of [5].

[2] B. Stone, *Continuity and full support of the Erdős–Tenenbaum dyadic-divisor occupancy law*, January 1, 2027, preceding manuscript. Specific dependencies: §2.1 uniform and conditioned collision tail bounds, §2.2 positive limiting normalized union length, §3 FGK fine-bin close-ratio witness with linear differing support, deterministic strict loss and Poisson rank smoothing. Immutable parent: https://github.com/blakestone-x/math/blob/1d93e7b1db91da6d796d3c07f757672cc67c1718/Number-Theory/ErdosTenenbaum-FordGreenKoukoulopoulos-DyadicDivisorOccupancy-ContinuousStrictlyIncreasingLimitLaw-PoissonRankSmoothing-20270101/paper.md.

[3] A. Balog, P. Erdős, and G. Tenenbaum, *On arithmetic functions involving consecutive divisors*, 1990, in *Analytic Number Theory*, pp. 77ff., primary author PDF https://tenenb.perso.math.cnrs.fr/PPP/Arith%2Bconsec-div.pdf. Its Theorem 4 establishes continuity for the **unnormalized inverse additive divisor-gap sum** \(\sum_{i<\tau(n)}(d_{i+1}-d_i)^{-1}\), a different arithmetic function, and explicitly credited here. Neither that theorem nor [1] is being reasserted as new.

[4] P. Erdős, *Some of my favourite problems which recently have been solved*, Proceedings of the International Mathematical Conference, Singapore 1981, North-Holland, 1982, pp. 59–79. Direct primary PDF https://www.renyi.hu/~p_erdos/1982-33.pdf, printed pp. 66–67, paragraph reporting the July 1981 continuity result for the normalized sum of consecutive divisor ratios.

[5] P. Erdős, *Some solved and unsolved problems of mine in number theory*, 1985. Direct primary PDF https://www.renyi.hu/~p_erdos/1985-33.pdf, printed p. 63, paragraph explicitly saying continuity of the normalized ratio sum had not been proved. This conflicts with [4]; we do not use it as a first-priority claim.

We also retain the direct attribution in [2] to Ford–Green–Koukoulopoulos (Invent. Math., arXiv:1908.00378, Problem 1, Theorem 2 and §§2.2–2.3) for the decisive positive fixed-block equal-subsum input. Current targeted searches found [1], [3], unrelated maximum-gap laws and no matching complete total-variation random measure or all-concave no-atoms result; raw WRS 14,045 and AIRR 5,212 exact broad source and theorem terms gave zero, as did the untruncated own 86,278-path index at a2913e6c, except our earlier divisor-gap energy packet (Number-Theory/ErdosVoseTenenbaum-DivisorGapEnergies-ExactExtremalConstants-EndpointLimits-Stability-20270101), which addresses finite deterministic extremal and refinement constants rather than a random empirical law. Two independent cold mathematical reviews reconstructed the restricted-gap charge, summable tail, full mass and variation convergence, Abel/finite-coordinate distribution transfer, weak support and concave mixture with strict prime-rank smoothing. Neither found any mathematical obstruction. These are internal mathematical reviews, not external refereeing.
