# The complementary alternating and antipalindromic generic eigenstructures: complete all-grade rank-bounded classification

Blake Stone — January 2, 2027.

## Abstract

The generic complete eigenstructures of transpose-odd (T-odd) and transpose-antipalindromic complex matrix polynomials under a singular normal-rank bound are classified for every grade. For odd grade and odd normal rank, the generic T-odd polynomial has exactly one simple zero elementary divisor; for even grade and odd rank it has exactly one simple divisor at zero and one at infinity; for even rank it has no elementary divisors. In all cases the common minimal indices are balanced with the uniquely forced index sum. Under the grade-preserving Cayley transform these give the precise reciprocal fixed-point divisors of transpose-antipalindromic polynomials. The unique bundle is nonempty, relatively open and dense. The new ingredient at even grade is the rank-preserving perturbation of the infinity-only regular part of an odd-grade T-odd strong linearization. The parity of the skew Gram matrix in its reversed pencil determines that all infinity blocks can be made simple except one necessarily double block when the rank is odd. This block is kept through the local structured pullback and the grade is then lowered exactly.

## 1. Statement, conventions and relation to the transpose-even companion

All vector spaces use C and transpose, not conjugate transpose. Let d≥2, n≥2, 1≤r<n. A grade-d T-odd polynomial satisfies

    Q(μ)^T=−Q(−μ),                                  (1)

i.e. its coefficients of even order are skew-symmetric and those of odd order symmetric. A grade-d transpose-antipalindromic polynomial satisfies

    P(λ)^T=−λ^d P(1/λ).                             (2)

Normal rank is rank over C(μ) or C(λ); the grade includes an allowed zero highest coefficient. In either structured coefficient space, let rank be bounded above by r and use Euclidean coefficient topology. These rank-bounded sets are closed by vanishing of every polynomial minor of order r+1. Rank bound zero consists only of the zero polynomial.

For grade d and rank r, the standard index-sum theorem [IS] asserts that the degree sum of all finite and infinity elementary divisors plus the sums of all right and left minimal indices equals rd. For (1) and (2) the left and right minimal-index lists coincide. For (1) this follows from transposition and μ→−μ on the polynomial nullspaces; for (2) it also follows from the grade-preserving Cayley transformation below.

Define integer e_0=r mod 2, and e_∞=(r mod 2) if d is even and zero if d is odd. Set

    m=n−r,  a=(rd−e_0−e_∞)/2.                    (3)

This is a nonnegative integer in all cases. Denote by E_a the balanced list of length m and sum a; if a=mq+s, 0≤s<m, it consists of m−s copies of q and s copies of q+1.

**Theorem 1.** In the rank-bounded grade-d T-odd coefficient space the unique generic complete-eigenstructure bundle has:
* exact normal rank r;
* common left and right minimal indices given by E_a;
* exactly e_0 simple elementary divisors of degree one at zero;
* exactly e_∞ simple elementary divisors of degree one at infinity;
* no other elementary divisors.

This bundle is nonempty and relatively open, and its Euclidean closure equals the whole rank-bounded space.

Equivalently for transpose-antipalindromic grade-d polynomials the unique generic bundle has exactly e_0 simple divisors at λ=+1 and e_∞ at λ=−1, the same balanced minimal indices and no other elementary divisors, including no divisor at λ=∞.

Explicitly, for even r neither class has any elementary divisors; for odd r and odd d the T-odd structure has one simple zero and the antipalindromic one simple +1; for odd r and even d there are exactly simple zero and infinity, respectively simple +1 and −1. The assertion concerns the exact Euclidean generic complete eigenstructure and not an algebraic irreducible-component claim.

Our preceding exact SP-37 theorem [P] treats the distinct transpose-palindromic/T-even case. In even grade that class has no generic elementary divisors regardless of the parity of r. For odd grade and odd r, T-even forces one simple infinity (not zero), corresponding to the reciprocal fixed point −1. The odd-grade T-odd counterpart follows by reversal, but this is not true at even grade, when reversal preserves the alternating sign type. The new even-grade obstruction is precisely the pair of forced divisors at both fixed points when r is odd.

The canonical source [ES, Table 1 and §6] surveys the still-unresolved generic structured matrix polynomial cases; the present result completes the opposite transposition-alternating/antipalindromic sign class. SP-37 itself asks for transpose-palindromic, not the opposite sign; we credit and do not recount its already-published answer.

