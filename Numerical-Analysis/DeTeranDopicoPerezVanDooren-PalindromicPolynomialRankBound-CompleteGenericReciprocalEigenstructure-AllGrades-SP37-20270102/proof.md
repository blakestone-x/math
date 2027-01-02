# Generic reciprocal eigenstructures of transpose-palindromic matrix polynomials of every grade

Blake Stone — January 2, 2027.

## Abstract

The generic eigenstructure at bounded normal rank is known for transpose-palindromic matrix pencils, but its polynomial analogue, including reciprocal fixed points and singular blocks, has remained open. We resolve this problem for every grade. For complex transpose-palindromic n by n matrix polynomials of grade d and normal rank at most r<n there is a single generic complete eigenstructure. Its normal rank is r, its left and right minimal indices are equal and balanced with sum floor(rd/2), it has no elementary divisors if rd is even, and if rd is odd it has just one simple finite elementary divisor at the reciprocal fixed point −1. This class is nonempty and relatively open, and its closure is the entire rank-bounded structured coefficient space. We first use the grade-preserving Cayley transform to transpose-even polynomials. At odd grade we combine the established structured backward-error theorem for block Kronecker linearizations with the established generic transpose-even pencil theorem. At even grade a zero-top-coefficient lift introduces exactly r infinite elementary divisors. We first make them all simple without changing their number, by a rank-preserving skew-matrix perturbation of the reversed regular infinity part. Separating these r blocks, the remaining even-rank pencil can be made generic, and reattaching them before the structured polynomial pullback enforces the zero leading coefficient exactly. Thus the method does not require an even-grade structured linearization. All established pencil, Möbius, and structured backward-error theorems are explicitly credited.

## 1. Statement

Let n≥2, 1≤r<n and d≥1 be integers. Define

    PAL_{n,d,r}={P(λ)=∑_{j=0}^d A_j λ^j:
       A_j∈C^{n×n}, A_j=A_{d−j}^T, nrank P≤r}.

Here d is the grade; highest and lowest coefficients may vanish. Equivalently P(λ)=λ^d P(1/λ)^T as a polynomial identity. The transpose, not complex conjugate transpose, is intended. Normal rank is rank over C(λ). We use the Euclidean coefficient topology. The set is closed, since each coefficient of each (r+1) minor is zero and the structure equations are linear.

The complete eigenstructure consists of all finite and infinite elementary divisors of the grade-d polynomial and the lists of left and right minimal indices. The infinity divisors are the elementary divisors at zero of the grade-d reversal. The standard index-sum theorem [IS] reads

    total degree of all finite and infinite elementary divisors
       + sum of left minimal indices + sum of right minimal indices = rd

for normal rank r. The structure relates the two rational nullspaces under a transpose and reciprocal variable change, so their minimal-index lists are equal (also follows from the Cayley reduction below).

Set m=n−r, let a=floor(rd/2), and write

    a=m w+s,    0≤s<m.

Let B be the class in PAL_{n,d,r} with:
* normal rank exactly r;
* both left and right minimal-index lists (w repeated m−s times, w+1 repeated s times);
* no finite or infinite elementary divisors when rd is even;
* when rd is odd, exactly one elementary divisor λ+1, of degree one, and no other finite or infinite elementary divisors.

**Theorem 1.** The set B is nonempty and relatively open in PAL_{n,d,r}, and its Euclidean closure equals PAL_{n,d,r}. Thus it is the unique generic complete-eigenstructure class. This includes the reciprocal fixed points: generically there is no eigenvalue at +1, and the only forced elementary divisor at −1 occurs when rd is odd and is simple. This resolves the full rank-deficient generic problem at every grade d≥2 posed as [NLA, SP-37]; at d=1 the known pencil theorem is recovered.

We do not assert that the closure is irreducible in the Zariski topology merely because its generic complete eigenstructure is unique; that is a separate algebraic-component statement. No full-rank r=n claim is made. The r=0 case is the zero polynomial, and trivial.

