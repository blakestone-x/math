# Uniform sharp-order variance for all divisibility observables, and typical short windows in Erdős's divisor problem

Blake Stone and Fathom Research, January 2, 2027.

## Abstract

Erdős's divisor-window problem #450 has two distinct starting-point interpretations: a guarantee for every translate, and sparsity for a typical translate. Recent every-translate results resolve substantial portions of the former but do not imply concentration near the global density on windows far shorter than the divisor cutoff. We prove a universal variance inequality for every function of the gcd of an integer and an arbitrary period, with no dependence on that period. The normalized window variance is bounded by its one-site variance times \(C\log\log(3L)/L\), and this factor has the sharp order for the entire gcd-invariant \(L^2\) operator, for every sufficiently large window length L. The proof uses exact Ramanujan Fourier orbits and a three-range estimate on their Dirichlet-kernel averages. Consequently an arbitrary finite divisor-family indicator is relatively concentrated on almost all shifts once its expected count dominates \(\log\log L\); even a single randomly chosen start is relatively concentrated simultaneously for every longer length. For the dyadic divisor bands of #450 this makes the sufficient typical length polylogarithmic in the divisor scale, versus order at least the divisor scale for worst translates. Our result also extends to all square-integrable valuation-dependent functions on the profinite integers and, with summable reciprocal divisors, to the natural fixed-window statistics of arbitrary infinite divisor sieves. We do not claim sharpness of the logarithmic loss for indicators specifically.

## 1. Source and statements

The original Erdős–Graham *Old and New Problems and Results in Combinatorial Number Theory* (1980), p.89, https://mathweb.ucsd.edu/~ronspubs/80_11_number_theory.pdf#page=85, asks how long an interval must be before the fraction of its integers with a divisor in \((n,2n)\) is at most a prescribed \(\epsilon\); the quantifier on the starting point is not explicit. The current problem record https://erdosproblems.ai/wiki/problems/divisors/E0450 lines 33–47 explicitly distinguishes every-start and typical-start readings and describes the typical-start reading as not settled by the recorded fixed-tolerance every-start claim.

