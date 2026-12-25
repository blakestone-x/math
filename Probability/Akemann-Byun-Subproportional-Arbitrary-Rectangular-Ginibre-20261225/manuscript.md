# The subproportional real-eigenvalue regime for arbitrary rectangular Gaussian products

## Exact leading mean and variance, all cumulants, and Gaussian fluctuations for the complete vanishing reciprocal-width regime

Reviewed second version, December 25, 2026. The exact mathematical source (21518 UTF-8 bytes; SHA-256 08fe7b3b72865f26e829ea3bb9ca1e83878d23d150f6de195934a71746873ffd) passed two independent internal mathematical cold audits: Akemann-Byun-Subproportional-Ginibre-Arbitrary-Array-Director-Independent-Cold-Audit-20261225.md and Akemann-Byun-Subproportional-Arbitrary-Rectangular-Ginibre-Geometry-Independent-Cold-Audit-20261225.md. This version adds status and prior-attribution prose only. It treats a separate regime from the proportional all-tilt theorem and supercritical rare-defect threshold. No human expert acceptance or formalization claimed. The square fixed-factor mean, variance and CLT, the single-factor polylogarithmic count free energy/all cumulants (stronger source domain), and all finite determinant identities are established prior. Novelty is provisional for the broad growing-factor/arbitrary-array extension.

## 1. Exact source question and theorem

G. Akemann and S.-S. Byun, *The product of m real N×N Ginibre matrices: real eigenvalues in the critical regime m=O(N)*, arXiv:2201.07668v1, https://arxiv.org/pdf/2201.07668 . Physical p.3 immediately following their Eq(1.5) they explicitly expect the fixed-factor mean asymptotic to extend to m much smaller than N, and physical p.4 following Eqs(1.10)–(1.11) they similarly expect the variance-to-mean limit 2−√2 to extend to m much smaller than N. The original manuscript's direct conclusions cover proportional m=αN with α>0 fixed; limits α↓0 in their formulas do not establish the joint subproportional regime. We establish those expected asymptotics in the full joint m/N→0 regime and much more, for both size parities. Their other expected large-m ratio limit is distinct; the separate internally reviewed rare-defect paper addresses that regime. No first fixed-m fluctuation result claimed.

For each N≥2 let independent standard real Gaussian matrices X_r, r=1,...,m=m_N, have dimensions (N+ν_(r−1))×(N+ν_r), with arbitrary deterministic nonnegative integer ν_r, ν_0=ν_m=0. All dimensions at least N, product N×N. Define

    a_N=Σ_{r=1}^m 1/(N+ν_r),                              (1)
    B_j=Σ_{r=1}^m ψ_1(j+ν_r/2),      j=1,...,K=floor(N/2),
    L_N=Σ_{j=1}^K √B_j.                                    (2)

Assume a_N→0, with no bound on m itself or aspect ratios. In particular a_N≥1/N because ν_m=0, and we will show L_N comparable to N√a_N→∞. Let R_N be the number of real eigenvalues, and M_N=floor(R_N/2), so R_N=2M_N+(N mod 2). For square factors (1) becomes a_N=m/N.

**Theorem.** Under (1)→0,

    E R_N ~ L_N/√π,
    Var R_N ~ (2−√2) E R_N.                               (3)

Moreover, with V_N=(1−1/√2)L_N/√(4π), the centered real-pair count satisfies

    (M_N−E M_N)/√V_N ⇒ standard real normal,                (4)

with convergence of every fixed nonnegative integer moment. The analogous real-eigenvalue count normalized by 2√V_N has the same conclusion.

For every complex z with |z−1|<1, using the analytic logarithm centered at z=1,

    L_N^−1 log E z^{M_N}
         → (1/√(4π)) Σ_{q≥1} (−1)^(q+1)(z−1)^q/q^(3/2), (5)

locally uniformly. Equivalently the right side is −Li_(3/2)(1−z)/√(4π) on this disk (the series defines the polylogarithm there). Every fixed-order cumulant divided by L_N converges to the corresponding derivative at zero of (5) with z=e^s. The statement does not assert convergence at z=0 or for z≥2, nor a full large-deviation principle in this subproportional regime.

