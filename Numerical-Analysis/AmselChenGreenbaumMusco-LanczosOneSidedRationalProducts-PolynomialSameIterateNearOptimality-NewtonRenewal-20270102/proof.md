# Same-iterate polynomial near-optimality for Lanczos on all one-sided real rational products

Blake Stone — January 2, 2027.

## Abstract

For the Lanczos approximation to a rational matrix function with denominator degree q, Amsel, Chen, Greenbaum, Cameron Musco and Christopher Musco established a near-optimality bound exponential in q, and asked whether this dependence can be tightened. Our preceding proof for repeated inverse powers uses a positive-coefficient scalar resolvent renewal identity. We show here that the same mechanism, expressed through Newton divided differences with arbitrary repeated or distinct interpolation nodes, applies to the entire one-sided real-pole product class. If all poles lie strictly to the left of the Hermitian spectral interval, the same-iterate error is at most a constant of order the square root of the sum of the shifted condition numbers times the best Euclidean approximation error in the same Krylov space. In fact the explicit bound gives a smaller weighted sum governed by the nearest pole. Reflection gives the analogous class with all poles to the right. The theorem extends unaltered to every nonnegative finite or integral mixture of such products on the same side, including generalized Stieltjes functions of arbitrary fixed integer order. The extra iterations in the earlier rational comparison are not needed for this class. The already proved weighted-path lower witnesses for repeated powers show the joint same-iterate order is sharp in the high-condition regime; no sharp joint order is asserted for the shorter comparator or mixed-side poles.

## 1. Exact statements and prior scope

Let A be an n by n Hermitian matrix, with spectrum in a real interval [α,β], b a nonzero vector, and Q_k the orthonormal basis obtained from k steps of exact Hermitian Lanczos with starting vector b/||b||. Write T_k=Q_k^* A Q_k for its compression and K_k for its Krylov space. For every scalar function f continuous on [α,β] set

    x_k(f)=Q_k f(T_k)Q_k^* b,
    E_k(f)=min_{y∈K_k} ||f(A)b−y||_2.

If Lanczos terminates earlier its approximation is interpreted as exact on the invariant cyclic subspace. A narrower spectral interval can only improve the explicit constants below.

Take q≥1 and real numbers z_1,...,z_q<α, repetitions allowed. Define

    f(x)=∏_{i=1}^q (x−z_i)^{-1},
    z_* = max_i z_i,
    κ_i=(β−z_i)/(α−z_i),   κ_*=(β−z_*)/(α−z_*).

Choose any occurrence * of the largest pole, and exclude just this occurrence in the following sum. Put

    R = (β−z_*) ∑_{i≠*} (α−z_i)^{-1},
    C = sqrt(1 + [ (κ_*−1)/(2sqrt(κ_*)) + sqrt(R) ]²).

**Theorem 1.** For all such data and every k≥1,

    ||f(A)b−x_k(f)||_2 ≤ C E_k(f).                              (1)

Here R≤∑_{i≠*}κ_i, so in particular

    C ≤ sqrt(1+2∑_{i=1}^q κ_i) ≤ sqrt(1+2qκ_*).                (2)

Repetitions of z_* do not affect the choice of the excluded occurrence. If all q poles coincide, (1) is exactly the repeated-inverse coefficient in our preceding theorem. At q=1, its coefficient is exactly the sharp classical Kantorovich angle factor (κ_*+1)/(2sqrt(κ_*)), credited to the Stieltjes literature and the exact constant in Chen–Persson [CP]. If all poles lie strictly to the right of β, replace each factor by (z_i−x)^{-1}, use κ_i=(z_i−α)/(z_i−β), and choose the smallest pole; then the same assertions hold with R=(z_*−α)∑_{i≠*}(z_i−β)^{-1}. Products of (x−z_i)^{-1} on that side differ only by (-1)^q, with no effect on the errors.

For q≥2, k≥q, replacing E_k by E_{k−q+1} in (1) gives a valid (weaker) bound in the exact comparison of Amsel et al. [ACGMM, Theorem 4]. The theorem in that paper instead gives a prefactor q∏κ_i on this subclass. Its §5 asks explicitly for an improvement on that exponential dependence. This note answers the improvement question for the full one-sided real product subclass. It does not claim an arbitrary rational-numerator theorem or a mixed-side/complex-pole theorem.

