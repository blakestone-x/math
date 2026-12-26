# The logarithmic circumradius excess: exact coefficient via monotone Gaussian projection

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `21c85535d2a8110066b37e3da8c6b4dc10b1af948cfe8937ee69d60ab474c105`. Prior isotonic statistical dimension credited; actual random adaptive dual near-isometry.


Internally audited companion, 26 December 2026, to exact20134B SHA d0ec0986f15b8fcea6cf325bf72a3b77f5c7768bf7123e873cf4ea7dce07ed5a, on the diameter/circumradius and inverse bounds of Panzo–Socher, Canadian Mathematical Bulletin DOI 10.4153/S0008439525101112, arXiv:2407.08712, final Remark 2.12. The parent theorem gives Gamma excess for diameter, Gaussian endpoint fluctuations for radius, and the four sharp leading means. Here we determine the distinct circumradius excess at the next non-Gaussian scale. Direct focused searches "Brownian convex hull circumradius high dimensional isotonic regression log dimension excess" and variants returned source/planar/high-dimensional convex geometry, no matching result. Classical Gaussian isotonic projection statistical dimension is prior, credited to Amelunxen–Lotz–McCoy–Tropp and Chatterjee–Guntuboyina–Sen. No absolute priority or external review claimed.

## 1. Statement

For standard d-dimensional Brownian motion B on [0,1], write Q_d=|B_1|² and R_d for the circumradius of its convex hull. Then

              (R_d²−Q_d/4)/log d → 1/4                         (1)

in probability and in L^p for every finite p>0. In particular,

 E R_d² = d/4+(1/4) log d+o(log d),
 E R_d = √d/2 + (log d)/(4√d)+ o(log d/√d),                     (2)
 E Θ^R_1 = 4/d − (4 log d)/d²+o(log d/d²).                      (3)

As in the parent, Θ^R_1 denotes the actual unit-threshold inverse radius process and (3) uses the source's marginal identity Θ^R_1≡_law R_d^−2. The parent diameter has only order-one Gamma excess over the terminal separation; here the optimum enclosing radius contains a logarithmically growing extra squared radius. No order-one fluctuation claim for this logarithmic excess is made.

## 2. Exact variance dual and monotone parametrization

The deterministic variance dual proved in parent §5 gives

 R_d²=max_{μ∈P([0,1])} (∫|B_t|² dμ(t)−|∫B_t dμ(t)|²).

Let μ0=(δ0+δ1)/2, V=B_1, and q(t)=F_μ(t)−1/2, where F is cdf; ignore values at a null set of discontinuities when taking ordinary integrals. Then q is nondecreasing and |q|≤1/2 almost everywhere, and every such q has a right-continuous representative on [0,1) defining a probability μ through its cdf plus a compensating atom at 1. For continuous paths, define ∫q dB pathwise by bounded-variation integration by parts, even if q is chosen from the whole path. This is not an Itô integral for random anticipative q. The identity

 ∫q dB=B_1/2−∫ B_t dμ(t)

follows from integration by parts, including endpoint masses (B_0=0). With A_d(t)=|B_t|²−B_t·V, which vanishes at both endpoints, direct expansion around the baseline mean V/2 gives

 Y_d := R_d²−Q_d/4 = max_μ [∫ A_d(t)dμ(t)−|∫q dB|²] ≥0.        (4)

We analyze the two terms uniformly over all candidate probability measures, including random optimizing measures.

## 3. Reducing the linear term to one standard Brownian bridge

Decompose B_t=tV+ξ_t, vector Brownian bridge ξ independent of V. Rotate so V=|V|e_1; the rotated bridge law remains standard independent-coordinate bridges conditional on V, hence also independent of V. Realize the first rotated bridge as ξ^1_t=W_t−tW_1 for a standard scalar Brownian motion W (if necessary extend probability space with an independent endpoint Gaussian). Put a_d=|V|/√d and Z_d=(Q_d−d)/√d. Then

 A_d(t)/√d = a_d(2t−1)ξ_t^1
            + T_d(t) − Z_d t(1−t),
 T_d(t)=d^−1/2 (|ξ_t|²−d t(1−t)).                             (5)

