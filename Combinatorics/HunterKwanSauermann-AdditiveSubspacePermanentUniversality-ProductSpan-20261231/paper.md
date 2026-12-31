# Permanental nonvanishing and universality for entries supported on proper additive subspaces

Blake Stone — mathematical research note, 31 December 2026

## Abstract

We extend the nonuniform finite-field permanent theorem of the companion note to entry laws supported on cosets of a common, possibly proper additive subspace H of an odd finite field F. Independence and a uniform Fourier gap are required within H, not throughout F. All maximal permanental minors of an (n−k)×n rectangle with k≥1 fail to vanish simultaneously with probability 1−O(n^{−c}), uniformly in k. For square matrices the full permanent law tends to uniform on F at a polynomial rate if the F_p-linear span of the products hh' with h,h'∈H equals F. This includes every H of dimension strictly greater than half the extension degree, even if the entry law has no nontrivial additive Fourier gap on the ambient field. The result is a further extension of the uniform-entry collision recurrence of Sun–Yang–Zeng and of the nonuniform Fourier-gap theorem in the preceding manuscript.

## 1. Model and precise statements

Let F=F_q with q=p^f, where p is an odd prime. Fix a nonzero F_p-linear subspace H⊂F and 0<δ≤1. We call a law admissible if it is supported on some affine coset a+H, and the law of X−a on H satisfies
  |E χ(X−a)|≤1−δ
for every nontrivial additive character χ of H. The chosen shift does not matter, since changing it within the coset just multiplies each expectation by a unit phase. The coset may differ from entry to entry, and individual laws need not be identical, but the subspace H and uniform gap δ are fixed. For a single fixed law this gap holds for some δ>0 exactly when its support differences generate H as an additive group.

**Theorem A.** For every fixed F,H,δ there exist C,c>0 such that, for every n≥1 and 1≤k≤n, an (n−k)×n random matrix whose entries are mutually independent and admissible has all maximal square permanental minors zero with probability ≤C n^{−c}, uniformly in k and the entry laws. The maximum minor of the empty matrix is 1.

Define H·H to mean the F_p-linear span of the products hh' with h,h'∈H. 

**Theorem B.** If H·H=F, every n×n matrix A with mutually independent admissible entries satisfies
  d_TV(L(per(A)),U_F)≤ C n^{−c}
for constants C,c>0 depending only on F,H,δ. In particular this holds whenever dim_{F_p} H>f/2.

These statements do not require any ambient additive Fourier gap; if H proper, every law on a coset of H has some ambient character of modulus-one expectation. Theorem B asserts a sufficient product-span condition, not its necessity. In general a full-field uniform theorem without any condition cannot hold: for an entry law supported in a proper subfield, every permanent remains in that subfield. No claim is made to resolve all nonuniform distribution assumptions in determinant universality. Fields and gap are fixed.

The original motivation is Hunter–Kwan–Sauermann, *Permanents of random matrices over finite fields*, arXiv:2603.15856v1, §1.1 and Theorem 1.4. They establish partial asymptotic bounds for every nonconstant law on odd prime fields and discuss difficulty extending even the comparison to certain weaker nondegeneracy hypotheses on extension fields. Sun–Yang–Zeng, *Asymptotic Uniformity of Permanents of Random Matrices over Finite Fields of Odd Characteristic*, arXiv:2608.06391v2, Theorem 1.2 and Corollary 1.3, prove the uniform-entry conjecture using their exact square-zero collision recurrence. Our preceding note [C] extends that theorem to general independent entries with a full ambient additive Fourier gap. The present paper gives a different further extension to proper additive subspaces and a product-span mechanism for the final two rows. We recall the needed intermediate estimates to make the new scope auditable.

## 2. Basic admissibility and linear maps

Put h=dim_{F_p}H≥1 and
  α_H=[1+(p^h−1)(1−δ)]/p^h<1,
  α_p=[1+(p−1)(1−δ)]/p<1.
Fourier inversion on the additive group H gives atom bound α_H for every admissible law (translation irrelevant). The difference of two independent admissible variables is admissible, on their difference coset, with the same gap, since the character expectations multiply in modulus. Thus the permitted class is closed under the collision column-differencing operations. All remaining entries continue to be independent because the differing variables use disjoint original entry indices.