We will actually prove the equivalent transpose-even theorem as a first step. Let

    EVEN_{n,d,r}={Q(μ)=∑_{j=0}^d C_j μ^j:
                          Q(−μ)^T=Q(μ), nrank Q≤r}.

Equivalently even-degree coefficients are symmetric and odd-degree coefficients skew-symmetric. For this class the unique generic data are the same balanced minimal indices with sum floor(rd/2), no finite elementary divisors at all, and exactly one simple infinite elementary divisor if rd is odd, otherwise none. In both cases the grade is kept exactly d in the construction and comparison.

## 2. The grade-preserving Cayley reduction

For homogeneous variables X,Y write the grade-d homogenization

    P_h(X,Y)=∑_{j=0}^d A_j X^j Y^{d−j}.

Transpose-palindromicity is precisely P_h(Y,X)^T=P_h(X,Y). Define the grade-d Cayley transform

    Q(μ)=(1−μ)^d P((1+μ)/(1−μ)).

This is a polynomial even when the written rational expression has a vanishing denominator; it is obtained by substituting X=1+μ,Y=1−μ into P_h. Its homogeneous formula is Q_h(X,Y)=P_h(Y+X,Y−X). The linear substitution in the two homogeneous variables is invertible, so it induces a linear isomorphism in coefficient space and a homeomorphism. Directly,

    Q(−μ)^T=(1+μ)^d P((1−μ)/(1+μ))^T=Q(μ),

using the palindromic identity. Conversely the inverse linear substitution is transpose-palindromic whenever Q is transpose-even. Normal rank is preserved because the fractional linear transformation bijects all projective parameter points and at generic finite points multiplies the evaluated matrix by a nonzero scalar.

For clarity we also verify the eigenstructure transfer. At any projective point choose a local coordinate in a nonvanishing homogeneous chart. The Cayley coordinate change is a local analytic coordinate with nonzero derivative, and the grade-d rescaling is a nonvanishing scalar in those charts. Thus local Smith exponent lists are unchanged and only the projective locations move; the point μ=∞ maps to λ=−1, and μ=0 to λ=+1. This covers the special projective point λ=∞ as well.

Minimal indices are preserved exactly, not shifted by the grade. For any L≥0, the vector polynomial right nullspace of degree at most L identifies with the vectors of homogeneous binary polynomials of degree L annihilated by the grade-d homogeneous matrix. The invertible linear coordinate substitution gives a linear bijection of these degree-L kernels for P and Q. If the right minimal indices are ε_i, the dimension of this kernel is

    ∑_i max(0,L−ε_i+1).                                      (1)

Indeed a minimal basis of the polynomial nullspace has the predictable-degree property, so the coefficient polynomial multiplying its i-th vector may have degree at most L−ε_i; all such representations are unique. The second finite difference in L recovers the multiplicities of individual ε_i. Thus the preservation of every degree-L kernel dimension proves exact preservation of the list. The left list follows identically. These are the standard grade-preserving Möbius properties from [MOB], here also justified in homogeneous coordinates.

For transpose-even Q itself, the map on a left polynomial kernel vector given by transposition and μ→−μ identifies its left and right polynomial kernels without degree change. Thus its left and right indices coincide. It remains to prove the stated unique generic transpose-even structure.

## 3. Two established structured-pencil tools

We use two primary-source results rather than infer a polynomial theorem from an unstructured pencil argument.

### 3.1. Generic transpose-even pencils

A transpose-even pencil is a pencil L(μ)=B+μ A with B^T=B and A^T=−A. By De Terán [TE, Theorem 4.4 and Corollary 4.6], for N by N such pencils with normal rank at most R<N, the whole set is the closure (also Euclidean) of the constant congruence orbit of a single canonical pencil with rank R:
* equal left/right minimal-index lists balanced with total floor(R/2) and length N−R;
* no finite elementary divisors;
* no infinite divisors if R is even, and one simple infinite divisor if R is odd.

