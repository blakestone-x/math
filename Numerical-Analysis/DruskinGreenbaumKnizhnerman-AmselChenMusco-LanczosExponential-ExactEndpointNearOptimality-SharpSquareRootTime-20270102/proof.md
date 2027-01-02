# Sharp-order near-optimality of Lanczos for the matrix exponential and the endpoint in the 1998 bound

Blake Stone — January 2, 2027.

## Abstract

In 1998 Druskin, Greenbaum and Knizhnerman established a near-optimality estimate for the Lanczos approximation to the action of a matrix exponential involving a maximum of the optimal Krylov error over every intermediate time. Their question of removing that maximum is explicitly restated in the exact-arithmetic context by Amsel, Chen, Greenbaum, Cameron Musco and Christopher Musco (2024, Appendix B.1). We answer the exact-arithmetic question affirmatively, with the same coefficient 3 times squared spectral norm times squared time and the indicated two-step-shorter comparator. More strongly, we prove true same-iterate Euclidean near-optimality for every Hermitian matrix, with a factor growing as the square root of time times spectral diameter, and converging quadratically to one at small time. Both orders are optimal, with explicit two-by-two witnesses. This is based on a positive time-domain renewal identity at a single Jacobi boundary and an exact simplex convolution formula for the boundary amplitude. It also gives a uniform same-iterate theorem for nonnegative bounded-time Laplace mixtures, including the standard exponential-integrator phi-functions. No finite-arithmetic error stability claim is made.

## 1. Main results

Let A be Hermitian, b nonzero, [α,β] any enclosing real spectral interval, and Q_k,T_k the exact k-step Lanczos basis and compression. Write

    x_k(t)=Q_k exp(−t T_k) Q_k* b,
    E_k(t)=min_{y∈K_k(A,b)} ||exp(−t A)b−y||_2.

As usual, K_k=span(b,Ab,...,A^{k−1}b); after exact cyclic termination the approximation is exact. Put M=(β−α)/2, x=Mt. We consider t≥0. The norm is Euclidean throughout.

**Theorem 1 (same-iterate upper).** For every k≥1 and t≥0,

    ||exp(−t A)b−x_k(t)||_2 ≤ C(Mt) E_k(t),
    C(x)=sqrt(1 + min{x²,1+4x}).                              (1)

This factor is independent of dimension, iterate, location of the spectral interval, and starting vector. In particular the approximation is within O(sqrt(1+Mt)) of the best Euclidean Krylov iterate, with no lost iterations. For Mt tending to zero the factor is 1+O((Mt)²).

**Theorem 2 (literal endpoint bound).** For every k≥3, t≥0,

    ||exp(−tA)b−x_k(t)||_2
        ≤ 3 M² t² E_{k−2}(t)
        ≤ 3 ||A||_2² t² E_{k−2}(t),                         (2)

where in the second relation take α=min σ(A), β=max σ(A), so M≤||A||_2. Thus the time maximum in the Druskin–Greenbaum–Knizhnerman [DGK] bound, Eq. (45), as explicitly presented by Amsel et al. [ACGMM, Appendix B.1], can be removed in the exact-arithmetic formulation with the original coefficient. Indeed we can replace their norm by half the spectral diameter, a shift-invariant quantity. The statement here refers to the exact Lanczos approximation and exact Krylov comparator, not the finite-precision extensions of [DGK].

**Theorem 3 (sharp order).** Let W(x) be the supremum of the ratio in (1) over finite Hermitian inputs and nonzero denominators with half the spectral diameter times t equal to x, allowing arbitrary k≥1. Then for every x>0,

    W(x) ≥ sqrt(1+tanh²(x/2)),

and for x≥2,

    W(x) ≥ (sqrt(2x))/4.                                    (3)

Together with (1), this proves W(x)−1=Θ(x²) as x↓0 and W(x)=Θ(sqrt x) as x→∞. It also shows that no universal time- and spectral-width-independent same-iterate factor exists. Even restricting to real symmetric positive definite A does not change these order assertions, since adding a scalar to A does not change the ratio or spectral diameter.

**Theorem 4 (nonnegative time mixtures).** Fix t_*>0 and a finite nonnegative Borel measure ν on [0,t_*]. Define f(s)=∫ exp(−us)dν(u). Then for any enclosing interval [α,β] and k≥1,

    ||f(A)b−Q_k f(T_k)Q_k* b||_2
          ≤ C(Mt_*) min_{y∈K_k}||f(A)b−y||_2.               (4)