Let \bar W be the Brownian motion obtained by deterministic sign change of W increments: d\bar W=−dW up to time 1/2, +dW thereafter. Define b(t)=\bar W_t−t\bar W_1, a standard bridge. We use this explicit sign flip because the coefficient (2t−1) changes sign between the two ends. If w_0(t)=min(t,1−t), then pathwise

 |(2t−1)ξ_t^1−b(t)|≤C w_0(t) sup_{s≤1}|W_s|.                  (6)

For t≤1/2, \bar W_t=−W_t and \bar W_1=W_1−2W_{1/2}, so the difference equals 2t W_t−(2t−1)t W_1+t\bar W_1. For t≥1/2 put u=1−t; then ξ_t=−(W_1−W_t)+u W_1 and b(t)=−(W_1−W_t)+u\bar W_1, yielding difference 2u(W_1−W_t)+(1−2u)uW_1−u\bar W_1. These give (6).

For any fixed even p>4, parent chaining bound (7) with b-time=0 gives ||sup_{t≤H}|T_d(t)||_p≤C_p H, uniformly H∈(0,1], with the reflected version for t≥1−H. For clarity this follows because each bridge ξ_{Ht} has variance≤H and increments variance≤H|t−t'|, hence its centered square divided by H has bounded p-th moments and increments ≤C_p√|t−t'| in L^p; the independent centered even-moment sum bound (parent (6)) and dyadic chaining give the asserted uniform sup bound. Choose any α∈(1/2,1) and w(t)=w_0(t)^α. Dyadic endpoint shells H=2^-j yield

 ||sup_{0<t<1}|T_d(t)|/w(t)||_p
   ≤ C_p Σ_{j≥1} 2^{−j(1−α)} <∞

uniformly in d. Equations (5)–(6), all moment bounds for Z_d,a_d from χ² moments, and the scalar Brownian sup moments give a nonnegative random C_d, with every fixed positive moment uniformly bounded, for which

 A_d(t)/√d = a_d b(t)+e_d(t),   |e_d(t)|≤ C_d w(t).             (7)

No independence of C_d from b or the Brownian integral operator is assumed. Because w is absolutely continuous, vanishes at both endpoints and w'∈L² (α>1/2), cdf integration by parts yields

 ∫w(t)dμ(t)=−∫ q(t)w'(t)dt≤||q||_2 ||w'||_2.

With r=√d q and K_d=C_d||w'||_2, uniformly over all μ,

 |∫A_d dμ + a_d∫r db|≤K_d||r||_2,                            (8)

where ∫r db means pathwise bounded-variation integration by parts and b endpoints zero; K_d has uniformly bounded moments of all fixed orders.

## 4. Uniform near-isometry for monotone integrands in the vector Brownian path

We prove that with probability at least 1−C exp(−c√d) for large d,

 | |∫q dB|²−d||q||_2² | ≤ ε_d d||q||_2² + o(1)                (9)

simultaneously for all nondecreasing q taking values in [-1/2,1/2], where ε_d→0 and o(1) are deterministic. This is crucial: q is chosen after observing the path.

Use N=ceil(d^4) equal intervals. Round every atom/time of an arbitrary μ downward to the nearest grid point (keep 1 itself), producing μ_N and corresponding q_N. Since |s−round(s)|≤1/N, the integrated cdf difference is bounded by 1/N:
 ∫ |q_N−q|≤1/N, ||q_N−q||_2≤N^-1/2.
Indeed for each deterministic s, the difference of the two cdfs of δ_s and its rounding integrates to its displacement; integrate over μ and use Tonelli, while both q are bounded by 1/2. Thus d | ||q_N||²−||q||² |≤d/N by the L1 bound and |q_N+q|≤1.

