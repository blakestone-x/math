# When is Voronoi volume estimation always more precise than point counting? Exact characterization and high-intensity reversal

Independent proof candidate; no external acceptance or historical-first claim. Primary source Matthias Heveling and Matthias Reitzner, *Poisson–Voronoi approximation*, Annals of Applied Probability 2009, arXiv:0906.4238, https://arxiv.org/pdf/0906.4238, printed p.4 (zero-index PDF p.3 lines 185–201). After identifying the usual Poisson counting estimator and asymptotic variance improvement for Voronoi reconstruction, the authors ask whether the advantage could hold for arbitrary point processes, giving random lattices as an example. We answer the universal comparison negatively, with an exact all-window characterization and counterexamples even in the intended fixed-window, increasing-intensity setting. The source's rigorous Poisson large-intensity result is not contradicted. Direct live WRS search of 0906.4238 and Heveling returned 0 matching works Dec28. Direct broad conventional and indexed Diderot/WRS searches found source and follow-up Poisson limit theory, not this general point-process variance characterization or scaled periodic counterexample. Internal repo exact search found unrelated Poisson approximation variance, resampling, and Hausdorff results. Further specialized prior and independent mathematical review required.

## 1. Theorems

Let X be a stationary simple locally finite point process on R^d, 0<λ<∞ its intensity, almost surely nonempty, with finite local second count moments: E X(B)^2<∞ for each bounded Borel B. Let C(x,X) be its ordinary Euclidean Voronoi cell. For a bounded Borel set A define
N(A)=X(A)/λ,     V(A)=Σ_{x∈X∩A}|C(x,X)|.
The latter equals volume of the source's Voronoi reconstruction: intersections between distinct cells have Lebesgue measure zero. Let W be the volume of the root cell under the stationary Palm law P^0 of X.

(A) Both estimates are unbiased for |A|. The following are equivalent:
(i) Var V(A)≤Var N(A) for every compact convex A with nonempty interior;
(ii) the inequality holds for all sufficiently small translates of rK for one fixed compact convex K with interior, as r↓0 (or merely an infinite sequence r→0);
(iii) W=1/λ almost surely under P^0;
(iv) V(A)=N(A) almost surely simultaneously for all bounded Borel A.
Thus nonconstant typical Voronoi cell volume forces strict reversal on every sufficiently small scaled copy of any fixed convex body. More precisely,
liminf_{r↓0} Var V(rK)/Var N(rK) ≥ λ² E^0 W²,
including infinity if the Palm second moment is infinite. If the weighted random measure V has finite local second moments, the limit exists and equals the right side. In particular even for the Poisson process the strict finite-window comparison goes in this reverse direction at sufficiently small windows; this is a finite-window observation, not a challenge to the Poisson asymptotic as intensity→∞ for fixed K.

(B) For every d≥1 and every desired finite factor M, there is a fixed stationary ergodic uniformly discrete relatively dense periodic-motif process X, and fixed unit cube K=[0,1]^d, for which deterministic dilations X_m=t_m X with t_m↓0 have intensity→∞ and
Var V_m(K)> M Var N_m(K)>0
for every m≥1. Both remain unbiased and the displayed ratio is exactly independent of m. The source's hoped-for improvement is therefore false even along a sequence of increasing intensities at a fixed convex window, with a regular deterministic geometry randomized only by uniform translation.

(C) In every d≥2 there is a fixed stationary ergodic periodic-motif process X and fixed rectangular convex K, dilated as t_m X with intensity→∞, such that Var N_m(K)=0 while Var V_m(K)>0 for every m. No universal finite variance ratio holds in this dimension, even for a single fixed process and fixed window along infinitely many intensities.

No assertion all random lattices must have inequality reversed: a translated Bravais lattice of fixed covolume has constant cell volumes and both estimators coincide. Nor does any of this contradict a Poisson high-intensity asymptotic, or imply that all mixing processes have worse reconstruction at high intensity.

## 2. General Palm proof

Tie hyperplanes of distinct points form a countable union of null sets for each locally finite configuration. Since configurations are nonempty, every location has a nearest point, and its unique cell almost everywhere. The deterministic transport of Lebesgue mass to nearest nucleus is invariant under simultaneous translation. The mass transport identity (or Campbell–Palm applied to incoming/outgoing mass) gives λ E^0 W=1. Here this identity may be justified without assuming W finite: for any bounded test set B of positive volume, stationarity and Tonelli applied to the transport density 1_{y∈C(x,X)} give total incoming expectation E Σ_{x∈X∩B}|C(x,X)|=|B| because outgoing rate is exactly unit mass per volume. To see the stationary equality directly, integrate the displacement u=y−x in Campbell–Palm: expected incoming into B and expected outgoing from B are respectively λ∫du E^0[1_{u∈C(0,X)}]∫dx 1_{x∈B} and the same expression with ∫dx 1_{x+u∈B}, both equal. Thus Palm W is finite a.s. and both estimators are unbiased.

