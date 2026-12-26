# Signed volume and intensity scaling in Poisson–Voronoi approximation

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `3fec881ba11aea1719b02910f198f439d0e486dee80acd586c97ac49a20ae1f6`. No external review or settled priority. Corrected homogeneous-score identities assume the positive bounded intensity on the regular boundary used here; no blanket κ=0 rescaling extension. The source is d≥2, the direct bias argument applies d≥1.

Internally audited technical correction candidate and second-order theorem, 26 December 2026. Not an accepted erratum. Primary source: C. Thäle and J. E. Yukich, Asymptotic theory for statistics of the Poisson–Voronoi approximation, Bernoulli 22(4) (2016), 2372–2400, DOI 10.3150/15-BEJ732, arXiv:1503.08963v2. Scope: the signed volume and general homogeneous-score intensity factors, not every assertion about face counts or iterative approximations.

## 1. Two literal contradictions

Let Q be a unit cube, A compactly contained in its interior, and P be a Poisson process on Q of intensity λκ(x)dx, with κ bounded above and bounded below by positive constants. Write Vλ(A) for the volume in Q of the union of cells whose nuclei belong to A (the empty process gives volume zero). The source Theorem 1.1 states a strictly positive leading signed mean bias of order λ^(-1/d) times boundary area. Its equations (4.1)–(4.2) explicitly use a signed volume score: positive spill from a nucleus in A, negative omission from a nucleus outside A. This is not symmetric difference. In the homogeneous full-space setting the source itself notes the unbiasedness phenomenon. For an interior smooth ball in the finite cube, Section 3 below proves exponentially small signed mean bias at constant intensity; this directly contradicts the stated positive first-order equivalent. The same conclusion follows from the corrected boundary score integral, because its half-space signed expectation is odd.

There is a separate issue involving the density weights in the homogeneous-score specialization (2.14)–(2.15). This can already be detected by taking κ(x)=c constant: the process at (λ,c) is exactly the same law as at (cλ,1), with the cube and A unchanged. In particular, a mean with degree γ must scale by c^((d−1−γ)/d), and a variance by c^((d−1−2γ)/d), provided the corresponding asymptotic coefficient is nonzero. The printed mean weight c^(1−γ/d) instead differs by c^(1/d). For the surface area (γ=d−1), the true leading mean has zero power of c, not power 1/d. For signed volume variance (γ=d), the factor is c^(−1−1/d), not independent of c. Constant intensity rescaling with smooth A disproves the latter independence even without evaluating the variance integral, using the source's positive homogeneous variance result.

## 2. General homogeneous-score correction

Retain the exact hypotheses of the source's general surface-order theorems 2.1–2.2 and their formulas (2.10), (2.12). Let ξ be translation/rotation invariant, homogeneous of real degree γ when all spatial arguments are dilated. Let H be the tangent half-space with outward normal n at a regular boundary point, and let Pτ be a homogeneous Poisson process of intensity τ. Write μ1 for the integrated unit-intensity mean score and σ1² for the integrated unit-intensity variance coefficient (the diagonal and covariance terms together). Then, whenever the source's general limit formulas apply,

 μ = μ1 ∫∂A κ(x)^((d−1−γ)/d) dH^(d−1)(x),

 σ² = σ1² ∫∂A κ(x)^((d−1−2γ)/d) dH^(d−1)(x).

Here and below the regular boundary integral is understood if the source's negligible singular set is removed.

Proof. For τ=κ(x), the rescaled process τ^(1/d)Pτ has unit intensity. In the mean integrand (2.10), the explicit τ is multiplied by τ^(−γ/d) from score homogeneity and τ^(−1/d) from the single normal coordinate substitution. Thus the first formula follows. For the diagonal square-score integral in (2.12), the factors are τ, τ^(−2γ/d), τ^(−1/d). For the pair covariance integral the source has τ² and integrates two normal variables and a displacement in R^(d−1). Its change of variables gives τ^(−(d+1)/d), and the product of scores gives τ^(−2γ/d). The two variance integrals consequently have the same exponent. Rotation invariance makes their unit-intensity integrals independent of n. No individual covariance term is assumed nonnegative. The variance coefficient as a whole is nonnegative, and if the source establishes its positivity at unit homogeneous intensity, the corrected coefficient is positive for every positive bounded κ and positive boundary measure. The powers in (2.14)–(2.15) omitted precisely these coordinate Jacobians.

