# Universal adjacent transport in reciprocal fractional-part distributions

## Exact deterministic Dickman jumps and endpoint boundary laws

Blake Stone — January 1, 2027

## Abstract

We prove that for any sequence of positive integers \(N_j\) eventually divisible by every fixed positive integer, and any cutoff \(Y_j\to\infty\), the change from \(N_j-1\) to \(N_j\) in the empirical distribution of reciprocal fractional parts is asymptotically given entirely by the exact divisors of \(N_j\). The approximation holds uniformly over **all moving thresholds** \(0<\alpha<1\), both for ordinary sampling of the denominators and for logarithmic sampling. In particular, at the deterministic least common multiples \(n_M=\operatorname{lcm}(1,\dots,M)\), we obtain the exact unweighted and logarithmic Dickman jumps across the consecutive pair \(n_M-1,n_M\), at every fixed interior threshold and with explicit limiting boundary layers when the threshold approaches one. The result follows from an elementary fixed-primorial divisibility estimate, a triangular-array rotation argument and a rational-threshold divisibility rigidity lemma. Saffari and Vaughan's 1977 all-threshold nonconvergence conjecture has already been established in our December 30 companion by averaging over large LCM multiples, including stronger subsequential mixture laws and a necessary threshold for arbitrary monotone cutoffs. That result is explicitly credited. Our new contribution is the deterministic, uniform adjacent-jump principle at arbitrary profinitely divisible numerators and the exact boundary profiles at the LCM itself, not a first resolution of the historical conjecture.

## 1. Setting and exact results

For a positive integer \(N\), real cutoff \(Y\ge2\), and threshold \(0<\alpha<1\), set
\[
 H(N,Y;\alpha)=\frac1Y\sum_{s\le Y}1_{\{\{N/s\}<\alpha\}},\qquad
 J(N,Y;\alpha)=\frac1{\log Y}\sum_{s\le Y}
                           \frac{1_{\{\{N/s\}<\alpha\}}}{s}.
\tag{1}
\]
All denominators \(s\) range over positive integers, not just exact divisors; \(\{x\}\in[0,1)\) denotes fractional part. The total logarithmic sampling mass is \(1+O(1/\log Y)\). The convention on ordinary normalization \(1/Y\) for noninteger \(Y\) agrees with Saffari–Vaughan.

The classical source is B. Saffari and R. C. Vaughan, *On the fractional parts of \(x/n\) and related sequences. II*, Annales de l'Institut Fourier **27**(2) (1977), 1–30, [DOI 10.5802/aif.649](https://doi.org/10.5802/aif.649), [actual primary PDF](https://www.numdam.org/item/AIF_1977__27_2_1_0.pdf). Equations (1.1) and (1.24) give the two conventions. Their Theorems 4–5 and 8–9 derive Dickman lower limit-superior obstructions at \(Y=(\log N)^u\), proving nonconvergence on smaller threshold ranges. Printed p.6 immediately after Theorem 9 explicitly suggests ordinary and logarithmic nonconvergence for all interior thresholds. The December 30, 2026 companion [3] already proves both extensions, using conditional averages over multiples \(L_M k\) with \(L_M=\operatorname{lcm}(1,\dots,M)\) and exponentially large ranges for \(k\). It obtains Lebesgue mixtures with endpoint atoms along suitable subsequences, and a necessary growth condition for every nondecreasing unbounded cutoff. We will not reassert those results as new. The present paper proves the adjacent difference at the specific consecutive numerators \(L_M-1,L_M\), and much more generally.

Let \(N_j\) be positive integers such that every fixed positive integer divides all sufficiently late \(N_j\), which is exactly convergence to zero in the profinite completion of the integers. Let \(Y_j\ge2\) be arbitrary positive real cutoffs tending to infinity, with no relative growth restriction. Define the endpoint-divisor profiles
\[
 D(N,Y;\alpha)=\frac1Y
      \sum_{\substack{s\le Y\\s\mid N}}1_{\{1-1/s\ge\alpha\}},\qquad
 B(N,Y;\alpha)=\frac1{\log Y}
      \sum_{\substack{s\le Y\\s\mid N}}\frac{1_{\{1-1/s\ge\alpha\}}}{s}.
\tag{2}
\]

