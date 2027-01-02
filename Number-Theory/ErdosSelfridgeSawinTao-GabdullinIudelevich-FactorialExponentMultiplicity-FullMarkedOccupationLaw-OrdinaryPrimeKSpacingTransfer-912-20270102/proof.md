# Full marked factorial-exponent multiplicity law from ordinary prime k-spacings

**Status.** January 2, 2027. Companion to the unconditional prime-gap transfer for Erdős problem 912 [P]. An unconditional full histogram approximation and a conditional limiting law for actual primes under ordinary k-neighbor prime-gap marginal laws. No claim of unconditional Poisson prime spacings, nor of an all-endpoint factorial asymptotic.

## 1. Introduction and statements

In our companion [P] we showed, for actual primes, that the number \(h(n!)\) of distinct positive exponents of \(n!\) admits an unconditional typical approximation by a deterministic min statistic of consecutive-prime reciprocal spacings. The approximation holds uniformly on integer intervals \(I\subset[X,2X]\) of length \(U\ge\sqrt X(\log X)^{12}\). Conditional on weak convergence of the ordinary normalized consecutive-prime gap measure, the formula gives its exact typical leading constant. We extend this approach to the entire multiplicity histogram, including the scale of the exponent itself, and obtain an explicit Sibuya law under the standard Poisson marginal spacing hypothesis.

For primes \(p\le n\), let \(e_p=v_p(n!)\) be the positive exponent in the factorial. For fixed \(n\ge2\), write
\[
 H=H(n)=\sqrt{n/\log n},\qquad B=B(n)=\sqrt{n\log n},
 \qquad M_{n,j}=\#\{p\le n:e_p=j\}\quad(j\ge1).
\]
Put
\[
 F_k(n)=\#\{j\ge1:M_{n,j}=k\},\quad k\ge1.
\tag{1}
\]
Thus \(h(n!)=\sum_{k\ge1}F_k(n)\). A mark of occupancy k refers to one exponent occurring at exactly k primes, not to a prime selected uniformly.

Define a deterministic random-shift average of the actual prime reciprocal set: conditional on n and its actual primes \(p_1<\cdots<p_{\pi(n)}\), choose one common \(\theta\) uniformly in \([0,1)\), and set
\[
 v_i(\theta)=\left\lfloor n/p_i+\theta\right\rfloor,\quad
 F_k(n,\theta)=\#\{j\ge1:\#\{i:v_i(\theta)=j\}=k\},
 \qquad
 G_k(n)=\int_0^1F_k(n,\theta)\,d\theta .
\tag{2}
\]
Only the lattice phase is randomized; all prime gaps and primes themselves are the actual deterministic ones. We will compute \(G_k\) exactly as a difference of prime k-spacings without any integration or simulation.

**Theorem 1 (unconditional full histogram transfer).** Uniformly on the same short endpoint windows \(I\subset[X,2X]\) as [P],
\[
 \frac1U\sum_{n\in I}
          \frac1{H(n)}\sum_{k=1}^\infty |F_k(n)-G_k(n)|
       \longrightarrow0.
\tag{3}
\]
In particular their normalized probability histograms, obtained by dividing the two sequences by their respective total masses, converge to one another in total variation in this local mean and in natural density.

For each \(j\ge1\), assume optionally that the actual marginal \(j\)-spacing law
\[
 \frac1{\pi(x)}\sum_{p_i\le x}
       \delta_{(p_{i+j}-p_i)/\log p_i}
 \ \Longrightarrow\ \nu_j
 \qquad(x\to\infty)
\tag{4}
\]
exists as a probability on \([0,\infty)\). Set \(\nu_0=\delta_0\), and \(m_j=\int\sqrt d\,d\nu_j(d)\), with \(m_0=0\). These assumptions are only one-dimensional weak empirical laws for individual spacings, not joint independent consecutive-prime-gap laws. If the first \(k+1\) relevant marginal laws exist, define
\[
 a_k=2\sqrt2(m_k-m_{k-1}),\qquad
 f_k=2\sqrt2(2m_k-m_{k-1}-m_{k+1}).
\tag{5}
\]

