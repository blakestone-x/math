# Circumradius logarithmic-excess central limit theorem

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `e04d6f6abe0c01fb7bd45793b12bf63d0a90ce66e8ee70cc61e92b0741539d79`. Prior χ² mixture for monotone cone credited.


Candidate addendum, 26 December 2026. Parent Panzo–Socher exact Gamma diameter / joint Gaussian theorem source SHA d0ec0986f15b8fcea6cf325bf72a3b77f5c7768bf7123e873cf4ea7dce07ed5a; logarithmic circumradius companion exact17340B SHA 21c85535d2a8110066b37e3da8c6b4dc10b1af948cfe8937ee69d60ab474c105. Same primary source DOI10.4153/S0008439525101112 and Remark2.12. This upgrades the logarithmic excess to a centered CLT and identifies its Gaussian as independent of the endpoint norm fluctuation. Standard conic intrinsic-volume mixture and monotone-cone statistical dimension are explicitly prior. No external priority statement.

## 1. Statement

For standard d-dimensional Brownian path B, let Q_d=|B_1|², R_d the hull's circumradius, Y_d=R_d²−Q_d/4. Then jointly,

 ((Q_d−d)/√d, [Y_d−(1/4)log d]/√log d) ⇒ (Z,U),             (1)

where Z~N(0,2), U~N(0,3/16) are independent. Every mixed integer moment converges, with all fixed absolute moments uniformly integrable. In particular Var(Y_d)∼(3/16)log d and E Y_d=(1/4)log d+o(√log d). This does not identify the joint law of U and the diameter Gamma excess. The inverse-radius mean in the previous companion remains valid.

## 2. Exact reduction recalled

Use the logarithmic companion's notation:
 μ ranges over probability measures on [0,1], q=F_μ−1/2 nondecreasing, |q|≤1/2, r=√d q.
 z_d(t)=A_d(t)/√d with A_d=|B_t|²−B_t·B_1.
 By the exact variance dual and integration by parts,
 Y_d=sup_r [−∫r dz_d−|∫q dB|²].
Here all integrals with r or q are pathwise bounded-variation integration by parts, not adapted stochastic integrals.

There is a standard scalar bridge b, independent of Q_d (constructed from the rotated independent vector bridge by supplementing it with an independent scalar endpoint normal and sign-flipping its Brownian increments at 1/2). For a_d=√(Q_d/d),

 z_d=a_d b+e_d,   |e_d(t)|≤C_d w(t),  w(t)=[min(t,1−t)]^α, α∈(1/2,1),

with C_d having all fixed positive moments uniformly bounded. This is established explicitly in companion §3. Note w'∈L² and both b,e_d vanish at endpoints.

For a continuous z with zero endpoints and λ>0 let

 L_d(z,λ)=sup_{r nondecreasing, |r|≤√d/2}
                 [−∫ r dz−λ||r||_2²].
 
The companion near-isometry §4 states that on an event G_d of complement probability O(exp(−c√d)), uniformly over all such r,

 | |∫q dB|²−||r||² | ≤ ε_d ||r||²+δ_d,

where ε_d=O(d^−1/4 log d) and δ_d=o(1) deterministic. Thus on G_d,

 L_d(z_d,1+ε_d)−δ_d ≤ Y_d ≤ L_d(z_d,1−ε_d)+δ_d.               (2)

We strengthen the companion's perturbation bound to O_{L^p}(1), rather than O(√log d), by controlling isotonic fitted slopes away from the endpoints.

## 3. Fine-grid approximation

Use N_0=ceil(d^4) equal grid and let L_{d,N}(z,λ) be the same maximum restricted to grid-step r. Any feasible r corresponds to μ; round μ downward to grid as in previous companion. From |∫r dz−∫r_N dz|≤√d ω_z(1/N) and | ||r||²−||r_N||² |≤d/N (where ω_z means maximum left-grid-cell oscillation), we have

 0≤L_d(z,λ)−L_{d,N}(z,λ)≤√d ω_z(1/N)+λ d/N.                (3)

For z=z_d and N=N_0 the right side is o(1) on an event of complement probability O(exp(−cd)). Indeed the Brownian vector modulus on each cell is ≤d^−1 except with exp-small probability, as established in companion §4 using per-coordinate threshold d^−3/2. Also sup_t |B_t|≤C√d with complement exp(−cd), since scalar Brownian sup squares have a finite positive exponential moment by reflection, and coordinates independent. Thus for points in same cell

 |z_d(t)−z_d(s)| ≤ d^−1/2 |B_t−B_s| (|B_t|+|B_s|+|V|) ≤ C d^−1.