For square matrices with m/N→0, (2) gives

    L_N=√m Σ_{j≤K} √ψ_1(j) ~√(2mN).

Consequently E R_N~√(2mN/π), Var R_N/ E R_N→2−√2, answering both explicit subproportional expectations of the primary source. All conclusions hold whenever m_N varies arbitrarily subject to m_N/N→0, including fixed m (the fixed-m mean/variance/CLT are known). The single-factor square specialization of (5) and the scaled cumulants is also prior, in a stronger complex domain, as credited in §7. The arbitrary rectangular theorem does not require any limiting empirical excess-dimension distribution.

## 2. Finite exact matrix (prior)

Forrester–Ipsen arXiv:1608.04097, §3 and §5, Proposition 5, 8, 9, establish exact both-parity count-generating determinants for this model. We use the equivalent gamma probability normalization as in the separately developed square/rectangular rare-defect analyses and proportional square-product manuscript; no new finite determinant claimed.

For arbitrary real a,b>0, let L(a)=Σ_r log G_(a+ν_r/2), where each gamma variable has rate one and the indexed shape, independent across r. In each comparison use independent L(a), L(b). For rows j≥1 and columns k≥1 set

    A_jk=Pr(L(k)>L(j−1/2)).                                (6)

Define D̃ as K×K matrix D̃_jk=A_jk−A_(j+1),k, allowing the extra row K+1 in (6). It is nonnegative by gamma addition. Its column sums telescope A_1,k−A_(K+1),k≤1. At even N, the actual count matrix D=D̃+e_K w^T, w_k=A_(K+1),k, also nonnegative with column sums A_1,k≤1. At odd N, take D=D̃ for the real-pair count (the full normalized count determinant has an extra trivial compulsory-real column and diagonal one, which cancels in the pair count). Then

    E z^{M_N}=det(I+(z−1)D).                               (7)

For clarity, the real skew monomial with x^(2j−2), y^(2k−1) sums signs to |y|>|x|, transforms each scalar weight by λ²/2, and has row/column factors Π 2^(j−1/2) Γ(j−1/2+ν_r/2) and Π 2^k Γ(k+ν_r/2). Their product at k=j is the exact skew norm by gamma duplication. The odd-polynomial lower-degree coefficient Π(2(k−1)+ν_r) is the ratio of consecutive column factors; k=1 lower term absent. Thus normalized real skew columns are A_jk−A_j,k−1, while normalized full skew block is identity. Cumulative ordinary column addition gives real block A and full block upper triangular ones T; multiplying T^−1 gives (6)–(7), with the last even row cumulative boundary and odd compulsory real moment as described. This uses the left-hand Meijer-G real weight in Forrester–Ipsen Eq(5.6), equivalent to the scalar Gaussian factor |λ|^ν/2^(ν/2) (the printed right-hand convolution appears to omit the square; Eq(5.3) Meijer sign and Eq(5.14) recurrence also have apparent typographical discrepancies, not relied on here). At odd N, the real-eigenvalue count is 2M_N+1, while even N gives 2M_N. Thus (7) weights real pairs rather than all reals or complex pairs.

The column norm ||D||_1≤1. No real-spectrum or independence assumption on D is needed. The extra rank-one even row has w_k∈[0,1]. For any fixed positive q, telescoping the powers of D and D̃ gives

    |tr D^q−tr D̃^q|≤q.                                    (8)

Indeed D−D̃=e_K w^T and each intermediate term in the trace has form w^T D̃^h D^l e_K, nonnegative and at most one by nonnegative column-substochastic matrices. Here h+l=q−1; cyclic permutation inside trace makes the description exact. At odd N the difference simply vanishes.

## 3. A shape-score formula and uniform comparison bound

The crucial derivative avoids using a relative local CLT for adjacent CDF differences, which become small in this regime.