The d×N matrix G of Brownian increments multiplied by √N has iid N(0,1) entries. For step q_N with vector values q_j on each interval, ∫q_N dB=G u where u_j=q_j/√N, and ||u||_2=||q_N||_2. Vectors u are nondecreasing. Let a_k denote normalized prefix indicator of length k, and b_k normalized suffix indicator of length k (k=1,...,N). Every nondecreasing vector u admits a signed combination of these 2N unit vectors with coefficient absolute sum at most C√(1+log N)||u||_2. To prove this, split into nonnegative increasing positive part and nonnegative decreasing negative magnitude part. For a nonincreasing nonnegative v, write v=Σ_k (v_k−v_{k+1})1_{[1,k]}, v_{N+1}=0. Then coefficient sum in normalized prefix basis equals

 Σ_k (v_k−v_{k+1})√k
  =Σ_k v_k(√k−√(k−1))
  ≤||v||_2 (Σ_k (√k−√(k−1))²)^1/2
  ≤C√(1+log N)||v||_2.

Reverse for nonnegative increasing part, and triangle plus disjoint supports yields the assertion for u.

For any fixed nonzero deterministic vector v, |Gv|²/||v||² is χ²_d, with relative deviations δ∈(0,1) bounded by 2exp(−c dδ²), by exponential moments. Apply polarization to each pair a,b from the dictionary and their sums and differences (omit zero vector) to conclude

 max_{dictionary a,b}|⟨Ga,Gb⟩/d−⟨a,b⟩| ≤ d^−1/4

except with probability ≤C N²exp(−c√d), since (||a+b||²+||a−b||²)/4=1. The coefficient-sum bound hence yields for every monotone vector u

 | |Gu|²/d −||u||²|≤ C d^−1/4(1+log N)||u||².

For our polynomial N this is a relative error ε_d→0, and ||∫ q_N dB||≤C√d since ||q_N||≤1/2.

Finally the difference in pathwise integrals ∫q dB−∫q_N dB is the difference of μ-weighted mean path positions before and after rounding, so its norm is bounded by sup_t |B_t−B_floor(Nt)/N|. By coordinate reflection/union bound over dN scalar increments on intervals length 1/N, with probability at least 1−C dN exp(−c d) every coordinate's grid-step modulus is ≤d^−3/2, giving Euclidean modulus≤d^−1. On the common event, squared energies differ by O(d^−1·√d+d^−2)=o(1). Together with d| ||q_N||²−||q||²|≤d/N and the relative grid bound, this proves (9), with a deterministic additive error O(d^-1/2) and ε_d=O(d^−1/4 log d). The exponentially small failure probability is uniform; no random integration estimates or optional stopping applied to q.

## 5. Pure bounded isotonic white-noise maximization

For a standard bridge b, write

 M_d(a,λ)=sup { −a∫r db−λ||r||_2² :
                    r nondecreasing, |r|≤√d/2 },              (10)

where a≥0, λ>0. We need its log-scale behavior for a near one and λ near one. On an N-cell equal grid, set g_j=√N[b(j/N)−b((j−1)/N)]. The vector g has exactly law g^0−\bar g^0 1 for iid standard normals g_j^0 (Brownian bridge increments covariance I−11^t/N). Step r values correspond to vector u_j=r_j/√N. Ignoring the amplitude bound gives exact maximum on the monotone cone M_N={u_1≤...≤u_N}:

 sup_{u∈M_N} [−a⟨u,g⟩−λ||u||²] = (a²/(4λ)) ||Π_{M_N}(-g)||². (11)

This follows by completing the square, orthogonality of projection onto a closed cone and its polar, and positive scaling. The maximizing vector is a Π_{M_N}(-g)/(2λ).

