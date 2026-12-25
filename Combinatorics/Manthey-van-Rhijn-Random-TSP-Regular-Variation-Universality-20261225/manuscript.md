# Random 2-optimal tours under arbitrary lower-tail regular variation: exact mean-field exponent and strict universal improvement

**Independently internally reviewed companion.** The uniform-weight result for Manthey–van Rhijn Conjecture 17 is in the separate [published manuscript](https://github.com/blakestone-x/math/blob/346660859/Combinatorics/Manthey-van-Rhijn-Random-TSP-2Opt-Exact-Exponential-Count-20261225/manuscript.md) [1]. The exact original companion source (22,018 bytes, SHA256 7f5262718e4d47510e91b49fbb35037b0f3a903bcebe58e59d588e0a98751d39) passed independent mathematical audits by two other research workers. This revision changes only review/priority status and links; no mathematical proof changed. This companion extends the same random-link TSP to all nonnegative iid edge distributions having a regularly varying cumulative distribution at zero, permitting atoms, arbitrary slowly varying factors and unbounded upper tail. It gives an exact variational exponential factor and proves it is strictly below one for every positive regular variation index. It does not claim a second solution of the original uniform-weight conjecture.

## 1. Statement

Let W be any almost surely finite nonnegative real random variable with distribution function F, such that F(t)>0 for all sufficiently small t>0, and
```
lim_{t↓0} F(tx)/F(t)=x^α for every x>0, with α>0.
```
In particular F(0)=0, but no continuity, density, boundedness, or positive lower endpoint of the rest of the support is required. Independently assign copies of W to the edges of the undirected complete graph K_n. Let N_n be the number of undirected Hamilton cycles for which no 2-opt change strictly improves weight, with equality allowed exactly as in the usual definition. Set
```
K_α = Γ(α+1)^2 / Γ(2α+1),
V_α(u,v)=K_α (u^(1/α)+v^(1/α))^(2α), u,v≥0.
```
For a probability density f on [0,∞) with finite second moment, let h(f)=−∫ f log f denote differential entropy, allowed to be −∞. The positive part of h is finite under this moment condition, as explained below. Define the finite real variational value
```
P_α = sup_f [ h(f) − (1/2)∫_0^∞∫_0^∞ V_α(u,v) f(u)f(v) du dv ],
b_α = exp(P_α−1/2),
```
where the supremum is over those densities. Then, along all integer n,
```
lim (E N_n / sqrt(n!))^(1/n) = b_α.
```
It depends on α only, not the detailed law F (including its slowly varying factor). Moreover,
```
0 < b_α ≤ [4^α Γ(α+1)^2 / Γ(2α+1)]^(−1/2) < 1.
```
Thus for every c∈(b_α,1), E N_n=O(c^n sqrt(n!)), even for atomic laws accumulating at zero with this lower-tail index. As explicit examples, for α=1 this reduces to the exact base b_1≈0.5975869785513 of the uniform case [1], and for α=1/2 it gives b_{1/2}=e^(−1/2)≈0.60653066. No exact subexponential or multiplicative asymptotic is asserted.

## 2. Lower-tail convolution and quantile reduction, including atoms

Write Q(r)=inf{t≥0:F(t)≥r} for 0<r<1 and Q(0)=0. Sampling U uniform on [0,1] and then Q(U) realizes the precise distribution F, including all atoms (the endpoints 0 and 1 have probability zero). As r↓0, Q(r)>0 eventually and Q(r)→0. Right continuity of F gives F(Q(r))≥r, while F(t)<r for every t<Q(r). For any fixed 0<ε<1, F((1−ε)Q(r))<r. Dividing by F(Q(r)) and using regular variation proves F(Q(r))/r→1 by taking ε↓0. Also F(Q(r)−)/F(Q(r))→1 by bounding from below by F((1−ε)Q(r))/F(Q(r)), so F(Q(r)−)~r. This shows why jumps cannot contribute to the leading asymptotic, even though no continuity is assumed.

For x>0, regular variation and the preceding relation yield F(xQ(r))/r→x^α. Comparing x values on either side of u^(1/α) and using the quantile definition gives
```
Q(ur)/Q(r) → u^(1/α), u>0.
```
For every bounded interval of u≥0 this convergence is uniform: the left side is nondecreasing in u, the pointwise limit on u>0 is continuous, and at zero both sides are zero. A finite increasing mesh and monotonicity suffice (including the first interval near 0), so no extra uniform regular variation theorem is needed.

Let H(s)=P(W+W'<s) for iid copies, with strict inequality. For s→0, the finite measure of W/s on [0,1] divided by F(s) is a probability measure, and its distribution function on [0,1] converges to x^α. Its weak limit has density α x^(α−1). The event W+W'<s lies in [0,s]^2; below the scaling it is the open simplex u+v<1, whose boundary has zero limiting product measure. Weak convergence of the two independent restricted probability measures thus gives
```
H(s)/F(s)^2 → α²∫_{u,v≥0,u+v<1} u^(α−1)v^(α−1)du dv
             = Γ(α+1)^2/Γ(2α+1)=K_α.
```
The last equality is the beta integral, and the strict boundary event is justified even in the original presence of atoms.

For uniform ranks r_i and r_j, the exact probability that two independent added edge weights have sum smaller than the removed ones is H(Q(r_i)+Q(r_j)). Define on 0≤u,v≤ε√n,
```
V_n(u,v)= n H( Q(u/√n)+Q(v/√n) ).
```
For fixed compact u,v sets this converges uniformly to V_α(u,v). Indeed use r=n^-1/2 and the preceding uniform quantile limit. Also H(xQ(r))/r²→K_α x^(2α) for x>0 and x=0 (H(0)=0), uniformly on bounded nonnegative x by monotonicity and continuity of the limit. Apply these two uniform limits successively. This reasoning is independent of a constant amplitude or slowly varying factors in F.

There are positive constants A_0,A_1 such that for fixed sufficiently small ε>0 and all n, 0≤u,v≤ε√n,
```
A_0(u²+v²) ≤ V_n(u,v) ≤ A_1(u²+v²).
```
The same bounds, possibly enlarging A_1 or reducing A_0, hold for V_α on the whole nonnegative quadrant. For V_n let r=max(u,v)/√n; if r=0 the assertion is immediate. Otherwise Q(r)≤Q(u/√n)+Q(v/√n)≤2Q(r). The endpoint estimates H(Q(r))/r²→K_α and H(2Q(r))/r²→K_α 2^(2α) follow from the convolution, quantile and regular variation limits. Therefore both probabilities are bounded between fixed multiples of r² uniformly for all 0<r≤ε. Since max(u,v)² is between (u²+v²)/2 and u²+v², the bounds follow. For V_α they follow directly from homogeneity and positivity on the compact rank unit circle, or by the same max inequalities. Every V_n is coordinatewise nondecreasing.

## 3. Almost independent block estimates for the true edge distribution

Condition on the independent uniform ranks U_i of the n edges in a fixed cyclic Hamilton tour, and realize all independent chord weights by separate copies of W (or quantiles of independent uniform ranks). The exact shift-orbit decomposition from [1] uses move-indexed chords e={i,j} and successor T(e)={i+1,j+1} modulo n. Every disjoint pair of tour edges corresponds to exactly one such move. Its two chord weights are independent, and any two move tests either use disjoint chord variables or share one variable. The shift orbits have length n or n/2 for n≥5, exactly as proved in [1]. We use this geometry but not its uniform-weight-specific probability formulas.

Fix an integer L≥2 and a sufficiently small rank cutoff ε>0. To obtain an upper bound truncate the tour ranks to r_i=min(U_i,ε), so the removed edge weights decrease or stay the same. No true strict improvement implies no strict improvement using truncated thresholds. Given ranks, the bad events have individual probabilities p_e=H(Q(r_i)+Q(r_j)) and are supported on consecutive chord-variable pairs along each orbit. Define M=F(2Q(ε)), tending to zero as ε↓0. For disjoint tests their intersection probability is p_e p_f≤M² min(p_e,p_f), since p_e≤F(2Q(ε))². For two overlapping tests with thresholds s≤t≤2Q(ε), condition on both variables of the smaller-threshold event; the other independent weight has probability at most F(t)≤M to meet the larger threshold. Hence their intersection probability is at most M min(p_e,p_f). Strict inequalities cause no change to these upper bounds.

As in [1], partition each orbit into disjoint linear blocks of L consecutive chord variables except for a possibly shorter last block, omit the boundary tests, and choose a rotation retaining at least the mean p-weight over rotations. In total the retained p-weight is at least (1−1/L−2/n) times all p-weight. Distinct blocks have disjoint chord variables. Inside any block a first-two-term Bonferroni bound shows its bad-union probability is at least (1−M−L M²/2) times the sum of its retained p-values: use min(p_e,p_f)≤(p_e+p_f)/2, at most two overlapping neighbors per test and at most L other tests. Choose ε small enough that the coefficient is positive. Hence
```
P(fixed tour locally optimal | ranks)
 ≤ exp(−κ_n Σ_{nonadj i,j} p_{ij}),
κ_n=(1−M−L M²/2)(1−1/L−2/n).
```
Sending L large then ε small makes the limiting coefficient arbitrarily near one. This estimate remains uniform over all original rank values, including those truncated at ε.

For the lower bound, fix B>0 and restrict actual ranks U_i≤B/√n. Then all p_e=V_n(√n U_i,√n U_j)/n≤2A_1B²/n. The complements of the strict bad events are increasing in the independent chord weights, so Harris's product inequality applies without any assumption on weight continuity. (Its elementary conditioning proof is given in [1].) As each p_e≤1/2 for large n and Σ p_e²=O_B(1), we obtain
```
P(fixed tour locally optimal | ranks) ≥ exp(−Σ_{nonadj} p_e−O_B(1))
```
uniformly on this box, via log(1−p)≥−p−2p². The same argument handles arbitrary ties since a nonstrict good event remains increasing.

## 4. Gaussian coercivity and removal of truncation atoms

Let p_n be the unconditional fixed-tour probability. Put t_n=ε√n, and define
```
E_n(u)= (1/n) Σ_{i<j} V_n(u_i,u_j)
```
on the box [0,t_n]^n. For n≥2 it is at least A_0(n−1)/n Σu_i². Removing the n adjacent index pairs from the sum changes E_n by at most (2A_1/n)Σu_i², at most O(1/n) times E_n uniformly. Thus for every fixed coefficient κ<1 (positive and near enough to one if desired), one can fix L large and ε small to obtain from §3, for all sufficiently large n,
```
n^(n/2) p_n ≤ ∫_{[0,t_n]^n} exp(−κ E_n(u)) dμ_n^n(u),
μ_n = Lebesgue|_[0,t_n] + √n(1−ε) δ_{t_n}.
```
The factor n^(n/2) and the atom are exact: scaled rank √n min(U_i,ε) has density n^-1/2 below t_n and atom 1−ε at the cutoff. We have absorbed the adjacent-pair loss into a fixed strict coefficient slack by choosing the block coefficient with limit larger than κ.

For every fixed 0<κ'<κ, spread the atom of μ_n uniformly over [t_n−1,t_n] once t_n≥1. As each V_n is coordinatewise nondecreasing, this decreases E_n whenever an atomic coordinate is replaced and therefore gives an upper bound on the original integral, by coupling the integration measures. The new one-coordinate mass density is 1+√n(1−ε) on that final interval and 1 elsewhere in [0,t_n]. On its final interval,
```
log(1+√n(1−ε)) = o((t_n−1)²).
```
The product density is consequently at most exp((κ−κ')A_0 Σu_i²/2) for all large n, because the added log density vanishes off the interval and the displayed ratio tends to zero. Since E_n≥(A_0/2)Σu_i², this density is bounded by exp((κ−κ')E_n). Thus the full atom integral is no larger than
```
∫_[0,t_n]^n exp(−κ' E_n(u)) du.
```
This is important: merely ignoring the rank-tail atom would not justify the upper estimate.

Let L_n=n^-1 Σδ_{u_i} be the empirical measure. Then
```
E_n = (n/2)∫∫ V_n dL_n dL_n − (1/(2n))Σ_i V_n(u_i,u_i).
```
The correction is at most (A_1/n)Σu_i² by the global bound, again O(1/n) relative to E_n. For any 0<κ''<κ', all sufficiently large n therefore give
```
n^(n/2) p_n ≤ ∫_[0,t_n]^n exp(−n κ''∫∫ V_n dL_n²/2) du.
```
All coefficients below 1 arbitrarily close to one can be obtained by starting with sufficiently large fixed L, small fixed ε and successively small strict slacks. This keeps t_n→∞ and all previous local uniform convergence statements intact.

For the lower bound the rank transform has no atoms on the restricted box. The estimate of §3, nonnegative adjacent-pair terms, and uniform compact convergence V_n→V_α imply for every fixed B
```
n^(n/2) p_n ≥ exp(−o(n)) ∫_[0,B]^n exp(−n∫∫ V_α dL_n²/2) du.
```
Indeed uniform error in each potential is o(1) on [0,B]^2 and there are O(n²) terms divided by n, giving o(n) total; replacing the pair sum by the full double integral adds only nonnegative diagonal terms to the exponent's energy, hence is valid for a lower bound. All constants depending on fixed B are o(n) after log normalization.

## 5. Mean-field variational limit with noncompact state space

For κ>0 define
```
P_α(κ)=sup_f [h(f)−κ/2 ∫∫ V_α(u,v) f(u)f(v)du dv ],
```
over probability densities with finite second moment. This is finite: the coercive lower bound V_α≥A_0(u²+v²) and the entropy inequality relative to a Gaussian density proportional to e^(−βu²) with small β>0 bound the expression above by a finite constant; any bounded positive density on a compact interval gives a finite lower bound. More specifically, for any density of finite second moment, the negative part of ∫ f log f is finite. On {f≤1}, split further into {f≥e^(−u²−1)} where −f log f≤f(u²+1), and its complement where −f log f≤C(1+u²)e^(−u²/2), integrable. Thus entropy is well-defined with h possibly −∞. Relative entropy to any positive Gaussian is h's negative plus the finite quadratic moment and normalization.

The potential is homogeneous of degree two jointly in (u,v). Scaling the variable by κ^-1/2 changes differential entropy by −(1/2)logκ, and the energy by κ^-1. Therefore exactly
```
P_α(κ)=P_α(1)−(1/2)logκ.
```

### Upper bound for the varying potential

Fix coefficient κ'' from §4, denote it by c, and choose 0<β<c A_0. Let g_β be the probability density Z_β^-1 e^(−βu²) on [0,∞), Z_β=∫ e^(−βu²)du. Define K_n(u,v)=c V_n(u,v)−β(u²+v²) for u,v≤t_n, which is nonnegative by coercivity. Its compact-uniform limit is K(u,v)=c V_α(u,v)−β(u²+v²)≥0, continuous and coercive. Transform the integral of §4 to this fixed Gaussian reference:
```
∫_[0,t_n]^n exp(−nc∫∫V_n dL_n²/2)du
 = Z_β^n E_{g_β^n}[1{all u_i≤t_n} exp(−n∫∫ K_n dL_n²/2)].
```
For each fixed R>0, choose continuous cutoffs χ_R:[0,∞)→[0,1], equal 1 on [0,R], zero beyond 2R, and increasing to 1 pointwise as R→∞ (for example χ_R(u)=min(1,max(0,2−u/R))). Then on the allowed square
```
K_n(u,v) ≥ χ_R(u)χ_R(v) K(u,v)−o_R(1)
```
uniformly: on the compact support use uniform convergence and K≥0, elsewhere use K_n≥0. Therefore drop the allowed-square restriction and upper-bound the Gaussian expectation by exp(o_R(n)) times the exponential with the fixed nonnegative bounded continuous kernel K_R=χ_Rχ_R K. The bounded continuous function of a probability measure −(1/2)∫∫ K_R dν² is weakly continuous; the continuity follows from weak convergence of product measures. Sanov's theorem for iid g_β on the Polish space [0,∞), and the bounded continuous Varadhan lemma, give the upper bound on the normalized log:
```
log Z_β + sup_ν [−(1/2)∫∫ K_R dν²−D(ν||g_β)].
```
Here D denotes relative entropy, with +∞ for singular measures.

As R↑∞ the suprema decrease to the corresponding supremum with K. We justify the interchange rather than assuming it. All functions in the supremum are ≤−D≤0. A fixed compactly supported density gives a common finite lower bound for these suprema even as R→∞. Thus approximately maximizing ν_R have uniformly bounded D(ν_R||g_β), whose sublevels are compact for weak convergence (the good rate property in Sanov's theorem; also follows from the entropy tightness bound). Choose a weakly convergent subsequence along which the supremum limit is attained in the limit. For any fixed R0, once R≥R0, K_R≥K_R0, and the weak continuity of the fixed cutoff energy plus lower semicontinuity of D give limsup ≤−(1/2)∫∫ K_R0 dν²−D(ν||g_β) for the subsequential limit ν. Let R0↑∞ and use monotone convergence to obtain the desired full-energy upper bound. The reverse inequality holds trivially because K_R≤K. This also handles infinite energy, which gives value −∞ and cannot support a maximizing sequence.

For a measure with finite value here, K's coercivity forces finite second moment, and D finite forces an absolutely continuous density with finite entropy. Expanding D for that density, and using the definition of K, cancels the Gaussian terms and log Z_β:
```
log Z_β −(1/2)∫∫K dν²−D(ν||g_β)
 = h(f)−c/2∫∫ V_α f f.
```
The same equality holds as an extended-real statement when h=−∞ and moment is finite; all infinite moment or singular candidates contribute −∞ by coercivity or entropy. Thus the limsup in §4 is at most P_α(c). Taking attainable c↑1 gives P_α(1) by the scaling equality. Notice the Gaussian reference argument needs only locally uniform convergence and the uniform coercive bound, not global convergence of V_n.

### Matching lower bound

For any fixed B>0 the lower integral in §4 is over [0,B]^n. Transform to the uniform probability distribution on [0,B], with factor B^n. The kernel V_α is continuous and bounded on this compact square, so the same Sanov and bounded continuous Varadhan lemma (now the exact limit) gives
```
lim (1/n) log ∫_[0,B]^n exp(−n∫∫V_α dL_n²/2)du
 = sup_{f supported in [0,B]} [h(f)−1/2∫∫V_α f f].
```
For this equality, D(f||uniform)=log B−h(f); singular measures give no contribution. The supremum over B equals P_α(1): for any density with finite second moment and finite entropy, normalize its restriction to [0,B]. Its quadratic moment and energy converge, since V_α≤A_1(u²+v²) and the normalization tends to one. Its entropy converges because f log f is absolutely integrable for finite entropy and finite moment, as established above, with the normalization correction tending to zero. Densities with entropy −∞ do not raise the supremum. Hence the liminf in §4 is at least P_α(1).

Combining upper and lower proves the exact limit
```
lim (1/n) log[n^(n/2) p_n]=P_α(1)=P_α.
```
Exchangeability of tours and count (n−1)!/2, followed by Stirling, converts this into b_α as stated, just as in [1]. No positivity of a density of W anywhere other than the lower-tail regular variation is used.

## 6. Universal strict inequality and explicit examples

By AM–GM,
```
V_α(u,v) ≥ d_α u v,
d_α = K_α 4^α = √π Γ(α+1)/Γ(α+1/2).
```
The last equality is the gamma duplication formula. The function d_α is strictly greater than one for α>0: it equals one at α=0, and its log derivative is ψ(α+1)−ψ(α+1/2)>0 by strict convexity of logΓ (the latter also follows directly from Hölder's inequality and positivity of the gamma integral). For any probability density of finite second moment, its mean m is finite and strictly positive. The maximum entropy at prescribed mean is bounded by 1+log m by nonnegativity of relative entropy to the exponential density m^-1 e^(−u/m). Consequently
```
h(f)−1/2∫∫V_α f f ≤ 1+log m−d_α m²/2 ≤ 1/2−(1/2)log d_α.
```
The last maximum over m>0 occurs at m=d_α^-1/2 by elementary differentiation. This proves b_α≤d_α^-1/2<1, while b_α>0 from finiteness of the variational value. Thus the strong exponential improvement is universal over all α>0, although the exact base is distribution-index dependent.

For α=1/2, K_α=Γ(3/2)^2/Γ(2)=π/4 and V_α(u,v)=(π/4)(u²+v²), so
```
P_{1/2}=sup_f [h(f)−(π/4)∫u² f(u)du]
       =log ∫_0^∞ exp(−πu²/4)du=log 1=0.
```
This is equality by taking the displayed normalized density, or the Gibbs entropy variational identity. Thus b_{1/2}=e^(-1/2).

For α=1, K=1/2 and V=(u+v)²/2. Its energy is (1/2)∫u² f + (1/2)m². Let Z(a)=∫ e^(−u²/2−a u)du and λ solve the mean self-consistency equation of [1]. The entropy inequality to the normalized tilt at a=λ gives
```
h(f)−(1/2)∫u² f−m²/2
 ≤ log Z(λ)+λm−m²/2
 ≤ log Z(λ)+λ²/2,
```
with equality at the tilted density since its mean equals λ. Hence b_1=exp((λ²−1)/2)Z(λ)≈0.5975869785513 for every distribution regularly varying at zero with index one, including exponential, uniform and irregular atomic lower tails.

## 7. Scope, dependencies and literature

[1] Separate uniform-weight full Conjecture 17 theorem and exact exponential factor, source dated 25 December 2026, SHA given above. The chord shift-orbit geometry and rotation/block mechanism are those proved there; this companion reconstructs the distribution-dependent probability bounds. 

[2] B. Manthey and J. van Rhijn, *Counting locally optimal tours in the TSP*, MFCS 2025, DOI 10.4230/LIPIcs.MFCS.2025.73, arXiv:2410.18650, Section 5 Conjecture 17. The explicit source conjecture concerns iid U[0,1] weights, already the focus of [1]. No claim that the original authors explicitly posed this general distribution extension. The known 2-opt change geometry and fixed-tour expectation reduction are credited.

[3] A. Dembo and O. Zeitouni, *Large Deviations Techniques and Applications*, 2nd ed., Springer, 1998 (Sanov theorem with good relative-entropy rate on Polish probability spaces; Varadhan's bounded continuous lemma). These general probabilistic tools, Harris association, beta integral and gamma duplication are classical, not new methods.

Conventional indexed searches for exact expected counts of 2-optimal tours with general independent edge distributions, regular variation, and mean-field variational asymptotics returned the same original uniform study and unrelated approximation-ratio literature. Direct WRS exact source arXiv:2410.18650 and exact title queries were clear provisionally; a broad 2-optimal tour query returned only an unrelated result. The specific queries '2-optimal tours power law edge distribution', 'random TSP 2-opt mean field entropy count', and 'Manthey van Rhijn general weight distribution' returned zero works. These catalog checks are provisional and do not establish priority. Only the general regularly varying law, exact variational factor and strict universal bound are claimed here; no Euclidean, dependent-edge, local-search runtime, higher-opt, or full multiplicative asymptotic assertion. The exact original companion passed two independent internal mathematical audits. This is not a Lean-formalized or externally peer-reviewed result.
