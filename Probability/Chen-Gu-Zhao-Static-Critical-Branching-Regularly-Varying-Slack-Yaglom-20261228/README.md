# Static random branching scenery with infinite variance: exact uniform survival and Slack–Yaglom law

Internally audited theorem, 28 December 2026. Two independent cold mathematical reviews, director reconstruction, direct source and specialty priority checks passed. Distinct from the earlier repository binary second-order theorem. External priority remains provisional. Main contribution: a direct nonlinear block homogenization, permitting infinite variance and arbitrary finite iid critical site types, where the averaged offspring generating defect is regularly varying. It also recovers the known finite-variance source theorem as prior-derived. Two independent cold mathematical audits passed.

## 1. Model, exact theorem and scope

Fix d≥1 and finitely many types i=1,…,r with probabilities π_i>0, ∑π_i=1. At each x∈Z^d sample independent type ξ_x with this law, once and for all. For each type a critical offspring law μ_i on the nonnegative integers with mean exactly 1 is prescribed, with generating function f_i(s). At least one is not the deterministic-one law. An individual at x reproduces according to μ_{ξ_x}, and each child takes an independent uniform nearest-neighbor jump. All branching and jumps conditionally independent given the static scenery. Use P for simple random-walk transition. Start with one individual at x and denote total population at generation n by Z_n; the quenched law is P_x^ξ and the annealed law averages over ξ. Set
 D_i(z)=f_i(1−z)−1+z,  D(z)=∑_i π_i D_i(z), 0≤z≤1.
Assume D is regularly varying at 0 of index γ∈(1,2]. Thus D(z)=z^γ ℓ(1/z) with ℓ positive slowly varying, not necessarily converging. Individual defects need not themselves be regularly varying. Deterministic-one types have D_i≡0 and are allowed. Let α=γ−1∈(0,1]. Put
 F(z)=∫_z^1 dw/D(w), 0<z≤1, and b(t)=F^{-1}(t), t≥0.
Then F decreases continuously from ∞ to 0, and b(t) is regularly varying at ∞ of index −1/α. Also
 t D(b(t))/b(t)→1/α.                                         (1)

Theorem A (survival). For each fixed C<∞, almost surely in the scenery,
 sup_{|x|_1≤Cn} |P_x^ξ(Z_n>0)/b(n)−1|→0.                     (2)
The same supremum converges to zero in every finite L^r of the scenery law (here the moment exponent r is arbitrary positive, unrelated to number of types). Consequently annealed survival P_x(Z_n>0)∼b(n), uniformly in x by stationarity. More generally the convergence is uniform for generations t in any fixed [a n,b n] with 0<a<b<∞, and |x|_1≤Cn, using (2) for all generations and adjusted C.

Theorem B (Slack–Yaglom). For every λ≥0, almost surely in the scenery,
 sup_{|x|_1≤Cn} | E_x^ξ[e^{-λ b(n) Z_n} | Z_n>0]
                 − [1−(1+λ^{-α})^{-1/α}] |→0,                (3)
where the bracket is defined as 1 at λ=0. The conditional laws converge weakly to the classical Slack law of index α and mean one, both quenched (uniformly over |x|≤Cn) and annealed conditioned on survival. In the case α=1 the bracket is 1/(1+λ), hence Exp(1). Conditional moments of orders 0<s≤1 converge to the corresponding moments (uniformly in the same quenched sense and annealed); no higher moments asserted. This gives, in particular, exponential Yaglom even for infinite variance in the normal domain γ=2, with the correct slowly varying survival scale.

If all nondegenerate types have finite variance, D(z)∼(∑π_i σ_i²) z²/2, so b(n)∼2/[n∑π_i σ_i²], recovering prior. If D(z)∼c z^{1+α} for 0<α<1, then b(n)∼(α c n)^{-1/α}. If individual D_i are regularly varying of various indices >1, the smallest index among nondegenerate positive-weight types controls the sum; slowly varying factors of types attaining that minimum add. The assumptions allow infinite variance in any such type and also deterministic-one types mixed with them.

The statement is for static spatial iid scenery with a fixed finite set of offspring laws and independent nearest-neighbor jumps, not space-time random offspring means, general infinite type sets, arbitrary dependent environment, or multi-time population path laws. No second-order correction for infinite-variance laws is claimed.

## 2. Elementary recurrence and regular variation

For constant initial z∈[0,1], define u_k^ξ(x;z)=1−E_x^ξ[(1−z)^{Z_k}], setting the zeroth power to one. Then u_0(x;z)=z and the exact recursion, by reproduction followed by child movement, is
 u_{k+1}(x;z)=(P u_k)(x;z)−D_{ξ_x}((P u_k)(x;z)).           (4)
