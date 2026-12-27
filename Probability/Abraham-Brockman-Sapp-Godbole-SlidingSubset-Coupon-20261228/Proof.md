# Exact sliding-subset coupon-collection law, all alphabet and window regimes

**Internally independently audited theorem; external priority remains provisional.**

## 1. Source and statements

Abraham–Brockman–Sapp–Godbole, *Omnibus Sequences, Coupon Collection, and Missing Word Counts*, preprint arXiv:0905.4517v1 https://arxiv.org/pdf/0905.4517#page=4, §2 physical p4 explicitly raises average-case waiting time until each k-subset appears as an ordered string, in the discussion of universal cycles representing k-subsets by k distinct consecutive letters (each set may appear in any order). Their published article, Methodology and Computing in Applied Probability **15** (2013), 363–378, DOI https://doi.org/10.1007/s11009-011-9247-6, direct author copy https://sunil.fyi/pdfs/omni.pdf, no longer includes the explicit paragraph; we attribute this question specifically to the public 2009 preprint, not to the literal published text. The preprint's Thm2.2 credits Móri's earlier Gumbel result for collecting all ordered words, including repeated letters, in a different regime (length grows with fixed alphabet). Their central omnibus problem of arbitrary subsequences is also distinct. Long, *The Expiring Coupon Collector: Sliding-Window Surjection Flux and Rare-Entry Laws*, arXiv:2604.26298v1, https://arxiv.org/pdf/2604.26298, Thms3.1 and4.1, gives the exact stationary onto-window entry flux and a one-target rare-entry exponential law. Our endpoint k=a is prior-derived from that result and a simple overlap check; the new multiple-target question is not a one-target hitting-time estimate. The independent sampled-subset/supercoupon collector in Athreya–Mukherjee–Mukherjee is yet another process. Direct live repo code 0905.4517, source title, authors, conventional string-cover and sliding-window subset searches, and indexed WRS, Hexagon, MathDB, AIProofWatch, aiXiv, LTS queries found no direct counterpart of the following all-k sharp law. Priority is provisional.

Let \(X_1,X_2,\dots\) be iid uniform on \([a]=\{1,\dots,a\}\). A coupon is a k-element subset \(A\subset[a]\). It is collected on seeing any contiguous window of exactly k letters whose unordered set is A; repeated-letter windows collect nothing. Once collected the subset stays collected. Let \(T_{a,k}\) be the smallest number of letters read when every k-subset has been collected at least once. Set
\[
 N=\binom ak,\qquad p=k!/a^k,\qquad q=p(1-1/a),\qquad L=\log N.
\]
Here p is the probability of a specified coupon in a window, and q is the exact stationary entrance flux for that coupon at one shift.

**Theorem A.** As \(a\to\infty\), for every deterministic choice of \(1\le k=k(a)<a\),
\[
 qT_{a,k}-\log N\ \Rightarrow\ G,\qquad \Pr(G\le x)=e^{-e^{-x}},
\]
with convergence of every fixed absolute moment and every integer moment of this centered variable. In particular,
\[
 \mathbf E T_{a,k}=\frac{\log N+\gamma+o(1)}{q},\qquad
 \operatorname{Var}(T_{a,k})=\frac{\pi^2/6+o(1)}{q^2}.
\]
If \(k/a\to\theta\in[0,1]\), the uncorrected normalization obeys
\[
 pT_{a,k}-\log N\Rightarrow G+H(\theta),\qquad
 H(\theta)=-\theta\log\theta-(1-\theta)\log(1-\theta).
\]
In particular the dense-window entropy shift is a genuine finite constant, not a change of leading order, while for fixed k the standard coupon center suffices.

**Theorem B (prior-derived endpoint).** For k=a, \(qT_{a,a}\Rightarrow\operatorname{Exp}(1)\) with convergence of all fixed moments. This is already obtainable from Long's general rare-entry theorem and is included only for completeness.

The exact multiple-target collection process for k<a, including all dense k and all centered moments, is the primary contribution. No claim about ordered words or arbitrary subsequences.

