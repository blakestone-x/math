# Global angular maximum and sharp stability for the second-order heavy-tailed Poisson diameter tail

Reviewed manuscript, December 25, 2026. The exact candidate source (15,293 UTF-8 bytes; SHA256 59585fcb0072ed031dc788b4a1c116ca8dbc9b30e4e893413d19433850d94d95) passed two fresh independent internal mathematical cold audits. No formal verification or external expert acceptance. This companion uses the three-regime right-tail law of the separately authored and internally mathematically audited Henze–Lao–Jammalamadaka–Janson candidate, whose exact mathematical source is SHA256 5ced1a5b32620212994209f874cbf3ec57392eb45494402abd9486eba2baaae0 (24,377 bytes). That work proves the arbitrary-angular-law expansions and sharp maximization among centrally symmetric angular distributions. We prove the maximum among *all* Borel angular probability measures, with uniqueness and dimension-free quantitative Wasserstein stability, at every positive tail index. The earlier three-phase coefficients and centrally symmetric result are credited, not counted again. Neither global stochastic domination at all thresholds nor new spherical CDF nor human-expert acceptance is claimed.

## 1. Model, dependency and statement

Let d≥1, α>0, and σ be any Borel probability measure on the Euclidean unit sphere S^{d-1}, not required symmetric, absolutely continuous, or full-dimensional. The Poisson cloud Π has intensity in polar coordinates ν(dr,du)=α r^(-α-1)dr σ(du). Write R for its maximum radius and D for its diameter. Since 0 lies in its closure, R≤D. The reviewed three-phase theorem gives the limit coefficients K_α(σ) of the excess Δ_σ(x)=P_σ(D>x)−P(R>x) under the respective normalizations x^{2α}, x²/log x, x^{α+1} for α<1, =1, >1. The radial baseline P(R>x)=1−e^{-x^-α} is the same for all σ. In Euclidean norm, with U,V iid law σ and W=U·V, the coefficients can be written

    C_α(e)=E[(-e·V)_+^α],
    K_α(σ)=
       (α/2) E k_α(W),                      0<α<1,
       E C_1(U),                            α=1,
       α Γ(1−1/α) E[C_α(U)^(1/α)],          α>1,             (1)

where

    k_α(w)=∫_0^1 t^(-α−1)[(1+t²−2tw)^α−1]_+ dt,
                        −1≤w≤1, 0<α<1.                    (2)

The identity for α<1 is the radius-order substitution s=rt in the earlier pair integral, also verified independently: ordered radius density α²r^(-2α−1)t^(-α−1)dr dt, admissible r∈(1/√(1+t²−2tw),1], inner integral gives positive part divided by 2α, doubled for both orderings, then divide by 2 for the coefficient. The other all-angular coefficient formula is the earlier derivative projection theorem, whose Euclidean specialization is h_e(-v)=−e·v. The expansions hold as limits including zero.

For e∈S define σ_e^*=(δ_e+δ_{−e})/2, a balanced two-point antipodal measure. Its coefficients are

    M_α=
       (α/4)∫_0^1 t^(-α−1)[(1+t)^(2α)−1]dt,   α<1,
       1/2,                                   α=1,
       α Γ(1−1/α) 2^(-1/α),                   α>1.           (3)

They are finite strictly positive for all α in their domains. They follow directly from (1),(2) since W equals ±1 equiprobably under σ_e^* and C_α(e)=1/2 a.e.

**Theorem.** For each d≥1 and α>0, over every Borel angular probability measure on S^{d−1},

    0≤K_α(σ)≤M_α,

with equality at the maximum only for σ=σ_e^* for some unit e. Thus every fixed angular law other than a balanced antipodal pair has a strictly smaller diameter right tail than the balanced antipodal law at all sufficiently large thresholds x (threshold may depend on σ, α). This conclusion follows from identical radial baseline and strict coefficient inequality at identical positive scale. There is no absolute comparison at intermediate x.

In addition set normalized deficit δ=1−K_α(σ)/M_α∈[0,1]. There is a finite constant A_α depending only on α, not dimension, such that

    ||EU||² + E[1−|U·V|] ≤ A_α δ,                          (4)
    inf_(e∈S) W_1(σ,σ_e^*) ≤ A_α √δ.                      (5)

