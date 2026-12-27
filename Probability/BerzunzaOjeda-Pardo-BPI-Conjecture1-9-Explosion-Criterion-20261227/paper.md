# Subcritical cooperative branching: exact explosion test for all natural death rates, and counterexample to Conjecture 1.9

Private frozen candidate, 27 December 2026. Author proof pending independent audits and renewed priority. No claim of external acceptance.

## 1. Source and result

Gabriel Berzunza Ojeda and Juan Carlos Pardo, *Branching processes with pairwise interactions*, ALEA 22 (2025), 711–748, DOI 10.30757/ALEA.v22-28, https://alea.impa.br/articles/v22/22-28.pdf; corresponding latest arXiv:2009.11820v4, June 16 2024, https://arxiv.org/abs/2009.11820.

The BPI process on nonnegative integers has the following off-diagonal rates from \(n\ge1\):
\[
 q(n,n+i)=n\pi_i+n(n-1)b_i\quad(i\ge1),\qquad
 q(n,n-1)=dn+cn(n-1).
\]
All rates are nonnegative, natural birth rate \(\rho=\sum_i\pi_i<\infty\), total cooperative rate \(b=\sum_i b_i<\infty\), \(c>0,d\ge0\). We consider the subcritical cooperative regime \(a=c-\sum_i i b_i>0\), i.e. source \(\varsigma=-a<0\). No finite natural birth offspring mean is assumed by the source for its explosion theorems. State 0 is absorbing, and the minimal chain is sent to the cemetery at explosion.

The source Theorem 1.1(i), p715, proves a necessary and sufficient explosion criterion when \(d=0,\rho>0\). It uses the exact generating-function mechanisms \(\Psi,\Phi\) and integral \(\mathcal R\). For \(d>0\) the source gives only two one-sided sufficient tests. Lemmas 1.7–1.8 motivate a simpler criterion, formulated explicitly as Conjecture 1.9, p718:
\[
 \widetilde {\mathcal R}(\theta;1)
 =\int_\theta^1\frac1{1-u}\exp\left(-\frac1a\sum_{i\ge1}\frac{\bar\pi_i u^i}{i}\right)du ,
 \qquad \bar\pi_i=\sum_{j\ge i}\pi_j.
\]
The conjecture is that the process explodes with positive probability or is conservative according as this simplified integral is finite or infinite. In particular it conjectures that natural deaths are irrelevant and that the cooperation law matters only through the net mean \(a\).

We establish:

**Theorem A (complete exact test for all d).** For every \(c>0\), and fixed natural and cooperative birth rate sequences for which total rates are finite, whether explosion has positive probability is independent of the finite natural death rate \(d\ge0\). This comparison does not itself require subcriticality. Thus, under the subcritical assumptions of Theorem 1.1(i) with \(\rho>0\), the BPI process explodes with positive probability, or is conservative, according as the exact integral \(\mathcal R_{0,\rho}^{c,b}(\theta;1)\) is finite or infinite, for every \(d\ge0\). Equivalently one may use \(\mathcal R_{d,\rho}^{c,b}(\theta;1)\), since the two exact integrands differ by bounded positive factors near the endpoint. This extends the source exact iff from zero natural deaths to all natural death rates. It does not assert explosion has probability one in the presence of natural death.

**Theorem B (negative resolution of Conjecture 1.9).** There exist explicit rate sequences with the same \(\pi\) and the same strictly subcritical net mean \(a=1\), one model with no cooperative offspring and the other with finite-mean heavy-tail cooperative offspring, for which the first explodes with positive probability and the second is conservative. The conjectural integral is finite in both models. The models can take any common finite \(d\ge0\) and every positive finite initial state. In particular the full source conjecture is false already at \(d=0\). A single explicit family is given in Section 4.