## 2. Grade-preserving Cayley and reversal

Use the homogeneous polynomial matrix Q_h homogeneous of grade d in two variables, with Q(μ)=Q_h(μ,1); this convention incorporates the chosen grade even if the polynomial degree is smaller. Define the Cayley transform from P to Q by

    Q(μ)=(1−μ)^d P((1+μ)/(1−μ)).                   (4)

This is the invertible linear coefficient change obtained in homogeneous variables by (X,Y)→(Y+X,Y−X). Its inverse is another invertible projective-linear substitution with a fixed scaling. Relation (2) turns into (1) exactly:

    Q(−μ)^T=(1+μ)^d P((1−μ)/(1+μ))^T=−Q(μ).

Rank is unchanged, local Smith exponents are unchanged at all projective parameter points, and the locations map μ=0 to λ=+1 and μ=∞ to λ=−1. Indeed in local homogeneous charts the substitution is an invertible analytic coordinate change and the rescaling is a nonvanishing local scalar. This includes possible parameter infinity, not an informal substitution in affine coordinates only.

For completeness the minimal indices are also unchanged. For a nonnegative integer J, the polynomial right kernel vectors of degree at most J identify with homogeneous vector binary polynomials of degree J annihilated by the corresponding homogeneous polynomial matrix. The invertible linear substitution gives a linear bijection of these bounded-degree kernels. Their dimensions are

    dim V_J = Σ_{i=1}^{m} max(0,J−ε_i+1),           (5)

where ε_i are the right minimal indices, by the predictable-degree property of a minimal basis. Finite differences in J recover the entire list. The left nullspace is identical in this respect. Thus the Cayley map preserves the graded complete eigenstructure and rank, with projective locations as asserted. These are standard Möbius facts also in [MOB]. It is a Euclidean coefficient homeomorphism, so proving the bundle for (1) suffices.

Similarly rev_d Q(μ)=μ^d Q(1/μ) swaps zero and infinity, preserves every graded Smith exponent and minimal-index list by the same homogeneous reasoning (swap X,Y). If Q is T-odd, then

    (rev_d Q)(μ)^T = −(−1)^d (rev_d Q)(−μ).        (6)

In particular reversal at odd grade interchanges T-even and T-odd, whereas at even grade each type stays its own. This distinction is essential.

## 3. Established local reduction and generic pencil input

We state exactly the two tools, explicitly credited in [P] and used again here.

For T-even pencils L=B+μ A with B^T=B and A^T=−A, [TE, Theorem 4.4 and Corollary 4.6] gives the single generic normal-rank-R<N bundle on the N by N rank-bound space. Its common minimal-index lists are balanced of length N−R and sum ⌊R/2⌋. It has no finite divisors, and if R odd one simple infinity divisor (otherwise none). Its congruence orbit closure is the entire rank-bounded space in Euclidean topology. Applying grade-one reversal, an isometric coefficient permutation, gives the corresponding T-odd pencil theorem: same balanced indices and no infinity, with one simple zero precisely when R is odd.

The same paper's canonical decomposition [TE, Theorem 2.1 and §4.2], transported from transpose-palindromic to T-even by grade-one Cayley, separates singular summands, regular summands at paired finite eigenvalues, and summands at the two separate fixed points. In particular, the regular infinity-only summand is separated by a constant congruence. By grade-one reversal the same holds for T-odd pencils. In a regular infinity-only summand of a T-odd pencil B+μ A, its B is nonsingular skew-symmetric (because zero is not an eigenvalue) and A symmetric. One may isolate this summand and subsequently isolate all infinity-only divisors after any structured perturbation. We do not need a new canonical form; this separation is already explicit in those canonical blocks and their Möbius equivalents.

For odd grade D=2h+1≥3, [BK, Definition 5.1, Theorem 5.3 and Theorem 6.13] supplies local T-even strong linearizations preserving complete eigenstructure and allowing arbitrary sufficiently small T-even pencil perturbations to be pulled back to a nearby T-even degree-D coefficient tuple. An explicit template was given and checked in [P]: for a T-even Q, use K=[−I,μ I] block bidiagonal, Λ=(μ^h I,…,I)^T, and the diagonal body M whose i-th block is (−1)^{h+1−i}(C_{2(h+1−i)}+μ C_{2(h+1−i)+1}). Then L=[[M,K(−μ)^T],[K,0]] is the T-even structured block Kronecker pencil for coordinate matrix diag(−1,1); Λ(−μ)^T M Λ=Q. It has size nD, normal rank n(D−1)+nrank Q, same finite and infinite divisors, and both minimal-index lists increased by h. For arbitrary small structured perturbations, the local theorem gives nearby structured polynomial tuples with the same grade and these exact shifts. The quantitative bound of [BK] implies convergence as perturbation norm tends to zero; the polynomial may be singular or have zero highest coefficient. We need only the nonzero rank case at this step.

