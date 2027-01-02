# The full moving-cutoff crossover for the Erdős–Selfridge density surrogate

Blake Stone — January 2, 2027. Companion to the fixed reciprocal-power cutoff phase theorem.

## Scope

For integer \(k\to\infty\), let \(y=y(k)\ge2\) denote a possibly moving cutoff tending to infinity, and let \(\widehat g(k;y)\) be the inverse ordinary natural density of top indices n for which no prime \(p\le y\) divides \(\binom nk\). In the immediately preceding companion [F] we proved the exact phase law for fixed power cutoffs \(y=k^\alpha\) and every compact positive constant-multiple range \(y=c k^{1/m}\), m an integer. The present result removes the fixed-constant assumption at the integer reciprocal power boundaries and gives the complete leading phase for every moving cutoff of positive finite polynomial exponent. It also gives a sharper large-cutoff formula for every \(y/k\to\infty\), with no upper growth restriction. The quantity remains a periodic density, not the least good binomial index.

For each integer \(m\ge1\), recall from [F]
\[
 C_m(c)=\int_0^1-\log(1-\{c^{-m}t^{-m}\})\,dt
       =\frac1{mc}\int_{c^{-m}}^\infty
           -\log(1-\{v\})v^{-1-1/m}dv.
\]
It is continuous and positive for finite \(c>0\), and extends continuously to \(C_m(0)=1\), \(C_m(+\infty)=0\).

**Theorem 1.** Suppose \(y\to\infty\) and \(\log k/\log y\to\beta\in[1,\infty)\).

(a) If \(\beta\) is not an integer, then
\[
 \log\widehat g(k;y)
       =\bigl(\lfloor\beta\rfloor+o(1)\bigr)y/\log y.
\]
(b) If \(\beta=m\) is an integer, put \(c=y/k^{1/m}\). No convergence assumption is imposed on c. Then
\[
 \boxed{\log\widehat g(k;y)
      =\bigl(m-1+C_m(c)+o(1)\bigr)y/\log y.}
\]
In particular the normalized log tends to m when \(c\to0\) (even arbitrarily slowly) and to m−1 when \(c\to\infty\). When m=1 and \(c\to\infty\) this normalized result is zero and is sharpened by Theorem 2 below.

More precisely the single slow digit at j=m admits the following asymptotic on the large-c side when m≥2:
\[
 \sum_{p\le y}-\log(1-a_{m-1}(k,p)/p)
      \sim B_m \frac{k^{1/m}}{\log(k^{1/m})},\qquad
 B_m=\frac1m\int_0^\infty
                 -\log(1-\{v\})v^{-1-1/m}dv.          \tag{1}
\]
This refinement requires only \(y/k^{1/m}\to\infty\), not the exponent limit hypothesis. B_m is finite and strictly positive.

**Theorem 2.** For arbitrary real cutoffs with \(y/k\to\infty\),
\[
               \log\widehat g(k;y)
                 \sim k\log\!\left(\frac{\log y}{\log k}\right).
                                                               \tag{2}
\]
This includes \(\log k/\log y\to\beta<1\), for example fixed exponents \(y=k^\alpha,\alpha>1\). No upper bound on y/k is required in (2).

Thus every moving cutoff with a finite positive limiting polynomial exponent is included, and moving constant multiples tending to zero or infinity at every reciprocal integral boundary are covered. If the exponent itself has no limit but remains in a fixed compact positive range, the same assertions apply along every convergent subsequence to the corresponding limit. We do not claim comparable formulas for subpolynomial cutoffs where the number of relevant nonleading digits diverges.

## 1. Exact imported reductions