For z=a_d b the scalar bridge modulus gives (3)→0 in every L^p (uniform bounded moments of a_d and Hölder). For z=z_d the same convergence in L^p follows even on the bad event: bound ω_z≤2 sup|z|≤C d^-1/2 sup|B|², and sup|B|²=O_{L^p}(d), giving O_{L^p}(d) after multiplying √d, overwhelmed by exponential failure probability via Cauchy–Schwarz. This works uniformly for all λ in a fixed compact interval such as [1/2,2].

## 4. Endpoint slopes and bounded linear perturbation

For any grid N, optimize over nondecreasing r_j with |r_j|≤√d/2. Since
 −∫r dz=Σ_j r_j[-(z(j/N)−z((j−1)/N))],
the unbounded optimum is the isotonic least-squares projection of the vector y_j=−N[z(j/N)−z((j−1)/N)]/(2λ). Its fitted maximal constant blocks have value equal to block average of y: perturb the common block value by small increments of both signs (adjacent distinct blocks have strict gap), differentiate the squared errors. Thus every suffix beginning at the start of the fitted block containing j has average y at least the fitted value, since later fitted block means are no smaller. Similarly the prefix ending at the end of that block has average y no greater.

The constrained optimum is precisely this fitted vector clipped into [−√d/2,√d/2]. A proof: write x=Π_M y for projection onto the unbounded monotone cone, x'=clip(x). Then for any feasible v, (x−x')·(v−x')≤0 coordinatewise. Also (y−x)·v≤0 by the cone projection inequality, and (y−x)·x'=0 because x' constant on each fitted block and residuals sum zero in each block. Therefore (y−x')·(v−x')≤0 for all feasible v, the projection characterization. In particular clipping cannot increase any absolute coordinate.

Since z(0)=z(1)=0, the suffix/prefix averages above bound every grid-step fitted r_j, even after clipping, as follows:

 |r_j| ≤ (1/(2λ)) [
         sup_{s≤(j−1)/N}|z(s)|/(1−s)
        + sup_{s≥j/N}|z(s)|/s ].                              (4)

Here the actual suffices and prefixes correspond to grid points; relaxing to all s only enlarges the right side. Sign checks: suffix starting l averages y = z((l−1)/N)/(2λ[1−(l−1)/N]); prefix ending k averages y=−z(k/N)/(2λ[k/N]). These yield the asserted upper/lower bounds.

For z=a_d b or z_d=a_d b+e_d and every fixed p≥1, scalar bridge endpoint sup moments give

 ||sup_{s≤t}|z(s)|/(1−s)||_p ≤ C_p (1−t)^−1/2,
 ||sup_{s≥t}|z(s)|/s||_p ≤ C_p t^−1/2.                         (5)

To see the first bridge estimate partition 1−s∈[1−t,1] into dyadic shells H≤1−s≤min(2H,1). The bridge sup over the last min(2H,1) times has L^p norm≤C_p√H (Brownian representation/reflection); divide by H and sum geometric terms to obtain C_p(1−t)^−1/2. Reflect for the other. The e_d contribution follows from |e_d(s)|≤C_d min(s,1−s)^α and α−1>−1/2. Products with a_d,C_d estimated by Hölder using their higher moment bounds; no independence assumed.

Consequently for t inside grid cell j, (4)–(5) give

 ||r_j||_p ≤ C_p[t^−1/2+(1−t)^−1/2],

uniform in d,N and λ∈[1/2,2]; using j/N≥t and 1−(j−1)/N≥1−t only improves the estimate. Therefore for either grid optimizer r,

 ||∫_0^1 |r(t)| |w'(t)| dt||_p ≤ C_p∫_0^1 [t^−1/2+(1−t)^−1/2]|w'(t)|dt <∞, (6)

since α>1/2. Minkowski justifies integrating these L^p bounds. This is stronger than a bound by the total L² norm (which is on the √log scale).

For any feasible r,
 |∫ r de_d| ≤ √d C_d ∫ w(t)dμ(t)
              ≤ C_d ∫ |r(t)| |w'(t)|dt.
This follows by pathwise BV integration by parts, e_d vanishing endpoints, |e_d|≤C_dw, and w vanishing endpoints with derivative integrable; no differentiability of e_d is used. Evaluating at the two grid optimizers for z_d and a_d b, the absolute difference of their maximal objectives is bounded by the maximum of these two linear perturbations. By (6) and Hölder it is O_{L^p}(1), uniformly in d,N and λ∈[1/2,2]. Apply the fine-grid approximation (3) with N_0 to get

              L_d(z_d,λ)−L_d(a_d b,λ)=O_{L^p}(1).             (7)

The statement of uniformity means a uniform moment bound for each λ (and the same holds for arbitrary deterministic λ_d in this interval); no simultaneous random optimizer across continuum λ is needed below.

## 5. Removing the near-isometry and scalar amplitude

The logarithmic companion §5 upper-grid argument bounds every fixed p-th moment of L_d(a_d b,λ)/log d uniformly in λ bounded away from zero and bounded above. Equation (7) extends this bound to z_d for λ∈[1/2,2]. At an optimizer for penalty λ, its L² norm squared is at most 2 L_d(z,λ/2)/λ: evaluate the same optimizer at λ/2 and subtract the nonnegative original maximum. Existence of a continuous optimizer follows from compactness of probability measures μ in the weak topology, continuity of both ∫z dμ and ||F_μ−1/2||² (cdf convergence at all continuity points and dominated convergence); the grid alternative gives the same norm bound for approximate optimizers. It follows that changing λ by ε_d between 1±ε_d and 1 changes maximal values by O_{L^p}(ε_d log d)=o_{L^p}(1). For the λ/2 bound the previous companion pure upper estimate applies beyond [1/2,2], or restrict to λ≥1 for direct lower comparison and enlarge the constants in (4)–(7) to λ∈[1/4,2]; all proofs require only λ uniformly positive.

Similarly a_d−1=O_{L^p}(d^-1/2). For a in [1/2,2], at an optimizer of L_d(a b,1),
 a|∫r db|=L_d(a b,1)+||r||² because objective is nonnegative and a>0. The preceding norm bound controls this by O_{L^p}(log d) for a=a_d and for a=1. Comparing objectives at the two optimizers gives L_d(a_d b,1)−L_d(b,1)=O_{L^p}(d^-1/2 log d)=o_{L^p}(1) on a_d∈[1/2,2]. Outside this event χ² concentration gives exp-small probability; direct bound |∫r db|≤√d sup|b| and all moments of a_d suffice by Cauchy–Schwarz.

Combining (2), (7) and these comparisons yields

                       Y_d−L_d(b,1)=O_{L^p}(1)               (8)

for every fixed p≥1. On the bad event of the near-isometry inequality use Y_d≤sup|B|² and L_d(b,1)≤√d sup|b|, each with at most polynomial d moments, so exponentially small probability contributes o(1) to each fixed moment. This completes the uniform O(1) comparison needed for the CLT and shows why no unjustified independence of random optimizer is used.

## 6. Pure bridge optimum and exact chi-square mixture

For grid N, let g_j=√N[b(j/N)−b((j−1)/N)] as before, distributed like g^0_j−mean(g^0). Dropping amplitude restriction gives U_N=(1/4)||Π_{M_N}(-g)||² with M_N monotone cone in R^N. Since M_N is the orthogonal direct sum of the constant line and its centered monotone cone, and g is standard Gaussian on the zero-sum subspace, the projection norm squared has the exact mixture

              4 U_N ≡_law Σ_{i=2}^N I_i X_i,                (9)

with I_i independent Bernoulli(1/i), X_i independent χ²_1, all independent. Here are the precise classical inputs. Conic intrinsic volumes of the full type-A Weyl chamber M_N are unsigned Stirling numbers of the first kind [N,k]/N!, as stated in *Conic intrinsic volumes of Weyl chambers*, arXiv:2005.06205, Theorem 1.1 Eq(1.1), which also credits earlier results/Sparre Andersen. Centering removes the constant line, shifting the conic intrinsic-volume index down by one (direct product with a line adds one to the face dimension under Gaussian projection). McCoy–Tropp, *From Steiner formulas for cones to concentration of intrinsic volumes*, arXiv:1308.5265, Corollary 3.2 gives that the squared projection norm is a mixture of χ² variables with these centered intrinsic-volume weights. Unsigned Stirling normalized weights have generating function (z)(z+1)...(z+N−1)/N!=∏_{i=1}^N(1−1/i+z/i), the pgf of independent Bernoulli sum Σ_{i=1}^N I_i, with I_1=1. Removing the constant line gives Σ_{i=2}^N I_i. Conditional on indicators the sum in (9) is χ² with that many degrees of freedom, proving the equality in distribution. The mixture is a classical finite-cone fact and not claimed new here.

From (9), E(4U_N)=H_N−1=log N+O(1) and Var(4U_N)=Σ_{i=2}^N(3/i−1/i²)=3 log N+O(1). The third centered absolute moments of each I_i X_i are O(1/i), hence the Lyapunov ratio O(log N/(log N)^{3/2})→0. Therefore

 [U_N−(1/4)log N]/√log N ⇒ N(0,3/16).                          (10)

All fixed moments converge. One direct argument for their uniform integrability: even centered moment expansion of the independent sum in (9), each singleton index vanishes, and each term with multiplicity k≥2 has absolute expectation O_k(1/i) by χ² moments; summing distinct indices of a 2m-th moment gives O_m((1+log N)^m). Taking arbitrarily large m bounds higher standardized moments. This also recovers uniform log-scale uncentered moments.

Let ℓ_d=(log d)^{1/4}, N_−=floor(d exp(−ℓ_d)), N_+=ceil(d exp(ℓ_d)), for sufficiently large d. Then log N_±=log d±ℓ_d+o(1), both differences o(√log d).

For lower comparison L_d(b,1)≥restricted optimum on grid N_−, whose unconstrained optimizer is r_j=(√N_−/2)Π_M(-g)_j. The amplitude bound is satisfied except with super-polynomially small probability: as above fitted coordinates are block means of input and bounded in abs value by max|g_j|, and failure implies max|g_j|>√(d/N_−). Gaussian variance≤1 union bound gives probability≤2N_− exp(−d/(2N_−)), decreasing faster than d^-A for every fixed A because d/N_−∼exp(ℓ_d)>power of log d. On success L_d(b,1)≥U_{N_−}. If needed on failure both L_d(b,1)≤√d sup|b| and U_{N_−}≤||g||²/4 have polynomial moments in d, and Cauchy–Schwarz makes failures negligible for centered moments.

For upper comparison (3) with N_+ gives

 L_d(b,1) ≤ U_{N_+}+√d ω_b(1/N_+)+d/N_+ = U_{N_+}+o_{L^p}(1),

since √d ω_b has moment bound C_p√[d log(N_++1)/N_+]=O_p(√log d e^-ℓ_d/2)→0. The two bounding U variables use the same bridge, but (10) and log N_±=log d+o√log d give the same marginal limit after centering by (1/4)log d and scaling by √log d. Squeezing cdfs (add probabilities of vanishing errors/failure) proves

 [L_d(b,1)−(1/4)log d]/√log d ⇒ N(0,3/16).

Centered absolute moments are uniformly bounded at every fixed higher order by the same squeeze on the good lower-feasibility event (absolute value of something between bounds is bounded by sum of their absolute values), plus super-polynomially negligible failure and the upper approximation. Hence convergence of moments. Equation (8) transfers both results to Y_d.

Finally the pure bridge b is independent of Q_d for each d by its construction from the rotated bridge and additional independent endpoint normal; hence the pure optimum L_d(b,1) is independent of (Q_d−d)/√d. Its CLT together with the endpoint χ² CLT and (8) yields the independent joint limit (1). Higher mixed moments by Hölder and the uniform bounds prove moment convergence. No inference of independence from the diameter's local Gamma correction, which depends on endpoint bridge paths, is made.

## References

Panzo–Socher and the exact parent logarithmic companion cited above. Direct primary mixture checks: arXiv:2005.06205, https://vmsta.org/journal/VMSTA/article/245/read Theorem 1.1 Eq(1.1); McCoy and Tropp, arXiv:1308.5265, Corollary 3.2, https://arxiv.org/pdf/1308.5265. The new element is the O(1) transfer of Brownian hull optimization to pure bounded isotonic bridge optimization using endpoint slope envelopes, then the two-grid squeeze on the CLT scale. Standard finite-cone mixture remains credited. Focused prior gate for circumradius plus isotonic/log dimension yielded no matching work; not an exhaustive priority determination.