## 2. Exact overlap and declumping

For integer i let \(A_i^C=\{\{X_i,\dots,X_{i+k-1}\}=C\}\) for a specified coupon C. Always \(\Pr(A_i^C)=p\). For 1≤l<k, conditional on \(A_i^C\), the k letters are a uniformly random ordering of C, and the next l appended letters are iid uniform. For another coupon D, once the surviving k−l letters are fixed, to create a D-window the appended letters must complete D by a permutation of its l remaining distinct symbols, or the event is impossible. Thus
\[
 \Pr(A_{i+l}^D\mid A_i^C)\le l!/a^l.
\tag{1}
\]
For l=1, if C=D this probability is exactly 1/a, because the new letter must equal the departing symbol. If C≠D, it is zero unless \(|C\setminus D|=1\), and then equals \(1/(ka)\), since the outgoing letter must be this unique difference and the incoming letter its unique replacement. For l=k the two windows are independent, giving conditional probability p. For k≥2 we have uniformly over k≤a,
\[
 \sum_{l=2}^{k-1}l!/a^l=O(a^{-2}),\qquad p\le2/a^2.
\tag{2}
\]
Indeed for l≤a/2 the ratios of successive summands are at most \(1/2+1/a\), while for l>a/2 the summands are nonincreasing through l=a and bounded by the exponentially small term at floor(a/2). Summing at most a such terms gives the claimed bound. 

For each coupon C define a declumped start
\[
 E_i^C=A_i^C\cap(A_{i-1}^C)^c.
\]
It depends only on k+1 consecutive letters. Stationarity and the exact lag1 probability give \(\Pr(E_i^C)=q\). Two successive starts of the same coupon are impossible. For l≥2 up to k the pair probabilities are bounded above by \(p l!/a^l\) (l<k) and \(p^2\) (l=k). Thus the sum of conditional-overlap upper probabilities for two same-coupon starts is \(O(p/a^2)\) for the unconditioned joint probabilities.

For distinct C,D define the deterministic nonnegative overlap quantity
\[
 c_{CD}=\sum_{l=1}^{k}\big[\Pr(A_{i+l}^D\mid A_i^C)+
                            \Pr(A_{i+l}^C\mid A_i^D)\big].
\]
From (1), (2) and the distinct lag1 formula,
\[
 c_{CD}\le C_0(1/(ka)+a^{-2}).
\tag{3}
\]
A separate crucial averaged estimate is
\[
 \frac{1}{N(N-1)}\sum_{C\ne D}c_{CD}\le\frac{2k}{N-1}.
\tag{4}
\]
For every fixed C and lag, the events \(A_{i+l}^D\) for different D are mutually exclusive. Their total conditional probability is ≤1; sum over all D≠C, then over C and l and both directions. The average is over ordered distinct pairs. No independence or disjointness of the underlying symbols of C,D is assumed.

## 3. Independent blocks and relative avoidance (not just absolute TV)

Throughout §§3–5 assume \(2\le k<a\); k=1 is classical and handled below. Let
\[
 b=\lfloor N^{-1/4}/p\rfloor
\]
be the number of letters in a complete block. Since \(Np=(a)_k/a^k\le1\), b grows and \(bp\asymp N^{-1/4}\to0\). Uniformly in \(2\le k<a\), we also have \(k/b=O(N^{-1/4})\). To see this for \(k\le a-2\), \(N\ge\binom a2\) and \(k\le a\le C\sqrt N\), while \(b\ge cN^{3/4}\). For \(k=a-1\), \(N=a\) and p is exponentially small in a by Stirling, giving the same bound with room to spare. Thus b>2k eventually. Denote
\[
 \xi=bp+k/b.
\]
We have \(\xi=O(N^{-1/4})\) and \(L\xi\to0\), as \(N\ge a\to\infty\).

