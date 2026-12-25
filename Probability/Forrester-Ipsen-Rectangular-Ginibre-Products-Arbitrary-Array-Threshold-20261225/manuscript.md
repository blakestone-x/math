# Last nonreal eigenvalues of arbitrary rectangular Gaussian products

## An exact arbitrary-shape threshold, Poisson-to-Gaussian phase, and aspect-ratio crossover in the logarithmic center

**Internally mathematically reviewed manuscript, December 25, 2026.** Companion to the square Gaussian-product logarithmic-window theorem. We treat arbitrary changing rectangular dimensions, with a computable explicit threshold functional valid without aspect-ratio or factor-count regularity. For products with one common interior dimension, a closed logarithmic crossover interpolates between two different log-log corrections. Exact finite determinant kernels are established prior, credited. Two independent internal mathematical PASS reviews; no independent expert or formal verification claimed.

## 1. Source and model

P. J. Forrester and J. R. Ipsen, *Real eigenvalue statistics for products of asymmetric real Gaussian matrices*, Linear Algebra Appl. 510 (2016), arXiv:1608.04097, https://arxiv.org/pdf/1608.04097 , §5 physical PDF pp.20–22, studies arbitrary rectangular products via induced matrices and gives the exact finite joint eigenvalue density and count generating determinants. We depend on their Proposition 8, in particular real weight Eq(5.6), and Proposition 9, skew polynomials/norms Eq(5.10)–(5.11), combined with the general determinant construction in §3.3. Their Eqs(5.12)–(5.13) give the count generating formula for either parity. These are prior, not new finite eigenvalue formulas. J. R. Ipsen, *Lyapunov exponents for products of rectangular real, complex and quaternionic Ginibre matrices*, arXiv:1412.3003, establishes the many-factor fixed-size limit for Lyapunov spectra and uses the earlier all-real convergence. G. Akemann and S.-S. Byun, arXiv:2201.07668, give a proportional-number-of-factors mean/variance limit in the square ensemble; their Eq(1.9) gives the sequential large-proportion limiting mean correction.

Our square-product companion (exact reviewed manuscript SHA256 6c15ce7fafb8dcf35c7e8d75ed760a94c673716e5386713adb098b038b7a766a, two independent internal mathematical PASS reviews) proves the N log N full threshold and Poisson window for square factors. The proof here is a separate rectangular extension, using the established determinant approach of that companion, not a second claim to the square theorem.

For each N≥2 take any m=m_N≥1 and any nonnegative integers ν_0,...,ν_m with ν_0=ν_m=0. Independent matrices X_r have dimensions (N+ν_{r−1})×(N+ν_r) and independent standard real Gaussian entries. Their product P_N=X_1...X_m has size N×N. Every matrix dimension is at least N; the endpoints equal N. There are no imposed restrictions on the growth of the intermediate dimensions or the number of factors. Let C_N be the number of non-real conjugate eigenvalue pairs of P_N, counting multiplicity. All logs are natural. The model is invariant for this count under positive deterministic rescalings of the factors.

## 2. The explicit threshold functional

For j=1,...,N−1 and r=1,...,m define

    x_{j,r}=(j+ν_r+1/2)/2,    t=1/4,
    R_j=Σ_r [log Γ(x_{j,r}−t)+log Γ(x_{j,r}+t)−2 log Γ(x_{j,r})],
    V_j=2Σ_r ψ_1(x_{j,r}),                                          (1)

where ψ_1 is the trigamma function. Set

    W_N=V_{N−1},          Λ_N=Σ_{j=1}^{N−1} 4 exp(−R_j)/sqrt(2π V_j).(2)

All these quantities are explicit positive functions of the deterministic dimension list; all gamma shapes are ≥1/2, and tilted shapes x_{j,r}≥3/4. There is no hidden eigenvalue distribution needed to evaluate them.

**Theorem 1.** For arbitrary such dimension arrays as N→∞:

(i) If Λ_N→λ∈[0,∞), then C_N converges to Poisson(λ), with convergence of all fixed nonnegative integer moments and locally uniform convergence of probability generating functions on C. In particular Pr(C_N=0)→exp(−λ).

(ii) If Λ_N→∞ then C_N→∞ in probability and Pr(C_N=0)→0.

