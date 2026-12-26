# Exact dimension of Gaussian mixture moment varieties in four observed variables, every degree and component count

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit source SHA256: 6403f58a1b73fad676c1900caa3c8f8244044bb08c3d68364372b1edc2730b2b. Priority remains provisional; no external peer review, accepted erratum or complete Lean formalization is claimed. This is the four-observed-variable continuation of the existing bivariate and trivariate Gaussian moment dimension program. It is not a claim of full arbitrary-dimension Alexander–Hirschowitz-type classification. The high-degree proof is a direct application of Ballico's published interpolation theorem, and the cubic exception is expressly prior.

## Theorem

For k≥1 and integer d≥0, let G_{4,d} be the complex projective closure of vectors of monomial moments through total degree d of a four-variable Gaussian with unrestricted covariance. Set M_d=binom(d+4,4), and take the k-th secant variety to be the closure of the union of spans of k points. Then for every k,d,

    dim Sec_k(G_{4,d}) = min(15k,M_d)−1,

except when (d,k)=(3,2), where the dimension is 27, two below the expected 29.

This also gives the generic real local dimension of moment vectors of mixtures with strictly positive weights summing to one and real positive-definite covariances. For d≥2 and 15k≤M_d outside the exceptional cubic case it establishes finite generic fibers over C (up to the finite label permutations), not their size or uniqueness. No global inverse algorithm, noise stability, identifiable rank at all overparameterized counts, or common-covariance restriction is asserted.

## 1. Polynomial parametrization and elementary upper bound

For a multi-index a=(a1,a2,a3,a4) in N^4 write m_a(μ,Σ) for the polynomial raw moment defined by the formal exponential generating series

    exp(μ·t + (1/2)t^T Σ t) = sum_a m_a t^a/a!.

Here Σ is symmetric with 10 independent entries. Real SPD Σ gives actual Gaussian moments; this polynomial extends to all complex parameters, including zero covariance, used solely as an algebraic specialization. Let F_k be the affine-cone moment map whose entries are sum_{j=1}^k w_j m_a(μ_j,Σ_j), weights unrestricted for the cone. There are 15k coordinates in the domain. The closure of F_k has dimension equal to the maximum rank of its polynomial Jacobian over C, by the characteristic-zero generic rank theorem. It is the affine cone over Sec_k(G_{4,d}): its image consists of weighted sums of parameterized representatives of the dense chart of G, and density gives the same closure as all representatives. Therefore rank≤min(15k,M_d) and projective dimension is cone dimension minus one. The weight zero chart does not affect the closure; normalized weights impose m_0=1 on the nonzero chart.

Derivative formulas, with negative-index moments defined as zero:

    ∂_{μ_i} m_a = a_i m_{a−e_i},
    ∂_{Σ_{ii}} m_a = (a_i(a_i−1)/2) m_{a−2e_i},
    ∂_{Σ_{iℓ}} m_a = a_i a_ℓ m_{a−e_i−e_ℓ}, i≠ℓ,

from differentiating the exponential (off-diagonal Σ_{iℓ}=Σ_{ℓi} counted as one parameter). Each is an integer polynomial, since the diagonal coefficient is binomial(a_i,2), and m_a is integral by the recurrence below. At unit weights the rows of the transposed Jacobian per component are m_a itself (weight derivative) and these fourteen derivative arrays.

For d=0 the projective ambient is one point; d=1 fills P^4 because single-component means arbitrary. For d≥2 each single Gaussian has 14 free parameters (first moments recover μ, second recover Σ), and the ambient is at least 14-dimensional. The exceptional cubic (d,k)=(3,2), rank 28, is known from Améndola–Ranestad–Sturmfels, Algebraic Identifiability of Gaussian Mixtures, arXiv1612.01129v2, Theorem13 and proof, where two-defect is exactly two for all n≥3. Here parameters 2×15−1=29 and ambient 34. We will independently verify the matching lower rank; no claim of new defect classification for this case.

## 2. All degrees d≥8 from published P^4 triple-point postulation

The actual primary source is Edoardo Ballico, On the postulation of a general union of triple points and double points in P^4, International Journal of Pure and Applied Mathematics 61(4) (2010), 409–436, publisher contents https://www.ijpam.eu/contents/2010-61-4/index.html and full 28-page PDF https://www.ijpam.eu/contents/2010-61-4/5/5.pdf. Theorem1 at printed p409 states: over an algebraically closed characteristic-zero field (p410), for every d≥8 and nonnegative x,y, the general union Z of x triple points and y double points in P^4 satisfies

    h¹(P⁴,I_Z(d))=0 if 15x+5y≤M_d,
    h⁰(P⁴,I_Z(d))=0 if 15x+5y≥M_d.