Let A_r=rK, v_r=|A_r|. Its diameter tends to zero. By refined Campbell,
E[X(A_r)(X(A_r)−1)]≤λ v_r E^0[X(B(0,diam A_r)\{0})].
The Palm expectation on the right tends to zero. Indeed local finite second count moments imply finite reduced Palm neighbor expectation on every bounded ball: fix an auxiliary unit cube D, integrate the local count around each x∈D under Campbell, and bound the sum by X(D+B_R)^2. Dominated convergence then uses simplicity and local finiteness under Palm. Consequently Var N(A_r)=v_r/λ+o(v_r) (unbiased mean squared term v_r² negligible).

The squared weighted sum has nonnegative cross terms, hence E V(A_r)^2≥λ v_r E^0 W², by the marked diagonal Campbell identity. This bound is valid with infinite values. Subtract the squared mean v_r² to obtain the stated lower ratio. Since E^0 W=1/λ, Jensen gives λ² E^0 W²≥1, with equality iff W=1/λ a.s., including infinite moment case automatically strict. This proves the necessary condition even if one tests only a sequence of arbitrarily small convex windows.

If W is constant under Palm, Campbell on increasing boxes shows with probability one every point of X has that exact Voronoi volume: expected number of exceptions in each fixed bounded box is zero, and a countable box cover suffices. Thus V and N are exactly equal as random measures, proving sufficiency and all simultaneous claims.

For the optional exact limit under finite local second V moments, apply the same small-neighbor argument to the nonnegative mark-pair Palm reduced measure
ν(D)=E^0[W_0 Σ_{y∈X\{0}} W_y 1_{y∈D}].
It is locally finite by Campbell applied to pairs with first point in auxiliary unit cube and both points within a larger bounded cube; their weighted sum is at most the squared V mass of that larger cube. Simplicity entails ν({0})=0. Hence the weighted cross contribution E Σ_{x≠y∈X∩A_r} W_x W_y≤λ v_r ν(B(0,diam A_r))=o(v_r). The exact ratio follows. No decay of correlations required.

The almost-sure-nonempty hypothesis excludes processes with an empty global component of their law; without it, the reconstruction is not generally unbiased. This issue does not arise for the explicit stationary ergodic examples.

## 3. A one-dimensional periodic high-intensity counterexample with arbitrary finite factor

Fix integer k≥3 and rational δ>0 small enough that (k−1)δ<1/4. Let
P={jδ+z: j=0,…,k−1, z∈Z}
and X=P+U, U uniform in [0,1). This is stationary and ergodic under the full real translation group (the torus shift is transitive and its Haar measure ergodic); simple, uniformly discrete and relatively dense. Intensity is k. The cyclic gaps are δ repeated k−1 times and g=1−(k−1)δ once. The cell lengths are two end weights w_0=w_{k−1}=(g+δ)/2 and k−2 interior weights w_j=δ. They sum to 1, as they must. Under Palm the weights each have probability 1/k. Hence
k² E^0 W² = k Σ_j w_j² → k/2 as δ↓0.
Choose k>2(M+1) and δ sufficiently small so k² E^0 W²>M (and nonconstant weights). Choose integer q large with ℓ=1/q<min(δ,g) and kℓ<1.

Consider for any m≥1 the base interval I_m=[0,m+ℓ]. The contribution of the first m complete periods is deterministic: k m points, total Voronoi length m. The remaining interval of length ℓ contains at most one point; boundary equalities have probability zero under U. Its occupancy J is Bernoulli(kℓ), and conditional on J=1 each motif point type is uniform (the k disjoint intervals for U each have length ℓ). The mark W has the Palm weight law. Thus exactly
Var N(I_m)=ℓ/k−ℓ²,
Var V(I_m)=kℓ E^0 W²−ℓ².
The ratio is
(k² E^0 W²−kℓ)/(1−kℓ)>M
after increasing k if necessary (E^0 W²≥1/k², and the ratio is at least k² E^0 W²). Both positive. Let t_m=1/(m+ℓ) and take X_m=t_m X, window K=[0,1]. Counts correspond to I_m and intensity is k/t_m, while Voronoi lengths scale by t_m. Both variances multiply by t_m², so the same ratio holds for every m. This is the intended fixed-window and diverging-intensity regime, not merely an example where the window shrinks against fixed intensity.

