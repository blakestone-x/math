# All-dimensional intrinsic-volume fluctuations of many Brownian paths

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `d9fb08c4c85e6649b255f2ad352806481c83825a818e6296dde6d0187fb522ce`. No external review or settled priority. Gaussian-binomial asymptotic variances and CLTs use Bárány–Thäle 2017 Equation 2/Theorem 1 and p1431. Calka–Yukich Theorem 1.4 covers Poisson volume and Theorem 1.5 the other intrinsic volumes; these established results are explicitly credited.

Companion to the planar open/closed Brownian hull strong coupling. Same source program: Majumdar–Comtet–Randon-Furling arXiv:0912.0631 §6 asks beyond-first-moment hull statistics and higher-dimensional Brownian-path polytopes; Randon-Furling–Majumdar–Comtet arXiv:0907.0921 gives planar mean results. Here fixed ambient d≥2, every intrinsic volume simultaneously has the exact leading Gaussian-polytope variance and individual Gaussian CLT as the number of independent paths increases. The key additional argument is localized Efron–Stein for a centered coupling discrepancy, rather than a stronger absolute Hausdorff estimate (which by itself would not suffice in d≥3). Credit the established Gaussian results of Calka–Yukich and Bárány–Thäle in full. The preliminary prior searches and source IDs of the planar companion remain applicable; no separately settled research priority or complete finite-N distribution claim.

## 1. Theorem

Let K_N be the convex hull of N independent standard d-dimensional Brownian motions on [0,1] (open model), or the hull of N independent standard d-dimensional Brownian bridges multiplied by 2 (scaled closed model). Let G_N be the hull of N IID standard Gaussian vectors in R^d. Put b=sqrt(2 log N). For either model and every fixed integer k∈{1,…,d}, there is a coupling with G_N for which

 ||(V_k(K_N)−E V_k(K_N))−(V_k(G_N)−E V_k(G_N))||₂
       =o(b^(k−(d+3)/2)).                                         (1)

Here V_k is the standard intrinsic volume normalized by Steiner's formula. The same coupling works for all k in the fixed dimension. Consequently
 Var V_k(K_N) ∼ c_(d,k)(log N)^(k−(d+3)/2)
and its centered, variance-normalized statistic converges to standard normal. The constants c_(d,k)>0 are exactly the established Gaussian-polytope constants. For the unscaled Brownian bridge model multiply the variance equivalents by 2^(−2k). For duration T fixed multiply by T^k in either model. The coupling also transfers any already known joint fluctuation consequences at the individual intrinsic-volume normalization scales. No claim on dimension growing with N, exact finite-N distribution, or a deterministic centering difference as precise as planar section 6 of the main companion.

## 2. Radial tails in all fixed dimensions

Let Q_G(r)=P(|Z|≥r) for standard d-dimensional Gaussian Z. By radial density and one integration by parts (or elementary Laplace tail asymptotics),
 Q_G(r)=a_d r^(d−2) exp(−r²/2)(1+O_d(r^(−2))),
 a_d=2^(1−d/2)/Γ(d/2).
For d=2 this is exact without the error.

For Brownian radial maximum Q_o(r), the main companion's strong Markov argument is unchanged with the additional coordinates: starting at r e_1, after time s the condition outside radius r is always met for Z_1≥0, while for Z_1<0 it implies x=−Z_1≤η(x²+||Z_perp||²), η=sqrt(s)/(2r). As before split at x=1/(2η), use bounded density and E||Z_perp||²<∞. Thus conditional endpoint-outside probability lies between 1/2 and 1/2+C_d sqrt(s)/r. Immediate bounds Q_G(r)≤Q_o(r)≤2Q_G(r). If τ_r is first hit and τ_r≤1, scaling then gives
 P(r²(1−τ_r)≥v | τ_r≤1) ≤ 2 Q_G(r/sqrt(1−v/r²))/Q_G(r) ≤ C_d exp(−c_d v)
for 0≤v<r² and r sufficiently large. To justify the last estimate write t=1−v/r². Tail ratio is at most C_d t^(−(d−2)/2) exp(−r²(1/t−1)/2); use log(1/t)≤1/t−1 and r² sufficiently above d to absorb the power and leave exp(−r²(1/t−1)/4)≤exp(−v/4). Therefore E sqrt(1−τ_r)≤C_d/r under the conditioned law, and the endpoint identity gives
 Q_o(r)=2 Q_G(r)(1+O_d(r^(−2))).                                  (2)

For the unscaled bridge threshold a, the same Doob heat-kernel weighting as the main companion is
 Q_bridge(a)=∫_0^1 w_a(t) dF_a(t), 
 w_a(t)=(1−t)^(−d/2) exp(−a²/(2(1−t))),
 F_a(t)=Q_o(a/sqrt(t)).