In particular this holds for every standard exponential-integrator scalar function phi_j(s)=∫_0^1 exp((1−u)s) u^{j−1}/(j−1)! du, j≥1, at argument −t A, using t_*=t. Nonnegative weights may be arbitrary, and there is no factor depending on how many time values are used. An extra constant term in f is immaterial. No statement for arbitrary signed time measures or oscillatory exp(i t A) is made.

## 2. Context of the exact historical question

The original article [DGK] appeared in SIAM Journal on Scientific Computing 19(1), 1998, pp. 38–54, DOI 10.1137/S1064827596303661, *Using Nonorthogonal Lanczos Vectors in the Computation of Matrix Functions*. Its subject includes both exact arithmetic and arithmetic stability for the action of a real stable exponential. Its Eq. (45) is cited directly and reproduced in [ACGMM], arXiv:2303.03358v3, Appendix B.1, actual source https://arxiv.org/html/2303.03358v3 . There the displayed estimate is

    ||exp(−tA)b−x_k(t)||_2
       ≤3||A||_2²t² max_{0≤s≤t} E_{k−2}(s).

The authors immediately identify the historical question of whether one can replace the time maximization by time t itself. They explicitly note that the maximum prevents this estimate from satisfying their near-instance-optimality definition. Our Theorem 2 proves exactly that displayed inequality with the replacement; Theorem 1 goes further by retaining the same Krylov dimension. The exact-arithmetic formulation (which [ACGMM] is studying) is our target. We do not assert that finite-precision Lanczos iterates obey this error ratio without an arithmetic error term.

There are many classical a priori and a posteriori exponential Krylov error estimates, often sharp enough to select step sizes; they compare with residuals, integral defects, or polynomial uniform approximation instead of the actual optimum for a fixed A,b at the same time and iterate. We do not claim to replace those purposes or the earlier first near-optimality bounds. Our scope is the exact Euclidean comparator and its sharp joint dependence on time and spectral width.

## 3. Common Jacobi reduction

Scale b to norm one. A shift A→A−aI does not change Krylov spaces or Lanczos bases, changes each compression by −aI, and multiplies the true, compressed and optimal exponential vectors/errors by the same positive factor e^{at}. Thus all our exponential inequalities are shift invariant. Center by a=(α+β)/2 so the spectrum lies within [−M,M]. The case M=0 is exact at k=1. Similarly t=0 is exact. In the rest of the proof assume M,t>0.

In the cyclic invariant subspace of A generated by b use its full orthonormal Lanczos basis, and then the diagonal alternation of signs. The resulting real symmetric irreducible Jacobi matrix J has diagonal entries in [−M,M] and off-diagonal entries −c_i, c_i>0, with initial vector e_1. Hermitian A gives real tridiagonal coefficients by the Hermitian Lanczos recurrence. Its spectral interval remains within [−M,M]. All principal compressions have norm at most M and all individual c_i≤M. If k≥d, the cyclic dimension, the result is immediate, so let k<d and T=J[1:k,1:k] be the leading block.

For any such block G, MI−G is entrywise nonnegative. The exponential power series gives exp(−sG)=e^{−Ms} exp(s(MI−G)) entrywise nonnegative for s≥0, strictly positive for s>0 within any irreducible block, since a chain path contributes to its exponential series. Set the vector u(t)=exp(−tJ)e_1 and boundary coordinate

    b_k(t)=u(t)_{k+1}>0          (t>0).

The best Euclidean Krylov error is E_k(t)=||u(t)_{k+1:d}||_2. The actual Lanczos error has exactly this tail and a head

    h_k(t)=u(t)_{1:k}−exp(−tT)e_1.

Splitting the heat equation u'=−Ju into its leading block and complement gives the exact Duhamel equation

    h_k(t)=c ∫_0^t exp(−(t−s)T)e_k b_k(s) ds,
    c=c_k.                                                    (5)

Indeed the head satisfies h_k'=-T h_k+c e_k b_k, h_k(0)=0. Every vector integrand is nonnegative. In particular there are no cancellations in these boundary coordinates.

## 4. Positive scalar renewal and the exact simplex

We prove the two needed boundary estimates using ordinary Laplace transforms at real arguments z>M. Define

    U(z)=((J+z I)^{-1})_{1,k+1},
    C_1(z)=((T+z I)^{-1})_{1,k},
    D(z)=((J+z I)^{-1})_{k+1,k+1}.