In one complete block, let \(H_C\) denote the event that some wholly internal window collects C. It is exactly the union of the first window's event \(A^C_1\) and all interior starts \(E^C_i,\ 2\le i\le b-k+1\) (choose the first occurrence). All these are supported on letters of the current block. Their expected total count is
\[
 s_b=p+(b-k)q,
\]
with \(s_b/(bp)\to1\). Let \(h_b=\Pr(H_C)\), the same for every C by label symmetry. For independent-support pairs sum the product probabilities at most \(s_b^2/2\); for overlapping same-coupon pairs at distance1 the pair is impossible, also when the first event is \(A_1^C\), because the next start requires preceding coupon absence. For distances 2..k use (1), (2), at most b possible first positions each. Consequently elementary union bound and Bonferroni yield
\[
 s_b-C[(bp)^2+bp/a^2]\le h_b\le s_b.
\tag{5}
\]

For fixed r distinct target coupons \(C_1,\dots,C_r\), let \(h_b^{(r)}=\Pr(\cup_j H_{C_j})\). The sum of expectations of all their start/first-window events is \(r s_b\). For all pairs of independent support, product-probability sum is O_r((bp)²). Same-coupon overlaps bounded as above. Different coupons cannot appear in the same window; for positive distances up to k use (3), with b possible first positions. Thus
\[
 r s_b-C_r[(bp)^2+bp(a^{-2}+1/(ka))]\le h_b^{(r)}\le r s_b.
\tag{6}
\]

Now read m letters, partitioning them into \(B=\lfloor m/b\rfloor\) complete independent blocks and one leftover block of fewer than b letters. Avoiding all r targets in the complete blocks has probability exactly \((1-h_b^{(r)})^B\). It is an upper bound on true avoidance. A **relative lower bound** is obtained by conditioning on this event: every omitted window either crosses adjacent block boundaries or is in the leftover, and there are at most \((B+1)k+b\) omitted windows. Each depends on letters from at most two complete blocks since b>k (possibly also leftover); all other complete-block avoidance events are independent of it. Therefore its conditional probability of hitting one of the r targets is bounded by
\[
 \frac{rp}{(1-h_b^{(r)})^2}\le C_r p
\]
for large a. Conditional union bound gives the exact comparison
\[
 (1-h_b^{(r)})^B[1-C_r((B+1)kp+bp)]\le
 P_{\mathrm{miss}}(C_1,\dots,C_r;m)
 \le (1-h_b^{(r)})^B.
\tag{7}
\]
Use the lower bound only when its bracket positive. This step avoids the false use of an unconditioned absolute approximation for the exponentially rare missed-coupon event.

For \(m p\le2L+O(1)\), its bracket is \(1-O_r((mp+1)\xi)\), uniformly close to one. Expanding the logarithm using (6), and noting \(B s_b=m q+O(mp\,k/b+bp)\), gives
\[
 \log P_{\mathrm{miss}}(C_1,\dots,C_r;m)
 =-r m q+O_r((mp+1)\xi+mp/a^2+mp/(ka)).
\tag{8}
\]
For r=1 the last term can be omitted. Since \(L\le a\log2\) and \(L/(ka)\le\log(ea/k)/a=o(1)\), the error is uniformly o(1) over all m in this range, all k, and every fixed r distinct coupons. The comparison also covers m<b: B=0 and omitted-window union bound is O(bp), while mq=O(bp). No burn-in ambiguity remains because time is actual letters read; the first-window term p and incomplete blocks have already been handled.

## 4. Gumbel distribution and exact entropy shift

For fixed real x let \(m=\lfloor(L+x)/q\rfloor\) (eventually positive). Then \(mp\le2L+O(1)\) for large a, \(mq=L+x+O(q)\), and (8) yields, uniformly over fixed r distinct coupons,
\[
 P_{\mathrm{miss}}(C_1,\dots,C_r;m)=N^{-r}e^{-rx}(1+o(1)).
\]
Write Z_m for the number of uncollected coupons by time m. Its r-th factorial moment is the sum over all ordered r-tuples of distinct coupons of the above joint probabilities. Thus \(\mathbf E(Z_m)_r\to e^{-rx}\) for each fixed r, characterizing the Poisson limit of mean \(e^{-x}\) (ordinary moments are corresponding finite linear combinations and the Poisson law is moment-determinate). In particular \(\Pr(T_{a,k}\le m)=\Pr(Z_m=0)\to\exp(-e^{-x})\). This is the claimed weak limit.