**Theorem 2 (positive mixtures, number of terms unrestricted).** Fix [α,β] and an integer Q≥1. Let μ be a nonnegative measure on the disjoint union of finite pole lists

    Z = ⨆_{q=1}^{Q} { (z_1,...,z_q) : z_i<α },

with its natural Borel structure. For each list Z use f_Z and C(Z) as in Theorem 1. Suppose

    ∫ f_Z(α) dμ(Z) < ∞,
    ess sup_μ C(Z) ≤ C_0 < ∞.

Let a≥0 and f(x)=a+∫ f_Z(x)dμ(Z). Then f is continuous on [α,β] and for all b,k,

    ||f(A)b−x_k(f)||_2 ≤ C_0 E_k(f),                            (3)

provided C_0≥1. In particular if every pole almost surely satisfies κ_i≤K then C_0 can be taken as sqrt(1+2QK), uniformly in the number of terms or the measure's support. The same holds for positive mixtures of products with exclusively right-side poles referenced above. A common global sign multiplying the mixture is harmless. This includes a general nonnegative measure representation f(x)=a+∫(x+s)^{-m}dν(s) for any fixed positive integer order m, with real s>−α, subject to integrability and a common shifted condition bound. The known ordinary Stieltjes case m=1 and its exact coefficient are credited. We do not add arbitrary signed coefficients or a mixture with poles on both sides.

**Corollary 3.** For each q≥2 and K≥400q²+1 the worst same-iterate ratio over the one-sided q-pole product class with maximal shifted condition number at most K is between (1/20)sqrt(qK) and sqrt(1+2qK). The lower is a repeated-pole subcase, from our preceding explicit finite tridiagonal weighted-path theorem. If only distinct poles are allowed, the same lower holds with the constant 1/40 instead of 1/20: perturb the q repeated poles slightly and distinctly to the left, decreasing each shifted condition number. Error numerator and the positive denominator depend continuously on the finite pole list for a fixed matrix and vector. Thus the lower survives with half the constant. The upper is (2). No lower is claimed at all joint regimes K,q or for the more tightly constrained weighted sum R.

## 2. Jacobi reduction and local positive inverse products

Scale b so it has norm one. Restrict to its cyclic invariant subspace of dimension d, and write A there in its full Lanczos basis. The Hermitian tridiagonal matrix is real symmetric: diagonal Lanczos coefficients are real and the real subdiagonal coefficients are positive until cyclic termination. Conjugate by alternating signs to obtain a real Jacobi matrix J whose off-diagonal entries are -c_i, c_i>0, and whose initial vector is e_1. All norms, Krylov spaces and Lanczos errors are preserved. Its spectrum stays within [α,β]. If k≥d the claim is immediate, so suppose 1≤k<d, and let T be the leading k by k block of J, the sign-gauged actual Lanczos compression. For every real z<α the matrices J-zI and T-zI are SPD, with negative off-diagonal entries. Their inverses are nonnegative entrywise: for M either one, a sufficiently large upper spectral bound B>0 makes I−M/B entrywise nonnegative with spectral radius strictly below one, so its geometric inverse series gives M^{-1}. Irreducibility makes all their inverse entries strictly positive. Thus every finite product of these commuting same-block inverse matrices has nonnegative entries.

Reorder the poles so that z_q=z_*; every inverse product commutes, so this changes neither f(J) nor f(T). Other poles can be in any order. Set

    u_t=∏_{i=1}^t (J−z_i I)^{-1} e_1,
    U_t^T=∏_{i=1}^t (T−z_i I)^{-1} e_1,
    b_t=(u_t)_{k+1}                          (1≤t≤q),

and u_0=e_1, U_0^T=e_1. In formulas involving T, superscript T here labels the leading compressed vector and does not denote a transpose. Define the head error e_t^H=(u_t)_{1:k}−U_t^T. All b_t are strictly positive. Splitting the equation (J−z_t I)u_t=u_{t−1} into leading and trailing coordinate blocks proves

    (T−z_t I)e_t^H=e_{t−1}^H+c e_k b_t,    c=c_k.

Iterating the exact recurrence gives

    e_q^H = ∑_{j=1}^q v_j,
    v_j=c [∏_{i=j}^q (T−z_i I)^{-1}] e_k b_j.                 (4)

All vector summands are nonnegative, as is the actual f(J)e_1. The best approximation from K_k is its Euclidean coordinate projection, with error equal to the norm of the tail beyond k. This tail includes b_q. Our goal is to bound the head by a constant times b_q (rather than the entire tail), preserving positivity for mixtures.