**Theorem 2 (conditional histogram and mark).** Assume (4) for all fixed j. The quantities \(m_j\) are finite, \(a_k,f_k\ge0\), and for each k,
\[
 \frac{G_k(n)}{H(n)}\longrightarrow f_k,\qquad
 \frac1U\sum_{n\in I}\left|\frac{F_k(n)}{H(n)}-f_k\right|
 \longrightarrow0.
\tag{6}
\]
The sequence \((f_k)\) has total \(2\sqrt2 m_1>0\), and the entire finite and normalized histograms converge in \(\ell^1\) in the same local mean sense. For the full marked measure
\[
 \Lambda_n=\frac1{H(n)}
   \sum_{\substack{j\ge1\\M_{n,j}>0}}
        \delta_{(j/H(n),\,M_{n,j})}
\tag{7}
\]
on \((0,\infty)\times\mathbb N_+\), and every continuous compactly supported function \(\psi\) of t and finite collection of multiplicity marks, there is local mean convergence of its integral to the corresponding explicit limiting intensity. The latter has \(k\)-th marked density
\[
 \begin{split}
 \lambda_k(t)=\frac2{t^2}
 \big(&2\int\min(1,d t^2/2)d\nu_k(d)\\
     &-\int\min(1,d t^2/2)d\nu_{k-1}(d)
      -\int\min(1,d t^2/2)d\nu_{k+1}(d)\big), \quad t>0 .
 \end{split}
\tag{8}
\]
These are nonnegative densities and integrate to \(f_k\). The local mean convergence extends to every bounded continuous test on the marked space (\(\mathbb N_+\) discrete), by tightness.

**Corollary (Poisson marginal spacing hypothesis).** If the usual Poisson marginal model for all ordinary prime spacings is correct, namely \(\nu_j\) is Gamma(j,1) for every \(j\ge1\), then
\[
 a_k=\sqrt2\frac{\Gamma(k-\tfrac12)}{\Gamma(k)},\qquad
 f_k=\frac{\Gamma(k-\tfrac12)}{\sqrt2\,\Gamma(k+1)},\qquad
 \lambda_k(t)=e^{-2/t^2}\frac{(2/t^2)^k}{k!}.
\tag{9}
\]
In particular, among the distinct exponent values of a typical factorial, the empirical distribution of multiplicities tends in total variation to the probability measure
\[
 \Pr(K=k)=\frac{\Gamma(k-\tfrac12)}{2\sqrt\pi\,\Gamma(k+1)},
 \quad \mathbb E z^K=1-\sqrt{1-z},\quad 0\le z\le1 .
\tag{10}
\]
This is the Sibuya distribution with parameter \(1/2\). One half of the distinct exponent values occur at exactly one prime, one eighth occur at two, one sixteenth at three; the mass is asymptotically \(1/(2\sqrt\pi\, k^{3/2})\). Its limiting mean is infinite. The word “typical” here means in density and uniformly in the local mean on the windows specified above; the full pointwise assertion remains open.

The random-model intuition for (9) is classical: reciprocal exponent bins have predicted Poisson counts with means \(2/t^2\). We do not claim to have invented this model or to prove it for ordinary primes. The November 10, 2026 computational report [E] compared several such predicted occupancy classes against actual data up to \(10^{18}\), and discussed second-order corrections. The new result here is a mathematical transfer from ordinary normalized prime-spacing *marginal laws* to the indicated actual-prime marked limits, together with an unconditional full histogram approximation (3). No Cramér-type independence of the actual reciprocal bins is assumed.

## 2. Exact combinatorial reduction

The earlier exact Heyman–Miraj floor identity [HM], proved also in §2 of [P], identifies the entire **unmarked multiplicity histogram**, not just the number of different values. Indeed, for \(p\le\sqrt n\) their reciprocals have distinct floors, disjoint from the floor values of the larger primes. Their Legendre exponents are also mutually distinct and disjoint from those of the larger primes, since the higher-power corrections only increase already larger floors. Above \(\sqrt n\), the true exponents equal the floors. Thus replacing exponents by \(\lfloor n/p\rfloor\) merely changes some of the singleton labels and leaves every \(F_k(n)\) unchanged exactly.