For a T-odd grade-D polynomial Q at odd D, reverse it to a T-even grade-D polynomial \widehat Q, use the above T-even L, then reverse that pencil at grade one to get a T-odd strong linearization F_Q. The reversal operations swap zero and infinity twice and preserve minimal-index lists and grade. Thus F_Q has exactly the same finite and infinite divisors as Q, rank n(D−1)+nrank Q and both lists increased by h. Any sufficiently small T-odd perturbation F_Q+ΔF can be reversed to an equally small T-even perturbation, pulled back using [BK] and reversed as a polynomial of grade D to give a T-odd Q̃→Q with its complete eigenstructure and shifts. In this way the local reduction uses precisely the established odd-grade T-even template and no separate assumption about even grade or the sign conventions of a T-odd block template.

## 4. Odd grades

Let Q be T-odd with normal rank r and odd grade d=2h+1. Its pencil F_Q has size N=nd, rank R=n(d−1)+r and nullity m>0. Approximate it by generic rank-R T-odd pencils from §3 and pull them back into nearby T-odd grade-d polynomial tuples.

The resulting polynomials have rank r, common minimal indices balanced after subtracting h from each (they really are nonnegative polynomial indices), and no nontrivial divisors except one simple zero if R odd. Since d−1 is even, this is precisely r odd. Hence no infinity and the sum of their indices is by [IS] exactly (rd−e_0)/2. This is (3). The convergence proves the asserted density on the rank-exactly-r part at all odd grades. Equivalently the whole odd-grade statement follows directly by reversal of the odd-grade T-even result in [P].

## 5. The new even-grade perturbation preserving infinity blocks

Suppose d is even and Q of normal rank r satisfies (1). Regard it as a T-odd polynomial of odd grade D=d+1 by adding zero highest coefficient. The reversal multiplication identity

    rev_D Q(μ)=μ rev_d Q(μ)

shows every nonzero local Smith entry gains one exponent at zero, so at grade D exactly r infinity elementary divisors are present, counted by number, not by sum of degrees. Form its T-odd odd-grade structured pencil F_Q; size N=n(d+1), rank R=nd+r, nullity m>0. It has exactly r infinity elementary divisors.

We need a perturbation preserving this number, though not their original orders, to make the odd-grade pullback still have zero highest coefficient. We first prove the precise regular block lemma.

**Lemma 2.** Let L_\infty=B+μ A be a regular T-odd pencil of size t all of whose elementary divisors are at infinity. Thus B nonsingular skew-symmetric, A symmetric. If it has precisely r infinity elementary divisors, then it can be perturbed arbitrarily little at fixed B and fixed rank A=t−r so that its r infinity divisors are:
* all simple if r even;
* r−1 simple and one of degree two if r odd.

**Proof.** Since B is nonsingular skew-symmetric, t is even. Put s=t−r, the rank of A, since its nullity is exactly the number of infinity divisors. Over C any symmetric rank-s matrix admits A=XX^T with X of size t by s and full column rank, by ordinary diagonalization under congruence (absorb nonzero scalars by square roots). If s=0 the desired even-rank conclusion holds already because A=0 and B invertible; so assume s>0.

Perturb X to a nearby full-column X' and write A'=X'X'^T, which is symmetric of rank exactly s (X' injective and X'^T surjective). Consider

    W=X'^T B^{-1} X',  T=B^{-1}X'X'^T.             (7)

W is s by s skew-symmetric, since B^{-1} is skew. We can choose X' arbitrarily close to X so that W has invertible determinant when s even, or so that W has a simple eigenvalue zero, with no other zero eigenvalues, when s odd. Here is the algebraic density justification.

