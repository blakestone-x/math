# Prime-cutoff phase transitions for the exact Erdős–Selfridge density surrogate

Blake Stone — January 2, 2027.

## Scope and statement

For fixed positive integer \(k\) and real cutoff \(y\ge2\), let \(D(k,y)\) denote the ordinary natural density, in the top index \(n\ge k\), of the integers for which no prime \(p\le y\) divides \(\binom nk\). Write \(\widehat g(k;y)=D(k,y)^{-1}\). This is a periodic density surrogate, not the first such index. At \(y=k\) it is exactly the surrogate \(\widehat g(k)\) of Sorenson–Sorenson–Webster [SSW], whose all-logarithmic-order expansion we established in [E]. We determine the leading asymptotic at every fixed power cutoff and the entire constant-multiple transition scale at each reciprocal integral power. No claim about the deterministic first index, or its conjectural relation to its density surrogate, is made.

Define
\[
 F(t)=-\log(1-\{t\}),\qquad
 C_m(c)=\int_0^1 F(c^{-m}u^{-m})\,du
       =\frac1{mc}\int_{c^{-m}}^\infty
                F(t)t^{-1-1/m}\,dt,\quad m\ge1,\ c>0.
\]
(The values at integral t are zero.) The integral is finite and continuous in \(c>0\).

**Theorem.** As \(k\to\infty\) through all positive integers:

1. For every fixed \(0<\alpha<1\) such that \(1/\alpha\) is not an integer, with \(m=\lfloor1/\alpha\rfloor\) and \(y=k^\alpha\),
\[
                  \log\widehat g(k;y)\sim m\,\frac{y}{\log y}.
\]
2. For every fixed integer \(m\ge1\) and fixed \(c>0\), with \(y=c k^{1/m}\),
\[
 \log\widehat g(k;y)
          =\bigl(m-1+C_m(c)+o(1)\bigr)\frac{y}{\log y}.
\]
The error in (2) is uniform on compact positive ranges of \(c\). The case \(m=c=1\) gives the leading constant \(C_1(1)\) of [E] (not a new proof priority for that parent result). Moreover
\[
       \lim_{c\downarrow0}C_m(c)=1,\qquad
       \lim_{c\uparrow\infty}C_m(c)=0.
\]
Thus the normalized logarithmic density has genuine reciprocal-power phase transitions: the constant-multiple crossover joins the adjacent integer constants without claiming convergence uniform over unbounded moving c.

## 1. Exact local density and useful cutoffs

Write the digits of k in base p as \(a_i=a_i(k,p)\) for \(i\ge0\), with zero digits beyond its expansion. Lucas's theorem, equivalently the no-borrow condition of Kummer's theorem, says \(p\nmid\binom nk\) exactly when every corresponding digit of n is at least \(a_i\). Modulo \(p^{1+\lfloor\log_p k\rfloor}\), the fraction of allowed residues is therefore \(\prod_{i\ge0}(1-a_i/p)\). The CRT gives the exact positive density
\[
 D(k,y)=\prod_{p\le y}\prod_{i\ge0}(1-a_i/p),\qquad
 \log\widehat g(k;y)=\sum_{p\le y}\sum_{i\ge0}
                      -\log(1-a_i/p).                 \tag{1}
\]
This also covers primes p>k: their only possibly nonzero digit is \(a_0=k\). It is the same finite-product mechanism used by [SSW], not a new CRT assertion. Furthermore
\[
        a_{j-1}/p=\lfloor p\{k/p^j\}\rfloor/p
        \qquad(j\ge1).                               \tag{2}
\]
Indeed the integer part of \(k/p^{j-1}\), reduced modulo p, is \(a_{j-1}\); dividing the remaining fractional part by p proves (2).

In every regime of the theorem write \(X=y\) and \(L=\log X\). There is a fixed exponent \(\beta>0\) with k between fixed positive multiples of \(X^\beta\): \(\beta=1/\alpha\) in (1) and \(\beta=m\) in (2). Hence \(\log k=O_\beta(L)\). Set \(Y=X/L^5\). Each individual digit contributes between zero and \(\log p\), and the total for one p is at most \((1+\lfloor\log_p k\rfloor)\log p\le\log k+\log p=O_\beta(L)\). Consequently the total contribution from p≤Y is \(O_\beta(Y L)=o(X/L)\), even counting integers in place of primes.