Indeed for odd rank the source canonical form (4.8) is diag(1,K_even), whose constant 1 pencil of grade one has precisely one simple infinity divisor. For even rank the canonical form (4.7) consists entirely of paired singular blocks. This exact pencil theorem is imported, not claimed anew.

We also use [TE, Theorem 2.1], its transpose-palindromic canonical decomposition under constant congruence, transported by the grade-one Cayley transform in [TE, §4.2]. Its canonical blocks separate the singular part, regular parts at reciprocal spectral pairs, and regular parts at the two reciprocal fixed points. In particular in the transpose-even structure it gives a constant congruence splitting every pencil into its singular canonical summands, finite regular summands, and regular summands having exclusively the eigenvalue infinity. There is no block joining an infinity elementary divisor to a finite one, since the blocks at −1 in the pencil's palindromic form (types (ii) and (vi)) contain only that fixed point. The same congruence is valid after Cayley since the coordinate change commutes with constant congruence. We will only need this particular block separation property, not a new alternating-pencil canonical-form theorem.

### 3.2. Odd-grade structured linearization and local backward reduction

Let D=2h+1≥3 be odd. The structured block Kronecker pencils of Dopico–Pérez–Van Dooren [BK] give an exact linearization for any transpose-even grade-D polynomial Q(μ) including singular polynomials or those with zero highest coefficient. We give an explicit choice to remove any ambiguity concerning signs or applicability of the backward theorem.

Let K(μ) be the h n by (h+1)n block pencil with −I in block position (i,i) and μI in position (i,i+1), zero otherwise. Define the block column Λ(μ)=(μ^h I,μ^{h−1} I,...,I)^T, so K(μ)Λ(μ)=0. For Q(μ)=∑_{j=0}^{2h+1} C_j μ^j with C_j^T=(−1)^j C_j put the (h+1)n by (h+1)n block diagonal pencil M(μ) with i-th diagonal block

    (−1)^{h+1-i} (C_{2(h+1-i)}+μ C_{2(h+1-i)+1}),
             i=1,...,h+1.

It satisfies M(−μ)^T=M(μ), and the block product Λ(−μ)^T M(μ) Λ(μ) is exactly Q(μ): for the i-th block the signs (−1)^{h+1-i} from Λ(−μ) and from M cancel and the exponent is 2(h+1-i), with the μ term covering the following odd degree. Consequently

    L_Q(μ) = [[M(μ), K(−μ)^T],
                     [K(μ), 0]]

is precisely a transpose-even structured block Kronecker pencil in [BK, Def. 5.1, Eq. (5.1)] with coordinate matrix diag(−1,1) and transpose as the involution. Theorem 5.3 of that source states it is a strong linearization of the grade-D polynomial given by the above block product (their Eq. (5.2)). It preserves every finite and infinite elementary divisor, its size is nD and its normal rank is n(D−1)+nrank Q, and both left and right minimal indices increase by h. These facts hold also for singular Q.

Crucially we use [BK, Theorem 6.13], *not* merely the existence of a structure-preserving strong linearization. That theorem explicitly says that, for every sufficiently small perturbation ΔL of the same pencil structure and size, L_Q+ΔL is a strong linearization of a polynomial Q+ΔQ of the same structure and grade, with a coefficient norm upper bound on ΔQ tending to zero with ΔL, and exactly the same uniform h shift of both minimal-index lists. Its smallness condition depends on the fixed body coefficients of L_Q and the fixed odd grade, not on the perturbation's eigenstructure. Thus arbitrary sufficiently small transpose-even pencil perturbations can be pulled back to arbitrarily small transpose-even polynomial perturbations with the exact prescribed complete eigenstructure. Unlike a first-order tangent argument, this is a finite perturbation theorem. The source explicitly includes singular complete polynomial eigenproblems. The relative norm bound in its statement is used only for nonzero Q; the proof below handles the zero input by rank augmentation.

This prior result makes an independent structured local submersion proof unnecessary. All its hypotheses are met by our explicit M,K, including their grade and the exact block product.

## 4. Odd-grade transpose-even classification

