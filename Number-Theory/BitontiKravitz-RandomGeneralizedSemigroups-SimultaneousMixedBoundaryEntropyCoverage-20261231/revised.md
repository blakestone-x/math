# Simultaneous coverage away from the mixed boundary-layer entropy transition

## Statement and antecedents

Fix k≥1, s≥0, d=k+s, and let A_p be the independent Bernoulli(p) selection of nonzero lattice vectors in the nonnegative integer orthant. Write M_p for the monoid S_p=⟨A_p⟩ (unrestricted summands) or the finite subset sums F_p (distinct summands). Put L=log(1/p), and for x∈ℤ_{≥0}^k and y∈ℤ_{≥0}^s use the parameters

    c_p(x)=∏_i x_i/(p^{-1}L^{k+1}),    γ_p(y)=y/L.

The preceding companion *Sharp mixed boundary-layer entropy thresholds for random semigroups and distinct subset sums* proves that if min x_i/L→∞, c_p→c>0 and γ_p→γ≥0 finite, then the target belongs to M_p with probability tending to one or zero according as E_M(c,γ)>1 or E_M(c,γ)<1. Here E_M is the explicit mixed entropy dual

    E_M(c,γ)=inf_{λ_i>0, θ_j>0}
     [ Σ_i λ_i + θ·γ + c Σ_{v∈ℤ_{≥0}^s} ∫_{ℝ_+^k}
                                 g_M(λ·u+θ·v) du],

with g_S(z)=−log(1−e^{-z}) and g_F(z)=log(1+e^{-z}). Zero γ coordinates can be deleted from the infimum and summation; E is jointly continuous for c>0 and finite γ≥0, and a unique continuous critical surface C_{k,M}(γ) satisfies E_M(C_{k,M}(γ),γ)=1. Those results are used here, not re-claimed.

Our earlier manuscript *Simultaneous sharp interior coverage of random distinct subset sums by high collision moments* establishes the high-moment actual-site collision method when all coordinates are long. Bitonti–Kravitz, arXiv:2604.24891v1, Proposition 3.6 pp.12–13, already uses fresh exact residuals for simultaneous coverage at an unspecified large constant, and their §5.3 asks about sharpening constants and pointwise transition. The only new claim here is uniform simultaneous mixed-boundary coverage at the sharp variational margin, including a compact family of short-coordinate parameters that may approach zero.

**Theorem.** Fix 0<a<b<∞, Γ<∞, δ>0, and a deterministic g(p)>0 with g(p)→∞. For either model, with probability tending to one every integer target (x,y) satisfying

    min_i x_i ≥ L g(p),    a≤c_p(x)≤b,
    0≤γ_{p,j}(y)≤Γ  (all j),
    E_M(c_p(x),γ_p(y)) ≥ 1+δ                              (1)

belongs to M_p.

Equivalently, on any compact parameter family bounded a positive distance above the continuous critical surface, the pointwise upper theorem may be made simultaneous over all those varying integer targets. This statement retains an explicit compact positive product range and finite short-coordinate ratio bound, but requires no relative comparability among the long coordinates or among the nonnegative short coordinates. It makes no simultaneous lower nonmembership claim, which in general is false since selected generators can themselves be below the transition.

## 1. A finite collection of strict-budget entropy types

Enlarge the parameter family of (1) to the compact set

    K = {(c,γ): a/2≤c≤2b, 0≤γ_j≤Γ,
                      E_M(c,γ)≥1+δ/2}.

Compactness follows from the cited continuity, including at zero γ. If the initial family in (1) is empty the statement is trivial. We produce finitely many fixed type templates, each valid on a relative neighborhood of a point of K, and each with uniform positive margins in the required budgets.

Fix a center (c₀,γ₀)∈K. Delete the short coordinates j with γ₀,j=0 from the dual, and restrict the main type labels in those coordinates exactly to zero. For the positive-coordinate budgets, shrink long budgets from one to β<1 and every active short budget from γ₀,j to βγ₀,j, with β sufficiently close to one. At these reduced positive budgets the optimized entropy remains >1+δ/4 by continuity of the reduced positive-domain minimization. The mixed companion establishes this continuity by compact sublevel sets, and its derivative equations identify the minimizer's Gibbs coefficient means as exactly these shrunken budgets after integration and multiplication by c₀. When no short coordinates are active it uses the purely continuous variant.

