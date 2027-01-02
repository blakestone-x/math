# Prime reciprocal power-floor sets at every real positive exponent: exact marked gap transfer and a conditional Sibuya law

January 2, 2027. Candidate independent companion to the two factorial-exponent prime-gap transfer papers [P1,P2]. The empirical prime-gap hypotheses are explicitly conditional; the full approximation and scale bounds are unconditional.

## 1. Statement and sources

Fix a real power \(\tau>0\). For integers \(n\ge2\), consider the prime-restricted floor set
\[
 \mathcal F_\tau(n)=
 \{\lfloor n/p^\tau\rfloor:\ p\text{ prime},\ p^\tau\le n\}.
\tag{1}
\]
We count only positive floors. The cutoff may equivalently be \(p\le n^{1/\tau}\). The classical factorial problem 912 is \(\tau=1\): its distinct positive exponent count equals \(|\mathcal F_1(n)|\) exactly, by Heyman–Miraj [HM, §3] and [P1, §2]. For general positive real \(\tau\), the primality restriction is on the **denominator** rather than on the floor values. This is different from the extensively studied number of prime values among floors \(\lfloor n/k^\tau\rfloor\) for all integer k.

Heyman–Miraj, *On Some Floor Function Sets*, arXiv:2309.16072v4 (2024), actual https://arxiv.org/pdf/2309.16072, Theorem 1 gives cardinalities of unrestricted integer-denominator power-floor sets for real \(t>1\); their Theorem 2 estimates the prime-denominator set at \(t=1\) and proves its connection to factorial exponent counts; Theorem 3 addresses monotone smooth floor functions on **all** integer denominators. Bordellès–Heyman–Nikolic, *Sparse sets that satisfy the prime number theorem*, J. Number Theory 259 (2024), 93–111, DOI 10.1016/j.jnt.2023.12.003, considers unrestricted denominator floors and counts prime **values** among them. None is the present exact prime-denominator spacing transfer. We credit these adjacent results, and the previous \(\tau=1\) companion [P1,P2] explicitly.

Write
\[
 \delta=\frac1{\tau+1},\quad \gamma=\frac{\tau}{\tau+1},
 \quad B=B_\tau(n)=(n\log n)^\delta,\quad H=H_\tau(n)=B/\log n
            =n^\delta(\log n)^{-\gamma}.
\tag{2}
\]
Thus \(n/B^\tau=H\). For \(\theta\in[0,1)\), choose a common phase shift, using the same deterministic prime list \(p_i^\tau\le n\), and set
\[
 v_i(\theta)=\lfloor n/p_i^\tau+\theta\rfloor,\quad
 A_k(n,\theta)=\#\{\text{distinct values with at least k occurrences}\},
\]
\[
 F_k(n,\theta)=A_k(n,\theta)-A_{k+1}(n,\theta),\quad
 D_k(n)=\int_0^1 A_k(n,\theta)d\theta,\quad
 G_k(n)=\int_0^1 F_k(n,\theta)d\theta .
\tag{3}
\]
The phase randomization acts only on floor boundaries, not on primes. Values \(v_i(\theta)\) are positive because \(p_i^\tau\le n\).

**Theorem 1 (unconditional, all fixed real powers).** For every fixed \(\tau>0\), the cardinality \(|\mathcal F_\tau(n)|\asymp_\tau H_\tau(n)\) for all sufficiently large n. Uniformly on every integer interval \(I\subset[X,2X]\) with cardinality
\[
 U\ge X^\gamma(\log X)^{\lceil\tau\rceil+12},
\tag{4}
\]
\[
 \frac1U\sum_{n\in I}
     \frac1{H_\tau(n)}\sum_{k\ge1}|F_k(n,0)-G_k(n)|=o(1).
\tag{5}
\]
The same full-histogram convergence holds after normalization to probability distributions (in local mean total variation). The deterministic averages in (3) have an exact finite formula in ordinary prime k-spacings:
\[
 J_k(n)=\sum_{i=1}^{N-k+1}
       (1-n(p_i^{-\tau}-p_{i+k-1}^{-\tau}))_+,\quad
 D_k(n)=J_k(n)-J_{k+1}(n),\quad
 G_k(n)=D_k(n)-D_{k+1}(n),
\tag{6}
\]
where \(N=\pi(n^{1/\tau})\) and invalid sums are zero.