Write \(X=y\), \(L=\log X\) and \(Y=X/L^5\). With \(a_i(k,p)\) the base-p digits of k, [F, §1] gives the exact density and digit formula
\[
 \log\widehat g(k;y)=\sum_{p\le y}\sum_{j\ge1}w_j(p),\qquad
 w_j(p)=-\log(1-a_{j-1}/p),\quad
 a_{j-1}/p=\lfloor p\{k/p^j\}\rfloor/p.              \tag{3}
\]
If \(\log k/\log X\) stays bounded, the total over p≤Y is \(O(Y L)=o(X/L)\) as there are at most \(1+\lfloor\log_p k\rfloor\) nonzero digits and each contributes ≤log p. When \(\log k/\log X\to\beta\in[1,\infty)\), put \(m=\lfloor\beta\rfloor\). For p≥Y, \(k/p^{m+1}\to0\) uniformly, all digits above \(a_m\) vanish, and \(a_m/p\le k/p^{m+1}=o(1)\). Thus levels j≥m+1 contribute \(o(X/L)\).

For each j<β, the uniform positive-gap scalar prime phase lemma [F, Lemma 1], and its singular-digit estimate [F, §3], apply without any change whenever \(k\) lies between \(X^{\beta-\epsilon}\) and \(X^{\beta+\epsilon}\) for a fixed small \(\epsilon>0\), which holds eventually by the exponent limit. On all dyads P≥Y/2 the arguments lie in a fixed exponent range \(P^{j+\epsilon_0}\le k\le P^{\beta_2}\) with \(\epsilon_0>0\). The resulting conclusion is exactly
\[
                  \sum_{p\le X} w_j(p)\sim X/L
                       \qquad(j<\beta).                \tag{4}
\]
The error bounds are uniform because those in [F] depend only on the fixed exponent margins, not on the exact exponent k. This proves Theorem 1(a) and the contribution of the first m−1 levels in (b). Only the critical digit \(j=m\), when \(\beta=m\), remains.

If c stays in any fixed compact positive range, [F, §4] already gives the critical-digit asymptotic \(\sum_{p\le X}w_m(p)=(C_m(c)+o(1))X/L\), uniformly on that range. We now deal separately with each escaping endpoint.

## 2. Slow large amplitude at the c→0 endpoint

Assume \(c\to0\), \(\log k/\log X\to m\). Set \(A=k/X^m=c^{-m}\); then \(A\to\infty\) and \(A=X^{o(1)}\). We need to show the critical digit has mean one on prime bases even when A tends to infinity arbitrarily slowly. The method changes at a fixed logarithmic threshold.

### 2.1. Polylogarithmic amplitudes

Fix \(B=400\). If \(A\le L^B\), the phase \(q(t)=k/t^m\) on \(Y\le t\le X\) has at most \(O_m(L^{B+5m})\) unit bands. Its derivative magnitude is at least \(mA/X\ge m/X\) eventually. Thus exactly the clipping and strong PNT step of [F, §4] works with this larger fixed polylogarithmic band count: use \(\delta=X^{-1/4}\). The set of t in each band with \(1-\{q(t)\}<\delta\) has length \(O(X\delta)\). The omitted singular prime count, multiplied by the actual digit log upper bound O(L), remains \(o(X/L)\) by the same strong PNT \(O(Xe^{-b\sqrt L})\) per band. The clipped function has supremum O(L) and variation \(O_m(L^{B+5m+1})\), also negligible against this PNT error. Rounding by (3) contributes at most \(1/(Y\delta)=o(1)\) per nonsingular prime.

The continuous integral can be unclipped on each band using \(|dt/dq|\le X/(mA)\le X/m\) and \(\int_0^1[-\log(1-s)+\log\max(1-s,\delta)]ds=\delta\). Thus we obtain
\[
  \sum_{Y<p\le X}w_m(p)=
    \int_Y^X\frac{-\log(1-\{k/t^m\})}{\log t}\,dt+o(X/L).
\]
Replacing \(\log t\) by L costs a relative \(O(\log L/L)\); the normalized integral is bounded uniformly even when A varies, since \(C_m(A^{-1/m})\to1\). The omitted small t part in the resulting normalized integral is also uniform: with \(F(v)=-\log(1-\{v\})\), \(\int_R^\infty F(v)v^{-1-1/m}dv\ll_m R^{-1/m}\) for R≥2 by unit bands. After \(u=t/X\), the omitted \(0<u<Y/X=L^{-5}\) contributes at most
\[
 \frac{A^{1/m}}{m}\int_{A L^{5m}}^\infty
                F(v)v^{-1-1/m}\,dv=O_m(L^{-5}).
\]
Consequently the critical contribution is \((C_m(c)+o(1))X/L\sim X/L\). This covers even amplitudes A growing more slowly than any specified rate.