As in that proof, restrict long coordinates to a fixed rectangle [α,R]^k, 0<α<R, and active short integer labels to a finite box; use binary coefficients in F or a sufficiently large finite geometric truncation {0,...,J} in S. Partition the long rectangle into finitely many half-open product bins, assigning each a fixed coefficient law calculated at the center and paired with one fixed short label. All coefficient probabilities, in particular zero and one, are positive in each retained bin. Let v_j denote long-bin volume, u_{ji} upper long-coordinate endpoints, z_{j,l} the fixed short label, m_j the mean and H_j its entropy. With a fixed margin η₀>0 sufficiently small, truncation and Riemann approximation give

    c₀∑ v_j u_{ji}m_j ≤1−5η₀       for every long i,
    c₀∑ v_j z_{j,l}m_j ≤(1−5η₀)γ₀,l  for every active short l,
    c₀∑ v_j H_j ≥1+5η₀.

Every omitted short label is zero identically. This follows from strict slack β<1 and the entropy margin; choose η₀ less than the available positive margins after finite approximation. Keep this template fixed as the parameters vary. By continuity of these finite expressions, on some relative neighborhood U of (c₀,γ₀) in K the same inequalities hold with 4η₀ instead of 5η₀ and with c,γ replacing c₀,γ₀. For active short coordinates choose U sufficiently small that their γ_l stay bounded below by a positive constant; no such condition is needed for the omitted labels, whose cost is exactly zero even when the nearby γ_l becomes positive. Hence the costly coordinates' budgets remain uniformly positive where used.

The neighborhoods U of the compact set K have a finite subcover. Fix the corresponding finite collection of templates, and choose common positive η less than or equal to the finitely many η₀'s, with η<1/4. Fixed truncation, bin volume/side length, R, coefficient probability and active-budget bounds may all be uniformly bounded using the finite set (take minima of positive quantities and maxima of finite ones). For each anchor in K pick one valid template by a fixed rule, independently of the Bernoulli choices. Thus uniformity at parameters approaching γ_l=0 follows from the finite cover and deletion, not an assertion of a uniformly bounded dual minimizer when some γ_l→0.

## 2. Local entropy code and high moments in the long directions

Consider a real long anchor x with parameter c=c_p(x) and an integer short anchor y with γ=y/L such that (c,γ)∈K and min x_i/L→∞ uniformly over anchors. Use its fixed template from Section 1. For each bin j take all lattice sites whose long scaled coordinates a_i L/x_i lie in that product bin, and whose short coordinates are the bin's exact labels z_j (including zeros for omitted coordinates). Distinct bins are disjoint. Their counts of integer sites satisfy

    V_j=(v_j+o(1))∏_i(x_i/L)=(c v_j+o(1))p^{-1}L,

uniformly, since all long side lengths grow and the collection of templates is finite. Each bin is a product of long integer intervals of cardinalities W_{ji}=Θ(x_i/L) with fixed short label; its selected count n_j has mean (c v_j+o(1))L. By Chernoff the counts obey fixed small relative tolerances with failure exp(−Ω(L)), uniformly. In particular each n_j=Θ(L), total n=O(L).

Condition on the individual bin counts. Uniformly order the selected sites in each bin and compare them to iid uniform actual long-coordinate site vectors sampled from that bin. Short labels are fixed. The without-replacement vs iid conditional failure is at most ∑ binom(n_j,2)/V_j=O(pL). In the iid comparison the long coordinates are independent within each vector, and all labeled slots are independent.

Prescribe in each bin the rounded empirical coefficient type of the chosen fixed law (floor each nonzero coefficient count, give the remainder to zero). Denote all profiles by P, N=|P|. Stirling and the strict margins of Section 1 give, on the good counts,

    log N≥(1+2η)L,
    S_{ω,i}≤(1−2η)x_i                      (each long i),
    S_{ω,l}≤(1−2η)y_l                      (active short l),
    S_{ω,l}=0                              (omitted short l)        (2)

for every actual main sum S_ω. Choose count tolerances sufficiently small and fixed to preserve these uniform margins, using the positive active-budget and finite-template bounds. For F every profile is binary and uses distinct selected vectors. In all models every empirical probability of coefficient zero and one stays bounded below by a fixed positive number.