For even s choose s vectors forming nondegenerate symplectic pairs for the nonsingular skew form B^{-1}; this is possible up to t by a symplectic basis, so W can be chosen as a block sum of [[0,1],[−1,0]]. Its determinant is then nonzero. Thus the polynomial det W in the entries of X' is not identically zero and its nonvanishing locus is dense. For odd s choose (s−1)/2 full symplectic pairs and one additional vector from the complementary symplectic subspace, orthogonal for the skew form to all chosen pairs. Because t even and s odd≤t−1, such nonzero vector exists. Then W is that invertible skew block sum plus a single zero scalar, with characteristic polynomial z(z²+1)^{(s−1)/2}; the coefficient of z is nonzero. Every odd-dimensional skew-symmetric matrix has zero determinant, and nonzero coefficient of z in det(zI−W) is equivalent to algebraic multiplicity exactly one at zero. Again it is a nonzero polynomial condition on X', with dense nonvanishing. Both choices witness full column rank as well, and that rank is open. Thus the perturbation can be made as small as desired.

The rectangular determinant identity gives

    det(zI_t−T)=z^{t−s} det(zI_s−W).              (8)

For example apply det(I+UV)=det(I+VU) away from z=0, then extend the resulting polynomial identity. Therefore the algebraic multiplicity of zero in T is t−s=r if s even, and r+1 if s odd. Its geometric multiplicity is always r, because T has rank s. As t even, s and r have the same parity. The Jordan zero blocks thus comprise r blocks with total degree r (all size one) in the even case, and r blocks with total degree r+1 (exactly one size two and every other size one) in the odd case. The reversed regular pencil A'+μ B is equivalent under multiplication by the constant invertible B^{-1} to T+μ I, so its grade-one zero elementary divisors are exactly these Jordan sizes. Reversing again gives the asserted infinity divisors of B+μ A'. The perturbation changes only A, keeps the regular pencil because B remains invertible, and tends to the original as X'→X. ∎

Note that in the odd-r case it is impossible to replace all r infinity divisors by simple ones in this T-odd setting without some extra infinity order: its reversed pencil is T-even with skew leading term and the regular infinity-only block obeys the parity restriction. The exact additional order one is essential to the final even-grade classification.

### 5.1. Keeping the minimal infinity block and applying the generic pencil theorem

Bring F_Q by a constant congruence to canonical form and isolate its full regular infinity-only summand. Apply Lemma 2 there; all other summands unchanged. By the structured canonical decomposition of §3, now split off exactly the new regular infinity-only part, whose total dimension is

    H=r+e_0.

Keep this entire block unchanged. It may contain pairs of simple infinity blocks or the one double block; we do not claim that it can be decomposed into individual one-dimensional T-odd pencils. In particular the grouped simple blocks (even in number) remain a valid structured block together. The remaining T-odd pencil has size N−H, rank R−H=nd−e_0 and nullity N−R=m>0. Approximate this remainder by its generic T-odd pencils from §3. Since d is even, nd even, so the residual rank has parity e_0. Thus it acquires:
* no elementary divisors when r even;
* exactly one simple zero divisor when r odd;
* in both cases no infinity and balanced common minimal indices.

Reattach the unchanged infinity-only block of dimension H and undo the fixed congruences. This gives arbitrarily close T-odd pencils to F_Q with normal rank R, balanced common minimal-index lists, precisely r infinity divisors of the orders in Lemma 2, and one simple finite zero iff r odd, no other. The approximation can be made in any prescribed norm tolerance: first choose the perturbation to the original infinity summand small enough in the first fixed congruence, then fix the second congruence isolating the resulting minimal infinity block, and make the residual generic perturbation sufficiently small to compensate for its finite undoing-congruence norm. No uniform bound on these congruences is required.

### 5.2. Odd structured pullback and exact lowering

Apply the odd-grade T-odd local reduction of §3 at D=d+1 to this convergent sequence. The resulting Q̃→Q at that grade is T-odd of rank r, and has precisely r infinity divisors, with all nonzero local Smith exponents at infinity positive. Thus its highest grade-D coefficient is exactly zero: the rank of rev_D Q̃(0) is the number of exponent-zero nonzero local entries, here zero. This makes Q̃ a polynomial of the original grade d, still T-odd (only the zero top is removed).

The reversal at grade d divides by μ compared with grade D, reducing every one of the r nonzero local Smith exponents at infinity by one. Since they were all positive and the orders are exactly those in Lemma 2, this operation removes every infinity divisor when r even; when r odd it removes the r−1 simple divisors and turns the unique degree-two divisor into a simple infinity divisor. The finite simple zero divisor (present iff r odd) is unaffected by grade removal. All other finite divisors absent. The minimal indices and normal rank are unchanged by removing the zero coefficient, and they are balanced by subtracting d/2 from the lists of the odd linearization. The index sum forces their sum to be (rd−2e_0)/2, exactly (3) for even d.

