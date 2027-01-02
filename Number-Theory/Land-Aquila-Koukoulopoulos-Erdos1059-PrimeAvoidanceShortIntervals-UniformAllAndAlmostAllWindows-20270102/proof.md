# Uniform prescribed-shift prime avoidance in short intervals: every interval above exponent 7/12 and almost every interval above exponent 1/6

Blake Stone — January 2, 2027

## Abstract

We extend our positive-prime-density theorem for arbitrary prescribed shifts and primitive affine forms to short intervals. For every fixed \(\theta>7/12\), every subinterval of \((X,3X]\) of length at least \(X^\theta\) contains a positive relative proportion of primes avoiding primality at all prescribed polynomial-size nonzero signed shifts, uniformly for at most \(C\log X/\log\log X\) shifts. For every fixed \(\theta>1/6\), the same holds on \((y,y+X^\theta]\) for all but \(O_A(X/\log^A X)\) starting points \(y\in[X,2X]\), with the exceptional set independent of the shifts and affine forms. In particular both results hold for the bilateral factorial avoidance property from Erdős problem 1059. The only new analytic input is the short-interval Bombieri–Vinogradov mean-value theorem of Timofeev, and its averaged-start counterpart of Koukoulopoulos. No new prime-distribution estimate or statement about all intervals below 7/12 is asserted.

## 1. Statements

Let \(L=\log X\). Fix \(B,C>0\) and \(0<\gamma<1\). Write \(\mathcal F_X\) for an arbitrary list of at most \(C L/\log L\) distinct primitive integer affine forms
\[
  F_i(n)=a_i n+b_i,\qquad 1\le a_i\le X^B,\quad 0<|b_i|\le X^B,\quad (a_i,b_i)=1.
\]
The list may depend on the interval, the starting point, and \(X\). It includes signed translations by taking \(a_i=1\) and \(b_i=-h_i\). A prime is called successful for this list if each \(|F_i(p)|\) is composite and has a prime divisor not exceeding \(X^\gamma\).

**Theorem 1 (every interval).** Fix \(7/12<\theta<1\). There is a constant \(c>0\), depending only on \(B,C,\gamma,\theta\), such that for all sufficiently large \(X\), for every interval \(I=(y,y+U]\subset(X,3X]\) with \(X^\theta\le U\le X\), and every \(\mathcal F_X\), the number of successful primes in \(I\) is at least \(c U/L\).

**Theorem 2 (almost every interval, simultaneous lists).** Fix \(1/6<\theta<1\) and \(A>0\). For all sufficiently large \(X\) there is a measurable exceptional set \(\mathcal E_X\subset[X,2X]\) of Lebesgue measure \(O_{A,B,C,\gamma,\theta}(X/L^A)\), independent of all lists, such that for every \(y\notin\mathcal E_X\), and every \(\mathcal F_X\), at least \(c X^\theta/L\) primes in \((y,y+X^\theta]\) are successful, where \(c>0\) depends only on \(B,C,\gamma,\theta\). Constants in the exceptional measure can depend on \(A\).

The integer-start version of Theorem 2 has at most \(O_A(X/L^A)\) exceptional integers: on each interval \([j,j+1)\) the prime sums for integer length \(\lfloor X^\theta\rfloor\) are constant, and the length may be rounded down as described below.

For the factorial consequence, take all distinct signed shifts \(h=\pm j!\) with \(1\le j!\le3X\); the number is \(O(L/\log L)\) by Stirling's elementary factorial estimate. Every prime in either interval which is successful for these affine forms has both \(p-j!\) and \(p+j!\) composite for all \(j!<p\). This is a lower proportion assertion, not an exact asymptotic or a first solution of infinitude.

## 2. Imported short-interval prime theorems

