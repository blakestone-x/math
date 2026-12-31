# Exact balance and Fourier support for mixed affine–toric monomial blocks

Blake Stone — 31 December 2026

## Abstract

Consider a sum of monomials in disjoint variable blocks over finite fields, allowing unrelated exponents, full-field or nonzero-only input variables, coefficients given by arbitrary additive linear maps, and a vector-valued output. We determine its entire nonzero additive Fourier support, equivalently its exact subgroup of translation invariance. Each block is either uniform over its underlying field or has nowhere-zero additive Fourier transform. The criterion for the former is that exactly one input variable ranges over the full field and the joint multiplicative exponents have greatest common divisor one with the order of its multiplicative group. The output system is balanced precisely when the additive images of these uniform blocks span its target. This extends the homogeneous power-sum permutation criterion already obtained by He in answer to Fernando–Kousik's Conjecture 5.23. The proof uses the classical Fourier character test and an elementary multiplicity obstruction in the ring of cyclotomic integers.

## 1. The existing homogeneous result and scope

Let K=F_Q be a finite field of cardinality Q=p^a. A polynomial in k variables is called a permutation polynomial over K in the multivariate sense if every output value in K has exactly Q^{k-1} preimages. Equivalently its law under independent uniform inputs is uniform. We will use the term *balanced* for this property and for the corresponding uniform-output property on an arbitrary finite target.

Fernando and Kousik, *A further study of polynomial g_{n,q} over finite fields*, arXiv:2606.01037v1, define
\[
 \sigma_\ell(x_1,\ldots,x_k)=\sum_{i=1}^k x_i^\ell,\qquad
 g_{n,q}^{(\ell)}=g_{n,q}\circ\sigma_\ell,\qquad\ell\ge1.
\]
In their Conjecture 5.23 they ask whether g_{n,q}^{(\ell)} is balanced over K if and only if g_{n,q} itself permutes K and gcd(\ell,Q−1)=1. This specific conjecture has already been proved by Zixuan He, *Permutation criteria for four exponent families over extensions of the field of four elements and their power-sum compositions*, WRS-P010143 v1 (15 December 2026), Proposition 2.1 and Corollary 2.2. The proof there uses a free-action multiplicity argument for homogeneous powers. We explicitly credit that antecedent and do not claim to be the first to answer Conjecture 5.23.

For perspective, if d=gcd(\ell,Q−1)>1, every nonzero right-hand-side fiber of σ_\ell has cardinality divisible by d, by grouping tuples according to their power images: every nonzero image coordinate has d preimages and every summand tuple with nonzero sum has a nonzero coordinate. Since Q^{k−1}≡1 mod d, balance is impossible. Conversely d=1 gives uniformity of each coordinate power. Composition with a univariate g can be balanced only if g is surjective (hence bijective), in which case it preserves balance. This is the existing homogeneous result, not the new scope here.

Another elementary perspective is additive Fourier: an iid sum has Fourier coefficients equal to powers of the one-summand Fourier coefficients, so uniformity of that sum forces uniformity of the summand. This observation alone does not classify arbitrary heterogeneous sums: different nonuniform distributions can have Fourier zeros in complementary directions. The key additional fact here is that a nonuniform monomial-block law has **no** additive Fourier zeros. This permits a complete mixed-block classification.

## 2. One monomial block

Let s,t≥0 with s+t≥1. Take independent variables
\[
 X_1,\ldots,X_s\sim\operatorname{Unif}(K),\qquad
 Y_1,\ldots,Y_t\sim\operatorname{Unif}(K^\times).
\]
An empty product is one. Choose positive integers e_1,…,e_s, f_1,…,f_t and form the monomial
\[
 U=\prod_{j=1}^sX_j^{e_j}\prod_{j=1}^tY_j^{f_j}.
\]
Define
\[
 d=\gcd(Q-1,e_1,\ldots,e_s,f_1,\ldots,f_t).
\]
This includes Q=2, when d=1. The multiplicative map from (K^\times)^{s+t} to K^\times, with the indicated powers, is a homomorphism with image the unique multiplicative subgroup H of index d, because K^\times is cyclic. Its nonempty fibers all have cardinality
\[
 D=d(Q-1)^{s+t-1}.
\]
Among all Q^s(Q−1)^t equally likely input tuples, the number with U=0 is
\[
 Z=[Q^s-(Q-1)^s](Q-1)^t.
\]
In particular Z=0 if s=0. Every other nonempty fiber has cardinality D and is indexed by h∈H.