**Theorem 1 (universal uniform adjacent transport).** Under the above profinite and cutoff hypotheses,
\[
 \sup_{0<\alpha<1}
 \left|H(N_j,Y_j;\alpha)-H(N_j-1,Y_j;\alpha)
                    -D(N_j,Y_j;\alpha)\right|\longrightarrow0,
\tag{3}
\]
and
\[
 \sup_{0<\alpha<1}
 \left|J(N_j,Y_j;\alpha)-J(N_j-1,Y_j;\alpha)
                    -B(N_j,Y_j;\alpha)\right|\longrightarrow0.
\tag{4}
\]
In fact both signed errors before taking absolute values are nonpositive. There is no uniformity in an arbitrary integer sequence \(N_j\) failing the profinite condition.

For any fixed \(\alpha<1\), the divisor threshold \(s\ge 1/(1-\alpha)\) in (2) omits only finitely many denominators. The theorem therefore also gives
\[
 \begin{split}
 H(N_j,Y_j;\alpha)-H(N_j-1,Y_j;\alpha)
     &=\frac1{Y_j}\#\{s\le Y_j:s\mid N_j\}+o(1),\\
 J(N_j,Y_j;\alpha)-J(N_j-1,Y_j;\alpha)
     &=\frac1{\log Y_j}\sum_{\substack{s\le Y_j\\s\mid N_j}}\frac1s+o(1).
 \end{split}
\tag{5}
\]
These approximations with the full divisor mass are uniform on every compact interior threshold interval, but not up to a moving threshold approaching one; (2)–(4) supply the actual profile there.

Let \(\rho\) denote the continuous Dickman function and \(\eta(u)=u^{-1}\int_0^u\rho(v)\,dv\) for \(u>0\).

**Theorem 2 (actual deterministic LCM and endpoint boundary laws).** Fix \(u>0\),
\[
 n_M=\operatorname{lcm}(1,\ldots,M),\qquad p(n)=\lfloor(\log n)^u\rfloor,
 \qquad Y_M=p(n_M).
\]
Define the adjacent differences at the two literal moving cutoffs by
\[
 \Delta_H(M;\alpha)=H(n_M,p(n_M);\alpha)-H(n_M-1,p(n_M-1);\alpha),
\]
and similarly \(\Delta_J\) with \(J\). Then for every fixed \(0<\alpha<1\),
\[
 \Delta_H(M;\alpha)\to\rho(u),\qquad
 \Delta_J(M;\alpha)\to\eta(u).
\tag{6}
\]
More precisely for every fixed \(z>0\) and every fixed \(v>0\),
\[
 \begin{split}
 \Delta_H(M;1-z/Y_M)&\longrightarrow
                      \rho(u)(1-1/z)_+,\\
 \Delta_J(M;1-M^{-v})&\longrightarrow
               \frac1u\int_{\min(v,u)}^u\rho(t)\,dt .
 \end{split}
\tag{7}
\]
Here \(a_+=\max(a,0)\); the thresholds lie in \((0,1)\) for all sufficiently large \(M\). Equation (6) supplies a deterministic exact gap at the LCM and its predecessor, without selecting any large multiple or using averages over numerators. Equation (7) describes two different boundary scales in the two sampling conventions.

The prior companion [3] supplies stronger information on absolute subsequential distributions on suitable chosen multiples, not asserted for \(n_M\) alone. We make no claim that the nondivisor parts of either deterministic distribution have a limit, much less are individually equidistributed at \(n_M\). Only their difference is controlled here. Nor do we prove sufficiency of the distinct Saffari–Vaughan growth condition for equidistribution.

## 2. Pointwise adjacent accounting

For each fixed \(s\), write \(r=N\bmod s\), \(0\le r<s\). If \(s\mid N\), the fractional parts at \(N\) and \(N-1\) are respectively zero and \(1-1/s\), including \(s=1\) where both are zero. Thus the difference of the two indicators in (1) is exactly \(1_{\{1-1/s\ge\alpha\}}\), for every \(0<\alpha<1\). Equality at the threshold is included because the indicator in (1) uses strict inequality.