Let T be this nonlinear operator. Every scalar map g_i(w)=w−D_i(w)=1−f_i(1−w) is nondecreasing and maps [0,1] into [0,1]. Thus T is order preserving. Each D_i nonnegative by criticality and convexity and nondecreasing, D_i(0)=0, D_i(z)=o(z). Indeed D_i(w)=∑_k μ_i(k)[(1−w)^k−1+k w], finite by finite mean. For k≥2 the bracket is ≥w²: subtract the k=2 bracket and use successive difference w[1−(1−w)^k]≥0. Hence D_i(w)≥μ_i(k)w² for any k≥2 with positive mass. A critical nondegenerate law necessarily has some such k. In particular D(w)>0 on (0,1], and D_i(w)≤D(w)/π_min, π_min=min_iπ_i>0.

Regular variation and Karamata give
 F(z)∼ z/[α D(z)] as z↓0.                                   (5)
It follows that b(t)=F^{-1}(t) is RV of index −1/α, giving (1), by the ordinary inverse theorem for monotone regularly varying functions. In particular b(n)=n^{-1/α+o(1)}. For small z, convexity of D_i and the bound D_i≤π_min^{-1}D give
 0≤D_i'(w)≤D_i(2z)/z ≤ C_0 D(z)/z, 0≤w≤z, 2z≤1,            (6)
using the right derivative and D(2z)/D(z) bounded. No second derivative or finite variance required. This uniform one-sided difference bound is the only offspring regularity used in the block comparison.

For a lower survival comparison at early time, define the scalar sequence v_0=1, v_{k+1}=min_i g_i(v_k)=v_k−max_i D_i(v_k). Each v_k>0 for finite k, since every critical law has positive mass on positive offspring; v_k decreases to zero because max D_i>0. Monotonicity gives u_k(x;1)≥v_k for all environments and sites. Since max D_i(v_k)≤π_min^{-1}D(v_k)=o(v_k), (5) or direct integration gives F(v_{k+1})−F(v_k)≤C for all sufficiently large k: integrate over interval of length at most π_min^{-1}D(v_k) where D(w)/D(v_k)→1 uniformly because w/v_k→1 (RV uniform convergence). Thus
 F(v_k)=O(1+k).                                               (7)
This lower comparison is crucial when some types have infinite variance; using a second moment on Z_k is not permissible.

## 3. High-probability early upper bound despite degenerate sites

Let η_x=1_{type ξ_x nondegenerate}, density p_0>0 (if all nondegenerate p_0=1). Choose 0<c≤1/2 such that D_i(w)≥c w² for every nondegenerate type and w∈[0,1], possible by the preceding finite-type bound. Then T is bounded above pointwise by the ternary-cookie operator
 U(w)(x)=(P w)(x)−c η_x (P w)(x)^2.
Both are monotone. The latter corresponds to offspring law with probabilities c,1−2c,c for 0,1,2 at active sites, and deterministic-one elsewhere. If q_k(x) is survival in this comparison process, u_k(x;1)≤q_k(x).

We give a self-contained high-probability O(1/k) bound for q_k. This is the binary/ternary special spinal estimate of Engländer–Peres and Chen–Gu–Zhao, not a new spine technique. Under the size-biased measure at generation k (density Z_k, of expectation one), the spine positions S_0,…,S_k form ordinary nearest-neighbor simple random walk. At an active site, size-biased offspring is 2 with probability 2c, otherwise 1; if 2 then spine child chosen uniformly from two. Order children left-to-right, and write event L that there are no generation-k descendants to the left of final spine particle. Given the underlying genealogy, final spine particle is uniform among Z_k, by elementary cancellation of size biases with uniform child choices. Therefore q_k(x)=widehat P_x(L), and 1=widehat E_x[Z_k 1_L]. At each spine step j=0,…,k−1, with remaining sibling descendant time k−1−j, put a_j=(P q_{k−1−j})(S_j). The conditional factor for absence of left descendants (conditional on spine path) is 1−c η_{S_j}a_j. At an active site, a right sibling appears with probability c (spine is left child) and then left-descendant absence is automatic at this step; its expected final descendants equal one by criticality. Independence along spine and of all non-spine subtrees gives the exact identities
 W=∏_{j=0}^{k−1}(1−c η_{S_j} a_j),
 q_k(x)=E_x^RW W,
 1=E_x^RW[ W(1+∑_{j=0}^{k−1} c η_{S_j}/(1−c η_{S_j}a_j))].