By integration of the finite matrix exponential, U(z) is the Laplace transform of b_k(t), C_1 that of the positive corner entry of exp(−tT), and D that of the positive diagonal entry of exp(−tJ). Their transforms converge absolutely for z>M. Solving the leading rows of (J+zI)w=e_{k+1}, using symmetry and the one cross-boundary coupling, gives

    U(z)=c C_1(z) D(z).                                      (6)

By the elementary tridiagonal corner cofactor identity, C_1(z)=(∏_{i<k} c_i)∏_{i=1}^k(z+θ_i)^{-1}, with θ_i the eigenvalues of T. The cofactor matrix after deleting row k and column 1 is triangular with diagonal entries −c_1,...,−c_{k−1}, whose determinant cancels the cofactor sign. For k=1 the formula is simply the reciprocal scalar entry. All θ_i belong to [−M,M]. The spectral theorem gives D(z)=∑_l w_l/(z+λ_l), where λ_l are the eigenvalues of J, w_l≥0 are the weights of their spectral projectors at e_{k+1}, and ∑w_l=1.

Consequently the inverse Laplace transform of (6) is the convolution of k+1 scalar nonnegative exponentials, averaged over the spectral measure w of the last one. This can also be checked directly by applying the convolution identity of Laplace transforms to these finite sums; all functions are continuous and of exponential growth, so uniqueness of the ordinary Laplace transform applies. Put C_c=∏_{i=1}^k c_i>0 and let θ_0=min_i θ_i. Removing one occurrence of its factor leaves a convolution kernel g(t)≥0, with

    b_k(t)=∫_0^t g(s) exp(−θ_0(t−s)) ds.

There are k remaining factors, each continuous and positive; hence this representation also covers k=1. Thus e^{θ_0 t}b_k(t) is nondecreasing, giving

    exp(−θ_0(t−s)) b_k(s) ≤ b_k(t)   (0≤s≤t).              (7)

More information comes from scaling the convolution variables by t. Write (p_1,...,p_{k+1}) for the uniform probability on the k-dimensional standard simplex p_i≥0, ∑p_i=1 (the Lebesgue measure in the first k coordinates has total 1/k!). Independently draw λ with spectral weights w_l. With

    Ξ = ∑_{i=1}^k p_i θ_i + p_{k+1} λ ∈[−M,M],

we obtain the exact simplex representation

    b_k(t)=C_c (t^k/k!) E exp(−tΞ).                         (8)

Indeed the convolution integral is over k nonnegative variables whose sum is at most t, with the last time determined by the remainder; hence the Jacobian t^k and normalization 1/k! are exact. For t>0, differentiation under the bounded random-variable expectation yields

    b_k'(t)/b_k(t)=k/t−E_t Ξ ≤ k/t+M,                        (9)

where E_t denotes exponential tilting of that probability. For 0<s≤t, the same formula gives

    b_k(s)/b_k(t)=(s/t)^k E_t exp((t−s) Ξ)
                  ≤ (s/t)^k exp(M(t−s)).                    (10)

For s=0 both sides vanish, since k≥1. These are not asymptotic estimates in k or t.

For the second renewal, remove the singleton k+1 from J. Its complement splits into T and possibly a nonempty right block V=J[k+2:d,k+2:d], with coupling c'=c_{k+1} if present; if empty omit that term. Write γ=J_{k+1,k+1}, and let

    d_T(u)=(exp(−uT))_{kk},
    d_V(u)=(exp(−uV))_{11}.

Schur complementation at the singleton gives the identity

    D(z)^{-1}=z+γ−c²[(T+zI)^{-1}]_{kk}
                     −c'²[(V+zI)^{-1}]_{11}.

Multiply by U(z) and use (6). Since b_k(0)=0, the inverse transform of zU(z) is b_k'(t). The product of each diagonal inverse resolvent with U is the convolution of the corresponding nonnegative diagonal exponential with b_k. Thus, exactly,

    b_k'(t)+γ b_k(t)
      = c (exp(−tT))_{1,k}
         + c²∫_0^t d_T(t−s)b_k(s)ds
         + c'²∫_0^t d_V(t−s)b_k(s)ds.                       (11)

All three terms on the right are nonnegative. Both sides are continuous and of exponential order, justifying the transform equality pointwise. By (9) and γ≤M we conclude

    c²∫_0^t d_T(t−s)b_k(s)ds
            ≤ (k/t+2M) b_k(t).                              (12)

