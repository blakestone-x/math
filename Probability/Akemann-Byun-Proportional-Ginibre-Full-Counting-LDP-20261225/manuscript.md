# Full counting statistics of real eigenvalues in proportional-length real Ginibre products

## An exact all-tilt free energy, central limit theorem, and large-deviation principle

Reviewed second version, December 25, 2026. The exact mathematical manuscript (28699 UTF-8 bytes; SHA-256 f25036cbaaf50ecc0d1edf32d09a6201af690b5e66ec229e9bbdc8edbbd08d28) passed two independent internal mathematical cold audits; this version changes status and attribution prose only. Audit receipts: Akemann-Byun-Proportional-Ginibre-Full-Counting-Director-Independent-Cold-Audit-20261225.md and Akemann-Byun-Proportional-Ginibre-Full-Counting-Independent-Recovery4-Cold-Audit-20261225.md. The established finite Pfaffian determinants, the proportional-regime first and second moment limit, and the fixed-factor CLT are credited below. The result here concerns the genuinely proportional regime and both matrix-size parities; it is distinct from the earlier N log N all-real Poisson-window theorem. It does not claim a new theorem about all finite matrix eigenvalue distributions or a coupled hitting time. No independent human-expert acceptance, formal machine verification, or definitive priority certification claimed.

## 1. Source, model, and main theorem

G. Akemann and S.-S. Byun, *The product of m real N×N Ginibre matrices: real eigenvalues in the critical regime m=O(N)*, arXiv:2201.07668v1, https://arxiv.org/pdf/2201.07668, physical pp.2–5, study m=αN for fixed α>0 and even N. Their Theorems 1.1–1.2 prove the limiting mean and variance of the number of real eigenvalues; Corollary 1.3 gives its law of large numbers. Their Eq(1.12) expresses the variance through sums of squares of binned Gaussian masses. Their derivation is existing prior, not a new mean/variance result. N. J. Simm and collaborators prove Gaussian limits at fixed factor count; the proportional scaling is different.

Let N→∞, m=m_N be positive integers satisfying m/N→α∈(0,∞), and X_1,...,X_m independent N×N standard real Ginibre matrices (iid centered normal entries, variance one; positive rescalings do not change real/nonreal count). Let C_N count nonreal conjugate eigenvalue pairs of P=X_1...X_m, and K=floor(N/2), so R_N=N−2C_N is the number of real eigenvalues. For t∈(0,1] put β_t=√(α/t) and define the probability mass on Z

    b_r(t)=Φ((r+1/2)β_t)−Φ((r−1/2)β_t),     r∈Z,           (1)

where Φ is the standard Gaussian CDF. At t=0 set b_0(0)=1, b_r(0)=0 for r≠0. Its Fourier series is

    b(t,θ)=Σ_{r∈Z} b_r(t)e^{irθ},   θ∈[−π,π].                (2)

Write ⟨g⟩ for ∫_0^1 ∫_{−π}^{π} g(t,θ) dθ/(2π) dt. We will prove that b is continuous, real, 0<δ_α≤b≤1, b<1 for t>0 and θ≠0.

**Theorem.** Under m_N/N→α>0 along arbitrary N (even, odd, or mixed):

(a) For every real z≥0, with 0^0=1 at z=0,

    lim K^−1 log E z^{C_N} = ⟨log[z+(1−z)b]⟩.               (3)

In particular the all-real probability has exact leading exponential rate

    lim K^−1 log Pr(C_N=0) = ⟨log b⟩ ∈(−∞,0).               (4)

Here the endpoint z=0 is a separate determinant conclusion, not inferred by interchanging N→∞ and z↓0.

(b) With p(t,θ)=1−b(t,θ), every fixed-order cumulant satisfies

    lim K^−1 κ_q(C_N) = ⟨κ_q(Bernoulli(p))⟩,    q≥1.          (5)

Let v=⟨b(1−b)⟩>0. Then

    (C_N−E C_N)/√(K v) ⇒ N(0,1),                            (6)