For p≥Y, the levels j≥m+1 have total contribution negligible in either regime. More precisely, for \(\beta<m+1\), \(k/p^{m+1}\le O(X^{\beta-m-1}L^{5(m+1)})=o(1)\). For all such p and sufficiently large X, p^{m+1}>k, so all digits above \(a_m\) are zero, and \(a_m/p\le k/p^{m+1}=o(1)\), uniformly. Its contribution is \(o(1)\) per prime. If \(\beta=m\) the same estimates hold uniformly for compact ranges of c. Thus only j=1,...,m contribute to the leading term, up to \(o(X/L)\).

## 2. Uniform scalar reciprocal-power prime phases

We give the necessary cancellation argument, including the small positive nonintegral exponent margin. It is a slight extension of the Vaughan–Heath-Brown mechanism in [P], which assumed a fixed positive integer gap between the product scale exponent and the inverse-power index; here we allow any fixed positive gap and discard close Type II pairs. No assumption about the prime phases is needed.

**Lemma 1.** Fix a positive integer j and compact exponent bounds \(j+\epsilon_0\le\beta_1\le\beta_2<\infty\), where \(\epsilon_0>0\). If \(P^{\beta_1}\le K\le P^{\beta_2}\), there exists \(\eta>0\), depending only on these fixed bounds and j, such that uniformly over nonzero integers \(h\) with \(|h|\le P^\eta\) and every interval \(I\subset[P,2P]\),
\[
 \sum_{p\in I,\ p\ {\rm prime}} e(h K/p^j)
                         \ll P^{1-\eta}/\log P,        \tag{3}
\]
after decreasing \(\eta\) if necessary. Here \(e(t)=\exp(2\pi i t)\).

Proof. We use Heath-Brown [HB, Theorem 1, arXiv:1601.04493v3, p.3], in precisely the form reproduced and checked in [P]. For fixed integer s≥3, if the s-th derivative of a real phase g has constant sign and magnitude between \(\lambda\) and a fixed multiple of \(\lambda\) on an interval of length T, then for every fixed \(\varepsilon>0\)
\[
 \sum_{v\in I_T\cap\mathbb Z} e(g(v))
 \ll T^{1+\varepsilon}
  \left(\lambda^{1/[s(s-1)]}
       +T^{-1/[s(s-1)]}
       +(T^s\lambda)^{-2/[s^2(s-1)]}\right).           \tag{4}
\]
Choose \(u=\min(1/20,\epsilon_0/8)>0\), \(U=V=\lfloor P^u\rfloor\), and a fixed s so large that \(us>\beta_2+3\). Initially allow \(1\le |h|\le P^u\). On a variable scale \(N\gg P^u\) and \(N\ll P\), suppose the derivative magnitude is comparable to \(A/N^s\), with \(P^u\ll A\ll P^{\beta_2+1}\). Then \(\lambda\ll P^{-1}\). For \(T\ge NP^{-u/(8s)}\), both \(T\) and \(T^s\lambda\) are at least fixed positive powers of P (the latter \(\gg P^{7u/8}\)); choose the fixed \(\varepsilon\) in (4) sufficiently small. It follows that such a sum is \(O(T P^{-\xi})\) for some fixed \(\xi>0\), uniform in the amplitude A in that range. For shorter T, the trivial bound \(O(NP^{-u/(8s)}+1)\) suffices. Thus in both cases every subinterval on the scale N has sum \(O(NP^{-\xi_1})\) for some fixed \(\xi_1>0\).

For a Type I inner sum with the outer variable \(a\le UV\), \(N=P/a\), the phase is \(hK/(av)^j\). Its s-th derivative has constant sign and magnitude comparable to \((|h|K/P^j)/N^s\), with constants depending only on j,s on the fixed comparable interval. Here the amplitude is between \(P^{\epsilon_0}\) and \(P^{\beta_2+u}\), and \(N\gg P^{1-2u}\). The uniform inner bound just proved applies.