For the unscaled sum of scores in the original geometry, the normalizations are E sum at order λ^((d−1−γ)/d) and Var sum at order λ^((d−1−2γ)/d). Interpret zero coefficients as normalized convergence to zero, not an equivalence to zero. Formulae in this section are conditional only on the general source limit formulas and their assumptions, and are independent of combinatorial normalization of any particular face score.

For actual surface area and signed volume the degrees are d−1 and d. The source's localization, stabilization and moment arguments in Section 4 apply. Its tangent-half-space approximation is needed only at almost every offset, as in the integrated dominated convergence proof in Section 3 of the source: a regular point with inner and outer tangent balls has local symmetric-difference volume tending to zero after rescaling on every fixed bounded window, and any fixed point strictly on one side of the tangent plane eventually lies on that side of the original set. This follows directly by comparison with the two balls, whose tangent graphs differ from the plane by O(h) on fixed windows after dilation by h^−1. The measure-zero exactly tangent offsets need not have stable side labels. The Poisson processes coincide on the complement of the shrinking mismatch region on bounded windows with probability tending to one; the same argument applies to a second inserted point off the tangent plane. The source's moment and stabilization bounds allow removal of the fixed window and dominated convergence. Taking the absolute value of signed scores preserves these bounds and this approximation. We do not use or certify the printed incidence divisors of lower-dimensional face counts; an actual face should be counted once with a correct incidence allocation.

## 3. Direct second-order expansion (stronger than a correction of the first-order coefficient)

Theorem. Let d≥1, Q a cube, A a bounded measurable set with closure a positive distance from ∂Q, and κ bounded above and below by strictly positive constants on Q and C² on an open neighborhood of closure(A). Write v_d for the volume of the Euclidean unit ball. Then

 E Vλ(A) − |A| = − C_d λ^(−2/d) ∫_A div(κ^(−1−2/d)∇κ) dx + o(λ^(−2/d)),

 C_d = v_d^(−2/d) Γ(2+2/d) (d+1)/(d(d+2)).

For Lipschitz A, the integral is the boundary flux of κ^(−1−2/d)∇κ. When κ is constant on a neighborhood of closure(A), the bias is O(λ exp(−cλ)) for some c>0 (hence exponentially small). The sign of the second-order term need not be positive.

Proof. For almost every y, at most one nearest nucleus exists; the tie set among finitely many nuclei has zero Lebesgue measure. The Mecke formula and the Poisson void probability give the exact identity

 E Vλ(A) = ∫_A λκ(x) ∫_Q exp(−λ∫_{B(y,|y−x|)∩Q}κ(z) dz) dy dx.

This also handles an empty process, whose contribution is zero. Set h=λ^(−1/d), y=x+hu, r=|u|. Choose δ>0 uniformly such that B(x,2δ) is inside Q and the smooth neighborhood for all x∈A. If |hu|<δ the whole integration ball lies in that neighborhood. The exponent mass is

 M(x,u,h)=∫_{|v|<r} κ(x+h(u+v))dv.

Let M0=κ(x)v_d r^d,
 A1=v_d r^d ∇κ(x)·u,
 A2=(v_d r^d/2)[u^T D²κ(x)u + r² Δκ(x)/(d+2)].

Taylor expansion and the ball identities ∫v_i dv=0 and ∫v_i v_j dv=δ_ij v_d r^(d+2)/(d+2) give M=M0+hA1+h²A2+o(h²) for fixed u, uniformly in x. The bounded first and second derivatives give uniformly for |hu|<δ:
 |M−M0|≤C h r^(d+1), |M−M0−hA1|≤C h² r^(d+2).
 Both M and M0 are ≥c r^d. The exponential Taylor remainder around M0 is bounded by (M−M0)² exp(−min(M,M0))/2. Consequently the absolute second difference quotient [exp(−M)−exp(−M0)+h exp(−M0)A1]/h² is bounded by C exp(−c r^d)(r^(d+2)+r^(2d+2)), integrable on R^d independently of x and h. Its limit is exp(−M0)(A1²/2−A2). Thus dominated convergence applies to the integral over A and the expanding symmetric ball |hu|<δ. The integral of the first-order odd term is zero exactly on that ball.