**Lemma 1 (one-block dichotomy).** The law of U is uniform on K if and only if s=1 and d=1. In all other cases, its additive Fourier transform is nonzero at every additive character, including the trivial character.

**Proof.** For every additive character ψ:K\to S^1, the unnormalized Fourier sum is
\[
 A(\psi)=Z+D\sum_{h\in H}\psi(h). \tag{1}
\]
Every summand ψ(h) is a root of unity (indeed a pth root), hence an algebraic integer. If A(ψ)=0 then Z/D, a rational number, is an algebraic integer, so Z/D is an ordinary integer.

For s=1 we have Z=(Q−1)^t, so Z/D=1/d. When d>1 this is not an integer and no Fourier zero is possible. When d=1, H=K^\times and the zero-fiber size and every nonzero-fiber size are both (Q−1)^t, so U is uniform.

For s≥2 and Q>2,
\[
 Z/D=[Q^s-(Q-1)^s]/[d(Q-1)^{s-1}].
\]
The numerator is congruent to 1 modulo Q−1, whereas the denominator is a multiple of Q−1>1. Thus Z/D is not an integer. If Q=2, every nonzero variable is deterministically 1 and U=1 only if all s full-field variables are 1. In (1) the numerator is then 2^s−1+ψ(1), with ψ(1)∈\{−1,1\}; this is strictly positive for s≥2. So no Fourier zero occurs either way.

Finally let s=0. The law of U is uniform on H, not on K. Its Fourier sum is D times a sum of |H| pth roots of unity. Since |H| divides Q−1, it is not divisible by p. A sum of N pth roots of unity with N not divisible by p cannot vanish. Indeed, write the sum as P(ζ_p), where ζ_p is a primitive pth root and P has nonnegative integer coefficients of degree ≤p−1, with P(1)=N. If P(ζ_p)=0 then the minimal polynomial 1+X+⋯+X^{p−1} divides P over the rationals. As the degree is at most p−1 and P is nonzero, all its p coefficients must be equal, implying p|N. This contradiction proves the final case. \square

When all variables range over the full field, this specializes to the dichotomy: only a single-variable monomial with exponent coprime to Q−1 can have any additive Fourier zero. A product involving at least two unrestricted variables cannot. Allowing nonzero-only input coordinates gives the more general criterion, in which several nonzero exponents can collectively remedy the multiplicative index of a single full-field variable.

## 3. Mixed block sums into an arbitrary vector space

Let V be a finite-dimensional vector space over F_p. For each i=1,…,k, independently choose a monomial block U_i as in Section 2 over a finite field K_i of characteristic p (different block fields are allowed). Denote its field cardinality by Q_i, its counts of full-field and nonzero-only variables by s_i,t_i, and its gcd of exponents with Q_i−1 by d_i. The coordinates of different blocks are disjoint, so U_i are independent. Fix arbitrary F_p-linear maps L_i:K_i\to V, including zero maps, and c∈V. Define the output
\[
 F=c+\sum_{i=1}^k L_i(U_i).
\]
The domain carries uniform measure on its product of full-field and nonzero-field coordinate sets. Put
\[
 I=\{i:s_i=1,\ d_i=1\},\qquad W=\sum_{i\in I} L_i(K_i)\le V.
\]
An empty sum is the zero subspace. Let μ denote the output law of F; for an additive character χ of V use the Fourier convention \widehat\mu(\chi)=Eχ(F). Write W^\perp for the group of additive characters trivial on W.

**Theorem 2 (exact mixed support and rank).**
1. The Fourier support of μ is exactly W^\perp: \widehat\mu(\chi)≠0 if and only if χ is trivial on W.
2. The full translation-invariance subgroup of μ is exactly W. In particular μ is uniform within each coset of W; it has no translation symmetry by any element outside W.
3. F is balanced onto V if and only if W=V.
4. The quotient output law on V/W has no zero Fourier coefficients.