and all fixed nonnegative integer moments converge to the corresponding Gaussian moments under this centered normalization. Equivalently (R_N−ER_N)/(2√(Kv)) has the same Gaussian limit. In (5) the finite count is not asserted to be an actual sum of independent Bernoulli variables.

(c) The laws of C_N/K obey an LDP at speed K, with good rate

    I(x)=sup_{s∈R}{s x−Λ(s)},   Λ(s)=⟨log(b+(1−b)e^s)⟩.    (7)

The rate is infinite outside [0,1], and also I(1)=∞. On (0,1) it is strictly convex and smooth, with unique zero at x=⟨1−b⟩; I(0)=−⟨log b⟩. The exact endpoint exponent (4) matches I(0). All-complex probability at even N is superexponentially small at speed K; we do not compute its faster speed. The LDP for R_N/N is the reflected rate I(1−x), since |R_N/N−(1−C_N/K)|≤1/N.

The first two cumulants agree with Akemann–Byun: ∫_0^1 b_0(t)dt=c(α) of their Eq(1.6), since b_0(t)=erf(√(α/(8t))). Also ⟨b²⟩=∫_0^1Σ_r b_r(t)^2dt=s(α) of their Eq(1.12), by Parseval. Thus ER_N/N→c(α) and Var R_N/ER_N→2−2s(α)/c(α), their established results. The contributions are all-order limits, full all-tilt count free energy, exact all-real exponent, LDP, and proportional-regime CLT, with no restriction to even N.

## 2. Exact finite determinant normalization (prior)

The count-generating determinant follows from P. J. Forrester and J. R. Ipsen, *Real eigenvalue statistics for products of asymmetric real Gaussian matrices*, arXiv:1608.04097, §3, Proposition 5 and the even/odd parity determinant formulas (3.19)–(3.21). We recall the normalized gamma probability representation to make the proof self-contained from that exact input.

For row j and ordinary column k define

    A_jk=Pr(Σ_{r=1}^m log G_{k,r} > Σ_{r=1}^m log G_{j−1/2,r}), (8)

where the gamma families in each comparison are independent, shape as indexed and rate one. For even N=2K, A is K×K. For odd N=2K+1, take K+1 rows, K ordinary columns and append a column of ones. Let T be the square upper triangular ones matrix of the corresponding size. Then

    E z^{C_N}=det[A+z(T−A)]=det[z I+(1−z)D],   D=T^−1 A.     (9)

For clarity, in the real skew moment block with monomials x^(2j−2), y^(2k−1), summing signs restricts to |y|>|x|, with absolute moments. Each underlying Gaussian factor transformed by g=λ²/2 yields independent gamma shapes j−1/2 and k. The monomial row/column scales are r_j=(2^(j−1/2)Γ(j−1/2))^m and c_k=(2^kΓ(k))^m. The prior odd skew polynomial of degree 2k−1 subtracts coefficient (2k−2)^m times degree 2k−3 (absent for k=1), which is c_k/c_(k−1). The real normalized skew columns are therefore A_jk−A_j,k−1 with A_j,0=0. The full normalized skew block is identity because r_j c_j equals its known skew norm (gamma duplication). The compulsory odd moment is r_j and normalizes to one. Summing ordinary columns successively turns the real block into A and the total block into T, triangular operation with determinant one. Weight complex pair block by z, obtaining (9), normalized by det T=1. This is the prior determinant, not an independence representation.

The inverse T^−1 has unit diagonal and superdiagonal −1. Since A decreases in j by gamma addition, D is entrywise nonnegative. Every column sum telescopes to A_1,k≤1 (odd last column sum one). Hence induced column norm ||D||_1≤1, ||I−D||_1≤2. These inequalities are uniform in m,N and do not rely on D being symmetric or having real spectrum.

For later comparison define a K×K matrix for both parities

    D̃_jk=A_jk−A_(j+1),k,    1≤j,k≤K.                         (10)