### 2.2. Subpower amplitudes above a large log threshold

Suppose now \(A>L^{400}\) and \(A=X^{o(1)}\). The power-saving high-derivative estimate in [F] cannot simply be applied with its positive exponent gap tending to zero. Instead we use the classical second-derivative estimate for ordinary exponential sums and polylogarithmic divisor bounds in the Vaughan Type II sum. We give the details to ensure no losses of \(X^\epsilon\) swallow subpower savings.

Split p≥Y into dyads \([P,2P]\) as in [F]. For each \(P\gg X/L^5\) write \(\ell=\log P\). Then \(A_P=k/P^m\ge A\) if \(P\le X\), and \(A_P=P^{o(1)}\) uniformly over all these dyads; also \(A_P>\ell^{400}\). Fix any nonzero integer \(h\) with \(|h|\le \ell^{20}\), and consider the phase \(f(t)=hk/t^m\) on one dyad. The amplitude \(M_0=|h|A_P\) satisfies
\[
        M_0>\ell^{400},\qquad M_0=P^{o(1)}
                                                        \tag{5}
\]
uniformly in the dyads and h. We prove uniformly for every subinterval \(I\subset[P,2P]\) the prime sum bound
\[
              \sum_{p\in I}e(hk/p^m)\ll_m P/\ell^{35}.   \tag{6}
\]
Constants can be taken independent of the sequences A because all sufficiently large P are eventually in the fixed upper-amplitude range \(M_0\le P^{1/100}\), which suffices below.

The standard van der Corput second-derivative estimate [V] states that if a real twice differentiable g on an interval of length T has
\(\lambda\le |g''|\le C\lambda\) for fixed C, then
\[
           \left|\sum_{v\in I_T\cap\mathbb Z}e(g(v))\right|
                        \ll_C T\sqrt\lambda+\lambda^{-1/2}+1.
                                                        \tag{7}
\]
The sign condition follows from continuity and positive lower magnitude. On a dyadic natural variable scale N, if \(|g''|\asymp_m M_1/N^2\), the bound (7), with T≤O(N), is \(O_m(\sqrt{M_1}+N/\sqrt{M_1}+1)\), uniformly over all subintervals. We use it only when \(M_1\ge\ell^{200}\) and \(M_1\le C_m P^{1/100}\), and N≫P^{1/20}. Then
\[
       \sqrt{M_1}+1=O_m(N P^{-1/30}),\qquad
       N/\sqrt{M_1}\le N\ell^{-100},
\]
so the uniform inner bound is \(O_m(N\ell^{-100})\) (enlarge the constant and take P sufficiently large). This argument does not require a lower bound on the length of the particular subinterval.

Take \(U=V=\lfloor P^{1/20}\rfloor\) in the exact Vaughan identity from [F, §2]. The Type I range has \(a\le UV\), \(N=P/a\gg P^{9/10}\), phase \(g(v)=hk/(av)^m\). Its second derivative has magnitude comparable to \(M_0/N^2\) by elementary differentiation and \(av\asymp P\). Using (5), (7) supplies the stated inner bound uniformly on all intervals. Summing the Type I \(\mu_{\le U}*\log\) and grouped \(\mu_{\le U}*1*\Lambda_{\le V}\) terms, with partial summation and coefficients bounded by \(\log a\) for the latter, gives \(O_m(P\ell^{-98})\), as in [F].