**Proof.** By independence,
\[
 \widehat\mu(\chi)=\chi(c)\prod_{i=1}^k
             E[(\chi\circ L_i)(U_i)].
\]
The pullback χ∘L_i is an additive character of K_i. By Lemma 1, every factor with i∉I is nonzero. For i∈I the block is uniform over K_i. Its factor is therefore 1 if χ∘L_i is the trivial character and 0 otherwise, by the standard finite character orthogonality relation. Thus the product is nonzero precisely if χ annihilates every L_i(K_i) for i∈I, equivalently if χ annihilates W. The factor χ(c) is never zero. This proves the exact support statement.

Translation of μ by v∈V multiplies its Fourier coefficient at χ by χ(v). Fourier inversion shows that translation preserves μ precisely when χ(v)=1 for every χ in its Fourier support. As that support is W^\perp, this occurs exactly when v∈W: if v∉W, a linear functional V/W→F_p nonzero at v+W gives a character of V that is trivial on W but not at v. This establishes the exact invariance subgroup. Uniformity of a law on the entire finite additive group is equivalent to invariance under all translations, giving the balance criterion. Finally the characters of V/W are precisely the elements of W^\perp via pullback, proving the quotient claim. \square

The same proof works with any finite abelian target group and additive homomorphisms L_i, replacing the vector-space sum by the subgroup generated by the uniform-block images and using the finite double-annihilator property. The F_p-vector version above suffices for polynomial systems over finite fields.

## 4. Consequences for scalar permutation polynomials and orthogonal systems

### 4.1. Mixed diagonal powers

Let all K_i=K and each block consist of one full-field variable to an arbitrary positive power \ell_i. For any nonzero a_i∈K, put S(x)=c+\sum_i a_i x_i^{\ell_i}. Theorem 2 gives
\[
 S\text{ is balanced over }K
 \quad\Longleftrightarrow\quad
 \gcd(\ell_i,Q-1)=1\text{ for some }i.
\]
Zero coefficients are omitted. The criterion remains exact when the noncoprime exponents have different gcds that share no prime divisor, where the homogeneous free-action divisibility proof does not apply. Indeed each nonpermutation power's additive Fourier coefficients are individually nonzero by (1), so no product of them can yield the collective zeros needed for balance.

This gives the mixed-power converse to the sufficient condition that one summand is a permutation, over every prime-power field. The general separated-sum converse over prime fields is already the source's Theorem 5.1, attributed there to prior work; we do not claim that special case. For an arbitrary univariate g:K\to K, composition g∘S is balanced if and only if g permutes K and at least one active exponent is coprime. When all exponents are equal, the existing He homogeneous result is recovered. Local permutation behavior requires every active univariate power to be a permutation and every coefficient to be nonzero, and is different from balance when only some powers permute K.

### 4.2. Disjoint monomials and affine–toric domains

If variables range over the full field and the scalar polynomial is a sum of monomials with pairwise disjoint variable sets, then balance holds exactly when at least one monomial is in a single variable with a coprime exponent and a nonzero coefficient. In particular sums of disjoint product monomials all involving two or more variables can be surjective, but can never be balanced.

On a mixed product domain of full-field and nonzero-field coordinates, the identical statement uses the more general criterion: some block with nonzero coefficient must contain exactly one full-field variable, and the gcd of every exponent in that block with Q−1 must be one. The other block variables may be nonzero-field coordinates. This is a balanced-domain statement rather than the standard full-field polynomial definition.

### 4.3. Orthogonal vector systems

For a vector polynomial system
\[
 F(x)=c+\sum_i v_i U_i(x),\qquad v_i\in K^m
\]
with independent disjoint monomial blocks over the same finite field K, take L_i(u)=v_i u. The additive image sum W is the ordinary K-linear span of those vectors v_i whose blocks satisfy s_i=1 and d_i=1. Thus every output has the same number of preimages if and only if those columns span K^m. In that event the number of preimages of each output is
\[
 Q^{-m}\prod_i Q^{s_i}(Q-1)^{t_i}.
\]
If all variables range over K and there are N total input variables this is exactly Q^{N-m}, the orthogonal-system normalization. More general F_p-linear maps L_i, including trace and Frobenius combinations, are classified by the corresponding F_p image-sum rank criterion. The statement is about exact uniform target fibers, not merely solvability of equations.

## 5. General residue-fiber stability