For large a weight decreasing to zero, and Stieltjes integration by parts applies. By (2), F_a(t)=2 a_d a^(d−2) t^(−(d−2)/2) exp(−a²/(2t))(1+O_d(a^(−2))) uniformly t. Thus main integral becomes
 a_d a^d ∫_0^1 t^(−(d−2)/2)(1−t)^(−d/2−2)(1−d(1−t)/a²)
                exp[−a²/(2t(1−t))]dt.
As in planar proof the saddle t=1/2 gives amplitude 2^(d+1), exponent 2a²+8a²(t−1/2)² plus O(a²(t−1/2)^4). Smooth central amplitude Taylor odd part integrates zero, exponent error integrates relative O(a^-2), and tails outside |t−1/2|≤1/4 exponentially small (absorb powers in a small fixed fraction of the exponential at the endpoints). Main equivalent is a_d 2^(d−1/2)sqrt(π) a^(d−1) exp(−2a²)(1+O_d(a^(−2))). Scaling a=r/2 gives the radial maximum of the scaled bridge:
 Q_c(r)=sqrt(2π) r Q_G(r)(1+O_d(r^(−2))).                         (3)
As in the main, a first bridge hit after time3/4 has exponentially smaller probability, ≤ polynomial(a) exp(−(2+c)a²), via integration by parts restricted to that interval and saddle exclusion. These formulas and the high-point localization proof remain valid in fixed d by coordinate reflection with dimension-dependent constants.

## 3. The coupled cloud and deterministic truncation

For each path X_i choose its radial-max point P_i at earliest maximizing time, with radius R_i and uniform independent direction Θ_i by rotation invariance. Couple to Y_i=Z_i Θ_i with Gaussian radial variable Z_i via Q_G(Z_i)=Q(R_i), where Q is (2) or (3). Radial maximum law is continuous by immediate exit after any hit before endpoint (same local Brownian oscillation for bridge), endpoint atom absent. Randomized quantile would also suffice. Both models contain a single-time standard Gaussian observation, so R_i≥Z_i under the monotone coupling. Across i the coupled paths/points are independent. Set
 d_N=(log 2)/b  (open),  or  [log b+(1/2)log(2π)]/b  (scaled closed).
For R_i or Z_i in b±O(log b/b), with the other also there, (2)/(3) and Gaussian tail expansion give
 R_i−Z_i=d_N+O_d((log b)²/b³).                                    (4)
Indeed write Q(R)=C R^s Q_G(R)(1+O(R^-2)) with (C,s)=(2,0) or (sqrt(2π),1), take logarithms:
 (R²−Z²)/2=log C+s log R+(d−2)log(R/Z)+O(R^−2+Z^−2).
If either radius is b±O(log b/b), the monotone relation and tail orders first imply the other also there, then divide by R+Z=2b+O(log b/b); extra log(R/Z) is O(log b/b²). This proves (4).

Choose a fixed η with 0<η<1, say η=1/2. Put u=b−(1+η)log b/b. This threshold is deliberately closer to b than the arbitrary-confidence threshold in the planar comparison; it lets us bound the expected number of influential paths sharply:
 NQ(u)=O(b^(d−1+η)) in the open model, O(b^(d+η)) in the scaled bridge model, by (2)/(3).

Fix a desired polynomial confidence A0 as large as needed later. Let v=b+C_up log b/b with C_up sufficiently large. A path is called retained if R_i≥u, R_i≤v, and every point of norm≥u lies within Euclidean distance D_0 log b/b of its first hit of radius u. Otherwise discard it. The deterministic constants D_0,C_up may depend on A0,d. The main companion's first-hit localization proof works with this u: expected candidate count polynomial in b as above; in open case all first hits occur in last D log b/b² with arbitrary polynomial confidence by scaling (a factor ≤b^(−cD) relative to tail), then strong Markov and reflection bound increments. In closed case τ≤3/4 apart from exponentially small total failure; conditional future scaled bridge from x of radius u to zero over L∈[1/4,1] is mean (1−s/L)x plus 2(B_s−sB_L/L). For |B_L|≤u/8, any high point after elapsed s≥D log b/b² requires |B_s|≥3us/8. Dyadic time intervals and reflection give b^(−cD) bound; on the remaining window both drift and noise are O(log b/b) with any desired power confidence by enlarging D_0. These conditional bounds multiply the expected high-hit candidate count, not N without the rare-hit factor. Thus the probability of at least one discarded path with R_i≥u is O(b^(−A0)). This includes the upper radius discard by union tail (2)/(3).