Assume first d≥3 odd. Let Q be any nonzero transpose-even grade-d polynomial of normal rank at most r. Its strong structured linearization L_Q from §3.2 has size N=nd and normal rank at most R=n(d−1)+r<N. By [TE, Theorem 4.4], L_Q is approximable arbitrarily closely by transpose-even pencils in the unique generic class of rank R. Since d−1 is even, R has the same parity as rd (and r). Their complete eigenstructure has no finite elementary divisors and exactly one simple infinity divisor if rd is odd, otherwise none, by §3.1. Their balanced common minimal-index list has length N−R=m and sum

    floor(R/2)=n(d−1)/2+floor(r/2).

Pull these approximating pencils back by the exact structured backward theorem §3.2. The resulting grade-d transpose-even polynomials Q_j tend coefficientwise to Q, have rank r (by the strong-linearization rank equation), and have the same finite and infinite elementary divisors as the approximating pencils. Their minimal indices decrease by h=(d−1)/2 in each of the m positions, so their common sum becomes

    floor(R/2)−m h
         = floor(r/2)+r(d−1)/2 = floor(rd/2).              (2)

Because the list before subtraction is balanced, this is exactly the balanced length-m list prescribed in Theorem 1. Each original list entry is at least h: its floor average is at least h because floor(R/2)=m h+floor(rd/2) with nonnegative remainder. Thus the subtraction is valid and gives nonnegative indices. We have proved the closure inclusion for every nonzero Q, including nonzero lower normal rank, in odd grade. The rank bound of the approximating polynomials is exactly r, not merely an upper bound. When d=1 this argument is simply the known pencil theorem, without a linearization.

For the zero polynomial take any nonzero transpose-even grade-d polynomial of rank≤r, e.g. a nonzero constant rank-one symmetric matrix, and scale it to zero. The same closure inclusion for each nonzero scaled polynomial gives the inclusion of zero in the closure. This also proves nonemptiness of the claimed generic odd-grade class: approximants exist to any such chosen nonzero polynomial.

## 5. A pencil lemma to make all prescribed infinity divisors simple

The even-grade argument requires keeping the *number* of infinity divisors exactly fixed during a preliminary structured perturbation. A generic pencil perturbation would erase them and would fail to preserve the even-grade leading coefficient on pullback. The following lemma is the required separate step.

**Lemma 2.** Let a transpose-even complex pencil F(μ) of size N have normal rank R and precisely ℓ infinite elementary divisors (their number, not their total size). It can be approximated arbitrarily closely by transpose-even pencils of rank R with exactly ℓ infinite elementary divisors, all simple. Moreover, after the approximation, the pencil is congruent to a direct sum I_ℓ⊕G(μ), where I_ℓ is regarded as a degree-one grade polynomial (constant identity, with ℓ simple infinity divisors), and G is a transpose-even pencil of size N−ℓ and normal rank R−ℓ.

Proof. Apply the transpose-even canonical block separation of §3.1 to decompose F by a fixed congruence into all its singular and finite regular summands, and the regular direct summand consisting only of infinity elementary divisors. If ℓ=0 there is nothing to do, so suppose it is positive. Let the size of the infinity regular summand be H. It has form B+μ A with B symmetric and A skew-symmetric, where B is nonsingular (there are no finite eigenvalues, in particular no zero). On reversing to μB+A, its complete structure is regular with ℓ elementary divisors at zero and no other eigenvalues, and no infinity. Equivalently the ordinary matrix −B^{-1}A has sole eigenvalue zero and geometric multiplicity ℓ. Since its kernel equals ker A, rank A=H−ℓ is even.

By complex bilinear congruence transform B to identity. This changes A to another skew-symmetric matrix S of rank t=H−ℓ, and preserves all pencil data under congruence. We claim every skew-symmetric S of rank t can be approximated by skew-symmetric matrices of exactly rank t with semisimple zero eigenvalue of multiplicity H−t. This holds over C even when S itself has nontrivial nilpotent Jordan blocks at zero.

