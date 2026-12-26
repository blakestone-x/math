# Elementary critical extinction and exact missed-set dimension for harmonic random-ball coverings

**Current verification status, 26 December 2026:** two separate independent internal mathematical audits passed. Original audited source SHA256 `b515c4c31f5acd389b9c14dbcf3d54e8391afb078a6859e33268814a41d20313`; the status update does not alter the proof. External priority and acceptance provisional.

26 Dec 2026. Stronger standalone companion to preceding polytope/planar domain result. We prove complete harmonic limsup threshold for all bounded regular C² domains in EVERY dimension, including the previously withheld smooth d≥3 critical equality; all polytope face thresholds retain equality. We also identify exact Hausdorff dimensions of subcritical missed sets on regular strata. Proof uses elementary finite-net extinction and second-moment energy, DOES NOT require invoking the full arbitrary-radii Shepp or Zhou theorem. Prior classical Dvoretzky problem, Shepp 1972 circle arbitrary-radii criterion, Billard/Erdős/Kahane/Mandelbrot critical harmonic circle work, and Zhou Sept2026 arXiv:2609.02156 arbitrary-radii torus criterion are credited; Zhou explicitly uses a more general population extinction mechanism with shared noise in §§4–6, and we make no novelty claim for that general mechanism. Oct21 2026 answer by jvvk to MO458793 already proves exact harmonic unit-disk coverage via Zhou and Shepp (https://mathoverflow.net/questions/458793/will-a-unit-disk-be-completely-covered-by-randomly-placed-disks-of-area-pi-fr); no new disk solution count. Anttila–Myllyoja arXiv2601.11470 general measures and critical exponents, random-cutout/Frostman second moment techniques likewise prior. Direct current conventional queries on harmonic Dvoretzky critical uncovered population, exact smooth domain boundary and polytope face solid-angle thresholds found classical results and Zhou, not this exact regular-domain classification. Priority provisional, two independent cold mathematical audits passed.

## 1. Statements

Let Ω⊂R^d be bounded open with positive volume V, X_n iid normalized Lebesgue in Ω, radii r_n=(cV/(κ_d n))^(1/d), c>0, E=limsup_n B(X_n,r_n) open balls. Let A=closure Ω, and uncovered-in-the-limsup sense set U=A\E (points covered at most finitely often).

**Theorem A (all full-dimensional compact convex polytopes).** For K=closure Ω a convex polytope, each face F including K has dimension k, and its inward local tangent cone at relint F is orthogonal product R^k×C_F. Let ω_F>0 be solid-angle fraction in normal dimension d−k, with ω_K=1. Every relative-interior face k>0 is completely covered infinitely often a.s. iff dcω_F≥k, including equality; vertices always covered. Therefore full limsup cover iff
  c≥ max_{F:k≥1} k/(dω_F).
If dcω_F<k, then a.s. dim_H(U∩relint F)=k−dcω_F. The total missed set dimension is the maximum of these positive values over subcritical faces, if any; no missed points in supercritical/critical faces. For orthotopes exact c*=2^(d−1)/d (d≥1) as ω_F=2^{−(d−k)} and max_{1≤k≤d} k/2^k=1/2.

**Theorem B (all bounded C² domains).** Assume compact embedded C² hypersurface boundary with uniform local graph radius and curvature bound (holds for usual bounded C² domain with compact regular boundary). Interior fully covered in limsup iff c≥1. Boundary fully covered in limsup iff c≥2(d−1)/d when d≥2, INCLUDING equality. Thus for d≥2 closure fully covered infinitely often a.s. iff c≥max(1,2(d−1)/d)=2(d−1)/d. If c<1, a.s. missed interior dimension d(1−c); otherwise no missed interior points. If c<2(d−1)/d, a.s. missed boundary dimension d−1−dc/2; otherwise no missed boundary points. In d=1 (finite intervals with regular boundary) endpoints always covered and interior threshold1. In particular c=1 suffices for every planar regular domain and polygon, but in smooth d≥3 a.s. missed set entirely on boundary with dimension d/2−1.
All statements on limsup and subcritical dimensions unchanged for CLOSED balls: upper/dim upper immediate by containment, lower use coefficients c'>c arbitrarily close and still subcritical, missed larger open balls imply missed smaller closed.

For full union (at least once), in both planar classes probability1 iff c≥1. For c<1 positive probability misses a compact interior patch even for closed balls, via finite-prefix avoidance in §5. For higher-dimensional full union no general threshold asserted: finite early balls can cover everything even below angle-based limsup threshold if radius large. No arbitrary fractal boundary or arbitrary radius sequence criterion.

## 2. Local critical covering lemma, elementary extinction

We state a slightly broader useful lemma. Let μ be a probability on R^d with density bounded above by B. Let S be a compact nonempty target covered, for all small r, by at most C r^−k balls of radius r centered in S (k>0). Let r_n=b n^−1/d, b>0. Assume constants a,η>0 s.t.
  inf_{x∈S} μ(B(x,r_n)) ≥ a/n−C n^−1−η
for all sufficiently late n, and a≥k/d. Then S⊂limsup B(X_n,r_n) a.s. for iid μ centers. The lower small-ball bound needed below also holds:
  inf_{x∈S} μ(B(x,r_N/4))≥c0/N for large N.              (1)
Indeed choose integer j≥4^d N with r_j≤r_N/4 and j≤4^d N+1; apply assumed bound at j. Alternatively in the applications this is immediate local solid angle or smooth half-ball volume.

Proof. Fix arbitrary tail start m sufficiently large. For dyadic N≥m let deterministic finite net {z_i}⊂S radius εr_N with cardinality ≤C'(r_N)^−k=CN^{k/d}, ε∈(0,1/8] fixed. Define compact cells S_i=S∩closed B(z_i,εr_N), which cover S; nets may vary arbitrarily with N and no nested-net property is needed. Let
  F_N=S\union_{n=m}^N B(X_n,r_n),
  Z_N=#{i:F_N∩S_i nonempty}.
F_N compact nested; all events measurable, e.g. F_N∩S_i nonempty iff max_{x∈S_i} min_{m≤n≤N}(|x−X_n|−r_n)≥0, continuous in finite center vector. If cell residual nonempty, NO one of balls m..N covers whole S_i. In particular every X_n avoids B(z_i,r_n−εr_N), because any point of S_i has distance≤εr_N to z_i, so strict containment in that ball would cover all S_i. 
Since density ≤B, annulus thinning costs
 μ(B(z_i,r_n))−μ(B(z_i,r_n−εr_N))
 ≤B κ_d (r_n^d−(r_n−εr_N)^d) ≤C ε r_N r_n^{d−1}.
Here r_n≥r_N when n≤N, shrunk radii positive. Sum over m..N bounded uniformly: r_NΣ r_n^{d−1}=O(N^−1/d N^{1/d})=O(1) (also d1). Hence
 P(F_N∩S_i≠∅)≤ exp(−Σ_{n=m}^N μ(B(z_i,r_n−εr_N)))
                     ≤ C_m N^−a,
using harmonic sum and summability of error n^−1−η. Therefore
 E Z_N≤C_m N^{k/d−a}≤C_m.                               (2)
For a>k/d this alone gives P(F_N nonempty)→0. At critical equality, need extinction, not merely bounded expectation.

Conditional on first N centers with 1≤Z_N≤M, order the at most M active cells deterministically. Partition the next N indices N+1,...,2N into M disjoint groups of size floor(N/M) (ignore remainder); assign one group to each active cell. Any new center in B(z_i,r_N/4) covers S_i, since distance to all its points ≤(1/4+ε)r_N≤3r_N/8<r_{2N}≥r_N/2 (strict if center in open ball). By (1) the independent centers of its group hit with probability ≥1−(1−c0/N)^{floor(N/M)}≥1−exp(−c0/(2M)) for N≥2M. All assigned groups conditionally independent, so
 P(F_{2N}=∅ | first N centers) ≥ q_M=[1−exp(−c0/(2M))]^M>0
on {1≤Z_N≤M}. It is important that no independence of residual cells themselves is assumed; we use disjoint future groups to achieve simultaneous extinction.

If p=P(intersection_{N≥m} F_N nonempty)>0, then P(F_N nonempty)≥p. By (2), choose finite integer M so C_m/M<p/2. Markov gives P(1≤Z_N≤M)≥p−C_m/M≥p/2 at each sufficiently large dyadic N. Therefore
 P(F_N nonempty)−P(F_{2N} nonempty) =P(F_N nonempty,F_{2N}=∅)≥q_M p/2,
impossible summing over infinitely many dyadic N. Thus p=0. Nested compactness yields finite cover of S by some balls in every fixed tail m a.s.; intersect all countably many m gives S⊂E. This proof handles harmonic critical exactly and does not claim arbitrary radii (where bounded expected population at critical may fail and Zhou's full generality requires more).

## 3. Matching noncoverage and exact dimension on regular patches

Assume instead S is a compact k-dimensional regular patch, with normalized probability σ on S satisfying σ(B(x,r))≤C r^k for small r (surface or Lebesgue patch), and matching covering net bound as above. Assume uniform hit expansion
 μ(B(x,r_n))=a/n+O(n^−1−η), x∈S,
where 0<a<k/d. Density bounded as above. We prove a.s.
  dim_H(S\E)=k−da.                                      (3)
For applications we need any such compact patch inside a stratum, followed by countable exhaustion. 
Upper: for fixed m define F_N and cells as §2. Estimate (2) still holds with actual exponent k/d−a>0. For any s>k−da, the active cells cover F_∞=intersection_N F_N, diameter≤2εr_N, and expected sum of their s-powers ≤C_m N^{(k−s)/d−a}, summable along dyadic N. By Tonelli these random cost sums tend0 a.s.; diameters tend0, so H^s(F_∞)=0. Since S\E=union_m F_∞(m), countable union and rational s gives upper bound a.s.

Lower: fix tail start m large. Write p_n(x)=μ(B(x,r_n)), p_n(x,y)=μ(B(x,r_n)∩B(y,r_n)). For m≤n≤N put q_N(x)=∏(1−p_n(x))>0 (take m with all p_n≤1/4). Define finite random measure on S
  dν_N(x)=1_{x∈F_N} q_N(x)^−1 dσ(x).
Expectation measure σ, so E ν_N(S)=1. Pair moment ratio
 E[dν_N(x)dν_N(y)]/[dσ(x)dσ(y)]
 = ∏_{n=m}^N [1−p_n(x)−p_n(y)+p_n(x,y)]/[(1−p_n(x))(1−p_n(y))].
For p,p'≤1/4, use 1−p−p'+u=(1−p)(1−p')+u−pp' to bound ratio by exp(u+C(p²+p'²)): denominator≥1−p−p'≥1/2, excess u[(denom)^−1−1]≤C u(p+p')≤C(p²+p'²) since u≤min(p,p'). Then log(1+v)≤v, nonnegative ratio. Since overlaps vanish when |x−y|>2r_n and u≤min(p,p')≤a/n+C n^−1−η, and Σp² finite uniformly, product≤C max(1,|x−y|^−da). Uniform constant N. Because σ has k-volume upper growth and da<k, pair kernel integrable: dyadic shells around each x yield finite geometric sum, diagonal σ atomless. Thus E ν_N(S)²≤C and for any fixed 0<s<k−da,
  E I_s(ν_N)≤C_s,
where I_s=∫∫|x−y|^−s dν_N(x)dν_N(y) is usual energy (infinite on diagonal, harmless for atomless μ). 
Paley–Zygmund gives P(ν_N(S)≥1/2)≥1/(4C). Markov choose common M finite with P(I_s(ν_N)>M)≤1/(8C). Thus uniformly N event G_N={mass≥1/2, energy≤M} has probability≥1/(8C). Limsup G_N has probability≥that constant (union tails, continuity), so on positive probability infinitely many good N. On each such sample, measures supported in fixed compact S and bounded in total mass, since |x−y|≤diam S implies I_s≥(diam S)^−s mass² (S nontrivial as k>0). Weak subsequence compactness gives limit ν with mass≥1/2. Each F_M compact and ν_N supported in F_M for N≥M, so weak limit supported in all F_M by closed-set Portmanteau. Energy lower semicontinuous via bounded continuous kernels min(|x−y|^−s,L) on compact S² and product weak convergence, then monotone L→∞, hence finite I_s. Standard Frostman energy implication gives dim_H(F_∞)≥s. Thus dim_H(S\E)≥s with positive probability.

This dimension event is tail-invariant because changing finitely many X_n does not change E. Measurability: F_∞(m) random compact (with empty allowed); hitting/containment of open sets obtained by compactness and finite F_N tests, equivalently decreasing limit of random compact sets. Hausdorff dimension of compact subset of Euclidean space is Borel in hyperspace, since for compact sets strict finite open-ball cover with rational centers/radii and total s-cost<δ can be checked in countable family and finite subcover; limits across scales and rational s determine dimension (ball covers give equivalent dimension). Dimension of S\E=union_m F_∞(m) is sup of countably many compact dimensions. Therefore Kolmogorov zero–one yields probability1 for each s<k−da, giving lower and (3). This also proves a.s. limsup noncoverage in subcritical case. For closed-ball limsup, use arbitrarily close larger coefficients c' still subcritical to get dimension lower by open larger-missed subset; upper immediate from open original. No exact dimension claim at critical because §2 says empty.

## 4. Apply to polytopes and smooth domains

For polytope relative face interior compact tangent cube S, local orthogonal product as follows. Write finite facet inequalities. At point in relint F active facets contain entire affine hull F, so normals perpendicular to face tangent L. Inactive inequalities uniformly strict on sufficiently small compact local tangent cube and its small transverse tube. Hence for all x in S and sufficiently small r, Ω∩B(x,r) agrees up to Lebesgue-null boundary with product tangent space×normal cone C_F intersect ball. Radial normal integration gives volume exactly ω_F κ_d r^d. Thus hit p_n(x)=cω_F/n exactly for all late n; compact tangent cube regular dimension k with net O(r^−k) and k-volume upper growth. Apply §2,3 a=cω_F. Countably cover each relative interior by such local closed cubes, all face conclusions including upper dimension; at least one such patch yields lower dimension if subcritical. Finite vertices each positive inward solid angle→hit probabilities∼positive/n and Borel–Cantelli. Interior F=K ω=1. Orthotope fraction2^{−(d−k)}, exact max as stated. All claims in Theorem A follow, including equality. No shape-dependent constants of general torus theorem needed.

For smooth domain interior, arbitrary compact interior small cubes have exact full ball volume κ_d r^d at late n, k=d,a=c, so §§2,3 give threshold1 and dimension d(1−c) below. Cover interior by countable cubes. For compact C² boundary, uniform local graph near x tangent hyperplane, graph height bounded C|y|² over radius r with normal orientation, domain one-sided. The difference of Ω∩B(x,r) from tangent half-ball has volume≤C r² · r^{d−1}=C r^{d+1}, uniformly in x by finite charts and curvature bounds. Therefore
  p_n(x)=c/(2n)+O(n^−1−1/d)
uniformly boundary. Compact surface has O(r^{−(d−1)}) net from finitely many smooth charts with bounded derivatives; local patches have normalized (d−1)-surface measure satisfying σ(B(x,r))≤C r^{d−1} by bounded chart/inverse derivative (choose small graph patch, Euclidean distances comparable tangent coordinate). Thus apply §§2,3 k=d−1,a=c/2, obtaining complete boundary threshold including equality and exact subcritical dimension. For d1 boundary finite points, hit constant/n and Borel–Cantelli. This proves Theorem B and high-dimensional c=1 boundary missed dimension. For all strata countable cover makes almost sure statements simultaneous.

## 5. Full union caution and planar conclusion

If limsup full cover a.s., certainly union full cover a.s. In planar classes c≥1 yields this. If c<1 choose c' slightly larger but c'<1. For any interior x, ball radius r'_1 has total volume c'V<V, so there exists y∈Ω outside its closed ball, even positive measure; strict distance >r'_1. Choose small compact interior cube S about y and open neighborhood W of x with all pair distances >r'_1. Condition on first m−1 centers in W (positive probability), guarantees enlarged balls miss S. Independently, tail second moment on S at c'<1 yields positive chance a point missed by all enlarged open balls indices≥m (e.g. positive mass of limiting measure in §3). Therefore original closed full union fails with positive probability. Exactly whole-union probability1 iff c≥1 for both planar classes. For higher dimensions if c between1 and angle threshold, no full-union negative claim unless such prefix-avoidance geometry holds on a subcritical stratum. This distinction avoids turning a tail zero–one law into false union zero–one.

## References and status

- L. A. Shepp, Covering the circle with random arcs, Israel J. Math. 11 (1972), 328–345. Classical arbitrary-radius cover criterion.
- Yechi Zhou, The higher-dimensional Shepp problem: an exact criterion for random ball coverings of tori, arXiv:2609.02156 (2026), https://arxiv.org/pdf/2609.02156. Full arbitrary decreasing radii and shared-noise population extinction in §§4–6, more general than harmonic lemma §2. Credited as related prior; elementary proof here does not assume its theorem.
- Roope Anttila, Markus Myllyoja, Dvoretzky covering problem for general measures, arXiv:2601.11470, Theorems2.1,2.6,2.7. Critical polynomial exponent and general real-line capacity, no claimed novelty for those.
- MO458793 jvvk Oct21 2026 already proves original harmonic disk exact via above torus criterion and Shepp; prior correct and explicitly credited. 
- Standard Frostman energy dimension and second-moment random-cutout method, used explicitly with all required bounds here.

Novelty of exact regular-domain face-angle/critical smooth classifications and missed dimensions provisional, not general random-covering theory or classical harmonic circle/disk solution. No external acceptance or Lean. Two independent cold mathematical audits passed.