The complementary y region has |x−y|≥δ. By decreasing δ below half the side length of Q, the intersection B(y,δ)∩Q contains a fixed orthant sector of the radius δ ball at every y∈Q, so the exponent there is at least cλ. The original complementary term is O(λe^(−cλ)). The missing tails in the infinite-space zeroth-order Gaussian-type integral are likewise exponentially small; the polynomial factors in the remaining terms are integrable. If κ is constant on the chosen neighborhood, the local integrand exactly agrees with the constant-density whole-space integrand, proving the stated exponential estimate.

Now the zeroth-order integral at x is κ(x)∫ exp(−κ(x)v_d r^d)du=1. For a>0 and t≥0,
 ∫_{R^d} r^t exp(−a r^d) du = v_d a^(−1−t/d) Γ(1+t/d).
Angular means of (∇κ·u)^2 and u^T D²κ u equal r²|∇κ|²/d and r²Δκ/d, respectively. Multiplying by κ(x) from Mecke gives the following second-order coefficient density:
 v_d^(−2/d) Γ(3+2/d)/(2d) κ^(−2−2/d)|∇κ|²
 − v_d^(−2/d) Γ(2+2/d)(1/d+1/(d+2))/2 κ^(−1−2/d)Δκ.
The negative coefficient is C_d. Using Γ(3+2/d)=(2+2/d)Γ(2+2/d), the positive coefficient is (1+2/d)C_d. The expression is therefore exactly −C_d div(κ^(−1−2/d)∇κ), proving the result.

For a ball centered at an interior point x0, smooth positive intensities κ(x)=1±ε|x−x0|² with ε sufficiently small throughout Q give opposite signs of the boundary flux, and hence opposite signed biases at second order. A constant κ gives exponential bias. This demonstrates why there cannot be a universal strictly positive first-order signed equivalent even on smooth sets.

## 4. What does have a positive first-order boundary contribution?

For the symmetric difference Dλ(A)=|A△Aλ|, the absolute signed score sums exactly to Dλ(A) whenever the point process is nonempty, because each cell is either selected or unselected and losses/spills have disjoint interiors. On an empty process Dλ(A)=|A|, while the empty score sum is zero; this exceptional expectation is exponentially small. Under the interior admissibility and regular boundary assumptions of the source, the mean theorem and its corrected degree-d density weight give

 E Dλ(A) ∼ Csym_d λ^(−1/d) ∫∂A κ(x)^(−1/d) dH^(d−1)(x),

 Csym_d = ∫_{R^d}|u_d| exp(−v_d |u|^d)du
 = v_d^(−1/d) Γ(1+1/d) Γ(d/2)/(√π Γ((d+1)/2)).

This equivalence assumes positive boundary measure, otherwise interpret it as normalized convergence. To see the explicit constant, for a unit intensity nucleus at normal coordinate s, the Palm expected volume of its cell in the opposite half-space is the integral of exp(−v_d|y−sn|^d) over that half-space. For u=y−sn fixed, the normal s for which y and nucleus are on opposite sides ranges over an interval of length |u_d|. Tonelli gives the first formula for Csym_d. The radial integral of |u| is v_d^(−1/d)Γ(1+1/d), multiplied by the uniform sphere mean of the absolute directional coordinate, Γ(d/2)/(√πΓ((d+1)/2)); the latter also holds for d=1. The signed half-space mean instead has opposite contributions at s and −s, so integrates to zero. The symmetric-difference formula must not be used as a signed statement.

## 5. Attribution and limits

The primary source is the Bernoulli paper and arXiv version identified above. The key general surface-order theorem and its unscaled density integrals are its results, not new here. The Jacobian corrections are direct consequences. The constant-intensity unbiasedness is classical and acknowledged by the source; relevant prior work includes M. Heveling and M. Reitzner, Poisson–Voronoi approximation (Ann. Appl. Probab. 19 (2009), 719–736), and M. Reitzner, E. Spodarev and D. Zaporozhets, Set reconstruction by Voronoi cells (Adv. Appl. Probab. 44 (2012), 938–953), for homogeneous symmetric-difference asymptotics. We do not claim this homogeneous first-order symmetric-difference constant as novel. The source author's positive-variance constants and general stabilization machinery are credited; the second-order bias proof here does not invoke them.

The direct second-order theorem is under a stated smooth-intensity and interior-set regime, not general boundary-touching or nonsmooth-intensity claims. The exact source search and conventional title/author correction search found no matching erratum or this derivative expansion, and an indexed aiXiv search gave no match. The internal repository exact source ID search gave none. These searches are not proof of priority. No claim of an accepted journal correction, independent expert validation, or full resolution of the article's other open problems is made.