For a fixed k let \(\nu_k\) be a putative weak limit of the empirical ordinary prime k-spacing marginal
\[
 \frac1{\pi(x)}\sum_{p_i\le x}
             \delta_{(p_{i+k}-p_i)/\log p_i},
 \qquad \nu_0=\delta_0.
\tag{7}
\]
Assume the relevant limits exist as probabilities on \([0,\infty)\); no independence between k's or between individual prime gaps is assumed. Put \(m_k=\int d^\delta\,d\nu_k(d)\), \(m_0=0\), and
\[
 C_\tau=\frac{(\tau+1)^2}{\tau}
                 \left(\frac{\tau}{\tau+1}\right)^\delta,\qquad
 a_{\tau,k}=C_\tau(m_k-m_{k-1}),\quad
 f_{\tau,k}=C_\tau(2m_k-m_{k-1}-m_{k+1}).
\tag{8}
\]

**Theorem 2 (conditional on ordinary spacing marginals).** If (7) holds for every fixed k, then
\[
 D_k(n)/H_\tau(n)\to a_{\tau,k},\qquad
 G_k(n)/H_\tau(n)\to f_{\tau,k}.
\tag{9}
\]
All moments \(m_k\) here are finite; the constants \(a_{\tau,k},f_{\tau,k}\) are nonnegative, \(\sum_{k\ge1}f_{\tau,k}=C_\tau m_1>0\), and the true multiplicity histogram converges in \(\ell^1\), normalized by H or by its own mass, locally in mean on (4).

Moreover let \(x\) denote the scaled floor value \(j/H\), and \(k\) its occupancy. The marked empirical measure of floor values, with normalization \(H^{-1}\), converges locally in mean on (4) against bounded continuous tests on \((0,\infty)\times\mathbb N_+\) (discrete second coordinate), to the deterministic finite measure with marked densities
\[
 \lambda_{\tau,k}(x)
 =\Lambda_\tau(x)\left(
    2\mathbb E_{\nu_k}\min(1,d/\Lambda_\tau(x))
    -\mathbb E_{\nu_{k-1}}\min(1,d/\Lambda_\tau(x))
    -\mathbb E_{\nu_{k+1}}\min(1,d/\Lambda_\tau(x))
    \right),
 \qquad
 \Lambda_\tau(x)=\frac{\tau+1}{\tau}x^{-(\tau+1)/\tau}.
\tag{10}
\]
For each fixed k only finitely many of the assumptions in (7) are needed for its limiting intensity.

**Corollary (Poisson marginal spacing law).** If \(\nu_k\) is Gamma(k,1) for every \(k\ge1\), then
\[
 \lambda_{\tau,k}(x)=e^{-\Lambda_\tau(x)}
               \frac{\Lambda_\tau(x)^k}{k!},\qquad
 f_{\tau,k}=\gamma\,c^\gamma
                  \frac{\Gamma(k-\gamma)}{\Gamma(k+1)},
 \qquad c=(\tau+1)/\tau .
\tag{11}
\]
Hence
\[
 |\mathcal F_\tau(n)|/H_\tau(n)\longrightarrow
 c^\gamma\Gamma(1-\gamma)
\tag{12}
\]
in local mean and on a natural-density-one set, and a uniformly selected occupied floor bin has limiting occupancy law
\[
 \Pr(K=k)=\frac{\gamma\,\Gamma(k-\gamma)}
                 {\Gamma(1-\gamma)\Gamma(k+1)},
 \quad \mathbb E z^K=1-(1-z)^\gamma .
\tag{13}
\]
This is the Sibuya distribution of parameter \(\gamma=\tau/(\tau+1)\). At \(\tau=1\), (12) is the scalar constant \(\sqrt{2\pi}\) proposed heuristically by Sawin–Tao for factorial exponents, and (13) is the Sibuya(1/2) law of [P2]. At other real powers the parameter, scale and mark density change. All formulas concern actual primes under the stated ordinary marginal hypothesis, not an unconditional statement of Poisson prime spacings.