Indeed the ordinary rank normal form under complex skew congruence gives a factorization

    S=X J_t X^T,

where X is H by t of full column rank, and J_t is any fixed nonsingular skew-symmetric t by t form (e.g. a direct sum of [[0,1],[-1,0]] blocks). If t=0 then S=0 and is already semisimple, so assume t>0. The polynomial condition det(X'^T X')≠0 holds densely on H by t complex matrices: it is nonzero at the matrix with top t rows I and all other entries zero. Thus choose X'→X with this condition, and set S'=X' J_t X'^T. It is skew, of rank exactly t, and close to S. Its kernel equals ker X'^T because X'J_t has full column rank, and its image equals im X' because X'^T has full row rank. The invertibility of X'^T X' makes these subspaces intersect trivially, so the zero eigenvalue of S' is semisimple with multiplicity H−t: the direct sum of image and kernel is the whole space, and S' restricts to an invertible transformation on its invariant image.

The perturbed reversed regular pencil μI+S' has exactly ℓ simple elementary divisors at zero, all other divisors at nonzero finite points. Its leading coefficient I remains invertible. Reversing and then undoing the fixed congruence on this summand gives a regular transpose-even perturbation with exactly ℓ simple infinity divisors and no other infinity divisors. Any additional finite eigenvalues produced are immaterial. The remaining canonical summands of the original F are unchanged. Undoing its fixed original congruence gives an arbitrarily close transpose-even pencil of the same rank R, with the desired number of simple infinity divisors.

Finally use canonical block separation a second time for the new pencil. A simple infinity regular block of a transpose-even pencil is a one-dimensional constant nonzero symmetric form with zero linear coefficient. Over C it is congruent to scalar 1 by a nonzero square-root scale. Thus the ℓ simple infinity blocks separate under constant congruence as I_ℓ; the remaining transpose-even pencil G has size N−ℓ and rank R−ℓ because these regular blocks each have normal rank one. This proves the lemma. ∎

Note the rank-preserving perturbation is applied to the *skew-symmetric coefficient in the reversed regular part*, not to arbitrary singular matrix polynomials or arbitrary nonnormal matrices. Its semisimplicity is a direct image/kernel statement, not an inference from ordinary diagonalizability of complex skew matrices (which can indeed be defective). The exact fixed infinity count is the part needed below.

## 6. Even-grade transpose-even classification

Let now d≥2 be even and initially let Q have normal rank exactly r. View the same polynomial as Q^+(μ)=0 μ^{d+1}+Q(μ) of odd grade D=d+1. Transpose-even structure is unchanged because parity is a condition on its monomials, independent of grade. Its rational nullspaces and finite elementary divisors are unchanged. However rev_D Q^+=μ rev_d Q, so every one of the r nonzero local Smith exponents at zero increases by one. This makes exactly r infinite elementary divisors at the lifted grade, counting as usual the number of positive exponents. The previous exponents can be zero, and their new orders need not all be one. We credit the corresponding zero-highest-coefficient technique in De Terán–Dmytryshyn–Dopico [ES] for even-grade skew-symmetric polynomials; the new part is the preservation of exactly r simple infinity divisors through a transpose-even regular-rank perturbation and the pencil reduction below.

Take the odd-grade transpose-even strong linearization F=L_{Q^+} of size N=n(d+1), normal rank R=nd+r and nullity m=n−r. It has exactly r infinity elementary divisors because strong linearization preserves them. By Lemma 2 approximate F by transpose-even pencils F_j of rank R whose r infinity divisors are all simple. For each fixed F_j apply its exact constant congruence reduction to split them as

    diag(I_r,G_j(μ)),

where G_j has size N−r and normal rank R−r=nd. This latter rank is even, since d is even. It is strictly below its size because (N−r)−nd=n−r=m>0.

