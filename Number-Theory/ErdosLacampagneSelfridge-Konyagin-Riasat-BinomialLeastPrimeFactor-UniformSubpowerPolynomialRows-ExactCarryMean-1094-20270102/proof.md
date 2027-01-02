# Uniform prime-base carry means and the polynomial-row least-prime question for binomial coefficients

Blake Stone — January 2, 2027.

## Scope and results

Write \(p(n,k)\) for the least prime divisor of \(\binom nk\), where \(n\ge2k\), \(k\ge2\). In §2.2 and §8.1 of his December 22, 2026 paper [R], Samin Riasat introduces
\[
 F_A(k)=\max_{2k\le n\le k^A}p(n,k),\qquad
 G(k,y)=\min\{n\ge2k:p(n,k)>y\},
\]
for fixed \(A>1\), and asks whether \(F_A(k)=k^{o(1)}\), equivalently whether \(\log G(k,k^\epsilon)/\log k\to\infty\) for every \(\epsilon>0\). We answer this question affirmatively, but explicitly identify the answer as a direct consequence of the 1996 prime-base discrepancy theorem of Granville and Ramaré [GR], not as a new exponential-sum theorem or first historical proof of the assertion. Their estimate gives the sharper bound in Theorem 2 below. Our additional result is a complete uniform scalar carry-mean law, at every polynomial prime scale, including all moving reciprocal-power boundaries. It uses the two reciprocal-power phase estimates [F,M] from our earlier independent papers on the Erdős–Selfridge *density surrogate*. These estimates now apply to an individual binomial coefficient: the three marginal fractional-part means suffice, even when the phases are highly correlated. No independent carry distribution is asserted.

Fix \(A>1\), \(0<d<D<\infty\), and \(0<a<b<\infty\). Let \(k\to\infty\), \(2k\le n\le k^A\), and \(k^d\le P\le k^D\), allowing all of \(n,P\) to vary. Put \(\mathcal P=\{p\text{ prime}:aP<p\le bP\}\), \(N=|\mathcal P|\), and
\[
 H_j(t)=\frac1{b-a}\int_a^b \{t u^{-j}\}\,du\quad(t\ge0,\ j\ge1).
\]
This is a continuous function on \([0,\infty]\) with \(H_j(0)=0,\ H_j(\infty)=1/2\).

**Theorem 1 (uniform moving prime-base carry law).** Define \(c_{p,j}\) to be the carry across the base-\(p\) digit boundary \(p^j\) when adding \(k\) and \(n-k\). For any fixed positive integer \(j\),
\[
 \frac1N\sum_{p\in\mathcal P}c_{p,j}
 =H_j(k/P^j)+H_j((n-k)/P^j)-H_j(n/P^j)+o(1). \tag{1}
\]
The error is uniform over all stated \(n,P\). If \(B\) is any fixed integer with \(Bd>A\), then for sufficiently large \(k\) the carries at \(j\ge B\) all vanish, so that
\[
 \frac1N\sum_{p\in\mathcal P}v_p\binom nk
 =\sum_{j=1}^{B-1}\bigl(H_j(k/P^j)+H_j((n-k)/P^j)-H_j(n/P^j)\bigr)+o(1). \tag{2}
\]
In particular:

* If \(\log P/\log k\to\delta>0\) and \(1/\delta\notin\mathbb Z\), then the mean valuation tends to \(\lfloor 1/\delta\rfloor/2\). The mean carry at each \(j<1/\delta\) tends to \(1/2\), and at each \(j>1/\delta\) tends to zero. For fixed \(\delta\), \(P=k^\delta\), convergence is uniform with a power-saving error in \(k\) (the power may depend on the fixed parameters).
* If \(\log P/\log k\to1/m\) for an integer \(m\ge1\), put \(z=k/P^m\) and \(\nu=n/k\ge2\). Then the mean valuation is
\[
 \frac{m-1}{2}+H_m(z)+H_m((\nu-1)z)-H_m(\nu z)+o(1). \tag{3}
\]
There is no assumption that \(z\) or \(\nu\) has a limit. In particular the mean approaches \(m/2\) if \(z\to\infty\) and \((m-1)/2\) if \(z\to0\), even with moving \(\nu\). If \(z\to z_0\in(0,\infty)\) and \(\nu\to\nu_0<\infty\), the last three terms in (3) converge by continuity to the corresponding integral at \(z_0,\nu_0\); if \(\nu\to\infty\) they converge to \(H_m(z_0)\). These are actual deterministic rows, not probabilistic surrogate densities.
* In a fixed noncritical band \(P=k^\delta\), \(0<\delta<1\), at least \((1/2+o(1))N\) primes divide \(\binom nk\), uniformly over \(n\). More generally if \(r\ge1\) is fixed and \(J=\lfloor1/\delta\rfloor>2(r-1)\), at least
\[
 \left(\frac{J/2-r+1}{J-r+1}+o(1)\right)N \tag{4}
\]
primes in the band divide it to exponent at least \(r\). This is a lower bound, not a claim about the exact distribution. In (4) only the first \(J\) carries are counted, so the constant does not degrade if \(A\) increases while remaining fixed.