We credit Colin Snyder's July 2026 solution on the fixed-tolerance linear window order, Cinna Davis/OpenAI Codex's full dyadic every-start window density order (November 24, 2026, https://itsdavis.com/solved-conjectures/results/erdos-450-divisor-windows/uniform-window-order/), Adam Henriksson's related December work (https://zenodo.org/records/24964119/files/Erdos-450-divisor-windows.pdf), and mrigankswork's December 16 draft giving arbitrary-family uniform relative counts in sufficiently long windows, with \(u=\log L/\log z\) larger than an absolute constant, actual pinned PDF https://github.com/mrigankswork/erdos-450-divisor-windows/blob/5ddf2dbba79f7f81e57897d93299914386a5149d/paper/erdos-450.pdf, §5.1. Our result addresses a different regime and quantifier: relative concentration for most starting residues, even simultaneously over longer lengths from the same start, for potentially very short windows compared to the divisor cutoff. We prove this by a period-independent operator estimate and do not use any of these every-start window bounds. The one arithmetic density order used in our dyadic application is the classical theorem of Ford (2008).

The general Fourier framework is classical. An arithmetic function satisfying \(f(x)=f(\gcd(x,P))\) is traditionally called even modulo P (not merely invariant under sign reversal). Its finite Ramanujan expansion and orthogonality are standard, as in László Tóth's *Ramanujan sums* notes, §3, https://ltoth.ttk.pte.hu/Ramanujan07.pdf#page=26, and the conventional theory of periodic number-theoretic functions, NIST DLMF §27.10, https://dlmf.nist.gov/27.10. We do not claim novelty for the Ramanujan expansion. The new estimate is the universal order of the window-averaging operator restricted to this entire space, and its arbitrary moving-family concentration consequences.

There are extensive antecedents on variances of squarefree, \(k\)-free and more general \(\mathcal B\)-free integers. For example Maria Avdeeva, *Variance of \(\mathcal B\)-free integers in short intervals*, arXiv:1512.00149v1, https://arxiv.org/html/1512.00149v1, uses pairwise relatively prime forbidden integers and summable reciprocals (assumptions A1, A2) and gives sharp fixed-sequence variance asymptotics under further hypotheses (Theorem 1). Such asymptotics are stronger for those particular sequences. We give a different, absolute bound uniform over arbitrary moving finite families, and even over all real or complex valuation functions in \(L^2\).

Let \(P\ge1\) be an integer and \(X\) uniform on the cyclic group \(\mathbb Z/P\mathbb Z\). For any \(P\)-even function \(f:\mathbb Z/P\mathbb Z\to\mathbb C\) let
\[
 \mu=\mathbb E f(X),\quad V=\mathbb E|f(X)-\mu|^2,\quad
 A_L f(X)=\frac1L\sum_{j=1}^L f(X+j),\qquad L\in\mathbb N.
\]
In particular \(\mathbb E A_L f=\mu\).

**Theorem A (universal sharp operator order).** There is an absolute constant \(C\) such that for every \(P,L\) and every complex \(P\)-even f,
\[
 \mathbb E|A_L f(X)-\mu|^2
 \le C\,\frac{\log\log(3L)}{L}\,V .
 \tag{1}
\]
Conversely, there are absolute \(c>0,L_*>0\) such that for every integer \(L\ge L_*\) some finite period P and nonconstant real \(P\)-even function \(0\le f\le1\) satisfy
\[
 \frac{\mathbb E|A_L f(X)-\mu|^2}{V}
 \ge c\,\frac{\log\log(3L)}{L}.
 \tag{2}
\]
Thus the squared \(L^2\) norm of the centered window-averaging operator, maximized over all periods on the \(P\)-even space, has this exact asymptotic order. The sharpness example is a bounded valuation function, not asserted to be an indicator of a monotone divisor family.

**Theorem B (typical simultaneous long-enough windows).** If f is real and nonnegative, \(\mu>0\), and \(0<\nu\le1\), then for every integer \(L_0\ge2\),
\[
 \mathbb P\!\left(\sup_{L\in\mathbb N,\ L\ge L_0}
          \left|\frac{A_L f(X)}{\mu}-1\right|>\nu\right)
 \le C\,\frac{V\,\log\log(3L_0)}{\mu^2 L_0\nu^3}.
 \tag{3}
\]
The case \(V=0\) is interpreted as the identically constant function, for which the left side is zero. If f is an indicator with exact period density \(\rho>0\), then \(V=\rho(1-\rho)\), so in particular the right side is
\[
       C\,\frac{(1-\rho)\log\log(3L_0)}{\rho L_0\nu^3}.
 \tag{4}
\]
For a *single* length \(L\), (1) and Chebyshev give instead the right side with \(L_0=L\) and \(\nu^2\) in place of \(\nu^3\). No independence of windows at different lengths is required for (3).

For a nonempty finite set of positive integers \(\mathcal D\), put \(P=\operatorname{lcm}\mathcal D\) and \(f_{\mathcal D}(m)={\bf1}_{\exists d\in\mathcal D,\ d\mid m}\). Then \(f_{\mathcal D}\) is \(P\)-even, exactly because \(d\mid m\) is equivalent to \(d\mid\gcd(m,P)\). Both the marked indicator and its complement obey (1)–(4), with respective densities. More generally any function of the numbers of divisors from prescribed finite families is even modulo their combined lcm. All constants are independent of the family, period and density, with the dependence on density in a relative bound explicit.

## 2. Exact Fourier reduction

For each divisor \(d\mid P\) set \(c_d(x)=\sum_{a\in U_d}e(ax/d)\), where \(U_d\) denotes the invertible residues modulo d and \(e(t)=e^{2\pi i t}\). Set \(c_1=1\). A \(P\)-even function is invariant under multiplication of x by any unit modulo P. Its Fourier coefficients on the cyclic group are consequently constant on the frequency orbits under the same group of units. The orbits are exactly the sets of frequencies of reduced denominator d for \(d\mid P\): reduction of units modulo P onto units modulo d is surjective by the elementary prime-power Chinese remainder theorem. Thus the finite Fourier expansion has the form
\[
 f(x)=\sum_{d\mid P}\alpha_d c_d(x).
 \tag{5}
\]
The frequency supports of the distinct summands are disjoint, and \(c_d\) has precisely \(\varphi(d)\) Fourier coefficients all equal to one. Orthogonality and Parseval give
\[
 \mu=\alpha_1,\quad
 V=\sum_{\substack{d\mid P\\d>1}}\varphi(d)|\alpha_d|^2,\quad
 \mathbb E|A_L f-\mu|^2
  =\sum_{\substack{d\mid P\\d>1}}\varphi(d)|\alpha_d|^2 K_L(d),
 \tag{6}
\]
where
\[
 D_L(t)=\sum_{j=1}^L e(jt),\qquad
 K_L(d)=\frac1{L^2\varphi(d)}
           \sum_{a\in U_d}|D_L(a/d)|^2.
 \tag{7}
\]
These are exact finite identities; no convergence of Fourier series on an expanding modulus is needed. In fact, for a fixed P the optimal squared operator norm on the nonconstant even subspace is exactly \(\max_{d\mid P,\,d>1}K_L(d)\), attained by \(c_d\) on any maximizing orbit. This exact reduction also shows why arbitrary periodic functions without unit symmetry need not satisfy (1): they may concentrate all variance at a single very small nonzero frequency, rather than across a complete primitive denominator orbit.

## 3. A uniform bound for every primitive orbit

We prove, with absolute implicit constants,
\[
 K_L(d)\ll \frac{\log\log(3L)}{L}
 \qquad(d>1,L\ge1).
 \tag{8}
\]
The case \(L=1\) is trivial since \(K_1(d)=1\) and \(\log\log3>0\). Let \(L\ge2\). We use the familiar elementary consequence of Mertens's theorem
\[
 \frac{D}{\varphi(D)}\ll\log\log(3D)\quad(D\ge2),
 \tag{9}
\]
with an absolute constant. For instance, splitting the prime factors of D at \(z=\max(2,\log D)\), the product over \(p\le z\) costs \(O(\log z)\) by Mertens, and above z there are at most \(\log D/\log z\) prime factors, each contributing logarithm \(O(1/z)\). The latter product is bounded uniformly, proving (9), including the small D cases by enlarging the constant.

We distinguish three ranges.

(i) If \(2\le d\le L\), write \(L=u d+r\) with \(0\le r<d\). For a unit \(a\bmod d\), each full period of the exponential vanishes, so \(D_L(a/d)=D_r(a/d)\). Finite cyclic Parseval over all residues gives \(\sum_{a=0}^{d-1}|D_r(a/d)|^2=dr\le d^2\) (the sum is zero if \(r=0\)). Summing only primitive residues cannot increase it, and hence
\[
 K_L(d)\le\frac{d^2}{\varphi(d)L^2}
       \ll \frac{d\log\log(3d)}{L^2}
       \le C\frac{\log\log(3L)}L.
\]

(ii) If \(L<d\le L^2\), no period reduction is needed: \(1,\ldots,L\) are distinct modulo d. Thus \(\sum_{a=0}^{d-1}|D_L(a/d)|^2=dL\), and
\[
 K_L(d)\le\frac{d}{\varphi(d)L}
       \ll\frac{\log\log(3L^2)}L
       \ll\frac{\log\log(3L)}L.
\]

(iii) If \(d>L^2\), the trivial all-residue bound would involve \(\log\log d\), potentially arbitrarily large. Instead expand the squared kernel using the exact Ramanujan sum:
\[
 K_L(d)=\frac1L+
 \frac{2}{L^2\varphi(d)}
       \sum_{h=1}^{L-1}(L-h)c_d(h).
 \tag{10}
\]
The classical identity
\[
 c_d(h)=\varphi(d)\frac{\mu_{\rm Mob}(d/(d,h))}{\varphi(d/(d,h))}
\]
holds for every positive d, signed h, where \(\mu_{\rm Mob}\) is the Möbius function. It follows from \(\sum_{v\mid(d,h)}v\mu_{\rm Mob}(d/v)\) by multiplicativity in d or directly on prime powers. In particular, since \(h<L\), the integer \(q=d/(d,h)\) exceeds L. By (9),
\[
 \frac{|c_d(h)|}{\varphi(d)}
       \le \frac1{\varphi(q)}
       \ll\frac{\log\log(3q)}q
       \ll\frac{\log\log(3L)}L .
\]
The last comparison holds uniformly for \(q>L\) because the function \(\log\log(3t)/t\) decreases for all sufficiently large t, while the bounded small t range can be absorbed in an absolute constant. Substitute in (10), using \(\sum_{h=1}^{L-1}(L-h)=L(L-1)/2\), to prove (8) in the remaining range.

The exact representation (6) now gives (1). The bound depends only on L and V, not the number or magnitude of prime factors of P.

## 4. Sharpness of the entire operator class for every L

Let \(L\to\infty\) through integers and take
\[
 q_L=\prod_{p\le(\log L)/4}p,\qquad
 d_L=q_L\left\lceil\frac{2L}{q_L}\right\rceil .
\]
The prime number theorem gives \(q_L=L^{1/4+o(1)}=o(L)\), hence \(d_L/L\to2\). Since \(q_L\mid d_L\), Mertens's product estimate gives
\[
 \frac{d_L}{\varphi(d_L)}\ge
 \frac{q_L}{\varphi(q_L)}
      \sim e^\gamma\log\big((\log L)/4\big)
      \asymp\log\log L .
\]
The single primitive residue \(a=1\) in (7) yields
\[
 K_L(d_L)\ge\frac1{L^2\varphi(d_L)}
          \left|\frac{\sin(\pi L/d_L)}{\sin(\pi/d_L)}\right|^2
       \gg \frac{d_L^2}{L^2\varphi(d_L)}
       \gg \frac{\log\log L}{L}.
 \tag{11}
\]
The denominator sine is at most \(\pi/d_L\), and the numerator tends to one, justifying the uniform positive constant for all sufficiently large L.

Now take \(P=d_L\) and \(f=(1+c_{d_L}/\varphi(d_L))/2\). Ramanujan sums are real and bounded in absolute value by \(\varphi(d_L)\), so \(0\le f\le1\). This nonconstant P-even function has its entire nonconstant Fourier support exactly in the single primitive orbit \(d_L\). By (6), the ratio in (2) equals \(K_L(d_L)\), proving (2). In particular (1) is not merely an accidental bound from (9); its \(\log\log L\) factor is unavoidable for the entire even \(L^2\) class. This argument does not give a lower bound within the narrower class of marked divisor-family indicators.

## 5. Typical concentration from one start at all longer lengths

For a nonnegative real f, the partial sums \(\sum_{j=1}^L f(X+j)\) are nondecreasing in L. Chebyshev and (1) give, for any fixed L and \(0<\eta\le1\),
\[
 \mathbb P(|A_L f/\mu-1|>\eta)
       \le C V\,\log\log(3L)/(\mu^2 L\eta^2).
 \tag{12}
\]

We prove (3), retaining the correct distinction between one-window and all-longer-window statements. First suppose \(L_0\ge16/\nu\). Put \(r=1+\nu/8\) and \(L_j=\lceil L_0 r^j\rceil\) for \(j=0,1,\ldots\). These are increasing, with \(L_j\ge L_0r^j\) and \(L_{j+1}/L_j\le1+\nu/4\), since the rounding error of at most one is absorbed by \(1/L_0\le\nu/16\). At any realization for which
\[
 |A_{L_j}f/\mu-1|\le\nu/4\quad \text{for every }j,
\]
the count monotonicity implies, for each integer \(L_j\le L\le L_{j+1}\),
\[
 \frac{(1-\nu/4)\mu}{1+\nu/4}
 \le A_L f(X)
 \le (1+\nu/4)^2\mu .
\]
For \(0<\nu\le1\) this lies within relative error \(\nu\) of \(\mu\). By a countable union bound and (12), the probability of any failure is at most
\[
 \frac{CV}{\mu^2\nu^2}
      \sum_{j\ge0}\frac{\log\log(3L_j)}{L_j}
 \ll \frac{V\log\log(3L_0)}{\mu^2 L_0\nu^3}.
 \tag{13}
\]
For the last bound, \(L_j\le2L_0r^j\) and therefore \(\log\log(3L_j)\ll\log\log(3L_0)+j\log r\), with absolute constants for \(L_0\ge2\). Use the geometric identities \(\sum r^{-j}=O(1/\nu)\) and \(\sum j\log r\,r^{-j}=O(1/\nu)\). The resulting constant term can be absorbed in \(\log\log(3L_0)\), bounded below absolutely for \(L_0\ge2\). This establishes (3) for \(L_0\ge16/\nu\).

For \(L_0<16/\nu\) we must allow the variance of f to be arbitrarily small, so a trivial probability bound independent of V would not establish (3). Instead additionally include the finitely many integer lengths \(L_0\le L<\lceil16/\nu\rceil\) in the union using (12) with \(\eta=\nu\), and apply the preceding grid bound from \(L'_0=\lceil16/\nu\rceil\) onward. The finite sum is
\[
 \sum_{L=L_0}^{L'_0-1}\frac{\log\log(3L)}L
   \le \frac{C}{\nu}\,\frac{\log\log(3L_0)}{L_0},
\]
since the maximum of \(\log\log(3t)/t\) over \(t\ge L_0\) is at most an absolute multiple of its value at \(L_0\), as used in §3, and there are \(O(1/\nu)\) terms. Also \(\log\log(3L'_0)/L'_0\ll\log\log(3L_0)/L_0\). With (12)–(13) these yield exactly (3) in the remaining case. Substitution \(V=\rho(1-\rho)\) proves (4).

Both events in (3) and (12) are functions solely of the starting residue modulo P, even when infinitely many lengths are tested. Thus for integer starting points sampled uniformly from any N consecutive integers, the bounds hold with an added probability error at most \(P/N\): by the division algorithm each residue count differs from N/P by at most one, so the total variation distance from uniform on the residues is at most \(P/N\). In particular our typical-bound statements give exact natural-density interpretations for each finite divisor family, and remain valid for moving families over finite ranges whenever \(P/N\to0\). We do not assert transfer to a moving far endpoint N comparable to the divisor cutoff while P is much larger than N.

## 6. The typical-start consequence for Erdős #450

Let \(\mathcal D_n=\{d\in\mathbb N:n<d<2n\}\) for integer \(n\ge3\). Its exact period density \(\rho_n\) satisfies
\[
 \rho_n\asymp\frac1{(\log n)^\delta(\log\log n)^{3/2}},
 \qquad \delta=1-\frac{1+\log\log2}{\log2}>0,
 \tag{14}
\]
by Kevin Ford's *The distribution of integers with a divisor in a given interval* (Annals Math. 168 (2008)), Corollary 2, printed p.372, https://annals.math.princeton.edu/wp-content/uploads/annals-v168-n2-p01.pdf#page=6. His half-open divisor-band density differs from the strict one by at most \(1/(2n)\), negligible relative to (14), and asymptotic density equals exact period density.

Let \(X_n\) be uniform on one period of the marked sequence, and choose any integer \(L_0=L_0(n)\ge2\). For each \(L\in\mathbb N\), count marks at \(X_n+1,\ldots,X_n+L\). For any fixed \(0<\nu<1\), if
\[
 \frac{L_0}{(\log n)^\delta(\log\log n)^{3/2}\log\log(3L_0)}
                          \longrightarrow\infty,
 \tag{15}
\]
then with probability tending to one, *every* integer length \(L\ge L_0\) has marked fraction between \((1-\nu)\rho_n\) and \((1+\nu)\rho_n\). This follows from (3)–(4) and (14), not just a separate convergence in probability for each length. In particular the sufficient length may be chosen polylogarithmic:
\[
       L_0=\left\lceil(\log n)^\delta(\log\log n)^{3/2+\epsilon}\right\rceil
 \quad\text{for any fixed }\epsilon>0 .
 \tag{16}
\]
Indeed \(\log\log(3L_0)=O(\log\log\log n)\), which is absorbed by \((\log\log n)^\epsilon\). A more precise sufficient scale is \(\rho_n^{-1}\log\log(3/\rho_n)\) times any diverging factor for which (15) holds. For a vanishing tolerance \(\nu_n\in(0,1]\), the same conclusion with \(\nu=\nu_n\) holds if the left side of (15) multiplied by \(\nu_n^3\) tends to infinity. At a single tested length, \(\nu_n^2\) suffices instead.

For the original strictly open window \((x,x+y)\) with integer \(x,y\), there are \(L=y-1\) slots. Exactly the same conclusion holds for all such \(y\ge L_0+1\) in terms of its \(y\)-normalized density, with the deterministic multiplicative factor \((y-1)/y\). For fixed \(\nu\) this is absorbed by applying (3) with tolerance \(\nu/2\) and increasing \(L_0\) if necessary. For vanishing \(\nu_n\), condition (15) times \(\nu_n^3\to\infty\) in particular forces \(\nu_n L_0\to\infty\) (because \(\rho_n\le1\) and \(\nu_n\le1\)), so the endpoint correction is again negligible. Equivalently one may keep the exact factor \((y-1)/y\) rather than absorb it.

In the opposite extreme \(L\rho_n\to0\), the expected number of marks is \(L\rho_n\), and Markov's inequality shows that a random window is empty with probability tending to one. Thus relative concentration around a positive global density is impossible in this regime. We do not claim that \(L\rho_n\to\infty\) is always a necessary condition, nor that the loglog loss in (15) is sharp for this specific indicator. Typical one-sided sparsity alone at very small L is different: an empty window is sparse. The theorem concerns two-sided relative approximation to the period density, and in particular gives the desired typical one-sided bound simultaneously at all longer lengths once \(L_0\) obeys (15).

This contrasts sharply with worst translates: placing the open window over the n−1 consecutive divisors \(n+1,\ldots,2n-1\) themselves produces density nearly one at length n. The prior Davis and Henriksson every-start estimates are fully compatible with the much shorter typical scale (16). No assertion about the typical-start problem outside the period/natural-density interpretation is made.

There are analogous immediate applications to any moving divisor bands or any specified multiplicity threshold. For the band \((n,ne^\sigma]\), each fixed set of parameters defines a finite family and has exact period density, with Ford's Theorem 1 giving its order by letting the initial counting endpoint tend to infinity. Thus (4) applies with that density, including the shrinking-width regime. For the dyadic count of integers having at least r such divisors, the mark is again an even period function and the period density has the precise FGP 2611.15534v2 Theorem 1.1 order in its stated subcritical r range, by letting the initial endpoint grow while \(n,r\) are fixed. The strict divisor-band variant follows by sandwiching threshold r between the half-open thresholds r and r+1; the latter are comparable away from the critical exponent boundary. Consequently the same criterion \(L_0\rho/\log\log(3L_0)\to\infty\) gives relative typical concentration simultaneously for every longer length, uniformly even when the band and multiplicity parameters vary within those known density regimes. No new density formula is claimed.

## 7. Profinite valuation class and infinite divisor sieves

Let \(X\) be Haar uniform on the profinite additive group \(\widehat{\mathbb Z}=\prod_p\mathbb Z_p\). For each prime retain its \(p\)-adic valuation \(v_p(X)\in\mathbb N_0\cup\{\infty\}\); the event of infinity has measure zero. The variables are independent with \(\Pr(v_p(X)\ge j)=p^{-j}\). Let \(f\in L^2(\widehat{\mathbb Z})\) be measurable with respect to the sigma-algebra generated by these valuations.

The finite sigma-algebras generated by \(\gcd(X,P_j)\), where \(P_j=j!\), increase to this valuation sigma-algebra: each capped valuation of each prime is eventually among these finite coordinates. Let \(f_j=\mathbb E[f\mid\gcd(X,P_j)]\). By standard \(L^2\) martingale convergence (or density of finite cylinder functions and contraction of conditional expectation), \(f_j\to f\) in \(L^2\). Each \(f_j\) is an even function modulo the finite \(P_j\). Finite averaging under translations is an \(L^2\) contraction on Haar probability, so \(A_L f_j\to A_L f\) in \(L^2\), and their means and variances also converge. Taking limits in (1) proves the same universal bound for the entire valuation-dependent \(L^2\) space on \(\widehat{\mathbb Z}\). The sharp finite examples in §4 show that the order cannot be improved on this larger class. For nonnegative f and \(\mu>0\), the proof of (3) uses only (1), stationarity and monotonically increasing partial sums, so it applies unchanged here.

In particular an arbitrary set \(\mathcal B\) of integers at least two defines the Haar \(\mathcal B\)-free indicator by excluding all divisible by any b in that set. Its complement, and the indicator itself, are bounded valuation functions. No pairwise coprimality or summability assumption is needed for the Haar inequalities. For an integer-arithmetic interpretation when \(\sum_{b\in\mathcal B}1/b<\infty\), enumerate the family increasingly and let \(f_j\) be the corresponding finite-truncation indicator. The Haar mass where \(f_j\ne f\) is at most the tail \(\sum_{b\notin\mathcal B_j}1/b\). On ordinary positive integers up to N the same upper bound in limiting density holds, since only \(b\le N\) can divide and the number of their multiples is at most \(N\sum 1/b\). The integer version for any fixed finite window pattern follows by the union bound over its finitely many shifts (for fixed shift h, count up to \(N+h\) to absorb the right boundary); the same argument gives convergence of any fixed-window bounded moment to its Haar value. Thus the actual integer fixed-window variances, in the sequential natural-density limit of starting points, exist and satisfy (1) for arbitrary summable-reciprocal families even when not pairwise coprime. This is an absolute second-moment bound, not the sharper fixed-family asymptotic order for special regular \(\mathcal B\)-free sequences. The simultaneous infinite-length assertion (3) is stated for the Haar model, and for finite periodic families as above; no additional natural-density passage of that infinite-length event for arbitrary infinite \(\mathcal B\) is claimed.

## 8. Scope

The universal estimate is for the gcd-invariant, or valuation-measurable, subspace; it is false for arbitrary periodic functions with a single isolated small frequency. The sharpness is proved for bounded real functions in that subspace, not specifically monotone divisor indicators, whose optimal logarithmic remainder may be smaller. The #450 application resolves a near-minimal sufficient scale for two-sided typical concentration, and simultaneously for all longer lengths at the same typical start, in the exact natural-density/periodic sense. It is not an exact extremal typical threshold for every tolerance, a worst-translate statement, or a finite-range theorem when the averaging range does not cover the period. All density asymptotics and the standard Ramanujan expansion are credited. No external peer review or Lean verification is claimed.

## 9. Independent source and proof audit

The actual Avdeeva arXiv:1512.00149v1 HTML was directly read, in particular lines 34–44 (the pairwise-coprime and summable-reciprocal hypotheses A1/A2) and lines 93–106 (Theorem 1, fixed regular-semigroup asymptotic). Its setting and much sharper special-family conclusions are explicitly credited. Broad current topic-only and author queries for gcd-even arithmetic functions, Ramanujan-period Fourier averages and short-window variance, typical translations of divisor intervals, and arbitrary B-free families returned the standard even-function Ramanujan expansions and specific-family variance literature, but no exact universal period-independent operator bound and matching sharpness. At 10:47 UTC on 2 January 2027 the live WRS index (14,045 records) and AIRR catalog (5,373 records), both HTTP 200, were screened on Ramanujan/gcd/divisor/divisibility/valuation-window/variance/typical-translate aliases in both orders (WRS titles and AIRR titles/abstracts), with no matching record. Nearby returns were unrelated Pell recurrence gcd windows, divisibility-chain positivity, and matrix arithmetic. The Director independently screened the canonical repository tree c5baca71 for Ramanujan window/gcd-invariant variance/typical translated divisor aliases without matching work. These searches establish a scoped absence of identified duplicate, not exhaustive priority.

All three independent mathematical reviewers, the research Director, combinatorics reviewer, and discovery reviewer, reconstructed and passed the full 25,095-byte mathematical proof. They checked the exact primitive-orbit Parseval identity, all three ranges including d>L squared, the every-L sharp bounded pure-orbit construction, the simultaneous-length geometric grids even for very small variance and tolerance, the period-density interpretation and profinite L2 closure, and the summable-reciprocal fixed-window natural-frequency transfer. The scope is sharp for the general even L2 operator, not for divisor indicators specifically. No Lean verification or external referee approval is claimed.