Define two truncated convex bodies using the same selected indices:
 K^tr=conv((u+d_N) B^d, {all trajectory points of retained paths}),
 G^tr=conv(u B^d, {Y_i: path i retained}), 
 L^tr=G^tr+d_N B^d.
Both always contain (u+d_N)B and are contained in (v+d_N)B. From each individual retained path's defining localization and (4), the planar support comparison extends deterministically in every dimension:
 d_H(K^tr,L^tr)≤δ_b=C (log b)^(3/2)/b².                          (5)
Here is the exact argument. A nonbaseline maximizer of K^tr has actual point Q of norm≥u+d_N≥u, and its radial-max P_i at distance O(log b/b) because both lie near that path's first high hit. Their directions differ by angle O(log b/b²), each relevant angle to the supporting direction O(sqrt(log b)/b) since support≥u and radius≤v. Thus replacing Q with P_i loses at most O((log b)^(3/2)/b²) in support. The hull with radial-max retained points and baseline (u+d_N)B is sandwiched accordingly. In comparing it to L^tr, a maximizing nonbaseline Gaussian point Z_iΘ_i has Z_i≥u, and a maximizing nonbaseline max-radius tip has R_i≥u+d_N, with corresponding Z_i=b±O(log b/b). All relevant angles small. Evaluate each support function at the other's maximizing tip and use (4) times cosine=1−O(log b/b²); baseline support matches exactly at u+d_N. This yields (5). Nonwinning low-radius points need not satisfy any angular restriction.

We also need that with high probability the truncation is identical to the original shapes:
 P(K^tr≠K_N or G^tr≠G_N)=O(b^(−A0)).                            (6)
Already all candidate paths are retained with that confidence. Any path with R_i<u lies in uB, irrelevant provided K_N contains (u+d_N)B; its Gaussian Y_i lies in uB, irrelevant provided G_N contains uB. Both inball inclusions hold with better than arbitrary inverse-power probability. For G_N, directionwise Gaussian maximum at threshold b−(1+η/2)log b/b has expected exceedances ≥c b^(η/2), so miss probability exp(−c b^(η/2)); use an angular net of mesh b^−2, cardinality polynomial b in fixed d, Lipschitz support bound from upper radius v, and the remaining margin η log b/(2b) larger than v b^−2. For K_N open, the single-direction path maximum has tail 2̄Φ(x), same threshold works because d_N=O(1/b) smaller than margin. For the scaled closed bridge, one-dimensional reflection formula gives tail exp(−x²/2) for its maximum. Thus at threshold b−(η/2) log b/b there are expected exceedances of order b^(η/2). Net and radius bound give support≥u+d_N because u+d_N=b−η log b/b+O(1/b). This proves (6) also for closed. The reflection formula for a scalar standard bridge max at y≥0 is exp(−2y²), hence tail exp(−x²/2) after multiplying by2.

## 4. Localized resampling bound

For i fixed, replace the i-th independent coupled path and point by an independent copy, producing K^tr_i,L^tr_i. The other paths and the baseline balls remain fixed. If neither original nor replacement hits u, nothing changes. Even if one candidate is discarded by our condition, deletion is governed only by that individual sample and does not affect others. Every changed nonbaseline tip that can influence the support of K^tr or L^tr lies in directions in a spherical cap of angular radius C sqrt(log b)/b around the radial-max direction of the corresponding original or replacement path, by the high-point localization and support lower bound just used. More precisely outside the union D of those at most two caps (empty for non-retained samples) no changed path/point can win a support maximum larger than the baseline. Support functions of K^tr and K^tr_i coincide there, and likewise those of L^tr and L^tr_i. Minkowski addition of the same disk preserves that support agreement. This is deterministic for every original/replacement realization after truncation, regardless of whether the global good event (6) occurred.

Let F be an arbitrary k-dimensional linear subspace and e a unit vector in F. For any of these bodies C, its projection C|F still lies between balls of radii U=u+d_N and V=v+d_N in F. Its radial function in direction e satisfies
 ρ_(C|F)(e)=inf_{w∈S(F), w·e>0} h_C(w)/(w·e).
Only normals with w·e≥U/V can contribute a minimizing value, since h_C≥U and ρ≤V (a minimizing normal exists by compactness after excluding low cosines). Thus relevant normals have angular distance O(sqrt(log b)/b) from e. Enlarge caps D by this angular radius to D'. If e∉D', support agreement on all nearby normals implies equality of projected radial functions under resampling, separately for K and L. If e∈D', (5) and inball U imply
 |ρ_(K^tr|F)(e)−ρ_(L^tr|F)(e)|≤(V/U) δ_b≤C δ_b,
 and similarly after resampling: Hausdorff-close bodies containing UB have mutual inclusions scaled by 1+δ_b/U, and radial values transform by the same factor. Then
 |ρ_(K^tr|F)(e)^k−ρ_(L^tr|F)(e)^k|≤C_k b^(k−1)δ_b.