For Type II, dyadically split the two variables \(a\asymp M,v\asymp N\) with \(a>U,v>V\) and \(MN\asymp P\). Both M,N are \(\gg P^u\) and \(\ll P^{1-u}\). For the Cauchy-expanded phase
\[
  g(v)=hK(a_1^{-j}-a_2^{-j})v^{-j}
\]
its derivative magnitude, for distinct same-dyad \(a_1,a_2\), is comparable to \(A/N^s\), with
\[
             A=\frac{|h|K}{P^j}\frac{|a_1-a_2|}{M}.
\]
Indeed the mean value theorem gives \(|a_1^{-j}-a_2^{-j}|\asymp_j |a_1-a_2|M^{-j-1}\). Diagonal pairs and close pairs \(|a_1-a_2|<MP^{-2u}\) number \(O(M+M^2P^{-2u})\). On all other pairs the amplitude is \(\gg P^{\epsilon_0-2u}\gg P^u\), and \(A\ll P^{\beta_2+u}\). The derivative estimate thus applies to all subintervals induced by the intersection \(a_i v\in I\) on these good pairs. Close pairs are handled by the trivial inner length O(N), not by claiming their phase has large amplitude.

For completeness the standard Vaughan decomposition is
\[
 \Lambda=\Lambda_{\le V}+\mu_{\le U}*\log
       -\mu_{\le U}*1*\Lambda_{\le V}
       +\mu_{>U}*1*\Lambda_{>V}.
\]
It follows from \(\Lambda=\mu*\log\), \(\log=1*\Lambda\), and \(\mu*1=\mathbf1_{\{1\}}\); * is Dirichlet convolution. The first term vanishes on I. The second and third terms are Type I, using the preceding uniform prefix bound and partial summation for \(\log v\); grouping \(\mu_{\le U}\) and \(\Lambda_{\le V}\) into a≤UV gives coefficient bounded by \(\sum_{d\mid a}\Lambda(d)=\log a\). Summing the Type I bounds over a with harmonic weights thus costs \(O(P^{1-\xi_1}(\log P)^2)\).

For the last term the outer coefficient in a is bounded by \(\tau(a)\), because it is \(\mu_{>U}*1\); the other coefficient is bounded by \(\log v\). Standard elementary divisor bounds give \(\tau(a)\ll_\varepsilon P^\varepsilon\) for any fixed \(\varepsilon>0\). On a dyadic pair the Cauchy inequality in v bounds the square of the bilinear sum by
\[
 \ll N(\log P)^2 P^{2\varepsilon}
 \left[N(M+M^2P^{-2u})+ NM^2P^{-\xi_1}\right].
\]
Here each inner interval is exactly the intersection of the dyadic and both product ranges, as required above. Since M≫P^u and MN≍P, this saves a fixed power over \(P^2\) after choosing \(\varepsilon\) small, and there are only \(O((\log P)^2)\) dyadic pairs. Hence the \(\Lambda\)-weighted sum is \(O(P^{1-\xi_2})\) for fixed \(\xi_2>0\), uniformly over all relevant h,K and I. Proper prime powers contribute \(O(P^{1/2}(\log P)^2)\); remove them and use partial summation of \(1/\log p\) and the same uniform prefix bound. Decreasing the saving exponent and the initial h range to a common \(\eta>0\) proves (3). \(\square\)

A consequence of the Erdős–Turán inequality, using harmonics up to \(\lfloor P^\eta\rfloor\) in (3), is the absolute discrepancy bound
\[
 \#\{p\in I:\{K/p^j\}\in J\}
  =|J|\#\{p\in I\}+O(P^{1-\eta'}/\log P)               \tag{5}
\]
for every interval \(J\subset[0,1)\) and fixed smaller \(\eta'>0\). Indeed the discrepancy is at most a constant times \(\#\{p\in I\}/H+\sum_{h\le H}h^{-1}|\sum_{p\in I}e(hK/p^j)|\); use the PNT upper bound \(O(P/\log P)\) and absorb a logarithm by reducing \(\eta'\). Endpoint choices cause no difficulty since singletons themselves are bounded by taking intervals of arbitrarily small length in the discrepancy estimate (or the endpoint convention of Erdős–Turán).