**Theorem C (one direction and sufficient rescue).** In the subcritical regime, divergence of the simplified integral always implies conservativeness. Both directions hold if the cooperative law has finite first logarithmic moment,
\[
 \sum_{i\ge1} i b_i\log(i+1)<\infty.
\]
More generally the exact correction in Section 3 is a precise nonnegative exponent that cannot in general be discarded.

The source's exact zero-natural-death theorem and logarithmic-moment observations are prior; we use them explicitly, not claim them new. The counterexample exploits an infinite natural-birth mean and an infinite first-logarithmic cooperative moment, both permitted by Conjecture 1.9. If one imposed a finite natural birth mean beforehand, the conjectural explosion branch would be unavailable (the source already gives conservativeness). We do not reinterpret the literal broad conjecture with such an absent hypothesis.

Priority: direct primary journal p715–718 and p722 Eq(2.1)–(2.3) checked. Direct arXiv current version 2009.11820v4 and author follow-up 2501.06684v5 (July 7 2026, SPA 201 Nov 2026 DOI10.1016/j.spa.2026.105036, on coming down from infinity under finite natural mean) checked, distinct source. Conventional exact title, authors, Conjecture 1.9, explosion/natural-death/cooperation-tail searches found the source, adjacent works and no exact resolution. Indexed specialist registry searches did not locate an overlap, not exhaustive direct access. Live GitHub main exact 2009.11820 and title gate no overlap before freeze. No priority assurance.

## 2. Bounded Hellinger-intensity comparison removes all finite natural deaths

We give a direct finite-horizon stopped likelihood proof, avoiding any assumption about the size or regularity of the upward jump law or about the infinite-time behavior.

Fix a finite initial state \(z\ge1\) and calendar horizon \(t>0\). Let \(P\) be the law with natural death \(d=0\). Let \(\widehat P\) be the model with the same upward rates, and downward rates \(cn(n-1)+dn\) at \(n\ge2\), but no transition \(1\to0\). For each integer \(m>z\), stop at \(\sigma_m\wedge t\), where \(\sigma_m\) is first entry into \(\{m,m+1,\ldots\}\). The overshoot to a possibly large but finite state is included as the final jump. Prior to stop, the chain visits a finite set, total rates are bounded, and all common upward jump intensities are unchanged.

Write \(r(n)=1+d/[c(n-1)]\) for \(n\ge2\), \(r(1)=1\), and \(q_-(n)=cn(n-1)\). On these stopped histories, both laws have identical support. The ordinary finite-time jump-chain likelihood is
\[
 L=\prod_{\text{down jumps }s\le t\wedge\sigma_m}r(Z_{s-})
     \exp\left(-\int_0^{t\wedge\sigma_m}(r(Z_s)-1)q_-(Z_s)\,ds\right).
\]
It is the Radon–Nikodym derivative of \(\widehat P\) with respect to \(P\) on the stopped sigma-field. To verify directly, multiply the exponential holding densities and jump rates on each finite jump sequence; even if the final jump overshoots m the same upward rate appears on both sides. Since the pre-stop total rate is bounded for fixed m, all such histories have finitely many jumps a.s. and the likelihood has mean one. The density process is its usual compensated downward-jump martingale exponential.

For \(n\ge2\), the intensity of its squared relative jump increment satisfies
\[
 (r(n)-1)^2q_-(n)=\frac{d^2 n}{c(n-1)}\le K=2d^2/c.
\]
At 1 it is zero. The jump product rule for \(L_s^2\) gives drift \(L_{s-}^2(r-1)^2q_-\), with the remaining terms martingales. Thus \(E_P L^2\le e^{Kt}\), by Gronwall. One can first stop \(L\) at large levels, then use Fatou; the drift calculation is valid because the rates and ratio are bounded on fixed m, and the result is independent of m. The reverse likelihood uses \(r^{-1}\) and the changed downward intensity \(\widehat q_-=r q_-\); its squared relative increment intensity
\[
 (r^{-1}-1)^2\widehat q_-=(r-1)^2q_-/r\le K
\]
gives the same uniform \(L^2\) bound. For every stopped event \(E\), Cauchy–Schwarz now yields
\[
 \widehat P(E)\le e^{Kt/2}P(E)^{1/2},\qquad
 P(E)\le e^{Kt/2}\widehat P(E)^{1/2}.
\]