This simply uses (8) even at the extra row j=K+1. At odd N the top-left K×K block of D is D̃ and the last column is the unit vector e_(K+1), so the determinant in (9) equals det[zI+(1−z)D̃]. At even N, D=D̃+e_K w_N^T with w_N,k=A_(K+1),k. Thus only one explicit boundary row correction distinguishes parities. Keeping this correction is essential when proving (4).

## 3. Local Gaussian mass and uniform off-diagonal decay

For the model m/N→α the following two properties hold, with constants depending on α:
    
    D̃_jk ≤ C exp(−c|j−k|²)                              (11)

for all j,k and sufficiently large N, and for every fixed integer r,

    sup_{1≤j,j+r≤K} |D̃_j,j+r−b_r(2j/N)| →0.               (12)

We prove each rigorously, including the small j end.

For two gamma products with shapes a<b differing by gap δ=b−a, exponential tilting the signed log-ratio by −δ/2 gives the Chernoff bound

    Pr(Σ log G_b ≤ Σ log G_a)
    ≤ exp(−m[logΓ(b)+logΓ(a)−2logΓ((a+b)/2)]).            (13)

The bracket equals ∫_{−δ/2}^{δ/2}(δ/2−|u|)ψ_1((a+b)/2+u)du, with ψ_1 trigamma. Since ψ_1(y)≥1/y by its series compared with the integral, it is at least δ²/(4b). In the matrix entries of (8), b≤K+1/2, so m/b is bounded below away from zero throughout the proportional regime. Let T_jk=1{k≥j} also for the extra row and E_jk=A_jk−T_jk. Then |E_jk| is a wrong-order probability, bounded by exp(−c_1 (k−j+1/2)²). Formula (10) becomes D̃_jk=1{j=k}+E_jk−E_(j+1),k, proving (11). The same argument gives w_N,K−r≤C exp(−c r²) for all r≥0.

For j≥εN with ε>0 fixed and k=j+r, r fixed, the summands in (8) are iid log-gamma differences. Their signed mean is ψ(k)−ψ(j−1/2)=(r+1/2)/j+O_ε,r(N^−2); their variance is ψ_1(k)+ψ_1(j−1/2)=2/j+O_ε,r(N^−2). These expansions follow from ψ_1(x)=1/x+O(x^−2) and integration over a fixed shape increment. The standardized absolute centered third moments are uniformly bounded: the fourth central moment of log Gamma(x) is 3ψ_1(x)^2+ψ_3(x)=O(x^−2), using ψ_3(x)=6Σ_{l≥0}(x+l)^−4, and the variance is comparable to x^−1. The same bounds hold for the difference of two independent such variables by fourth moment expansion. Berry–Esseen therefore bounds the distribution-function error by O(m^−1/2), uniformly over j≥εN. The standardized signed mean of the m-sum is (r+1/2)√(m/(2j))+o(1). Consequently

    A_j,j+r = Φ((r+1/2)√(m/(2j))) + o(1),                (14)

uniformly in j≥εN, and A_(j+1),j+r uses r−1/2 in place of r+1/2, with unchanged limiting scale. Since m/N→α, subtracting proves (12) on this range.

On j<εN, the higher shape in either comparison is at most εN+|r|+1, and gap≥1/2, so (13) bounds both wrong-order probabilities by exp(−c_2/ε) for all large N (fixed r). Hence D̃_j,j+r differs from 1{r=0} by at most 2 exp(−c_2/ε). By Gaussian tails b_r(t) differs from the same indicator by at most C exp(−c_3/ε) on t≤2ε. First N→∞ then ε↓0 proves (12) uniformly on all rows. Finally (14) applied at j=K+1, k=K−r gives

    w_N,K−r → v_r:=Φ(−(r+1/2)√α)
                    =Σ_{l>r} b_l(1),  r=0,1,... .        (15)

The uniform Gaussian bounds give summable tails in (11), (15), not merely local convergence.

## 4. Strict positivity of the rounded-normal Fourier symbol