For a>0 put μ(a)=Σ_r ψ(a+ν_r/2), B(a)=Σ_r ψ_1(a+ν_r/2). The law of L(a) is a one-parameter exponential family: the joint log-gamma density before taking the sum is proportional to exp(a Σ u_r) times a density independent of a, divided by Π Γ(a+ν_r/2); hence its derivative score is L(a)−μ(a). Differentiating under the integral is allowed on bounded positive a intervals (all log-gamma variables have finite exponential moments in a neighborhood of zero). With L(k) independent,

    −∂_a Pr(L(k)>L(a))
       = E[(L(a)−μ(a)) 1{L(a)≥L(k)}].                      (9)

This is nonnegative by monotone shape stochastic ordering, or by covariance with the increasing function Pr(L(k)≤u). Integrating from a=j−1/2 to j+1/2 yields

    D̃_jk = ∫_(j−1/2)^(j+1/2) E[(L(a)−μ(a))
                                          1{L(a)≥L(k)}] da. (10)

No differentiability of the indicator itself is required; the smoothness enters through the exponential family density.

For bounds use Cauchy–Schwarz in (9), and if k<a replace the event by its complement with a negative sign (mean score zero). The wrong-order probability is bounded by Chernoff tilt at midpoint. For shape gap δ=|a−k|, each factor high shape x_r=max(a,k)+ν_r/2, and negative log Chernoff normalizer >=δ²/(4x_r) by triangle integral of trigamma and ψ_1(x)≥1/x. Thus for all comparison indices in the matrix, max(a,k)≤K+1/2≤(N+1)/2, so Σ_r1/x_r≥c a_N uniformly. The square-root probability from Cauchy–Schwarz gives

    D̃_jk ≤ C √B_j exp[−c a_N (k−j)^2]                    (11)

with absolute positive constants for all large N, including j=1. Indeed for a∈[j−1/2,j+1/2] the trigamma series compares B(a) to B_j by fixed constants, since the shifted shapes differ by at most half and j≥1. The gap |a−k|≥(|j−k|−1/2)_+, so replacing it by |j−k| costs only an absolute factor; a_N≤1 for large N. Bound (11) is the product of a score standard deviation and a Gaussian distance envelope. It holds even when a_N is very small; no assumption ν_r bounded.

Also the trigamma series and integral comparison, for x≥1/2, give 1/x≤ψ_1(x)≤1/x+1/x². Consequently, with constants absolute,

    c a_N ≤ B_j ≤ C (N/j) a_N,           1≤j≤K.           (12)

For the lower bound note j+ν_r/2≤(N+ν_r)/2; upper bound uses j+ν_r/2≥(j/N)(N+ν_r) when j≤N/2, and x≥1. In particular L_N between positive absolute multiples of N√a_N. As ν_m=0, a_N≥1/N, so L_N→∞. For any fixed ε∈(0,1/2),

    Σ_{j<εN}√B_j ≤ C √ε N√a_N ≤ C'√ε L_N.                (13)

We will discard these early rows in traces, not in raw operator-norm estimates.

## 4. Local scaled Gaussian density from the shape score

Write f(u)=(4π)^−1/2 exp(−u²/4), the density of centered normal variance 2. Uniformly for j≥εN, and |k−j|√B_j bounded by any fixed M, we show

    D̃_jk/√B_j = f((k−j)√B_j)+o(1).                       (14)

Here a_N→0 gives B_j→0 uniformly on this row range, and the local bandwidth 1/√B_j→∞. By (12), the largest possible such offset is O(1/√a_N)≤O(√N), since a_N≥1/N. Thus both shapes a∈[j−1/2,j+1/2] and k along the range are at least εN/2 for large N, and their distance from j is O(√N). All shifted gamma shapes x_r≥εN/2 uniformly, even if m is enormous.

We justify the centered standardized Gaussian approximation directly. Let U_a=(L(a)−μ(a))/√B(a). For fixed real u, log characteristic function equals

    Σ_r [logΓ(x_r+ i u/√B(a))−logΓ(x_r)
                                    − i u ψ(x_r)/√B(a)].