## 3. Divided-difference renewal

For analytic functions on a neighborhood of the real node interval, write g[z_i,...,z_j] for the usual Newton divided difference on that consecutive list. It is symmetric in its arguments and extended to repeated nodes by continuity (all derivatives exist). We need two elementary identities and their sign consequences.

First, for any Hermitian M with spectrum to the right of all these nodes,

    ((M-zI)^{-1})[z_i,...,z_j]
           = ∏_{l=i}^j (M−z_l I)^{-1}.                      (5)

On distinct nodes this follows from the ordinary resolvent subtraction identity and induction; at repetitions and mixed coincidences, both sides extend continuously, proving the same statement. Equivalently check the scalar identity by spectral calculus. This is a matrix-valued identity interpreted entrywise.

Second, the usual Newton Leibniz rule is

    (g h)[z_i,...,z_j]
       = ∑_{l=i}^j g[z_i,...,z_l] h[z_l,...,z_j].              (6)

For distinct nodes, prove it by induction from (gh)[a,b]=g(a)h[a,b]+g[a,b]h(b): if one subtracts the two expansions for the lists with first versus last endpoint removed, telescoping adjacent factors cancels all interior terms. This gives the length-j formula by division by the difference of endpoints. It also follows by multiplying the upper triangular Newton evaluation matrices, with (i,j) entry g[z_i,...,z_j]; the same elementary difference identity verifies their product law. Continuous extension gives (6) for all repeated nodes. Thus it applies without a spacing or simple-pole assumption.

In particular each scalar factor (θ-z)^{-1}, θ≥α, has strictly positive divided differences on these nodes by (5). A finite product of such factors has nonnegative divided differences by (6). Any entry of a resolvent on J or T has nonnegative divided differences by (5) and the nonnegative inverse products in §2.

Define the analytic scalar functions on the real interval z<α,

    U(z)=((J−zI)^{-1})_{1,k+1},
    C_1(z)=((T−zI)^{-1})_{1,k},
    D(z)=((J−zI)^{-1})_{k+1,k+1}.

Resolvent symmetry and the first k rows of (J−zI)w=e_{k+1} give U=c C_1 D. The tridiagonal corner cofactor gives

    C_1(z)=(∏_{i=1}^{k−1} c_i)/det(T−zI).

Indeed deletion of row k and column 1 leaves a triangular matrix with diagonal -c_1,...,-c_{k−1}; the cofactor sign cancels. The case k=1 has empty product one. Its denominator is the product over the eigenvalues θ of T of (θ-z). By (5),

    U[z_1,...,z_t]=b_t.                                      (7)

### 3.1. Geometric factor at arbitrary nodes

Let θ_0 be the least eigenvalue of T, and define

    r(z)=1/(θ_0−z),
    H(z)=c D(z) (∏_{i=1}^{k−1} c_i) ∏_{θ≠θ_0}(θ−z)^{-1}.

Here remove one occurrence of θ_0 from the eigenvalue multiset. Then U=H r. Every factor of H has nonnegative divided differences, including D by (5), so H does too by (6). Applying (6) and (5) to U gives

    b_t= ∑_{l=1}^t H[z_1,...,z_l] ∏_{i=l}^t ρ_i,
    ρ_i=1/(θ_0−z_i)>0.

For j≤t, the partial sum over l≤j is precisely b_j multiplied by ∏_{i=j+1}^t ρ_i. All remaining terms are nonnegative. Hence

    (∏_{i=j+1}^t ρ_i) b_j ≤ b_t.                             (8)

This is the arbitrary-node analogue of the endpoint geometric-factor estimate for repeated powers. It follows for every order of the poles, not just increasing order.

### 3.2. Schur-complement renewal at distinct or repeated nodes

Partition J at vertex k+1 into the left block T, the singleton diagonal γ=J_{k+1,k+1}, and the right block V=J[k+2:d,k+2:d] (possibly empty). If nonempty let c'=c_{k+1}, otherwise omit the terms involving V. Removing the singleton leaves no cross edges between left and right. The Schur complement is the real analytic function

    F(z)=D(z)^{-1}
        =γ−z−c²((T−zI)^{-1})_{kk}
                  −c'²((V−zI)^{-1})_{11}.

For j<t, its divided difference on the tail list is

    −F[z_j,...,z_t]
       = 1_{t=j+1}
          + c² [∏_{i=j}^t (T−z_i I)^{-1}]_{kk}
          + c'² [∏_{i=j}^t (V−z_i I)^{-1}]_{11}
       ≥ c² [∏_{i=j}^t (T−z_i I)^{-1}]_{kk},                 (9)

