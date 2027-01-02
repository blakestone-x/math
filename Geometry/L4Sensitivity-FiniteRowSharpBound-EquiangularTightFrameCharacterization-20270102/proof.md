# Finite-row fourth-sensitivity bounds over R and C: equiangular frames and SIC-POVM equivalence

This companion applies the preceding sharp real L4 total-sensitivity theorem and its rank-sensitive equality case, and extends the full sharp sensitivity and equality result to complex matrices and measures. In real and complex spaces the exact finite-row bound is attained precisely by equiangular tight frames in the indicated size range. At n² complex rows, attainment of the universal sharp sensitivity coefficient is equivalent to existence of a SIC-POVM in dimension n. This is an exact optimization reformulation, not a proof of SIC-POVM existence or a new existence/classification result for equiangular frames or projective designs.

Let M be an m×n real matrix of full column rank n≥2 with no zero rows, and write its row vectors x_i. Thus m≥n. Its total fourth-power row sensitivity is

`S_4(M)=Σ_{i=1}^m sup_{v≠0} |x_i·v|⁴ / Σ_{j=1}^m |x_j·v|⁴.`

Set N=n(n+1)/2, the dimension of the real symmetric n×n matrices, and d_0=N−1. Define D=min(m−1,d_0).

**Theorem.**

`S_4(M) ≤ n²D/[D+(n−1)²].`                              (1)

For n≤m≤N, the following are equivalent:

(i) Equality holds in (1).

(ii) After an invertible common linear transformation of all the rows, and a common rescaling, the rows form a unit real equiangular tight frame with m vectors in R^n. Precisely, their normalized directions u_i satisfy

`Σ_i u_i u_iᵀ=(m/n)I,quad |u_i·u_j|²=(m−n)/[n(m−1)]quad(i≠j).`   (2)

Equivalently, in L4 Lewis position their angular weights are all 1/m and the unit directions form that frame. Thus (1) has its exact finite-size coefficient attained precisely in the indicated equiangular-frame cases.

In particular, at the maximal possible real projective line count m=N, the universal coefficient n(n+2)/3 is attainable with N nonzero rows if and only if there is a real equiangular tight frame of N projective lines in dimension n, i.e. an equiangular configuration attaining the classical Gerzon absolute bound. No claim is made as to which dimensions admit such a configuration.

For m>N, equality in the universal bound is exactly the parent theorem's weighted projective fourth-moment design condition. In every m≤N for which no m-vector real equiangular tight frame exists, the supremum of S_4 over all real full-rank m×n matrices is strictly smaller than the coefficient in (1). This follows by compactness below; no explicit gap is asserted.

## 1. Proof of the real finite-row result

Apply the already proved rank-sensitive L4 theorem to μ=Σ_i δ_{x_i}. In an L4 Lewis position, let the nonzero transformed rows have angular directions u_i∈S^{n−1} and fourth-power angular weights w_i>0 normalized by Σ_i w_i=1. They satisfy

`Σ_i w_i u_i u_iᵀ=I/n.`

Such a position exists by the determinant-one minimization in the parent proof; sensitivity is invariant under an invertible common linear transformation and overall scaling of rows. In this normalization, equal weights precisely mean equal Euclidean lengths of the transformed rows, since w_i is proportional to the fourth power of the row length.

Let ℋ be the real traceless symmetric matrices with Frobenius norm. Its dimension is d_0. Set

`U_i=u_i u_iᵀ−I/n,quad T=Σ_i w_i U_i⊗U_i,quad d=rank T.`

We have Σ_i w_i U_i=0 and ‖U_i‖²=(n−1)/n. Hence d≤min(m−1,d_0)=D; also d≥n−1 by the parent theorem's leverage lower inequality. The parent theorem gives

`S_4(M) ≤ n²d/[d+(n−1)²]`

with equality exactly when

`T=τ Π_range(T),quad τ=(n−1)/(nd).`                    (3)

Strict monotonicity of the rational expression in d proves (1). For m≤N, equality in (1) thus means d=m−1 and (3).

Write B for the matrix with i-th row √w_i U_i in any orthonormal coordinate basis of ℋ. Then BᵀB=T has rank m−1 and all its nonzero eigenvalues equal τ. Thus BBᵀ/τ is the orthogonal projection in R^m onto the column space of B. The normalized vector z=(√w_1,...,√w_m) satisfies Bᵀz=Σ_i w_i U_i=0 and ‖z‖=1. Since the kernel has dimension one, we obtain