Use \(E=\{\sigma_m\le t\}\). As \(m\to\infty\), these events decrease to the event of explosion by t. Indeed bounded states have uniformly bounded exit intensities, so no finite-time explosion can remain in a fixed finite state set. Conversely unbounded state values in a finite time require infinitely many jumps, since every individual jump has a finite destination; the minimal chain has explosion no later than t. More formally the increasing finite-level stopping times tend to the explosion time (possibly infinite), since finitely many jumps before any strictly pre-explosion time have finite maximum. Both implications also hold for explosion exactly at t. The stopped event bounds pass to the decreasing limit. In particular the explosion probabilities by t vanish simultaneously, and taking the union over integer horizons proves that \(P\) and \(\widehat P\) have positive-probability explosion simultaneously.

Finally recover the actual natural death process \(P_d\) by adding an independent killing clock of rate d enabled only when the modified process is in state 1, sending it to absorbing state 0. Conditional on an entire modified path exploding by t, the probability that this kill is not triggered before explosion is \(\exp(-d\int_0^{\zeta_\infty}1_{\{Z_s=1\}}ds)\ge e^{-dt}\). Thus
\[
 e^{-dt}\widehat P(\zeta_\infty\le t)
 \le P_d(\zeta_\infty\le t)\le \widehat P(\zeta_\infty\le t).
\]
This proves death-rate irrelevance, quantitatively on every finite horizon. The source Theorem 1.1(i) now immediately gives the claimed exact criterion for every finite d in its subcritical scope. No change of measure on an uncontrolled infinite horizon is needed.

The same finite-horizon comparison actually applies to any countably supported upward rates on the positive integers with total outgoing rates finite at every state and the common quadratic nearest-neighbor downward rate as above. No necessity claim for other interaction types (annihilation, catastrophes, different competition jumps) is being made here.

## 3. Exact endpoint correction and its validity range

Source Eq(2.1)–(2.3) rewrites the two mechanisms as
\[
 \Psi_{d,\rho}(u)=(1-u)\left(d-\sum_{i\ge1}\bar\pi_i u^i\right),\qquad
 \Phi_{c,b}(u)=(1-u)\left(c-\sum_{i\ge1}\bar b_i u^i\right),
\]
where \(\bar b_i=\sum_{j\ge i}b_j\). Define
\[
 R(u)=\sum_{i\ge1}\bar b_i(1-u^i),\qquad \Phi(u)=(1-u)(a+R(u)).
\]
Indeed \(\sum_i\bar b_i=\sum_i i b_i=c-a\), finite. Consequently \(0\le R(u)\le c-a\), \(R(u)\to0\) as \(u\uparrow1\). The exact exponent in source \(\mathcal R_{d,\rho}^{c,b}\) is
\[
 Q_d(\theta;u)=\int_\theta^u
 \frac{d/w-\sum_i\bar\pi_i w^{i-1}}{a+R(w)}dw.
\]
Its death contribution is between 0 and \((d/a)\log(1/\theta)\), uniformly up to 1, proving the equivalence with exact test at d=0 independently of Section 2.