This is directly checked in the full article, not inferred from the P^3 abstract erroneously attached to some metadata, nor from the 2007 n≥5 theorem. In particular for x=k,y=0, the ordinary evaluation map of all polynomials on these k third infinitesimal neighborhoods has rank min(15k,M_d): each triple point has length binom(4+2,4)=15, and the ideal exact sequence with h¹(O_P⁴(d))=0 gives the rank equality in both regimes. General points can be taken in standard affine chart of P^4, by restriction to a nonempty open configuration; homogenization with fifth variable x0 maps polynomials of degree≤d to homogeneous degree d bijectively. A local order-two jet comprises value, four first derivatives, ten symmetric second derivative entries. It is equivalent to restriction to the triple point defined by local maximal-ideal cube.

At zero covariance m_a(μ,0)=μ^a. The derivative formulas in §1 identify the Jacobian rows at w_j=1,Σ_j=0 with ordinary order-two jet functionals at μ_j, with diagonal second derivatives scaled by 1/2. Thus the rank equals the rank of the Ballico evaluation map; the nonzero constant row scales do not affect rank. The exact affine-cone generic rank is min(15k,M_d), proving every k for d≥8 without further calculations. The zero-covariance specialization suffices for generic rank even though it is not an interior positive-definite real covariance. See §4 for real-SPD conclusion.

Ballico Proposition1 additionally handles degree7 except two particular counts (x,y)=(22,0),(21,3). The two excluded tuples have length330 and were only bounded to h⁰=h¹≤1 by that source. No reliance on these rare exclusions: the Gaussian rank d7,k22 is verified directly below. Later Brambilla–Dumitrescu–Postinghel arXiv1210.5175 §3, printed pp9–10, explicitly report computational classification of pure triple systems in P⁴ through d≤10 and say the only special case with d≥5 is d6,k14. Thus d7 pure triple maximal rank is already recorded computationally; and the degree6 pure-jet exception is real, explained by cubing a quadric through fourteen points. The Gaussian positive-covariance witness in §3 overcomes that obstruction. The Brambilla–Postinghel 2025 survey https://doi.org/10.1007/s40574-025-00468-5 §3.6 states the P⁴ bound d≥7 citing Ballico; the original p409–410 exclusions matter, and we use the actual Theorem1 d≥8 only.

## 3. Exact finite low degrees, all k

Moment recurrence follows by taking an index i with a_i>0 and b=a−e_i. Formal derivative ∂_{t_i} exp=(μ_i+Σ_j Σ_{ij}t_j)exp gives

    m_0=1,
    m_a=μ_i m_b + sum_{ℓ=1}^4 b_ℓ Σ_{iℓ} m_{b−e_ℓ}.

This evaluates all monomial moments through d in increasing total degree using integer modular arithmetic. All recurrence indices have lower degree. Then compute transposed Jacobian rows from §1, with component weight one, using the exact deterministic integer witnesses from the accompanying standalone JS checker.

For each degree, M=M_d, k0=floor(M/15), k1=ceil(M/15), enough to find rank 15k0 at k0 and rank M at k1. At k0 where 15k0 rows are independent, any earlier component prefix has 15k distinct independent rows, hence maximal rank at every k≤k0. At k1 spanning all M columns, adding arbitrary components keeps full rank. The only defective k0 case is d3 where k0=2 and source upper bound 28; check k=1 rank15, k=2 rank28, k=3 rank35; larger k remain full. Divisible M cases k0=k1 need only a square full rank witness.

Exact output reproduced using prime p=10007 and seed 24681357 for each d:

| d | M | (k, rank) |
|---|---:|---|
| 2 | 15 | (1,15) |
| 3 | 35 | (1,15),(2,28),(3,35) |
| 4 | 70 | (4,60),(5,70) |
| 5 | 126 | (8,120),(9,126) |
| 6 | 210 | (14,210) |
| 7 | 330 | (22,330) |

The prime 10007 is prime by trial division up to100 (or ordinary elementary prime check). The exact checker uses 32-bit unsigned LCG state initialized afresh per degree. Each step maps s to (1664525 s+1013904223) mod 2^32 via Math.imul and unsigned conversion, and returns (s mod101)−50. It draws four means, then covariance entries in row order, diagonal=200+abs(draw), each lower off-diagonal one draw mirrored. Consequently each integer covariance has diagonal ≥200 and sum magnitudes off-diagonal ≤150, so by Gershgorin or the elementary 2|xy|≤x²+y² inequality it is SPD. All component weights are one in the unrestricted cone. Thus the integer witnesses are real legitimate Gaussian components up to common weight normalization.

Gaussian elimination iterates rows in component order, reducing against normalized leading pivots modulo p; if new leading nonzero found, divide by its Fermat inverse x^(p−2). Identity pivot column remains one, and zero earlier pivot columns remain zero. The arithmetic is exact in Javascript Number because all residues 0,…,p−1, recurrence multipliers bounded by 7×250 and four terms, products in elimination ≤p²; all integer operations below 2^53. The sole division by2 in diagonal derivative is applied to a_i(a_i−1), which is always even, so exact integer quotient even after multiplying moment residue. No numerical rank threshold or floating approximation occurs. A rank-r matrix over F_p has an r×r minor nonzero modulo p; at corresponding integer data the integer polynomial Jacobian minor is not zero over Q or C. Such a rank is a deterministic lower witness, not probabilistic evidence.