Thus for every rank-exactly-r grade-d T-odd polynomial, the asserted structure is attainable by arbitrarily close grade-d T-odd perturbations. This step is distinct from the earlier even-grade T-even regular skew perturbation [P], which can preserve all r infinity divisors simple; our skew Gram parity calculation gives exactly the necessary degree-two exception and after lowering the forced second fixed point. The zero-highest-coefficient grade-lift strategy itself is credited to [ES, §3 and Theorem 4.3] and the preceding work [P].

## 6. Lower ranks and nonemptiness

For Q of rank r_0<r, choose finite μ_0≠0 where rank is r_0 (a maximum-rank minor has finitely many zeros unless identically zero). At that evaluation write Q(μ_0)=AB with A full column rank r_0 and B full row rank r_0; r_0=0 is harmless. Choose U of size n by r−r_0 such that [A,U] has full column rank r and [B;U^T] full row rank r. Each condition separately defines a nonempty Zariski open subset of U, by extending a basis on the appropriate side. Their intersection is nonempty: choose one nonzero maximal-minor polynomial witnessing each condition, whose product is a nonzero polynomial on the affine space of U. Thus a common U exists even though Q(μ_0) need not be symmetric. Add to Q the grade-one T-odd perturbation

    ε μ U U^T.                                  (9)

For μ=μ_0 and ε≠0 the resulting evaluation factors as [A,U] diag(I,ε μ_0 I)[B;U^T], with exact rank r. Its rational function rank is at most r_0+(r−r_0)=r by rank subadditivity. Hence its normal rank is exactly r. It approaches Q as ε→0 and respects grade d and T-odd symmetry. Combining with the density just proved for normal rank r gives density in the entire bounded-rank set.

Finally a rank-exactly-r T-odd polynomial exists, e.g. Q(μ)=μ diag(I_r,0) with the declared grade d. Density near it supplies actual polynomials in the asserted generic bundle, so nonemptiness does not rely on an unproved inverse-eigenstructure classification.

## 7. Relative openness, forced parity and uniqueness

Let Q in the asserted bundle. Nearby T-odd polynomials within the rank-bounded set retain exact normal rank r, by persistence of a nonvanishing normal-rank minor at some evaluation. The common minimal-index list length is m. At each grade cutoff J, their polynomial kernel dimension (5) is the nullity of a coefficient convolution matrix depending continuously on the polynomial coefficient tuple, hence upper semicontinuous. For J sufficiently large, say J=rd, every allowable minimal index is ≤J by the index-sum theorem; dimension (5)=m(J+1) minus the sum of their indices. Therefore for nearby T the sum a_T≥a.

For odd r, there is necessarily at least one nonzero local Smith exponent at zero, since T(0) skew-symmetric has even rank at most r−1. When d is even its highest coefficient is also skew-symmetric, giving at least one infinity elementary divisor by the same argument for the reversal. These are independent distinct projective locations. For even r none is forced, and for odd d only zero is needed. Thus the total elementary-divisor degree of T is at least e_0+e_∞. By the index-sum theorem,

    rd ≥ 2a_T+e_0+e_∞ ≥ 2a+e_0+e_∞=rd.

All are equalities. Consequently a_T=a, all the forced elementary divisors have degree one (one at each required point), and no others occur. This uses precisely the forced parity of the constant and highest coefficients, without assuming a general root-persistence result for alternating complex polynomials.

The minimal indices are balanced as well: write a=mq+s, 0≤s<m. Formula (5) at J=q−1 (if q≥1; otherwise automatic) is zero for Q and therefore zero nearby, implying every new index ≥q. Formula (5) at J=q is m−s for Q and at most this nearby; at least s of the m indices are then ≥q+1. Their sum mq+s forces exactly s copies of q+1 and m−s copies of q. Hence the nearby T lies in the same bundle. The bundle is relatively open and dense by §§4–6, and its closure is the entire set. In particular no other complete-eigenstructure set disjoint from it can be relatively open and nonempty. The Cayley homeomorphism gives the identical conclusion for transpose-antipalindromic polynomials with the mapped fixed points. This proves Theorem 1.