If B is an F-linear map of rank r on a vector of independent admissible variables in F, the pivot-column argument gives every atom of BX probability ≤α_H^r. Indeed choose r independent columns and condition on other whole variables; the target equation prescribes at most one tuple of the r whole pivot variables, regardless of any dependence among their F_p-coordinates. This proves the same geometric rectangular bound as in [C].

If M independent admissible variables have a common H, their sum is within (|H|−1)(1−δ)^M/2 in TV of the uniform law on the sum of their cosets. This follows from Fourier inversion on H after the deterministic shifts are removed. If one projects an admissible variable through a nonzero F_p-linear map from H into another additive group, its image law on a coset of the image subspace has the same gap δ, because a nontrivial character of the image pulls back to a nontrivial character of H. The largest atom of the image is at most α_p, since its nonzero image subspace has cardinality at least p. We will use this last assertion in an additive quotient.

## 3. The modified heavy-span recurrence

We use exactly the algebraic setup of [C] and Sun–Yang–Zeng. For n variables put R_n=F[x_1,...,x_n]/(x_1²,...,x_n²), and encode independent rows of entries as linear forms L_j. The square-free degree-m product L_1⋯L_m records all maximal permanental minors. Define Γ(n,k) as the supremum, over admissible independent (n−k)×n entries, of the probability that the product vanishes, with Γ(n,n)=0. The multiplication rank argument from [C, §3] gives
  Γ(n,k)≤α_H^{k+1}/(1−α_H).                                       (1)
We repeat the relevant details: a nonzero homogeneous element G of degree d has a nonzero coefficient at some x_S, and the n−d vectors x_iG for i∉S are independent by inspecting coefficients x_{S∪{i}}. The probability of a first vanishing when multiplying a fresh row is bounded by the rank atom estimate of §2, α_H^{n−d}. Summing until d=n−k−1 proves (1).

For fixed 1≤k<n expose the initial G=L_1⋯L_{n−k−1}. Define U=(R_n)_1/ker(u↦uG), v_i=x_i+ker, and s=dim_F U. When G≠0 we have s≥k+1≥2; the coordinate classes v_i satisfy a common nonzero F-valued homogeneous quadratic Q on U. Specifically choose S with nonzero coefficient c_S in G and two distinct a,b outside S. The coefficient of x_{S∪{a,b}} in u²G defines Q on the quotient, since elements of the kernel multiply G to zero. Then Q(v_i)=0 for all i and Q(v_a+v_b)=2c_S≠0. This is Sun–Yang–Zeng's quadratic mechanism, using odd characteristic.

Write D=n^{-2}Σ_{i,j}1{v_i=v_j}. We show constants a<1,C_0,η>0 such that, uniformly for every realization G and every admissible independent last row,
  P(LG=0|G)≤aD+(1−a)1{G=0}+C_0 n^{−η}.                          (2)
If G=0, D=1 and the assertion is immediate. For G≠0 and s>(log n)/(2 log q), the F-linear rank atom bound gives O(n^{−η_0}) for η_0=−log α_H/(2 log q)>0.

Assume instead s≤(log n)/(2 log q). Let M=ceil(C_1 log(n+1)), with C_1 sufficiently large that the M-term H-mixing error of §2 is O(n^{−3}), including δ=1 where it is zero. Call a class v heavy if its multiplicity among the n indices is at least M. There are at most q^s≤√n classes, hence the total heavy proportion m obeys
  m≥1−M/√n=1−o(1).                                                 (3)
For sufficiently large n this is positive. The finitely many small n can be absorbed into the constants in (2).

The key distinction from [C] is the choice of heavy span:
  W=Σ_{heavy v} H v ⊂ U,
where the sum is a sum of F_p-linear subspaces; let r=dim_{F_p}W. Thus r≤fs=O(log n), and W need not be F-linear. Select at most r heavy classes whose subspaces H v together span W: greedily add a class each time it enlarges the current span, increasing dimension by at least one. Zero classes need not be selected. There is no requirement that these subspaces be disjoint or linearly independent. Sum the independent last-row variables within each selected heavy class. By §2 each sum is within O(n^{−3}) of uniform on its coset of H. Multiply by the associated vector and add the selected sums. The uniform measures on the resulting cosets of the subspaces H v convolve to uniform on one coset of W. Indeed the sum from the Cartesian product of these additive subspaces onto their sum is a surjective group homomorphism with all fibers the same cardinality. Deterministic shifts translate its result, and TV is at most the sum of the individual errors. The resulting selected sum Y therefore has TV error E≤C r n^{−3}=O(n^{−2}) from the uniform law on a fixed coset of W. It is independent of all variables in unselected classes.