because an affine scalar function has constant first divided difference and zero higher ones, and (5) applies to the two inverse functions. Their diagonal products are nonnegative. The equality includes repeated nodes.

The scalar identity U F=c C_1 is exact by the first-block calculation. Apply (6) to its divided difference at z_1,...,z_q:

    b_q F(z_q) + ∑_{j=1}^{q−1} b_j F[z_j,...,z_q]
                      = c C_1[z_1,...,z_q] ≥ 0.

Indeed C_1 is a positive constant times the product of positive resolvent factors, so its divided differences are nonnegative. Since F(z_q)=D(z_q)^{-1}>0, move the sum to the right and use (9):

    c² D(z_q) ∑_{j=1}^{q−1}
         [∏_{i=j}^q (T−z_i I)^{-1}]_{kk} b_j ≤ b_q.          (10)

For q=1 the sum is empty and the bound is automatic. This is the exact arbitrary shifted-product renewal inequality. In contrast with bounding each term of (4) by an independent product of shifted condition numbers, it controls a weighted sum of all of them together.

## 4. Same-iterate norm comparison

Write R_j(T)=∏_{i=j}^q (T−z_i I)^{-1}. Its eigenvalues are positive and at most ∏_{i=j}^q ρ_i because each factor has top eigenvalue at the same least eigenvalue θ_0. Hence the spectral inequality

    R_j(T)^2 ≼ (∏_{i=j}^q ρ_i) R_j(T)

holds. From (4), for j<q, use it and then (8):

    ||v_j||² = c² [R_j(T)^2]_{kk} b_j²
             ≤ c²(∏_{i=j}^qρ_i)[R_j(T)]_{kk} b_j²
             ≤ c²ρ_j [R_j(T)]_{kk} b_j b_q.

Divide by ρ_j, sum over j<q and use (10) to get

    ∑_{j<q} ||v_j||²/ρ_j ≤ b_q² / D(z_q).                   (11)

The weighted scalar Cauchy–Schwarz inequality now yields

    ||∑_{j<q} v_j||
      ≤ ∑_{j<q} ||v_j||
      ≤ sqrt(∑_{j<q}ρ_j) sqrt(∑_{j<q}||v_j||²/ρ_j)
      ≤ sqrt((∑_{j<q}ρ_j)/D(z_q)) b_q
      ≤ sqrt((β−z_q)∑_{j<q}(α−z_j)^{-1}) b_q.              (12)

The last bound uses θ_0≥α and the diagonal entry of (J−z_q I)^{-1} bounded below by its least possible eigenvalue 1/(β−z_q). Thus (12) is precisely sqrt(R)b_q. It can be significantly smaller than sqrt((q−1)κ_*) if most poles are far from the spectrum. The inequality R≤∑_{j<q}κ_j follows from z_q≥z_j for all j.

The remaining term v_q=c(T−z_q I)^{-1}e_k b_q has the sharp single-boundary angle estimate

    ||v_q|| ≤ ((κ_*−1)/(2sqrt(κ_*))) b_q.                    (13)

For completeness apply ordinary spectral variance to M=J−z_q I: set x=c(T−z_q I)^{-1}e_k supported on first k coordinates, y=e_{k+1}, w=x+y. The first k coordinates of Mw vanish. Thus for unit u=x/||x|| and m=u^T M u (if x≠0),

    ||x|| m = −u^T M y ≤ ||M u−m u||,
    ||M u−m u||² ≤ (β−z_q−m)(m−(α−z_q)).

The variance bound follows from the nonnegative spectral polynomial (M−(α−z_q)I)((β−z_q)I−M). Maximizing after dividing by m² gives (κ_*−1)²/(4κ_*). The zero x case is trivial. This is the familiar oblique-projection Kantorovich estimate, not a new separate single-pole theorem.

Equations (12)–(13) show the stronger pointwise boundary estimate

    ||e_q^H|| ≤ [ (κ_*−1)/(2sqrt(κ_*)) + sqrt(R) ] b_q.      (14)