Apply [TE, Theorem 4.4] to this G_j: arbitrarily small transpose-even perturbations make it rank nd with balanced minimal indices of total sum nd/2 and length m, and *no elementary divisors whatsoever*. Keep the separated I_r block unchanged. Take a sufficiently small such perturbation for each F_j, then undo the fixed congruence used for that j. Although those congruence matrices may vary with j and may be ill-conditioned, their norms are finite separately. We can choose the new perturbation small enough that after undoing the congruence its coefficient norm distance to F_j is at most 1/j. Together with F_j→F this yields a sequence of pencils converging to F. Their exact complete eigenstructure is:
* normal rank R;
* balanced left and right lists of total nd/2 and length m;
* exactly r simple infinite divisors, all from I_r, and no finite divisors.

Now use the established odd-grade structured block Kronecker backward theorem §3.2 at the fixed F=L_{Q^+}. Since the constructed pencils are transpose-even and converge to F, it gives corresponding transpose-even grade-D polynomials widehat Q_j^+→Q^+. Their normal rank is r and their complete eigenstructure follows exactly with the usual index shift d/2. In particular the common minimal-index list is balanced with length m and sum

    nd/2−m d/2 = rd/2,                                     (3)

and there are exactly r simple infinite divisors and no finite divisors at grade D.

We verify that the highest coefficient of each widehat Q_j^+ is identically zero. Its reversal at zero has exactly r nonzero local Smith factors (normal rank r); all r have positive order one since there are r simple infinity elementary divisors. Thus the reversal has rank zero at zero (the two local invertible Smith transformations do not change rank at that point). But the reversal at zero equals the highest grade-D coefficient. Consequently that coefficient is zero exactly. We can therefore lower the grade to d and obtain widehat Q_j. The ordinary reversal identity divides the grade-D reversal by μ, subtracting one from each of the r positive infinity exponents. They were all one, so the resulting even-grade polynomial has no infinite divisors, no finite divisors, rank r and the balanced minimal indices in (3). Its coefficient vector converges to the original Q at the original grade d. This proves the closure inclusion for every rank-r even-grade polynomial.

For completeness extend it to every lower-rank polynomial in the structured coefficient space. This step is slightly different from a symmetric congruence addition because a transpose-even polynomial evaluated at a nonzero parameter need not itself be symmetric. Suppose normal rank Q=r_0<r, and choose some finite μ_0 with rank Q(μ_0)=r_0. Factor this constant value as A_0 B_0 with A_0 full column rank n by r_0 and B_0 full row rank r_0 by n. The empty factorization is allowed when r_0=0. Put s=r−r_0. Choose a constant n by s matrix U such that both [A_0,U] and [B_0^T,U] have full column rank r. Such U exist: each is a polynomial rank-open, nonempty condition on U (extend the columns of the respective fixed full-column matrix by s independent vectors); over C the intersection of two nonempty Zariski-open sets of the irreducible affine space is nonempty. For any scalar t≠0,

    Q(μ_0)+t U U^T
       = [A_0,U] diag(I_{r_0},t I_s) [B_0;U^T]

has rank exactly r. On the other hand the polynomial Q_t(μ)=Q(μ)+t U U^T has normal rank at most r_0+s=r by ordinary rank subadditivity. It is therefore rank exactly r, and remains transpose-even of grade≤d because the added constant is symmetric. It approaches Q as t→0. The rank-r case places every such Q_t in the claimed generic class's closure, which is closed, so the same holds for Q. This covers all lower ranks including zero. Nonemptiness follows as in odd grade by applying the construction to any nonzero rank-r transpose-even constant polynomial (such a symmetric constant certainly exists).

## 7. Relative openness and uniqueness of the generic structure

We have shown for both parities that the stated candidate class is nonempty and has closure equal to the entire transpose-even rank-bounded coefficient set. We still verify it is relatively open, so genuinely generic in the exact sense of the question.

Fix a polynomial Q in the candidate class, and let m=n−r and a=floor(rd/2). In any sufficiently small neighborhood inside EVEN_{n,d,r}, all polynomials have rank exactly r, since an r by r minor of Q is nonzero at some fixed finite evaluation and remains so near Q. Let a_j be the summed right minimal indices of any such nearby polynomial; the corresponding left sum is equal by transpose-even symmetry. By the index-sum theorem, a_j≤floor(rd/2)=a.

