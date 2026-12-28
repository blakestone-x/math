# Complete phase answer to Peköz–Röllin–Ross Conjectural Example 3.10

28 December 2026. Same research program; two independent cold internal mathematical/source audits passed. It confirms and normalizes the proposed beta law only on its true side, disproves it on both other sides with exact asymptotic scaling/structural law. Does not claim full explicit distribution for finite mean.

## 1. Exact primary and theorem

Source Peköz–Röllin–Ross, *Pólya urns with immigration at random times*, arXiv:1607.03211v2 PDF pp9–10, published Bernoulli 25(1)2019 189–220 DOI10.3150/17-BEJ983. Direct arXiv https://arxiv.org/pdf/1607.03211v2 and published source excerpt https://projecteuclid.org/journals/bernoulli/volume-25/issue-1/P%C3%B3lya-urns-with-immigration-at-random-times/10.3150/17-BEJ983.pdf#page=10 checked exact Eq(3.4), Example3.10. They give power-law immigration π_j from UL coefficients a_k=β α^-k and conjecture n^-λ W_n→d θ Z, θ>0, Z/α~Beta(w,wβ+1), in all β,w, λ=μ/(μ+1), allowing finite/infinite mean. For wβ<1 their Thm1.3 applies with implicit coefficients but they explicitly cannot identify beta by missing fixed-point uniqueness. For finite wβ>1 they note neither convergence nor identification provided; borderline wβ=1 also excluded from Thm1.3. Actual urn requires initial b=1 and w positive integer (source analytic example says positive w, beta formulas real but urn ball count integer); our actual statement integer w. Set r=wβ>0, scale α is arbitrary and disappears from immigration law:
  π_j=β Γ(w+r+1) Γ(w+j+1)/[Γ(w) Γ(w+r+j+2)],
  K=Γ(w+r+1)/Γ(w+1).
Then P(τ≥n)~K n^-r, μ=(w+1)/(r−1) if r>1, else∞, as source. W_n white balls initial w white, one black. All definitions and pathwise results from preceding actual urn companion exact14207B; fixed-point uniqueness exact16193B. These are separately dual-audited and published. Credits: source Lemmas4.2–4.3 integer factorial conditional moment and denominator convergence under original assumptions; He WRS-P009553-v1 general deterministic calendar martingale; source computed π/beta pair already; new content exact phase outcome.

**Theorem.**
- 0<r<1: W_n/n converges a.s. and in all positive Lp, and its limiting law is exactly Beta(w,r+1) (not merely an unspecified positive multiple).
- r=1: W_n/n→0 a.s. and every positive Lp. In fact W_n (log n)^(1/(w+1))/n→strictly positive finite random variable almost surely. No claim its corrected limiting law is beta, or all annealed moments at corrected norm.
- r>1: W_n/n^λ→V∈(0,∞) almost surely, λ=μ/(μ+1)<1. Its distribution is unbounded and hence never the proposed scaled beta. More quantitatively let q=r/(1−λ)=r(μ+1), C=((μ+1)/μ)^λ. Then
  liminf_{x→∞} x^q P(V>x) ≥ K C^q w/(w+q) >0.
In particular E V^p=∞ for every p≥q. This is a lower tail bound from first immigration only, not matching asymptotic or finite lower-order moment guarantee. A stronger conditional limit is proved: as integers N→∞,
  Law(V/N^(1−λ) | τ_1=N) → Law(C B), B~Beta(w,1).
Therefore Example3.10 is true for all r<1, false for every r≥1, notwithstanding full fixed-point uniqueness (which does not force convergence to fixed points without hypotheses).

## 2. Tail and renewal model

