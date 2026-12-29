# Exact chain metricization and exponent phases of Wasserstein spaces over arbitrary Polish bases

Frozen December 29, 2026. This is a generalization of §§2–2a of independently audited finite-base companion the companion proof (16548 bytes). The source context is Alattar–Che–Lenze, *Two-point measures and isometric rigidity of Wasserstein spaces*, arXiv:2612.25660v1, and Balogh–Ströher–Titkos–Virosztek, *A generic p-Wasserstein space is isometrically rigid*, arXiv:2611.19372v1. Neither source asks precisely this general chain-envelope question; the result gives an intrinsic metric invariant useful for their recovery problems. No new infinite-base isometric rigidity claim. Finite-base affine theorem is a separate result. Classical gluing, compactness of couplings, disintegration, density of finitely supported laws, and Wasserstein completeness on Polish metric bases are credited as standard antecedents (e.g. Villani, *Optimal Transport: Old and New*, Springer 2009, Chapters 4 and 6). The exact phase and metricization statement is the candidate here, not a first general metric or transport construction.

Source/priority: historical and exact current indexed queries for “Wasserstein metric chain envelope power metricization”, “Wasserstein chain metric exponent snowflake”, “metric envelope Wasserstein shortest path distance transport” returned conventional Wasserstein cost and graph routing techniques but no general equality below or exact zero-class phase. Own exact source prior already audited in finite-base companion; new independent direct WRS and exact broader prior gate requested. No external priority claim or publication before dual hard review.

## 1. Theorems

Let (X,d) be a nonempty Polish (complete separable metric) space, p≥1 finite. Write P_p(X) for its probability laws with finite pth d-moment, W_p their usual Wasserstein metric. For r>0 define base and measure chain pseudometrics
  ρ_r(x,y) = inf_{finite x=x_0,...,x_k=y} Σ_i d(x_i,x_{i+1})^r,
  E_r(μ,ν) = inf_{finite μ=μ_0,...,μ_k=ν in P_p(X)} Σ_i W_p(μ_i,μ_{i+1})^r.
Allow k≥1 including repeated points. Both are finite symmetric pseudometrics by concatenating chains, and ρ_r≤d^r, E_r≤W_p^r. They may assign zero distance to distinct points.

For 0<r≤p let
  T_r(μ,ν)=inf_{π∈Π(μ,ν)} ∫ ρ_r(x,y) dπ(x,y).
Then:

(i) E_p(μ,ν)=T_p(μ,ν) for every pair, even when these are degenerate pseudometrics.

(ii) For 0<r≤p, E_r≥T_r, and the exact zero-distance equivalence classes coincide:
 E_r(μ,ν)=0 iff T_r(μ,ν)=0 iff there exists a coupling π with ρ_r(x,y)=0 π-almost surely.
In particular E_r is a metric (separates all measures) iff ρ_r is a metric (separates all points).

(iii) For every r>p, E_r is identically zero.

(iv) If X has at least two points, define c(X)=sup{r>0:ρ_r separates points}, with value +∞ permitted. Then the corresponding exponent invariant of (P_p(X),W_p) equals
 c(P_p(X),W_p)=min{p,c(X)}.
This includes exact membership of the critical endpoint: for r≤p separation is exactly equivalent to ground separation; r>p never separates. For singleton spaces all such exponents vacuously separate, so the min formula is only for |X|≥2. In particular p is intrinsically recovered whenever c(X)≥p, including every non-singleton uniformly discrete Polish base, without any boundedness or finiteness. If W_p(X) and W_q(Y) are isometric then these minima agree; p=q follows when both bases have c(X)≥p, c(Y)≥q. Do not assert a finite base recovers p against any infinite competitor by this invariant alone; that was an additional topological argument in the finite-base companion.