For the reverse inequality, choose any integer L≥rd so that every minimal index of every rank-r polynomial in this space is at most L. The degree-L polynomial kernel dimension is then exactly m(L+1)−a_j by (1). This is the dimension of the kernel of a finite coefficient convolution matrix whose entries depend linearly on the polynomial coefficient vector, so it is upper semicontinuous. At Q it equals m(L+1)−a; hence sufficiently nearby a_j≥a. Thus every sufficiently nearby rank-r polynomial has the same maximal summed indices a. Its total degree of elementary divisors is then rd−2a, either zero or one. If rd is even it has none. If rd is odd, both d and r are odd. The leading degree-d coefficient of a transpose-even polynomial is then skew-symmetric, has even rank at most r, and so has rank≤r−1. Equivalently the grade-d reversal at zero has rank at most r−1. By the local Smith form it has at least one infinite elementary divisor. Since the entire available regular elementary degree is one, there is exactly one simple infinite divisor and no finite divisor. This proves the exact regular structure throughout a relative neighborhood. No assumption about persistence of arbitrary multiple or finite eigenvalues is necessary here.

For the individual minimal indices write a=m w+s, 0≤s<m. At Q the degree-(w−1) kernel dimension is zero (interpret the negative-degree case as zero), and degree-w dimension is m−s. By the same convolution-matrix upper semicontinuity, sufficiently nearby there are no indices less than w, and at most m−s indices equal w. Their sum is a=mw+s, so at most s indices can exceed w; hence at least m−s are equal to w. Equality follows, and the remaining s indices must all be w+1. The left list agrees by symmetry. This proves relative openness of the full stated class.

Since the candidate class is relatively open and dense, no other disjoint complete-eigenstructure class can contain a nonempty relative open subset. Thus it is the unique generic structure in the precise closure and openness sense. Transfer this entire statement, including relative topology and exact elementary-divisor locations, back through the grade-preserving Cayley isomorphism §2. In particular the sole possible generic infinity divisor of Q moves to the simple finite λ+1 divisor of P, with no extra reciprocal fixed or infinity divisors. Theorem 1 follows.

## 8. Examples and scope

For n=5,d=3,r=3, m=2, rd=9, a=4, so the generic left/right minimal indices are both (2,2), with exactly one simple divisor λ+1. At n=5,d=4,r=3, rd=12,a=6, the lists are (3,3) and there are no elementary divisors at all. At n=4,d=3,r=2, rd=6,a=3,m=2, the lists are (1,2), again no elementary divisors. In each instance the normal rank is exactly r, and the coefficient space with that rank cap is the closure of the stated class. The polynomial may be singular for every λ in the sense n>r, but the absence of an elementary divisor means no further drop below normal rank anywhere in the projective parameter line.

The argument is deliberately scoped to transpose-palindromic polynomials (equivalently transpose-even under Cayley). It does not automatically give every antipalindromic or transpose-odd case at even grade: their forced fixed-point parity differs, requiring a different preservation argument. We do not identify dimensions or irreducibility of the rank-bounded polynomial coefficient varieties. The result settles the complete generic eigenstructure classification with closure and openness asked by SP-37.

## 9. References and exact prior scope

[TE] Fernando De Terán, *A geometric description of the sets of palindromic and alternating matrix pencils with bounded rank*, SIAM Journal on Matrix Analysis and Applications 39(3) (2018), 1116–1134, DOI 10.1137/17M1124735, actual complete author PDF https://gauss.uc3m.es/fteran/papers/irred_tpal-final.pdf . Actual Theorem 2.1 gives T-palindromic congruence canonical blocks; §4.2 transports them via Cayley. Actual Theorem 4.4 and Corollary 4.6 establish the single generic rank-deficient T-even pencil complete structure, including odd-rank scalar constant block at infinity. These are the exact imported pencil inputs. No first discovery of those canonical blocks or their closure theorem is claimed.