## 3. Singular digit log under an oscillatory phase

Fix j with j<β. On the cutoff p≥Y, split the range into \(O(\log\log X)\) dyadic intervals in \([P,2P]\), with \(P\asymp X/L^5\) or larger (intersect a last dyad with the cutoff as necessary). Uniformly for these P and k between fixed multiples of \(X^\beta\), we have \(P^{j+\epsilon_0}\le k\le P^{\beta_2}\) for fixed \(\epsilon_0>0,\beta_2\), for example \(\epsilon_0=(\beta-j)/2\) and any fixed \(\beta_2>\beta\), when X is sufficiently large. Thus Lemma 1 and (5) apply uniformly across the dyads.

On each such dyad, let \(\delta=P^{-\eta'/4}\), decreasing \(\eta'\) to be below 1 if necessary, and put \(F_\delta(x)=-\log\max(1-x,\delta)\) for \(0\le x<1\). This clipped function has total variation at most \(|\log\delta|=O(\log P)\). The discrepancy bound (5) gives, by the one-dimensional integration-by-parts or layer-cake formula for this increasing bounded function,
\[
 \sum_{p\in I} F_\delta(\{k/p^j\})
    = \#\{p\in I\}\int_0^1F_\delta(x)\,dx
                 +O(P^{1-\eta'}).
\]
The integral equals \(1-\delta\), by elementary integration. On the nonsingular region \(1-\{k/p^j\}\ge\delta\), (2) differs in its argument from that fractional part by at most 1/p≤1/P. The corresponding actual digit log differs from \(F_\delta\) by at most \(1/(P\delta)\), since the derivative of \(-\log(1-x)\) is at most \(1/\delta\) between these two arguments. On the remaining region both digit log and clipped log are \(O(\log P)\) (the digit denominator is at least 1/p), and (5) bounds its prime count by \(O((\delta+P^{-\eta'})P/\log P)\). Thus on every dyadic interval I, the actual digit log sum is
\[
 \sum_{p\in I}-\log(1-a_{j-1}/p)
             =\#\{p\in I\}+O(P^{1-\eta_3})
\]
for some fixed positive \(\eta_3\), after reducing the power to absorb logs. Summing dyads produces \(o(X/\log X)\) error. The omitted p≤Y contribution is already bounded in §1. Consequently every fixed oscillatory level j<β contributes
\[
                  (1+o(1))\,X/\log X.                \tag{6}
\]
Uniformity on compact c ranges follows from the common exponent bounds; no shrinking fractional-part interval is handled solely by qualitative equidistribution.

This proves assertion (1), where j=1,...,m are all strictly less than β=1/α. In assertion (2), the first m−1 digit levels are covered by (6). It remains to compute the slow critical level j=m.

## 4. The critical level at a constant-multiple cutoff

Here k=(X/c)^m. For real \(t\in[Y,X]\) write \(q(t)=k/t^m\), and \(f(t)=F(q(t))\). Its number of unit phase bands is \(O_c(L^{5m})\) on this range. The continuous function q is decreasing and its derivative satisfies
\[
     |q'(t)|=m k/t^{m+1}\ge m c^{-m}/X,
\]
uniformly for c in a compact positive range. Let \(\delta=X^{-1/4}\). The subset in each band with \(1-\{q(t)\}<\delta\) is an interval of length \(O_c(X\delta)\) (up to clipping by the global endpoints), and its union \(E_\delta\) is the union of \(O_c(L^{5m})\) intervals. Its prime count is therefore \(O_c(L^{5m}(X\delta/L + X e^{-b\sqrt L}))\), by the classical strong PNT \(\pi(t)=\operatorname{Li}(t)+O(t e^{-b\sqrt{\log t}})\), uniformly for t≥Y after reducing b. Endpoints contribute at most \(O_c(L^{5m})\); all estimates remain uniform on compact c. Both the actual digit log and the clipped comparison \(F_\delta(\{q(t)\})\) at primes are at most \(O(L)\), giving negligible aggregate error on \(E_\delta\). On its complement the rounded digit from (2) differs from the clipped log by at most \(1/(Y\delta)=o(1)\). Hence
\[
 \sum_{Y<p\le X}-\log(1-a_{m-1}/p)
     =\sum_{Y<p\le X} F_\delta(\{q(p)\})+o(X/L).        \tag{7}
\]

The clipped function \(t\mapsto F_\delta(\{q(t)\})\) has supremum \(O(L)\) and total variation \(O_c(L^{5m+1})\): on each band the monotonicity gives variation ≤|\logδ| and at band boundaries there is at most one jump of that same magnitude. PNT partial summation in Stieltjes form (or band-by-band Abel summation) therefore gives
\[
 \sum_{Y<p\le X} F_\delta(\{q(p)\})
   =\int_Y^X \frac{F_\delta(\{q(t)\})}{\log t}\,dt+o(X/L).
\]
The integral can be unclipped with error \(o(X/L)\). Indeed change variables \(v=q(t)\) in each band, where \(|dt/dv|\le C_c X\); the integral in v of \(F(v)-F_\delta(\{v\})\) over a complete band equals \(\delta\), and over any subinterval is at most \(\delta\). There are only \(O_c(L^{5m})\) bands, and \(\log t\gg L\). This also furnishes a direct integrable bound despite the unbounded logarithmic singularities at one side of the seams. Thus (7) equals
\[
 \int_Y^X\frac{F(k/t^m)}{\log t}\,dt+o(X/L).
\]
On this range \(1/\log t=(1+O(\log L/L))/L\). The nonnegative function has normalized integral at most
\(\int_0^1 F(c^{-m}u^{-m})\,du=C_m(c)\), bounded on compact c by the integral formula below. Upon t=Xu the omitted \(u\le Y/X=L^{-5}\) gives \(o(1)\) in this normalized integral, uniformly for compact c: for any \(R\ge2\), summing the unit bands where \(\int_j^{j+1}F(v)dv=1\) shows
\[
   \int_R^\infty F(v)v^{-1-1/m}dv=O_m(R^{-1/m}).
\]
This controls the omitted tail exactly. We conclude that the critical digit level contributes \((C_m(c)+o(1))X/L\), proving (2).

The displayed integral defining C_m follows by the substitution \(v=c^{-m}u^{-m}\); the same summable band estimate proves convergence and continuity in c, since changing the finite lower endpoint changes the integral of a locally integrable function continuously. For \(c\downarrow0\), put \(R=c^{-m}\to\infty\). Unit-period averaging with mean one gives
\[
  \int_R^\infty F(v)v^{-1-1/m}dv
                    \sim m R^{-1/m}.
\]
To see this explicitly, the primitive of \(F(v)-1\) is bounded by its integral absolute value over a period, and partial summation against the decreasing weight bounds the discrepancy integral by \(O(R^{-1-1/m})\). Hence \(C_m(c)\to1\). For \(c\uparrow\infty\) the lower endpoint R tends to zero; on \(0<v<1/2\) we have \(F(v)\le2v\). For m>1 the resulting integrand is \(O(v^{-1/m})\) and integrable at zero, so \(C_m(c)=O_m(1/c)\to0\); for m=1 the integral is \(O(1+|\log R|)\), giving \(O((1+\log c)/c)\to0\). These are exact endpoint limits of the crossover function, not a theorem on arbitrary moving c.

## 5. Prior scope and dependencies

[SSW] Brianna Sorenson, Jonathan Sorenson and Jonathan Webster, *An algorithm and estimates for the Erdős–Selfridge function*, Proceedings of the Fourteenth Algorithmic Number Theory Symposium (ANTS-XIV), Open Book Series 4 (2020), 371–385, DOI 10.2140/obs.2020.4.371, actual https://msp.org/obs/2020/4-1/obs-v4-n1-p23-s.pdf . Their Kummer congruence product, Theorem 5.2 density and Theorem 6.1 order bounds at y=k are credited. See [E] for the exact parent bibliography and leading constant proof. Their uniform distribution heuristic concerns the first good index; this paper does not claim it.

[E] *Exact all-logarithmic-order expansion for the Erdős–Selfridge inverse density surrogate*, January 2, 2027, published immutable main e959c5eba2f4885c2d358b7b4e8542a799e583b1, https://raw.githubusercontent.com/blakestone-x/math/e959c5eba2f4885c2d358b7b4e8542a799e583b1/Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialGoodPrimeFactors-ExactDensitySurrogateAllLogOrders-1095-20270102/proof.md . This establishes the leading constant and all fixed log orders at y=k.

[P] *The full first minimizing-column law for comparable prime products of every fixed arity*, published main a726c7ff0f9675ef9e0d44cad6ccc02e34d19781, https://raw.githubusercontent.com/blakestone-x/math/a726c7ff0f9675ef9e0d44cad6ccc02e34d19781/Number-Theory/ErdosSzekeresOnishiDavisCuiYang-BinomialGCD-AllFixedComparablePrimeArity-ExactFirstMinimizingColumnLaw-NonlinearPrimePhases-700-20270102/proof.md . Section 2 proves the Vaughan–Heath-Brown inverse-power prime estimate at a fixed positive integral exponent gap; the present extension to any strictly positive fixed gap handles close Type II pairs separately and uses only scalar phases.

[HB] D. R. Heath-Brown, *A new k-th derivative estimate for exponential sums*, arXiv:1601.04493v3, Theorem 1 printed p.3, https://arxiv.org/pdf/1601.04493v3 . The precise bound is equation (4); it was directly read and independently checked during the parent audit [P].

No first local density formula, first general prime exponential sum technique, or deterministic minimum bound is claimed. The contribution is the explicit cutoff phase law and critical constant-multiple crossover, with rigorous singular digit-log transfer rather than treating the prime bases as independent or assuming the uniform-distribution heuristic. Fresh current and independent audit receipts pending.
**Current source and prior-art gate, January 2, 2027:** live full-record sources WRS 14,045 (5,935,640 bytes) and AIRR 5,353 (27,790,522 bytes) refreshed at 05:59 UTC, with the exact cutoff, Erdős–Selfridge, binomial-density and Sorenson/Webster aliases checked. No matching theorem. Adjacent WRS-P003417 was directly opened: He treats Sun's hypergeometric mixed-binomial kernel and prime-cutoff congruences, not density of prime-free binomial coefficients. Current targeted public searches returned original Erdős–Selfridge, 2020 Sorenson–Sorenson–Webster exact product and adjacent Kummer digit results, no cutoff-phase formula. Director's canonical own tree at 8591950ab85be07f6988b13a0def822a01b9bee9 returned no matching cutoff-phase or density paths; the parent is expressly credited above. Comb independent cold HARD on exact 18,556-byte math, including arbitrary-gap higher derivative and close Type II pairs, singular discrepancy and critical integral endpoints. Bibliographic correction and immutable pin only after that baseline.

The earlier Erdős, Lacampagne and Selfridge, *Prime factors of binomial coefficients and related problems*, Acta Arithmetica 49 (1988), 507–523, DOI 10.4064/aa-49-5-507-523 (indexed primary https://matwbn.icm.edu.pl/ksiazki/aa/aa49/aa4955.pdf#page=9), explicitly observes that the fixed-k good binomial density is easily computable. It is also credited; our contribution is the asymptotic, not discovering the finite density. Discovery independent cold HARD on exact 18,556-byte math, reconstructed all positive-gap prime phase and singular integral steps. **Director cold HARD on 19,897-byte candidate**, including Vaughan and Heath-Brown bounds, log singularities and all endpoint constants. Final frozen, January 2, 2027, 06:05 UTC. No assertion about the actual deterministic minimum or its growth.