Gamma ratio asymptotics give π_j~β Γ(w+r+1)/Γ(w) * j^(-r-1), hence tail K n^-r because β=r/w. Every π_j>0. This is also direct beta-geometric mixture: let B'~Beta(w+1,r) then π_j=E[(1−B') (B')^j] (check density constant), and Eτ=(w+1)/(r−1) when finite. Alternatively source formula directly. For r=1 exactly
  π_j=(w+1)/[(w+j+1)(w+j+2)], P(τ≥n)=(w+1)/(w+n+1).
Consequently Y=τ+1 obeys P(Y>t)=c/t+O(t^-2), c=w+1, for large t.

Recall pathwise D_n product and H_n=W_n/D_n→H positive, conditional gamma products. After calendar restarts with any integer initial total S≥a≥1 and white a, the new conditional normalized martingale limit H^(S,a) has conditional mean a and variance ≤a, uniformly in entire future calendar. Indeed its p=1 product normalized exactly1, and p=2 product each term (1+2/S_j)/(1+1/S_j)^2≤1, giving second moment≤a(a+1). This is classical source factorial moment plus direct martingale UI, and valid for arbitrary random restart counts after conditioning on updated state/environment. In particular H/a→1 in conditional probability uniformly as a→∞ (variance bound a). Future iid renewal sequence and future draw randomness independent of past until the first immigration; condition τ_1=N. Then before first immigration the first N draws follow ordinary Pólya with initial (w,1). White count W_N/N→d B~Beta(w,1), standard classical urn/de Finetti. At draw N all black arrivals with time N may be grouped: after the first added black, use future iid delays τ_2,τ_3,... starting anew with initial total S=N+w+2 and white a=W_N (any immediate future zero delays added at relative time0). The future calendar is independent of W_N. Its actual denominator Ḋ_t^(S) =∏(1+1/S'_j), S'_j=S+j+B'_j, where B'_j future renewal counts including zero arrivals. For every N, restarting scales n−N instead of n, no difference as n→∞. We may couple all shifts S on the same infinite future calendar to examine asymptotic of their normalizer.

## 3. Infinite mean r<1: remove the unknown scale

In this case μ∞ and criterion(I) in Q3.7 holds, since E min(Y,t)≍t^(1−r) (and source Thm1.3 heavy-tail regime). Thus W_n/n→V in all positive Lp and a.s., V∈(0,1] since W_n≤w+n. Their source convergence theorem and our full scale uniqueness identify V~c_0 Beta(w,r+1), some c_0>0, since the explicit UL coefficients yield ψ mixture normalized by divergent log potential at endpoint. Hence ess sup V=c_0≤1. We prove equality without computing mean moment from the original renewal process.

With future A'_j=Σ_{i≤j}(τ_{i+1}+1), Σ 1/A'_j finite a.s. by parent criterion. The exact denominator telescoping from restart gives
  L_S:=lim_{t→∞} Ḋ_t^(S)/t
     = (S+B'_0)^-1 ∏_{j>B'_0}(1+1/(S+A'_j−1))^-1
because S'_t/t→1. As S→∞, B'_0 finite a.s., and cumulative log of product→0 by dominated convergence on summable 1/A'_j; thus S L_S→1 a.s. on shared future calendar. Conditional on τ_1=N, a=W_N and future, V=L_S H^(S,a). Since a/N→d B positive, a→∞ in probability, and conditional Var(H/a)≤1/a, we obtain V | τ_1=N→d B. Here S/N→1 and S L_S→1; no independence of H and L required for Slutsky. For any ε>0 limiting law has positive probability >1−ε, so for all sufficiently large N with π_N>0 the actual event V>1−ε has positive probability under τ_1=N. Therefore ess sup V≥1−ε, all ε. This forces c_0=1 and exact beta law. No equal probability of very late first event needed for support; positive event suffices. In source notation θ=1/α.

## 4. Critical r=1: exact logarithmic correction

By Q3.7 criterion(I), truncated mean grows as c log t, so integral diverges and W_n/n→0 a.s./all positive Lp. We further compute a.s. logarithmic denominator. For iid Y≥1 with tail c/t+O(t^-2), A_j=Σ Y_i, for every j≥2 set a_j=c j log j. Claim
  Σ_{j≥2} E|1/A_j−1/a_j|<∞.                           (C)
Proof for sufficiently large j, ignoring finitely many early terms. Lower cutoff event E_j={A_j<a_j/2}. Use truncated sum of Y_i∧j whose mean equals j(c log j+O(1)) and variance ≤ j E[min(Y,j)^2] =O(j²); because E min(Y,t)=∫_0^t P(Y>s)ds=c log t+O(1), second moment integral O(t). This truncated sum≤A_j, so Chebyshev gives P(E_j)≤C/log²j. On E_j absolute reciprocal difference≤1/j+1/a_j=O(1/j), contribution O(1/(j log² j)).

On E_j^c use t_j=j log j and F_j={some Y_i>t_j, i≤j}, with P(F_j)≤C/log j. On F_j∩E_j^c reciprocal difference O(1/(j log j)), likewise summable expected contribution. Else A_j equals sum of Y_i∧t_j, whose mean is c j log j+O(j loglog j) and variance O(j² log j); E|A_truncated−a_j|≤C j(loglog j+sqrt(log j)). Denominator A_j a_j≥a_j²/2 on good event; hence contribution O(loglog j/(j log² j)+1/(j log^(3/2) j)), summable. All estimates uniform for large j; (C) follows. Tonelli now yields absolute convergence a.s. Consequently
   Σ_{j≤B_n} 1/A_j − (1/c) loglog B_n → finite random constant
by integral comparison for 1/(j log j). Also log B_n/log n→1 a.s. Indeed Eτ^p<∞ for every p<1; SLLN and subadditivity ∑τ_i under p-power yield T_j≤(Σ τ_i^p)^(1/p)=O(j^(1/p)) a.s., so B_n≥c_p n^p for all sufficiently large n. Upper B_n=n o(1) from infinite mean inversion (in particular ≤n eventually). Intersect countable p→1 and obtain exponent1; thus loglog B_n−loglog n→0. From exact (D') preceding denominator companion with S_n/n→1,
  D_n (log n)^(1/c)/n → finite strictly positive random variable.
Multiplying by H_n→positive proves critical assertion with c=w+1. No corrected-scale law identification.

## 5. Finite mean r>1: conditional late-arrival asymptotics and unbounded law

Now μ finite positive, Eτ^p finite for some p>1, hence LlogL condition holds. Q3.7 ensures V=lim W_n/n^λ positive finite a.s. Nevertheless we show unbounded support and polynomial lower tail.

For restart after first immigration at delay N, use S=N+w+2 and A'_j future sums. Set m=E(τ+1)=μ+1. There exists δ>0 such that |A'_j−m j|=O(j^(1−δ)) a.s., by Marcinkiewicz–Zygmund SLLN with some p∈(1,min(r,2)) (take exponent1/p<1; ordinary iid moment assumption exact). Hence Σ_j |A'_j−m j|/j²<∞ almost surely. The exact restart denominator telescoping gives, as t→∞,
  M_S:=lim_t Ḋ_t^(S)/t^λ
   = (1+1/μ)/(S+B'_0) × exp(−lim_t[Σ_{j=B'_0+1}^{B'_t} log(1+1/(S+A'_j−1))−(1/m)log t]).
The limit exists by Q3.7. To see its dependence on large S, extend sum to j≥1 (omit initial B'_0 terms causes O(B'_0/S)→0 a.s.) and replace log term by 1/(S+A'_j). For integer S≥2, A≥j, the log difference absolute O((S+j)^−2), total O(1/S). The shifted reciprocal difference
  Σ_{j≥1}|1/(S+A'_j)−1/(S+mj)|≤Σ |A'_j−mj|/j²<∞
and tends0 as S→∞ by dominated convergence. These error bounds apply at the limiting t as complete absolutely summable series. Finally deterministic sum
 Σ_{j=1}^B 1/(S+mj)=(1/m)[digamma(B+1+S/m)−digamma(1+S/m)].
As t∞ with B'_t∼t/μ, subtract (1/m)log t to get −(log μ+digamma(1+S/m))/m. Since digamma(1+S/m)=log(S/m)+o(1) as S→∞, exact expression gives
  S^λ M_S → (1+1/μ) μ^(1/m) m^(-1/m) = (m/μ)^λ = C
almost surely on shared future calendar. This is a genuine two-step limit: t→∞ defining M_S for each S, then S→∞; dominated series compares exact limits. No uniform t approximation assumed or needed.

Conditional on τ_1=N, V=M_S H^(S,a), a=W_N, and W_N/N→d B~Beta(w,1) with a→∞ in probability, so a+/− normalizer H/a→1 in probability by conditional variance. Together S/N→1 and M_S S^λ→C from above, we obtain
   Law(V/N^(1−λ)|τ_1=N)→ Law(C B).
Every π_N positive. Since C B positive, choose any c∈(0,C) and for all large N conditional probability V>c N^(1−λ) at least c'>0. Thus ess sup V infinite, contradicting every positive-scaled finite beta. For refined tail lower bound let n_x=x^(1/(1−λ)), q=r/(1−λ), fix 0<a_0<b_0<∞. Regular variation tail yields vague limit n_x^r Law(τ_1/n_x)→ K r u^-r−1 du on (0,∞). Conditional Z_N=V/N^(1−λ) converges in distribution to continuous CB, hence uniform convergence of its cdf to continuous cdf. On N/n_x∈[a_0,b_0], conditional test P(Z_N>(N/n_x)^−(1−λ)) converges uniformly to continuous function P(CB>u^−(1−λ)) (since minimum such N→∞). Hence
 liminf x^q P(V>x)≥∫_(a0,b0) K r u^-r−1 P(CB>u^−(1−λ))du.
Let endpoints extend to (0,∞) by monotone convergence; integrate indicator conditional on B to get K E(CB)^q=K C^q w/(w+q). Positive, finite. Tail integral yields infinite moments at all p≥q including equality logarithmic divergence. We do not infer regular variation of full V tail, whose other immigration delays can matter.

## 6. Exact source scope and prior

Source Eq3.4 and explicit Conjectural Example3.10 checked in both arXiv v2 PDF9–10 and journal source direct excerpt (published page10). Original authors compute candidate beta and μ, credit them; for r<1 they prove general limit via implicit mixtures, our previous fixed-point uniqueness gives shape and late-arrival argument exact scale. For r=1 and r>1 original conjectured positive beta fails as above. Generic inversion Conj3.2 allows further hypotheses; the counterexample confirms the caveat, does not disprove the source-convergence-regime inversion. Source Lemmas4.2 and4.3 establish conditional integer factorial moments and a.s. growth factor under p>1; He deterministic calendar WRS-P009553-v1 extensively overlaps normalization martingale, all credited; our Q3.7 sharp conditions and fixed point proof separately audited. Classical Beta ordinary urn and MZ SLLN prior, no first claim. 

Targeted conventional search exact phrase Conjectural Example 3.10 Pólya urn and author/power law/beta turned up original journal full statement and related reinforcement model only. Earlier direct WRS exact source 1607.03211 and broader authors/power bias locate only He deterministic calendar; direct Diderot 330 and Luminary 807 exact ID/Pekoz/Pólya urn/immigration no entries. Additional broad prior search of example aliases before public release recommended. Provisional distinct source phase answer, no public edits, no first historical-priority claim before review.