(iii) Conversely, for any p∈[0,1], Pr(C_N=0)→p holds if and only if Λ_N→−log p, with −log0:=∞. Thus (2) is an exact deterministic all-real threshold criterion throughout the entire arbitrary-array model.

(iv) Whenever W_N→∞, writing μ_N=E C_N, the more precise estimates hold:

    μ_N ~ Λ_N,       Var C_N ~ μ_N,
    log Pr(C_N=0)=−(1+o(1)) μ_N.                                    (3)

Under the same W_N→∞ condition, if μ_N→∞, then (C_N−μ_N)/sqrt(μ_N)⇒standard normal. These claims include very sparse nonreal defects as well as a diverging count of rare defects, and require no convergence of Λ_N. If W_N stays bounded on any subsequence, μ_N→∞ and Λ_N→∞ along that subsequence, and C_N→∞ in probability. We make no Gaussian or logarithmic decay claim in the latter subsequence without the rare-defect condition W_N→∞.

**Theorem 2 (closed common-width interpolation).** Let all interior dimensions equal D_N=N+ν_N≥N (ν_1=...=ν_{m−1}=ν_N, ν_0=ν_m=0). This is a product of an N×D_N matrix, m−2 square D_N×D_N matrices, and a D_N×N matrix, when m≥2; the single-factor case is just N×N and irrelevant in the critical window. Define

    h_N=(N/D_N) log N,
    F(h)=(1−e^−h)/h for h>0, F(0)=1,
    B_N=log N−(1/2)log log N+log F(h_N).                              (4)

For arbitrary integer ν_N≥0, if m/(8D_N)−B_N→c∈R, then

    C_N ⇒ Poisson(e^−c/(2 sqrt π)),      Pr(C_N=0)→exp(−e^−c/(2 sqrt π)),(5)

with the same all-moment and PGF convergence as Theorem 1. If the centered quantity tends to +∞ or −∞, the all-real probability tends to one or zero respectively (and C_N tends to zero in mean or to infinity in probability, respectively).

This center has two different limiting log-log behaviors:

* If D_N≪N log N, then h_N→∞, and B_N=log D_N−(3/2)log log N+o(1); equivalently replace log log N by log log D_N, since D_N≥N and log D_N/log N→1.
* If D_N/(N log N)→d∈(0,∞], then B_N=log N−(1/2)log log N+log F(1/d)+o(1), with 1/∞:=0.

Thus the square center is recovered at D_N=N, and highly rectangular intermediates shift the correction from −3/2 to −1/2 times log log N, with a continuous finite-aspect crossover on the D_N∼N log N scale. These are marginal-in-m probability limits, not a first occurrence law under coupled products.

## 3. Exact prior determinant, with rectangular normalizations derived directly

Set L=ceil(N/2), K=floor(N/2). Let A_{j,k}, rows j≤L and ordinary columns k≤K, denote

    Pr[ Σ_{r=1}^m log G_{k+ν_r/2,r}
               > Σ_{r=1}^m log G_{j−1/2+ν_r/2,r} ],                 (6)

where the two gamma families are independent and each gamma has the stated shape and rate one. For odd N append the all-ones last column to A. Let T be the L×L upper triangular matrix of ones, and define

    E=A−T,              H=T^(-1)(T−A).

The exact count PGF is

    Eprob z^C_N = det(A+z(T−A))=det(I+(z−1)H).                       (7)

The notation Eprob here means expectation, to distinguish it from the discrepancy matrix E. This identity is the existing Forrester–Ipsen determinant put in gamma probability form. We verify the normalization from the primary propositions, because a direct transcription of the displayed rectangular special-function shorthand can misplace excess-dimension signs and factors of two.