Conditioning on the outside variables gives a zero probability at most p^{-r}+E; if the outside sum does not land in the opposite fixed coset of W, it is zero exactly since the selected sum lies in its prescribed coset. This support statement is exact, not just approximate. We next obtain a strictly improved factor relating this conditional atom to the collision density.

Fix h_0∈H nonzero and let W'=h_0^{-1}W, an r-dimensional F_p-subspace of U. Every heavy v lies in W' because h_0 v∈W. Write N_h for the number of distinct heavy classes; by Cauchy–Schwarz on their multiplicities,
  D≥m²/N_h.                                                       (4)
Consider two cases.

* If Q does not vanish identically on W', choose an F_p-linear functional ℓ:F→F_p such that ℓ∘Q restricted to W' is nonzero. For example choose any vector in W' with Q nonzero and choose ℓ detecting its value. In linear F_p coordinates on W', this is a nonzero polynomial of total degree at most two; the field F_p has p>2. The elementary zero bound gives at most 2p^{r−1} zeros, so N_h≤2p^{r−1}. The bound follows by induction on the number of variables, as in [C, §3], or elementary Schwartz–Zippel. All heavy v are zeros. Thus p^{-r}≤(2/p)m^{-2} D and the conditional zero probability has that upper bound plus E.

* If Q vanishes identically on W', at least one v_j lies outside W'. Otherwise all v_i would be in W', hence so would v_a+v_b, contradicting Q(v_a+v_b)≠0. This index is necessarily unselected (its class is not heavy). The additive quotient π:U→U/W has π(H v_j) nonzero, since h_0 v_j∉W. Conditional on every outside variable except this whole variable, the probability that the outside sum lies in the opposite fixed W-coset is at most α_p, by the projected atom estimate of §2. Using independence of the selected sum from outside variables, the overall zero probability is at most p^{-r}α_p+E. Since all heavy classes lie in W', we have N_h≤p^r, giving p^{-r}α_p≤α_p m^{-2}D by (4).

Again r=0 is harmless: the first case cannot occur (Q homogeneous), and the second supplies a nontrivial quotient variable. Set a_0=max(2/p,α_p)<1 and take a strictly between a_0 and 1. For large n, (3) gives a_0m^{-2}≤a. Both cases prove (2) with an error O(n^{−η}) for η=min(η_0,1). The large-rank case and G=0 were already proved. This proves the bound uniformly, with constants depending only on F,H,δ. Note that no random variable has been split into independently conditioned F_p-coordinate parts at any step.

For i≠j, the collision v_i=v_j is equivalent to (x_i−x_j)G=0. The Sun–Yang–Zeng identity
  Ann(x_i−x_j)=(x_i+x_j)R_n,   R_n/(x_i+x_j)R_n≅R_{n−1}
therefore identifies the event with vanishing of the image product in n−1 variables, where each row has its i,j coefficients replaced by their difference in one variable. The identity follows by expanding A+x_iB+x_jC+x_ix_jE as in [C, §4]; its quotient presentation is simply x_j=−x_i. By §2 the merged entries remain independent and admissible on H-cosets. There are n−k−1=(n−1)−k rows, so the collision probability is ≤Γ(n−1,k). Hence E D≤1/n+Γ(n−1,k), and P(G=0)≤Γ(n,k+1). Taking expectations and suprema of (2) yields
  Γ(n,k)≤aΓ(n−1,k)+(1−a)Γ(n,k+1)+C_2 n^{−η}.                     (5)
Here η can be reduced to absorb 1/n.

Exactly as in [C, §5], iterate (5) for t≤n/2 steps or until the diagonal. At each step choose n→n−1 with probability a and k→k+1 with probability 1−a. The accumulated error is O(t(n−t)^{−η}). If the path survives t steps, (1) bounds its terminal value, whose expectation is ≤α_H^{k+1}(a+(1−a)α_H)^t/(1−α_H). If the diagonal is reached earlier, the terminal value is zero. Since a+(1−a)α_H<1, taking t=floor(log(n+1)) and absorbing log n into a smaller polynomial power gives, uniformly in all 1≤k≤n,
  Γ(n,k)≤C n^{−c}.                                                 (6)
This proves Theorem A.

## 4. A whole-variable Fourier rank estimate on H

