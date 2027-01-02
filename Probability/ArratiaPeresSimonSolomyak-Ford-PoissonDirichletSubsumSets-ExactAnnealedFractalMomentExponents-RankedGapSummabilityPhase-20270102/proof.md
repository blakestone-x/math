# Exact annealed fractal moment exponents for Poisson–Dirichlet subset-sum sets

January 2, 2027. Let \(K_\theta\subset[0,1]\) be the compact set of all subsums of a Poisson–Dirichlet partition with parameter \(\theta>0\), and let \(V_\theta(r)\) denote the Lebesgue length of its closed \(r\)-neighborhood in \(\mathbb R\). The almost sure Hausdorff dimension and the Lebesgue-null threshold are classical results of Peres–Simon–Solomyak (2005), fully credited below. We determine the complete **annealed positive-moment logarithmic spectrum** of its neighborhood length. In the arithmetic model \(\theta=1\), the mean exponent is the classical multiplication-table number \(1-(1+\log\log2)/\log2\); the same number is known in discrete divisor-in-short-multiplicative-interval and random permutation subset-sum problems. Here the exact continuous spectrum is proved for all \(\theta\) and all positive moment orders by changing the Poisson intensity at a finite stopping time. An application is an exact threshold (apart from the critical endpoint) for expected fractional power sums of the ranked complementary gaps. This differs from the quenched threshold, and from the previously proved quantitative arithmetic ranked-gap convergence.

## 1. The theorem

Use the GEM representation of \(\operatorname{PD}(\theta)\): independent \(E_i\) with exponential density \(\theta e^{-\theta t}\), \(t>0\), cumulative times \(T_j=E_1+\cdots+E_j,\ T_0=0\), residuals \(R_j=e^{-T_j}\), masses \(W_j=R_{j-1}-R_j\). Their decreasing rearrangement has law \(\operatorname{PD}(\theta)\), and \(\sum_jW_j=1\) almost surely. Define
\[
 K_\theta=\left\{\sum_{i\ge1}\epsilon_iW_i:\epsilon_i\in\{0,1\}\right\};
 \qquad V_\theta(r)=|\{x\in\mathbb R:\operatorname{dist}(x,K_\theta)\le r\}|.
\]
The compactness follows from uniform convergence of the binary sum tails, and rearrangement does not change the set. All quantities are measurable (finite-prefix sets are Hausdorff approximants, and in one dimension neighborhood volume at positive radius is continuous in Hausdorff distance for bounded compact sets; alternatively the distance functions are pointwise limits and the distance level \(r>0\) has Lebesgue measure zero, being at most two points per open complementary interval plus two exterior points).

Put \(b=\log2\), \(a_*=1/b\), and
\[
 I_\theta(a)=a\log(a/\theta)-a+\theta,\qquad a\ge0,\qquad I_\theta(0)=\theta.
\]
Then for every \(\theta,q>0\),
\[
 \lim_{r\downarrow0}\frac{\log{\mathbb E}V_\theta(r)^q}{\log r}
 =\Lambda_\theta(q):=\inf_{a\ge0}\{I_\theta(a)+q(1-ba)_+\}.
 \tag{1}
\]
Equivalently,
\[
 \Lambda_\theta(q)=
 \begin{cases}
 0,&\theta\ge a_*,\\
 q-\theta(2^q-1),&\theta<a_*,\quad\theta 2^q\le a_*,\\
 I_\theta(a_*),&\theta<a_*,\quad\theta 2^q\ge a_*.
 \end{cases} \tag{2}
\]
The equality at the phase boundary is consistent. In particular when \(\theta=1\), the mean exponent is
\[
 D=\Lambda_1(1)=I_1(1/\log2)
   =1-\frac{1+\log\log2}{\log2}=0.08607133\ldots,
 \tag{3}
\]
whereas the almost sure neighborhood exponent is \(1-\log2\). The new assertion is the matching lower bound for the **annealed** exponents, including all \(q\), not the almost sure dimension.