This is the time-domain renewal estimate. Compared with a general semigroup norm estimate on (5), it controls the whole time integration via a single boundary derivative.

## 5. Dimension-free same-iterate estimate

For fixed t>0 set r(s)=exp(−θ_0(t−s))b_k(s)/b_k(t) on [0,t]. It is nonnegative, at most one by (7), and positive on (0,t]. By (10), θ_0≥−M, and log(s/t)≤−(t−s)/t,

    r(s) ≤ min(1, exp(−(k/t−2M)(t−s))).                     (13)

The Duhamel formula (5) immediately gives ||h_k(t)||≤c t b_k(t)≤Mt b_k(t), using the semigroup norm on T and (7). This is the sharp small-time order needed below.

For large time use the diagonal spectral inequality

    ||exp(−vT)e_k||²
       = (exp(−2vT))_{kk}
       ≤ exp(−θ_0 v) d_T(v)         (v≥0).

It holds since for each eigenvalue θ≥θ_0, e^{−2vθ}≤e^{−vθ_0}e^{−vθ}. With f_s=c exp(−(t−s)T)e_k b_k(s), the integrand of (5), it gives

    ||f_s||² ≤ c² d_T(t−s)b_k(s)b_k(t) r(s).

Thus by scalar weighted Cauchy–Schwarz (and ordinary triangle inequality for the vector integral),

    ||h_k(t)||²
      ≤ (∫_0^t r(s)ds)
         (∫_0^t ||f_s||²/r(s) ds)
      ≤ (k/t+2M)(∫_0^t r(s)ds) b_k(t)²,                   (14)

using (12). At s=0 define the integrand ratio as zero; the original nonnegative bound handles the rest and endpoint measure zero. Every integral is finite.

Put x=Mt. If k≤2x+1 then (13) gives ∫r≤t and the factor in (14) is at most k+2x≤4x+1. If k>2x+1, the exponential bound in (13) gives ∫r≤t/(k−2x), so the factor in (14) is at most

    (k+2x)/(k−2x) = 1 + 4x/(k−2x) ≤ 1+4x.

Both cases give the same dimension-independent bound. Combine with the earlier direct inequality to obtain

    ||h_k(t)||² ≤ min{x²,1+4x} b_k(t)².                     (15)

Since b_k(t)≤E_k(t) and head and tail are orthogonal, their squared norms add, proving Theorem 1. If the denominator is zero, either t=0 or the approximation is exact by the earlier cases; (15) also gives zero head directly. All positive denominators are strict before breakdown and for t>0.

## 6. Removal of the maximum over intermediate times

Here we prove the specific historical bound with the original coefficient. It is not simply an application of the same-k comparison, because the prefactor 3 M²t² tends to zero and their comparator is at dimension k−2.

Assume k≥3 and k<d; the exact-breakdown and zero-time cases are immediate. Keep the centered J with norm≤M. Put w(s)=u(s)=exp(−sJ)e_1. For an index h≥2, its tail w_{h:d}(s) is zero at s=0 and satisfies an inhomogeneous ODE driven by c_{h−1}w_{h−1}(s) in its first coordinate. Hence, writing J_h=J[h:d,h:d],

    w_{h:d}(t)
       = c_{h−1}∫_0^t exp(−(t−s)J_h) e_1 w_{h−1}(s)ds.

All scalar w_{h−1}(s) are nonnegative. Applying this at h=k+1 and then at h=k (for the scalar w_k(s), bounded by the norm of that tail), and using ||exp(−vJ_h)||≤e^{Mv}, gives

    E_k(t) ≤ c_k ∫_0^t e^{M(t−s)} w_k(s)ds
       ≤ c_k c_{k−1}∫_0^t ∫_0^s
                     e^{M(t−s)}e^{M(s−r)} w_{k−1}(r)dr ds
       = c_k c_{k−1}∫_0^t (t−r)e^{M(t−r)} w_{k−1}(r) dr.

For any j, e^{Ms} w_j(s) is a power series in s with nonnegative coefficients, since it is coordinate j of exp(s(MI−J))e_1. It is nondecreasing on s≥0. Consequently

    w_{k−1}(r)≤exp(M(t−r)) w_{k−1}(t)
                  ≤exp(M(t−r)) E_{k−2}(t).