## 2. Exact floor and phase identities

For any descending real sequence \(x_1\ge\cdots\ge x_N\ge1\), the shifted floors \(\lfloor x_i+\theta\rfloor\) are also descending. Denote by \(C_k(\theta)\) the count of indices with \(k\) adjacent equal floors, i.e. equal first and last floor of that k-block; an equal run of size r contributes \((r-k+1)_+\). Hence \(A_k=C_k-C_{k+1}\) and \(F_k=C_k-2C_{k+1}+C_{k+2}\). Since the measure of phases giving equal first and last floors of two reals \(x\ge y\) is \((1-x+y)_+\), the phase averages of \(C_k\) are \(J_k\) in (6) when \(x_i=n/p_i^\tau\). This proves (6), including shifting by a common phase.

For \(p<q\), set \(w=n(p^{-\tau}-q^{-\tau})>0\) and \(s(x)=\{x\}-1/2\). If \(w\ge1\) the two floors differ. If \(w<1\), the difference is 0 or 1 and equals \(w+s(n/q^\tau)-s(n/p^\tau)\). Thus
\[
 \mathbf1_{\{\lfloor n/p^\tau\rfloor=\lfloor n/q^\tau\rfloor\}}
  =(1-w)_+ -\mathbf1_{\{n<T_{pq}\}}
           (s(n/q^\tau)-s(n/p^\tau)),
 \quad T_{pq}=(p^{-\tau}-q^{-\tau})^{-1}.
\tag{14}
\]
This exact identity uses no arithmetic assumption on \(p^\tau\), and is valid at every discontinuity, including when \(w=1\) by the strict active cutoff. For the k-block with k=1 the endpoints are identical and there is no sawtooth error. This is the same combinatorial mechanism as [P2], for a different deterministic real phase function.

## 3. Two-sided scale without prime-gap distribution assumptions

For any \(\theta\), split primes at \(B\): those at most B can produce at most \(\pi(B)\) distinct labels and all other shifted labels are at most \(n/B^\tau+1=H+1\). PNT gives \(\pi(B)\sim(\tau+1)H\), so the number of occupied labels is \(O_\tau(H)\) uniformly in \(\theta\).

For a lower bound we use the classical small-gap upper estimate of Goldston–Pintz–Yıldırım [GPY, Theorem 3, (4.1)]:
\[
 \#\{p_i\le y:p_{i+1}-p_i\le h\}
 \ll \min(h/\log y,1)\pi(y),\quad h>2.
\]
Fix a sufficiently small constant \(\epsilon>0\). For any large y, PNT gives \((1+o(1))y/\log y\) adjacent prime pairs with both endpoints in \([y,2y]\). The upper estimate shows only \(O(\epsilon y/\log y)\) have length less than \(\epsilon\log y\); choose \(\epsilon\) so the rest number \(\gg y/\log y\). This bound is uniform for all sufficiently large real y. Let \(y=\alpha B\) with a small positive constant \(\alpha\) (depending only on \(\tau,\epsilon\)). For large n, \((2y)^\tau<n\) and all such primes occur in (1). On a surviving pair \(p<q\le2\alpha B\), mean-value theorem gives
\[
 n(p^{-\tau}-q^{-\tau})
 \ge \frac{n\tau(q-p)}{(2\alpha B)^{\tau+1}}
 \ge\frac{\tau\,\epsilon\log(\alpha B)}
              {(2\alpha)^{\tau+1}\log n}.
\]
As \(n\to\infty\) its lower bound tends to
\(\tau\epsilon/[(\tau+1)(2\alpha)^{\tau+1}]\).
Choose \(\alpha>0\) small enough that this is \(>2\). Then every such distinct adjacent pair has a strict floor drop for every phase \(\theta\). The number of pairs is \(\gg_\tau B/\log B\asymp_\tau H\); summing the distinct drops proves the claimed lower bound, uniformly in \(\theta\). This uses only the GPY **upper** estimate, not positive-density lower small gaps or a distribution conjecture.

## 4. Local uniform sawtooth control at noninteger moduli