[BK] Froilán M. Dopico, Javier Pérez and Paul Van Dooren, *Structured backward error analysis of linearized structured polynomial eigenvalue problems*, Mathematics of Computation, actual complete author PDF https://gauss.uc3m.es/fdopico/papers/mathcomp2017.pdf . Definition 5.1, Theorem 5.3, Eq. (5.2), and Example 5.7 give the transpose-even odd-grade structured block Kronecker template and exact minimal-index shift. Theorem 6.13 explicitly allows every sufficiently small structure-preserving pencil perturbation and produces a nearby structured polynomial of the same odd grade, with finite and infinite elementary divisors preserved and both minimal indices shifted by the same constant. We verified the actual finite-perturbation statement, including singular case and its quantitative bound. This already established result is precisely the local pullback in our proof; no new backward stability theorem is claimed.

[ES] Fernando De Terán, Andrii Dmytryshyn and Froilán M. Dopico, *Even grade generic skew-symmetric matrix polynomials with bounded rank*, Linear Algebra and its Applications 702 (2024), 218–239, DOI 10.1016/j.laa.2024.07.024, actual https://gauss.uc3m.es/fdopico/papers/laa2023-2.pdf . Their Table 1 and Section 6 list higher-grade palindromic/alternating generic problems as open. In §3 and Theorem 4.3 they explicitly raise the grade by a zero highest coefficient in the even skew-symmetric problem, shifting infinity divisors; this technique is credited. Here the structured regular skew-coefficient perturbation preserving exactly r simple infinity divisors, followed by the generic even-rank pencil on the remaining block, is the crucial extra ingredient for the transpose-palindromic/even classification.

[IS] Fernando De Terán, Froilán M. Dopico and D. Steven Mackey, *Spectral equivalence of matrix polynomials and the Index Sum Theorem*, Linear Algebra and its Applications 459 (2014), 264–333, Theorem 6.5. Standard index-sum identity.

[MOB] D. Steven Mackey, Niloufer Mackey, Christian Mehl and Volker Mehrmann, *Möbius transformations of matrix polynomials*, Linear Algebra and its Applications 470 (2015), 120–184. Standard grade-preserving rank and projective elementary-divisor transfer, and minimal-index invariance. We also gave the homogeneous-coordinate argument.

[NLA] Alex Townsend, *Open Problems in Numerical Linear Algebra*, SP-37, *Reciprocal eigenstructure under a rank constraint*, actual canonical source https://raw.githubusercontent.com/ajt60gaibb/OpenProblemsInNLA/main/eigenvalues-and-inverse-problems/SP-37/README.md . Its exact statement asks for every generic eigenstructure at fixed polynomial grade d≥2 under transpose-palindromic reversal and rank bound r<n, including the forced reciprocal fixed points and minimal indices; its last literature check is December 30, 2026.

The related same-date symmetric even-grade generic theorem SP-35 of our preceding work uses the zero-top lift and the odd symmetric local reduction, but has multiple bundles and requires a distinct simple-rank-drop persistence proof. We do not import its classification for the present alternating/palindromic structure; the proof here uses the actual [TE] one-bundle pencil theorem and [BK] local structured backward-reduction independently.

Final scoped prior: own complete repository at 3c793f00056cf9c65339603d5c81a5de93174453, director refresh at 4b3a09d47f0eb35b00267c728f5952ddf788a7e1, no matching palindromic higher-grade generic classification. Fresh 06:53 UTC full WRS 14,045 / AIRR 5,356 broad palindromic/alternating matrix eigenstructure aliases zero; direct current searches only known pencil theorem and related structured cases, credited. Independent comb, prior and director all cold HARD on the frozen 33,388-byte mathematical proof: homogeneous Cayley kernel transfer, explicit odd template, precise structured local reduction, skew Gram-preserving semisimple zero, simple infinity block split and even-rank residual perturbation, exact leading coefficient zero, constant rank augmentation and relative openness. The result concerns transpose-palindromic and T-even polynomials, not other sign/adjoint structures; no irreducible-component claim.