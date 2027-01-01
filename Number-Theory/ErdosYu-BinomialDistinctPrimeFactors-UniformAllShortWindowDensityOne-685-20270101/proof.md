# Erdős's binomial-factor asymptotic at density one down to window length one

January 1, 2027

## Abstract

Erdős Problem 685 asks whether the distinct-prime count of \(\binom nk\) is asymptotic to \(k\sum_{k<p<n}p^{-1}\) throughout a fixed polynomial range, and whether the lower end of that range may be reduced to a power of \(\log n\). Yi Yu (December 3, 2026, aiXiv:2612.01293) proved the polynomial-range asymptotic for almost all \(n\), uniformly in the window length; its conclusion leaves the logarithmic range open. Jake Weatherhead had separately proved normal order along individual slowly varying subpolynomial choices. We prove that a single density-one set works all the way to \(k=1\), simultaneously for every \(1\le k\le n^{1-\epsilon}\), for each fixed \(\epsilon>0\). In the new range, the prime reciprocal sum diverges, so an elementary uniform second-moment estimate and a one-sided maximal inequality suffice. A geometric grid in the reciprocal-sum scale, rather than the window-size scale, makes all smaller lengths simultaneous. The all-\(n\) conjecture remains open; we make no assertion about a fixed exceptional integer or a next-order coefficient.

## 1. Main theorem and exact historical scope

Write \(\omega(m)\) for the number of distinct prime divisors of an integer \(m\), and for integers \(1\le k<n\), put
\[
B(n,k)=\omega\!\left(\binom nk\right),\qquad
\mu(n,k)=\sum_{k<p\le n}\frac1p.
\]
The distinction between \(p<n\) and \(p\le n\) affects the sum by at most \(1/n\).

**Theorem 1.** For every fixed \(0<\epsilon<1\) and every \(\eta>0\),
\[
\#\left\{2\le n\le X:\ 
\max_{1\le k\le \lfloor n^{1-\epsilon}\rfloor}
\left|\frac{B(n,k)}{k\mu(n,k)}-1\right|>\eta
\right\}=o_{\epsilon,\eta}(X). \tag{1}
\]
The ratio can be defined arbitrarily at finitely many small integers where its denominator vanishes.

The original problem appears literally in P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), printed p. 77, direct author PDF https://www.renyi.hu/~p_erdos/1979-23.pdf (PDF page 7): after deriving the conjecture by averaging he explicitly asks whether it holds for every window above a power of the logarithm. It is the polynomial-range asymptotic in Erdős #685, indexed at https://erdosproblems.ai/wiki/problems/factorials_binomials/E0685/ and https://www.erdosproblems.com/685. Its two ranges are distinguished in the actual source by Yi Yu, *Erdős Problem #685: A density-one asymptotic for the prime factors of binomial coefficients*, December 3, 2026, DOI 10.5281/zenodo.24766256, aiXiv:2612.01293: the power range and the proposed extension down to a logarithmic power. We use Yu's stated (and proved in Step 3) density-one polynomial-range theorem, not any assertion of an all-integer solution. Its actual full TeX source was retrieved at https://zenodo.org/api/records/24766256/files/ext_erdosproblems_685_i_sc_ext1.tex/content. Step 3 uses Matomäki–Radziwiłł short averages and a maximal inequality and concludes uniform relative approximation for \(n^a\le k\le n^{1-a}\) at every fixed \(a>0\). Its final discussion explicitly leaves extension to logarithmic windows open. Weatherhead's July 2026 preprint, directly accessible in full text at the URL below, Theorems 1 and 3, already gives the normal order for individual slowly varying subpolynomial choices above a logarithmic power using Turán–Kubilius, and for individual fixed powers via finite-histogram interpolation. Theorem 3 expressly excludes simultaneous two-parameter uniformity or arbitrary rapidly varying choices. Its Proposition 4 is exactly the large-prime identity (9). The new part here proves the entire simultaneous small-window regime, including all fixed \(k\), and joins it to that prior theorem. One can instead use the corresponding independently reconstructed qualitative profile of ordinary consecutive-integer prime counts in our Erdős–Selfridge manuscript, after translating by its exact prime accounting; that qualitative profile is explicitly credited there to Yu. No novelty is claimed for the polynomial-range statement.