The denominators are ≥1/2. Thus 1≥c E_x^RW[W T_k], where T_k=∑_{j<k}η_{S_j}, and
 q_k(x)≤2/(c p_0 k)+P_x^RW(T_k<p_0 k/2 | η).                 (8)
For p_0=1 the bad probability is zero. For 0<p_0<1 we bound it in the joint scenery-walk law.

Here and below standard heat kernel bound for d-dimensional nearest-neighbor walk is sup_y P(S_j=y)≤C_d (j+1)^{-d/2}≤C_d(j+1)^{-1/2}, including parity. For local time L_y(k)=# {0≤j<k:S_j=y}, expand integer moments in ordered times and use the Markov property and the heat kernel bound. For integer r≥1,
 E_x L_y(k)^r ≤ r! (C_d√k)^r.
The bound also holds for repeated times: use j-gap 0 with bound 1. Consequently E exp[L_y(k)/(2 C_d√k)]≤2. Taking union over the O_d(k^d) reachable sites shows
 P(max_y L_y(k)>k^{3/4})≤C k^d exp(−c_1 k^{1/4}).
Conditional on the walk, T_k=∑_y L_y(k)η_y is a weighted sum of independent Bernoulli variables of mean p_0 k. On max L_y≤k^{3/4}, ∑L_y²≤k^{7/4}; Hoeffding therefore gives P(T_k<p_0 k/2 | walk)≤exp(−c_2 k^{1/4}). Combining gives
 E_η P_x^RW(T_k<p_0 k/2 |η)≤C exp(−c_3 k^{1/4})             (9)
for all k large and x, absorbing polynomial factors. Markov yields an event of probability ≥1−C exp(−c_4 k^{1/4}) on which the quenched bad probability is ≤exp(−c_4 k^{1/4}). At k_0=floor(n^{3/4}), union over O(n^d) sites |x|≤(C+3)n gives a summable failure probability decaying faster than any inverse power of n. On this event,
 u_{k_0}(x;1)≤q_{k_0}(x)≤M_0/k_0                              (10)
throughout that ball, with fixed M_0 depending only on c,p_0. The lower comparison (7) holds simultaneously deterministically.

## 4. Uniform scenery averaging over one deterministic smoothing block

For fixed type i and integer h, write
 A_{h,i}(x)=h^{-1}∑_{j=0}^{h−1} P^j 1_{ξ=i}(x).
This is a sum of independent centered indicators plus its mean π_i, with deterministic nonnegative weights w_y=h^{-1}∑_{j<h}p_j(x,y) satisfying ∑w_y=1, max w_y≤C_d h^{-1/2} by heat kernel. Thus ∑w_y²≤C_d h^{-1/2}; Hoeffding at tolerance h^{-1/8} gives
 P(|A_{h,i}(x)−π_i|>h^{-1/8})≤2 exp(−c_d h^{1/4}).           (11)
For a fixed C and h=floor(n^ε) with any fixed ε>0, union over the finitely many types and all |x|≤(C+3)n gives a summable failure probability again faster than every polynomial. Therefore on a good environment event, simultaneously for all these x and all z∈[0,1],
 |∑_{j<h}P^j D_{ξ}(z)(x) − h D(z)|
 ≤ h h^{-1/8}∑_i D_i(z) ≤ C h^{−1/8} h D(z).                (12)
This is a deterministic weighted-convolution law, not a claim that consecutive sites on a walk are independent. The fixed finite type restriction ensures a uniform relative error even when some individual defects vanish or have different powers.

## 5. Exact uniform scalar comparison on each block

For constant small z and integer h, let v_j(x)=(T^j z)(x). It follows from (4), monotonicity and D_i≥0 that for j≤h,
 z−j D_max(z)≤v_j(x)≤z, where D_max(z)=max_i D_i(z)≤π_min^{-1}D(z).
Both inequalities hold by induction on all Z^d. They imply the same bounds on P v_j. Iterating (4) in Duhamel form gives exactly
 T^h z(x)=z−∑_{j=0}^{h−1}
                [P^{h−1−j} D_ξ(P v_j)](x).                  (13)
Using (6), the difference of the summand's input from D_ξ(z) has uniform absolute bound C j D(z)^2/z. Summing the errors, and using (12), gives
 |T^h z(x) − [z−h D(z)]|
 ≤ C h D(z) [h^{−1/8}+h D(z)/z].                             (14)