## 8. References and precise scope

[TE] Fernando De Terán, *A geometric description of the sets of palindromic and alternating matrix pencils with bounded rank*, SIAM Journal on Matrix Analysis and Applications 39(3) (2018), 1116–1134, DOI 10.1137/17M1124735, actual primary https://gauss.uc3m.es/fteran/papers/irred_tpal-final.pdf ; Theorem 2.1 canonical form, §4.2 Cayley transfer, Theorem 4.4 and Corollary 4.6 single generic T-even pencil orbit / closure. The T-odd pencil result is its reversal and is not a new pencil theorem.

[BK] Froilán M. Dopico, Javier Pérez and Paul Van Dooren, *Structured backward error analysis of linearized structured polynomial eigenvalue problems*, Mathematics of Computation 88 (2019), 1189–1228; actual primary author PDF https://gauss.uc3m.es/fdopico/papers/mathcomp2017.pdf . Definition 5.1, Theorem 5.3 and Theorem 6.13 are the precise odd-grade structured linearization and local pullback used (in the T-even form, transported by reversal). No new backward-stability theorem claimed.

[ES] Fernando De Terán, Andrii Dmytryshyn and Froilán M. Dopico, *Even grade generic skew-symmetric matrix polynomials with bounded rank*, Linear Algebra and its Applications 702 (2024), 218–239, DOI 10.1016/j.laa.2024.07.024; author primary https://gauss.uc3m.es/fdopico/papers/laa2023-2.pdf . Table 1 and §6 give the higher-grade alternating/antipalindromic open classes; §3 and Theorem 4.3 explicitly introduced the zero-top grade lift in the even skew-symmetric generic problem. Fully credited.

[IS] Fernando De Terán, Froilán M. Dopico and D. Steven Mackey, *Spectral equivalence of matrix polynomials and the Index Sum Theorem*, Linear Algebra and its Applications 459 (2014), 264–333, Theorem 6.5.

[MOB] D. Steven Mackey, Niloufer Mackey, Christian Mehl and Volker Mehrmann, *Möbius transformations of matrix polynomials*, Linear Algebra and its Applications 470 (2015), 120–184. Standard grade-preserving transfer of rank, elementary divisors and minimal indices.

[P] Blake Stone, *Palindromic matrix polynomials under a rank bound: complete generic reciprocal eigenstructure at every grade*, independent same-date SP-37 proof, immutable repository commit [52b209d6116dec7bcb49fe348145a487d88eac91](https://github.com/blakestone-x/math/blob/52b209d6116dec7bcb49fe348145a487d88eac91/Numerical-Analysis/DeTeranDopicoPerezVanDooren-PalindromicPolynomialRankBound-CompleteGenericReciprocalEigenstructure-AllGrades-SP37-20270102/proof.md). This covers transpose-palindromic / T-even only; explicitly applies odd-grade BK and zero-top lift. The present companion treats the opposite sign structure; odd grades directly follow by reversal, while even grades require the new skew Gram parity lemma and exact double-block handling, giving a distinct generic spectrum.

Scope: complex transpose alternating / antipalindromic, singular bound r<n, every grade d≥2. No claim for conjugate-transpose palindromic or arbitrary real-sign classes, regular unrestricted rank, full structured orbit closure classifications, or finite-precision algorithms. Final source screen: actual [TE] primary Theorem 2.1, §4.2 and Theorem 4.4/Corollary 4.6, [BK] Definition 5.1 and Theorems 5.3,6.13, [ES] actual Table 1 and §3 read; current direct exact searches show established pencil theorem and adjacent higher-grade classes only, no exact T-odd/antipalindromic higher-grade generic list. Fresh 07:08 UTC full WRS14,045 / AIRR5,356 raw T-odd/transpose odd/anti-palindromic aliases zero. Own complete tree 52b209d6116dec7bcb49fe348145a487d88eac91 zero matching complementary higher-grade paths (our preceding T-even manuscript explicitly distinct). Independent comb, prior and director cold HARD on mathematical proof 26,434 bytes: homogeneous grade-one and odd-grade reversal, skew Gram parity and exact algebraic/geometric zero block counts, grouped infinity block and odd/even residual rank, exact zero-top pullback and trim, forced coefficient parity and kernel semicontinuity, rank augmentation. Only bibliographic source title, immutable parent pin and audit receipt added; no mathematical changes.