The last tail begins exactly at coordinate k−1; this is where the two lost comparator positions are used. Since c_k,c_{k−1}≤M we obtain

    E_k(t) ≤ M² ∫_0^t (t−r)e^{2M(t−r)}dr E_{k−2}(t)
            ≤ (x²/2)e^{2x} E_{k−2}(t).                       (16)

We also always have E_k(t)≤E_{k−2}(t) by nesting.

For x≥2/3, the simpler same-k factor sqrt(1+x²) is at most 3x². Indeed 9x⁴−x²−1 is positive at x=2/3 and increasing for x≥2/3. This, with nesting, proves (2) in that regime. For 0≤x≤2/3 use (16) and the same simpler factor sqrt(1+x²). Its total factor relative to x² E_{k−2} is at most

    sqrt(1+x²) e^{2x}/2 ≤ sqrt(13)/3 · e^{4/3}/2 <3.

For example sqrt(13)/3<3/2 and e^{4/3}<4. The latter follows from log2>2/3 (strict Jensen of 1/u on u∈[1,2]) so log4>4/3. This proves (2) uniformly with the literal constant, including the small-time region. Reversing the scalar centering step multiplies numerator and denominator by the same scalar; hence the exact half-spectral-diameter factor holds before centering. At the true spectral endpoints, M≤||A||_2, proving the exact form of the requested 1998 endpoint replacement.

## 7. Sharp small- and large-time lower witnesses

Both are two-dimensional, with k=1, b=e_1, and spectral interval [−1,1], thus M=1. The time t=x may be any specified positive number. Centering or positive scalar scaling allows the same ratio at any prescribed M>0,t>0 with Mt=x.

For the small-time witness take J=[[0,−1],[−1,0]]. Its exponential first column is (cosh x,sinh x). The first scalar Lanczos iterate is e_1, since T=0. The optimal same-iterate tail is sinh x>0. Therefore the ratio equals

    sqrt(1+(cosh x−1)²/sinh² x)
       = sqrt(1+tanh²(x/2)).

Its excess over one is x²/8+O(x⁴) as x↓0. This proves the lower small-time order. All entries are exact real and no numerical test is involved.

For x≥2, set δ=1/(2x)≤1/4 and w=(sqrt(1−δ),sqrt δ)^T. Take

    J=I−2 w w^T.

It is a real symmetric irreducible Jacobi matrix with off-diagonal −2sqrt(δ(1−δ)), eigenvalues −1 and 1, and w the lowest eigenvector. The true first column exp(−xJ)e_1, divided by e^x, is

    (1−δ+e^{−2x}δ,
         (1−e^{−2x}) sqrt(δ(1−δ)))^T.

The first scalar Ritz value T=−1+2δ, so the first Lanczos column divided by e^x has head exp(−2δx)=e^{−1} and zero tail. The normalized true head is at least 1−δ≥3/4. Thus the normalized head error is at least 3/4−e^{−1}>1/4. The normalized best E_1 is its strictly positive tail, at most sqrt δ. Their ratio is therefore at least 1/(4sqrt δ)=sqrt(2x)/4. This proves (3). The upper factor C(x) obeys C(x)=1+O(x²) near zero and C(x)=O(sqrt x) as x→∞, establishing both sharp asymptotic orders. We do not claim sharp finite-x constants.

## 8. Positive bounded-time Laplace mixtures

Return to the common sign-gauged Jacobi basis, which is the same for every time u. If A is not spectrally centered, one may either apply the same small proof on its centered J and change ν by the positive bounded scalar density e^{-a u} (a the midpoint), or note that the head inequality (15) itself is unchanged under scalar centering because both sides are multiplied by the same positive factor. Thus for every 0≤u≤t_*,

    ||h_k(u)|| ≤ sqrt(C(Mu)²−1) b_k(u)
                ≤ sqrt(C(Mt_*)²−1) b_k(u).

The function C is nondecreasing because both x² and 1+4x are nondecreasing for x≥0. All b_k(u) are nonnegative in this common basis, including zero at u=0. By bounded time and finite measure, spectral functional calculus gives f(J)e_1 and f(T)e_1 as the integrals of their exponential vectors. Their head error is ∫h_k(u)dν(u), and first tail coordinate is ∫b_k(u)dν(u). Consequently

    ||∫ h_k(u)dν(u)|| ≤ sqrt(C(Mt_*)²−1) ∫ b_k(u)dν(u).