For every t>0, b_r(t) is the probability mass from integrating the density of N(0,t/α) on [r−1/2,r+1/2]. It is even in r and satisfies b_r(t)≤C exp(−c r²) uniformly in t∈[0,1]. To see this bound directly for |r|≥1, apply the Gaussian tail bound Pr(Z≥(|r|−1/2)√(α/t))≤exp(−α(|r|−1/2)²/(2t))≤exp(−α(|r|−1/2)²/2). At t=0 each mass converges to 1{r=0}. The summable bound gives continuity of b(t,θ) on the compact rectangle, real and even in θ, with b≤1 by total mass. Since b_r(t)>0 for every r at t>0, b(t,θ)<1 unless θ=0 modulo 2π.

The lower bound is not automatic for an arbitrary rounded density. Here Poisson summation for the convolution of a Gaussian of variance σ²=t/α and uniform density on [−1/2,1/2] gives

    b(t,θ)=Σ_{l∈Z} exp(−σ²(θ+2πl)²/2)
                              sinc((θ+2πl)/2),              (16)

where sinc(u)=sin(u)/u, sinc(0)=1. The Gaussian convolution and its transform are smooth with rapid decay, so ordinary Poisson summation applies. For 0<θ≤π, the l≥0 summands alternate signs starting positive, and magnitudes strictly decrease, since the sine magnitudes all equal sin(θ/2) and the Gaussian factor divided by |θ+2πl| decreases. The sequence l=−1,−2,... likewise alternates starting positive, with strictly decreasing magnitudes. Each sequence has positive sum by grouping adjacent pairs. At θ=0, b=1 by total mass. Evenness treats −π≤θ<0. Thus b(t,θ)>0 for all t>0, and the same holds at t=0 where b=1. Continuity on the compact rectangle gives some δ_α>0 with b≥δ_α uniformly. For later use all coefficients b_r(1) decay Gaussianly; the Fourier series for any positive affine symbol z+(1−z)b(1,θ) with z≥0 is positive and extends analytically to an annulus around the unit circle.

## 5. Slowly varying Toeplitz approximation and normalized traces

Write t_j=2j/N and B_N,jk=b_(k−j)(t_j). By (11), (12) and the uniform summable tail, ||D̃−B_N||_1+||D̃−B_N||_∞→0, where induced infinity norm is maximum absolute row sum. Indeed truncate |k−j|≤M, use uniform convergence on each of finitely many diagonals, and bound omitted tails independently in both norms, then let M→∞. It follows also that ||D̃−B_N||_2→0 in Euclidean operator norm by the standard bound ||M||_2≤sqrt(||M||_1||M||_∞). Since b_r=b_−r and functions t↦b_r(t) uniformly continuous on [0,1], the same truncation argument yields ||B_N−B_N^T||_2→0. Define the symmetric S_N=(B_N+B_N^T)/2; then ||D̃−S_N||_2→0.

The spectrum of S_N lies in [δ_α−o(1),1+o(1)]. We supply a localization argument to avoid any appeal to eigenvalue distribution of a nonsymmetric Toeplitz matrix. For arbitrarily small fixed η>0, choose a finite Lipschitz partition with real functions χ_l(t) satisfying Σ_l χ_l(t)^2=1 on [0,1], each supported inside interval of diameter ≤η. For example use a finite nonnegative tent-function cover and divide each tent by square root of the sum of squares. Choose τ_l in each support. Let B^(l) be the finite K×K Toeplitz matrix b_(k−j)(τ_l); its spectrum lies in [δ_α,1] because for any finitely supported vector x,

    x*B^(l)x = ∫_{−π}^{π} b(τ_l,θ)
                     |Σ_j x_j e^{ijθ}|² dθ/(2π),

and Parseval identifies ∫|...|²=||x||². Set M_N=Σ_l χ_l B^(l) χ_l, where χ_l denotes diagonal multiplication by χ_l(t_j). Its spectrum lies in [δ_α,1], by summing quadratic bounds and using Σ χ_l²=I.

