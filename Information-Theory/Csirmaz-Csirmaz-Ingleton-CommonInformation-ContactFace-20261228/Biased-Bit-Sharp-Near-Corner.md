# Sharp near-corner law of the zero-height Ingleton boundary for every Bernoulli source

Internally audited companion to the same program, not a full resolution of Conjecture 2. Independent mathematical and source review passed; external novelty remains provisional.

Source arXiv:2612.04559v3 (22 Dec2026), https://arxiv.org/pdf/2612.04559v3 , §7 printed pp26–27 (PDF indices25–26), Conjecture2 predicts complete fair-bit lower envelope and in particular the curved zero-height boundary parametrized by αβ=1/2. The fair-bit pair is the symmetric erasure law with parameter 1/2, where A and B determine each other. Conjecture3's strict ordinary-versus-stabilized inequality is ALREADY attributed in v3 footnote1 to T. Correia and S. Riis; Correia's reference12 DOI10.5281/zenodo.25021542, title *Stabilization strictly enlarges the Ingleton region of a fair bit*, v2.1. The full Correia note could not be retrieved via web tool, so whether the following asymptotic overlaps must be checked before novelty attribution. Focused direct searches for Ingleton region near-corner, entropy tradeoff independent binary variables, and rectangle rearrangement did not establish exact previous asymptotic. Parent fixed source and repo gate earlier (live source-ID code search no match). Here θ denotes Bernoulli bias, NOT symmetric-erasure parameter.

## Theorem

Let Z be Bernoulli(θ), fixed θ∈(0,1), with natural log entropies. For x≥0 define
`M_θ(x)=sup{I(Z;D): H(Z|C)≤x, I(C;D)=0}`,
where C,D finite arbitrary auxiliary alphabets extending Z. The same value asymptotically is obtained if the constraint I(C;D)=0 is replaced by membership of the closed ordinary Ingleton region of (Z,Z) on its zero-height slice (so original finite witnesses need only approach independence). Then, as x↓0,
`M_θ(x) ∼ c_θ x/log(1/x),quad c_θ=max{−log(1−θ)/θ,−log θ/(1−θ)}.` (1)

Thus the least y attainable with zero-height and first coordinate ≤x is
`H(Z)−(c_θ+o(1)) x/log(1/x).`
In particular for a fair common bit θ=1/2 the constant is 2log2, exactly the near-(0,log2) expansion of the conjectured curve in the source Conjecture2; the reflected corner follows by symmetry in the two auxiliaries. This is a sharp asymptotic, not a full formula throughout the square.

## Upper bound

Write h(t)=−t log t−(1−t)log(1−t). Consider any finite law with C,D independent, Z~Bernoulli(θ), and H(Z|C)≤x with x small. Let G(C)∈{0,1} be a maximum-posterior predictor of Z (arbitrary deterministic tie resolution). Let r(C)=P(Z≠G(C)|C), so 0≤r≤1/2. Then E h(r)=H(Z|C)≤x, and by concavity of h between 0 and 1/2,
`e:=P(Z≠G) = E r ≤ x/(2log2).` (2)

Set L=log(1/x) and ε=xL², valid ε∈(0,1/2) for all sufficiently small x. Split C-values into good (r≤ε) and bad (r>ε). The total good error e_g satisfies
`e_g=E[r 1_good] ≤ x/log(1/ε),`
since h(r)≥r log(1/r)≥r log(1/ε) on the good set, including r=0 by continuity. The mass B of the bad set satisfies
`B ≤ x/h(ε) = O(L^{-3}),`
because h is increasing on [0,1/2] and h(ε)≥ε log(1/ε)=xL²(L−2log L). Let e_b=e−e_g.

For each outcome of D decompose the posterior displacement:
`P(Z=1|D)−θ = g(D)+b(D)+δ,`
where
`g(D)=E[(Z−G)1_good|D],quad b(D)=E[(Z−G)1_bad|D],quad δ=E G−θ.`
This is exact because C⊥D implies E[G|D]=EG. By conditional Jensen and (2),
`E|g|≤e_g,quad E|b|≤e_b,quad |b(D)|≤P(bad|D)=B,quad |δ|≤e.`
Consequently for s(D)=b(D)+δ,
`||s||_∞≤B+e=o(1),quad E s²≤2B e_b+2e²=O(xL^{-3}+x²)=o(x/L).` (3)