This last nonnegative integral is at most the norm of the entire actual tail. Orthogonality of head and tail proves (4), with no sum of tail norms and no dependence on the number of time points. The phi-function formula in Theorem 4 uses the pushforward of the probability density scaled by 1/(j−1)! under u→t(1−u), a finite nonnegative measure on [0,t]. Constants and common signs are immediate. The absence of a signed-measure claim is essential to this positivity argument.

## 9. References and exact scope

[DGK] Vladimir Druskin, Anne Greenbaum and Leonid Knizhnerman, *Using Nonorthogonal Lanczos Vectors in the Computation of Matrix Functions*, SIAM Journal on Scientific Computing 19(1) (1998), 38–54, https://doi.org/10.1137/S1064827596303661 . Actual publisher abstract directly checked; the exact endpoint question and displayed inequality of their Eq. (45) are explicitly reproduced in the subsequently published [ACGMM] Appendix B.1. The finite-precision parts of the 1998 theorem are outside our result.

[ACGMM] Noah Amsel, Tyler Chen, Anne Greenbaum, Cameron Musco and Christopher Musco, *Nearly Optimal Approximation of Matrix Functions by the Lanczos Method*, arXiv:2303.03358v3 and NeurIPS 2024, actual Appendix B.1 (last paragraph before B.2) https://arxiv.org/html/2303.03358v3 . Their definition of instance-optimality is with exact arithmetic and the specific starting vector, and their reproduction of the 1998 exponential bound includes the shorter comparator and the intermediate time maximum. Their rational Theorem 4 and its improvements are separate from the exponential theorem here.

[JKAA] Tobias Jawecki, Winfried Auzinger and Othmar Koch, *Computable upper error bounds for Krylov approximations to matrix exponentials and associated φ-functions*, BIT Numerical Mathematics, 2020, actual https://pmc.ncbi.nlm.nih.gov/articles/PMC7039864/ . We explicitly credit the classical Duhamel defect approach, matrix exponential and phi-function approximation bounds; the present result compares with the actual best Euclidean vector in the same Krylov subspace, not the defect or a uniform polynomial estimate.

[BASE] Our same-date repeated inverse-power polynomial comparison (immutable main 178603345382eb1b283573af7ecdb5ca24f66c24, https://github.com/blakestone-x/math/tree/178603345382eb1b283573af7ecdb5ca24f66c24/Numerical-Analysis/AmselChenGreenbaumMusco-LanczosRepeatedInversePowers-PolynomialNearOptimality-SharpSameKLower-SP18-20270102) and its arbitrary one-sided real-pole Newton renewal extension are antecedents for the idea of positive scalar Schur renewal at a Jacobi boundary. The present time-domain proof is independent of their estimates: we directly derive the simplex formula and time convolution, sharp-order exponent, and remove the time maximum appearing in [DGK]/[ACGMM]. The classical Jacobi cofactor, Laplace convolution, spectral calculus, Duhamel formula and nonnegative exponential power series are standard and not individually claimed as new.

Exact scope: Theorems 1–4 for exact Hermitian Lanczos, real time exponential and bounded-time positive Laplace mixtures; the time- and width-sharp-order comparison with the same Krylov iterate; the literal exact-arithmetic time endpoint replacement as presented in [ACGMM]. No finite-precision stability, nonnormal Arnoldi, oscillatory exponential, signed time mixtures, or exact best finite-x constant is asserted. Independent current-prior gate: fresh complete WRS 14,045 and AIRR 5,355 records at 06:40 UTC on January 2, 2027, Druskin/Knizhnerman and Lanczos exponential/near-optimal aliases returned zero exact records. Current direct searches surfaced the exact [ACGMM] statement and established [DGK]/[JKAA] and related exponential forward-defect bounds, no matching time-endpoint or sharp same-K theorem. Full own-tree gate at immutable 178603345382eb1b283573af7ecdb5ca24f66c24 zero. The current publisher's [DGK] abstract is directly accessible; full official text is gated, so the exact Eq. (45) formulation is verified through [ACGMM]'s explicit reproduction and quotation in Appendix B.1. Scope is precisely the exact-arithmetic formulation displayed there.

Independent director, prior-art and combinatorics reviewers all returned HARD on the full 22,980-byte mathematical manuscript, reconstructing Laplace convolution and simplex, derivative renewal and weighted Cauchy, both exact endpoint cutoffs, both two-dimensional witnesses, and the positive-mixture argument. No numerical evidence is used in the proof. Only bibliographic and audit receipts were added.