Standalone JS: Amendola-Ranestad-Sturmfels-FourVariable-Gaussian-Moment-Secants-LowDegree-Exact-Modular-Checker-20261226.js, 2011 bytes SHA256 504135bf0dc96bc7676871cf12f4a777f691b163e63f68a013bba15a201f31d6. Run via Node.js; no external dependencies. Exact asserted output JSON above, independently executable. The initial discovery calculation came from a Dreamer; current proof independently located the precise high-degree theorem and replayed this finite witness. The 2026-12-26 root agent also independently replayed the initial wider table; separate cold auditors still required.

## 4. Real strictly positive mixtures and finite-to-one scope

The maximum-rank complex polynomial minor necessarily is a nonzero real-coefficient polynomial in all weight, mean and covariance coordinates, so it cannot vanish identically on the nonempty real Euclidean open subset {all weights>0, all covariances SPD}. In particular, even where proof uses Σ=0, the maximum rank persists at some real points of valid mixture parameters, and generically there. More concretely at generic real μ zero-covariance jet witnesses (nonzero polynomial at some real μ), perturb all covariance matrices by small εI; nonzero minor remains, giving SPD. Unit weights are positive. For unrestricted cone map m_0=Σw_j, so the derivative of m_0 is nonzero on radial weight direction. Scaling weights by their sum gives normalized moments via the smooth coordinate isomorphism (m_0,m_a/m_0), and separates cone dimension one from normalized dimension. A rank-r cone therefore has normalized rank r−1 on weights summing to one. In subabundant and exactly abundant dimensions, rank 15k−1 of the normalized map equals parameter dimension; characteristic-zero fiber dimension theorem gives generically zero-dimensional complex fibers, hence finite for this finite-type algebraic map. Degree 0/1 and cubic exceptional do not satisfy comparable full parameter rank. This does not decide rational identifiability, nor all point fibers; the real positive-weight generic local dimension claim is independent of whether all complex decompositions are positive.

## 5. Source and priority status

Primary original: C. Améndola, K. Ranestad, B. Sturmfels, Algebraic Identifiability of Gaussian Mixtures, arXiv1612.01129v2, (1) expected dimension and Theorem13 established cubic k=2 defect for every n≥3. Conjecture2 literally asks equality for n=2, not n=4; Conjecture21 asks a higher-dimensional quartic defect family beginning n≥8. The present theorem is a complete four-variable extension of their general desired Gaussian analogue of Alexander–Hirschowitz, NOT a separate proof of their specifically numbered bivariate Conjecture2 or full unrestricted n conjecture.

Prior Ballico 2010 Theorem1 proved all general pure triple-point maximal ranks in P⁴ for d≥8, direct publisher full text above. The prior Brambilla–Dumitrescu–Postinghel result records pure triple-point ranks through d10, including genuine d6,k14 obstruction. This new Gaussian argument does not claim to solve that defective pure triple rank. Existing repository two- and three-variable papers already use the same zero-covariance jet connection, and present theorem is an extension/independent application. Homoscedastic restrictions in Agostini–Améndola–Ranestad and Koide are distinct and not addressed.

Recent direct specialty prior: aiXiv problem page https://aixiv.online/problems/amendola-ranestad-sturmfels-conjecture-on-dimensions-of-gaussian-mixture-moment records Dec4 2026 aiXiv2612.01896, Gaussian mixture length at order three equals one plus slice rank for complex covariances; it proves the full cubic classification in n≥3. Hence cubic n4 is already prior even beyond Theorem13. Direct Hexagon primary PDF https://hexagonmath.org/pdf/2612.00437v1, Peter Graham, Gaussian mixture moment varieties through order four, Theorem1 claims large n≥944 admissible k and diagonal n≥8,k=n+3, no n4 all-degree theorem; aiXiv duplicate 2612.01917. Conventional targeted searches for four-variable Gaussian moments, Ballico triple-point transfer and exact all-degree dimension found no same-scope prior. This provisional gate is NOT an exhaustive priority certificate or accepted result. Existing live default-branch search f594ddce12d63dc0a84ccc9fe7914f4edadb06ec for "four-variable Gaussian", "Gaussian P4", "Ballico 409", "four-dimensional Gaussian" returned no equivalent (unrelated results only). The independent mathematical and source checks and a second exact checker are included here. Priority remains provisional. Keep source scope and credit: new specific extension is all four-observed-variable Gaussian secant dimensions by finite nonzero-covariance ranks and published triple-point theorem, not novelty of the component methods. No external or formal proof acceptance.