The entropy correction follows from
\[
 p T_{a,k}-L=\frac{qT_{a,k}-L}{1-1/a}+\frac{L}{a-1}.
\]
If \(k/a\to\theta\in[0,1]\), Stirling's formula (or the standard binomial entropy bounds with error \(O(\log a)\)) gives \(L/a\to H(\theta)\). Hence the explicit shift, even when θ=0 or θ=1 and k<a. The single-target endpoint k=a instead has N=1, no Gumbel.

## 5. All centered moments: averaged pair overlap rather than worst-case error

We prove uniform integrability of every fixed power of \(Y_a=qT_{a,k}-L\). The upper tail is straightforward. From (5), for all m (not just the critical window), ignoring boundary windows and summing over coupons,
\[
 \Pr(T_{a,k}>m)\le N(1-h_b)^B
 \le\exp[L-mq(1-C(\xi+a^{-2}))+C bp].
\]
This follows from \(h_b\ge bq[1-C(\xi+a^{-2})]\) and \(B\ge m/b-1\). Since \(L(\xi+a^{-2})=o(1)\), taking \(m=\lfloor(L+x)/q\rfloor\) gives
\[
 \Pr(Y_a>x)\le C e^{-x/2},\qquad x\ge0,
\tag{9}
\]
uniformly for all sufficiently large a,k.

For the left tail, a uniform pairwise o(1) relative approximation alone would not suffice to control integrated moments over L=O(a). Use an averaged stronger comparison instead. For distinct coupons C,D within one block, their joint hit event can be covered by the intersection of one start/first-window event of C and one of D. The total joint probabilities of independent support pairs are ≤\(s_b^2\), exactly the product of the sums of individual event means, and same-time distinct events impossible. The remaining overlapping pair sum is at most \(b p c_{CD}\) by definition, allowing distance k and both orientations. Consequently
\[
 \Pr(H_C\cap H_D)\le s_b^2+bpc_{CD}.
\]
Using lower bound (5) for \(h_b\) and \(s_b=O(bp)\) gives the *upper* block covariance
\[
 \Pr(H_C\cap H_D)-h_b^2
 \le C bp[c_{CD}+bp(bp+a^{-2})].
\tag{10}
\]
No absolute or positive covariance assertion is needed.

Let \(P_C=\Pr(C\text{ missing by m})\), equal for all C by symmetry, and \(P_{CD}\) the joint probability. One-block no-hit-both probability is \((1-h_b)^2+\operatorname{Cov}(\mathbf1_{H_C},\mathbf1_{H_D})\). For the global joint probability ignore all boundary windows, and for each marginal use the relative lower bound (7), r=1. Thus, with \(mp\le2L+O(1)\), logarithms and (10) give
\[
 \frac{P_{CD}}{P_C P_D}
 \le\exp\{C[(mp+1)\xi+mp(c_{CD}+bp(bp+a^{-2}))]\}.
\tag{11}
\]
All exponents on the right are uniformly o(1) by (3) and the estimates following (8), so exponential minus one is bounded above by twice the exponent for large a. Using (4) as well as (3), average (11) over ordered distinct pairs:
\[
 \frac1{N(N-1)}\sum_{C\ne D}
 \left(\frac{P_{CD}}{P_C P_D}-1\right)
 \le C(L+1)
 [\xi+bp(bp+a^{-2})+\min(2k/(N-1),C_0/(ka)+C_0/a^2)] .
\tag{12}
\]
The right side is \(O((L+1)e^{-cL})\) for some fixed c>0, uniformly k. For \(2\le k\le a-2\), \(k\le C\sqrt N\), so use the first bound in the minimum; also \(\xi=O(N^{-1/4})\). For k=a−1, use the second bound O(a^{-2}), with \(L=\log a\) and \(\xi=O(a^{-1/4})\). Thus, e.g., c=1/4 works after adjusting constants. This is the step that supplies enough left-tail control for arbitrary fixed moments.