We have limsup_N ||B_N−M_N||_2→0 as η↓0 (choosing partitions at each η). To check this, truncate to |r|≤M first. By Cauchy–Schwarz Σ_l |χ_l(t_j)χ_l(t_k)|≤1, so the tails of both matrices are bounded by the same summable Gaussian envelope. On fixed diagonals, replace χ_l(t_j)χ_l(t_k) by χ_l(t_j)^2 with uniform o_N(1) error since finite partition Lipschitz and |t_j−t_k|≤2M/N. For nonzero χ_l(t_j), |τ_l−t_j|≤η, so weighted b_r(τ_l) differs from b_r(t_j) by at most its modulus of continuity at η. First send N→∞, next η↓0, then M→∞, bounding row and column sums. Thus symmetric S_N is arbitrarily close in norm to M_N asymptotically, proving the spectral bounds.

For each fixed integer q≥1,

    lim K^−1 tr D̃^q = lim K^−1 tr S_N^q = ⟨b^q⟩.         (17)

Here all involved operator norms are bounded, so replacing matrices differing by o(1) in operator norm changes normalized trace of a fixed power by o(1), by telescoping the power difference and |tr M|≤K||M||_2. For B_N truncate at bandwidth M, with norm error tending to zero as M→∞; the same replacement works on finite powers. In the trace expansion of the banded matrix, each diagonal term sums over q offset steps r_1,...,r_q with |r_i|≤M, Σr_i=0, intermediate indices inside [1,K]. For all but O(qM) boundary rows, these are exactly all such sequences. On each fixed sequence the row parameters differ from t_j by O(qM/N), hence by uniform continuity summand equals Π b_(r_i)(t_j)+o(1) uniformly. Averaging j is a Riemann sum on [0,1]. Sum over finite offsets and then send M→∞ using absolute Gaussian summability. The resulting coefficient of frequency zero in b(t,θ)^q gives (17).

## 6. All tilts: the bulk determinant

Fix real z≥0 and let

    Q_N(z)=zI+(1−z)D̃,     Q_N^s(z)=zI+(1−z)S_N.

The symmetric approximants have spectrum in a compact subinterval of (0,∞) for large N. Indeed z+(1−z)b ranges over positive numbers if b∈[δ_α,1], with minimum ≥min(δ_α,1,z) for z>0 and ≥δ_α for z=0. More explicitly it is ≥z+(1−z)δ_α when z≤1 and ≥1 when z≥1; the o(1) spectral error does not change strict positivity. All matrices on the straight path Q_N^s(z)+u(Q_N(z)−Q_N^s(z)), 0≤u≤1, have positive definite symmetric part bounded below by constant c_(α,z)>0 for sufficiently large N, since perturbation norm tends to zero. Such real matrices are invertible with inverse norm≤1/c_(α,z), and their real determinants are positive by continuity from the symmetric positive matrix. The determinant derivative identity along that path then gives

    |log det Q_N(z)−log det Q_N^s(z)|
       ≤ K c_(α,z)^−1 ||Q_N(z)−Q_N^s(z)||_2 = o(K).      (18)

For symmetric S_N the eigenvalues stay in a bounded interval on which x↦log[z+(1−z)x] is continuous and real. Uniform polynomial approximation on such an interval, combined with trace limits (17), yields

    lim K^−1 log det Q_N(z)
          = ⟨log[z+(1−z)b]⟩.                            (19)

This argument is valid at z=0 too; no expansion of log about z=1 is used to extrapolate to arbitrarily small positive z.

## 7. The even boundary row correction does not destroy the limit

At odd N, (19) is already (3). At even N, by the determinant lemma and (9)–(10),

    E z^{C_N} = det Q_N(z) [1+(1−z) w_N^T Q_N(z)^−1 e_K]. (20)

A single positive or negative rank-one update need not preserve the leading determinant rate if its scalar factor approaches zero rapidly. We prove its strictly positive finite limit (including z=0).