If \(s\nmid N\), then \(1\le r\le s-1\) and the fractional parts are \(r/s\) and \((r-1)/s\) respectively, without wrap. The difference of the indicators is zero except when
\[
                  (r-1)/s<\alpha\le r/s,
       \quad\text{equivalently}\quad
                  r=\lceil\alpha s\rceil,
\tag{8}
\]
in which case it is \(-1\). This exact formula covers rational equality \(\alpha s=r\). Let
\[
 \mathcal E(N,\alpha)=
   \{s\in\mathbb N:s\nmid N,\ N\bmod s=\lceil\alpha s\rceil\}.
\]
Consequently (3)–(4) reduce exactly to the uniform bounds
\[
 \begin{split}
 &\sup_{0<\alpha<1}
 \frac{\#(\mathcal E(N_j,\alpha)\cap[1,Y_j])}{Y_j}\to0,\\
 &\sup_{0<\alpha<1}
 \frac1{\log Y_j}\sum_{\substack{s\le Y_j\\s\in\mathcal E(N_j,\alpha)}}\frac1s
 \to0.
 \end{split}
\tag{9}
\]

The first assertion in (9) is the central estimate. One cannot deduce this from a weak convergence statement for the signed difference of empirical measures alone: the moving threshold can encounter concentrated interior mass. We instead use the actual numerator divisibility structure to bound all possible compensating negative crossings.

## 3. Uniform ordinary bound: fixed primorial and moving thresholds

Fix an integer \(Q\ge2\) and let \(P_Q=\prod_{p\le Q}p\). By the profinite hypothesis \(P_Q\mid N_j\) for all sufficiently large \(j\). For each \(s\), put \(a=\gcd(s,P_Q)\). If \(s\in\mathcal E(N_j,\alpha)\), (8) forces
\[
                              a\mid\lceil\alpha s\rceil.
\tag{10}
\]
This necessary condition removes the numerator from the crossing test. For an arbitrary threshold, not necessarily irrational, writing \(s=a b\), (10) says
\[
 \{\alpha b\}\in(1-1/a,1)\ \cup\ \{0\}.
\tag{11}
\]
For \(a=1\) the union covers the full unit interval. Indeed there is an integer \(m\) with \(0\le m-\alpha b<1/a\) precisely when the next ceiling of \(\alpha a b\) is divisible by \(a\). The inclusion of the exact zero case in (11) handles rational thresholds.

Define
\[
 C_Q=\frac1{P_Q}\sum_{s\bmod P_Q}\frac1{\gcd(s,P_Q)}
     =\prod_{p\le Q}\left(1-\frac1p+\frac1{p^2}\right).
\tag{12}
\]
The formula is exact by CRT since \(P_Q\) is squarefree. The product tends to zero as \(Q\to\infty\), by divergence of \(\sum_p1/p\) and convergence of \(\sum_p1/p^2\).

We prove the uniform bound by contradiction. If the first limit in (9) fails, choose a subsequence and thresholds \(\alpha_j\in(0,1)\) for which the normalized crossing counts are bounded below by a fixed positive constant. This does not require that the supremum be attained. After a further subsequence by compactness, assume \(\alpha_j\to\alpha_*\in[0,1]\). We split into two cases. The cases include limits at the endpoints \(0,1\).

### 3.1 Irrational limit, or rational limit with fast approach on the reciprocal-denominator scale

Suppose either \(\alpha_*\) is irrational, or \(\alpha_*=A/B\) is rational and
\[
                         |\alpha_j-\alpha_*|Y_j\to\infty .
\tag{13}
\]
For rational \(\alpha_*\) we take lowest terms, allowing \(0/1\) or \(1/1\).

For each fixed divisor \(a\mid P_Q\), the condition \(s=a b\), \(\gcd(s,P_Q)=a\) is a finite union of residue classes for \(b\) modulo \(P_Q\). Specifically all primes dividing \(P_Q/a\) must not divide \(b\), with no further restriction on those dividing \(a\). For any one of these classes and \(b\le Y_j/a\), the length \(m_j\) of the progression tends to infinity and satisfies \(m_j\sim Y_j/(aP_Q)\). We show that the points \(\{\alpha_j b\}\) in this progression are equidistributed in the triangular-array sense as \(j\to\infty\). For each fixed nonzero integer \(h\), their normalized exponential sum is bounded by
\[
 \min\left(1,\frac{2}{m_j|1-e^{2\pi i h P_Q\alpha_j}|}\right)
\tag{14}
\]
when the denominator is nonzero. This is the elementary geometric-sum formula. If \(hP_Q\alpha_*\notin\mathbb Z\), the denominator tends to a positive constant and the bound tends to zero. This includes every \(h\ne0\) when \(\alpha_*\) is irrational. If \(hP_Q\alpha_*\in\mathbb Z\), we are in the rational fast case (13), with \(\alpha_j\ne\alpha_*\) for all sufficiently large \(j\). For fixed \(h,P_Q\), the denominator in (14) is asymptotically \(2\pi|h|P_Q|\alpha_j-\alpha_*|\), so its product with \(m_j\) tends to infinity by (13). Again the bound tends to zero. Thus all nontrivial Fourier coefficients vanish. The usual Weyl criterion argument (approximating continuous periodic functions by trigonometric polynomials and then intervals with boundary of measure zero) applies verbatim to this sequence of finite empirical measures. In particular the relative frequency of the fixed set in (11) tends to its Lebesgue measure \(1/a\), including the zero singleton which has limiting mass zero.

It follows, by counting the finitely many residue classes for each divisor \(a\), that
\[
 \lim_{j\to\infty}\frac1{Y_j}
        \#\{s\le Y_j:\gcd(s,P_Q)\mid\lceil\alpha_j s\rceil\}
 =\frac1{P_Q}\sum_{s\bmod P_Q}\frac1{\gcd(s,P_Q)}=C_Q.
\tag{15}
\]
For clarity the fraction of integers having gcd \(a\) with \(P_Q\) is its exact periodic density; the additional \(1/a\) in (15) is the relative limiting frequency on each corresponding progression of \(b\), not an assumption of independent residues.

Since all negative crossings satisfy (10), their normalized upper limit is bounded by \(C_Q\) for each fixed \(Q\). Letting \(Q\to\infty\) contradicts the fixed positive lower bound. Notice that (14) needed no uniform Diophantine approximation rate in the moving irrational threshold. The subsequence argument handles even arbitrarily slow convergence of \(\alpha_j\) to an irrational number.

### 3.2 Rational limit with bounded scaled difference

The only remaining case, after taking a further subsequence if necessary, is that \(\alpha_*=A/B\in[0,1]\) is rational in lowest terms, and
\[
                  |\alpha_j-\alpha_*|Y_j\le C
\tag{16}
\]
for a fixed finite \(C\). Indeed every nonnegative unbounded sequence has a subsequence tending to infinity; otherwise it is bounded. Allow again \(A/B=0/1,1/1\).

Suppose \(s\in\mathcal E(N_j,\alpha_j)\), put \(a=\gcd(s,P_Q)\), \(s=a b\), and assume \(a>B(C+1)\). By (10) there is an integer \(m\) with \(a m=\lceil\alpha_j s\rceil\). Consequently
\[
 |m-Ab/B|\le |m-\alpha_j b|
           +|\alpha_j-\alpha_*|b
 <1/a+C/a=(C+1)/a<1/B.
\tag{17}
\]
But \(m-Ab/B\) is an integer multiple of \(1/B\), so (17) forces \(m=Ab/B\) exactly. Thus the crossing residue is
\[
     N_j\bmod s=\lceil\alpha_j s\rceil=a m=A s/B,\qquad s\mid BN_j.
\tag{18}
\]
This remains valid as a necessary condition at the endpoints \(A/B=0/1,1/1\), where the residue is itself impossible for a nondivisor. In any case \(s\nmid N_j\) by definition of a negative crossing.

Hence every negative crossing is contained in one of two sets:
\[
 \{s:\gcd(s,P_Q)\le B(C+1)\}
           \quad\text{or}\quad
 \{s:s\mid B N_j,\ s\nmid N_j\}.
\tag{19}
\]
The first set is periodic. By (12) its ordinary density is at most \(B(C+1)C_Q\), using \(1_{\{a\le B(C+1)\}}\le B(C+1)/a\). The constant \(C\) in this inequality is fixed along the subsequence and does not vary with \(Q\).

For the second set, if \(s\mid BN_j\) but \(s\nmid N_j\), some prime factor \(p\) of the fixed denominator \(B\) must satisfy \(p^{v_p(N_j)+1}\mid s\). For every such prime \(v_p(N_j)\to\infty\) by the profinite condition. The normalized number of multiples of a positive integer \(d\) up to \(Y\) is at most \(1/d\), for all real \(Y>0\). Summing this bound over the finitely many \(p\mid B\) gives
\[
       \frac{\#\{s\le Y_j:s\mid B N_j,\ s\nmid N_j\}}{Y_j}
       \le\sum_{p\mid B}p^{-v_p(N_j)-1}=o(1).
\tag{20}
\]
If \(B=1\) the set is empty. Combining (19)–(20), for every fixed \(Q\) the crossing upper limit is at most \(B(C+1)C_Q\). Let \(Q\to\infty\), again a contradiction.

Both cases exhaust all possible limits and approach scales of the hypothetical bad threshold sequence. This proves the first assertion of (9), with the full uniformity over \(0<\alpha<1\).

## 4. Uniform logarithmic bound

We deduce the second assertion of (9) from the first using its arbitrary-cutoff formulation, not a pointwise statement for a fixed \(Y_j\). Choose
\[
 T_j=\exp(\sqrt{\log Y_j}),\qquad
 e_j=\sup_{\substack{t\ge T_j\\0<\alpha<1}}
         \frac{\#(\mathcal E(N_j,\alpha)\cap[1,t])}{t}.
\tag{21}
\]
For large \(j\), \(2\le T_j\le Y_j\) and \(\log T_j/\log Y_j\to0\). We claim \(e_j\to0\). Otherwise a subsequence \(j\), corresponding real cutoffs \(t_j\ge T_j\to\infty\) and thresholds could be chosen at which the displayed quotient is bounded below by a fixed positive constant (approximate suprema suffice). This would contradict the ordinary assertion of (9), already proved for *every* sequence of cutoffs tending to infinity and every moving threshold. Thus the claim follows.

For each \(\alpha\), use the harmonic sum bound below \(T_j\), and ordinary count \(A(t)=\#(\mathcal E(N_j,\alpha)\cap[1,t])\le e_j t\) for all \(t\ge T_j\). Partial summation gives
\[
 \begin{split}
 \sum_{\substack{s\le Y_j\\s\in\mathcal E(N_j,\alpha)}}\frac1s
 &\le 1+\log T_j+\frac{A(Y_j)}{Y_j}
                     +\int_{T_j}^{Y_j}\frac{A(t)}{t^2}\,dt\\
 &\le 1+\log T_j+e_j(1+\log(Y_j/T_j)).
 \end{split}
\tag{22}
\]
The negative lower endpoint term from partial summation was dropped. After division by \(\log Y_j\), the right side tends uniformly to zero. This proves the logarithmic assertion in (9).

Together with the exact pointwise accounting in Section 2, the two limits (9) prove Theorem 1, including the uniform moving-threshold assertion and the sign of the error. Formula (5) follows for interior fixed thresholds by removing finitely many small denominators; uniformity on compact interior intervals follows from a uniform finite bound on \(1/(1-\alpha)\) there.

## 5. Deterministic LCM case and standard Dickman masses

Now take \(N=n_M=\operatorname{lcm}(1,\ldots,M)\). This sequence satisfies the profinite condition. We recall the classical LCM calculation, explicitly crediting Saffari–Vaughan's Eqs. (4.1)–(4.7), printed pp.16–17, and the December 30 companion [3], which supply these divisor masses.

Write \(\psi(M)=\sum_{p^e\le M}\log p\). Since \(\log n_M=\psi(M)\), the prime number theorem gives \(\log n_M\sim M\). In particular \(Y_M=p(n_M)\sim M^u\).

Let \(A_M(t)=\#\{s\le t:s\mid n_M\}\). Every divisor is \(M\)-smooth, and conversely any \(M\)-smooth integer not dividing \(n_M\) has a prime power \(p^{e_p}\) dividing it, where \(p\le M\) and \(e_p\) is the smallest positive integer with \(p^{e_p}>M\). Thus
\[
 0\le \Psi(t,M)-A_M(t)
       \le t\sum_{p\le M}p^{-e_p}
       \ll t M^{-1/2}.
\tag{23}
\]
Here \(\Psi(t,M)\) counts \(M\)-smooth positive integers up to \(t\), including 1. The last bound splits primes at \(\sqrt M\): each smaller prime contributes at most \(1/M\) with at most \(\sqrt M\) terms, and larger primes contribute \(1/p^2\) whose tail sum is \(O(M^{-1/2})\). The bound is valid for all real \(t\ge1\).

The classical Dickman–de Bruijn estimate states for every fixed \(w>0\),
\[
 \Psi(M^w,M)/M^w\longrightarrow\rho(w),
\tag{24}
\]
with continuous \(\rho\), positive for every finite \(w>0\). Therefore \(A_M(M^w)/M^w\to\rho(w)\) by (23). At a cutoff asymptotic to \(M^w/c\) for any fixed \(c>0\), the same limit holds by the fixed-compact-parameter uniform version of the Dickman estimate, as in the estimate cited by Saffari–Vaughan Eq. (4.5). This applies in particular at \(Y_M\) and \(Y_M/z\) for fixed \(z>0\). It follows that
\[
 \frac{A_M(Y_M)}{Y_M}\to\rho(u),\qquad
 \frac1{\log Y_M}\sum_{\substack{s\le Y_M\\s\mid n_M}}\frac1s
             \longrightarrow\eta(u).
\tag{25}
\]
The second assertion follows directly by partial summation:
\[
 \sum_{\substack{s\le Y_M\\s\mid n_M}}\frac1s
  =\frac{A_M(Y_M)}{Y_M}+\int_1^{Y_M}\frac{A_M(t)}{t^2}\,dt.
\]
Set \(u_M=\log Y_M/\log M\to u\), substitute \(t=M^w\), and divide the integral by \(\log Y_M\). This gives
\[
 \frac1{u_M}\int_0^{u_M}\frac{A_M(M^w)}{M^w}\,dw.
\]
The integrand is bounded by one, tends pointwise to \(\rho(w)\) by (23)–(24), and the endpoint tends to \(u\), so dominated convergence gives the second limit in (25).

Apply (5) at a fixed interior threshold, with common cutoff \(Y_M\), and use (25) to obtain (6) with that common cutoff. To recover the literal moving-cutoff difference, observe that \((\log n)^u-(\log(n-1))^u=O_u((\log n)^{u-1}/(n-1))=o(1)\) by the mean value theorem. Thus \(p(n_M-1)\) differs from \(Y_M\) by at most one for large \(M\). In \(H\), changing the denominator cutoff by one and its normalization affects any threshold by \(O(1/Y_M)\) uniformly. In \(J\), the corresponding additional weight is \(O(1/Y_M)\), and the change in reciprocal logarithm is \(O(1/(Y_M(\log Y_M)^2))\) multiplying a numerator \(O(\log Y_M)\). This difference also tends uniformly to zero. The moving-cutoff correction is therefore negligible even at the moving thresholds of (7).

## 6. Exact endpoint boundary profiles

For the uniform approximation (3)–(4), the active divisor profile (2) includes exactly the divisors satisfying
\[
                                s\ge(1-\alpha)^{-1}.
\tag{26}
\]
This gives two natural endpoint regimes.

First take the ordinary threshold \(\alpha_M=1-z/Y_M\), with fixed \(z>0\). The condition (26) is \(s\ge Y_M/z\). For \(z<1\) no such denominator exists; for \(z=1\) at most one exists. When \(z>1\),
\[
 D(n_M,Y_M;\alpha_M)
    =\frac{A_M(Y_M)-A_M(Y_M/z)+O(1)}{Y_M}
    \longrightarrow \rho(u)(1-1/z),
\]
using the exact limits of (25) and the corresponding limit at the fixed fraction \(Y_M/z\). The \(O(1)\) term handles whether \(Y_M/z\) is an integer divisor included in the interval. Combining all \(z\) gives \(\rho(u)(1-1/z)_+\). The uniform error in (3) and the negligible moving-cutoff correction above give the first formula of (7).

Next take the logarithmic threshold \(\alpha_M=1-M^{-v}\) for fixed \(v>0\). Condition (26) is \(s\ge M^v\). If \(v<u\), partial summation over \([M^v,Y_M]\) yields
\[
 \frac1{\log Y_M}\sum_{\substack{M^v\le s\le Y_M\\s\mid n_M}}\frac1s
 =\frac1{u_M}\int_v^{u_M}
       \frac{A_M(M^w)}{M^w}\,dw+o(1).
\]
The endpoint terms are bounded after partial summation, hence negligible after division by \(\log Y_M\). Dominated convergence as before gives \(\frac1u\int_v^u\rho(w)\,dw\). For \(v>u\), the denominator interval is eventually empty; for \(v=u\) its total possible harmonic weight divided by \(\log Y_M\) tends to zero, because \(u_M-u\to0\) (or the interval is empty). These cases combine to the second formula in (7). The uniform error in (4) and the moving-cutoff correction complete its proof.

These two profiles are different because ordinary mass concentrates at denominators comparable to the cutoff, whereas harmonic mass samples the full logarithmic range. They concern the exact adjacent change at the deterministic LCM, not a selected subsequence of unrelated large multiples.

## 7. Sources and attribution

[1] B. Saffari and R. C. Vaughan, *On the fractional parts of \(x/n\) and related sequences. II*, Ann. Inst. Fourier **27**(2) (1977), 1–30, [DOI](https://doi.org/10.5802/aif.649), [actual scanned primary](https://www.numdam.org/item/AIF_1977__27_2_1_0.pdf). Printed pp.4–6: Theorems 4–5 and 8–9 and explicit all-interior-threshold expectation after Theorem 9. Printed pp.16–17: the LCM construction Eq. (4.1), the omitted nonsmooth contribution after Eq. (4.3), and the smooth divisor estimates. We credit all of those antecedents.

[2] F. Alderliefste, *Forgotten open questions II*, December 2026, [Hexagon 2612.08091v1, printed p.16, Question 7(3)](https://hexagonmath.org/pdf/2612.08091v1#page=16). The collection restates the unweighted all-interior-threshold question and suggests comparing the LCM and one less. We credit that comparison.

[3] B. Stone, *Saffari–Vaughan's logarithmic-power problem: nonconvergence at every interior threshold and exact Dickman mixture laws*, December 30, 2026, [immutable own prior manuscript](https://github.com/blakestone-x/math/blob/d7fc36466654c396bf38c91424309b5ad13635f2/Number-Theory/SaffariVaughan-ForgottenQuestionsIIQ7-ExactDickmanMixtures-NecessaryThreshold-20261230/manuscript.tex). Its Theorem 1 already establishes both literal 1977 extensions, plus weak subsequential Lebesgue/endpoint mixtures for every \(\gamma\ge1\) with Dickman coefficients \(\rho(\gamma u),\eta(\gamma u)\), using conditional averaging over \(n=L_M k\) and \(n=L_M k-1\) with \(\log k\) of order \(M^\gamma\). Theorem 2 establishes a necessary threshold condition for any nondecreasing unbounded cutoff. The present deterministic theorem does not supersede the absolute distributional or general-cutoff mixture conclusions of [3]. The new contribution is (3)–(4), exact adjacent difference at an arbitrary profinitely divisible numerator independently of averaging, and the endpoint profiles (7).

[4] N. G. de Bruijn, *On the number of positive integers \(\le x\) and free of prime factors \(>y\)*, Indagationes Mathematicae **13** (1951), 50–60. The classical Dickman estimate, including its uniform fixed-compact-parameter form, is already cited and used in [1], Eq. (4.5).

The classical prime number theorem, CRT, harmonic summation and Weyl criterion are standard inputs. The finite-primorial triangular-array condition (10)–(15), rational near-resonance rigidity (17)–(20), and resulting uniform deterministic difference theorem are the mathematical scope of this paper.

Primary actual historical and modern sources were opened, and the full relevant own prior manuscript [3] was read before final scope selection. Fresh WRS (14,045 records), AIRR (5,212 records), native LeftToSolve and primary current searches found no matching exact adjacent deterministic theorem; the broad own search did identify [3], whose earlier all-interior-threshold theorem is now explicitly credited. The previous draft's first-conjecture framing is withdrawn. Independent mathematical cold reviews of the uniform moving-threshold extension by the root, prior lane and physics lane completed without finding a gap. Scoped final prior screening found no matching deterministic uniform adjacent-jump and endpoint-boundary theorem.