Taylor to second order gives −u²/2, with absolute remainder at most C_(ε,u) B(a)^−1/2/N, because |ψ_2(x+i v)|≤2Σ_{l≥0}(x+l)^−3≤C x^−2 for real x≥εN/2 and any real v, and Σ x_r^−2≤C B(a)/N. Thus the remainder is O(N^−1/2) by B(a)≥c/N (there is always the ν_m=0 term; equivalently compare to a_N). The complex Taylor expansion is legitimate on the segment with positive real part, where logΓ has its analytic branch. This proves uniform standardized convergence to Gaussian, along every sequence of shape lists on the bulk range. The variables U_a have exactly second moment one. The independently drawn U_k similarly converges, jointly independent. No factor-count CLT condition was imposed.

For a,k in this range, B(a)/B_j→1 and B(k)/B_j→1 uniformly: differentiating B gives |B'(x)|=|Σ ψ_2|≤C B(x)/N at x≥εN/2, and |a−j|,|k−j|=O(√N). Integrating the logarithmic derivative proves the ratio claims. Since μ'(x)=B(x),

    [μ(k)−μ(a)]/√B_j
       =(k−a)√B_j(1+o(1))
       =(k−j)√B_j+o(1).                                  (15)

On any sequence for which (k−j)√B_j converges to y in the chosen compact range, the integrand of (10) divided by √B_j equals, with bounded error in its prefactor,

    √(B(a)/B_j) E[U_a 1{√(B(a)/B_j)U_a
                  −√(B(k)/B_j)U_k ≥ (μ(k)−μ(a))/√B_j}].

It converges to E[U 1{U−V≥y}] for independent standard normals U,V: the half-space boundary has zero limiting probability and the weighted integrand is uniformly integrable by E U_a²=1. Conditional expectation given U−V yields E[U|U−V]=(U−V)/2, so

    E[U 1{U−V≥y}]=(1/√2)φ(y/√2)
                         = e^(−y²/4)/√(4π)=f(y).

Here φ is standard normal density. Compact subsequence principle makes the convergence uniform in the bounded scaled offset, j≥εN, and a in its unit interval. Integrate (10) over that interval to obtain (14). This is a relative kernel approximation at the correct vanishing scale √B_j, not merely two absolute CDF CLTs whose difference could lose the leading term.

## 5. Exact asymptotics of every trace

We prove, for each fixed q≥1,

    tr D^q ~ L_N f^{*q}(0) = L_N/√(4πq).                  (16)

Moreover there is an absolute constant C such that tr D^q≤C L_N for every integer q≥1 and all sufficiently large N, with C independent of q.

First work with D̃. By nonnegativity, column sums≤1, and (11),

    (D̃^q)_jj=Σ_i D̃_ji(D̃^(q−1))_ij
                ≤ max_i D̃_ji ≤ C√B_j                 (17)

for each q≥1 (at q=1 this also follows directly). Thus low rows j<εN contribute at most C√ε L_N by (13). For actual even D the same bound holds on rows j<K; last row D_K,k=A_K,k≤1 gives last diagonal of any power ≤1, since all column sums≤1. At odd N D=D̃. This proves all-q uniform trace bound as L_N→∞.

Fix ε>0 and consider j≥εN. Set w_j=1/√B_j, so c_ε/√a_N ≤w_j≤C/√a_N by (12). To evaluate (D̃^q)_jj expand all nonnegative loop terms as paths of q steps with indices in [1,K], starting and returning to j, using column-to-row transitions D̃_ik (subprobability: attach cemetery state for missing column mass). For q=1 the local result follows directly (14), so assume q≥2.

We control loops with an intermediate index outside [j−M w_j,j+M w_j]. In their first q−1 steps at least one jump has magnitude ≥M w_j/q. The first such large jump starts at a column k with |k−j|≤M w_j. For fixed M and large N, k≥3εN/4 since w_j≤C√N. Summing transition bounds (11) over rows i≥εN/2 with |i−k|≥M w_j/q gives

    Σ D̃_ik ≤ C_ε √a_N Σ_(|r|≥M w_j/q) exp(−c a_N r²)
              ≤ C_(ε,q) exp(−c_(ε,q) M²) + o(1),

using comparison of the Gaussian lattice sum with its integral, w_j≥c_ε/√a_N, and a_N→0. For rows i<εN/2, gap ≥εN/4 and total score mass Σ_i√B_i≤L_N, so their sum is ≤C L_N exp(−c_ε a_N N²)=o(1), since N² a_N≥N and L_N≤C N (a_N≤1). Union bound on the first large jump over q−1 steps of the killed column-substochastic chain, then final return factor D̃_(j,i)≤C√B_j, shows the discarded loop mass is at most

    C_(ε,q)√B_j [exp(−c_(ε,q) M²)+o(1)].

