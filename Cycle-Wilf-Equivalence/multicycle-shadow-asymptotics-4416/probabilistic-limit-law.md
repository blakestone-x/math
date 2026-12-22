# Probabilistic shadow decomposition and log-cycle law for finite cycle-avoidance families

December22. Follow-on to independently audited exact shadow asymptotic [shadow asymptotics](theorem.md). Same assumptions: finite nonempty forbidden family Σ with minimum number cycles ℓ≥2, shadow family Δ by deleting ℓ−1 whole cycles, Δ_1 its single-cycle shadows, and E_Δ(1) finite. Call a cycle eligible if it contains some Δ_1 pattern. Put r=ℓ−1, q_j=probability a uniformly random cyclic permutation of j labels is eligible (1−q_j exponentially small). Let Π_n be uniform among Σ-cycle-avoiders.

**Theorem.** With probability 1−o(1), Π_n has exactly r eligible cycles and its remaining permutation cycle-avoids Δ. Standardize the remaining permutation, denoted R_n on this event (assign arbitrary dummy value off event). Its law converges in total variation on finite permutations to
\[
\Pr(R=\tau)=\frac{1}{|\tau|!\,E_\Delta(1)}
\]
for every Δ-avoider τ (zero otherwise). Meanwhile the largest eligible cycle has length n−o_P(n). If r≥2, the logarithms of the other r−1 eligible cycle lengths divided by log n, randomly ordered, converge jointly to independent Uniform[0,1] variables, asymptotically independent of R. In particular all eligible cycle lengths diverge in probability; the remainder is tight. For ℓ=2, r=1 and sole eligible cycle length n−|R_n|, no smaller cycle vector. This describes limit law, not a statement about exact finite-n decomposition for all avoiders.

## 1. Canonical subfamily and remainder law

The lower-bound canonical subfamily in the shadow theorem consists of a Δ-avoiding remainder and exactly r eligible cycles: these are precisely all eligible cycles, so decomposition unique. All such permutations avoid Σ and count asymptotically matches full avoidance count by the theorem; hence uniform avoiding permutation lies in this family with probability 1−o(1).

Let
\[
H(z)=\frac{1}{r!}\left(\sum_{j≥1}q_j z^j/j\right)^r,
\quad h_m=[z^m]H(z)
\sim\frac{(\log m)^{r-1}}{(r-1)!m}.
\]
The asymptotic follows earlier coefficient lemma because q_j=1−p_j with p_j exponential. Canonical family normalized count is [z^n]E_Δ(z)H(z)∼E_Δ(1)h_n. For any fixed Δ-avoiding τ of size j, its remainder event has normalized count h_{n−j}/j!: choose j remainder labels and force their standardized permutation τ, with eligible decomposition on other n−j labels. Thus probability under canonical law tends to 1/(j! E_Δ(1)) as h_{n−j}/h_n→1. These pointwise limits sum to 1 over countable finite permutations (by E_Δ(1)); pointwise convergence of probability masses to a probability distribution implies total variation convergence, by finite cutoff of limiting mass. Canonical event complement o(1) transfers this to Π_n.

## 2. One giant eligible cycle and harmonic smaller lengths

Condition on a fixed standardized remainder τ of size j, canonical event. Put m=n−j. The eligible cycles form a uniform permutation of remaining labels among permutations with exactly r eligible cycles. For randomly ordering its r cycles, the ordered length vector (d_1,…,d_r), sum m, has probability
\[
\frac{\prod_i q_{d_i}/d_i}{r! h_m};
\]
this follows from labelled cycle species, or choose ordered disjoint supports and multiply eligible cyclic counts q_d(d−1)! for each support, then divide by r! multiplicity of ordering. For r=1 the length is m, done. Assume r≥2.

For any fixed δ>0 the probability two lengths are ≥δ m tends to zero. Bound numerator summed over a prescribed two indices by
\[
\sum_{u,v≥δm,u+v≤m}\frac{1}{u v}\,[z^{m-u-v}]L(z)^{r-2}.
\]
For fixed b=m−u−v there are at most m choices, each UV reciprocal≤1/(δ²m²), so sum≤(δ²m)^{-1} Σ_{b≤m}[z^b]L^{r−2}. The latter ≤(Σ_{k=1}^m1/k)^{r−2}=O(log^{r−2}m) (for r=2 take L^0=1). Divide by r!h_m of order log^{r−1}m/m, and finite union over pairs gives O(1/log m). Hence largest length is m−o_P(m): if ≤(1−η)m then another length at least η m/(r−1), while largest≥m/r. In particular unique largest w.p.1−o(1).

For randomly ordered lengths of the r−1 smaller cycles on this unique-largest event, the probability mass (subprobability off ties) of tuple k=(k_1,…,k_s), s=r−1, S=Σ k_i, is
\[
\mu_m(k)= \frac{\prod_{i=1}^s (q_{k_i}/k_i)\,(q_{m-S}/(m-S))}
{(r-1)!h_m}\,
{\bf1}_{S<m,\ m-S>\max_i k_i}.
\]
Reason: in an ordered r-tuple the giant may occupy any of r positions, and removing it preserves a uniformly randomized order of the other cycles. Compare with independent variables K_i of law ν_m(k)= (q_k/k)/J_m for 1≤k≤m, J_m=Σ_{a≤m}q_a/a =log m+O(1). Terms with q_k=0 have zero probability in either law. Under ν_m^{⊗s}, S/m→0 in probability: for each fixed ε>0, P(K_i≥ε m)=O(1/log m) by harmonic sum bound. Thus indicator above tends one, q_{m−S}→1, and the density ratio
\[
\frac{\mu_m(k)}{\nu_m^{\otimes s}(k)}
= \frac{J_m^s q_{m-S}}{(m-S)(r-1)!h_m}
{\bf1}_{S<m,\ m-S>\max_i k_i}
\]
tends to 1 in reference probability, using (r−1)!h_m∼(log m)^s/m. Its integral is μ_m total mass→1 (unique-largest event). These imply total variation difference →0: integral of min(1,density)→1 by boundedness and convergence in probability, then L1 difference =1+μ_m mass−2 overlap→0. Completing arbitrary values off unique-largest event costs o(1). Under ν_m, for 0<u<1, P(log K_i/log m≤u)=J_{⌊m^u⌋}/J_m→u, and the endpoint limits correct; hence independent log size limit Uniform[0,1]. Since root law tight, m=n−j and log m/log n→1 for each fixed j, so log n normalization same.

For asymptotic independence from R_n, conditional smaller-vector law just shown depends only on m=n−j, not actual τ. For every fixed τ it tends to same uniform product law; combine with pointwise remainder law and finite high-probability cutoff (tightness) to obtain joint product limit. Largest length n−o_P(n) since tight j, and uniform limiting log sizes imply all smaller eligible lengths diverge in probability (for fixed K, bound by any ε>0 log threshold for large n, then send ε↓0). Off canonical event o(1) has no effect on bounded distribution tests. No stronger finite-n independence or uniformity over growing Σ asserted.

**Status:** direct probabilistic consequence of shadow theorem, with explicit new joint distribution and total variation. Independent internal cold audit passed. No external announcement.