We prove the following quantitative subrange statement, useful independently of the fixed-power prior. Let \(X\) be a sufficiently large integer and define, for \(1\le k\le X\),
\[
M_X(k)=\sum_{k<p\le 3X}\frac1p.
\]
Then for \(0<\delta<1/10\) and \(L\ge 10\), outside \(O(X/(\delta^3 L))\) integers \(n\in[X,2X]\),
\[
\left|\frac1k\sum_{n-k<m\le n}\omega_{>k}(m)-M_X(k)\right|
\le 4\delta M_X(k)\qquad
(1\le k\le X,\ M_X(k)\ge L,\ k<n).
\tag{2}
\]
Here \(\omega_{>k}(m)=\#\{p>k:p\mid m\}\). All constants in this statement are absolute, provided \(L\ge 1/\delta\) (one can simply use \(L\ge\max(10,1/\delta)\)). Formula (2) gives a fully effective bound throughout a growing small-window range, including windows shorter than any prescribed logarithmic power, without invoking a short-interval theorem.

## 2. Elementary global variance, uniformly in the prime threshold

For an integer \(N\ge2\) and a real threshold \(Y\ge1\), define
\[
A_Y(m)=\omega_{>Y}(m),\qquad \mu_Y=\sum_{Y<p\le N}p^{-1}.
\]
We need only the elementary uniform bound
\[
\sum_{m\le N}|A_Y(m)-\mu_Y|^2\ll N(1+\mu_Y), \tag{3}
\]
with an absolute implied constant. This is one familiar special case of the Turán–Kubilius inequality, but we give a direct proof requiring no general additive-function input.

Separate the primes at \(\sqrt N\). Let \(\mathcal P=\{p:Y<p\le\sqrt N\}\), \(S(m)=\sum_{p\in\mathcal P}1_{p\mid m}\), and \(s=\sum_{p\in\mathcal P}1/p\). For distinct \(p,q\in\mathcal P\) we have \(pq\le N\) and
\[
\frac1N\sum_{m\le N}1_{p\mid m}=\frac1p+O(1/N),\qquad
\frac1N\sum_{m\le N}1_{p\mid m}1_{q\mid m}=\frac1{pq}+O(1/N).
\]
Thus
\[
\frac1N\sum_{m\le N}(S(m)-s)^2
=\sum_{p\in\mathcal P}(p^{-1}-p^{-2})
+O\big((|\mathcal P|^2+s|\mathcal P|)/N\big)
\ll 1+s. \tag{4}
\]
The last bound uses simply \(|\mathcal P|\le\sqrt N\), \(s\le |\mathcal P|\). It includes the empty-set case. Each \(m\le N\) has at most one distinct prime divisor \(p>\sqrt N\), so \(0\le A_Y(m)-S(m)\le1\). The reciprocal sum of the remaining primes is bounded by an absolute constant by Mertens's theorem, since \(\sum_{\sqrt N<p\le N}1/p=\log 2+O(1)\). Add and subtract \(s\) in (3) and apply (4). This proves (3), uniformly even when \(Y\) depends on \(N\).

## 3. A backward maximal inequality and a geometric reciprocal grid

We use a finite discrete one-sided weak maximal inequality. If \(g(m)\ge0\) for \(1\le m\le N\), extend by zero outside this interval. For every \(T>0\), the number of integer endpoints \(n\in[1,N]\) at which some trailing interval has mean \(>T\) is at most
\[
\frac1T\sum_{m\le N}g(m). \tag{5}
\]
Indeed choose the rightmost still-uncovered exceptional endpoint and one witnessing trailing interval ending there, then repeat until none remains. The chosen intervals are disjoint: a later choice ends strictly before the left endpoint of the previous selected interval. Every exceptional endpoint is covered, and each chosen interval has sum \(>T\) times its length. Summing yields (5). Intervals may start before the support, but this only increases their lengths and contributes no extra mass. Restricting the allowed lengths to \(k\le n\) would also suffice.

Use \(N=3X\) and \(g(m)=(A_Y(m)-M_X(Y))^2\), where \(M_X(Y)=\mu_Y\). Cauchy–Schwarz shows that if the trailing mean of \(A_Y\) differs from \(M_X(Y)\) by \(>\delta M_X(Y)\), the trailing mean of \(g\) exceeds \(\delta^2 M_X(Y)^2\). Equations (3),(5) show that, when \(M_X(Y)\ge1\), the number of endpoints where this occurs at ANY trailing length (not just one prescribed length) is
\[
\ll \frac{X}{\delta^2 M_X(Y)}. \tag{6}
\]

We discretize the threshold \(Y\) by \(M_X(Y)\), a nonincreasing function whose jumps at primes are at most \(1/2\). On integer thresholds \(1,\ldots,3X\), the function decreases from the full prime reciprocal sum to zero. Suppose \(M_X(1)\ge L\); otherwise (2) is empty. Choose a finite grid of thresholds as follows. Let \(t_j=L(1+\delta)^j\) for \(j=0,1,\ldots,J\) with \(t_J\le M_X(1)<t_{J+1}\). For each \(j\le J\), take the **largest** integer threshold \(Y_j\) with \(M_X(Y_j)\ge t_j\); the value \(M_X(Y_j)\) lies in \([t_j,t_j+1/2]\) by the jump bound and the fact that \(M_X(3X)=0\). Include also integer threshold 1. The means are nondecreasing as \(j\) increases; duplicate thresholds may be removed. For any integer \(k\) with \(M_X(k)\ge L\), there are grid thresholds \(Y^-\le k\le Y^+\), with \(\mu^-=M_X(Y^-)\ge M_X(k)\ge\mu^+=M_X(Y^+)\), and
\[
\mu^- - \mu^+\le \delta \mu^+ +1/2. \tag{7}
\]
To see this, \(k\le Y_0\); take neighboring thresholds in sorted order, including 1. For adjacent \(Y_{j+1},Y_j\) the increase of mean is at most \(t_{j+1}+1/2-t_j\le\delta\mu^++1/2\). The residual gap to threshold 1 is at most \(t_{J+1}-t_J\), and endpoints or duplicates cause no issue. All selected means are at least \(L\).

For each grid threshold discard the exceptional endpoints in (6). By the geometric sum and the extra endpoint 1,
\[
\#\{\text{discarded }n\}\ll
\frac{X}{\delta^2}\left(\frac1{M_X(1)}+\sum_{j=0}^J\frac1{t_j}\right)
\ll \frac{X}{\delta^3 L}. \tag{8}
\]
For every remaining endpoint and every length \(k\), the trailing means at each grid threshold satisfy the relative error bound \(\delta\). Monotonicity \(A_{Y^-}(m)\ge A_k(m)\ge A_{Y^+}(m)\) squeezes its mean between \((1-\delta)\mu^+\) and \((1+\delta)\mu^-\). By (7) and \(L\ge1/\delta\), \(\mu^- -\mu^+\le (3/2)\delta\mu^+\). Consequently the relative error with respect to \(M_X(k)\) is at most \(4\delta\) (using \(\delta<1/10\)). This proves (2). Notice why there is no additional factor \(\log\log X\) in (8): each successive reciprocal mean increases geometrically, while the exceptional bound decreases as its reciprocal.

## 4. Transfer to binomial factors and combine with the prior polynomial range

For integers \(1\le k<n\), a prime \(p>k\) divides \(\binom nk\) exactly when some integer in the trailing block \((n-k,n]\) is divisible by \(p\). No such prime divides \(k!\), and at most one integer in the block is divisible by it. Hence the exact elementary inequalities are
\[
0\le B(n,k)-\sum_{n-k<m\le n}A_k(m)\le\pi(k). \tag{9}
\]
For \(n\in[X,2X]\), Mertens or the elementary PNT bound gives uniformly for \(k<n\)
\[
0\le M_X(k)-\mu(n,k)=\sum_{n<p\le 3X}\frac1p\ll\frac1{\log X}. \tag{10}
\]
In the regime \(M_X(k)\ge L\), (2),(9),(10), together with the trivial \(\pi(k)\le k\), show outside the exceptional set (8) that
\[
\left|\frac{B(n,k)}{k\mu(n,k)}-1\right|
\le 5\delta+\frac{2}{L} \tag{11}
\]
for sufficiently large \(X\) depending on \(L,\delta\). This estimate applies to every window in this large-mean regime with \(k\le X\). For fixed \(\epsilon>0\), every \(k\le n^{1-\epsilon}\) is at most \(X\) when \(X\) is sufficiently large.

It remains to control those windows with \(M_X(k)<L\), for fixed \(L\). Set \(a=\min(\epsilon/2,e^{-2L}/2)>0\). Mertens' theorem gives \(M_X(\lfloor(2X)^a\rfloor)=\log(1/a)+o(1)>L\) for large \(X\). Since \(n\le2X\), any window in the remaining regime must therefore have \(k>n^a\), and its given upper cutoff satisfies \(k\le n^{1-\epsilon}\le n^{1-a}\). Thus the entire remaining regime is covered by Yu's prior density-one power-range theorem. That theorem uses the prime sum with strict upper endpoint \(p<n\); (10) and the lower bound \(\mu(n,k)\ge\log(1/(1-\epsilon))+o(1)>0\) uniformly in the admissible range (Mertens at the upper cutoff) show that the relative difference between endpoint conventions is negligible. The prior therefore supplies (1) in this regime outside \(o_{\epsilon,L,\eta}(X)\) integers on the dyad. This usage is a theorem already proved in the cited source, not an additional hypothesis.

Fix \(\eta>0\) and choose \(0<\delta<\min(1/10,\eta/20)\). For any fixed \(L\ge\max(10,1/\delta,8/\eta)\), equation (11) gives error \(<\eta\), and the upper limiting exceptional proportion on \([X,2X]\) is at most \(C/(\delta^3 L)\). Sending \(L\to\infty\) AFTER \(X\to\infty\), at fixed \(\delta\), gives zero. This proves the dyadic conclusion. For the natural-density version, for any positive target exception proportion take a fixed large dyad cutoff beyond which the proportion is below that target on every dyad; cover \([1,X]\) by dyads and a bounded initial set (or use \([X/2^j,X/2^{j-1}]\) with integer rounding), whose total length is \(O(X)\). The exceptional proportion tends to zero. This is (1).

## 5. Some direct consequences and sharp scope

The theorem includes \(k=1\), for which it recovers the classical normal order of \(\omega(n)\). More generally it gives simultaneous accuracy for every length in the often-discussed logarithmic regime, not only lengths tending to infinity at a particular rate. Let \(K(n)\ge1\) be any integer-valued function with \(K(n)\le n^{1-\epsilon}\) eventually, such as a fixed power of \(\log n\), a slowly growing function, or a choice depending on the arithmetic of \(n\). Then
\[
 B(n,K(n))=(1+o_{\mathrm{dens}}(1))K(n)\sum_{K(n)<p\le n}\frac1p.
\]
This is stronger than pointwise convergence for each fixed choice of \(K\), because the maximum in (1) is taken before exceptional sets are removed.

The small-window proof in fact gives (2) with explicit exceptional proportion even when the lower bound \(L=L(X)\to\infty\) and \(\delta=\delta(X)\downarrow0\) vary, provided \(\delta^3L\to\infty\). For example on \([X,2X]\) simultaneously for every \(k\le\exp((\log X)^\theta)\) with fixed \(0<\theta<1\), Mertens implies \(M_X(k)\ge (1-\theta)\log\log X+O(1)\) uniformly; take \(L=(1-\theta)\log\log X/2\) and \(\delta=L^{-1/4}\). Equations (2),(9),(10) yield relative error \(O_\theta((\log\log X)^{-1/4})\) for all these windows outside \(O_\theta(X(\log\log X)^{-1/4})\) endpoints. This quantitative corollary handles all fixed powers of \(\log X\), with a growing common window ceiling far beyond them. It needs no prime short-interval result.

The count for the full consecutive-integer product \(\prod_{n-k<m\le n}m\) differs from \(B(n,k)\) by at most \(\pi(k)\), so the same theorem also applies to it. In contrast, no individual integer or all-integer estimate is asserted, nor is any uniform approximation beyond \(k\le n^{1-\epsilon}\). The original pointwise Erdős #685 question is not resolved.

## References and prior gate

1. Y. Yu, *Erdős Problem #685: A density-one asymptotic for the prime factors of binomial coefficients*, December 3, 2026, DOI 10.5281/zenodo.24766256, aiXiv:2612.01293, https://zenodo.org/records/24766256. Actual full TeX https://zenodo.org/api/records/24766256/files/ext_erdosproblems_685_i_sc_ext1.tex/content, Step 3 and concluding discussion directly verified. The polynomial-range result and stronger quantitative large-window results are prior; the logarithmic range is specifically left open.
2. P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), printed p. 77, direct source https://www.renyi.hu/~p_erdos/1979-23.pdf PDF page 7. Exact asymptotic and explicit logarithmic-power question.
3. J. Weatherhead, *Erdős Problem #685 at Density One: An Unconditional Proof of the Erdős–Gupta–Khare Second-Moment Conjecture*, July 2026, DOI 10.13140/RG.2.2.18578.41921, https://www.researchgate.net/publication/409471385_Erdos_Problem_685_at_Density_One_An_Unconditional_Proof_of_the_Erdos-Gupta-Khare_Second-Moment_Conjecture. Actual full text Theorems 1, 3, Proposition 4, Lemma 18 and Remark 19. Individual slowly varying choices (above a logarithmic power with divergent reciprocal mean) and fixed-power choices are prior, as is the Erdős–Gupta–Khare second moment; the simultaneous all-k result is not contained in that paper. Its own Theorem 3 following paragraph expressly distinguishes that gap. We do not claim the first density-one logarithmic-window estimate or first use of a mean-square method.
4. A. P. Mangerel, *Additive functions in short intervals, gaps and a conjecture of Erdős*, Ramanujan J. 59 (2022), 1023–1090, arXiv:2108.12351. General additive short-interval results and the classical uniform Turán–Kubilius inequality are acknowledged. The elementary variance proof above is included to isolate the only such input needed here.
5. The preceding ordinary Grimm manuscript, *The typical exponent of the original Erdős–Selfridge window functions*, January 1, 2027, provides an independent reconstruction of the fixed-power qualitative result and credits Yu's December prior; the present small-mean/large-mean combination goes below every fixed positive polynomial exponent.

Current exact search found Yu's and Weatherhead's actual sources and neighboring binomial-factor work; direct live WRS 14,045 and AIRR 5,295 broad binomial/distinct-prime/#685 aliases returned no scoped all-k density-one match (two AIRR recent adjacent least-prime-factor obstruction manuscripts instead). Fresh complete canonical tree 974d75620b5d26e49c9ad2f90d969a074f3c2ed3, broad normalized Erdős #685 and distinct-binomial-prime aliases, has no matching packet. Independent root, discovery and comb each cold HARD on the whole 15,311-byte mathematical core; only direct primary source/attribution editorial additions thereafter. Final frozen. No exhaustive priority claim.