`BBᵀ=τ(I−zzᵀ).`                                       (4)

Its i-th diagonal entry gives w_i(n−1)/n=τ(1−w_i). Here d=m−1, so τ=(n−1)/[n(m−1)]. Cancelling the positive factor yields w_i(m−1)=1−w_i and hence w_i=1/m for all i. Off the diagonal, (4) gives √(w_iw_j)〈U_i,U_j〉=−τ√(w_iw_j); all weights are positive, so

`〈U_i,U_j〉=−τ,quad (u_i·u_j)²=1/n−τ=(m−n)/[n(m−1)].`

The isotropy condition gives Σ_i u_i u_iᵀ=(m/n)I. This is exactly (2). The equal weights imply the transformed rows have equal norm, so a common scale makes them these unit directions.

Conversely if the matrix can be transformed and commonly rescaled to have unit real equiangular tight-frame rows, their fourth-weight angular measure already has w_i=1/m and is isotropic. Its centered quadratic lifted Gram entries are 〈U_i,U_i〉=(n−1)/n and 〈U_i,U_j〉=−(n−1)/[n(m−1)] for i≠j by (2). Consequently BBᵀ=τ(I−J/m), where J is the all-ones matrix. This has rank m−1, all its nonzero eigenvalues equal τ, and therefore T=BᵀB satisfies (3). Equality in the parent theorem and rank bound (1) follows. This proves the equivalence.

At m=N the off-diagonal squared correlation in (2) is (N−n)/[n(N−1)]=1/(n+2); the directions are distinct projective lines. Conversely an equiangular line system attaining N lines has exactly this tight-frame property, by the classical equality characterization of the real Gerzon bound (we can derive it directly here). Suppose u_i unit and |u_i·u_j|²=a constant for all i≠j. Their rank-one matrices Q_i=u_i u_iᵀ have Gram (1−a)I+aJ positive definite when a<1, hence Q_i are linearly independent. At m=N they span all symmetric matrices. Let S=Σ_i Q_i. All Q_j satisfy 〈Q_j,S〉=1+(N−1)a; also 〈Q_j,I〉=1. Therefore S=[1+(N−1)a]I by the spanning property. Taking traces gives N=n[1+(N−1)a], so a=(N−n)/[n(N−1)] and S=(N/n)I, precisely (2). This also recalls the elementary Gerzon upper bound m≤N from the independent rank-one matrices without claiming novelty.

Finally, for strictness of the finite-matrix supremum when no frame exists, consider the compact parameter space of m unit directions and nonnegative weights summing to one satisfying weighted isotropy. Allow weights equal to zero. Every full-rank matrix has a representative measure in this space. The sensitivity expression

`Σ_i w_i max_{|v|=1} |u_i·v|⁴ / Σ_j w_j |u_j·v|⁴`

is continuous on this compact space: by isotropy the denominator is ≥1/n² uniformly on the unit sphere, and taking a maximum over the compact sphere preserves continuity. Zero-weight entries make zero contributions. Thus the supremum over the enlarged compact space is attained. When m≤N a maximizing configuration attaining (1) cannot have any zero weights (the positive-support count m' would give d≤m'−1<m−1 and strictness). It would therefore produce the real m-vector ETF just proved. If no such frame exists, the compact maximum is strictly less than (1), hence so is the original matrix supremum. This conclusion is qualitative; no quantitative gap or classification of all frame sizes is claimed.

## 2. Complex sharp L4 sensitivity, exact finite designs and equality

Let μ be a finite nonnegative measure on C^n of finite fourth absolute moment, spanning over C. Define H_μ(v)^4=∫|v* x|⁴ μ(dx), its complex dual norm H_μ^*(u)=sup_{v≠0}|u* v|/H_μ(v), and S_4(μ)=∫H_μ^*(x)^4 μ(dx). This gives the ordinary complex ℓ4 row sensitivity upon taking counting measure on row vectors (using the convention that the linear row action is x_i* v; conjugating the displayed rows if necessary does not change the scope).

**Complex theorem.**
`S_4(μ)≤n(n+1)/2,`                                      (5)
with equality precisely when its fourth-weight angular probability in complex L4 Lewis position is a complex projective 2-design. We prove the rank-sensitive version and finite-row equality too.

