# Mandatory editorial: exact unit population factor in Fang–Trinas rare return clock

Applies to primary rare-return probability candidate exact13964 B `Fang-Trinas-TrainedElephantWalk-Superdiffusive-AllRareTrainingStrengths-Exact-Saddlepoint-ReturnProbability-ModerateLargeDeviation-BranchingCompanion-20261229.md` and conditional clock exact13248 B `Fang-Trinas-TrainedElephantWalk-Superdiffusive-AllRareTrainingStrengths-Exact-Conditional-FirstReturnClock-Frechet-BranchingLaplaceCorrection-Companion-20261229.md`. Energy independent cold reviewer discovered the following simplification; credit that audit. Both manuscripts should retain their prior source credit and frozen originals, with this precise correction applied on release. Primary rare-return formula (1) unchanged; conditional-clock statement is sharpened.

## Exact identity

For one ancestor, Y=lim e^(−h)N_h is Exp(1), independent of the entire discrete jump skeleton: the rate at population n is n, independent of all parent/child color choices, so choose independent exponential holding times and independent skeleton randomness. The limit W of the signed continuous martingale is Y^a L, where L=lim S_n/n^a is a measurable function of that skeleton. Indeed, N_h→∞ a.s. and W_h=(e^(−h)N_h)^a (S_{N_h}/N_h^a); the same identity gives existence of L from W and positive Y independent of the skeleton. Thus Y and L are independent (not Y and W).

For every interior MGF argument u and fixed finite L=l, integration of the derivative of y exp(−y+u l y^a) on (0,∞) gives zero at both endpoints: a<1 ensures exponential decay at infinity even if ul>0. Consequently conditional on L and integrating Y~Exp(1),

E[Y e^(u W)|L]=E[e^(uW)(1+a u W)|L].

Take expectation; all terms integrable using exponential-margin Hölder, the Exp(1) moments and M finite on an open interval. Hence

r(u)=E[Y e^(uW)]/M(u)=1+a u (log M)'(u).

At the saddle −tθ,

rθ=((1+θ)/2)r(−tθ)+((1−θ)/2)r(tθ)
=1−a tθ Λθ'(−tθ)=1.

No claim that r(u)=1 for every u; only its weighted saddle combination is exactly one. Same argument at θ=0.

## Mandatory exact text replacements in conditional-clock companion

- §1: keep r(u) as an intermediate transform in the analytic correction, but replace the sentence asserting only boundedness of rθ by the identity rθ=1 proved above. Replace normalization B_k by
  **B_k = k [k tθ²/(2δ)]^(1/δ)**.
  If |x|=k, B_k=k^(1+1/δ)(t1²/(2δ))^(1/δ). If |x|=o(k), the unchanged equivalent is k[δ x²/(2k)]^(1/δ).
- §2: unchanged finite-time analytic identity (3) and its derivative bounds. Add the identity rθ=1 after deriving r.
- §3: replace rθ by one in (4) and (6): the conditional continuous-clock centered CDF tends exp{−e^(−δs)/(2δ)}.
- §4: replace entire conditional-bias concentration argument with the following simpler paragraph and sandwich. With k ancestors, the total clock is independent of the entire trained jump skeleton, hence independent of the event τ0<∞. Under that conditioning N_h remains Yule started at k, with E[e^(−h)N_h]=k and Var(e^(−h)N_h)=k(1−e^(−h))≤k. Therefore N_h/(k e^h)→1 in conditional probability, uniformly in deterministic h (including moving h_k(s)); union bound over two times. Set c=1/(2δ), s(y)=log y+δ^−1 log c. At h_k(s(y)±η), N_h/B_k→y e^(±η). The same monotone sandwich of actual first hit τ_discrete=N_{τ_CT} gives limiting conditional CDF exp(−y^−δ). No event weighting or clock-size bias remains.
- Scope paragraph: DELETE both statements that rθ is a nontrivial population bias and that replacing it by one is unjustified. Correct: exact independence of total clock from skeleton and weighted-saddle cancellation yield unit factor; no conditional bias. The finite-time Laplace correction remains essential to identify clock law.
- Primary companion §2 optional clarification: Yule clock is independent of combined k-color skeleton too, as rate determined only by population. No change to primary statement or proof.

This is a correction/simplification of the expression, not a change in the original implicit numerical predictions (its rθ was already mathematically one). No conditional moments, moving-p, path law or planar claims. Exact source credit and two independent audits remain required.