We use the error
\[
 E(y,U;q)=\max_{(a,q)=1}\left|\sum_{y<p\le y+U,\ p\equiv a\bmod q}\log p-\frac{U}{\varphi(q)}\right|.
\]
The actual author-hosted manuscript of Dimitris Koukoulopoulos, *Primes in short arithmetic progressions*, October 19, 2015, https://www.dms.umontreal.ca/~koukoulo/documents/publications/shortaps.pdf, pp.1–3, gives this precise definition. Its equation (1.1) explicitly records Timofeev's theorem
\[
  \sum_{q\le Q} E(y,U;q)\ll_{D,\epsilon} U(\log y)^{-D}
\]
uniformly for \(y^{7/12+\epsilon}\le U\le y\), \(Q\le U/y^{11/20+\epsilon}\). This quotation is independently consistent with Alweiss–Luo, arXiv:1707.05437v1, equation (1.7), a short-interval mean estimate with \(\vartheta<1/30\) and exponent \(\delta>7/12\). We use Koukoulopoulos's explicit weighted quotation, not an inference from existence of a prime in a short interval. The original reference is N. M. Timofeev, *Distribution in the mean of arithmetic functions in short intervals in progressions*, Math. USSR Izvestiya 30 (1988), 315–335, DOI 10.1070/IM1988v030n02ABEH001013; its direct PDF was not independently accessible in this session.