Write \(N=\pi(n)\). For integers \(k\ge1\) and shift \(\theta\), let
\[
 C_k(n,\theta)=\sum_{i=1}^{N-k+1}
       \mathbf1\{v_i(\theta)=v_{i+k-1}(\theta)\}
\tag{11}
\]
where sums over empty ranges are zero. Because the floor sequence is weakly decreasing, equality of its endpoints is equivalent to equality of the full block of k consecutive entries. An equal-value run of length r contributes \((r-k+1)_+\) to \(C_k\). Consequently, checking each run,
\[
 A_k(n,\theta):=\#\{\text{occupied bins of size at least }k\}
     =C_k(n,\theta)-C_{k+1}(n,\theta),
 \quad F_k(n,\theta)=A_k(n,\theta)-A_{k+1}(n,\theta).
\tag{12}
\]
In particular \(C_1=N\).

Define, with the same valid starting-index ranges,
\[
 J_k(n)=\sum_{i=1}^{N-k+1}
     \left(1-n\left(\frac1{p_i}-\frac1{p_{i+k-1}}\right)\right)_+,
 \quad D_k(n)=J_k(n)-J_{k+1}(n).
\tag{13}
\]
For reals \(x\ge y\), the measure of \(0\le\theta<1\) where \(\lfloor x+\theta\rfloor=\lfloor y+\theta\rfloor\) is exactly \((1-x+y)_+\): if \(x-y\ge1\) there is no equality, while for shorter differences the fractional part of \(y+\theta\) is uniform and equality persists when it is below \(1-x+y\), modulo null boundary events. Hence the exact identities
\[
 J_k(n)=\int C_k(n,\theta)d\theta,\quad
 D_k(n)=\int A_k(n,\theta)d\theta,\quad
 G_k(n)=D_k(n)-D_{k+1}(n)
\tag{14}
\]
hold. In particular \(D_k\) and \(G_k\) are nonnegative. The sums are all finite for each n. Also \(D_1(n)=J(n)\) of [P] (subtract (13) for k=1,2 and use \(\pi(n)=1+\#\) consecutive pairs among \(p\le n\)).

For any fixed \(k\ge2\), put \(q=p_{i+k-1}\). Let \(T=p_iq/(q-p_i)\). The exact fixed-phase equality indicator satisfies, with \(s(x)=\{x\}-1/2\),
\[
 \mathbf1\{\lfloor n/p_i\rfloor=\lfloor n/q\rfloor\}
 =\left(1-\frac{n(q-p_i)}{p_iq}\right)_+
  -\mathbf1_{\{n<T\}}\big(s(n/q)-s(n/p_i)\big).
\tag{15}
\]
This is the complement of the strict-drop formula in [P], with the same strict active cutoff and exact integer seams. The index \(k=1\) has equality always and no error.

## 3. Unconditional approximation for fixed marks

Fix \(X,I\) as in [P], with \(L=\log X\), \(a=\sqrt{X L}/L\), \(b=\sqrt{X L}\,L\), \(H_X=\sqrt{X/L}\). The central primes are those in \([a,b]\), a fixed contiguous block of the actual prime sequence independent of \(n\in I\). All occur below n for large X. Let \(F_k^{\rm mid}(n,\theta),A_k^{\rm mid}, C_k^{\rm mid},J_k^{\rm mid},D_k^{\rm mid},G_k^{\rm mid}\) denote the same run and gap expressions with only these central primes. The identities (11)–(15) remain valid.

For each fixed \(k\ge2\), the ordered pairs \((p_i,p_{i+k-1})\) in the central block, with both endpoints in it, form a fixed list. Each prime is a first endpoint of at most one such pair, and last endpoint of at most one. Order the pairs by nonincreasing T, breaking ties arbitrarily. For every n the active pairs in (15) form a prefix. Thus the entire central sawtooth error is exactly of the form treated in §§4–5 of [P]: fixed ordered pairs in the band, at most one incidence of each sign per prime, moving prefix. The proof there did not use that the endpoint distance is one prime index rather than \(k-1\), and the only required geometric estimate was separation of distinct reciprocal frequencies. To make this use explicit: for any dyadic block of \(m\) pairs and Fourier index \(1\le r\le\lfloor L^4\rfloor\), its exponential sum equals a combination of at most \(2m\) distinct prime reciprocal frequencies \(r/p\), coefficients in \(\{-1,0,1\}\), with their squared coefficient sum at most \(2m\). Separation \(|r/p-r/p'|\ge r|i-i'|/b^2\) in prime-index order and geometric sums on I yield block mean square \(\ll m(1+XL^4/U)\). The binary maximal decomposition gives prefix mean-square bound \(\ll N_{\rm mid}L^2(1+XL^4/U)\), where \(N_{\rm mid}\ll H_X L\), and the Fejér approximation has average total endpoint error \(\ll N_{\rm mid}(\log(L)/L^4+1/a)=o(H_X)\). The harmonic sum of Fourier weights costs \(O(\log L)\) in the square-root bound, as in (19) of [P]. Since \(U\ge\sqrt X L^{12}\),
\[
 \frac1U\sum_{n\in I}|C_k^{\rm mid}(n,0)-J_k^{\rm mid}(n)|
       =o(H_X).
\tag{16}
\]
The same equality trivially holds for k=1.

Subtract for consecutive k or take the second difference by (12) and (14); for each fixed k this proves the corresponding local mean approximation for \(A_k^{\rm mid}\) and \(F_k^{\rm mid}\).

It is important that one cannot bound the omitted tail of \(C_k\) or \(J_k\) by the number of occupied bins: large-occupancy runs can contain a great many starts. Instead restore the tails at the *histogram* level. For any \(\theta\), removing all primes outside \([a,b]\) can change memberships only of bins that contain at least one removed prime. There are at most \(\pi(a)\ll H_X/L\) bins touched by lower removed p<a. All upper removed p>b have shifted values at most \(n/b+1\ll H_X/L+1\), so the number of their bins is bounded by that number. This bound includes mixed central/removed bins, whose occupancy changes but whose mark can be tracked separately. Therefore for each k,
\[
 |F_k(n,\theta)-F_k^{\rm mid}(n,\theta)|
   \ll H_X/L+1
\tag{17}
\]
uniformly in n and \(\theta\); likewise for \(A_k\). Integrating in \(\theta\) gives the same bound for \(G_k-G_k^{\rm mid}\) and \(D_k-D_k^{\rm mid}\). For the factorial counts replace shifted value at \(\theta=0\) by true exponent labels: the entire unmarked histogram is unchanged, as shown in §2. Equations (16), (17), the difference identities and \(H(n)\asymp H_X\) prove
\[
 \frac1U\sum_{n\in I}|F_k(n)-G_k(n)|/H(n)=o(1),\qquad
 \frac1U\sum_{n\in I}|A_k(n,0)-D_k(n)|/H(n)=o(1).
\tag{18}
\]
No gap law is used.

## 4. Uniform tails and total variation

For fixed \(K\ge1\), all bins of size at least K, for any common phase, either contain a prime \(p>\sqrt K B(n)\) or have all their primes at most that cutoff. The former bins have labels at most \(n/(\sqrt K B)+1=H/\sqrt K+1\). The latter each consume at least K distinct primes, hence their number is at most \(\pi(\sqrt K B)/K\). This yields the pointwise deterministic bound
\[
 A_K(n,\theta)\le H/\sqrt K+1+\pi(\sqrt K B)/K.
\tag{19}
\]
For each *fixed* K, PNT shows that the right divided by H has limsup at most \(3/\sqrt K\), uniformly in \(\theta\). This order of limits suffices and no growing-K PNT is claimed. Integrating gives the same bound for \(D_K(n)\). At phase zero, \(A_K(n,0)\) equals the true factorial count of exponents with multiplicity at least K, by the unmarked identification.

By (18), for each fixed K the finite sum over \(k<K\) of the average normalized histogram errors tends to zero uniformly on I. The remaining sum over \(k\ge K\) is bounded pointwise by \(A_K(n,0)+D_K(n)\), whose normalized limsup is at most \(6/\sqrt K\). Then \(K\to\infty\) proves (3).

To normalize, write \(h=\sum F_k=h(n!)\), \(g=\sum G_k=J(n)>0\). The known Erdős–Selfridge order theorem supplies \(h\gg H\) for all large n. The elementary inequality for two nonnegative sequences,
\[
 \sum_k|F_k/h-G_k/g|\le(2/h)\sum_k|F_k-G_k|,
\tag{20}
\]
follows by adding/subtracting \(G_k/h\) and using \(|h-g|\le\sum|F_k-G_k|\). It proves the local total-variation assertion at once. Density-one interpretation follows from the same dyadic and monotone-exception diagonal argument as [P]. This completes Theorem 1.

## 5. Conditional limiting marked law

We now assume (4) and compute \(D_k/H\). For clarity first fix a prime scale \(0<u_0<u_1<\infty\), and restrict starts \(i\) to \(u_0B\le p_i\le u_1B\). For every fixed k and n large, all required successors \(p_{i+k}\) lie below n by PNT (there are arbitrarily many primes in \((u_1B,2u_1B]\subset(0,n]\)). In this band,
\[
 D_k^{[u_0,u_1]}(n)=\sum_{u_0B\le p_i\le u_1B}
    \left[
      \min\left(1,n(1/p_i-1/p_{i+k})\right)
      -\min\left(1,n(1/p_i-1/p_{i+k-1})\right)
    \right].
\tag{21}
\]
This expression equals the difference of the corresponding restricted start sums \(J_k,J_{k+1}\), and its terms are nonnegative, even at k=1. Restriction by start rather than by whole run is convenient for the proof.

For a fixed index difference j, letting \(u=p_i/B\) and \(d=(p_{i+j}-p_i)/\log p_i\), the argument of each min is the exact expression (20) in [P], with q replaced by \(p_{i+j}\). It tends to \(d/(2u^2)\) uniformly on compact u and bounded d. From (4), the localized empirical measures of \((u,d)\) converge weakly to \(2\,du\otimes\nu_j\), by the same subtraction of \(\pi(vB)\)-normalized means and PNT as §6 of [P]. This works for j=0 with all d zero. The d-tail is uniformly harmless by tightness and bounded min functions. Consequently
\[
 \frac{D_k^{[u_0,u_1]}(n)}H\to
 2\int_{u_0}^{u_1}
 \left[\int\min(1,d/(2u^2))d\nu_k(d)
      -\int\min(1,d/(2u^2))d\nu_{k-1}(d)\right]du .
\tag{22}
\]

For completeness the contribution of omitted starts in \(D_k\) is controlled directly, without pretending \(J_k\) alone has a small tail. Extend each \(J_k\) summand by zero for an invalid starting index. For valid consecutive endpoints in (21), its contribution to \(D_k\) is nonnegative and at most
\[
 n(1/p_{i+k-1}-1/p_{i+k})
\tag{23}
\]
because \(x\mapsto\min(1,x)\) is increasing and 1-Lipschitz. For the final valid start of \(J_k\) where \(J_{k+1}\) is invalid, its contribution lies in \([0,1]\). All other invalid starts contribute zero. Below \(u_0 B\) the number of starts is at most \(\pi(u_0B)\), each contribution \(\le1\); above \(u_1B\), (23) telescopes over the successive starts to at most \(n/(u_1B)\), plus at most 1 for the final invalid successor. These yield normalized tail bounds \(2u_0+o(1)\) and \(1/u_1+o(1)\). Each individual spacing marginal \(\nu_j\) has finite \(\sqrt d\) moment: the same single-min integral/tail argument as [P] applies directly to the min sum with \(p_{i+j}\) in place of \(p_{i+1}\). In its large-p tail the real differences telescope with at most j unmatched terms, giving at most \(j n/(u_1B)\); small-p tail is unchanged. Thus the two individual min integrals are finite. Letting \(u_0\downarrow0,u_1\uparrow\infty\) in (22), use the scalar integral in [P]
\(\int_0^\infty \min(1,d/(2u^2))du=\sqrt{2d}\) to obtain \(D_k(n)/H\to a_k\) from (5). In particular \(a_k\ge0\). Taking differences gives \(G_k/H\to f_k\ge0\). Together with (18) this gives (6), locally in mean.

The uniform tails (19) also show that \(\lim_{K\to\infty}a_K=0\). Therefore \(\sum f_k=a_1=2\sqrt2 m_1\) by telescoping. It is strictly positive: otherwise (6) and Theorem 1 finite-histogram approximation plus (19) would force \(h(n!)/H\to0\) in local mean, contradicting the historical lower bound \(h(n!)\gg H\). This proves the claimed \(\ell^1\) convergence of finite histograms to \((f_k)\), first truncating and then using (19), and normalized convergence by (20) or the same triangle inequality.

### 5.1 Marking the scaled exponent itself

Fix \(0<t_0<t_1<\infty\) and integer k≥1. The shifted prime floor bin label j corresponds to \(t=j/H\). Its real reciprocal phase is \(n/(p_i H)=B/p_i\). The two quantities differ in absolute value by at most \(1/H\), uniformly in \(\theta\in[0,1)\). To compare labels \(t\in[t_0,t_1]\) with start-prime scale \(u\in[1/t_1,1/t_0]\), use the identity (12) restricted to bins with such labels. For each k, the difference \(C_k-C_{k+1}\) can be interpreted as a start contribution within a run: it is one at exactly the start which has k entries remaining to the end of that run, zero at all other starts. Therefore restricting starts by any subset of indices still gives a nonnegative count of the runs whose unique “k-from-end” start falls in that subset. For a given nonempty run all its real reciprocals \(n/p_i\) lie within an interval of length less than 1 (up to harmless endpoints), hence all its scaled real reciprocals \(B/p_i\) differ from \(j/H\) by at most \(1/H\). It follows that discrepancies between the start-scale selection in (21) and the actual label interval \([t_0,t_1]\) are confined to bins having \(j/H\) within \(1/H\) of either endpoint. There are at most a bounded number of such integer labels, independently of n,k,\(\theta\). This proves an \(O(1)\) error for the restriction of \(A_k\), and for \(F_k=A_k-A_{k+1}\) by taking differences. The same error holds after averaging in \(\theta\). One does not need any prime-count estimate in an interval of bounded length at a prime endpoint.

On these fixed interior scales all start indices needed in (21) are central for large X, and all fixed k successors are also central: the PNT, for example, supplies arbitrarily many primes between \(u_1B\) and \(2u_1B\), which remains inside the broad central band for n∈[X,2X]. The restrictions on starts vary with n because \(B=B(n)\). We must therefore strengthen the prefix maximal argument used for (16) slightly. For each fixed k, pair list is indexed by increasing prime start and also ordered by decreasing T; the dynamic subset is the intersection of an interval of start indices with a threshold-prefix of T-order. Decompose the start-index interval into at most \(2(d+1)\) binary hierarchy blocks, then within each such block order its pairs by T and decompose the active prefix into at most \(d+1\) binary blocks, with \(d=O(\log X)\). Thus the sum for any such intersection is a sum over at most \(2(d+1)^2\) double-hierarchy blocks. All such blocks are drawn from one fixed hierarchy: at each start-level, the start blocks partition the N pairs; at each T-level within each start block, its subblocks partition that block. Hence the total of all their sizes is at most \((d+1)^2N\). Cauchy–Schwarz followed by (12) of [P] now bounds the mean square of the supremum of the exponential sum over all such intersections by
\[
 \ll N(1+\log X)^4(1+XL^4/U)
\tag{24}
\]
instead of (13)'s logarithm squared. The Fejér replacement error is unchanged because it is bounded by the sum over all endpoints. Its harmonic Fourier weight yields an additional \(O(\log^2 L)\) in the square of the bound. With \(N\ll H_X L\) and \(U\ge\sqrt X L^{12}\), dividing (24) by \(H_X^2\) including this Fourier cost gives
\[
 O\left(\log^2 L\frac{L^5}{H_X}(1+XL^4/U)\right)
 =O((\log L)^2 L^{-5/2})+o(1).
\]
Thus (18) remains valid for start-index intervals moving arbitrarily with n, in particular the indicated scaled selection. This supplies the required rigorous local mean comparison for the marked counts, not merely a limiting fixed-scale formal calculation.

Equation (22) can now be used with \([u_0,u_1]=[1/t_1,1/t_0]\). Changing variable \(t=1/u\) gives the limit of the normalized marked counts for \(A_k\) on the label interval. Taking differences in k yields exactly (8) for \(F_k\). The replacement of floor labels at phase zero by actual factorial exponents affects only the labels of the primes up to \(\sqrt n\). Each such prime contributes at most one removal and one insertion of a singleton-marked exponent, by §2. There are \(\pi(\sqrt n)=o(H)\) such primes, so the error in any bounded marked test normalized by H tends to zero. Thus the marked limits hold for the true factorial exponents (7).

By partitioning a compact t interval finely and using uniform continuity, any bounded continuous test supported on that interval and finitely many k's is handled by the above interval convergence and the uniform bound on total \(h/H\) from Erdős–Selfridge. The limiting densities (8) are continuous for t>0, since min is continuous and bounded on compact t intervals, and nonnegative because their integrals on every interval are limits of nonnegative counts. Their integrals over the entire positive line give \(f_k\), by the proof of (5) and the change of variables. The tails in t are also tight uniformly for true factorial exponents: label \(j/H\le t_0\) has at most \(t_0H+1\) possible integer values; labels \(j/H>t_1\) of the floor model at phase zero must come from primes \(p<n/(t_1H)=B/t_1\), hence their number is at most \(\pi(B/t_1)\), with normalized limsup at most \(2/t_1\). The actual factorial labels differ only by \(o(H)\) singleton insertions, as above. Combined with (19)'s uniform mark-tail bound and \(\sum f_k=a_1\), these bounds prove tightness and extend local mean convergence to arbitrary bounded continuous tests. This proves the marked part of Theorem 2.

## 6. Gamma marginals and the exact Sibuya law

If (4) gives \(\nu_j=\operatorname{Gamma}(j,1)\), then \(m_j=\Gamma(j+1/2)/\Gamma(j)\) for \(j\ge1\) and \(m_0=0\). For every k≥1,
\[
 m_k-m_{k-1}=\frac{\Gamma(k-\tfrac12)}{2\Gamma(k)}.
\]
For \(k=1\) this is \(\sqrt\pi/2\), and for \(k\ge2\) use \(\Gamma(x+1)=x\Gamma(x)\). Hence (5) gives \(a_k=\sqrt2\Gamma(k-\tfrac12)/\Gamma(k)\), and \(a_k-a_{k+1}=a_k/(2k)\), proving the first two expressions of (9). In particular \(a_1=\sqrt{2\pi}\), consistently with [P].

For the marked expression let \(\lambda=2/t^2\) and \(\xi_j\sim\nu_j\), with \(\xi_0=0\). The marked density of \(A_k\) obtained in §5.1 is
\[
 \lambda\big(\mathbb E\min(1,\xi_k/\lambda)
          -\mathbb E\min(1,\xi_{k-1}/\lambda)\big)
 =\int_0^\lambda[\Pr(\xi_k>x)-\Pr(\xi_{k-1}>x)]dx.
\]
For Gamma marginals the integrand equals \(e^{-x}x^{k-1}/(k-1)!\), including k=1 where \(\xi_0=0\). The integral is \(\Pr(\mathrm{Pois}(\lambda)\ge k)\), by elementary differentiation of the Poisson partial sum complement. Subtracting the k+1 expression yields the Poisson mass \(e^{-\lambda}\lambda^k/k!\) in (9). This derivation uses only each Gamma marginal separately, not their joint independence.

Divide \(f_k\) by the total \(a_1=\sqrt{2\pi}\) to obtain (10). Its power series is \(1-(1-z)^{1/2}\) by the generalized binomial expansion: the coefficient of \(z^k\), \((-1)^{k-1}\binom{1/2}{k}\), equals the gamma ratio in (10). The sum is one by monotone convergence at \(z=1\). Stirling's formula gives the quoted \(k^{-3/2}\) mass and infinite first moment. Thus (10) identifies the full conditional limiting empirical distribution, not merely its first few masses.

## 7. Sources, scope and audit

[P] Stone, *Distinct factorial exponents: deterministic prime-gap transfer and a short-interval typical asymptotic*, January 2, 2027. Mathematical core 21,392 bytes, independently cold-audited, immutable canonical publication: https://github.com/blakestone-x/math/blob/a8a7d107e3735730a7786c7538ca895fc5530b4a/Number-Theory/ErdosSelfridgeTao-GabdullinIudelevich-FactorialDistinctExponents-ExactPrimeGapTransfer-ShortIntervalNormalLaw-912-20270102/proof.md . We explicitly reuse its geometric reciprocal-frequency bound (§4), Fejér B.V. average (§5), exact floor identification (§2), and empirical spacing localization (§6). The new ingredients are full run finite differences, random common-phase identity, tightness over unbounded multiplicity, and double-hierarchy uniform moving mark selection.

[HM] R. Heyman and M. R. Miraj, *On Some Floor Function Sets*, arXiv:2309.16072v4, July 16 2024, §3 proof of Theorem 2, https://arxiv.org/pdf/2309.16072, actual primary pp. 6–7 proves the distinct floor cardinality identity.

[E] Erdős Problem a Day, November 10, 2026, https://www.erdosproblemaday.com/day/912-why-the-ratio-is-2-56-not-2-50 , actual text §*Where the excess sits* and *The counts are also less clumped than the model predicts* computes occupancy classes and compares against independent Cramér predictions. It later discusses second-order Hardy–Littlewood corrections, explicitly heuristic. Will Sawin's MathOverflow answer (Jan 2022) and Tao's 2025 comments on #912 already predict the scalar constant. We make no first heuristic or first bin-multiplicity computation claim.

[GI] M. Gabdullin and V. Iudelevich, *Distinct exponents in the prime factorization*, arXiv:2609.25341v1, https://arxiv.org/html/2609.25341v1, §1 Theorem 1.2, is the two-term Cramér random-model result, prior and distinct; we use no model for our unconditional theorems.

The current targeted searches for factorial reciprocal prime occupancy multiplicities, Sibuya, ordinary k-spacings and #912 returned [E], [GI], prior scalar reciprocal-occupancy arguments and generic Sibuya references, but no matching unconditional actual-prime full histogram transfer or conditional law from ordinary spacing marginals. Broad canonical and raw current exact searches and independent cold audit pending.

The ordinary spacing hypotheses (4), including the Gamma laws, remain unproved. This paper proves an unconditional approximation theorem for actual primes and identifies what follows under those precise hypotheses; the original Erdős pointwise asymptotic remains unresolved.

**Final cold and prior receipt.** Director and Comb independently HARD on the 27,300-byte mathematical manuscript, including run finite differences, random-phase exact integral, nonnegative start difference and tail telescope, histogram-level restoration, fixed-K tail, dynamic start-interval and threshold-prefix double hierarchy, exact O(1) mark-boundary effect, singleton label transfer and Gamma-to-Sibuya formula. Director refreshed own canonical #912 broad gate clear beyond pinned exact scalar parent and unrelated numeric aliases. Current searches and direct prior texts documented in §7. The 05:04 UTC broader scan of WRS 14,045 and AIRR 5,340 full available records (fetched 04:49/04:47) returned only unrelated WRS-P011959 factorial-moment occupancy bound, WRS-P006658 factorial growth of ascent sequences and AIRR-638H4G0G9795DB2W contact process; no matching factorial-exponent marked histogram or Sibuya spacing transfer. Scoped search, not exhaustive priority proof.