We need a more precise estimate before using the last two rows. Let Z_j be independent admissible variables on H-cosets. Consider an F_p-linear output map given, up to deterministic shifts, by
  T_i(Z)=Σ_j ℓ_{ij}(Z_j−a_j),   i=1,...,R,
where each ℓ_{ij}:H→F_p is linear. Suppose there exists a fixed h_b∈H such that the scalar matrix B_{ij}=ℓ_{ij}(h_b) over F_p has row rank R. Then
  sup_z P((T_i(Z))_{i=1}^R=z)≤α_p^R.                              (7)
The same assertion holds for every subset I of row indices, with exponent |I|, since a subset of independent rows remains independent.

Proof: for such a subset I of size l, take l pivot columns of the scalar matrix B[I,*] so their l×l block is invertible. Fourier inversion on F_p^l bounds the atom probability by
  p^{-l}Σ_{t∈F_p^l} ∏_j |E exp(2πi Σ_{i∈I} t_i ℓ_{ij}(Z_j−a_j)/p)|.
A factor is ≤1−δ if the summed linear form is nonzero on H, and at most one otherwise. At a pivot column j, the linear form is certainly nonzero whenever Σ_{i∈I}t_i ℓ_{ij}(h_b)≠0. By invertibility of the chosen block, as t varies the vector of these l scalar tests runs bijectively through F_p^l. Thus the atom bound is at most
  p^{-l}Σ_{z∈F_p^l}(1−δ)^{|{j:z_j≠0}|}
   =[(1+(p−1)(1−δ))/p]^l.
Translations contribute only phases. This proves (7), with no conditioning on the other F_p-components of any Z_j.

As in [C, §6], (7) also bounds the probability that the output vector has very few nonzero components. If it has at most l=floor(εR) nonzero entries, some R−l coordinates are all zero. A union bound gives ≤binom(R,l) α_p^{R−l}. For sufficiently small fixed ε>0, binary entropy h(ε)+(1−ε)log α_p<0, and the bound is ≤exp(−c_1 R) for c_1>0. This is uniform over such output maps and admissible variables.

## 5. Product span and the square permanent

Assume now H·H=F. Expose the first n−2 rows, G=L_1⋯L_{n−2}, and define the symmetric matrix M over F by M_{ii}=0 and M_{ij}=[x_[n]∖{i,j}]G for i≠j. The two remaining independent rows X,Y give
  per(A)=X^T M Y.                                                   (8)
As in [C, §6], M represents multiplication u↦uG in the x_i basis and complementary monomial basis for degree n−1. Its rank s over F equals the quotient dimension in §3. For this exposure (k=1), the same collision identity gives E D≤1/n+Γ(n−1,1)=O(n^{−c}) after reducing c≤1. Since D≥q^{-s} by Cauchy–Schwarz on all classes, Markov's inequality gives s≥c_2 log n with probability 1−O(n^{−c_3}) for constants c_2,c_3>0; for example use c_2=c/(2 log q).

Fix any nontrivial additive character χ of F. It has the form χ(z)=exp(2πi Tr(a_χ z)/p), where a_χ∈F^× and Tr=Tr_{F/F_p}; the trace pairing is nondegenerate for finite fields. One elementary proof is that Tr is a nonzero linear form (the polynomial Tr(z)=z+z^p+⋯+z^{p^{f−1}} has degree less than q and is not identically zero), and multiplication by a nonzero element is invertible. Thus z↦Tr(a z) ranges injectively over the f-dimensional dual as a ranges over F.

Take an F_p-basis h_1,...,h_h of H. The product span condition implies that the linear forms
  z↦Tr(a_χ h_a h_b z),   1≤a,b≤h,
span the dual of F, since the products span F and trace pairing is nondegenerate. Choose f of them forming a basis of this dual. For each such pair (a,b), form the scalar matrix B^{ab} over F_p with entries B^{ab}_{ij}=Tr(a_χ h_a h_b M_{ij}). Dual-basis reconstruction expresses M as an F-linear combination of these f scalar matrices. Hence
  rank_F M ≤ Σ_{selected pairs} rank_F B^{ab}
            = Σ_{selected pairs} rank_{F_p} B^{ab}.                 (9)
The equality of ranks follows from the nonzero minor characterization over a subfield; all minors lie in F_p. The inequality follows from subadditivity of rank under sums.