We recall the exact classical Gaussian statistical dimension of the monotone cone, E||Π_{M_N}g^0||²=H_N=Σ_{j=1}^N 1/j, as given in Chatterjee, Guntuboyina and Sen, *On risk bounds in isotonic and other shape restricted regression problems*, Annals of Statistics 43 (2015), arXiv:1311.3765v3, Example 2.2 Eq(17), citing Amelunxen–Lotz–McCoy–Tropp Appendix C.4. The cone contains the constant line and is invariant under translating along it. Therefore Π_M(g^0−\bar g^0 1)=Π_M(g^0)−\bar g^0 1, and the projection's coordinate mean equals \bar g^0 by varying it by constant shifts in the squared-error objective. Subtracting the constant projection removes expected squared norm 1. Thus E||Π_M(-g)||²=H_N−1. The function g^0↦||Π_M(-[g^0−\bar g^0 1])|| is 1-Lipschitz by orthogonal projection, metric projection and the norm. Standard Gaussian concentration yields sub-Gaussian centered deviations, with variance bounded by an absolute constant and all fixed moments of centered deviations bounded. Hence

             ||Π_{M_N}(-g)||² / log N → 1                     (12)

in probability and in every L^p as N→∞. Indeed its second moment before squaring is H_N−1, so its mean divided by √log N tends to one by the bounded variance, and higher moments follow from concentration.

Fix arbitrary η_0∈(0,1). For lower bound in (10) choose N_−=floor(d^{1−η_0}). The unconstrained step optimizer from (11) satisfies the amplitude bound with probability tending to one, uniformly a in fixed compact subset of (0,∞) and λ in compact subset of (0,∞). This is because isotonic regression coordinates lie in the minimum/maximum input interval: coordinatewise clipping into that interval preserves monotonicity and cannot increase squared distance, strictly decreases if outside. Thus max_j |r_j|≤a√N_− max_j |g_j|/(2λ), and max_j|g_j|=O_P(√log N_−) by Gaussian tails and union bound. For N_− chosen this is o_P(√d). By (11)–(12), this yields the lower log-scale coefficient a²(1−η_0)/(4λ).

For upper bound choose N_+=ceil(d^{1+η_0}). Every feasible r corresponds to μ by r=√d(F−1/2). Round μ onto this grid as before to obtain feasible monotone step r_N. Then
 |∫r db−∫r_N db|≤√d ω_b(1/N_+),
 | ||r||²−||r_N||² |≤ d/N_+,
where ω_b at this scale can be taken as the maximal oscillation within a grid cell from its left endpoint (suffices for downward rounding). By Gaussian Brownian representation and reflection/union bounds its L^p norm is O_p(√(log(N_++1)/N_+)) for all finite p; the bridge linear term is bounded by |W_1|/N. For example the union bound P(max cell BM oscillation>t)≤4N exp(−Nt²/2) and tail integration above √(C log N/N) prove the moment estimate. Thus both errors tend to zero in every L^p. Dropping the amplitude constraint and applying (11)–(12) gives the upper log-scale coefficient a²(1+η_0)/(4λ), with additive error o_P(1) for bounded a,λ.

These grid inequalities are pathwise, so they apply also to random a,λ, without independence from b. Specifically, if a_d→1 in probability and λ_d bounded away from zero with λ_d→λ_*>0, then η_0 arbitrarily small yields M_d(a_d,λ_d)/log d→1/(4λ_*) in probability, provided their deviations from constants remain bounded in probability (already implied). For uniform moment bounds on upper values, the same upper-grid inequality and Gaussian concentration (12) show M_d(a_d,λ_d)/log d has every fixed moment uniformly bounded whenever λ_d remains in a fixed compact subset of (0,∞) and a_d has all fixed moments uniformly bounded. Hölder handles dependence; no separate lower-bound moment argument needed.

## 6. Transfer to the actual Brownian hull, moments, inverse mean