The algebraic-integer step in (1) also proves a useful general principle. Let f:A→G be any map from a finite equiprobable domain into a finite abelian group. If its multiplicity function has the form
\[
 N(y)=d a_y+\mathbf1_{\{y=y_0\}},\quad d>1,\quad a_y\in\mathbb Z,
\]
then for every additive character χ its unnormalized Fourier coefficient is χ(y_0)+d\sum_y a_yχ(y), which cannot vanish. Otherwise dividing by the algebraic unit χ(y_0) would display the noninteger rational −1/d as an algebraic integer. Accordingly, adding such an independent summand cannot create or remove any Fourier zero of another independent distribution. The nonpermutation power map is the case y_0=0 with d its multiplicative kernel size. The principle survives any additive pushforward homomorphism.

As an elementary application even without block independence after an outer map, suppose an arbitrary function h is applied to transformed coordinates x_1^{e_1},…,x_k^{e_k} over K, where a common integer d>1 divides every gcd(e_i,Q−1). Then the output multiplicity of h is congruent modulo d to a single delta mass at h(0,…,0), because every tuple with a nonzero transformed coordinate has multiplicity divisible by d. Such a law cannot be balanced on K and has nowhere-zero additive Fourier transform. No analogous claim for arbitrary interacting outer functions with common gcd one is made.

## References and exact priority scope

* Neranga Fernando and Bhitali Kousik, *A further study of polynomial g_{n,q} over finite fields*, arXiv:2606.01037v1 (2026), https://arxiv.org/pdf/2606.01037. Actual §5, Theorems 5.1, 5.2, 5.8, 5.9, 5.11, 5.21, Conjecture 5.23 and Remark 5.24. The definition of the power-sum composition appears on PDF page 13, lines1262–1272; the conjecture and reduction appear on PDF page 17. The literal conjecture is not new here.
* Zixuan He, *Permutation criteria for four exponent families over extensions of the field of four elements and their power-sum compositions*, WRS-P010143 v1 (15 December 2026), https://worldresearchstate.com/research/papers/WRS-P010143/v/1/paper.pdf, Proposition 2.1 and Corollary 2.2. Direct homogeneous Conjecture 5.23 proof, explicitly credited in Section 1.
* Zixuan He, *Trace fibers and exact permutation criteria for exponent families*, WRS-P000513 v1 (30 November 2026), https://worldresearchstate.com/research/papers/WRS-P000513/v/1/paper.pdf. Related prior on the source's trace-polynomial families, not the mixed-block Fourier support addressed here.
- Daqing Wan, *Nonvanishing of Polynomial Exponential Sums over Finite Fields*, arXiv:2612.14141v1 (9 December 2026), https://arxiv.org/abs/2612.14141. Actual §1 states the monomial nonvanishing argument using the algebraic integer expression 1+h times a root-of-unity sum; Lemma 2.1 gives the prime cyclotomic trace criterion and Lemma 2.2 treats polynomial symmetries. These are direct antecedents to the one-variable nonvanishing and residue-fiber principles used here, not new contributions. Our mixed affine–toric product-block and vector Fourier-support/rank criterion is distinct.
* R. Lidl and H. Niederreiter, *Finite Fields*, Encyclopedia of Mathematics and its Applications 20, 2nd ed., Cambridge, 1997, §§5, 6.3 and 7.5. Classical additive characters, diagonal-equation solution counts and multivariate permutations/orthogonal systems; in particular the source invokes Theorems 6.33–6.34.
* R. Lidl and H. Niederreiter, *On orthogonal systems and permutation polynomials in several variables*, Acta Arithmetica 22 (1973), 257–265, DOI https://doi.org/10.4064/aa-22-3-257-265. Classical orthogonal-system framework.

The earlier homogeneous result, finite-character orthogonality/inversion and the algebraic-integer test (including Wan's direct monomial result) are classical or explicitly antecedent; no new generic Fourier theorem is claimed. The result here is the explicit complete criterion for heterogeneous affine–toric monomial-block outputs and their full vector distribution support in this class. The exact primary bodies of the two identified WRS papers were compared; neither states this mixed-vector block criterion. Targeted historical and recent monomial, mixed-exponent and vector-system searches found classical frameworks but no matching explicit mixed-block formula. This does not address source Questions 6.1–6.8 about other univariate trace families.