This holds for every x in the good averaging ball and every sufficiently small z with h D_max(z)≤z (otherwise the lower estimate is not helpful; we only use the small regime). Constants are fixed, independent of z,n and particular environment.

Choose k_0 as in (10), z_max(n)=M_1/k_0 (enlarge M_1≥M_0). Choose ε>0 so small that h=floor(n^ε) and
 sup_{0<z≤z_max(n)} h D(z)/z→0.                              (15)
Such ε exists by RV of positive index α=γ−1: for small z, D(z)/z≤C z^{α/2} (Potter), so e.g. ε<3α/8 suffices. Let δ_n→0 be a deterministic bound for the bracket and constants in (14). Uniformly for z≤z_max and all good-ball x,
 z−h(1+δ_n)D(z) ≤ T^h z(x) ≤ z−h(1−δ_n)D(z).               (16)
Both scalar updates remain positive and decreasing for large n by (15). For a final short block R<h where no averaging assumption is needed, use z−R D_max(z)≤T^Rz≤z, again with positive lower bound.

We spell out the iteration on the spatially varying field. If at some generation a field w lies between constants a≤w(y)≤b on a ball of radius R+h, locality and monotonicity of T imply T^h a(x)≤T^h w(x)≤T^h b(x) on radius R. Starting with comparisons on radius (C+2)n, shrink by h at each full block and by remaining R at the last block. Total shrink at most n; hence the resulting comparison holds on |x|≤Cn. All basepoints are in the ball of (12). This avoids any global spatial uniformity assumption on the random scenery.