Uniformity here is over j≥εN; M is first fixed. This controls nonlocal paths without assuming uniform row stochasticity.

For loops all inside the band, and j sufficiently far from the upper boundary K, write intermediate scaled offsets u_l=(i_l−j)/w_j, l=1,...,q−1, and u_0=u_q=0. All |u_l|≤M. As in §4, B_(i_l)/B_j→1 uniformly because band width O(√N) and j≥εN. Therefore by (14) the product of q entries is

    B_j^(q/2) [Π_(l=0)^(q−1) f(u_(l+1)−u_l)+o(1)]

uniformly over these band paths. (The sign of offsets is immaterial since f even.) The grid mesh is 1/w_j=√B_j→0 uniformly. Summing over the q−1 free scaled offsets and dividing by √B_j yields the Riemann integral over [−M,M]^(q−1) of the product of f. The approximation is uniform: q and M fixed, bounded continuous integrand uniformly continuous, grid mesh tends to zero, and each per-term o(1) multiplied by mesh volume sums to o(1). For upper boundary exclude the last ceil(C M/√a_N) rows, so band fits; their trace contribution is O_ε(M) by (17) and B_j≤C a_N for j near N/2. Since L_N≥c√N→∞, this is negligible for each fixed M; lower boundary no issue as j≥εN.

For remaining rows take N→∞ and then M→∞ using the uniform tail bound and monotone convergence of nonnegative integral. We obtain

    (D̃^q)_jj/√B_j → ∫_(R^(q−1)) Π f(u_(l+1)−u_l) du
                            = f^{*q}(0)=1/√(4πq)

uniformly in the sense needed after boundary exclusion, since the Gaussian density f has variance 2. More explicitly, for each ε, truncation M first controls both tail errors, and after summing rows the total normalized error is bounded by the same exponential in M plus o(1). Finally let ε↓0; discarded lower row contribution and missing target weight are both O(√ε L_N) by (13). This proves (16) for D̃ and hence D by (8), because q fixed and L_N→∞.

No symmetry, real-rootedness, or spectral lower bound of D was required in this trace argument.

## 6. Count free energy near one, mean, variance and CLT

For |z−1|<1, column norm≤1 gives the analytic logarithm centered at z=1,

    log E z^{M_N} = Σ_{q≥1} (−1)^(q+1)(z−1)^q tr D^q/q.

Finite determinant (7) is exactly its exponential. On compact subdisks the uniform all-q bound from §5 provides an absolutely summable dominating series after division by L_N. Fixed-q trace asymptotics (16) and dominated convergence prove the locally uniform limit (5). For exact finite mean and variance, log differentiation gives EM_N=tr D and Var M_N=tr D−tr D², so (16) yields

    E M_N ~ L_N/√(4π),
    Var M_N ~ (1−1/√2)L_N/√(4π)=V_N.

The integer parity shift in R_N=2M_N+(N mod2) is bounded; this yields (3). The square case follows from B_j=mψ_1(j) and ψ_1(j)~1/j, summing √(1/j) to K=floor(N/2); the finitely many small terms are negligible relative to √K.

Substitute z=e^s on a fixed small complex s-disk and use Cauchy's formula in (5); every fixed cumulant is O_q(L_N) and its normalized limit is the derivative of the displayed analytic function. For explicit CLT put s=iu/√V_N for fixed real u. Uniform bound of the normalized log on a fixed s-disk, via its absolutely dominated series, bounds the sum of Taylor terms of order≥3 by O(L_N |s|³) on a smaller disk. As V_N comparable L_N→∞ this tends to zero. The centered characteristic function, subtracting the linear term in log, tends to exp(−u²/2), since actual variance/V_N→1. This proves (4). Every centered normalized cumulant of order≥3 tends to zero; second tends to one and first is zero. The exact moment-cumulant polynomial identity gives convergence of each fixed integer moment. The same holds after the linear real-count transform.