Here W_1 is Wasserstein distance with Euclidean distance cost, infimum of E||U−U'|| over couplings. The exponent 1/2 in (5) cannot be improved even on a fixed antipodal line, uniformly as δ↓0: unequal weights 1/2±h give δ of order h² and distance to the best balanced pair precisely 2|h|.

The positive-index Poisson tail expansion itself, and its symmetric-angular maximum, are the cited dependency. This work removes symmetry and supplies a dimension-free stability scale. It does not require even a reflection-invariant σ.

## 2. The easy index range α≥1

Denote m=EU. The two independent angles give E W=||m||²≥0. Therefore

    A=E[(-W)_+^α] ≤ E(-W)_+
      = ( E|W| − ||m||² )/2
      = (1−b)/2,               b=1−E|W|+||m||².           (6)

The first inequality uses α≥1 and 0≤(-W)_+≤1. In particular 0≤b≤1 because E|W|≥E W. Formula (1) for α=1 gives K_1/M_1=2A≤1−b, so δ≥b.

If α>1 let r=1/α∈(0,1). Jensen for concave t^r shows

    K_α/M_α = 2^r E[C_α(U)^r] ≤ (2A)^r ≤ (1−b)^r
            ≤ 1−r b.                                      (7)

The last inequality is the tangent-line upper bound for this concave function at b=0. Hence δ≥b/α. Equality of maximal coefficient in either range forces b=0, which entails both ||m||=0 and E|W|=1. Thus |U·V|=1 a.s.; by Fubini there exists e with σ({e,−e})=1, since equality of absolute dot product on a Euclidean unit sphere says parallel or antiparallel. Zero mean then forces balanced weights. Conversely balanced pair attains (3). Also (6),(7) give (4).

## 3. Sharp chord inequality for the low index range

Fix 0<α<1. The kernel (2) is finite continuous on [-1,1] because its absolute integrand is bounded by t^(-α−1)[(1+t)^(2α)−1]=O_α(t^-α) near zero, integrable, and continuous in w for t>0. It is nonincreasing in w, strictly positive when w<1/2 and identically zero for w≥1/2.

We prove the key inequality

    k_α(w) ≤ (1−w) k_α(-1)/2,                             (8)

with equality precisely at w=-1 or w=1, and indeed some c_α>0 such that

    (1−w) k_α(-1)/2 − k_α(w) ≥ c_α (1−|w|)
                         for all −1≤w≤1.                 (9)

Let k=k_α and a=k(-1)>0. On -1≤w≤0 the expression within positive part is nonnegative for all t and positive t>0 (g=1+t²−2tw≥1). Under the integral the derivative −2α t^{-α}g^{α−1} is bounded in magnitude by 2α t^-α, and second derivative 4α(α−1)t^{1−α}g^{α−2}<0 bounded in magnitude by a constant times t^{1−α}, both integrable. Hence k is strictly concave here (including the one-sided endpoint derivatives) and has derivatives given by these integrals.

Put J=∫_0^1 t^-α(1+t)^(2α−2)dt>0. Then k'(-1)=−2αJ. It is important that the relevant chord is not a pointwise-in-t inequality: the integral allows a sharper derivative. We claim

    a < 4α J.                                             (10)

Indeed (1+t)^(2α)−1≤2α (1+t)^(2α) log(1+t), by 1−e^-s≤s. Therefore

    a ≤ 2α ∫_0^1 t^-α(1+t)^(2α−2) H(t) dt
      = 2α J E_α H(t),   H(t)=(1+t)^2 log(1+t)/t,          (11)

where E_α is expectation for the probability density proportional to the J integrand. The function H strictly increases on 0<t≤1: derivative has sign t−(1−t)log(1+t)>0, since log(1+t)≤t. It is bounded there with H(0+) =1. The J-density relative to probability density 2(1+t)^−2, E_0, is proportional to ((1+t)^2/t)^α, *decreasing* in t∈(0,1) because derivative of its base logarithm is 2/(1+t)−1/t<0. For an increasing H and decreasing tilt h, Cov_0(H,h)≤0 follows by averaging (H(t)−H(s))(h(t)−h(s))≤0 for iid t,s. Here expectations finite because α<1 and H bounded. Thus E_α H≤E_0 H. But

    E_0 H = 2∫_0^1 log(1+t)/t dt < 2

since log(1+t)<t for t>0. This proves (10). All inequalities use the actual integrable continuous kernel, not a numerical approximation.