The left-hand Meijer G expression in their Eq(5.6) has positive-axis Mellin transform ∫_0^∞ λ^{s−1}w_r^ν(λ)dλ = 2^(ms/2−1) Π_r Γ((s+ν_r)/2), by the substitution z=λ²/2^m and the standard Meijer Mellin formula. This is exactly the Mellin transform of the symmetric product weight with factor density |λ^(r)|^{ν_r}/2^{ν_r/2} exp(−(λ^(r))²/2), because each full-line absolute moment is 2^(s/2) Γ((s+ν_r)/2), and the positive sign of the product accounts for one half. Mellin uniqueness gives this product representation. Equivalently the scalar weight is (λ^(r)²/2)^(ν_r/2) times its Gaussian factor; the missing square in the right-hand convolution as printed in Eq(5.6) is an apparent typographical discrepancy, and we use the left-hand Meijer weight to derive the correct expression. In the real-real skew block with monomials x^{2j−2}, y^{2k−1}, summing the two signs of x and the two signs of y eliminates the region |y|<|x| and produces the indicator |y|>|x| with the absolute value moments. Substitute g=(λ^(r))²/2 in every factor. The normalized gamma shapes become j−1/2+ν_r/2 and k+ν_r/2, respectively. The positive row and column scales in that entry are

    r_j=Π_r [2^(j−1/2) Γ(j−1/2+ν_r/2)],
    c_k=Π_r [2^k Γ(k+ν_r/2)].

Indeed tilting |λ|^{2j−2} under Eq(5.6) gives the first integral, and tilting |λ|^{2k−1} gives the second. The product of the normalizing integrals is exactly the monomial real-real entry divided by A_{j,k}; the ratio of the absolute-product arguments cancels all powers of 2. (One may also integrate four sign sectors directly: the sum of the signs of y times sign(y−x) is 4 if |y|>|x| and 0 otherwise, exactly compensating the four sign-sector factors in the normalizing moments.)

The skew polynomial in Forrester–Ipsen Proposition 9 Eq(5.10) of odd degree 2k−1 is the monomial minus coefficient Π_r(2(k−1)+ν_r) times x^{2k−3}; for k=1 the lower term is absent by degree. For k≥2, c_k/c_{k−1}=Π_r 2(k−1+ν_r/2)=Π_r(2(k−1)+ν_r). Therefore column subtraction in the normalized skew real block is precisely A_{j,k}−A_{j,k−1}; A_{j,0}=0. The corresponding normalized full skew block is diagonal one. Indeed their norm Eq(5.11) is h_{j−1}^ν=Π_r [2 sqrt(2π) 2^−ν_r Γ(2j+ν_r−1)], and gamma duplication gives r_j c_j=h_{j−1}^ν exactly. In odd dimension the last column is the compulsory real moment r_j and becomes all ones after normalization. Thus, summing ordinary skew columns successively, the real block becomes A, the total block T, and the odd compulsory column is unchanged. The determinant is unchanged by the triangular column addition. Weighting each nonreal pair block by z yields exactly (7), with normalization one at z=1 since det T=1. This uses the general generating Pfaffians of their Proposition 5 and Eqs(3.19)–(3.21), which are independent of ν.

Source notation caution: the visually verified printed Eq(5.3) upper Meijer parameter is (3+ν_r)/2−j, whereas direct real weight Eq(5.6) gives gamma shape j+(ν_r−1)/2 and hence the corresponding upper parameter (3−ν_r)/2−j, also consistent with their separate m=2 Eq(5.4). The printed (5.14) coefficient 2^−2 Π_i 2(l+ν_i−1) likewise does not match the recurrence of the exact skew polynomials (5.10) and the displayed gamma normalizers. Our use of the probability representation is derived from the left-hand weight of Eq(5.6), Props8–9, and the general Pfaffian identities rather than treating these three apparent typographical discrepancies as mathematical assumptions. No author-confirmed erratum claimed.

## 4. Finite mean, variance and monotonicity under addition of a factor

The same elementary triangular matrix calculation as in the square case yields

    μ_N=Eprob C_N=tr H=Σ_{j=1}^{N−1} a_j,
    Var C_N=μ_N−tr H² ≤ μ_N,                                       (8)

where a_j is the wrong-order comparison probability between the independent products of gamma shapes (j+ν_r)/2 and (j+1+ν_r)/2, r=1,...,m. To see the trace identity, note that T^(-1) has diagonal ones and superdiagonal minus ones. The j-th diagonal defect for j<L is 1−A_{j,j}+A_{j+1,j} when j is an ordinary column; the last ordinary diagonal in even dimension is 1−A_{L,L}; the appended diagonal in odd dimension is zero. These are exactly the N−1 adjacent shape comparisons in (8). Every ordinary column of A decreases down its rows by stochastic monotonicity of gamma shapes (gamma addition), so T^(-1)A is entrywise nonnegative, with diagonal in [0,1], even at the final row; odd last column has zeros except final one. Thus H has offdiagonal≤0 and diagonal≥0, and tr H²=Σ_{j,k}H_{j,k}H_{k,j}≥0. The logarithmic derivative of (7) proves both equalities in (8).