Reverse finite row/column indices, regarding r=K−j as 0,1,...,K−1, and extend Q_N(z) by the identity on all remaining coordinates of ℓ²(N_0). Call this real operator \mathcal Q_N. It is uniformly bounded and its inverse norm bounded by the preceding positive-symmetric-part estimate and the identity on the complement. Let \mathcal B be the half-line Toeplitz operator with coefficients zδ_(rs)+(1−z)b_(r−s)(1),  r,s≥0. By (11), (12), for each fixed r,s the reversed finite entries converge to these coefficients, and uniform summable off-diagonal tails give strong operator convergence on each finitely supported vector. Uniform boundedness and density then imply strong convergence on all ℓ². \mathcal B is bounded invertible positive self-adjoint, by the Fourier quadratic form from §5 and positivity of its symbol. Therefore \mathcal Q_N^−1 e_0→\mathcal B^−1 e_0 in ℓ², using

    ||\mathcal Q_N^−1 e_0−\mathcal B^−1 e_0||
       ≤ C ||e_0−\mathcal Q_N \mathcal B^−1 e_0|| →0.

The reversed w_N padded by zeros converges in ℓ² to v=(v_r) from (15), by its uniform Gaussian tail. Thus the factor in brackets in (20) converges to

    g_z=1+(1−z) v^T \mathcal B^−1 e_0.                 (21)

We evaluate its sign without relying on positivity of inverse entries. Let a(θ)=z+(1−z)b(1,θ)>0. Its analytic Laurent series exists on an annulus wider than the unit circle by Gaussian coefficient decay. Since the symbol is strictly positive real on the circle, log a is a real analytic periodic function, hence has exponentially decaying Fourier coefficients ℓ_r. More concretely its nonvanishing on a narrower annulus follows by compact continuity, and its winding number zero on the circle ensures an analytic logarithm there; alternatively positive realness yields a local complex logarithm on a sufficiently narrow annulus with positive real part. Evenness and reality give ℓ_r real and ℓ_−r=ℓ_r. Define the analytic function

    f(w)=exp(ℓ_0/2 + Σ_{r≥1} ℓ_r w^r)

on a disk slightly larger than the closed unit disk, with real coefficients and no zeros. Then |f(e^{iθ})|²=a(θ), f(0)>0, f(1)>0. Both f and 1/f have absolutely summable Taylor coefficients. Define half-line Toeplitz operators with entries T(h)_(r,s)=h_(r−s), where h Fourier coefficients match Laurent convention. T(f) is lower triangular convolution and T(conjugate f) its transpose, both bounded invertible, inverses T(1/f), T(conjugate 1/f). Direct multiplication, or unilateral power series multiplication and absolute convergence, gives

    \mathcal B=T(conjugate f) T(f).

Indeed in that product the summation index j≥0 automatically satisfies j≥max(r,s), because the first factor's coefficients vanish at positive indices and the second at negative indices; hence it agrees with the full Fourier convolution for a. Consequently

    x:=\mathcal B^−1 e_0 = T(1/f)e_0/f(0)

(the upper-triangular inverse sends e_0 to e_0/f(0)). This vector has absolutely summable coordinates and

    Σ_{r≥0} x_r = 1/[f(0)f(1)]>0.                        (22)

By symmetry and total mass of b_r(1), column sums of \mathcal B equal 1−(1−z)v_r, because exactly b_l with l>r are missing. Sum the equality \mathcal Bx=e_0 over coordinates; exchange sums justified by x∈ℓ¹ and summable matrix coefficients. We get

    1=Σ_r x_r−(1−z) v^T x.

Combining (21)–(22), g_z=1/[f(0)f(1)]>0. Therefore the bracket of (20) converges to a positive number, its logarithm divided by K tends to zero, and (19) extends to actual even-N determinant at every z≥0. This argument is why no boundary-zero-rate loophole remains at z=0. For mixed parity sequences both subsequences have the same limit, proving (3). The integral at z=0 belongs to (−∞,0) by δ_α≤b and strict b<1 away from a null set, proving (4).