The best Euclidean error E_k(f) in the sign-gauged Jacobi space is exactly the norm of the tail of f(J)e_1, at least b_q. This same tail is the actual Lanczos error restricted to the complementary coordinates. The head is orthogonal to it, so their squared errors add. This proves (1). For (2), writing A_0=(κ_*−1)/(2sqrt κ_*) and B_0=sqrt R, use A_0²≤κ_*/4, B_0²≤∑_{j<q}κ_j and (A_0+B_0)²≤2(A_0²+B_0²)≤2∑κ_i. The denominator cannot vanish when k<d because the tail includes strictly positive b_q. Breakdown was handled at the start.

For right-side poles choose any real c_0>β, and replace A by c_0 I−A, whose spectral interval is [c_0−β,c_0−α]. Its Lanczos Krylov spaces are the same, its compressed matrix in the original basis is c_0 I−T, and its transformed poles c_0−z_i all lie to the left of its spectral interval. Its scalar factor is exactly (z_i−x)^{-1}. The left-side theorem therefore proves its reflected version with the constants stated. No condition on the sign or definiteness of A itself is needed, only on each shifted block.

## 5. Positive mixtures and sharpness

For pole lists Z in Theorem 2, the positive scalar f_Z(x) decreases on [α,β] and is at most f_Z(α). Dominated convergence ensures continuity of the finite integral and permits spectral functional calculus under the integral in each finite-dimensional matrix norm (diagonalize J or T, or apply the scalar integral to their finitely many eigenvalues). The constant function a is represented exactly in the first Krylov coordinate, so it contributes no head or tail error at k≥1.

Work in the common, sign-gauged cyclic Jacobi space from §2; importantly, it is the same basis for every list Z. Let h_Z denote the head error and let b_Z denote coordinate k+1 of f_Z(J)e_1. The strongest estimate (14) is not merely a ratio estimate with its entire tail. It gives

    ||h_Z|| ≤ sqrt(C(Z)^2−1) b_Z,      b_Z≥0.

Since f−a is an integral of finite inverse products, its head error is ∫h_Z dμ(Z) and its actual tail is the integral of the individual tails. The norms of h_Z and their tails are dominated by 2 f_Z(α) in the normalized setting: both full and compressed function values have norm at most f_Z(α). Thus every integral exists. Positivity of b_Z and the C_0 bound yield

    ||∫ h_Z dμ|| ≤ ∫ ||h_Z|| dμ
       ≤ sqrt(C_0²−1) ∫ b_Z dμ.

The integral of b_Z is exactly coordinate k+1 of f(J)e_1 and is at most the norm of its tail. Orthogonality of head and tail proves (3). There is no triangle inequality over separate tail norms and no dependence on the number of mixture summands. The same proof after a single common reflection handles exclusively right-side factors. A nonnegative constant is immaterial; in fact an arbitrary real or complex constant is also immaterial, since the starting vector is exactly in the Krylov space. A common sign can be removed from the whole function.

For Corollary 3 use the repeated case z_i=0 on the spectral interval [1,K] of the preceding theorem. That theorem explicitly constructs a finite irreducible SPD tridiagonal witness for every q≥2,K≥400q²+1 with ratio at least (1/20)sqrt(qK), and proves its tail error is strictly positive. For distinct left poles replace zero by q distinct small negative numbers. Their shifted condition numbers do not exceed K and their matrix functions and compressions are continuous in the moved poles on this interval. Denominator remains positive, so the ratio stays at least half its previous lower bound for sufficiently small displacement depending on the fixed witness. This is an existential finite distinct-pole lower, no quantitative minimum pole separation is asserted. It shows the high-condition worst joint order cannot drop just by excluding exact multiplicities.

## 5.1. Why the same-side restriction is substantive

The unrestricted same-iterate statement across both sides is false even for a two-by-two real symmetric matrix. Take J=[[0,−1],[−1,0]], b=e_1, k=1, and f(x)=1/(R²−x²) for any R>1. The poles ±R both lie strictly outside σ(J)={−1,1}, but f(J)e_1=(R²−1)^{-1}e_1 has zero best same-iterate error, whereas the compressed scalar T=0 gives f(T)e_1=R^{-2}e_1, which differs. Equivalently f is a positive mixture of one left and one right scalar inverse, since f(x)=[(R−x)^{-1}+(R+x)^{-1}]/(2R). Shifting one of the poles slightly preserves bounded shifted conditioning and a nonzero limiting numerator; the first tail coordinate becomes nonzero and tends to zero, so same-iterate ratios with positive denominators are unbounded. This simple caveat concerns the same-iterate extension, not the original q=2 shorter comparison with k≥q. No first priority is claimed for this elementary obstruction.

## 6. Sources, prior, and exact scope