## 2. Input: the exact dimension for the normalized Poisson–Dirichlet model

Peres, Simon and Solomyak, *Absolute continuity for random iterated function systems with overlaps*, arXiv:math/0502200v1, Proposition 1.2(c), state that the achievement set of the scale-invariant Poisson process of intensity \(\theta\,dx/x\) on \((0,1]\) has Hausdorff dimension \(\theta\log2\) and zero Lebesgue measure when \(\theta\log2\le1\); part (a) gives positive Lebesgue measure (indeed the conditional fair-coin sum law is absolutely continuous with \(L^2\) density) in the strict supercritical range. We need precisely the dimension statement in the normalized GEM model rather than confusing the two sequences.

To transfer, realize a gamma Poisson process of intensity \(\theta e^{-x}\,dx/x\) on \((0,\infty)\) by independently retaining each point of the scale-invariant process in \((0,1]\) with probability \(e^{-x}\), and adjoining an independent gamma process above 1. The omitted points are finitely many almost surely because \(\int_0^1(1-e^{-x})\,dx/x<\infty\), as are the added ones above 1. For every summable positive sequence, deleting finitely many entries replaces the subsum compact set by a set of which the old set is a finite union of translates. Consequently Hausdorff dimension and the null-versus-positive Lebesgue measure property are unchanged by deleting or adding finitely many entries. The sum of the gamma process points is finite and strictly positive almost surely (its distribution is \(\operatorname{Gamma}(\theta,1)\)). The normalized ranked gamma points have the standard \(\operatorname{PD}(\theta)\) distribution; equivalently their size-biased ordering has independent residual multipliers \(\operatorname{Beta}(\theta,1)\), exactly the GEM exponential model above. This is the classical gamma-Poisson/GEM representation (e.g. Kingman's random discrete distributions and Arratia–Barbour–Tavaré). Dividing the subsum set by the positive sum does not change dimension or measure positivity. We therefore have
\[
 \dim_H K_\theta=\min(1,\theta b)\quad\text{a.s.},\qquad
 |K_\theta|=0\ \text{a.s. iff }\theta\le a_*.
 \tag{4}
\]
The sentence immediately following their Proposition 1.2 explicitly notes that its proof adapts to Poisson–Dirichlet distributions using the GEM differences rather than residual products. The finite-thinning argument above also verifies this transfer directly. No first dimension or null threshold result is claimed.

For a bounded compact set of Hausdorff dimension \(d\), its lower box dimension is at least \(d\), whence for every \(\varepsilon>0\), for all sufficiently small \(r\) (the threshold may depend on the set),
\[
 |K_r|\ge r^{1-d+\varepsilon}. \tag{5}
\]
For completeness, select a maximal \(2r\)-separated subset of \(K\); its closed \(r\)-neighborhood intervals have disjoint interiors, and its \(2r\)-balls cover \(K\). If its size were smaller than \(r^{-d+\varepsilon/2}\) arbitrarily often, those covers would force \(d\le d-\varepsilon/4\) by the defining Hausdorff content estimate. Absorb the fixed constants and any slightly weaker exponent into \(\varepsilon\). For \(d=0\) the assertion is trivial from a single interval. This proves (5) without needing an exact box dimension theorem.

## 3. Finite stopping and upper bound

Let \(t=\log(1/r)\), \(0<r<1\), and
\[
 m=\min\{j:T_j>t\}=N(t)+1,\qquad
 N(t)=\#\{j:T_j\le t\}.
\]
The law of \(N(t)\) is Poisson with mean \(\theta t\). The event that some \(T_j=t\) has probability zero, so strict versus weak stopping has no effect. The finite subsum set \(F_m\) of \(W_1,\ldots,W_m\) is a subset of \(K_\theta\), and \(K_\theta\subset F_m+[0,R_m]\) where \(R_m<r\). In particular
\[
 F_m\subset K_\theta\subset(F_m)_r,\qquad
 |(F_m)_r|\le V_\theta(r)\le |(F_m)_{2r}|,
 \tag{6}
\]
and more directly the union of \(2^m\) intervals of length at most \(3r\) covers \((K_\theta)_r\). From \(K_\theta\subset[0,1]\) we obtain
\[
 V_\theta(r)\le\min(1+2r,3r\,2^m)
 \le 6\min(1,e^{-t+bN(t)}).
 \tag{7}
\]
For any fixed \(q>0\), the right-hand \(q\)-power is \(6^q\exp[-tq(1-bN(t)/t)_+]\). The scaled Poisson count \(N(t)/t\) obeys the classical large-deviation principle with speed \(t\) and rate \(I_\theta\). It follows that
\[
 \limsup_{t\to\infty}t^{-1}\log \mathbb E V_\theta(e^{-t})^q
 \le-\inf_{a\ge0}\{I_\theta(a)+q(1-ba)_+\}. \tag{8}
\]
This particular use of the principle is elementary: the Poisson probability at \(k=\lfloor at\rfloor\) has logarithm \(-tI_\theta(a)+O(\log(t+2))\) uniformly for \(k/t\) in any fixed compact interval (Stirling, including \(k=0\) exactly), and summing over \(O(t)\) such values does not change the exponential rate. The remaining tail \(N(t)>Mt\) has Chernoff probability at most \(e^{-tI_\theta(M)}\) for \(M>\theta\); let \(M\to\infty\). No asymptotic independence with the compact set is assumed.

## 4. Matching lower bound by a stopped likelihood

Fix any auxiliary rate \(a>0\), and consider the same iid exponential sample space under the law \(\mathbb P_a\) with rate \(a\). Use the same stopping rule \(m=\min\{j:T_j>t\}\), and let \(\mathcal F_m\) be the stopped sigma field (the data are exactly the length and the first \(m\) increments). On this sigma field the Radon–Nikodym factor from rate \(a\) to rate \(\theta\) is
\[
 L_{a,\theta}(t)=\left(\frac{\theta}{a}\right)^m e^{-(\theta-a)T_m}.
 \tag{9}
\]
Indeed on every slice \(m=j\) the stopping event is a Borel subset of the \(j\)-dimensional increment domain, and the ratio of the two joint product exponential densities is exactly (9). Summing over all \(j\) proves the measurable stopped identity, for every nonnegative function of the stopped data. No infinite-product likelihood is being taken.

Under \(\mathbb P_a\), \(N(t)/t\to a\) in probability (or a.s.); the overshoot \(T_m-t\) is exponential of rate \(a\), by independence of Poisson increments and its memoryless waiting time. Hence \(T_m/t\to1\) in probability, and
\[
 t^{-1}\log L_{a,\theta}(t)\longrightarrow
 a\log(\theta/a)-(\theta-a)=-I_\theta(a)
 \quad\text{in }\mathbb P_a\text{-probability}. \tag{10}
\]

Write \(d(a)=\min(1,ab)\). By (4),(5) under the auxiliary law, for every \(\varepsilon>0\),
\(\mathbb P_a\{V_a(r)\ge r^{1-d(a)+\varepsilon}\}\to1\).
Although \(V_a(r)\) depends on the whole sequence, we **do not** change measure on that event. Instead define the stopped-data event
\[
 A_t=\{|(F_m)_{2r}|\ge r^{1-d(a)+\varepsilon}\}
     \cap\{L_{a,\theta}(t)\ge e^{-t(I_\theta(a)+\varepsilon)}\}.
\]
The first condition has probability tending to 1 under \(\mathbb P_a\) by the upper comparison in (6), and the second does so by (10), so \(\mathbb P_a(A_t)\to1\). Both conditions are measurable on the stopped sigma field. For every realization under \(\mathbb P_\theta\) on \(A_t\), \(F_m\subset K_\theta\), so
\[
 V_\theta(2r)\ge |(F_m)_{2r}|\ge r^{1-d(a)+\varepsilon}.
\]
Consequently (9) gives
\[
 \mathbb E_\theta V_\theta(2r)^q
 \ge r^{q(1-d(a)+\varepsilon)}\,\mathbb P_\theta(A_t)
 \ge e^{-t[q(1-d(a)+\varepsilon)+I_\theta(a)+\varepsilon]}
       \mathbb P_a(A_t). \tag{11}
\]
The factor 2 in the neighborhood radius has no effect on the limit after division by \(\log r\), since \(\log(2r)=\log r+\log2\). Taking logarithms, dividing by \(t\), and then letting \(\varepsilon\downarrow0\) yields
\[
 \liminf_{t\to\infty} t^{-1}\log\mathbb E_\theta V_\theta(e^{-t})^q
 \ge-I_\theta(a)-q(1-ab)_+.
\]
This holds for every \(a>0\), and the expression is continuous at \(a=0\) by the convention in §1. Optimizing and comparing (8) proves (1), with the sign reversal from \(\log r=-t\) explicitly accounted for.

For (2), if \(\theta\ge a_*\), evaluate at \(a=\theta\) to get zero, which is the nonnegative minimum. If \(\theta<a_*\), on \(0<a<a_*\) the derivative of the objective is \(\log(a/\theta)-qb\), giving the unique unconstrained minimizer \(a=\theta2^q\). On \(a\ge a_*\), \(I_\theta(a)\) increases strictly. Thus the minimizer is \(\min(\theta2^q,a_*)\), giving (2), and substituting \((\theta,q)=(1,1)\) gives (3).

## 5. Exact fractional complementary-gap moment phase away from the endpoint

Suppose \(0<\theta\le a_*\), so \(K_\theta\) is null almost surely. Its complementary intervals inside \([0,1]\) have ranked lengths \((G_i)\) summing to one. For \(r>0\) one has exactly
\[
 V_\theta(r)=2r+\sum_i\min(2r,G_i).
 \tag{12}
\]
Indeed the portion of an open complementary interval within distance \(r\) of its two endpoints is its full length or \(2r\), whichever is smaller; the two exterior intervals contribute \(2r\), and the compact set itself is null. For \(0<\alpha<1\) and \(0<g\le1\),
\[
 \int_0^1 s^{\alpha-2}\min(s,g)\,ds
 =g^\alpha/\alpha+(g^\alpha-g)/(1-\alpha).
 \tag{13}
\]
It is nonnegative and comparable to \(g^\alpha\), with constants depending only on \(\alpha\). Tonelli and (12)–(13), substituting \(s=2r\), give the exact equivalence
\[
 \mathbb E\sum_iG_i^\alpha<\infty
 \iff \int_0^{1/2}r^{\alpha-2}\mathbb EV_\theta(r)\,dr<\infty.
 \tag{14}
\]
The exterior term \(2r\) has a finite integral and does not affect this equivalence. By (1), for every \(\varepsilon>0\), for all sufficiently small \(r\),
\(r^{\Lambda_\theta(1)+\varepsilon}\le\mathbb EV_\theta(r)\le r^{\Lambda_\theta(1)-\varepsilon}\).
Therefore defining \(\alpha_\theta=1-\Lambda_\theta(1)\), we have
\[
 \alpha>\alpha_\theta\ \Longrightarrow\ \mathbb E\sum_iG_i^\alpha<\infty,\qquad
 \alpha<\alpha_\theta\ \Longrightarrow\ \mathbb E\sum_iG_i^\alpha=\infty,
 \quad(0<\alpha<1).
 \tag{15}
\]
At the critical equality no conclusion is drawn from the logarithmic exponent alone. For \(\alpha\ge1\), the sum is bounded by 1, including equality 1; the strict-phase statement in (15) intentionally concerns \(0<\alpha<1\).

Explicitly for \(\theta\le a_*/2\), \(\alpha_\theta=\theta\); for \(a_*/2<\theta<a_*\),
\(\alpha_\theta=1-I_\theta(a_*)\); for \(\theta=a_*\), \(\alpha_\theta=1\).
In particular the arithmetic \(\theta=1\) threshold is \(1-D=0.91392866\ldots\), strictly larger than \(\log 2\).

For comparison, the **almost sure** neighborhood exponent is \(1-d(\theta)\) for \(\theta\le a_*\). The lower bound follows from (4)–(5), the upper from (7) and the almost sure Poisson strong law. Applying (12)–(13) pathwise gives the quenched critical value \(d(\theta)=\theta\log2\) in exactly the same strict-inequality sense. Thus at \(\theta=1\) every \(\alpha\in(\log2,1-D)\) gives a gap power sum finite almost surely but with infinite expectation. This is a precise annealed-versus-quenched distinction. No claimed conclusion for either critical endpoint, and no assertion about negative moments or full distribution of the sausage volume.

## 6. Sources and scope

* Peres, Simon, Solomyak, arXiv:math/0502200v1, actual Proposition 1.2 (printed p.4), provides the exact almost sure Hausdorff dimension, critical nullity and supercritical absolute continuity. The finite-thinning transfer in §2 uses the standard gamma representation of Poisson–Dirichlet and is included to ensure the model is precisely the normalized one.
* Arratia, *On the central role of scale invariant Poisson processes on (0,∞)*, arXiv:1611.05572, §22, introduces the probabilistic-number-theory connection and divisor compact-set convergence; no priority claim for that limit.
* E. Ford, *The distribution of integers with a divisor in a given interval*, Annals of Mathematics 168 (2008), 367–433, is the classical multiplication-table exponent antecedent. Pemantle, Peres, Rivin, *Four random permutations conjugated by an adversary generate S_n with high probability*, §2, describes both annealed and quenched dimensions of the related **discrete** random subset-sum model (with Ford's exponent). This is a distinct continuous normalized set statement, not the first appearance of the number \(D\), nor a new multiplication-table estimate.
* Our quantitative ranked logarithmic divisor-gap convergence companion proves an upper bound at this same \(D\) via a fractional Poisson generating power. The present matching lower bound in all positive moments uses the classical dimension theorem after a stopped intensity change; it does not assert a matching arithmetic convergence rate. Published companion at immutable commit 52ad5959d2eb67935d6d6858612e15cedf180c55, `Number-Theory/ArratiaBillingsleyHaddadKoukoulopoulosMatsunami-LogDivisorGapPartitions-QuantitativeRankedL1PoissonDirichletLaw-20270102/proof.md`.
* Current targeted queries for random subsum sets, expected Minkowski neighborhoods, Poisson–Dirichlet gap counts, and annealed covering numbers found the above classical adjacent results. Direct WRS index (14,045 records) and AIRR catalogue (5,366 records), 08:21 UTC Jan.2, both HTTP200, broad title-only sweeps Poisson–Dirichlet, subsum, achievement sets, stick-breaking, divisor gap, multiplication table and scale-invariant Poisson found unrelated records only. This is a scoped source audit, not universal priority.

Independent cold mathematical reviews pending.
Final independent Director and Discovery cold HARD on the complete 16,014-byte mathematical manuscript, including exact finite gamma thinning and normalization, stopped-data likelihood, overshoot and Hausdorff content, Poisson logarithmic spectrum, optimized formula, and strict power-summability phase. Director independently checked the complete canonical tree at 52ad5959d2eb67935d6d6858612e15cedf180c55 for broad Poisson–Dirichlet subsum, fractal, annealed, Minkowski and gap aliases: the pinned quantitative ranked-gap parent is distinct and no exact overlap was identified. No mathematical changes after cold audits.