As for R, sensitivity is invariant under invertible complex linear pushforward and a common rescaling of measure. We directly establish the appropriate complex position. Minimize ∫|Ax|⁴ μ(dx) over positive definite Hermitian A with complex determinant 1. Spanning gives inf_{|v|=1}∫|v* x|⁴ μ(dx)>0 so the objective controls the largest eigenvalue to the fourth power; the determinant bounds the smallest eigenvalue away from zero on minimizing sequences. Therefore a minimum exists. By complex polar decomposition it minimizes over arbitrary complex linear maps of determinant modulus 1 (the objective is unchanged by left unitary multiplication); in particular variation through e^{tB}A for Hermitian trace-zero B is allowed. Differentiation of the fourth moment gives 4∫|z|² z* B z μ_A(dz)=0, where μ_A is the minimizing pushforward. Thus ∫|z|² zz* μ_A(dz) is a scalar I. Dividing the radial pushforward of |z|⁴ μ_A by its total mass gives an angular probability σ on the complex Euclidean unit sphere with

`E_σ uu*=I/n.`                                        (6)

All differentiation is dominated by the finite fourth moment, and the minimizer coercivity is the same elementary compactness as in the real proof. Homogeneity gives the identical normalized sensitivity identity S_4(μ)=E_σ s(u), where

`s(u)=max_{|v|=1}|u* v|⁴/E_σ|w* v|⁴.`

Let ℋ_C be the **real** Hilbert space of traceless Hermitian n×n matrices with inner product Tr(AB) (real on Hermitian pairs). Its real dimension is d_0=n²−1. Set

`U(u)=uu*−I/n,quad T=E_σ U⊗U,quad d=rank T.`

All symbols U⊗U denote real Hilbert-space rank-one operators. We have EU=0, ‖U‖²=(n−1)/n, and T⪯I/n: for Hermitian B the ordinary complex Cauchy–Schwarz inequality gives (u*Bu)²≤u*B²u; taking expectation uses (6). Almost every U lies in range T, by testing a basis of its kernel. With a(u)=〈U,T^+U〉 on this range, we obtain E a=d and a≥n−1. For unit v with V=vv*−I/n and b=〈V,TV〉, the **exact Hermitian identity** |u*v|²=1/n+〈U,V〉 implies

`E|w*v|⁴=1/n²+b,quad |u*v|²≤min(1,1/n+√(a b)).`

These are exactly the real scalar-envelope hypotheses in the parent theorem, since all lifted inner products and spectra are real. The maximum over b≥0 of min(1,(1/n+√(ab))²)/(1/n²+b) occurs at b=(1−1/n)²/a when a≥n−1, as proved in that theorem. Thus the identical strict-concavity and pseudoinverse argument yields

`S_4(μ)≤n²d/[d+(n−1)²]≤n²(n²−1)/[(n²−1)+(n−1)²]=n(n+1)/2.`       (7)

Exactly as in the real rank-sensitive equality proof, equality in the first inequality is equivalent to T=τΠ_range(T), τ=(n−1)/(nd). Briefly: Jensen forces a=d almost everywhere; optimal scalar-envelope equality forces |u*v|=1, hence v is a phase multiple of u and V=U. Covariance Cauchy–Schwarz equality makes U an eigenvector of T with eigenvalue ‖U‖²/d, and the almost-everywhere U vectors span the range. Conversely that scalar operator yields equality by choosing v=u.

Equality in the universal bound (5) requires full rank d=n²−1 and the exact isotropic Hermitian covariance

`T=I_{ℋ_C}/[n(n+1)].`

By subtracting the scalar parts of arbitrary Hermitian A,B and using (6), this is equivalent to

`E[(u*Au)(u*Bu)] = [Tr A Tr B + Tr(AB)]/[n(n+1)]`      (8)

for all Hermitian A,B. Since Hermitian matrices span the matrix algebra over C, this is exactly E(uu*)^{⊗2}=(I+Swap)/[n(n+1)], the standard complex projective 2-design identity. Thus the equality classification is precisely the weighted projective design condition.

The coefficient is attained by an explicit finite weighted angular design in every n, without assuming SIC-POVM existence. Give total mass 1/(n+1) to the uniform coordinate-axis probability on e_i and total mass n/(n+1) to the uniform independent-phase probability on vectors (ζ_1,...,ζ_n)/√n, each ζ_i uniform on the four complex fourth roots of unity. Both components satisfy (6). The mixture has

`E|u_i|⁴=2/[n(n+1)],quad E|u_i|²|u_j|²=1/[n(n+1)]quad(i≠j),`

and all unbalanced phase fourth products vanish by independent fourth-root characters. This yields (8) by expanding the two quadratic forms (the nonzero terms are exactly the two Hermitian pairings, with the repeated-coordinate case counted once with the double diagonal moment). Encode the finitely many angular weights by rows w_i^{1/4}u_i. This is a finite complex matrix with equality in (5).