Now tilt an individual gamma log-difference from original high shape b_r and lower shape a_r to the midpoint x_r=(a_r+b_r)/2. In every adjacent comparison b_r−a_r=1/2, so the tilt t=1/4 is the same over factors. Under the tilt let S denote the sum of independent differences log G_{x_r}−log G'_{x_r}. The law is symmetric and continuous. Exactly as in (9) of the square proof,

    a_j = exp(−R_j) Etilt[e^(tS); S≤0]
        = (exp(−R_j)/2) Etilt e^(−t |S|).                            (9)

We distinguish the tilted expectation Etilt from original expectation. The characteristic function of the tilted sum is

    Φ(u)=Π_r Π_{k≥0} (1+u²/(x_r+k)²)^−1,

using Euler's gamma product as before. Its values are in (0,1]. Fourier inversion gives

    Etilt e^(−t|S|)=(1/π)∫_R t/(t²+u²) Φ(u)du.

The kernel is nonnegative. Therefore adding another factor with any nonnegative excess dimension (that is, appending a gamma pair to the shape list) strictly decreases each a_j: multiply exp(−R_j) by a factor strictly below one and multiply Φ by a factor in (0,1]. This fact is about scalar comparison laws and the resulting mean; no pathwise monotonicity of eigenvalues is asserted.

## 5. Uniform local saddle for arbitrary nonidentical shapes

Put σ²=2Σ_r ψ_1(x_r)=Var_tilt S. All x_r≥x_0=3/4 in the adjacent comparisons. We show a universal Gaussian local limit as σ²→∞, with no condition on m or the largest x_r. Write y_{r,k}=x_r+k≥x_0. The normalized characteristic function is φ(u)=Π_{r,k}(1+(u/(σ y_{r,k}))²)^−1. Since Σ y_{r,k}^−2=σ²/2, expansion on each fixed compact u gives

    log φ(u)=−u²/2 + O(u^4/σ²),

uniformly over all shape lists: indeed Σ y^−4≤x_0^−2 Σ y^−2=O(σ²). For |u|≤σ x_0, using log(1+v)≥v/2 for v∈[0,1] gives φ(u)≤e^−u²/4. For all u, use concavity of log(1+v) in v and x_0/y≤1 to get

    log(1+u²/(σ² y²)) ≥ (x_0²/y²) log(1+u²/(σ² x_0²)),

so

    φ(u) ≤ [1+u²/(σ² x_0²)]^(−σ² x_0²/2).

The integral over |u|>σ x_0 is o(1) uniformly as σ→∞: substitute v=|u|/(σ x_0)≥1, factor out 2^(−σ² x_0²/4), and bound the remaining integral eventually by ∫_1∞(1+v²)^−2 dv. Thus the characteristic functions converge in L¹ to e^−u²/2 uniformly whenever σ²→∞. Fourier inversion gives uniform density convergence for S/σ to standard normal. Applying it to (9), with e^−t u integrable on the positive half-line,

    a_j = (1+o(1)) 4 exp(−R_j)/sqrt(2π V_j),                         (10)

uniformly over every shape list for which V_j→∞. Indeed Etilt[e^−t |S|]=2 σ^−1∫_0∞ e^−t u g(u/σ)du and t=1/4. Dominated convergence uses uniformly bounded densities and g(u/σ)→(2π)^−1/2 for bounded u. Since V_j decreases in j by monotonicity of trigamma, W_N→∞ gives (10) simultaneously for all j≤N−1.

There are dimension-free absolute constants c_0,C_0>0 such that

    c_0 V_j ≤ R_j ≤ C_0 V_j.                                         (11)

Indeed for each midpoint x≥3/4 and t=1/4,

    log Γ(x−t)+log Γ(x+t)−2log Γ(x)
       = ∫_{−t}^t (t−|v|) ψ_1(x+v) dv.

The trigamma sum ψ_1(x)=Σ_{k≥0}(x+k)^−2 shows that ψ_1(x±t) are within fixed positive multiples of ψ_1(x), because x−t≥(2/3)x, x+t≤(4/3)x. Integrating the weight of mass t² and summing proves (11).