## 4. Product extension for every dimension, fixed unit cube

Use the base process X=P_d+U where P_d=P×(ℓ Z)^{d−1} and U is uniform on the product period rectangle [0,1)×[0,ℓ)^{d−1}. Equivalently independent coordinate shifts. It is stationary and ergodic under R^d translation by Haar transitivity, uniformly discrete and relatively dense, intensity k/ℓ^{d−1}. The Voronoi cell of a Cartesian-product point is the Cartesian product of its one-dimensional Voronoi cells because the squared distance separates in coordinates. Its volume is w_j ℓ^{d−1}. Retain the same t_m and K=[0,1]^d, so the base window is I_m^d. In each of the last d−1 coordinates there are exactly J_m=(m+ℓ)/ℓ=qm+1 points for almost every shift, an integer. Therefore
N_base(I_m^d)=J_m^{d−1} ℓ^{d−1} N_1(I_m),
V_base(I_m^d)=J_m^{d−1} ℓ^{d−1} V_1(I_m).
Both variances multiply by the same deterministic square, and subsequently by t_m^{2d} upon dilation. This proves (B) for all fixed dimensions, including the requirement that the test window itself is the unit cube independently of the chosen factor.

## 5. Exact zero count variance with positive reconstruction variance, d≥2

In d=2 fix k=3 and a large height L (e.g. L=10). Take periodic motif
P_2= {(0,0),(1/3,0),(2/3,L/2)} + (Z×LZ)
and shift uniformly over [0,1)×[0,L). There are k points per period block, intensity k/L. Denote their full Voronoi areas w_0,w_1,w_2, summing to L. We prove w_2>L/3 and hence the weights are nonconstant. For y∈[L/4+1/(4L),3L/4−1/(4L)] the squared vertical distance to the closest low row (height multiple of L) exceeds squared vertical distance to high row L/2 by at least 1/4. At each x the nearest high-row point is within horizontal distance≤1/2 since those points are 1-periodic. Thus except equality boundaries the nearest point is a high-row point (and in that y strip nearest high row is L/2). The high-row cells together cover this full-horizontal strip of height L/2−1/(2L). Translation by one in x maps their cells to each other, so the area contribution per high-row nucleus is at least L/2−1/(2L)>L/3 at L=10. This argument can be formalized by integrating over x∈[0,1) and summing indicators for all high-row translations (their contributions sum to one a.e. on the strip). No explicit other cell areas required.

Put t_m=1/(m+1/k) and fixed K=[0,1]×[0,kL]. The base K/t_m has x width m+1/k and y height (km+1)L. The x projections of all motif/column types form the exact spacing-1/k lattice. Thus exactly km+1 columns lie in the x interval for almost every x shift, including m full sets of three types plus one extra type j, which is uniform in {0,1,2}. In each column the y coordinates are L-periodic (with row offset possibly L/2), so exactly km+1 points lie in the y interval regardless of y shift. Total count is (km+1)^2 deterministically. The unscaled total cell volume in the window is
(km+1)(mL+w_j).
It has strictly positive variance because the motif weights are nonconstant. After scaling by t_m² for volume, positivity remains; normalized count variance remains zero. This is an ergodic stationary regular point process under all translations, not a mixture of different intensities.

For d>2, take Cartesian product with Z^{d−2}, independent uniform translation of all coordinates, and additional sides of K equal to k. Then the base coordinate widths k(m+1/k)=km+1 are exact integer periods, all extra counts multiply deterministically; the cell-volume factors in those coordinates are one before scaling. The same conclusions follow, proving (C).

## 6. Interpretation and prior

The all-window universal comparison holds only where the two estimators actually coincide. The Palm second-volume moment is the diagonal obstruction at small windows. This fact alone might leave open the authors' likely asymptotic intended principle; the separate fixed-window high-intensity counterexamples explicitly disprove that interpretation for general stationary point processes as well. They exhibit unbounded disadvantage across regular stationary ergodic examples and a deterministic counting estimator in d≥2 with a genuinely random Voronoi estimator at infinitely many diverging intensities.

The proofs use classical Campbell–Palm, mass transport and periodic tessellation properties, not any claimed novel general probabilistic identities. The source's Poisson variance order, moment results, and Jeulin comparison between one dense Poisson sample and many independent sparse Poisson samples remain untouched. No claim for a true Bravais lattice with constant covolume beyond exact equality. No claim for all stationary mixing/isotropic point processes at increasing intensity. Initial source and registry gates are negative as stated, but priority and mathematical correctness require independent verification before publication.