Now take \(m=\lfloor (L-x)/q\rfloor\) for \(0\le x\le L\). By (8), r=1, \(\mathbf E Z_m = N P_C = e^{x+o(1)}\) uniformly over this interval. Summing indicators and covariances, (12) gives
\[
 \operatorname{Var}(Z_m)/(\mathbf E Z_m)^2
 \le 1/\mathbf E Z_m + C(L+1)e^{-cL}.
\]
Indeed the diagonal variance divided by the mean squared is ≤1/mean and the off-diagonal terms are bounded by (12), multiplied by (N−1)/N. Since all collected iff \(Z_m=0\), Chebyshev implies
\[
 \Pr(Y_a\le-x)\le C e^{-x}+C(L+1)e^{-cL},\qquad 0\le x\le L.
\tag{13}
\]
For x>L this probability is zero since T≥0. All inequalities tolerate the floor (mq differs by O(q)), and (8) remains valid for m small, including zero.

For each fixed real r>0, the integral of \(r x^{r-1}\Pr(|Y_a|>x)\) over x≥M has limsup bounded by the corresponding fixed exponential tails from (9),(13), tending to zero as M→∞; the additional integral over [0,L] is bounded by \(C L^r(L+1)e^{-cL}\to0\). The same conclusion for the truncated-tail moment \(\mathbf E[|Y_a|^r;\,|Y_a|>M]\) follows by adding \(M^r\Pr(|Y_a|>M)\). Hence every fixed absolute moment is uniformly integrable, and weak convergence gives convergence of these and signed integer moments. The standard Gumbel mean and variance yield the displayed formulas.

## 6. Degenerate endpoints and exact scope

For k=1, p=1/a, N=a; this is ordinary coupon collection. Classic Gumbel convergence with centered moments follows, for example, from factorial moments of missing coupons \(\mathbf E(Z_m)_r=(a)_r(1-r/a)^m\), union bound upper tail, and nonpositive pair covariance \((1-2/a)^m\le(1-1/a)^{2m}\) for lower tail. This gives the same uniform exponential tails on the centered \(pT-\log a\) scale, and multiplication by \(1-1/a\) and shift \((\log a)/a\to0\) preserve moment convergence. Any sequences alternating k=1 and other values are therefore covered.

For k=a, N=1, the task is first perfect run of all a distinct letters; q as defined is the exact flux in Long's Thm3.1 with n=M=a. His finite-dependence Thm4.1 gives Exp(1) once target mass p→0, a q→0 and local additional-entry sum tends to zero. Our exact (1),(2) give this sum O(a^{-2}) after dividing by q asymptotic p (consecutive entries impossible), and independent fresh letter blocks give the required uniform hitting lower probability. Alternatively apply one-coupon (5) with block size \(b=\lfloor p^{-1/2}\rfloor\), for which \(a/b\to0\), \(bp\to0\). The boundary conditional estimate (7) then gives \(\Pr(T>m)\to e^{-x}\) for \(mq\to x\ge0\), and dropping boundary windows gives uniform exponential upper-tail bound, hence all moments. This endpoint is explicitly prior-derived from Long, not a claim of new discovery.

All k-subsets are represented by unordered sets of k consecutive *distinct* symbols, not all ordered k-letter patterns (there are N coupons, not \(a^k\) nor the falling factorial (a)_k). Source preprint §2 makes this interpretation explicit through its universal-cycle example. The finite string starts empty; the first k letters and boundary windows are counted precisely. The center shift comes from same-subset carryover to the next window, with exact probability 1/a. No independence assumption between overlapping windows or conditioning on global events as if disjoint was made. No arbitrary letter distributions, all ordered words, generalized supercoupon sampling, noncontiguous subsequence law, or priority settled claim.