No limit at |z−1|=1 follows automatically: the dominating trace series loses absolute summability at z=0 with the estimates above. We deliberately make no full lower-tail endpoint rate assertion, or full all-tilt statement for z≥2, in this subproportional regime. The separate proportional theorem has extra uniformly positive Fourier symbol and a boundary analysis; those are not reused to extrapolate into shrinking a_N.

## 7. Prior and scope

[1] G. Akemann and S.-S. Byun, arXiv:2201.07668v1, physical pp.3–4, exact expected joint extension m≪N of Eqs(1.5),(1.11), distinct from their proved proportional m=αN results and subsequent limits of the proportional constants.

[2] P. J. Forrester and J. R. Ipsen, *Real eigenvalue statistics for products of asymmetric real Gaussian matrices*, Linear Algebra Appl. 510 (2016), DOI10.1016/j.laa.2016.08.015, arXiv:1608.04097. Exact finite determinant in both parities and arbitrary rectangular Gaussian products. The preceding finite normalization derives from their primary weights/norms and exact general count Pfaffian. No novel finite probability formulas asserted.

[3] N. J. Simm, *On the real spectrum of a product of Gaussian matrices*, Electron. Commun. Probab. 22 (2017), no.41, DOI10.1214/17-ECP75, arXiv:1701.09176, fixed-m mean. W. FitzGerald and N. J. Simm, *Fluctuations and correlations for products of real asymmetric random matrices*, arXiv:2109.00322, fixed-m CLT and variance. Their result and related correlation asymptotics are prior at each fixed m. Our proof uniformly varies m and all dimensions, and reduces to independent reconstruction at fixed square m.

[4] Separate internally reviewed square and rectangular rare-defect threshold papers use same count kernel in the opposite large reciprocal-width regime, and proportional-square manuscript uses the same finite normalization at m/N→α. Neither implies the present simultaneous a_N→0 trace asymptotic, whose local bandwidth diverges and requires relative shape-score analysis. Credit common prior/input; not a second claim to those counting regimes.

[5] S.-S. Byun, J. Jalowy, Y.-W. Lee and G. Schehr, *Moderate-to-large deviation asymptotics for real eigenvalues of the elliptic Ginibre matrices*, arXiv:2511.09191v2 (June 28, 2026), https://arxiv.org/pdf/2511.09191, Proposition 2.3(i), Eqs(33)–(34), physical p.11. At elliptic parameter τ=0 their strong-asymmetry theorem exactly gives the square m=1 polylogarithmic log-PGF and all scaled cumulants, on the stronger complex domain C\\(−∞,0]. This single-factor formula is prior; our proof is an independent reconstruction in that specialization, not a new claim to it. Their matrices are one elliptic sample, not products with growing factor count or arbitrary rectangular arrays.

[6] E. Kanzieper, M. Poplavskyi, C. Timm, R. Tribe and O. Zaboronski, *What is the probability that a large random matrix has no real eigenvalues?*, Ann. Appl. Probab. 26 (2016), DOI10.1214/15-AAP1160, arXiv:1503.07926. Their single real Ginibre trace-power asymptotics and no-real endpoint are prior antecedents of trace-series methods; our result uses relative common-shape-score kernels to extend the trace limit to arbitrary rectangular arrays and does not prove the endpoint in that generality.

Conventional direct indexed searches for “Akemann Byun m << N real Ginibre products expectation variance growing number factors”, “real Ginibre products subcritical growing central limit theorem number real eigenvalues”, and “m=o(N)” variants returned the source, fixed-m CLT and adjacent elliptic/spherical ensembles, not the full subproportional growing-length/arbitrary-array result (the single-factor formula is explicitly covered by [5]). Independent direct WRS catalogue (12,447 works) targeted “Ginibre real eigenvalues growing number products”, “Akemann Byun subcritical growing products” with zero hits; broad real eigenvalue product variance query one off-target result. Exact 2201.07668 zero and independent internal repo exact ID zero already checked for the proportional companion. Priority remains provisional. No non-Gaussian universality, endpoint LDP, finite independent Bernoulli representation, or other dimension class asserted.