For scalar update z'=z−h(1±δ_n)D(z) with 0<z≤z_max, (15) gives z'/z=1−o(1) uniformly. RV uniform convergence (as entire z_max→0) then gives D(w)/D(z)=1+o(1) uniformly for w∈[z',z]. Hence
 F(z')−F(z)=h(1+o(1)),                                      (17)
uniformly over scalar block steps. Short final block increases F by O(R)≤O(h)=o(n), by D_max≤π_min^{-1}D and same uniform comparison. All comparisons remain below z_max at later steps. Equation (17) implies F-advance = total block duration times 1+o(1), uniform throughout the scalar paths even if their input is much smaller than z_max.

## 6. Survival scale and conditional law

Combine the two scenery good events (10), (12) for each n, whose combined failure has summable superpolynomial bound. Start at time k_0 with true field u_{k_0}(x;1), squeezed between deterministic v_{k_0} and z_max; the inequalities give v_{k_0}≤z_max on good ball. By (7), F(v_{k_0})=O(k_0)=o(n), and by monotonicity F(z_max)≤F(v_{k_0}). Iterate (16) from both endpoints for remaining n−k_0 steps, with short-block rule. Equations (17) and k_0=o(n) show F(scalar terminal bounds)/n→1. Since F inverse is regularly varying and the bounds squeeze u_n(x;1), u_n(x;1)/b(n)→1 uniformly on |x|≤Cn on the good events, with deterministic error→0. Borel–Cantelli proves almost-sure statement; u_n≤1 and b(n)^{-1}=n^{1/α+o(1)} imply the exceptional contribution to any finite scenery moment of the scaled survival error is zero asymptotically. Thus (2) also in every finite L^r. Intersect countably over integer C to get simultaneous all fixed finite C and over n; adjusted C gives uniform times in [an,bn].

Next fix λ>0. Put z_n=1−exp(−λ b(n)). Since α≤1, z_n=n^{-1/α+o(1)}≤z_max eventually, and F(z_n)/n→λ^{-α} by RV. Start from constant z_n at time 0, apply (16) for all n steps (no need (10) here). Equations (17) and inverse scaling give
 sup_{|x|≤Cn} |u_n(x;z_n)/b(n)−(1+λ^{-α})^{-1/α}|→0         (18)
on good events. Again holds almost surely and in every finite L^r over scenery; the trivial bound ≤1 suffices on exceptional n. For the exact conditional Laplace transform note
 E_x^ξ[e^{-λ b(n)Z_n} | Z_n>0]
 =1−u_n(x;z_n)/u_n(x;1).
By (2), (18) this proves (3) for fixed λ>0. Countably many positive rational λ and monotonicity/continuity extend to every λ on one full-probability event, uniformly over starting points in the stated ball (and uniformly λ in compact subsets by finite mesh). At λ=0 the transform is exactly 1. The limit is continuous at 0 with value 1 and is a Laplace transform, either by classical Slack result or the continuity theorem for Laplace transforms applied to any subsequence of starting points. Hence conditional weak convergence as claimed; a subsequence contradiction gives uniform bounded-Lipschitz convergence over the ball. Annealed conditioning changes the formula to ratio E u_n(x;z_n)/E u_n(x;1), and the L¹ convergence yields the same limit, rather than incorrectly averaging quenched conditional laws with the unweighted environment.

Criticality gives E_x^ξ Z_n=1 for every n, because every conditional parent reproduction has mean one. Thus under survival the scaled mean is b(n)/u_n(x;1)→1 (uniformly); annealed too. Limit (3) has mean one by its right derivative at zero, since (1+λ^{-α})^{-1/α}=λ(1+λ^α)^{-1/α}. Weak convergence of nonnegative variables and convergence of their means gives uniform integrability along every deterministic sequence of starting points in the ball; hence convergence of conditional moments 0<s≤1. This argument does not assume any finite second moment, and no moments s>1 claimed.

If the convention moves the parent first and reproduces at the new location, recursion changes from g_ξ(Pu) to P g_ξ(v). For constant initial z, v_n=P u_n by induction (v_0=P u_0=z), so spatially uniform quenched results and annealed results are identical. Both source conventions are thereby covered.

## 7. Source and prior, exact interpretation

Xinxin Chen, Chenlin Gu, Zhiqi Zhao, Branching random walk in random environment, https://arxiv.org/html/2608.13084v1 (13 August 2026), Assumption 1 lines164–182 explicitly requires both local laws critical, at least one nondegenerate, both finite variance. Theorems 1.3 and 1.4 lines185–202 prove uniform quenched survival 2/[n(pσ_open²+(1−p)σ_closed²)] and Exp(1) quenched conditional law. Theorem B here is the finite-type generalization and extends these conclusions to arbitrary RV averaged defect, notably infinite variance, with a different elementary block proof; it is not their open conjecture on finite variance (which they already prove). Their uniform upper proof §4.1 Eqs4.4–4.7 is the clear prior for the early ternary spine estimate supplied in §3. Engländer–Peres arXiv1703.09731 proved binary cookie first-order survival; their 2017/2018 source credited. Engländer–Sieben arXiv1003.4950v1 original Conjecture6.1 concerns binary annealed second-order correction, and the existing repository already has a full same-model answer and centered fluctuation companion (found directly at main ee147fa1, Probability/Englander-Sieben-Conj6-1-Static-Bernoulli-BRW-Second-Order-20261226). No duplication or novelty claim on that question. The source finite-variance theorem and ordinary homogeneous Yaglom are explicitly prior-derived portions of our theorem.

R.S. Slack, A branching process with mean one and possibly infinite variance, Z. Wahrscheinlichkeitstheorie verw. Geb. 9 (1968) 139–145, DOI10.1007/BF01851004, https://link.springer.com/article/10.1007/BF01851004 directly confirms the classical homogeneous RV generating-function setup and conditional limit. Its mean-one normalized limit has precisely Laplace formula (3); no new distribution or homogeneous branching theorem is claimed. Regular variation, heat kernel, Hoeffding, and finite-type scalar comparison are classical tools; the substantive claim is static spatial homogenization with arbitrary finite mixture whose total defect is RV and possibly infinite variance.

Direct code search current repo for source IDs found only binary second-order and binary fluctuation project; exact strings Englander Sieben stable offspring no match, static scenery infinite variance only earlier binary manuscript/archive, other critical branching random walk infinite variance hits unrelated. Conventional indexed searches exact static spatial setting + infinite variance + Yaglom/Slack found Chen–Gu–Zhao finite variance, homogeneous Slack, time/space-time environment different models, no exact new statement. Indexed WRS/Diderot queries on Engländer–Sieben earlier didn't return source correction; Direct live specialist full-text searches on 28 December 2026 covered WRS, Diderot and AI Proof Watch; no identical static finite-type infinite-variance extension located. Source finite variance and classical homogeneous Slack law remain prior. No claim of absolute external priority.
[Full total-mass stable CSBP functional limit and survival-conditioned excursion/lifetime](Stable-CSBP-and-Conditioned-Excursion.md) on J1 path space, including arbitrary bounded scaled initial locations and infinite variance. Two independent audits; no spatial superprocess claim here.

[Full spatial stable super-Brownian homogenization and survival-conditioned excursion in weak-measure J1 topology](Spatial-Stable-SuperBrownian-and-Excursion.md). Arbitrary weakly convergent initial finite measures and finite site-type RV laws; both historical DFG hydrodynamic and homogeneous superprocess prior explicitly credited. Two independent mathematical audits; DFG complete paper unavailable, historical priority provisional.