For Type II, let \(a\asymp M,v\asymp N\) be dyads with MN≍P and each scale ≫P^{1/20}. Write coefficients \(c_a=(\mu_{>U}*1)(a)\) and \(d_v=\Lambda_{>V}(v)\), with \(|c_a|\le\tau(a)\), \(|d_v|\ll\ell\). The shifted inner phase has second derivative magnitude
\[
 \left|\left(hk(a_1^{-m}-a_2^{-m})v^{-m}\right)''\right|
       \asymp_m \frac{M_0 |a_1-a_2|/M}{N^2},
\]
since distinct a's on the same dyad obey the mean value comparison exactly as in [F]. Good pairs satisfy \(|a_1-a_2|\ge M\ell^{-200}\). For them the amplitude is \(M_1=M_0|a_1-a_2|/M>\ell^{200}\) by (5), and is at most a constant times \(P^{1/100}\). Thus (7) gives \(O_m(N\ell^{-100})\) uniformly on every induced intersection interval \(a_i v\in I\). All other pairs, including diagonal pairs, use only the trivial O(N) inner bound.

We must sum coefficients without power losses. The elementary pointwise inequality \(\tau(a)^2\le\tau_4(a)\) is multiplicative: at prime power \(p^r\), \((r+1)^2\le\binom{r+3}{3}\), equivalent for r≥0 to \((r+3)(r+2)\ge6(r+1)\), or \(r(r-1)\ge0\). Moreover
\[
 \sum_{a\le T}\tau_4(a)
  =\#\{a_1a_2a_3a_4\le T\}
  \le T\left(\sum_{d\le T}1/d\right)^3
  \ll T(1+\log T)^3.
\]
Consequently \(\sum_{a\asymp M}|c_a|^2\ll M\ell^3\), and Cauchy yields \((\sum|c_a|)^2\ll M^2\ell^3\). For bad pairs, split by the integer difference d with \(|d|<M\ell^{-200}\). For each such d, the same bound and Cauchy give \(\sum_a|c_a c_{a+d}|\ll M\ell^3\), interpreting coefficients outside the dyad as zero. Therefore the bad-pair weight is at most \(O(M(M\ell^{-200}+1)\ell^3)\).

For the bilinear sum S on this dyad, Cauchy in v and the preceding inner bounds now give
\[
 |S|^2\ll_m N\ell^2
 \left[N M(M\ell^{-200}+1)\ell^3+
             N\ell^{-100}M^2\ell^3\right]
       \ll_m P^2\ell^{-95},
\]
as \(M\gg P^{1/20}\) absorbs each fixed log power. This proves \(S\ll_m P\ell^{-47}\) after weakening the half exponent. There are \(O(\ell^2)\) dyadic pairs, so the Type II contribution is \(O_m(P\ell^{-45})\). The first Vaughan term vanishes on I. We have proved a \(\Lambda\)-weighted sum bound \(O_m(P\ell^{-45})\) uniformly over every subinterval I and the frequencies under (5). Proper prime powers contribute \(O(P^{1/2}\ell^2)\), which is smaller. Partial summation of \(1/\log p\) supplies (6), with room in the exponent.

### 2.3. Transfer to the singular digit log