## 6. All farther comparison errors are negligible in the rare-defect regime

For an arbitrary ordinary entry of E=A−T the absolute value is the wrong-order probability between two product gamma families. Their shape gap across all factors is one of 1/2,3/2,5/2,...; each family has shapes obtained by adding ν_r/2 to an integer or half-integer. Hold fixed the higher family, indexed by integer ℓ∈{2,...,N}, with higher shape b_r=(ℓ+ν_r)/2. If the gap is δ>0, let t'=δ/2. Its negative log Chernoff normalizer is

    R(δ)=Σ_r ∫_{−1}^1 (t')² (1−|v|)
                   ψ_1(b_r−t'(1−v)) dv.

This follows from the same centered triangle-integral formula. Relative to the comparison with gap 1/2 at this higher family, corresponding to adjacent index j=ℓ−1, the integrand's trigamma argument is smaller and hence trigamma no smaller. Therefore

    R(δ) ≥ (2δ)² R_{ℓ−1}.

Chernoff bounds the wrong-side error by exp(−R(δ)). There is at most one comparison per fixed higher index ℓ at each possible δ, since the matrix pairs an odd and an even half-integer label. For non-nearest gaps δ≥3/2,

    sum of all farther errors ≤ Σ_{j=1}^{N−1} Σ_{d≥1} exp(−(2d+1)² R_j)
                             ≤ C Σ_{j=1}^{N−1} exp(−9 R_j)

whenever min R_j→∞, in particular when W_N→∞ by (11). The final bound is a geometric majorant, valid uniformly once R_j≥1. Divide each summand by exp(−R_j)/sqrt V_j. The ratio is at most sqrt V_j exp(−8 c_0 V_j), which tends uniformly to zero as W_N→∞. By (10), all farther errors total o(μ_N). The nearest errors sum exactly μ_N by (8). Also any fixed row contains at most two comparisons at each absolute shape gap; independently of its higher index, R_j≥c_0 W_N. Hence

    ||E||_∞=O(exp(−c_0 W_N))=o(1),
    Σ|E_{j,k}|=(1+o(1)) μ_N.                                        (12)

The odd last column is zero and needs no bound. The maximum row and column sums in absolute value of T^(-1) are bounded by two. Thus H=−T^(-1)E satisfies ||H||_∞=o(1), Σ|H_{j,k}|=O(μ_N). In particular for every q≥2,

    |tr H^q|≤||H||_∞^(q−1) Σ|H_{j,k}|
              =O(μ_N ||H||_∞^(q−1)).                               (13)

No diagonalization of H or independence of its entries is required.

## 7. Universal phase proof

Assume initially W_N→∞. By (10), μ_N~Λ_N. On every compact complex z-disk the convergent log determinant expansion from (7), with (13), gives

    log Eprob z^C_N = (z−1) μ_N
                    + O_R(μ_N ||H||_∞ |z−1|²).                     (14)

Here the analytic log is the convergent matrix log centered at I; eventually |z−1| ||H||_∞≤1/2. In particular if μ_N bounded and converges to λ, exponentiating (14) yields local uniform convergence of the PGF to exp(λ(z−1)), hence Poisson distribution and convergence of every fixed integer moment by Cauchy's formula at one. At z=0 it proves log Pr(C=0)=−(1+o(1))μ_N, even for μ_N tending to zero or infinity. Equation (13) at q=2 and (8) give Var~μ when W_N→∞. If μ→∞, take z=exp(iu/√μ) in (14), subtract the centering phase iu√μ, and expand z−1=iu/√μ−u²/(2μ)+O_u(μ^−3/2). The remainder in (14) is O_u(||H||_∞)=o(1), so characteristic functions converge to exp(−u²/2). This proves the claimed normalized Gaussian limit.

If W_N remains bounded along a subsequence, then for j≥N/2, V_j≤C W_N uniformly. Indeed the shifted midpoints at j≥N/2 are at least a fixed fraction of their values at N−1, and the trigamma series gives the fixed-multiple comparison. Also R_j≤C_0V_j by (11). Jensen's inequality in (9), via Etilt|S|≤sqrt V_j, yields a_j≥(1/2) exp(−R_j−t sqrt V_j), so a_j uniformly bounded below by a positive constant on this half of the index range. Thus μ_N≥cN. The same argument directly in (2) shows Λ_N≥c'N, using V_j≤constant and R_j≤constant (a very small V_j only increases the proxy denominator inverse). By Var C≤μ from (8), Chebyshev gives C→∞ in probability along this subsequence.

These two cases imply all unconditional classification statements, by the subsequence principle. If Λ_N is bounded then W_N must tend to infinity, so the Poisson conclusion follows for Λ_N→λ. If Λ_N→∞, every subsequence has a further subsequence where either W_N bounded, yielding μ≥cN, or W_N→∞ yielding μ~Λ→∞. Thus μ→∞, and Var≤μ proves divergence of C in probability. The converse threshold criterion follows by subsequence compactification of Λ in [0,∞]: if Pr(C=0) converges, every subsequential Λ limit must map to that probability via exp(−λ); injectivity on [0,∞] gives the asserted unique value. This proves Theorem 1, including arbitrary irregular arrays.

## 8. Closed common-interior-width crossover

Now let D=N+ν and ν_r=ν for r<m, ν_m=0. Put M=m/(8D), q=N/D∈(0,1], L=M q, and let h_N, B_N be defined by (4). At any fixed centered shift c,

    M=B_N+c+o(1) ~ log N.

Indeed F(h) is within absolute fixed multiples of 1/(1+h), and 0<h_N≤log N, so |log F(h_N)|=O(log log N). The same estimates give W_N≥cM→∞, because the m−1 common terms in V_{N−1} have midpoint at most D/2 and ψ_1(x)≥1/x. This bound is uniform even if D is arbitrarily large. For every fixed δ>0 and j≥δ N, j+ν≥δ D. The integral formula for R_j and ψ_1(x)=1/x+O(x^−2) imply

    R_j = m/[8(j+ν)] + O(m/(j+ν)^2+1/j)
        = MD/(j+ν)+o(1),
    V_j = 4m/(j+ν)+O(m/(j+ν)^2+1/j).

The O(1/j) terms account for the single ν_m=0 factor and the replacement of m−1 by m; the former contributes O(1/j), the latter O(1/(j+ν))≤O(1/j). All errors are uniform in j≥δN because M≍log N and D≥N. Substitute (10) to obtain

    a_j=(1+o(1)) [sqrt((j+ν)/D)/(2 sqrt(π M))]
                    exp(−MD/(j+ν))                                 (15)

uniformly for j≥δN. For all j including small indices, the reduced crude bound from (10) and the lower bound W_N≥cM gives

    a_j ≤ C M^−1/2 exp[−(m−1)/(8(j+ν+1))].                          (16)

Indeed the exact triangle integral gives R_j≥(m−1)/(8(j+ν+1)) by ψ_1(b)≥1/b at b=(j+ν+1)/2, ignoring the one nonnegative remaining term. In particular (16) is bounded by C M^−1/2 e^−M uniformly.

The following asymptotic holds uniformly along the present critical sequences:

    μ_N ~ [N e^−M/(2 sqrt(π M))] F(L).                              (17)

We prove it along arbitrary subsequences, passing further where L stays bounded or tends to infinity.

If L bounded, q=L/M→0. For j≥δN the square root in (15) tends uniformly to one. With y=(N−j)/N, the exponent after extracting e^−M is

    exp[−L y/(1−q y)] = (1+o(1)) e^−Ly,

uniformly for y∈[0,1]. Thus the Riemann sum over j≥δN, divided by N, approximates ∫_0^{1−δ} e^−Ly dy with vanishing absolute error (uniform for bounded L). The discarded δN small indices have contribution at most Cδ N M^−1/2 e^−M by (16). Since F(L)=∫_0^1 e^−Ly dy is bounded below by a positive constant for bounded L, letting δ↓0 proves (17) on these subsequences.

If L→∞, use (15) for j≥N/2. Write u=M(N−j)/D=L(N−j)/N, mesh M/D→0. The summand after its common prefactor e^−M/(2√(π M)) is sqrt(1−u/M) exp[−u/(1−u/M)]. On the range j≥N/2, u≤L/2≤M/2. The function is bounded by e^−u and tends uniformly on compact u-intervals to e^−u. The upper endpoint L/2 tends to infinity. Mesh-weighted summation converges to ∫_0∞e^−u du=1, using the geometric tail bound from the square theorem. Thus this half-sum is asymptotic to (D/M)e^−M/(2√(π M)). The omitted indices j<N/2 satisfy, by (16) and j+ν+1≤D−N/2+1,

    (m−1)/(8(j+ν+1)) ≥ M + L/3 − o(1)

for sufficiently large N (use (1−(N/2−1)/D)^−1≥1+(N/2−1)/D). Their total is at most C N M^−1/2 e^−M−L/3, negligible relative to the half-sum because N/(D/M)=L and L e^−L/3→0. Since F(L)∼1/L, (17) again holds. These two subsequence proofs establish full uniformity.

Since L/h_N=M/log N→1 and F(t)=(1−e^−t)/t, F(L)/F(h_N)→1, including h_N small or large: this follows along convergent finite h_N by continuity, and along h_N→∞ by F(t)∼1/t. From (4) and M=B_N+c+o(1),

    N e^−M F(L)/sqrt M
       = e^−c+o(1) * sqrt(log N/M) * F(L)/F(h_N)
       → e^−c.

Equation (17) then gives μ_N→e^−c/(2√π). Theorem 1 yields (5). For off-window c→±∞, compare m to the closest integer to 8D(B_N+c_0) for arbitrary fixed c_0, keeping the same D_N. Adding an interior factor adds one identical ν gamma pair and leaves the one ν=0 pair unchanged; the comparison monotonicity in §4 proves the needed monotone mean comparison. The critical estimate then gives μ→0 above the window (take c_0→+∞) and μ→∞ below (take c_0→−∞). Markov/Chebyshev via (8) finish both limits. The two simplified centers after (5) follow directly from F(h)∼1/h as h→∞ and continuity at finite h. This proves Theorem 2.

## 9. Prior and scope

The exact finite random-matrix density and PGF are Forrester–Ipsen §5 prior, and the rectangular reduction and Lyapunov spectrum have earlier Ipsen and Kieburg antecedents explicitly cited there. The gamma normalization and determinant expansion are a follow-on to our internally reviewed square theorem, not an independent breakthrough count for the square case. The genuinely broader candidate is the full arbitrary-array threshold functional, rare-defect variance/CLT, exact log all-real probability in that regime, and common-interior-width interpolation. The first moment identity (8) is a useful rewriting of prior determinant formulas. No new finite density or fixed-size all-real limit theorem is claimed.

Conventional indexed searches on rectangular Gaussian products real-eigenvalue Poisson threshold, induced Ginibre all-real logarithmic window, and targeted certXiv, Zenodo, Hexagon and itsdavis queries located Ipsen's rectangular Lyapunov paper and the original determinant literature, but no matching arbitrary-array threshold or aspect-ratio crossover. Exact internal repository search arXiv:1608.04097 returned no result. Independent direct WRS catalogue (approximately 12,447 works) returned zero for exact DOI/source arXiv:1608.04097, and four off-target results for rectangular Gaussian matrix products (Pascal-minor rigidity, Gaussian tours, vexillary fibers, Gaussian kernels); no matching threshold. Supplementary indexed alternate-catalog checks including EulerSolve, EvidencePress, aiXiv, MathDB and AI Proof Watch produced adjacent but not matching results, including an elliptic nonreal-pair count problem distinct from independent matrix products. The exact underlying mathematical candidate (25,866 UTF-8 bytes, SHA-256 80192e9719b6db2d5592d94648c0848a2f4c9963e22c5fc693702b195485d04e) received two independent internal mathematical PASS reviews, supplied as director-review.md (2,272 bytes, SHA-256 361e3af75e24d70bacd1aa7ad0443bcc1048f2df31a68573f8f68c033c120772) and independent-review.md (8,809 bytes, SHA-256 adfd888ba541947aeb794d6b877778fc92695df11313a77762c70adc7739d28c). This reviewed version changes only status prose and the primary-source explanation of the already-used real weight through its left-hand Mellin formula, clarifying an additional apparent typesetting discrepancy in Eq(5.6). No mathematical statement or subsequent argument changes. The audits are internal AI mathematical reviews, not peer review or formal verification. Priority remains provisional, with no external expert acceptance or formal proof. All claims are for actual finite real Gaussian rectangular products with nonnegative integer excess dimensions and endpoints N; no arbitrary non-Gaussian covariance or relaxation to noninteger induced parameters is asserted.