On the event of (9) write r=√d q. Equations (4), (8), (9) and Young's inequality K_d||r||≤η||r||²+K_d²/(4η), with any fixed η∈(0,1/4), imply

 M_d(a_d, 1+ε_d+η)−K_d²/(4η)−o(1)
 ≤ Y_d
 ≤ M_d(a_d, 1−ε_d−η)+K_d²/(4η)+o(1).                         (13)

Every feasible r corresponds to a μ as already noted, so both suprema are over precisely the right feasible set. Our a_d=√(Q_d/d)→1, and a_d,K_d have uniformly bounded moments. Divide (13) by log d, use §5 at λ_*=1±η, and let η↓0. The additive error vanishes in probability and the near-isometry event has probability→1. This proves (1) in probability.

For moments, choose fixed η=1/8 in the upper inequality, use the upper-grid moment bound in §5 and the uniform K_d moment bounds, and obtain uniform bounds of every fixed positive moment of Y_d/log d on the good event. On the exceptional event, Y_d≥0 and ≤R_d²≤sup_t |B_t|² ≤Σ_i sup_t|B_t^i|². Minkowski and scalar sup moments give an O(d) bound in every L^p, and Cauchy–Schwarz combined with exponentially small failure probability of (9) shows the exceptional event contribution to each moment of Y_d/log d tends to zero. Higher-moment uniform bounds imply uniform integrability of every fixed power, hence convergence in L^p to 1/4 for all p>0.

Since E Q_d=d we immediately have E R_d²=d/4+E Y_d as in (2). Rationalization gives

 [√d/(log d)] (R_d−√Q_d/2)
 = (Y_d/log d)/(R_d/√d+√Q_d/(2√d)) → 1/4

in probability: Q_d/d→1 and Y_d/d→0. The denominator is at least √(Q_d/d) because R_d≥√Q_d/2. Uniform negative χ² moments (parent §6) and the just-proved Y_d/log d higher moments give uniform integrability of this ratio. E√Q_d/2=√d/2−1/(8√d)+O(d^-3/2), so the latter correction is smaller than log d/√d and (2) follows.

For the inverse,

 R_d^−2 = 4/Q_d −16 Y_d/[Q_d(Q_d+4Y_d)].

The second term multiplied by d²/log d converges in probability to 4 and uniformly in expectation, again by Hölder with uniform negative χ² moments and high positive moments of Y_d/log d. E(4/Q_d)=4/(d−2)=4/d+O(d^-2), hence
 E R_d^−2=4/d−4 log d/d²+o(log d/d²).
The source scaling identity yields (3). The leading Gaussian fluctuation of the parent is unchanged because log d=o(√d).

## References and scope

- Panzo–Socher, *Bounds on some geometric functionals of high dimensional Brownian convex hulls and their inverse processes*, DOI 10.4153/S0008439525101112, final Remark 2.12, Theorems 2.8–2.9 and Proposition 3.1, arXiv:2407.08712.
- Parent proof §2 bridge squared-norm chaining and §5 variance dual, whose exact statements have been included or explained above.
- S. Chatterjee, A. Guntuboyina, B. Sen, *On risk bounds in isotonic and other shape restricted regression problems*, Annals of Statistics 43 (2015), 1774–1800, DOI 10.1214/15-AOS1324, arXiv:1311.3765, Example 2.2 Eq(17), citing D. Amelunxen, M. Lotz, M. B. McCoy, J. A. Tropp, *Living on the edge: phase transitions in convex programs with random data*, arXiv:1303.6672 Appendix C.4. Their harmonic statistical dimension is prior, not claimed new. Gaussian concentration, Brownian bridge decomposition and reflection are standard.
- Distinct candidate mechanism: uniform monotone Brownian near-isometry, controlled endpoint sign-flipped bridge reduction, and isotonic white noise at the d-dependent cutoff, resulting in exact logarithmic coefficient for circumradius and its inverse. No arbitrary other convex statistic, inverse volume or inverse surface claim.