The mutual information is E F_θ(g+s), where
`F_θ(t)=D(Bern(θ+t)||Bern(θ)),quad -θ≤t≤1−θ.`
This function is convex, finite continuous on the full interval, smooth in a neighborhood of 0 with F_θ(0)=F'_θ(0)=0 (including for biased θ). In particular F_θ(s)≤C_θ s² for |s| small. For any such s and any t in the full interval, convexity and the secant chords from s to the two endpoints give
`F_θ(t) ≤ F_θ(s)+ K_θ(s)|t−s|,`
where
`K_θ(s)=max{0,[F_θ(−θ)−F_θ(s)]/(θ+s),[F_θ(1−θ)−F_θ(s)]/(1−θ−s)}.`
Indeed if t≤s write t as convex combination of −θ and s; if t≥s use s and 1−θ. As s→0, K_θ(s)→c_θ, because F_θ(−θ)=−log(1−θ) and F_θ(1−θ)=−log θ. Since ||s||∞→0 from (3), uniformly in all alphabets and admissible laws,
`I(Z;D)≤C_θ E s²+(c_θ+o(1))E|g|≤o(x/L)+(c_θ+o(1))x/(L−2log L)=(c_θ+o(1))x/L.`
All constants may depend on fixed θ but not auxiliary alphabet sizes or conditional laws. Nothing assumes Z is a deterministic function of the auxiliaries.

## Lower bound and exact leading constant

Take independent binary C,D with P(C=1)=θ/(1−t), P(D=1)=1−t for t>0 small enough that θ/(1−t)≤1; put Z=1 exactly when C=D=1. This yields P(Z=1)=θ and C⊥D. Direct calculation gives
`H(Z|C)=θ h(t)/(1−t) ∼ θ t log(1/t),`
`I(Z;D)=h(θ)−(1−t)h(θ/(1−t))=−t log(1−θ)+O_θ(t²).`
The expansion uses h(θ)−θ h'(θ)=−log(1−θ). For t→0, x=θ h(t)/(1−t) is continuous strictly increasing (both h(t) and (1−t)^−1 increase for t<1/2) and log(1/x)∼log(1/t). Therefore this construction for every sufficiently small x attains the constant −log(1−θ)/θ. Replacing Z by its complement and using the same construction with bias 1−θ attains −logθ/(1−θ). Choose the larger, proving (1). For θ=1/2 the two match and exactly realize the independent-boundary αβ=1/2 witnesses of the source, so the construction itself is prior; the novelty candidate is the matching universal asymptotic upper bound.

## Closed ordinary-region convention

The preceding finite-witness upper bound also applies to the source's closure on z=0 even with arbitrary auxiliary alphabet growth. Suppose (x',y,0) belongs to W(Z,Z), where 0≤x'≤x. Take finite joint laws P_n with fixed Z marginal and triplets tending to that point. By Pinsker the CD marginal is at TV distance o(1) from its product marginal. Replace its CD marginal by the product and retain the conditional law Z|CD wherever defined, assigning arbitrary conditional distributions at originally zero cells. The resulting law Q_n has independent auxiliaries and differs in TV by exactly the CD-marginal TV (or at most it), since the same conditionals are used on each cell with common positive mass. Its Z marginal bias θ_n→θ. If θ_n>θ, randomly flip a 1 of Z to 0 with conditional probability (θ_n−θ)/θ_n; if θ_n<θ similarly flip a 0 to 1 with probability (θ−θ_n)/(1−θ_n). The flips can be independent of everything else given Z. This keeps C,D independent, resets bias exactly to θ, and changes the joint law by TV at most |θ_n−θ|→0. Thus we now have finite witnesses with fixed θ, exactly independent auxiliaries, H(Z|C_n)→x', H(Z|D_n)→y. Conditional entropy with fixed binary first alphabet is uniformly TV-continuous independent conditioning-alphabet size, as justified by the common-component mixture coupling in parent §4 (exact15866B manuscript); thus both convergences are valid.

For any fixed small x>0 and target x'≤x, one may apply the upper proof with the deterministic threshold ε=x log²(1/x) to these approximants: replace x on the right side of the e_g,B,e bounds by their actual H(Z|C_n). Passing n→∞ recovers the same inequalities with bound x. In particular no uncontrolled o(1) relative to x is used: one passes to the limit at each target x first and only afterwards takes x→0. The same universal asymptotic upper holds on the closed slice; exact finite rectangle witnesses yield the lower. This also covers any finite pair sharing a deterministic common bit Z and conditionally independent given Z by the parent lower-envelope reduction.

## Scope and optional interpretation

This determines the corner expansion under z=0 only, not the complete fair-bit Conjecture2 and not an exact finite-x threshold. The fair-bit zero-gap strict result is already prior Correia–Riis, and the explicit lower construction is the source conjecture witness. This upper bound uses a distinct MAP-error decomposition separating small errors, which carry entropy cost x log-scale, from relatively ambiguous rows, which occupy too little unconditional mass to contribute leading mutual information to an independent description. The source's independent-rectangle boundary near the corner therefore has its predicted sharp leading coefficient, even among arbitrarily large auxiliary alphabets and their closure. No formal Lean verification asserted.