Let \(s=-\log(1-u)\), \(u=1-e^{-s}\), \(s_\theta=-\log(1-\theta)\). Define
\[
 A(s)=(1-u)\sum_{i\ge1}\bar\pi_i u^{i-1},\qquad
 R_s=R(1-e^{-s}),\qquad
 G(s)=\frac1a\sum_{i\ge1}\frac{\bar\pi_i u^i}{i}.
\]
These are finite at every finite s; \(A(s)\le \rho\) by the normalized geometric weights. Differentiation of absolutely convergent power series on interior compact intervals yields \(G'(s)=A(s)/a\) and
\[
 \frac{d}{ds}Q_0(\theta;1-e^{-s})=-\frac{A(s)}{a+R_s}.
\]
Thus, exactly,
\[
 Q_0(\theta;1-e^{-s})
 =-G(s)+G(s_\theta)+D(s),\qquad
 D(s)=\int_{s_\theta}^s\frac{A(v)R_v}{a(a+R_v)}\,dv\ge0.
\]
In the exact integral, \(du/[u\Phi(u)]=ds/[u(a+R_s)]\), whose remaining factor is bounded above and below by finite positive constants. Hence the exact test is equivalent to finiteness of
\[
 \int_{s_\theta}^\infty e^{-G(s)+D(s)}ds,
\]
whereas the conjectured test is precisely \(\int_{s_\theta}^\infty e^{-G(s)}ds\). This nonnegative correction is the issue: asymptotic equivalence of the possibly diverging logarithmic exponents does not imply equivalent convergence tests after exponentiation.

Since \(D\ge0\), divergence of the simplified integral implies divergence of the exact and thus conservativeness. If \(\int A(s)R_s ds<\infty\), the correction stays bounded and both integrals have the same finiteness. A convenient sufficient hypothesis for all natural birth laws is \(\sum_i i b_i\log(i+1)<\infty\). Indeed,
\[
 1-(1-e^{-s})^i\le\min(1,i e^{-s}),\qquad
 \int_0^\infty \min(1,i e^{-s}) ds=\log i+1 .
\]
By Tonelli,
\[
 \int_{s_\theta}^\infty R_s ds\le\sum_i\bar b_i(\log i+1)
 =\sum_j b_j\sum_{i\le j}(\log i+1)
 \le\sum_j j b_j[\log(j+1)+1]<\infty.
\]
Together with \(A\le\rho\), this proves the rescue. It is a sufficient moment condition, not claimed necessary or minimal.

## 4. Explicit heavy-tail counterexample and two-model comparison

Take the net mean \(a=1\). Choose an integer \(N\) so large that \(N>e^e\). For \(i\ge N\) define decreasing positive tail sequences
\[
 P_i=\frac1{\log i}+\frac{2}{\log i\log\log i},\qquad
 B_i=\frac{3}{i\log i(\log\log i)^2}.
\]
For \(i<N\) set \(P_i=P_N\), \(B_i=B_N\). Set \(\pi_i=P_i-P_{i+1}\ge0\), \(b_i=B_i-B_{i+1}\ge0\). Then the exact tail sequences are \(\bar\pi_i=P_i,\bar b_i=B_i\), by telescoping as they decrease to zero. The natural total rate is \(\rho=P_1>0\); cooperative total rate \(b=B_1>0\) is finite and the cooperative first moment \(\sum_i i b_i=\sum_i B_i\) is finite by the integral test. Choose \(c=1+\sum_i B_i\). Thus all source admissibility conditions hold and \(c-\sum_i i b_i=1\). The natural offspring mean \(\sum_i P_i\) is infinite, as allowed.

We prove two precise asymptotic estimates:
\[
 A(s)=\frac1s+\frac{2}{s\log s}+O\left(\frac{\log s}{s^2}\right),\qquad
 R_s\sim\frac3{\log s},\qquad s\to\infty.       \tag{*}
\]
Let \(x=e^s\), \(u=1-1/x\); integer roundings in the following cutoffs do not matter and can be taken as floor or ceiling. The weights \(w_i=x^{-1}(1-1/x)^{i-1}\), \(i\ge1\), sum to one. They define a geometric variable, so its probability below \(x/s^3\) is at most \(s^{-3}\) and above \(xs^3\) at most \(e^{-s^3+o(1)}\). On the central interval \(x/s^3\le i\le xs^3\), \(\log i=s+O(\log s)\), and hence by the ordinary derivative estimates of the displayed P expression,
\[
 P_i=1/s+2/(s\log s)+O(\log s/s^2)
\]
uniformly. For large s all central i exceed N. The exceptional low and high terms are bounded by \(P_1\) times their probabilities. This proves the first estimate in (*).

For the second, the tail sum of \(B_i\) satisfies
\[
 \sum_{i\ge m}B_i\sim 3/\log\log m
\]
as \(m\to\infty\), by the exact primitive integral \(\int_m^\infty [v\log v(\log\log v)^2]^{-1}dv=1/\log\log m\) and the monotone integral comparison. Split the sum defining \(R_s\). Terms \(i< x/s^3\) are bounded by \(s^{-3}\sum_i B_i=o(1/\log s)\). Remaining terms are at most their full tail sum, asymptotic \(3/\log s\). Conversely for \(i\ge xs^3\), \(1-u^i\ge1-e^{-s^3+o(1)}\), and the tail sum at that cutoff is again \(3/\log s\). This sandwiches \(R_s\) and proves (*).

Because \(a=1\), \(G'=A\), so the first estimate of (*) gives
\[
 G(s)=\log s+2\log\log s+O(1)
\]
(the error is absolutely integrable at infinity). Therefore the conjectured integral is finite: its tail comparable to \(\int^\infty [s(\log s)^2]^{-1}ds\). In contrast the exact exponent derivative is, by (*),
\[
 -\frac{A(s)}{1+R_s}
 =-\frac1s+\frac1{s\log s}
   +o(1/(s\log s)).
\]
Here the quadratic correction in \(R_s\) is \(O(1/(s(\log s)^2))\), and the error from the first estimate in (*) is integrable and smaller order. Integrating (using \(\int o(1/(s\log s))=o(\log\log s)\)) yields
\[
 Q_0(\theta;1-e^{-s})=-\log s+\log\log s+o(\log\log s).
\]
Thus its exponential is eventually bounded below by \((\log s)^{1/2}/s\), up to a fixed positive factor, and the exact integral diverges. By Theorem A, this BPI process is conservative for every finite d and every positive finite initial z. This explicitly contradicts the predicted explosion for finite simplified integral.

For the comparison model, keep exactly the same natural birth law, set every cooperative birth rate to zero and take competition \(c=1\). Then net mean is still \(a=1\), but \(R_s\equiv0\). Its exact integral has the same finiteness as the simplified one, hence is finite. The source Theorem 1.1(i) gives positive-probability explosion for all finite positive initial states when \(d=0\), and Section 2 extends that assertion to every finite d. This pair shows that replacing the cooperative offspring distribution by its mean net drift loses essential information.

If desired the numerical constants 2 and 3 can be replaced by \(p>1\) and \(q>p-1\), taking \(P_i=1/\log i+p/(\log i\log\log i)\), \(B_i=q/[i\log i(\log\log i)^2]\), with the same estimates. The simplified integral is finite and the exact integral diverges by the strict exponent margin. The displayed explicit choice avoids a delicate equality and is sufficient to resolve the conjecture negatively.

## 5. Scope and implications

The full natural-death universality part suggested by the source is true, and the exact zero-natural-death integral therefore extends to all finite natural deaths. The simplified all-cooperative-law explosion criterion itself is false. Its failure comes from the tiny but cumulatively nonintegrable correction in the interaction generating function near 1, invisible at first-order mean scale. Under the stated first-log moment on interaction offspring, or the more general exact correction-integrability condition, the simplification is valid.

The result is for the original BPI model. It does not make claims about explosion-time laws, critical coming-down speed, or all interactions including catastrophes. It is distinct mathematically from the source 2020 Wright–Fisher critical-window quantitative manuscript (though the same BPI theory connects them); no double counting of overlapping results.