The scalar Erdős–Turán inequality applied to (6) with cutoff \(H=\lfloor\ell^{20}\rfloor\) gives uniformly in intervals I⊂[P,2P] and J⊂[0,1)
\[
 \#\{p\in I:\{k/p^m\}\in J\}
     =|J|\#\{p\in I\}+O_m(P/\ell^{20}),
\]
using the PNT upper bound for the first \(1/H\) term and \(\log H=O(\log\ell)\) for the second. Precisely the clipped singular transfer in [F, §3] now works with \(\delta=\ell^{-4}\), as follows. The clipped function has mean \(1-\delta\) and variation O(logℓ); discrepancy thus costs \(O(P\log\ell/\ell^{20})=o(P/\ell)\). On the nonsingular region the digit rounding error from (3) is at most \(1/(P\delta)\) per prime. On the remaining interval of length \(\delta\) the prime count is \(O(\delta P/\ell+P/\ell^{20})\); the actual digit log is at most \(\log(2P)=O(\ell)\), so that part also costs only \(O(P/\ell^4)=o(P/\ell)\). Hence each dyad has digit sum \(\#\{p\in I\}+O_m(P/\ell^3)\), uniformly after weakening estimates. Summing these dyads geometrically and omitting p≤Y as in §1 gives \(\sum_{p\le X}w_m(p)\sim X/L\). This proves the c→0 endpoint simultaneously in both amplitude regimes; since \(C_m(c)\to1\), it is exactly the stated crossover formula.

## 3. The c→∞ endpoint and unbounded cutoffs

Fix integer m≥2 and set \(Z=k^{1/m}\). Suppose \(X/Z=c\to\infty\). Fix \(c_0\ge2\). On the range p≤c_0 Z the slow digit formula from [F] at that fixed cutoff implies
\[
 \sum_{p\le c_0 Z} w_m(p)
    =(c_0 C_m(c_0)+o(1))Z/\log Z.
\]
For p>c_0Z one has \(a_{m-1}/p\le k/p^m\le c_0^{-m}\le1/2\), and therefore \(w_m(p)\le2k/p^m\). By ordinary PNT upper bounds and partial summation,
\[
 \sum_{p>c_0Z}w_m(p)
       \ll_m k(c_0Z)^{1-m}/\log(c_0Z)
       \ll_m c_0^{1-m}Z/\log Z.
\]
This upper bound includes every p, not only p≤X, and so covers any escaping cutoff. By the formula for \(C_m(c_0)\), \(c_0 C_m(c_0)\to B_m\) as \(c_0\to\infty\), with the defining integral finite at zero because \(F(v)\le2v\) for small v and m>1. Since X/Z→∞, every fixed cutoff c_0Z is eventually included. Upper and lower bounds followed by \(c_0\to\infty\) prove (1). In particular the critical digit normalized by X/log X tends to zero when \(\log k/\log X\to m\), proving Theorem 1(b) endpoint for m≥2.

For m=1 use the full exact product for p>k. There the only nonzero digit is \(a_0=k\). Split the sum at 2k. By [F] at cutoff \(y=2k\), \(\log\widehat g(k;2k)=O(k/\log k)\). On p>2k,
\[
 -\log(1-k/p)=k/p+O(k^2/p^2),
\]
with absolute constant, and PNT summation gives \(\sum_{p>2k}p^{-2}\ll 1/(k\log k)\). Thus for every y≥2k,
\[
 \log\widehat g(k;y)=k\sum_{2k<p\le y}1/p+O(k/\log k).
\]
The strong PNT by ordinary partial summation gives the standard Mertens-prime estimate with error \(O(e^{-b'\sqrt{\log k}})\) in the difference from \(\log\log y-\log\log(2k)\), uniformly in y≥2k (reduce b' if necessary and integrate the tail). Replacing 2k by k in the logarithmic expression costs \(O(1/\log k)\), so we have the absolute uniform estimate
\[
 \log\widehat g(k;y)
   = k\log(\log y/\log k)+O(k/\log k).
\]
If y/k→∞ then \(\log k\,\log(\log y/\log k)\to\infty\): with \(s=\log(y/k)\to\infty\), use \(\log(1+s/\log k)\ge s/(2\log k)\) when \(s\le\log k\), and ≥log2 otherwise. This proves the relative asymptotic (2). If \(\log k/\log X\to1\) and X/k→∞, its normalized value is \(O(\log(X/k)/(X/k))\to0\) by \(\log(1+s/\log k)\le s/\log k\) and \(\log X/\log k\to1\). Theorem 1(b) is thus also proved at the m=1 escaping endpoint.

Finally, for arbitrary moving c in the critical case, every subsequence admits a further subsequence on which c tends to a limit in the compactification \([0,\infty]\). Finite positive limits are covered by the compact-uniform parent theorem [F]; zero and infinity by §§2–3 here. On each such subsequence the critical normalized error relative to \(C_m(c)\) tends to zero, using its endpoint limits. The usual subsequence contradiction proves the formula for the original unrestricted moving sequence. This completes both theorems.

## Prior, exact dependencies and scope

[F] *Prime-cutoff phase transitions for the exact Erdős–Selfridge density surrogate*, January 2, 2027, same publication batch; relative immutable-batch source ../EcklundErdosSelfridge-SorensonWebster-BinomialSmallPrimeCutoffDensity-ReciprocalPowerPhaseTransitions-1095-20270102/proof.md . It imports the exact local product from Sorenson–Sorenson–Webster and establishes positive-fixed-gap prime phase estimate using Vaughan–Heath-Brown, logarithmic singular clipping, and the fixed c integral. We explicitly use these results for noncritical levels and finite c ranges and do not repeat any novelty claim there.

[E] The all-logarithmic-order expansion for the original inverse density at y=k, immutable main e959c5eba2f4885c2d358b7b4e8542a799e583b1, https://raw.githubusercontent.com/blakestone-x/math/e959c5eba2f4885c2d358b7b4e8542a799e583b1/Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialGoodPrimeFactors-ExactDensitySurrogateAllLogOrders-1095-20270102/proof.md . The exact surrogate and its distinction from the deterministic least index are already explicit in that proof, and the earlier Kummer density of Lukes–Scheidler–Williams and Sorenson–Sorenson–Webster is credited there.

[V] S. W. Graham and G. Kolesnik, *Van der Corput's Method of Exponential Sums*, Cambridge University Press 1991, Theorem 2.2, actual publisher excerpt p.8 https://assets.cambridge.org/97805213/39278/excerpt/9780521339278_excerpt.pdf#page=8 , DOI 10.1017/CBO9780511661976. The primary statement was directly checked: with derivative lower λ and upper αλ, it gives the upper bound α|I|√λ+λ^−1/2, exactly (7) up to harmless endpoint adjustment. We only use it with fixed comparability constants and twice differentiable inverse-power phases. The standard Vaughan identity and Erdős–Turán inequality are exactly the forms already checked in [F]. No new general second-derivative theorem is asserted.

The new contribution is the full moving polynomial cutoff phase at reciprocal integral boundaries including arbitrarily slow escape, the separate explicit saturated slow-digit constant for m≥2, and the completely unrestricted large-cutoff formula. The log-slow prime phase proof avoids any assumption of fixed exponent gap and explicitly retains enough logarithmic saving despite coefficient weights and changing subpower amplitude. There is no first minimum bound, deterministic density-to-first-hit passage, or growing digit-depth claim.

Current prior and independent audit receipts pending.
**Current and historical scope:** Erdős, Lacampagne and Selfridge, *Prime factors of binomial coefficients and related problems*, Acta Arithmetica 49 (1988), 507–523, DOI 10.4064/aa-49-5-507-523, actual indexed PDF https://matwbn.icm.edu.pl/ksiazki/aa/aa49/aa4955.pdf#page=9 explicitly notes that the fixed-k density of good binomial coefficients is easy to compute. This earlier observation is also credited, not claimed new by [E] or [F]. Focused current moving-cutoff searches returned this original work, the 1997/2020 density papers, and adjacent arXiv:2606.08216 (Erdős #684, small-prime-part density-one normal order/Gaussian fluctuations, not prime-free CRT inverse density). No exact moving-cutoff crossover found. Full live WRS 14,045/AIRR 5,353 at 05:59 UTC was screened with binomial cutoff/density and Erdős–Selfridge/Sorenson-Webster aliases; no exact related theorem. Independent comb and discovery cold HARD on exact 18,745-byte mathematical draft, both reconstructed subpower second derivative and log-only coefficient losses, all critical band/rounding tails, saturation and uniform above-k mean; no gap.
**Director cold HARD on entire 18,745-byte mathematical version**, including log-only weighted Type II close-pair bounds, classical second derivative at subpower scales, singular clipping and PNT band estimates, slow saturated endpoint, unrestricted above-k Mertens tail and subsequence argument. Earlier historical source and fixed-cutoff same-batch pin added editorially; no mathematical changes. Final frozen January 2, 2027, 06:05 UTC. Exact density surrogate only.