## 8. All cumulants and Gaussian fluctuations

For actual count pgf use (9) with H=I−D, so det(I+(z−1)H), ||H||_1≤2. On the fixed disk |z−1|<1/2 the analytic logarithm equals

    log E z^{C_N}=Σ_{q≥1} (−1)^{q+1}(z−1)^q tr H^q/q.    (23)

The series is locally uniformly absolutely convergent since |tr H^q|≤(K+1)2^q. For even N, D differs from D̃ by a rank-one matrix of uniformly bounded Euclidean norm by (15) (indeed ||e_K w_N^T||_2=||w_N||_2=O(1)). Both D and D̃ have bounded Euclidean norm by (11) and that fact. Telescoping powers shows trace difference O_q(1): each term is a rank-one matrix of bounded operator norm, hence trace bounded. At odd N the extra diagonal of D is one and H zero, with top-left H̃=I−D̃. Thus normalized traces for the actual count matrix satisfy

    lim K^−1 tr H^q = ⟨(1−b)^q⟩,    q≥1,               (24)

using binomial expansion and (17) (and the identity dimension discrepancy O(1)). Consequently K^−1 times (23) converges locally uniformly on |z−1|<1/2 to ⟨log(1+(z−1)(1−b))⟩. Substitution z=e^s on a fixed small complex s-disk and Cauchy's derivative formula yield (5), and bound every fixed-order cumulant by O_q(K).

For v=⟨b(1−b)⟩>0, the variance is Kv+o(K). An explicit characteristic-function proof of the CLT uses the analytic log expansion in s around zero. On a fixed sufficiently small disk the normalized log is bounded uniformly by (23), so the sum of Taylor terms beyond quadratic is O(K|s|^3) on a smaller disk, uniformly N. Put s=iu/√(Kv), subtract iu EC_N/√(Kv), and use the variance limit. The exponential converges to exp(−u²/2), establishing (6). All centered normalized cumulants of orders≥3 tend to zero and second tends to one, first exactly zero. The moment-cumulant polynomial identity then proves convergence of every fixed integer moment. For R_N, exact linear relation R_N=N−2C_N gives the indicated normal law and moments by symmetry.

This also independently recovers the proportional first and second moments of the original source; their exact formulas are credited as prior, not novelty.

## 9. Large-deviation principle and endpoints

By (3) with z=e^s, for every real s the normalized log moment generating functions converge to Λ(s) of (7). Here 0<b≤1 and 0<1−b<1 almost everywhere. Differentiating under the finite measure integral, justified uniformly on compact real s intervals by smooth bounded derivatives of a Bernoulli log-mgf, gives

    Λ'(s)=⟨p e^s/(b+p e^s)⟩,
    Λ''(s)=⟨b p e^s/(b+p e^s)^2⟩>0.

Dominated convergence gives Λ'(s)→0 as s→−∞ and →1 as s→+∞. The domain is all R, Λ finite differentiable there, and the variables C_N/K lie in compact [0,1], hence exponential tightness is automatic. The Gärtner–Ellis theorem (finite differentiable CGF on all R) supplies the full LDP with good rate Legendre transform (7). Equivalently its interior lower bound follows by exponential tilting and all interior x are exposed because Λ' ranges (0,1); the endpoint lower bounds for open sets follow by interior approximation (and infinite rate at x=1 requires no bound). Strict convexity and smoothness of I on (0,1) follow from Λ''>0 and inverse-function theorem, with unique minimum x=Λ'(0).

For x=0, I(0)=−lim_(s→−∞)Λ(s)=−⟨log b⟩ by dominated convergence using uniform b≥δ_α; matches exact all-real determinant. For x=1,

    I(1)=lim_(s→∞)(s−Λ(s))
         =−⟨log(1−b)⟩,

where monotone convergence applies to −log[p+b e^(−s)]≥0 for s≥0. The latter integral is infinite: using b_0(t) as mass in interval |Z|≤β_t/2,

    1−b(t,θ)=Σ_r b_r(t)[1−cos(rθ)]
              ≤2[1−b_0(t)]
              ≤4 exp(−α/(8t))