Let H=N^{-2} times the number of ordered profile pairs with identical LONG-coordinate sums. We use the high-collision-moment argument of the earlier all-long companion, now in dimension k with deterministic short labels ignored. For every fixed positive integer r, in the iid actual-site comparison under good counts,

    E H^r ≤ C_r (p L^{-1-k/2})^r.                         (3)

For completeness, here is the exact adaptation. Sample r independent ordered profile pairs uniformly from P², and form the r×n integer matrix D of their coefficient differences, with entries bounded in absolute value by J, the maximum coefficient. Expanding H^r gives the expected probability over D of D A_long=0 in all r long-vector rows.

Fix any one bin, with Θ(L) slots. With probability 1−exp(−Ω_r(L)) over the sampled profile pairs, for each row i there are Θ(L) dedicated columns equal to the coordinate unit e_i of ℤ^r in that bin. Indeed, sample each of the 2r profile rows in that bin iid from its positive empirical type probabilities, then condition each on its exact type counts; the conditioning probability is at least a negative fixed power of L by the multinomial Stirling estimate. Before conditioning, the event that one pair has symbols (1,0) and all other pairs (0,0) has a fixed positive per-column probability; Chernoff and a finite union give exp(−Ω_r(L)) failure, which remains exponential after the polynomial conditioning. Dedicated column sets of the different rows are disjoint.

On this typical event condition on all sites except the dedicated slots. Each row's remaining equation specifies the sum of Θ(L) independent uniform vectors from the same long-coordinate product bin. For a sum of m iid discrete uniforms on a contiguous interval of W points, its maximum atom is ≤C/(W√m). For completeness, let φ(t)=W^{-1}Σ_{j=0}^{W−1}e^{ijt}, |t|≤π. For |t|≤π/W, the identity 1−|φ(t)|²=E[1−cos(t(U−U′))], with independent uniform U,U′, and 1−cos v≥2v²/π² for |v|≤π give 1−|φ(t)|²≥t²(W²−1)/(3π²). Hence |φ(t)|^m≤exp(−c m W²t²) there. For π/W≤|t|≤min(2π/W,π), the geometric sum gives |φ(t)|≤1/[W sin(π/(2W))]≤1/√2 for W≥2 (concavity of sine on [0,π/4]). For 2π/W≤|t|≤π, the same sum and sin(|t|/2)≥|t|/π give |φ(t)|≤π/(W|t|). Fourier inversion bounds every atom by (2π)^{-1}∫_{−π}^π|φ(t)|^m dt. The first region contributes O(1/(W√m)), the second O(2^{−m/2}/W), and for m≥2 the third at most O(2^{1−m}/[W(m−1)]) by extending its integral to infinity. The case m=1 is exact, and W=1 is trivial. This proves the uniform Fourier bound independently. All coordinate intervals here grow uniformly. Independent long coordinates and the disjoint dedicated sets therefore give probability of all r equations ≤(C p L^{-1-k/2})^r, since ∏W_{ji}=Θ(p^{-1}L). This uses only the long dimension k, not the full ambient dimension d.

For atypical full-rank D, choose r pivot columns so that conditioning on all other sites fixes their required long vectors uniquely over ℚ. The crude atom bound is (Cp/L)^r; multiplied by the exp(−Ω_r(L)) atypical fraction it is negligible relative to the preceding bound.

For rank q<r, each individual difference row has any fixed value with probability ≤1/N, since fixing one profile determines the other for that difference. A q-dimensional span contains at most (2J+1)^q integer vectors with coordinates in [−J,J]: choose q coordinates on which restriction is injective. Condition on any q independent basis rows and use independence of the others, then union bound over the finite basis choices. Thus rank q has probability at most binom(r,q)((2J+1)^q/N)^{r−q}. Pivot conditioning for q independent equations again gives probability ≤(Cp/L)^q. Since N≥exp((1+2η)L), the resulting bound

    C_r N^{−(r−q)} (p/L)^q

is exponentially smaller than (p L^{-1-k/2})^r. The case q=0 is included. Summing proves (3), uniformly over the count-good anchors and templates.

Let T be the number of distinct main LONG-coordinate sums. Cauchy–Schwarz on their multiplicities gives T≥1/H in the iid comparison, and then the identical relation for the actual-site sample. Markov applied to (3) implies H≤p L^{-1-k/4} with failure O_r(L^{-rk/4}). Transferring through the coupling and removing the count conditioning proves

    Pr(T≥p^{-1}L^{1+k/4})
       ≥ 1−O_r(L^{-rk/4})−O(pL)−exp(−Ω(L)).             (4)