Now consider k(w)/(1−w), for w<1. Its derivative has sign k(w)+(1−w)k'(w)=B(w). At w=−1, B(−1)=a−4αJ<0 by (10). On [-1,0], derivative B'(w)=(1−w)k''(w)<0, so ratio strictly decreases there. It starts at a/2, establishing strict (8) for -1<w≤0.

For w≥0, monotonicity gives k(w)≤k(0). Substitution u=t² yields exactly

    k_α(0)=½ k_(α/2)(−1).

Since t^-α≥t^-α/2 and (1+t)^(2α)−1 ≥2[(1+t)^α−1] for all t∈(0,1], it follows that k_α(-1)≥2 k_(α/2)(−1), hence k_α(0)≤a/4. Thus for 0<w<1/2, k(w)≤a/4 <(1−w)a/2. For 1/2≤w<1 kernel zero while right side positive. At w=1 both zero, at w=−1 both a. This proves (8) and strictness.

To obtain (9), write G(w)=a(1−w)/2−k(w). It is continuous and strictly positive for -1<w<1. At the left endpoint its right derivative is −a/2−k'(-1)=2αJ−a/2>0 by (10), so G(w)/(1+w) tends to that positive constant as w↓−1. At the right endpoint k identically zero, giving G(w)/(1−w)=a/2 already for w≥1/2. The ratio G(w)/(1−|w|) extends continuously to both endpoints with strictly positive values, and is continuous positive at all interior points including zero. By compactness it has a finite strictly positive minimum c_α. This is a numerical-constant existence statement depending only on α; no dimension enters the kernel. It proves (9).

## 4. Global angular optimum for α<1

Use (9) with W=U·V, E W=||m||². Then

    E k(W) ≤ (a/2)(1−||m||²) − c_α E(1−|W|).

By (1),(3), K_α/M_α=2 E k(W)/a. Thus

    δ ≥ ||m||²+(2c_α/a) E(1−|W|).                         (12)

This proves both global upper bound and (4). Equality δ=0 requires mean zero and |W|=1 a.s., giving balanced antipodal by the same Fubini argument as §2. Direct calculation gives it the maximum. Note no symmetry of W or distributional comparison under antisymmetric replacement is assumed; only the identity E(U·V)=||EU||² from independence. The result strengthens the prior symmetric-case argument without invoking that symmetry. 

## 5. Dimension-free quantitative stability and optimal exponent

By (6),(7),(12), choose B_α>0 finite so

    a_0=E(1−|U·V|)≤B_α δ,   ||m||≤√(B_α δ).

The continuous function e↦E(1−|e·U|) on compact sphere has some minimizer with value ≤its average under σ(e), namely a_0. Fix this e and put S(U)=1 if e·U≥0, else −1 (ties arbitrary). Rounding T(U)=S(U)e gives Euclidean distance squared exactly 2(1−|e·U|). By the explicit coupling U,T(U),

    W_1(σ, Law(T)) ≤ E||U−T(U)|| ≤ √(2 a_0).              (13)

Law(T) has probability p at e, 1−p at −e, with mean (2p−1)e. Moreover

    |2p−1| =|E S(U)| 
       ≤ |E e·U| + E|S(U)−e·U|
       ≤ ||m|| + E(1−|e·U|)
       ≤ √(B_αδ)+ B_αδ.                                    (14)

The identity |S(U)−e·U|=1−|e·U| includes ties. Move exactly |p−1/2| mass between opposite points (cost 2 per unit), giving

    W_1(Law(T), σ_e^*) ≤ 2|p−1/2|=|2p−1|.

Combine (13),(14) and δ∈[0,1], yielding ≤(√(2B_α)+√(B_α)+B_α)√δ, and enlarge A_α consistently to cover (4). This is dimension-free. It establishes closeness to a balanced pair in the optimal metric exponent; no choice of canonical axis necessary.