(v) More structurally, let Y_r be the metric completion of the pseudometric quotient (X/ρ_r=0,ρ_r), and j_r:X→Y_r its canonical continuous map. For 0<r≤p,
 T_r(μ,ν)=W_1^{Y_r}((j_r)_#μ,(j_r)_#ν).
Thus exact E_r-zero classes are exactly equal pushforwards by j_r, and at r=p the metric completion of the Wasserstein chain-envelope quotient (P_p(X)/E_p=0,E_p) is canonically isometric to P_1(Y_p) with W_1. The original measure space may be a strict dense subset in that completion.

## 2. Measurability, moments and transport pseudometric

Concatenation gives the triangle inequality for ρ_r. Hence
 |ρ_r(x,y)−ρ_r(x',y')| ≤ ρ_r(x,x')+ρ_r(y,y') ≤ d(x,x')^r+d(y,y')^r,
so ρ_r is jointly continuous in the original Polish topology. In particular Z_r={(x,y):ρ_r(x,y)=0} is closed. The quotient metric is well-defined because the triangle inequality makes ρ_r constant on equivalence classes in each coordinate. The image of a countable d-dense set is dense in the quotient since j_r is continuous and surjective onto the quotient before completion. Thus Y_r is Polish, and j_r is a continuous Borel map (not necessarily injective or closed). For r≤p, j_r#μ has finite first moment: ρ_r(x,x_0)≤d(x,x_0)^r≤1+d(x,x_0)^p. Also integrals of ρ_r over every coupling finite, by its triangle and these moments.

T_r satisfies triangle by the usual gluing lemma for probability couplings on Polish spaces and the pointwise triangle of ρ_r. It is finite, symmetric, and diagonal zero, hence a pseudometric. The infimum is attained: couplings of fixed marginals are tight (choose high-probability compact sets for the two marginals, then product has high coupling probability), closed under weak convergence, and sequentially compact by Prokhorov; nonnegative continuous cost has weakly lower semicontinuous integral by Portmanteau. Thus a zero value is equivalent to a coupling supported on Z_r. If ρ_r separates points, Z_r is the diagonal, forcing equal marginals; if it does not, a pair of distinct Diracs gives T_r=0.

For r≤p, Jensen applied to probability couplings (t↦t^{r/p} concave) gives
 W_p(μ,ν)^r = inf_π (∫d^p dπ)^{r/p} ≥ inf_π∫d^r dπ ≥ T_r(μ,ν).
Consequently any finite measure chain has sum of W_p^r steps at least T_r of its endpoints, by the triangle inequality, proving E_r≥T_r. This covers r<1 as well, although W_r is not invoked. The lower bound at r=p is ordinary comparison of costs.

## 3. Finite packet routing and equality at the critical power

Take finite-support μ,ν on X and any coupling π, express it as finitely many labelled packets with masses m_{xy}=π(x,y). Diagonal packets stay, and for each other nonzero packet choose an arbitrary finite base chain from x to y. Route packets sequentially. At each elementary step moving one packet of mass m from a to b, the intermediate probability measure changes by m(δ_b−δ_a); nonnegativity is guaranteed by the conceptual label of that packet at a, even if other packets occupy a too. Every intermediate measure is finitely supported. An explicit transport coupling pinning every other packet and moving this one yields
 W_p^p≤m d(a,b)^p, and therefore W_p^r≤m^{r/p}d(a,b)^r.
After all packets have arrived the resulting measure is ν.

At r=p, choose π attaining T_p (for finite-support laws, the finite transportation polytope is compact), and for each of finitely many nonzero offdiagonal packets choose a base chain whose d^p cost differs from ρ_p(x,y) by at most ε>0. Such a chain exists by definition, including when ρ_p=0. Summing the elementary bounds gives total measure-chain cost≤T_p(μ,ν)+εΣ_{x≠y}m_{xy}≤T_p+ε. Infimum and ε→0 give upper bound, proving (i) for finite laws.

For general μ,ν∈P_p(X), finite-support laws μ_j,ν_j approximate in W_p by standard density. For completeness one can truncate to a large compact set whose outside p-moment tail is small and then quantize that compact set by finitely many d-balls of small radius; send everything outside to a fixed point. Probability laws on Polish spaces are tight, and one can restrict a large bounded-moment region first to ensure the outside integral bound. Coupling each point with its quantized image proves convergence. Then E_p(μ,μ_j)≤W_p(μ,μ_j)^p→0, similarly ν, and T_p satisfies the same domination. The triangle inequalities imply
 |E_p(μ,ν)−E_p(μ_j,ν_j)|≤E_p(μ,μ_j)+E_p(ν,ν_j)→0,
and likewise T_p. Finite-law equality passes to general laws. No compactness of X, shortest-path attainment, or geodesicity needed.

## 4. Exact zero sets at every r≤p

We already proved E_r≥T_r, and attainment identifies T_r=0 with a coupling π supported on the closed set Z_r. Assume T_r=0 and take such π. Equip X² with the complete separable product metric D((x,y),(x',y'))=(d(x,x')^p+d(y,y')^p)^{1/p}. Closed Z_r is Polish for restricted D. The coupling, viewed as probability law on Z_r, has finite pth D-moment about any fixed z_0∈Z_r (diagonal pairs always lie there), because its two marginals have respective finite d^p moments. Approximate π by finitely supported probabilities π_j on Z_r in W_p^D using finite-support density on this Polish subspace. Coordinate projections are 1-Lipschitz for D, so their marginal laws μ_j,ν_j converge respectively to μ,ν in W_p^d.

Every packet (x,y) of π_j has ρ_r(x,y)=0. Given ε>0, choose base routes for each nonzero packet at arbitrarily small d^r cost, say total cost per packet ≤ε/(1+N), where N is the number of packets. The elementary measure step estimate in §3 gives total measure-chain cost≤Σ m^{r/p} ε/(1+N)≤ε, since m≤1. Thus E_r(μ_j,ν_j)=0. By the triangle and E_r≤W_p^r,
 0≤E_r(μ,ν)≤W_p(μ,μ_j)^r+0+W_p(ν_j,ν)^r→0.
This proves all zero-class equivalences. In particular if ρ_r degenerates on a point pair then the associated distinct Diracs have E_r=0; otherwise T_r separates all laws (argument §2), hence E_r separates. No Lusin–Souslin or topology equivalence assumptions needed.

## 5. All r>p vanish and exact phase

For finite μ,ν choose any finite packet routing, even direct one-edge routes. Split each nonzero packet step of mass m from a to b into L equal consecutive substeps of mass m/L. Feasible since the packet is at a before split; after L substeps it is all at b. Total W_p^r cost for this step is at most
 L (m d(a,b)^p/L)^{r/p}=m^{r/p}d(a,b)^r L^{1−r/p}→0.
Finitely many steps yield E_r=0. Approximate arbitrary laws by finite laws exactly as §4; use triangle and upper E_r≤W_p^r to get E_r≡0. This holds even for unbounded and nongeodesic bases.

For ≥2 points the separating exponents of ρ_r form a downward closed set: if ρ_a(x,y)=0 for a>0, choose chains with sum d^a→0, eventually each d≤1, so for b>a their d^b sums also tend0. Thus failure propagates upward, separation downward. For 0<r≤1, d^r is itself a metric, so ρ_r=d^r separates. The set is nonempty, and its supremum c(X)≥1. By §§4–5, E_r separates precisely for r≤p and ρ_r separates. Taking the supremum gives min(p,c(X)), with the stated endpoint convention. For uniformly discrete X with inf_{x≠y}d(x,y)=δ>0, every base chain joining distinct points contains a step of length≥δ, hence ρ_r≥δ^r on distinct points, so c(X)=∞. No need countability explicitly (Polish uniformly discrete is countable). For geodesic X with ≥2 points, c(X)=1 because equally spaced segments on a geodesic give ρ_r=0 for r>1; thus this invariant alone cannot identify p in the geodesic regime.

## 6. Canonical quotient/completion structure

For r≤p use Y_r,j_r from §2. For any original coupling, its pushforward by (j_r,j_r) has cost equal to ∫ρ_r. Thus W_1^{Y_r}(j_r#μ,j_r#ν)≤T_r. Conversely any coupling η of these two pushforwards can be lifted to a coupling of μ,ν by the standard regular conditional probability/disintegration theorem on standard Borel spaces. Specifically take conditional laws μ_u,ν_v of the respective measures given j_r=u or v, defined for almost every u,v relative to their pushforward marginals, so μ_u and ν_v are supported on those fibers almost everywhere. The fiber property can be verified via equality of the joint law of (x,j_r(x)) to its disintegration; the diagonal relation {(x,u):j_r(x)=u} is Borel. Integrating their product μ_u⊗ν_v against η gives a coupling with marginals μ,ν whose pushforward is η and with exactly η's metric cost. Exceptional u,v sets are η-null by its marginals. Hence the reverse inequality follows by taking infimum over η. No assumption that j_r(X) is Borel as a whole, injective, or complete. This proves (v)'s formula and zero pushforward class equality.

At r=p, (i) identifies the measure pseudometric quotient with the subset {j_p#μ:μ∈P_p(X)} of P_1(Y_p), isometrically under W_1. This subset contains all finitely supported laws on j_p(X): choose one preimage for each of finitely many support points, yielding a finite p-moment law on X. Since j_p(X) is dense in Y_p, such finitely supported laws are W_1-dense in P_1(Y_p) by the same finite quantization argument (approximate support locations in Y_p by points of the dense image). The latter space is complete by standard Wasserstein completeness for complete separable base. Therefore it is the canonical metric completion of the quotient. No claim E_r=T_r for r<p, where packet powers are different and only inequality/zero classes is proved. No infinite-base affine isometry claim or sharp comparison of nonzero distances for r<p.

Frozen for independent dual HARD audit.