Distinct long sums give distinct full sums, with no need to distinguish the possibly coinciding short-coordinate components. All obey (2). The constants are uniform because there are finitely many fixed templates, the long-side rounding is uniform and the positive margins are common.

## 3. Uniform residual repair over the long neighborhood for each exact short anchor

Fix τ∈(0,η/2). Expose all selections in the chosen complete main bins (and auxiliary labels) but none outside them. On the success event (4), choose a deterministic representative full sum for each attained distinct long sum. For each integer long target x' satisfying (1−τ)x_i≤x'_i≤(1+τ)x_i, use the SAME exact integer short anchor y. Each residual (x',y)−S_ω has long coordinates ≥(2η−τ)x_i and nonnegative short coordinates by (2); the omitted short coordinates are exactly the original y coordinates. Every residual long scaled coordinate is >η L, hence >R (the common finite maximum of all templates' upper long bounds) for small p. Therefore all residuals are outside the entire exposed main region. For each fixed target, distinct long sums yield distinct residual vectors. Conditional on the exposed information the residual selections are independent Bernoulli(p).

The conditional failure probability for each fixed target is at most exp(−pT)≤exp(−L^{1+k/4}). The number of integer long targets in this neighborhood, holding y fixed, is at most O(∏x_i)=O(p^{-1}L^{k+1}), uniformly because min x_i→∞ and c is compact. A union bound (no independence between different targets' residual lists required) shows that all these targets have a selected residual, with conditional error at most O(e^L L^{k+1}) exp(−L^{1+k/4}). Each such residual adds to its actual main sum to give the exact full target, with no repeated generator in F. Thus for each valid anchor (x,y) the probability of failure of its entire long neighborhood with fixed y is

    O_r(L^{-rk/4})+O(pL)+exp(−Ω(L))+o(L^{-K_0})

for every fixed K_0, uniformly. Choose once an integer r>4d/k, making this o(L^{-d}).

## 4. The finite grid and uniform simultaneous conclusion

The continuous function E is uniformly continuous on the compact parameter rectangle [a/2,2b]×[0,Γ]^s. Choose a fixed sufficiently small ω>0 with ω<τ, and such that for any c∈[a,b] and c'∈[c/(1+ω)^k,c] we have c'≥a/2 and

    |E_M(c',γ)−E_M(c,γ)| < δ/2

for every γ∈[0,Γ]^s. This is possible by uniform continuity and c bounded. All long coordinates of any target (1) lie between 1 and b p^{-1}L^{k+1}, since they are positive integers. Use real log-grid long anchors

    x_i=(1+ω)^{j_i},   0≤j_i≤ceil(log_{1+ω}(b p^{-1}L^{k+1})),

and all exact integer short anchors 0≤y_l≤floor(ΓL). Round each target's long coordinates down to this nearest log-grid anchor and keep its short coordinates exactly unchanged. Then the anchor has c' between c/(1+ω)^k and c, min x_i/L≥g(p)/(1+ω)→∞, and its entropy parameter is at least 1+δ/2. Hence the anchor belongs to K. Its long neighborhood of §3 contains the original long target, since the coordinate ratios are in [1,1+ω). The corresponding short coordinates are unaltered, so no additional approximation or near-zero short assumption enters.

There are O(L^k) long-grid choices and O(L^s) short anchors (one if s=0), total O(L^d). Only anchors satisfying the just stated relevant-parameter constraints need be included, a deterministic selection. Uniform o(L^{-d}) failure per anchor and a union bound imply all their long neighborhoods are covered with probability tending to one. This proves the simultaneous assertion (1).

## 5. Scope

The earlier mixed pointwise theorem determines the critical variational surface off equality. This companion upgrades its upper side to simultaneous coverage on every compact strict-margin family under the same mixed scaling. The new uniformity is supplied by the finite template cover across zero and positive short parameters, high collision moments in dimension k, and a product grid with exact short anchors, using the preceding all-long collision method and the source's original residual repair explicitly. The lower pointwise theorem does not imply simultaneous emptiness below the transition; nor do we claim exact finite-p attainment at the critical surface, fluctuation limits or all-moment convergence. The product and short-ratio compact bounds are part of this theorem.