by Gaussian Chernoff, for t>0. Thus −log(1−b)≥α/(8t)−log4, whose t integral diverges. This proves I(1)=∞. Since C_N/K≤1, all-complex at even N means C_N/K=1, and the LDP closed-set upper bound gives superexponential decay at speed K. At odd N that count is impossible (at least one real eigenvalue), while the event C_N/K=1 likewise has superexponential upper bound. For x outside [0,1], bounded support implies infinite rate. The reflected result for R_N/N follows from deterministic O(1/N) difference.

## 10. Prior and scope

[1] G. Akemann and S.-S. Byun, *The product of m real N×N Ginibre matrices: real eigenvalues in the critical regime m=O(N)*, arXiv:2201.07668v1, https://arxiv.org/pdf/2201.07668 . Source directly checked physical pp.2–5: exact proportional even-N first/second moment theorem and LLN, binned Gaussian mass-square Eq(1.12), no assertion here that these prior formulas are new. Our analytic trace and boundary-symbol reasoning extends count statistics beyond those two moments, in the same critical regime.

[2] P. J. Forrester and J. R. Ipsen, *Real eigenvalue statistics for products of asymmetric real Gaussian matrices*, Linear Algebra Appl. 510 (2016), DOI10.1016/j.laa.2016.08.015, arXiv:1608.04097. Exact finite both-parity generating determinants/skew polynomials; normalization §2 above, previously used by the independent square and rectangular supercritical threshold analyses. No new finite determinant claimed.

[3] W. FitzGerald and N. J. Simm, *Fluctuations and correlations for products of real asymmetric random matrices*, arXiv:2109.00322. Gaussian global and mesoscopic fluctuations for fixed factor count; our regime m/N→α>0 differs. 

[4] P. J. Forrester, *Probability of all eigenvalues real for products of standard Gaussian matrices*, arXiv:1309.7736v2, fixed factor count large-N exponential rate at speed N², and fixed-size many-factor all-real convergence. Neither limit is the proportional regime speed N considered here.

[5] The separate internally reviewed square/rectangular supercritical rare-defect threshold papers concern m/N→∞, in particular m∼8N log N, Poisson windows and arbitrary rectangular arrays. The present proportional theorem neither reproduces nor asserts a uniform α→∞ or α→0 theorem. We used the same exact count-matrix normalization, credited as a common prior/complement.

Traditional Fourier inversion/Poisson summation, Berry–Esseen, elementary finite Toeplitz quadratic forms, scalar factorization of a strictly positive analytic symbol and Gärtner–Ellis are established tools; the contribution is their application to the full finite product count determinant, including rigorous slowly varying spectral approximation and nonvanishing even boundary factor.

Direct conventional exact queries “Akemann Byun critical regime central limit theorem real eigenvalues products Ginibre”, “real Ginibre products critical number factors real eigenvalue count large deviation generating function”, and real-rootedness/independent Bernoulli variants returned the original mean/variance work, fixed-m CLT and separate elliptic/spherical ensemble deviations. Adjacent elliptic large deviations are arXiv:2511.09191 and almost-all-real weak asymmetry arXiv:2503.18310, different ensembles. Independent direct WRS catalogue (12,447 works) returned zero for 2201.07668 and real Ginibre eigenvalue count cumulants; author names one off-target result. Independent internal GitHub search on exact 2201.07668 and “Akemann Byun proportional” returned zero. These are provisional screens, not exhaustive priority certification. Two independent internal mathematical cold audits passed the exact first source; no independent human-expert acceptance or Lean verification claimed.

The manuscript proves full limiting counting statistics at proportional factor count for square standard real Ginibre matrices and both parities, but no arbitrary rectangular extension in this regime, no non-Gaussian universality, exact finite independent-Bernoulli representation, local limit theorem, or faster speed of extreme all-complex event.
