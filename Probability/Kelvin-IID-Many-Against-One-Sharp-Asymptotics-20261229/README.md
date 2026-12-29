# Sharp asymptotic deficits for extremal iid linear inequalities

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md) · [Reproducible exact checker](checker.py)

Let S_m(c) be the largest possible probability, over every common nonnegative distribution, that X₁+⋯+X_m < cX_{m+1} for independent identically distributed observations. This includes laws that change with m and laws without finite means.

**Theorems.**
- As c→∞ with c/m≤1−ε for fixed ε>0, the exact first-order deficit is c−mS_m(c) ~ √[c(1−c/m) log c].
- In the complementary near-one regime b=m−c=o(m), b≫log m, the deficit is c−mS_m(c) ~ √[(c/m)b log(m²/b)].
- For every fixed α∈(0,1), α−S_m(αm) ~ √[α(1−α) log m/m]. Bernoulli laws achieve the sharp first-order value, although this does not claim finite-m optimality.
- Near-saturating laws in the first regime exhibit relative Bernoulli rigidity after a positive rescaling: mass near one is asymptotic to c/m, middle and upper-tail masses are negligible on that scale. No moment convergence is asserted.

The core proof converts an exact sample-wise deficit identity to a bounded random-sum moderate deviation. A second independent two-quantile proof establishes the fixed-proportion constant.

This extends the growing-number-of-observations setting associated with Bellec–Fritz, whose *fixed four-observation* benchmark also appeared in Tao et al.'s AlphaEvolve study and was already solved by Zaytsev–Bellec in November 2026. We do not claim to solve that earlier fixed-size problem. The initial manuscript does not cover the critical near-one or bounded-c regimes. The audited endpoint supplement below resolves multiple additional critical regimes.

**Verification:** multiple independent analytic audits, two proof mechanisms, exact checker replay, dated prior-art review. Not externally peer reviewed, not Lean-formalized, and no definitive priority claim.

## Audited endpoint extension: critical and iterated-logarithmic phases

[Endpoint supplement (PDF)](Endpoint-Hierarchy.pdf) · [LaTeX source](Endpoint-Hierarchy.tex)

Let b=m−c and D_m(b)=c−mS_m(c). Subsequent independently reviewed theorems determine further sharp scales:

- If b stays bounded away from zero and b/log m→θ∈[0,∞), then D_m(b)~a_θ log m, where a₀=1 and a_θ−θ log(1+a_θ/θ)=1 for θ>0. Bernoulli laws attain the first-order constant.
- If b→0 and mb/log m→∞, then D_m(b)~log(mb). A three-atom law achieves this, and beats the optimal two-atom Bernoulli loss log m+1+o(1) by factor 1−γ when b=m^−γ, 0<γ<1.
- For every fixed integer J≥2, if b m^(J−1)≤C log m and b m^J≥m^ε for fixed positive C, ε, then D_m(b)~log^(J)m (J-fold iterated natural logarithm). A finite hierarchical (J+1)-atom distribution attains it. Thus for every fixed polynomial exponent γ≥1 with b=m^−γ, the sharp phase is J=floor(γ)+1.

These results cover arbitrary common laws, allowing atoms, changing laws and infinite means. The two independent lower-bound mechanisms use a reusable quantile-gap inequality and conditional translation/amplification, respectively. The latter direction explicitly acknowledges Wu–Peng's related fixed-two-summand conditioning/rescaling method. The elementary exact endpoint b=0 is included for comparison, not a new result. Transition bands and unbounded hierarchy depth are addressed by the global companion below; bounded c is separate. The initial paper remains unchanged; this is a substantive strengthening of the same research result.

## Global shrinking-gap classification

[Complete global companion (PDF)](Global-Shrinking-Classification.pdf) · [LaTeX source](Global-Shrinking-Classification.tex)

For **every** shrinking sequence k=m−c>0 with k→0, define J=floor(log(1/k)/log m)+1, Q=k m^J, M=max(Q, log m), and F(t)=1+log t. The universal deficit D_m(k) is asymptotic to the J-fold iterate F^J(M). When this prediction remains bounded, the stronger additive statement D_m(k)=F^J(M)+o(1) holds, even if it oscillates.

In particular, D_m(k)→1 **if and only if** floor(log(1/k)/log(2m))+1−log* m→∞. This closes the full shrinking-gap first-order hierarchy, not merely fixed finite polynomial depths. No finite-m optimizing law in the shrinking-gap regime or general bounded-c closed form is asserted. Two independent cold analytic reconstructions, exact sample accounting checks, and a renewed rolling-90-day prior-art screen passed. This is a companion to the same result, not a separately counted release.

## Exact first plateau for every sample size and bounded-coefficient Poisson limit

[Complete bounded-coefficient companion (PDF)](Bounded-Coefficient-Poisson.pdf) · [LaTeX source](Bounded-Coefficient-Poisson.tex)

Let N=m+1 and F_N(c)=N S_m(c). For **every N≥3**, the first nontrivial plateau is exactly 1<c≤√2. On this interval,
```
F_N(c) = max_(0<q<1) [N q (1−q)^(N−1) + N(N−1)q²(1−q)^(N−2)]
                       / [1−(1−q)^N].
```
The maximizer is unique and algebraic, and an actual countably supported geometric law attains the optimum. Immediately after √2 a two-level geometric block gives a strictly positive uniform right jump, so this is the full maximal interval, not only a lower bound or numerical pattern. Zaytsev–Bellec's exact N=3,4 cases and two-atom ratio construction are prior; our statement extends to every N≥5 using independent elementary upper-bound proofs.

For arbitrary fixed c>0, the limit L(c)=lim_(N→∞) F_N(c) is exactly a supremum of a Poisson-point-process winner functional over finite intensities. An explicit two-sided finite-size error O_C(log²N/N) holds uniformly for 0<c≤C, including jump thresholds. Conditional renewal, strict cap bounds, and rational/algebraic effective finite-deck/grid computation give reproducible variational envelopes. On 1<c≤√2, L(c)=max_(λ>0) λ(1+λ)/(e^λ−1) ≈ 1.1751536, with unique maximizer λ* and strictly positive right jump at √2. Further, Nq_N→λ*. No general closed form beyond the first plateau is claimed.

Both the limiting variational framework and strongest all-N plateau passed independent internal audits, including two different analytic upper-bound mechanisms and extensive exact checks. This is one coherent companion, not an inflated new release count. No external referee or Lean acceptance is asserted.

## Sharp rate of approach to the one-nonwinner cap

[Quantitative superdeep companion (PDF)](Superdeep-Excess-Rate.pdf) · [LaTeX](Superdeep-Excess-Rate.tex)

In the shrinking-gap notation above, let h=log* m and d=J−h. When d→∞ and J=m^{o(1)}, the excess above the exact one-nonwinner cap has the sharp asymptotic
```
(m+1)(1−S_m(m−k))−1 ~ 2/d.
```
The same first-order excess holds for D_m(k)−1 and m(1−S_m(m−k))−1. This is strictly finer than the global companion's additive o(1) classification, which cannot resolve the vanishing excess. The constant 2 arises from the near-fixed-point iteration u→log(1+u); a quantitative extra-stage conditioning argument compensates accumulated shrinkage loss for all Borel laws in the stated depth regime.

Two independent internal mathematical reviews and 14,000 exact rational corroborations passed, with no rate claimed for polynomial or larger J and no finite-m optimizer claimed here.