For sharpness, fix dimension d≥1 and e, take σ_h=(1/2+h)δ_e+(1/2−h)δ_{−e} with |h|<1/2. Then ||m||=2|h|, and any balanced pair has zero mean, so every coupling from σ_h to any σ_v^* has E||U−U'||≥||EU−EU'||=2|h|. Taking v=e and moving |h| mass between endpoints attains it. Thus inf_e W1=2|h| exactly. For α<1, P(W=−1)=2p(1−p), k(1)=0 so K/M=4p(1−p)=1−4h². For α=1 the same ratio from (1) since C_1(U)=opposite mass. For α>1 with r=1/α, (1) gives normalized K/M=2^r[p(1−p)^r+(1−p)p^r]. This even analytic function of h near 0 equals one at zero, so δ=O_α(h²), while the lower bound δ≥||m||²/α by (7) ensures δ≥4h²/α. (One may expand coefficient 2r(3−r)h²+O(h^4).) Hence δ of order h² for each α; no uniform estimate o(√δ), nor higher-power δ^γ with γ>1/2, can replace (5). This is an exact example, not numerical evidence.

## 6. Prior, priority and scope

[1] N. Henze and W. Lao, *The limit distribution of the largest interpoint distance for power-tailed spherically decomposable distributions and their affine images*, 2010, Theorem2.1 and §3, especially physical p7 Eqs(3.1)–(3.3), https://stoch.math.kit.edu/downloads/Henze/henze_lao_2010_maxinterpoint.pdf. Their original independent angular/radial model and conjectured angular stochastic maximum, exact antipodal representation are prior. We show a unique maximal *right-tail correction* over all angular measures, not a stochastic-order solution at every threshold.

[2] S. R. Jammalamadaka and S. Janson, *Asymptotic distribution of the maximum interpoint distance in a sample of random vectors with a spherically symmetric distribution*, Ann. Appl. Probab. 25 (2015), 3571–3591, DOI10.1214/14-AAP1082, arXiv:1211.0822v2, §5.2 after Theorem5.3, asked explicit spherical law. That CDF question is prior, not claimed.

[3] Zixuan He, *Heavy-tailed Poisson diameters: explicit spherical laws and angular comparison*, WRS-P006459-v1, Dec10 2026, historical DOI10.5281/zenodo.25038766, https://worldresearchstate.com/research/papers/WRS-P006459/v/1/. Directly checked research summary gives annular spherical CDF series, deterministic evaluability and truncation, first-order right tail, spherical explicit left-tail exponential rate and quantitative remainder, conditional hull concentration, and antipodal smaller CDF than uniform at sufficiently small thresholds (full stochastic-order maximality of uniform already disproved). The summary expressly does not claim all-threshold comparison or second-order right tail or uniqueness of maximal correction. Here those earlier results are credited; no new resolution of the original spherical law or conjectured stochastic uniform maximum.

[4] Separate exact candidate dependency *Heavy-tailed Poisson diameters: exact three-phase right-tail correction and sharp angular extrema*, 24,377 bytes SHA256 5ced1a5b32620212994209f874cbf3ec57392eb45494402abd9486eba2baaae0, whose proof has independent internal mathematical PASS audits, supplies (1) for arbitrary angular laws and the symmetric maximum. We do not claim those results as newly proved in this companion. Here the novel question is the unrestricted Euclidean angular extremum and quantitative stability, via chord inequality (8),(9) and scalar moment methods.

Conventional direct primary and focused alternate-terminology searches (Henze–Lao angular maximizer/right-tail second order/antipodal quantitative stability) found original angular conjecture and unrelated bounded-support ellipsoid Weibull literature, not this unrestricted coefficient maximum or dimension-free stability. The earlier He exact summary was checked directly as above, and completed direct supplemental WRS catalogue search (12,447 works) returned two for `Poisson diameter angular maximum second order` (exact credited P006459 and unrelated Delaunay), zero for `Poisson diameter antipodal extremal right tail`, and one unrelated transfinite diameter result for `Euclidean angular extremal kernel`. The rendered P006459 §2.2 states first-order right tail only and credits its prior; §3 only the sufficiently small threshold comparison, explicitly no full stochastic comparison. Priority remains provisional, and no Lean or external expert review is claimed. This is a statement about the limiting Poisson cloud with fixed radial intensity, not an iid finite-sample second-order asymptotic or the maximum over all norms. All angular measures may vary with d for the dimension-free stability inequality, while the right-tail asymptotic comparison itself is for fixed competing laws.

Independent mathematical PASS receipts: `audit-director.md` and `audit-recovery4.md`. Both reviewed the full exact proof including the unrestricted angular chord bound and sharp dimension-free stability; mathematical content unchanged in this status and prior-gate update.

**End reviewed manuscript.**
