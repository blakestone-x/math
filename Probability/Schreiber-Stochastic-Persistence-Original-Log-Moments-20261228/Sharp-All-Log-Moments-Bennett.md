# All q>1 sharp logarithmic persistence and local-extinction confidence, including q>2 endpoint

Two independent mathematical audits passed for this same-program editorial. The exact primary Conj3 and Conj5 companion proofs are frozen separately:
- Schreiber-Benaim-Atchade-StochasticPersistence-Conjecture3-Full-OriginalSecondLogMoment-AllPAboveOne-Exact-Sharp-LogTail-EndPointUniformIntegrabilityCounterexample-DyadicMartingaleExcursions-Review-20261229.md (20612B).
- Schreiber-Benaim-StochasticExtinction-Conjecture5-Literal-Irreducibility-Counterexample-Exact-Accessibility-Iff-AllLogMomentsAboveOne-Companion-20261229.md (12871B).
The present short note extends both explicit quantitative rates to every q>2 with a sharp exponent, not just q=2 fallback or exponent slack. Independent prior-lane suggested conditional Bennett truncation; this proof elaborates it. This is a known martingale concentration mechanism, not a new universal Bennett inequality; Pemantle–Rosenthal 1999 Thm1 moments r<q−1 and Nagaev/Fuk–Nagaev truncation prior credited.

## The exact local martingale bound

Suppose conditional E|D_j|^q≤C for centered martingale differences, q>2. For any deterministic interval of L≤2k increments and x≥k, x sufficiently large, and any fixed c>0,
 P{max_{l≤L}|Σ_{j≤l} D_j|≥c x}≤C_c [k x^−q+(k/x²)^A],       (1)
for any fixed A>0. Constants depend on q,A,c and C but not k,x or interval. No independence assumed.

Choose K sufficiently large depending on A,c, let H=x/K. Probability of any increment exceeding H in absolute value ≤2C k H^−q, by conditional union bound. Truncate at H and center D'_j=D_j1_{|D_j|≤H}−E(D_j1_{|D_j|≤H}|F_{j−1}). On no cut the cumulative difference in any prefix in absolute value ≤2C k H^(1−q)≤2C K^(q−1) x^(2−q)=o(1), in particular ≤c x/2 for x large. Conditional centered truncated variances ≤C_2 uniformly since q>2, and |D'_j|≤2H=b.

For clarity the bounded-martingale Bennett inequality follows directly from exp(θ y)≤1+θ y+(y²/b²)(e^{θb}−1−θb) for y≤b (including negative y; the function (e^z−1−z)/z² is increasing on the real line, shown by its integral representation ∫_0^1(1−u)e^{uz}du). Thus exp(θ Σ D'_j−j C_2 (e^{θb}−1−θb)/b²) is a nonnegative supermartingale. Optional stopping at first crossing of a fixed u and Markov inequality gives
 P(max_{l≤L} Σ D'_j≥u) ≤ exp(−LC_2/b² h(bu/(LC_2))),
 h(s)=(1+s)log(1+s)−s.
Take u=c x/2, b=2x/K, L≤2k. Since h(s)≥(s/2)log(1+s) for s≥0 (differentiate both sides or use log(1+s)≥2s/(2+s)), exponent magnitude at least (cK/8) log(1+c x²/(2K C_2 k)). Take K so cK/8≥A. Then probability ≤C (k/x²)^A. Apply to negative increments too, add union cut probability and obtain (1). Zero variance case immediate.

## Application to both parent problems

In Conj3 last-low-visit proof, for each dyadic k=2^j backward horizon (possibly truncated by initial time), event V_n>R implies maximum absolute martingale excursion in deterministic interval of length≤2k is ≥c(R+k) after losing factor2. Put x=R+k in (1). For Conj5 exit from initial V=J+R, same bound applies on forward dyadic windows, with required negative deviation R+δτ≥c(R+k). In both cases sum over k:
 Σ k(R+k)^−q ≤ C R^(1−q),
 Σ [k/(R+k)²]^A ≤ C_A R^−A.
Choose A≥q−1. For Conj3 no-low-visit event probability tends0 by earlier q=2 martingale bound, and finite-time remainder log increment tail O(R^−q) by original q moment. Consequently for all q>1 under exact weak-log hypotheses, the explicit persistence rate becomes
 limsup_n P_x(min_i X_n^i≤η)≤C [log(1/η)]^(1−q).
For Conj5 with V as in its theorem, local probability of eventual exponential-product extinction is ≥1−C(V(x)−J)^(1−q) for all q>1. No claim on moment integrability at critical q−1, only tail upper.

The persistence logarithmic power is genuinely sharp for every q>1, including q>2, by the same scalar Lindley example in Conj3 §5: choose J≥0 iid with E J<1, E J^q<∞, P(J>t)~c t^−q(log t)^−2. Then Y=−logX follows Y'=(Y+J−1)_+, its stationary maximum satisfies P(Y>R)~c/[(1−EJ)(q−1)] R^(1−q)(log R)^−2 by classical Veraverbeke theorem, or elementary single-big-jump lower suffices. Thus no better power holds uniformly over the q-moment class. For extinction the same optimal power can be verified on scalar process Y'=(Y+1−J)_+ with V=Y and X=e^−Y: eventual exponential extinction probability actually1 for all initial under positive mean upward drift (reflection cannot prevent). Therefore do not assert local eventual-extinction confidence is worst-case sharp by that example. The exact q−1 exponent is proved as an upper bound on return-to-low probability; standard random-walk ruin examples can saturate it, but no separate optimality of extinction event claimed here.