Consequently for each χ and each realization of M with s≥c_2 log n, some selected pair (a,b) has scalar rank at least s/f. Take R=floor(c_2 log n/f), and pick R independent rows of that scalar matrix by a fixed deterministic rule. For every selected row index i, set
  T_i(X)=Tr(a_χ h_a (M X)_i).
This is an F_p-linear function of the H-coset variables X_j, up to deterministic shifts. Its entry linear form evaluated at h_b is exactly B^{ab}_{ij}. Therefore the whole-variable Fourier rank estimate (7) and its sparse-output corollary apply conditionally on M: except with probability at most exp(−c_1 R), over X at least floor(εR)+1 of the selected T_i(X) are nonzero. The choice of pair and rows depends on the exposed M and χ only; the row X has not been exposed, so independence and the gap hypothesis remain valid.

Each nonzero T_i(X) means that the additive character z↦χ((MX)_i z) is nontrivial on H, being detected at h_a. Given G,X, the expectation over Y of χ(per(A)) is a product of character expectations of the independent Y_i, by (8). For the detected indices each factor has modulus at most 1−δ, irrespective of its coset shift; others are at most one. Thus averaging over G,X and using the rank failure bound and sparse failure bound gives for each nontrivial χ,
  |E χ(per(A))| ≤ O(n^{−c_3})+exp(−c_1 R)+(1−δ)^{floor(εR)+1}.
Since F,δ are fixed and R is of order log n, this is O(n^{−c_4}) for some c_4>0. If δ=1 the final term is zero. The constants can be uniform over nontrivial χ, because the estimates use only f,p,δ and the common rank lower bound. Fourier inversion on F now bounds total-variation distance from uniform by half the sum of these absolute values, which is O(n^{−c_4}) since q is fixed. This proves the full uniformity (Theorem B).

To prove its dimensional corollary, suppose H·H is proper. Then its annihilator under the nondegenerate trace pairing contains a nonzero a with Tr(a h h')=0 for all h,h'∈H. The symmetric bilinear form (x,y)↦Tr(a xy) is nondegenerate on the f-dimensional F_p-space F. Thus H⊂H^⊥ and dim H≤f−dim H, i.e. dim H≤f/2. Contraposition proves that dim H>f/2 suffices. For example, a hyperplane of F_{p^f} for f≥3 always satisfies Theorem B, despite having proper additive support.

## 6. Scope and attribution

Theorem A requires only a common nonzero additive support subspace and fixed uniform internal gap. Theorem B additionally requires H·H=F, a sufficient condition rather than a classification. If H spans a proper subfield after scaling, distribution may remain confined to a subfield or a scaled subfield, demonstrating the need for some restriction in a full-field uniform theorem. For proper subspaces H whose higher products span F but H·H does not, this paper proves rectangular nonvanishing but makes no assertion about the full square permanent distribution. It also does not assert sharp sparse-array thresholds, diminishing gaps, growing fields, or characteristic 2.

References:
- Z. Hunter, M. Kwan, L. Sauermann, *Permanents of random matrices over finite fields*, arXiv:2603.15856v1, §§1.1, 3, https://arxiv.org/abs/2603.15856. Their nonuniform partial theorem and sum-mixing technique are directly credited.
- S. Sun, Y. Yang, J. Zeng, *Asymptotic Uniformity of Permanents of Random Matrices over Finite Fields of Odd Characteristic*, arXiv:2608.06391v2, Lemmas 2.1–2.2, 3.1–3.2, Theorem 1.2 and Corollary 1.3, https://arxiv.org/abs/2608.06391v2. Their exact uniform law, algebraic encoding, quadratic collision and quotient recurrence are prior.
- [C] Blake Stone, *Permanent universality for nonuniform independent entries over odd finite fields*, 31 December 2026, companion manuscript. Full ambient additive-gap result, heavy class recurrence, rectangular vanishing and last-two-row rank reduction are directly used. The fresh extension is the additive heavy span Σ H v (with the restricted-quadratic/quotient dichotomy), and the product-span trace duality and whole-variable Fourier rank argument for the proper-support square permanent.

Current and historical targeted searches located the two original primary papers and the exact 2026 uniform theorem, not the proper additive support/product-span sufficient condition. The source's discussion of weaker nondegeneracy in extension fields makes this a distinct relevant regime; it does not imply that these particular conditions were formulated as a conjecture there. No first claim is made for elementary finite-field Fourier inversion, trace duality, or concentration of sums separately.