Fix \(X\to\infty\) and I satisfying (4), \(L=\log X\), \(B_X=(XL)^\delta\), \(H_X=B_X/L\), and \(a=B_X/L,\ b=B_X L\). For all sufficiently large X, \(b^\tau<X\). All primes in the broad central band \([a,b]\) occur in (1) for every \(n\in[X,2X]\); the number of such primes is \(\ll_\tau H_X L\). The lower removed primes touch at most \(\pi(a)\ll_\tau H_X/L\) labels. All upper removed primes have shifted labels at most \(n/b^\tau+1\ll_\tau H_X L^{-\tau}+1\). As in [P2, §3], restoring these removed primes can change at most the number of labels touched, uniformly in \(\theta\); the omitted tail of the *histograms* is small. We do not estimate raw equal-block counts \(C_k\) by the number of labels.

For fixed \(k\ge2\), the central \(k-1\)-index pairs are a list with each prime a first endpoint at most once and a last endpoint at most once. Index these by increasing start prime, and sort by nonincreasing active threshold T from (14). For any subset \(\mathcal B\) of these pairs its exponential sum at Fourier index \(1\le r\le M=\lfloor L^4\rfloor\) is
\[
 S_{\mathcal B,r}(n)=\sum_{(p,q)\in\mathcal B}
                   (e(rn/q^\tau)-e(rn/p^\tau))
                   =\sum_p c_p e(rn/p^\tau),
\]
where \(c_p\in\{-1,0,1\}\), \(\sum|c_p|^2\le2|\mathcal B|\). For large X all its frequencies \(r/p^\tau\) lie in \((0,1/4)\), since \(a^\tau\) grows as a positive power of X. Distinct frequencies have distance to the nearest integer equal to their absolute separation, and the separation in an increasing index list is at least
\[
 \frac{\tau r\,|p-q|}{b^{\tau+1}}
   \ge \frac{\tau r\,|i-i'|}{b^{\tau+1}}.
\tag{15}
\]
This is the direct mean-value theorem for the real differentiable function \(p^{-\tau}\). Thus the elementary geometric mean-square bound over I from [P1, §4] applies without rational denominators:
\[
 U^{-1}\sum_{n\in I}|S_{\mathcal B,r}(n)|^2
   \ll_\tau |\mathcal B|\,(1+b^{\tau+1}\log X/U)
   \ll_\tau |\mathcal B|\,(1+X L^{\tau+3}/U).
\tag{16}
\]
Indeed sum the absolute geometric progression bound \(1/(2\|\alpha\|)\) for the off-diagonal differences using (15), harmonic row sum and \(2|c_pc_q|\le |c_p|^2+|c_q|^2\). Here \(b^{\tau+1}=X L^{\tau+2}\). Equation (16) is uniform in the interval offset, Fourier index and subset.

For moving marked floor-scale restrictions we may take an arbitrary interval in start-index order intersected with an arbitrary prefix in threshold order. The exact double binary hierarchy proof of [P2, §5.1] gives
\[
 U^{-1}\sum_{n\in I}\sup_{\mathcal B\text{ such intersection}}
                         |S_{\mathcal B,r}(n)|^2
 \ll_\tau N_{\rm mid}L^4(1+X L^{\tau+3}/U),
\tag{17}
\]
where \(N_{\rm mid}\ll_\tau H_X L\) is the number of central pairs. Briefly, decompose any start-index interval into \(O(L)\) binary blocks, then inside each decompose the threshold-prefix into \(O(L)\) blocks of a second hierarchy. There are \(O(L^2)\) blocks in the chosen decomposition and the total sizes of **all** double-hierarchy blocks are \(O(N_{\rm mid} L^2)\), by partitioning at each level of both hierarchies. Cauchy–Schwarz and (16) yield (17). A full start-index block includes the plain moving prefix as a special case.

We must handle the real moduli \(p^\tau\) rigorously in the sawtooth approximation, without assuming an integer residue cycle. Let \(s_M=s*K_M\), the Fejér smoothing as in [P1, §5]. Its Fourier coefficients are of absolute size \(\le1/(2\pi r)\) at positive indices \(r\le M\); the negative indices are conjugates and the zero coefficient vanishes. The nonnegative, right-continuous circle function \(f=|s-s_M|\) has
\[
 \int_0^1 f(t)dt\ll \log(M+1)/(M+1),
 \qquad \operatorname{TV}_{\mathbb R/\mathbb Z}(f)\le4
\tag{18}
\]
by the translation and kernel argument in [P1]. The total variation includes the assigned seam value. We now give a real-mesh estimate. If \(R\ge1\) is any real number and I consists of U consecutive integers \(n_0,\ldots,n_0+U-1\), compare
\[
 R^{-1}\sum_{n\in I} f(n/R)
 \quad\text{with}\quad
 \int_{n_0/R}^{(n_0+U)/R} f(t)dt .
\]
On each adjacent mesh interval of length \(1/R\), the difference between its integral and the left sample times that length is bounded by its interval variation divided by R. Summing, the total error is at most \(\operatorname{TV}_{[n_0/R,(n_0+U)/R]}(f)/R\), which is at most \(C(1+U/R)/R\) by periodic variation. This bound handles the exact seam convention and any real R, rational or irrational. The integral of the nonnegative periodic f on an interval of length U/R is at most \((U/R+2)\int_0^1f\), by decomposing into complete periods and two possibly partial periods. Divide by U/R to obtain
\[
 U^{-1}\sum_{n\in I}|s(n/R)-s_M(n/R)|
 \ll (1+R/U)\frac{\log(M+1)}{M+1}+\frac1R+\frac1U .
\tag{19}
\]
This is a deterministic bounded-variation Riemann estimate, not an irrational-rotation equidistribution assertion; it needs no number-theoretic properties of \(p^\tau\).

For all central prime endpoints use \(R=p^\tau\); \(a^\tau\le R\le b^\tau=X^\gamma L^{\gamma+\tau}\), and (4) gives \(R/U\le1\) for large X. Each endpoint occurs in at most two pairs, so summing (19) bounds the average total raw-to-smoothed error by
\[
 O_\tau(N_{\rm mid}(\log(M+1)/(M+1)+a^{-\tau}+U^{-1}))=o(H_X).
\tag{20}
\]
This uniform error controls every selected dynamic subset.

Apply (17) to every nonzero Fourier mode of \(s_M\). Minkowski's inequality for the \(L^2\) mean and the harmonic coefficient weights yield
\[
 \left[ U^{-1}\sum_{n\in I}\sup_{\mathcal B}
    \left|\sum_{(p,q)\in\mathcal B}
        (s_M(n/q^\tau)-s_M(n/p^\tau))\right|^2\right]^{1/2}
 \ll_\tau \log(M+1)\sqrt{N_{\rm mid}L^4(1+X L^{\tau+3}/U)}.
\tag{21}
\]
Its square normalized by \(H_X^2\) is bounded by
\[
 O_\tau\!\left((\log L)^2\frac{L^5}{H_X}
                     (1+X L^{\tau+3}/U)\right)=o(1).
\]
Indeed \(H_X=X^\delta L^{-\gamma}\), and the second term is at most
\((\log L)^2L^{5+\gamma+\tau+3-\lceil\tau\rceil-12}
\le (\log L)^2 L^{-3}\)
for large X, since \(\gamma<1\). This verifies the claimed explicit window length for every fixed real \(\tau>0\).

By (14), (20), (21) and Cauchy–Schwarz, the average absolute error between \(C_k(n,0)\) and \(J_k(n)\), restricted to central indices and any moving start-index interval as above, is \(o(H_X)\). Taking differences gives the corresponding estimates for A and F. Restoring the tails at the histogram level (beginning of §4) changes them by \(o(H_X)\), uniformly in phases and n. Thus the finite-k version of (5) holds.

## 5. Uniform occupancy tails and normalization

For any fixed \(K\ge1\), split actual primes at \(K^\delta B\). Every occupied bin of size at least K either includes a prime above the cutoff, in which case its shifted label is at most \(n/(K^\delta B)^\tau+1=H K^{-\gamma}+1\), or all its primes are below the cutoff, in which case these bins each consume K distinct primes. Therefore
\[
 A_K(n,\theta)\le H K^{-\gamma}+1+
                    \pi(K^\delta B)/K.
\tag{22}
\]
The last term divided by H tends to \((\tau+1)K^{-\gamma}\) for each fixed K by PNT. Hence the normalized tail of both the actual histogram and its expected random-phase histogram has limsup at most \((\tau+2)K^{-\gamma}\), uniformly in \(\theta\). Sum the finite-k approximations from §4 and bound the remaining absolute histogram sum by these two tails. Let K→∞ after X→∞. This proves (5), uniformly on intervals (4). The elementary normalization bound (20) of [P2] and the pointwise lower bound of §3 give mean total variation. Dyadic summation, Markov and the monotone-threshold density-one diagonal argument of [P1] apply as well. Theorem 1 is proved.

## 6. Conditional empirical spacing transfer and marked limits

Fix \(0<u_0<u_1<\infty\), and a fixed index offset j≥0. For central-scale prime start \(p_i=uB\in[u_0B,u_1B]\), define \(q=p_{i+j}\), \(d=(q-p_i)/\log p_i\) (zero when j=0). PNT implies all required finitely many successors q are below \(n^{1/\tau}\) for all sufficiently large n. For bounded d and fixed compact u interval, mean-value theorem or expansion of \((1+w)^{-\tau}\) gives uniformly
\[
 \begin{split}
 n(p_i^{-\tau}-q^{-\tau})
 &=n p_i^{-\tau}
       \big[1-(1+d\log p_i/p_i)^{-\tau}\big]\\
 &= \frac{\tau n\, d\log p_i}{p_i^{\tau+1}}(1+o(1))
 \longrightarrow
     \frac{\tau}{\tau+1}\frac{d}{u^{\tau+1}}.
 \end{split}
\tag{23}
\]
The last limit uses \(B^{\tau+1}=n\log n\) and \(\log p_i/\log n\to\delta\). Uniformity can equivalently be expressed as an additive \(o(1)\) error on bounded d, including d=0. From (7) and PNT, the jointly marked empirical measures
\[
 H^{-1}\sum_{u_0B\le p_i\le u_1B}
       \delta_{(p_i/B,\,(p_{i+j}-p_i)/\log p_i)}
 \ \Longrightarrow\ (\tau+1)\,du\otimes\nu_j .
\tag{24}
\]
This follows exactly by subtracting the empirical sums for two fixed positive multiples of B, using \(\pi(vB)/H\to(\tau+1)v\), then partitioning the compact u interval and controlling unbounded d by tightness. Consequently the normalized restricted start sum of \(\min(1,n(p_i^{-\tau}-p_{i+j}^{-\tau}))\) tends to
\[
 (\tau+1)\int_{u_0}^{u_1}
          \int\min\left(1,\frac{\tau\,d}{(\tau+1)u^{\tau+1}}\right)
              d\nu_j(d)\,du .
\tag{25}
\]
The bounded min function makes the large-d tail negligible under just weak convergence.

The difference \(D_k=J_k-J_{k+1}\) on valid starts has the nonnegative difference of min functions with offsets k and k−1, exactly as in [P2, (21)]. Below \(u_0B\) its total is at most \(\pi(u_0 B)\). Above \(u_1B\), each difference is at most \(n(p_{i+k-1}^{-\tau}-p_{i+k}^{-\tau})\) by Lipschitzness, which telescopes over starts to at most \(n/(u_1 B)^\tau\), plus 1 for the last start whose longer successor is invalid. Thus its normalized omitted tails have limsup \(O_\tau(u_0+u_1^{-\tau})\). The same type of tail bound applies to each individual min sum with fixed j (at most j unmatched terms in the telescope on the upper tail), so the individual integrals in (25) over the positive u-line are finite under (7). Letting \(u_0\downarrow0,u_1\uparrow\infty\) and using Tonelli, the inner u integral with \(c=\tau d/(\tau+1)\) is
\[
 \int_0^\infty\min(1,c/u^{\tau+1})\,du
 =c^\delta+c\int_{c^\delta}^\infty u^{-\tau-1}du
 =(1+1/\tau)c^\delta
\tag{26}
\]
also valid at d=0. The finiteness proves \(m_j<\infty\). Combining (25)–(26) for the two offsets gives (9), with exactly \(C_\tau\) in (8). Taking differences gives \(f_{\tau,k}\). All these constants are nonnegative by the pointwise nonnegativity of D and G. Uniform tails (22) imply \(\lim_{k\to\infty}a_{\tau,k}=0\), hence \(\sum f_{\tau,k}=a_{\tau,1}=C_\tau m_1\). It is positive by the lower bound of §3 and local approximation theorem, exactly as in [P2]. This also proves the full finite and normalized histogram convergence by finite truncation and (22).

For the mark \(x=\text{label}/H\), a shifted label \(v_i(\theta)\) differs from \(n/p_i^\tau\) in absolute value by at most 1. Thus \(x\) differs by at most \(1/H\) from \((B/p_i)^\tau\), giving prime scale \(u=x^{-1/\tau}\). For each run of size at least k, precisely its start with k entries remaining contributes to the difference \(C_k-C_{k+1}\), and all starts in that run refer to the same integer label. Thus restricting starts to a corresponding u interval for a fixed compact x interval misses or adds only labels within \(1/H\) of the interval endpoints, at most a bounded number for every n and \(\theta\). This argument is fully independent of prime counts in tiny prime intervals. For a fixed x interval, its associated u interval is bounded away from zero and infinity, all fixed k successors lie inside the broad central band for large X, and the condition selects a contiguous **moving** interval of start-prime indices. The double hierarchy bound (17)–(21) handles that movement, yielding the local mean approximation for the marked count in the interval. Equation (25) then gives its limiting measure for A; subtract k+1 to get the density for F. Under \(u=x^{-1/\tau}\),
\[
 (\tau+1)|du|=\frac{\tau+1}{\tau}x^{-1-1/\tau}dx
        =\Lambda_\tau(x)dx ,
\]
and the min argument in (25) is \(d/\Lambda_\tau(x)\), yielding exactly (10). Each density is nonnegative as the limit of the interval counts, and continuous for x>0 by continuity and boundedness of its min expressions. Its integral gives \(f_{\tau,k}\), as calculated above.

Finally the label tail \(x\le x_0\) has at most \(x_0H+1\) possible integer labels. If \(x>x_1>0\), any prime with that label must satisfy \(p<B/(x_1-1/H)^{1/\tau}\) for large n. Its count normalized by H has limsup \(O_\tau(x_1^{-1/\tau})\). These bounds and (22) give tightness of the full marked measures. On compact x intervals and finitely many k's, interval-count convergence extends by partition and uniform continuity to continuous tests; all tests bounded on the full space then follow by tightness and the deterministic upper \(O_\tau(H)\) bound of §3. This proves Theorem 2.

## 7. Conditional Gamma-to-Sibuya calculation

Under Gamma(k,1) marginals set \(\Lambda=\Lambda_\tau(x)\). The exact limiting density of labels of occupancy at least k is
\[
 \Lambda\left(
  \mathbb E_{\nu_k}\min(1,d/\Lambda)
 -\mathbb E_{\nu_{k-1}}\min(1,d/\Lambda)\right)
 =\int_0^\Lambda
       \big(\Pr(D_k>v)-\Pr(D_{k-1}>v)\big)dv .
\]
Here \(D_j\) denotes a random variable of law \(\nu_j\), not the earlier finite sums \(D_k(n)\). The Gamma survival difference is \(e^{-v}v^{k-1}/(k-1)!\), also for k=1 by \(D_0=0\). Its integral equals the upper Poisson tail \(\Pr(\operatorname{Pois}(\Lambda)\ge k)\). Subtract k+1 to obtain the first formula (11). With \(c=(\tau+1)/\tau\) we have \(\Lambda=c x^{-1/\gamma}\). Changing variable from x to \(\Lambda\) gives
\[
 \int_0^\infty e^{-\Lambda_\tau(x)}
                         \frac{\Lambda_\tau(x)^k}{k!}dx
 =\frac{\gamma c^\gamma}{\Gamma(k+1)}
                    \int_0^\infty e^{-\lambda}
                           \lambda^{k-\gamma-1}d\lambda
 = \gamma c^\gamma\frac{\Gamma(k-\gamma)}{\Gamma(k+1)}.
\]
The total over k≥1 is also the integral of \(1-e^{-\Lambda_\tau(x)}\); the same substitution and integration by parts yield
\[
 \gamma c^\gamma\int_0^\infty (1-e^{-\lambda})
             \lambda^{-\gamma-1}d\lambda
 =c^\gamma\Gamma(1-\gamma)
\]
since \(0<\gamma<1\). This verifies the exact scale (12). Dividing each mass by that total yields (13), whose coefficients equal \((-1)^{k-1}\binom{\gamma}{k}\) by gamma recurrence. The binomial series gives \(1-(1-z)^\gamma\), normalized by monotone convergence at z=1. Its tail has mass asymptotic \(\gamma/[\Gamma(1-\gamma) k^{1+\gamma}]\), from Stirling, and its mean diverges. This calculation assumes only the individual Gamma marginals, not independence of the actual spacing vector.

## 8. References and research scope

[P1] Stone, *Distinct factorial exponents: deterministic prime-gap transfer and a short-interval typical asymptotic*, Jan. 2, 2027, independent Director/Comb/Discovery HARD; immutable canonical pin `a8a7d107e3735730a7786c7538ca895fc5530b4a/Number-Theory/ErdosSelfridgeTao-GabdullinIudelevich-FactorialDistinctExponents-ExactPrimeGapTransfer-ShortIntervalNormalLaw-912-20270102/proof.md`. [P2] Stone, *Full marked factorial-exponent multiplicity law from ordinary prime k-spacings*, same date, Director/Comb/Discovery HARD; immutable pin `3894ac2fee2f461827d49c32c8e6c6e6199376f0/Number-Theory/ErdosSelfridgeSawinTao-GabdullinIudelevich-FactorialExponentMultiplicity-FullMarkedOccupationLaw-OrdinaryPrimeKSpacingTransfer-912-20270102/proof.md`. Both are exact \(\tau=1\) antecedents. This manuscript generalizes their specific method and formulas to all fixed positive real powers, not an unrelated first floor-set algorithm.

[HM] R. Heyman and M. R. Miraj, *On Some Floor Function Sets*, arXiv:2309.16072v4, July 2024, actual PDF https://arxiv.org/pdf/2309.16072, Theorems 1–3. See §1 for exact distinctions.

[GPY] D. A. Goldston, J. Pintz and C. Y. Yıldırım, *Primes in tuples IV: density of small gaps between consecutive primes*, arXiv:1103.5886v1, actual primary https://real.mtak.hu/10064/1/pintz.pdf, Theorem 3, (4.1), printed p.10. We use the upper small-gap density bound with sufficiently small fixed normalized threshold to give the elementary order lower bound for all powers.

[GI] M. R. Gabdullin and V. V. Iudelevich, *Distinct exponents in the prime factorization*, arXiv:2609.25341v1 September 2026, §1 Theorem 1.2, Cramér model of \(\tau=1\). See [P1,P2] for complete scalar heuristic and occupancy model attribution.

Current targeted search for prime-restricted power floors yields [HM] and the [Bordellès–Heyman–Nikolic] unrestricted-denominator/prime-value results and the historical factorial identification, not the full actual prime-denominator transfer at arbitrary real powers. The latest own canonical tree was searched under prime-power reciprocal-floor, prime denominator, Sibuya, and #913 exponent aliases with no matching all-real-power research path; broad raw WRS 14,045 and AIRR 5,340 records likewise gave no exact match. Independent Director, Comb, and Discovery cold audits of the 26,298-byte mathematical version reconstructed the real-frequency separation, BV mesh bound including seams, finite occupancy tails, prime-gap moment transfer, mark Jacobian, and Gamma/Sibuya constants without a reported gap. Theorem 1 does not assume a prime-gap distribution. Nothing here establishes the existence of normalized spacing limits (7), or a pointwise asymptotic for \(\mathcal F_\tau(n)\); under (7) the typical asymptotics and exact measure are rigorously deduced.
