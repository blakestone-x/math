# All finite common sources: sharp zero-height near-corner law and rarest-atom coefficient

Internally audited companion; no new named conjecture count. Extends exact8486B biased-bit zero-height corner and complements exact13044B all-finite fixed-side strip. Independent cold mathematical review and director reconstruction passed; external priority provisional.

Primary source arXiv:2612.04559v3 https://arxiv.org/pdf/2612.04559v3 §7 fair-bit Conjecture2; its independent rectangle witness is prior, as are Correia/Riis strict stabilization credited in v3 p27 footnote1. Full Correia note DOI10.5281/zenodo.25021542 unavailable, exact scope caution retained. We do not claim full Conj2. General finite-source corner constant is the candidate contribution.

## Statement

Let Z have positive finite law p=(p_i)_{i=1}^m, m≥2, H>0, natural logs. Among arbitrary finite auxiliaries with I(C;D)=0 and H(Z|C)≤x,
`sup I(Z;D) ∼ C_p x/log(1/x),quad C_p=max_i log(1/p_i)/(1−p_i)=log(1/p_min)/(1−p_min),` (1)
as x↓0. The same sharp asymptotic holds for the closed ordinary Ingleton zero-height slice of (Z,Z) and any finite pair with deterministic common Z and conditional independence given Z (parent equivalence). Thus the minimum second coordinate at zero height and first coordinate at most x is H−(C_p+o(1))x/log(1/x). For a biased bit this reduces to exact8486B coefficient; at a fair bit it is 2log2. For m≥3 this determines the full finite-alphabet near-corner law in the endpoint y→H not covered by fixed-side strip.

## Proof of sharp upper bound

Let C,D be independent, and choose MAP predictor G(C)∈[m] with conditional error r(C)=1−max_i P(Z=i|C). For any probability vector v, H(v)≥−log max_i v_i ≥1−max_i v_i, so the mean error e=E r≤x. Also H(v)≥h(r) by separating the MAP state from all others. Put L=log(1/x), ε=xL², split C rows into good r≤ε and bad r>ε. Then
`e_g=E[r 1_good]≤x/log(1/ε),quad B=P(bad)≤e/ε≤L^{-2}.`
Indeed for good rows h(r)≥r log(1/ε); the bad bound follows directly from Markov. Write e_b=e−e_g≤x.

Use vector coordinate basis E_i∈R^m and define posterior deviation
`q(D)−p=g(D)+b(D)+δ,`
where q(D)=(P(Z=i|D))_i, g=E[(E_Z−E_G)1_good|D], b=E[(E_Z−E_G)1_bad|D], δ=E E_G−p. This identity holds because G(C) is independent of D. All three vectors sum to zero. For zero-sum v use |v|_TV=(1/2)Σ_i|v_i|. A misclassified outcome contributes a vector of TV exactly1, and a correctly classified one contributes0. Hence
`E|g|_TV≤e_g,quad E|b|_TV≤e_b,quad || |b|_TV ||∞≤P(bad|D)=B,quad |δ|_TV≤e.`
Set s=b+δ; its entries tend uniformly to zero, so a=p+s is a probability vector with positive entries for small x. Moreover
`E||s||²_2 ≤4 E|s|²_TV ≤8(B e_b+e²)=O(x/L²+x²)=o(x/L).`

Each φ_i(t)=t log(t/p_i), t∈[0,1], extended continuously at 0, is convex. For q_i=a_i+g_i, if g_i≥0 its value lies below the secant from a_i to1, so
`φ_i(q_i)≤φ_i(a_i)+[(log(1/p_i)−φ_i(a_i))/(1−a_i)] g_i.`
Uniformly for a_i→p_i, bracket tends to log(1/p_i)/(1−p_i). If g_i≤0, use secant from a_i to0 to get
`φ_i(q_i)≤φ_i(a_i)−log(a_i/p_i)|g_i|≤φ_i(a_i)+o(1)|g_i|.`
Here p fixed positive finite law, all errors uniform over alphabets. Since g sums zero, Σ_{i:g_i>0}g_i=Σ_{i:g_i<0}|g_i|=|g|_TV. Also Σ_i φ_i(p_i+s_i)=O_p(||s||²_2), because the linear Taylor terms Σ s_i vanish. Summing and integrating,
`I(Z;D)=E KL(q(D)||p)≤O_p(E||s||²)+(C_p+o(1))E|g|_TV≤o(x/L)+(C_p+o(1))x/(L−2log L).`
This proves the sharp upper bound, independent of auxiliary alphabets and without deterministic reconstruction assumptions. The function t↦log(1/t)/(1−t) is strictly decreasing for t∈(0,1) (differentiate or compare −log t< (1−t)/t), so the maximum uses a rarest atom.

## Matching witness

Pick atom i minimizing p_i. For small t∈(0,p_i), draw independent D~Bernoulli(t) and C with law q'_i=(p_i−t)/(1−t), q'_j=p_j/(1−t) for j≠i. Set Z=C if D=0, and Z=i if D=1. Then Z has exactly the prescribed law. Given C=i the outcome is always i; given C≠i, its two possible outcomes have probabilities 1−t,t. Thus
`H(Z|C)=(1−p_i) h(t)/(1−t)∼(1−p_i)t log(1/t).`
This expression continuous strictly increases from zero for small t, so every sufficiently small target x is attained. Also
`I(Z;D)=t KL(E_i||p)+(1−t) KL(q'||p)=t log(1/p_i)+O_p(t²),`
since q'−p=O(t) and KL is quadratic near p. Therefore t∼x/[(1−p_i)log(1/x)] and the attained coefficient is C_p exactly. This specializes the earlier biased-bit rectangle witness.

## Closure and common-information extension

For any finite joint approximants with fixed Z law p and I(C;D)→0, replace the CD marginal by product of its two marginals while retaining existing Z|CD conditional probabilities (choose arbitrary at previously zero cells). Total variation changes by at most sqrt(I(C;D)/2) by Pinsker. Resulting C,D independent, Z marginal p_n→p in TV. Couple p_n with p at TV discrepancy, resample Z' conditionally on original Z according to that fixed finite-alphabet coupling, independent of C,D given Z. This restores exact law p with probability of changing Z at most TV(p_n,p) and leaves C,D independent. By the fixed finite-alphabet conditional entropy continuity bound proved in parent exact15866B §4, both H(Z|C),H(Z|D) change by o(1) even when auxiliary alphabets grow. Apply the uniform upper bound at each fixed small target x to these approximants first, then x↓0, or select diagonal approximants with entropy errors o(x/log(1/x)); thus the bound applies to closed slice without assuming its witnesses are finite. The lower exact witnesses are already finite and independent. General deterministic common-information pairs reduce via their lower-envelope equality from the same parent.

No assertion about full non-small-x envelope, no remaining full fair-bit conjecture claim. No formal Lean check asserted.