Koukoulopoulos Theorem 1.1 states that if the density bound (1.2) holds with exponent \(c\in[2,4]\), then for every \(D\ge1\), every sufficiently small fixed \(\epsilon>0\),
\[
 \int_X^{2X}\sum_{q\le Q} E(y,U;q)\,dy\ll_{D,\epsilon} UX/L^D,
 \qquad 1\le Q^2\le U/X^{1-2/c+\epsilon},\quad U\le X.
\]
The same source p.2 explicitly imports the established density estimate with \(c=12/5+\epsilon'\), giving the permissible exponent \(1/6+\epsilon''\) for arbitrarily small fixed \(\epsilon''>0\). Thus for any \(\theta>1/6\) we may choose fixed \(\eta>0\) with \(2\eta<\theta-1/6\), and the displayed integral bound holds at \(U=X^\theta, Q=X^\eta\), by choosing the two density margins sufficiently small. This remains true for \(U=\lfloor X^\theta\rfloor\). Theorem 1.2 also gives the same conclusion explicitly when \(\theta\le1/2\), and stronger ranges above it. We need only Theorem 1.1.

For Theorem 1 choose \(\epsilon>0\) small with \(7/12+\epsilon<\theta\) and \(11/20+\epsilon<\theta\); then choose \(\eta>0\) with \(\eta<\theta-11/20-\epsilon\). Since \(y\asymp X\), for all sufficiently large \(X\) the Timofeev estimate holds uniformly at \(Q=X^\eta\) on every interval in Theorem 1. The implicit constants and thresholds are interval-independent.

## 3. A deterministic weighted-discrepancy transfer lemma

The substantive combinatorial and Fourier-moment proof is our preceding theorem [P], *Positive prime density for arbitrary prescribed sublogarithmic shifts*, January 2, 2027. We explicitly identify all distribution-dependent steps in that proof. Fix a positive exponent \(\eta\). Suppose \(y\asymp X\), \(X^\theta\le U\le X\) for some fixed \(\theta>0\), and for a sufficiently large constant \(D\),
\[
    \sum_{q\le X^\eta} E(y,U;q) \le U L^{-D}.                 \tag{1}
\]
Then the conclusion of Theorem 1 holds on this interval, with constants depending on \(B,C,\gamma,\theta,\eta\), provided the fixed moment orders and \(D\) are selected as below. It is important that the errors in (1) maximize over reduced residues; the statement imposes no restrictions on which list or which residues are subsequently selected.

Choose the parent truncation parameter \(\rho>0\) so small that \(4\rho<\eta\), \(4\rho<\theta\), and \(\rho<\gamma\). For the finitely many moment orders used in [P], all tuple moduli are \(d\le X^{4\rho}\); its smooth bump parameter is rescaled with this fixed \(\rho\) exactly as in that proof. There is no lower bound on \(\rho\) in its construction. Put the positive finite prime measure
\[
    \mu_I=U^{-1}\sum_{p\in I}(\log p)\delta_p .
\]
For a fixed list let \(\Delta=\prod_i|a_ib_i|\prod_{i<j}|a_i b_j-a_j b_i|\), which is nonzero by primitivity and distinctness, and satisfies \(\log\Delta=O_{B,C}(L^3)\). Parent [P] restricts all divisor slots to squarefree numbers whose prime factors exceed \(z=L^{100}\) and do not divide \(\Delta\). For each admissible prime factor \(q\), the roots of distinct affine forms are distinct units modulo \(q\). Each nonzero product term in the expansion has exactly one joint reduced congruence class modulo its lcm \(d\), by the Chinese remainder theorem; incompatible terms are zero. Its main value and error against \(\mu_I\) are
\[
           \frac1{\varphi(d)}+O(E(y,U;d)/U).
\]
These are identically the main value and error used in [P] on long intervals. The number of fixed-slot assignments with a given squarefree lcm \(d\) is at most \(K^{\omega(d)}\) for a fixed constant \(K\) depending only on the moment order. Indeed for each prime choose the nonempty set of slots containing it. All weights in the parent expansion are uniformly bounded by a fixed constant per slot; each selected index contributes at most \(O(L)\) possibilities, and the fixed moment orders absorb this polynomial log factor.

For completeness the weighted error is arbitrarily small on a logarithmic scale from (1), after choosing \(D\) large enough. Since \(d\le X^{4\rho}<U\), the elementary count of integers in a residue class, and \(d/\varphi(d)\ll L\), give
\[
 E(y,U;d)\ll UL/d .
\]
Hence by Cauchy–Schwarz,
\[
 U^{-1}\sum_{d\le X^{4\rho}}\mu^2(d)K^{\omega(d)}E(y,U;d)
 \ll L^{-(D-1)/2}
       \left(\sum_{d\le X^{4\rho}}\frac{\mu^2(d) K^{2\omega(d)}}d\right)^{1/2}
 \ll_K L^{-(D-1-K^2)/2}.                                      \tag{2}
\]
The last sum is bounded by \(\prod_{q\le X}(1+K^2/q)\ll_K L^{K^2}\), by Mertens. Taking \(D\) larger than a fixed multiple of all the moment orders used makes (2) smaller than every required inverse-logarithmic error, even after their polynomial label-count factors. This is a finite list of requirements, not a simultaneous assertion over infinitely many moments.

The remaining proof in [P] depends exclusively on the local main value \(1/(q-1)\), the prime cutoff \(z\), the scaling \(L\), and the bound on the omitted primes from \(\Delta\). None of those have changed. In particular its Euler factor, singleton/pair Fourier limits, uniform adjacent-dimension cancellation and compact interval of scaled shift counts apply verbatim. The second and fourth moment comparison yields a positive constant lower bound on the \(\mu_I\)-measure of primes for which every form has some allowed prime divisor \(\le X^\rho\). The normalizing mass satisfies \(\mu_I(1)=1+O(L^{-D})\) by (1) at \(d=1\); this also checks that the exact same limiting constant terms and the compact scaling range are retained. All constants in the moment estimates are independent of \(I\) and of the chosen list. The final Cauchy–Schwarz inequality is on this finite positive measure, so no additional prime equidistribution is used.

A divisor of size at most \(X^\rho\) ensures compositeness unless \(|F_i(p)|\le X^\rho\). For each \(i\) the number of integers \(p\) with this inequality is \(\le 2X^\rho+1\), since \(a_i\ge1\). Their union has prime measure at most \(O(m X^\rho L/U)=o(1)\), uniformly, because \(m=O(L)\), \(U\ge X^\theta\), and \(\rho<\theta/4\). Removing them leaves a positive constant \(\mu_I\)-mass; as \(\log p\le \log(3X)\), this is at least \(c U/L\) primes. Their divisors are \(\le X^\rho<X^\gamma\). This proves the transfer lemma.

## 4. Completing the two theorems

For every interval in Theorem 1 the uniform Timofeev estimate in §2 supplies (1) with the particular finite large exponent \(D\) needed in §3 (using one extra log power absorbs the implicit constant). Apply the transfer lemma.

For Theorem 2 fix the same deterministic \(\eta,\rho,D\) for the chosen parameters. Let \(U=X^\theta\) and define
\[
  \mathcal E_X=\{y\in[X,2X]: \sum_{q\le X^\eta}E(y,U;q)>U L^{-D}\}.
\]
The averaged theorem in §2 with exponent \(D+A+1\), followed by Markov's inequality, gives
\[
     |\mathcal E_X|\ll X L^{-A-1}\le X L^{-A}.
\]
Outside this set, §3 gives the success count for every list simultaneously. The exceptional set was defined solely from prime-distribution discrepancies, not from a union bound over lists. Its bound therefore applies even to adversarially data-dependent choices of lists at each surviving starting point.

For integer starts repeat the argument with \(U'=\lfloor X^\theta\rfloor\); the strict polynomial margins for all moduli and the inequality \(U'\asymp X^\theta\) are unchanged. In the transfer lemma use a fixed exponent \(\theta'\in(4\rho,\theta)\), so that \(U'\ge X^{\theta'}\) for all sufficiently large \(X\). Since for \(y\in[j,j+1)\) the set of integer primes in \((y,y+U']\) is exactly that in \((j,j+U']\), the exceptional set is constant on every such unit interval. Thus the number of bad integer starts within \([X,2X]\) is bounded by its measure plus two endpoint integers. The original larger window \((j,j+X^\theta]\) includes the successful primes in the smaller integer-length one. This proves the integer-start assertion without treating a Lebesgue-null set as a discrete error estimate.

Neither theorem claims a short-interval prime-distribution result stronger than its imported input. The lower-bound-only result of Koukoulopoulos Theorem 1.3 (exponent \(1/15\)) is not sufficient for the signed mixed moments in [P]; nor does a one-sided prime-count estimate below exponent \(7/12\) justify the all-interval statement. Those stronger ranges remain open here.

## 5. Scope and dependencies

[P] our immediately preceding January 2 theorem *Positive prime density for arbitrary prescribed sublogarithmic shifts*, immutable main publication https://github.com/blakestone-x/math/blob/32572dd3bdf1a61a4b7de28f0bfb1392c06f6ac2/Number-Theory/Land-Aquila-DingLiZhang-Erdos1059-PositivePrimeDensity-ArbitraryPrescribedSublogarithmicShifts-FactorialBilateral-20270102/proof.md. It proves the same global and logarithmically short prime-window results, including arbitrary primitive affine forms and sharp order of the uniform shift-count range. Its explicit Fourier and positive measure argument is imported, not reprised as a new mechanism.

Earlier antecedents: Land's positive existence theorem for Erdős 1059, Aquila Hexagon 2612.00379v2 integer-anchor sieve and compact cancellation mechanism, and Ding–Li–Zhang 2612.11137v2 integer-anchor arbitrary affine form innovations, all directly credited in [P]. The exact classical Timofeev/Koukoulopoulos analytic inputs are fully credited in §2. The contribution here is the polynomially short prime-window transfer, including a simultaneous almost-everywhere list-uniform statement; no first solution of the original Erdős problem, improved prime-density estimate, or novel classical mean theorem claim.

Current prior gate: fresh direct WRS index (14,045 records) and AIRR catalogue (5,362 records), January 2 at 07:58 UTC, broad title sweeps for prime avoidance, factorial shifts, prime shifts, and related aliases found no exact polynomial short-window prime avoidance theorem. Current targeted source searches likewise returned the original Land existence theorem and its retrospective erdosproblems.ai coverage, which explicitly makes no positive prime proportion assertion. This is a bounded current-source search, not a universal priority guarantee. Independent combinatorics lane cold HARD on the complete proof, including the two different imported hypotheses, weighted discrepancy, set independent of lists, and integer-start transfer. Director independently cold HARD on integrated 14,719-byte proof, reconstructing the short-interval modulus budgets, fixed-slot discrepancy, total prime mass, uniform deletion and integer rounding. Discovery independently cold HARD on the frozen mathematical core, confirming both imported hypotheses and the all-list exceptional set. Final mathematical scope unchanged.