**Theorem 2 (explicit classical corollary for Riasat's question).** For every fixed \(A>1\) and fixed positive integer \(r\), there is \(C=C(A,r)>0\) such that, uniformly over \(2k\le n\le k^A\), a positive proportion (at least \(1/2+o(1)\) when \(r=1\)) of primes in
\[
 [Y,2Y],\qquad
 Y=\exp\!\left(C(\log k)^{2/3}(\log\log k)^{1/3}\right)
\]
divide \(\binom nk\) to exponent at least \(r\). In particular
\[
 F_A(k)\le 2Y=k^{o(1)} \quad(r=1). \tag{5}
\]
Moreover, for every fixed \(0<\epsilon<1\) and positive integer \(r\) there is \(c=c(\epsilon,r)>0\) such that, uniformly for
\[
 2k\le n\le \exp\!\left(c(\log k)^{3/2}/\sqrt{\log\log k}\right),
\]
a positive proportion of the primes \(p\le k^\epsilon\) in a suitably chosen *fixed smaller-power band* divide to exponent at least \(r\), relative to the number of primes in that band. In particular
\[
 \log G(k,k^\epsilon)\gg_\epsilon
 \frac{(\log k)^{3/2}}{\sqrt{\log\log k}}. \tag{6}
\]
Neither (5) nor (6) determines the first-order scale of \(F_A\), proves the stronger log-square estimate suggested in [R], or resolves the full pointwise least-prime conjecture #1094 for general \(n\). We credit [GR] for the precise quantitative source of these two consequences.

## 1. Exact carry identity

For \(k+n-k=n\), the difference of the three floors at any given power,
\[
 \left\lfloor n/p^j\right\rfloor-\left\lfloor k/p^j\right\rfloor
 -\left\lfloor (n-k)/p^j\right\rfloor,
\]
is either zero or one, in fact precisely \(c_{p,j}\). It equals
\[
 c_{p,j}
 =\{k/p^j\}+\{(n-k)/p^j\}-\{n/p^j\}. \tag{7}
\]
This identity is the usual Kummer/Legendre formula, not a new combinatorial claim. Summing it over \(j\) gives the valuation. Because \(p\ge aP\ge ak^d\), for \(j\ge B\) with \(Bd>A\) we have \(p^j>k^A\ge n\) for all large \(k\). Thus (7) vanishes identically at these \(j\).

For each \(j\), equation (7) allows us to evaluate the mean carry by evaluating the three *separate* scalar means. No joint distribution is needed, and no generic assertion that the three scalar inputs are independent is valid: for example at \(n=2k\) the first two are exactly equal.

## 2. Uniform scalar mean throughout a moving prime band

The continuity of \(H_j\) at every finite positive \(t\) follows by dominated convergence: the discontinuity set in \(u\) at a given \(t>0\) consists only of the finitely many solutions of \(tu^{-j}\in\mathbb Z\) in \([a,b]\). At zero the integrand is uniformly small. At infinity, making the change \(v=tu^{-j}\), we have
\[
 H_j(t)=\frac{t^{1/j}}{j(b-a)}
 \int_{t/b^j}^{t/a^j}\{v\}v^{-1-1/j}\,dv
 =\frac12+O_{a,b,j}(1/t). \tag{8}
\]
Indeed the primitive of \(\{v\}-1/2\) is bounded, so integration by parts gives the error \(O(t^{1/j}t^{-1-1/j})\). In particular \(H_j\) is uniformly continuous on the ordinary half-line (combine continuity on compact sets with its limit at infinity).

We now prove for any fixed \(C_0>0\) that
\[
 \frac{\sum_{aP<p\le bP}\{K/p^j\}}{\pi(bP)-\pi(aP)}
       =H_j(K/P^j)+o(1) \tag{9}
\]
as \(P\to\infty\), uniformly over real \(K\ge0\) with \(K/P^j\le P^{C_0}\). The proof is stated with real numerators because the derivative bounds of [F,M] are unchanged; only integer numerators are needed here.

Let \(t=K/P^j\). If \(t\le(\log P)^{400}\), the function \(u\mapsto\{K/u^j\}\) on \([aP,bP]\) has supremum at most one and total variation \(O_{a,b,j}(1+t)\): each crossed integer of \(K/u^j\) supplies at most one jump and the sum of within-band variations is at most the total phase variation. Classical strong PNT with error \(O(Pe^{-c\sqrt{\log P}})\) on this fixed band, in Stieltjes partial summation, thus gives
\[
 \sum_{aP<p\le bP}\{K/p^j\}
 =\int_{aP}^{bP}\frac{\{K/u^j\}}{\log u}\,du
       +O_{a,b,j}(P(1+t)e^{-c\sqrt{\log P}}).
\]
Endpoint conventions are legitimate by splitting at each phase seam and assigning the value zero at exact integers; the PNT error can also bound individual endpoint atoms. Since \(\log u=(1+O(1/\log P))\log P\) uniformly and the integrand is bounded, dividing by \(N\sim(b-a)P/\log P\) proves (9) in this range.

For \(t>(\log P)^{400}\), it suffices to prove that the prime mean is \(1/2+o(1)\), by (8). We use two precise earlier inputs.

* [F, Lemma 1 and (5)] proves, for fixed \(j,\eta_0>0,C_1\), a power-saving discrepancy for \(\{K/p^j\}\) on any prime subinterval of a dyad \([Q,2Q]\) whenever \(Q^{j+\eta_0}\le K\le Q^{C_1}\). The proof uses Vaughan's identity, the Heath–Brown derivative bound, and a separate trivial treatment of close Type II pairs; its constants are uniform over the indicated exponent range.
* [M, §2.2, Eq. (6)] proves the corresponding logarithmic cancellation for the slowly escaping range \(K/Q^j=Q^{o(1)}\), \(K/Q^j>(\log Q)^{400}\). Its proof uses the elementary second-derivative bound plus weighted divisor-square estimates and gives \(\sum_{p\in I}e(hK/p^j)\ll_j Q/(\log Q)^{35}\) for each subinterval of a dyad and \(1\le|h|\le(\log Q)^{20}\). For fixed harmonics, the same proof holds with \(K/Q^j\ge c_0(\log Q)^{400}\), any fixed \(c_0>0\): the second-derivative amplitudes on good Type II pairs remain \(\gg_{c_0}(\log Q)^{200}\), and the fixed constants change by fixed factors only. Thus the fixed outer band endpoints \(a,b\) do not affect the assertion.

To apply these inputs without assuming the exponent gap stays fixed, suppose that (9) fails along a sequence in this escaping range. Pass to a subsequence with \(\log t/\log P\to\beta\in[0,C_0]\). Divide \([aP,bP]\) into a fixed finite number of dyadic subintervals. If \(\beta>0\), the first input applies uniformly on them with a fixed positive gap, e.g. \(\beta/2\), and yields equidistribution. If \(\beta=0\), the second input applies on each dyad (whose base \(Q\asymp P\)) and gives equidistribution by the Weyl criterion or the finite-harmonic Erdős–Turán inequality. In both cases the uniformly bounded function \(\{x\}\) has limiting integral \(1/2\): it is Riemann integrable on the circle with a single seam of zero uniform measure. Summing the finitely many dyads proves the desired mean along that subsequence, contradicting failure. This proves the required uniform statement (9). This step imports the published [F,M] phase results, not any assumption on primes at a shrinking exponent gap.

All three numerators \(K=k,n-k,n\) in (7) satisfy \(K/P^j\le k^A\le P^{A/d}\). Consequently (9) gives (1), with errors uniform over \(n,P\). Summing only the finitely many possible levels yields (2).

## 3. Consequences and power savings off the seams

For \(j\delta<1\), \(z=k/P^j\to\infty\) and both \((n-k)/P^j\) and \(n/P^j\) are at least \(z\); (8) makes (1) tend to \(1/2\). For \(j\delta>1\), \(z\to0\). Uniform continuity of \(H_j\) implies
\[
 \sup_{x\ge0}|H_j(x+z)-H_j(x)|\longrightarrow0,
\]
so (1) tends to zero for every moving \(n\). This handles high levels even if \(n/P^j\) remains at a seam or escapes arbitrarily slowly. The same reasoning applies to the critical formula (3) when \(z\to0\) or infinity, and continuity gives the finite limiting cases.

For completeness a stronger error is available for \(P=k^\delta\) at fixed noncritical \(\delta\). At every \(j\delta<1\), [F, Lemma 1] applies separately with a fixed exponent margin to all three numerators. The absolute discrepancy implies mean fractional part \(1/2+O(k^{-\eta})\) for some fixed \(\eta>0\), uniformly in \(n\). Thus the mean carry has the same error.

If \(j\delta>1\), choose a fixed \(\eta_1\) satisfying \(0<\eta_1<\delta/2\). If \(n/P^j>k^{\eta_1}\), the two large numerators \(n,n-k\) both have fixed positive exponent gap over \(P^j\). Their prime fractional means are \(1/2+O(k^{-\eta_2})\) by [F]; the remaining fractional part \(k/p^j\ll k^{1-j\delta}\) is uniformly small. This gives a power-saving mean carry.

If instead \(n/P^j\le k^{\eta_1}\), then for large \(k\), \(p^j>k\) on the band. A carry requires a positive integer \(\ell\) with
\[
 n-k<\ell p^j\le n.
\]
There are \(O_{a,j}(1+n/P^j)\) possible integers \(\ell\). For each that can meet the band, the real interval for \(p\) lies in
\[
 (((n-k)/\ell)^{1/j},(n/\ell)^{1/j}],
\]
whose length is \(O_{a,b,j}(Pk/n)\) by the mean value theorem, since \(n-k\ge n/2\) and either endpoint is comparable to \(P\) whenever it meets the band. If no \(\ell\) is possible the count is zero; if one is possible then \(n/P^j\ge a^j\). Therefore the sum of the interval lengths, restricted to the band, is \(O(Pk/P^j)\). Counting integers instead of primes gives the bound
\[
 \#\{p\in\mathcal P:c_{p,j}=1\}
       \ll P k/P^j+1+n/P^j.
\]
Relative to \(N\asymp P/\log P\), this is
\[
 O(\log k\,(k^{1-j\delta}+k^{-\delta}+k^{\eta_1-\delta}))
       =O(k^{-\eta_3})
\]
for a fixed positive \(\eta_3\). Hence the power saving is uniform in both cases. Since the number of actual levels is uniformly bounded, the same holds for the aggregate mean valuation. This proof of the noncritical power saving does not rely on [M].

If \(0<\delta<1\), the first carry alone gives the stated proportion of prime divisors. More generally set \(S_p=\sum_{j=1}^Jc_{p,j}\). Then \(0\le S_p\le J\), its mean is \(J/2+o(1)\), and pointwise
\[
 S_p\le r-1+(J-r+1)\mathbf1_{\{S_p\ge r\}}.
\]
Rearranging and using \(S_p\le v_p\binom nk\) proves (4).

## 4. Riasat's explicit subpower question from Granville–Ramaré

We record the sharper historical implication separately so that the distinction from the new moving-band mean is clear. The actual author-hosted preprint [GR, printed p.18, Lemma 5.1] gives, for fixed \(J\ge1,\varepsilon_0>0\) and \(y\le x^{1/J}\), uniformly in \(0\le\sigma_j\le1\),
\[
 \#\{p\le y:\{x/p^j\}<\sigma_j,\ 1\le j\le J\}
 =\pi(y)\prod_{j=1}^J\sigma_j+
 O\left((y^{1-c_0(\log y/\log x)^2}
             +y^{J/2+1+\varepsilon_0}x^{-1/2})
           (\log x)^{4J}\right), \tag{10}
\]
where \(c_0>0\) depends on \(J,\varepsilon_0\). We checked the original scanned typesetting. Taking all but one \(\sigma_j\) equal to one obtains marginal discrepancy for each fixed \(j\le J\). Integrating the discrepancy or using layer cake gives the corresponding mean \(1/2+o(1)\) over a fixed multiplicative prime band whenever the error in (10) is \(o(y/\log y)\) at its two endpoints.

Fix \(J=2r-1\) and \(\varepsilon_0=1\), and denote \(L=\log k\). For
\[
 y=Y\ \text{or }2Y,\qquad Y=\exp(C L^{2/3}(\log L)^{1/3}),
\]
and each \(x=k,n-k,n\) with \(k\le x\le k^A\), the hypothesis \(y\le x^{1/J}\) is satisfied for all large \(k\). Dividing the first error term by \(y/\log y\) gives at most
\[
 \exp\!\left(-c_0\frac{(\log y)^3}{(\log x)^2}\right)
      (\log x)^{4J}\log y
 \ll_{A,J,C}L^{\,4J+1-c_0 C^3/A^2}.
\]
Choose \(C\) so that \(c_0C^3/A^2>4J+3\). The second divided error is at most
\[
 y^{J/2+\varepsilon_0}x^{-1/2}
          (\log x)^{4J}\log y
 \le \exp(-L/2+o(L)).
\]
So the discrepancy is \(o(y/\log y)\) uniformly in all three inputs. Subtract the two endpoints \(Y,2Y\), use PNT, and integrate. This gives mean \(1/2+o(1)\) for each of the three fractional parts and hence for each of the first \(J\) carries by (7). The same bounded-sum inequality from §3 yields
\[
 \frac{\#\{Y<p\le2Y:v_p\binom nk\ge r\}}{\pi(2Y)-\pi(Y)}
 \ \ge\ \frac{1/2}{r}+o(1).
\]
In particular (5) follows, and is a direct explicit resolution of the affirmative question in [R, §8.1].

For the slightly larger row range let \(0<\epsilon<1\) be fixed and choose a fixed
\[
 0<\delta<\min(\epsilon,1/(J+2\varepsilon_0),1/J)
\]
(for example one half of this minimum). Put \(Y=k^\delta\) and suppose
\[
 L\le\log x\le c L^{3/2}/\sqrt{\log L}.
\]
For \(y=Y,2Y\), the condition \(y\le x^{1/J}\) still holds. The first relative error from (10) is
\[
 \ll_{J,\delta,c}(\log L)^{-2J}
       L^{6J+1-c_0\delta^3/c^2},
\]
since \((\log y)^3/(\log x)^2\ge(\delta^3/c^2)\log L\). By choosing \(c>0\) small, this tends to zero. The second error is exponentially small in \(L\), since
\[
 (J/2+\varepsilon_0)\delta-1/2<0,
\]
while the remaining logarithmic factors are polynomial in \(L\). This proves the same positive band proportion uniformly for \(2k\le n\le\exp(cL^{3/2}/\sqrt{\log L})\). Since \(2Y\le k^\epsilon\) eventually, taking \(r=1\) gives (6). Again all estimates here follow directly from [GR]; no new Vinogradov–Korobov or Konyagin bound has been proved.

## 5. Source and scope comparison

* [ELS] P. Erdős, C. B. Lacampagne, J. L. Selfridge, *Prime factors of binomial coefficients and related problems*, Acta Arith. 49 (1988), 507–523, actual author archive https://www.renyi.hu/~p_erdos/1988-26.pdf . Their p.522 least-prime conjecture involves \(\max(n/k,k)\), followed by stronger proposed small thresholds. The 1993 follow-up *Estimates of the least prime factor of a binomial coefficient*, Math. Comp. 61, 215–224 is an important historical antecedent.
* [GR] A. Granville and O. Ramaré, *Explicit bounds on exponential sums and the scarcity of squarefree binomial coefficients*, Mathematika 43 (1996), 73–107, DOI 10.1112/S0025579300011608. Actual author preprint https://www.dms.umontreal.ca/~andrew/PDF/ramare.pdf , printed p.18 Lemma 5.1 (screenshot directly checked), Eq. (5.1), Sections 5b–5c. They explicitly use Kummer plus prime phase discrepancy to control square divisors and their Theorem 8 gives the historical lower bound for \(g(k)\). Theorem 2 here is deliberately a **corollary of their actual Lemma 5.1**, not independent priority for that consequence. For Theorem 1, their error term with \(J=j\) only gives relative \(o(1)\) from a fixed exponent margin \(k>y^{j+2\varepsilon_0}\) when the exponent gap stays fixed, and cannot give all moving slow amplitudes or seam crossover. Their actual Lemma 5.1 involves \(y^{J/2+1+\varepsilon_0}x^{-1/2}\); our use of [F,M] gives positive-gap and slowly escaping uniform scalar means and the full carry crossover for individual rows. The fixed noncritical mean can already be extracted from (10) with sufficiently small fixed \(\varepsilon_0\); we accordingly make no priority claim for the existence of this consequence alone.
* [K] S. V. Konyagin, *Estimates of the least prime factor of a binomial coefficient*, Mathematika 46 (1999), 41–55, DOI 10.1112/S0025579300007555. Actual publisher abstract https://www.cambridge.org/core/journals/mathematika/article/abs/estimates-of-the-least-prime-factor-of-a-binomial-coefficient/45F7A0914E211853A94C52914D351086 verifies the definition of \(g(k)\) and a fractional-part theorem. Its complete proof text was not available through the accessed publisher endpoint; [R, §2.2] directly cites the stronger log-square lower bound at \(y=k\). We do not exclude additional consequences of [K] for smaller cutoffs.
* [R] S. Riasat, *On the Least Prime Factor of a Binomial Coefficient*, arXiv:2612.35241v1, December 22, 2026, https://arxiv.org/pdf/2612.35241 , actual pp.3 and 17, §§2.2 and 8.1. The paper's principal work is the Selfridge \(n>k^2\) conjecture and its finite and density reductions. Section 8.1 asks precisely for \(F_A(k)=k^{o(1)}\) and proposes the stronger log-square scale for \(G\). Equation (5) explicitly answers the first question by [GR]; (6) does not establish the proposed stronger scale.
* [F] B. Stone, *Prime-cutoff phase transitions for the exact Erdős–Selfridge density surrogate*, January 2, 2027, immutable https://github.com/blakestone-x/math/blob/bc91010f808102e8eadc9362443273d80d451c93/Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialSmallPrimeCutoffDensity-ReciprocalPowerPhaseTransitions-1095-20270102/proof.md . Direct Lemma 1, Eq. (5), verified. This is the fixed-gap scalar input of §2.
* [M] B. Stone, *The full moving-cutoff crossover for the Erdős–Selfridge density surrogate*, January 2, 2027, immutable https://github.com/blakestone-x/math/blob/bc91010f808102e8eadc9362443273d80d451c93/Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialPrimeFreeDensity-FullMovingCutoffCrossover-LogarithmicallySlowPrimePhases-1095-20270102/proof.md . Direct §2.2 including Eq. (6), verified. This is the slowly escaping scalar input of §2. No statement about equality between a periodic density surrogate and a first actual index is imported.

The source comparison does not assert historical priority for (5), (6), or the basic fixed-power use of the classical carry and discrepancy formula. The additional scope is the unified deterministic-row mean including both moving top and moving prime band and all critical boundaries. The stronger log-square question and unrestricted #1094 remain open in this manuscript.

## Verification and current prior screen

January 2, 2027, 10:09 UTC: independent direct retrieval of the live WRS index (14,045 entries) and AIRR catalog (5,369 entries), both HTTP 200, screened broad binomial, carry, least-prime, prime-factor, Kummer, Riasat, Konyagin and Granville–Ramaré aliases across titles and relevant AIRR abstracts. The closest actual AIRR records were ARR-2026-7W348MYMQM97TVHC, *Multi-Shift Complementary-Divisor Obstructions and Super-Logarithmic Residue Bounds for Binomial Coefficients*, and ARR-2026-47YYVS2J8Y9ZFRV7, *All-j Shift Complementary-Divisor Towers and Power-Logarithmic Lower Bounds for Exceptional Binomial Coefficients*. Their actual abstracts address Riasat §8.2 and complementary-divisor candidate congruences, not the moving scalar carry mean or the §8.1 polynomial-row question. Direct current literature queries likewise found the named Riasat source and classical Granville–Ramaré and Konyagin sources discussed in §5, with no exact moving-mean result encountered. Own Number-Theory canonical tree at daf6836e229d28f5a90136993c4e0e85cda068bd screened broad aliases; the nearest works were the distinct #1095 density surrogate and #685 small-prime parts, not (1)–(3). Novelty scope remains limited and historical antecedents credited explicitly.

Independent combinatorial, discovery, and director cold mathematical reconstructions all passed the exact 20,431-byte proof: deterministic fractional carry identity, uniform scalar phase input and compactness, all critical seam cases, integer-window quantitative high-level bound, bounded-sum prime-power proportion, and relative errors in actual Granville–Ramaré Lemma 5.1. This is mathematical peer-agent audit, not a Lean formalization or external referee decision. No mathematical changes were made after these audits.