## 3. Complex finite-row bound and SIC-POVM equivalence

For an m×n full-rank complex matrix with nonzero rows, m≥n, the lifted rank obeys d≤min(m−1,n²−1), because Σ w_i U_i=0 and the lift space has dimension n²−1 over R. Equation (7) gives

`S_4(M) ≤ n² D_C/[D_C+(n−1)²],quad D_C=min(m−1,n²−1).`       (9)

For n≤m≤n², equality is exactly the complex equiangular tight-frame condition after an invertible complex common transformation and common rescaling. The proof of §1 works unchanged because the traceless Hermitian lift is a real Hilbert space: form B with rows √w_i U_i in real orthonormal coordinates. At equality d=m−1 and T=τΠ give the projector BBᵀ=τ(I−zzᵀ), z_i=√w_i. Diagonal entries force w_i=1/m, off-diagonal entries give |u_i*u_j|²=(m−n)/[n(m−1)], and (6) gives Σ u_i u_i*=(m/n)I. Conversely these conditions give the same lifted projector and hence equality in (9). The compactness argument in §1 applies unchanged to complex spheres, weighted isotropy and the uniform denominator lower bound 1/n², giving a strict supremum gap from (9) if no such complex ETF exists.

Take m=n². The off-diagonal overlap forced by equality is 1/(n+1), and tightness is Σ_i u_i u_i*=n I. Consequently the exact attainment of S4(M)=n(n+1)/2 by a complex n²×n full-rank matrix is **equivalent to existence of a symmetric informationally complete positive operator valued measure (SIC-POVM) in dimension n**: the rank-one effects E_i=u_i u_i*/n are positive, sum to I, have equal off-diagonal overlaps Tr(E_iE_j)=1/[n²(n+1)], and are informationally complete. To check the last point directly, the n² rank-one projectors have Gram matrix with diagonal 1 and off-diagonal 1/(n+1), positive definite, and therefore span the real n²-dimensional Hermitian space. Conversely any SIC-POVM in its normalized vector representation gives this tight equiangular frame and an attaining matrix. No SIC existence assertion in unverified dimensions is made. Equivalently, if such a SIC does not exist in a dimension, the supremum over its n²-row complex matrices is strictly less than the universal sharp coefficient (which is nevertheless attained by larger finite matrices as constructed in §2).

## Attribution and precise novelty scope

The exact antecedent is our separately verified sharp L4 total sensitivity proof, rank-sensitive inequality (14) and equality classification (15), immutable main revision aa6c40ce48a2c137ee6265f64e41d6e8144df8ae:

https://raw.githubusercontent.com/blakestone-x/math/aa6c40ce48a2c137ee6265f64e41d6e8144df8ae/Geometry/Ball-L4SharpSensitivity-ExactJointFourthMoment-FunctionalPolarDuality-20270102/proof.md Lewis-position normalization and classical equiangular tight-frame/Welch/Gerzon relations are credited and not claimed new. The real finite-row coefficient and equality are direct consequences. The complex sharp sensitivity proof, finite-row equality, and equivalence with SIC-POVM existence are the additional scope. A. J. Scott, *Tight informationally complete quantum measurements*, arXiv:quant-ph/0604049, J. Phys. A 39 (2006), DOI 10.1088/0305-4470/39/43/009, expressly establishes the classical weighted complex projective 2-design and minimal tight rank-one IC-POVM equivalence, with SICs the minimal ones; that classical connection is credited. Our contribution is the connection to the exact total fourth-power sensitivity optimization and finite-row rank coefficient. We do not establish new equiangular-line configurations or claim that SIC-POVMs exist in all dimensions.

Independent cold reconstruction of the full 16,255-byte mathematics was completed by three separate reviewers, including the complex Lewis derivative, scalar rank bound, equality projector, constructive phase design, and SIC equivalence; all reported no gap. The director separately reconstructed the real finite-row theorem. Direct current literature searches and live WRS (14,045 records) / AIRR (5,340 records) full title/abstract alias screening found no matching sensitivity–ETF/SIC theorem; classical frame/design literature and the immutable parent are credited above. The director independently checked the canonical repository tree for overlapping direct finite-row sensitivity titles. No claim of SIC existence or new equiangular configurations is made.

Independent director reconstruction of the full stated scope passed January 2, 2027; canonical repository gate e959c5eba2f4885c2d358b7b4e8542a799e583b1 checked before publication.