[ACGMM] Noah Amsel, Tyler Chen, Anne Greenbaum, Cameron Musco and Christopher Musco, *Nearly Optimal Approximation of Matrix Functions by the Lanczos Method*, arXiv:2303.03358v3; https://arxiv.org/html/2303.03358v3. Actual Theorem 4 gives denominator degree q times a product of shifted condition numbers and comparison to polynomials of degree <k−q+1; in particular qκ^q for repeated inverse powers. Actual §5 asks whether the exponential behavior can be improved. We credit their theorem and their numerical motivating repeated-power evidence. The present proof covers the arbitrary real one-sided exterior products, not all denominators or numerators in their framework.

[CP] Tyler Chen and David Persson, *Optimal near-optimality bounds for the Lanczos method for matrix functions*, arXiv:2608.07160, https://arxiv.org/abs/2608.07160. Their exact optimal constant in the appropriate norm when f or f/z is Stieltjes is the single-pole antecedent (in Euclidean norm the factor is (κ+1)/(2sqrtκ)). Theorem 2 for ordinary Stieltjes order one is not a new first result; the higher-order positive mixtures are the extension beyond their hypotheses.

[S] Marcel Schweitzer, *Near Instance Optimality of the Lanczos Method for Stieltjes and Related Matrix Functions*, arXiv:2503.04427, https://arxiv.org/abs/2503.04427. Theorem 3.1 and 4.1 already handle ordinary Stieltjes f or functions related through f/z, including positive-residue simple-pole representations. Products of multiple same-side real inverse factors generally have mixed signed residues or repeated poles and need not be ordinary Stieltjes. The current polynomial-bound mechanism is not inferred from that prior by assuming such a product is Stieltjes.

[BASE] Our preceding repeated inverse-power proof, *Polynomial near-optimality of Lanczos for repeated inverse powers: the square-root loss and matching same-iterate witnesses*, January 2, 2027, immutable main 178603345382eb1b283573af7ecdb5ca24f66c24, https://github.com/blakestone-x/math/tree/178603345382eb1b283573af7ecdb5ca24f66c24/Numerical-Analysis/AmselChenGreenbaumMusco-LanczosRepeatedInversePowers-PolynomialNearOptimality-SharpSameKLower-SP18-20270102 . Its exact Jacobi boundary cofactor, positive-coefficient renewal and weighted-path examples are credited as the antecedent. This note replaces coefficient series at a single pole by Newton divided differences on any pole list, gives the weighted Cauchy sum (12), and proves the arbitrary positive-mixture extension. The sharp same-iterate high-condition lower is reused rather than claimed as independently new.

Classical Hermitian Lanczos reduction, tridiagonal cofactor formula, Newton divided difference and product rule, resolvent identity, ordinary spectral variance/Kantorovich angle, and functional-calculus integrals are explicitly standard. The exact novel claim in this companion is the combined arbitrary-node renewal estimate (10) and its same-iterate positive-product and mixture consequences, with the weighted constant. No arbitrary complex-pole, mixed-side-pole, signed-mixture, general rational-numerator, shorter-comparator joint sharp-order, or finite-precision stability claim is made.

Independent current prior gate: fresh full WRS 14,045 and AIRR 5,355 at 06:40 UTC January 2, 2027, aliases for Lanczos, shifted inverses and near optimality found no matching exact product result. Targeted source checking found [ACGMM] and [CP]/[S] as credited, not the arbitrary one-sided weighted Newton renewal. Fresh canonical own-tree gate at immutable 178603345382eb1b283573af7ecdb5ca24f66c24 found no exact shifted-product antecedent beyond the repeated-power parent. Independent prior-art and combinatorics reviewers both returned HARD on the original 22,775-byte mathematical manuscript. They verified repeated-node product and Leibniz, geometric factor positivity, Schur renewal signs, weighted Cauchy, mixture boundary positivity, reflection and distinct-pole lower. Editorial escape-sequence and wording corrections only. The director additionally reconstructed the full arbitrary-node proof, Schur inequality (10), weighted Cauchy and boundary angle, and positive mixture result and returned HARD. Standalone exact diagnostic AmselChenGreenbaumMusco-SP18-DistinctShiftExactRationalCheck-20270102.js (2,899 bytes), using only BigInt rational elimination and exact square comparisons of the sharp weighted coefficient, passed: PASS 72 exact product checks and 72 exact positive-mixture checks. The regression is supplementary to the uniform proof.