The corresponding discrepancy after resampling differs by at most twice this bound, and equals zero difference outside D'.

Kubota formula expresses V_k as a positive dimensional constant times the Grassmannian average of the projected k-volume; polar coordinates in F express that volume as 1/k times the integral of ρ^k on S(F) with its usual surface measure. If F Haar uniform and e uniform on S(F), then e is uniform on S^(d−1) by rotation invariance (includes k=1). Hence the average measure of D' is its spherical measure bounded by
 C_d (sqrt(log b)/b)^(d−1),
 since at most two caps of that radius occur. We obtain the deterministic influence estimate for the discrepancy D_k=V_k(K^tr)−V_k(L^tr):
 |D_k−D_(k,i)| ≤ C b^(k−1) δ_b (sqrt(log b)/b)^(d−1)
              = C b^(k−d−2) (log b)^((d+2)/2),                 (7)
and the difference is zero unless at least one of original/replacement paths hits u. This argument uses projection radial localization, not a mistaken assumption that volume differences of close bodies have small influence without cancellation.

## 5. Centered discrepancy is negligible

Apply Efron–Stein to the independent paired samples defining D_k. Its variance is ≤(1/2)Σ_i E[(D_k−D_(k,i))²]. Truncation makes (7) valid even on originally bad events, so no factor N multiplying a merely polynomial global failure probability. Use hit probability ≤2Q(u) for each replacement pair and the sharp candidate counts from §3 to get
 Var(D_k)≤C (log b)^(d+2) b^(2k−d−5+η)   (open),
 Var(D_k)≤C (log b)^(d+2) b^(2k−d−4+η)   (scaled closed).
Both are o(b^(2k−d−3)) because η<1. Thus ||D_k−E D_k||₂=o(b^(k−(d+3)/2)).

Return from truncated bodies to actual K_N,G_N+d_NB: on (6) they are identical. On failure, intrinsic volumes are bounded by dimensional constants times k-th powers of maximum radius plus shifts, by monotonicity/projection formula. All fixed radius moments are O(b^q) via union tail (2)/(3), and truncated bodies deterministically bounded by v+d_N. Apply Cauchy–Schwarz to the squared discrepancy on failure, giving L² norm ≤C b^k b^(−A0/4). Choose A0 large in terms of d,k (or all k≤d simultaneously), so this is o(b^(k−(d+3)/2)). The centered bound loses at most factor2. We have proved (1) with G_N replaced by G_N+d_NB.

Finally the standard parallel-body intrinsic-volume formula following from Steiner's identity writes
 V_k(G_N+d_NB)= V_k(G_N)+ Σ_{j=0}^{k−1} c'_(d,k,j) d_N^(k−j) V_j(G_N)
with fixed finite dimensional coefficients. V_0(G_N)=1. The centered Gaussian intrinsic-volume standards for j≥1 are O(b^(j−(d+3)/2)), as established in the credited literature. Since d_N=O(log b/b), each centered correction has L² norm O((log b)^(k−j) b^(2j−k−(d+3)/2)) which is o(b^(k−(d+3)/2)). Finite triangle inequality gives (1) as stated.

## 6. Variance and CLT

The prior Calka–Yukich Gaussian-polytope variance asymptotics (arXiv:1403.1010, Thm1.5), together with positive constants and intrinsic-volume CLTs for IID binomial G_N in Bárány–Thäle, Documenta Math.22 (2017)1429–1441, Thm1 and p1431, give
 Var V_k(G_N)∼c_(d,k)(log N)^(k−(d+3)/2), c_(d,k)>0,
and its own variance-normalized centered CLT. Thus its standard deviation is exactly a positive-constant multiple asymptotically of the scale in (1). The reverse triangle inequality for centered L² norms gives equal variance equivalents for K_N and G_N, and Slutsky the standardized normal limit. Since common coupling and A0 can be chosen for all finitely many k, the normalized centered vector difference tends to zero in L² coordinatewise as well. Any proven joint Gaussian limit transfers; we do not assert a novel limiting covariance matrix.

In dimension two the main companion additionally gives explicit mean-centering shifts finer than fluctuations from its stronger absolute comparison. The present centered argument supplies all d≥2 intrinsic-volume fluctuations, without requiring absolute error below the smaller high-dimensional variance scales. Prior source scope: the 2009 question asks also full finite-N distribution, which is not established. No growing-dimension theorem, interacting paths, anomalous diffusion, or claimed first-priority beyond checked searches.