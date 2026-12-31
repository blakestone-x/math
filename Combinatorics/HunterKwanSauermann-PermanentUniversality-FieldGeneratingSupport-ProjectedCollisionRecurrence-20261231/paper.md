# Permanent universality for field-generating support differences: a projected collision recurrence

Blake Stone — mathematical research note, 31 December 2026

## Abstract

We prove finite-field permanent universality under a field-generation condition on the support of the independent entries, including proper additive support subspaces of arbitrary dimension. For a fixed odd finite field F, a fixed nonzero additive subspace H and a uniform Fourier gap internal to H, the permanent of an n×n matrix of independent entries supported on possibly different H-cosets converges to uniform on F at a polynomial rate whenever H is not contained in any scalar multiple of a proper subfield. For a fixed iid law this includes every support not contained in an affine image of a proper subfield. Unlike the previous product-span result, we do not require the two-fold products HH to span F. The new argument is a collision recurrence in the square-zero algebra over the prime field, after applying an arbitrary coefficientwise linear functional of the extension field. Its initial nonvanishing uses a fixed number of rows and independent disjoint blocks, and its recurrence uses Fourier tests on whole variables to accommodate all their internally correlated additive coordinates. The original partial nonuniform results of Hunter–Kwan–Sauermann and the uniform-entry collision proof of Sun–Yang–Zeng are credited. We make no claim of necessity in the entire class of varying affine cosets.

## 1. Model and result

Let F=F_q, q=p^f, with p an odd prime. Fix a nonzero F_p-subspace H of F and 0<δ≤1. A law μ is admissible if it is supported in some coset a+H, and for each nontrivial additive character χ of H,
  |E_μ χ(X−a)| ≤ 1−δ.                                              (1)
The coset a+H may depend on the position of the entry and on the matrix size. The choice of a within the coset affects only a phase. All entries are independent but not necessarily identical. For a single fixed law with support differences spanning H over F_p, such a δ>0 exists (equality in the averaged unit-phase triangle inequality occurs only when the character is constant on the support). We require independence of whole field-valued variables, not independence of their internal coordinates.

For any h_0∈H nonzero, H'=h_0^{-1}H contains 1. Assume H' generates F as a field over F_p. The condition does not depend on which nonzero h_0 is chosen: failure is equivalent to H⊂bE for some nonzero b∈F and proper subfield E⊊F. Indeed if H⊂bE then H/h_0⊂E; conversely if H/h_0 generates a proper subfield E then H⊂h_0E. In particular, when H is the additive span of support differences of a fixed law, this condition is equivalent to the original support not being contained in an affine image a+bE of a proper subfield (where b≠0).

**Theorem 1.** Under this field-generation condition there exist constants C,c>0 depending only on F,H,δ such that, for every n and any n×n matrix A with mutually independent admissible entries,
  d_TV(L(per(A)),U_F) ≤ C n^{-c}.                                 (2)
Thus for every fixed iid law over an odd finite field with the stated support condition, the permanent distribution converges to uniform. This is uniform over the class of position-dependent laws satisfying (1) in a common H. No ambient additive Fourier gap is needed when H is proper.

We will prove the following projected-minor version. Choose the normalization 1∈H (by dividing every entry by h_0; this changes the permanent by a nonzero scalar h_0^{-n}, which preserves distance to uniform). Fix any nonzero F_p-linear functional ℓ:F→F_p. There is a fixed L≥1, depending only on H and F, such that for every rectangle of n−k rows and n columns with admissible independent entries, 1≤k≤n−L,
  P(ℓ(per(B))=0 for every maximal square submatrix B) ≤ C n^{-c}.    (3)
The constants are uniform also over the finitely many nonzero ℓ. This is stronger than ordinary maximal-minor nonvanishing in this regime. It ensures sufficiently many nontrivial trace projections of permanental minors for the final row mixing, even when products of only two elements of H do not span F.

The source is Z. Hunter, M. Kwan and L. Sauermann, *Permanents of random matrices over finite fields*, arXiv:2603.15856v1, §1.1, Theorem 1.4 and its following Remark. They prove partial bounds for arbitrary nonconstant prime-field laws and mention extension-field nondegeneracy difficulty. S. Sun, Y. Yang and J. Zeng, *Asymptotic Uniformity of Permanents of Random Matrices over Finite Fields of Odd Characteristic*, arXiv:2608.06391v2, prove the uniform-entry conjecture via a square-zero algebra collision recurrence (Lemma 3.1–3.2). Two companion manuscripts [C1,C2] extend this to full ambient additive gap and then some proper additive support cases; [C2] proves ordinary rectangular nonvanishing for arbitrary H and full uniformity when HH spans F. This paper extends the full-distribution conclusion to any field-generating normalized H and provides projected-minor nonvanishing. It does not interpret the source's weaker determinant hypothesis beyond the explicit affine-image support condition above.

## 2. Field generation and initial projected nonvanishing

By the scaling argument of §1, throughout the proof take 1∈H. For t≥1 let
  V_t=span_{F_p}{h_1⋯h_t : h_i∈H}.
Since 1∈H, the spaces V_t increase and their union is the F_p-subalgebra of F generated by H. It is a finite integral domain, hence a field (multiplication by any nonzero element of a finite domain is injective, thus surjective). By hypothesis that union equals F. Therefore choose a finite L with V_L=F. For instance the increasing finite-dimensional chain must reach F once it stops changing: if V_t=V_{t+1}, then multiplication by every h∈H preserves V_t, so all subsequent V's coincide and it is the generated field. This gives an L≤f, though no sharp bound on L is needed.

For a fixed nonzero linear functional ℓ:F→F_p, suppose C is an L×L random matrix with independent entries satisfying (1), on arbitrary H-cosets. We claim that
  P(ℓ(per(C))≠0) ≥ ε_0 >0                                           (4)
with a constant independent of the individual laws. To see first that the probability is strictly positive for each such ensemble, note that the support differences of every entry span H, by (1) and the elementary characterization in §1. For the diagonal entries, let their respective support-difference sets be D_1,...,D_L. Their generated individual subspaces are H. By F_p-multilinearity of multiplication, the F_p-linear span of the products d_1⋯d_L, d_i∈D_i, equals V_L=F. Because ℓ is nonzero, choose differences d_i=u_i−v_i of actual diagonal support points with ℓ(∏d_i)≠0. Keep every off-diagonal entry at any single support point. Apply the mixed finite difference in all diagonal entries, selecting u_i or v_i in each coordinate, to the scalar polynomial ℓ(per(C)). Each permanent term other than the identity permutation omits at least one diagonal entry, so its mixed difference is zero. The identity term contributes exactly ℓ(∏d_i)≠0. The finite difference is a signed sum of the values on the 2^L choices from the actual support. It cannot be nonzero if all those values vanish. Thus some actual matrix of positive product probability has nonzero projected permanent.

This strict positivity is uniform. The collection of all admissible laws on F is compact: for each coset, the allowed laws form a closed subset of its finite probability simplex by the finitely many closed inequalities (1), and there are finitely many cosets. The product of L² such sets is compact. The probability in (4) is a continuous polynomial of those finitely many mass variables, strictly positive everywhere by the preceding argument, so has a positive minimum. There are only finitely many nonzero ℓ, and we take their minimum as well. This proves (4) uniformly.

Now expose the first L rows of a rectangle with n columns. Separate them into floor(n/L) disjoint L-column blocks, ignoring leftover columns. The projected permanents of the corresponding L×L submatrices are independent because they use disjoint entries. Applying (4) gives
  P(all initial L-minors have zero projection) ≤(1−ε_0)^{floor(n/L)}
                                             ≤ C_0 e^{-c_0 n}.    (5)
For n<L these blocks are not used; all subsequent claims concern at least L rows and n≥L+1.

## 3. Square-zero algebra and a scalar-image Fourier bound

Recall from Sun–Yang–Zeng the graded algebra R_n(F)=F[x_1,...,x_n]/(x_i²). Its square-free monomials x_S form a basis; products of row forms L_j=Σ_i a_{ji}x_i have coefficients equal to maximal permanental minors:
  G_m=L_1⋯L_m=Σ_{|S|=m} per(A_{[:,S]})x_S.
Use also R_n(F_p) with the same presentation. For every homogeneous element G∈R_n(F), let g=ℓ(G)∈R_n(F_p) denote coefficientwise application. This projection is F_p-linear; it is not generally multiplicative. We will use only its commutation with multiplication by scalar-coefficient polynomials in R_n(F_p), and with quotient substitutions x_i→±x_j having prime-field coefficients. In particular, for u∈(R_n(F_p))_1,
  ℓ(u G)=u g.                                                      (6)

Fix a realization G of degree d with g≠0. Define
  V=image[u↦u g : (R_n(F_p))_1→(R_n(F_p))_{d+1}],
  v_i=x_i g∈V,  s=dim_{F_p} V.
The vectors v_i span V. Pick an F_p-linear projection P onto V from the entire degree-(d+1) target, identity on V, using any extension of a basis. Condition on G only. For an independent admissible row with variables X_i, the event ℓ((Σ_i X_i x_i)G)=0 implies
  Σ_i P ℓ(X_i x_i G)=0 in V.                                        (7)
Each summand is an F_p-linear map of the whole variable X_i into V. In the direction 1∈H its value is Pℓ(x_iG)=v_i. Therefore, for a dual linear functional t∈V^*, the additive character of H induced by the i-th summand is nontrivial whenever t(v_i)≠0. To be precise, write X_i=a_i+Z_i with Z_i∈H; the shift multiplies its expectation by a unit phase and the character on Z_i is nontrivial if its linear form takes nonzero value at 1. By independence and Fourier inversion on V, the conditional probability in (7), and hence the original projected zero probability, has upper bound
  P(ℓ((Σ_i X_i x_i)G)=0|G)
     ≤ p^{-s} Σ_{t∈V^*} ∏_{i:t(v_i)≠0}(1−δ).                     (8)
For δ=1 the usual convention 0^0=1 applies to the empty product. The bound concerns only independent whole variables, never conditioning on their other internal H-coordinates.

Put α_p=[1+(p−1)(1−δ)]/p<1. Choose s indices whose vectors v_i form a basis of V. The evaluation map t→(t(v_i)) over those indices is bijective onto F_p^s. Dropping the other factors in (8) gives
  P(projected zero in the next multiplication | G) ≤ α_p^s.         (9)
If g of degree d is nonzero, choose S of size d of nonzero coefficient. The vectors x_i g for i∉S are independent, from their coefficients at x_{S∪{i}}. Thus s≥n−d. This is the scalar-image counterpart of the ordinary multiplication rank estimate in the earlier papers.

Define Γ_ℓ(n,k) as the supremum of P(ℓ(G_{n−k})=0) among all allowed independent rectangular entries. For now use only n−k≥L. Equation (5) bounds failure of the initial projected product by C_0 e^{-c_0 n}. On its nonzero event we can bound the conditional probability of the first subsequent vanishing at each next row by (9), with d its previous degree. A projected zero is not asserted to persist after further multiplication, because ℓ is not multiplicative; this does not affect the bound. If the *final* projection is zero and the initial one nonzero, a first projected vanishing occurred at some step. Union bound over first vanishings gives
  Γ_ℓ(n,k) ≤ C_0 e^{-c_0 n}+ Σ_{d=L}^{n−k−1} α_p^{n−d}
            ≤ C_0 e^{-c_0 n}+α_p^{k+1}/(1−α_p).                   (10)
This includes the endpoint n−k=L, where there are no subsequent steps. Thus the initial field-generation estimate replaces the empty-product convention used in the ordinary scalar-free recurrence.

## 4. The projected collision recurrence

We prove a uniform recurrence for Γ_ℓ when n−k≥L+1. Expose G=G_{n−k−1}, write g=ℓ(G), and use its scalar vectors v_i as in §3. Define the ordered collision density
  D=n^{-2}Σ_{i,j}1{v_i=v_j}.                                        (11)
When g=0, V={0} and D=1. We show constants a<1, C_1,η>0 depending only on p,δ such that, for every such realization G,
  P(ℓ(LG)=0 | G)≤ aD+(1−a)1{g=0}+C_1 n^{-η},                      (12)
where L denotes the last row form (distinct from the integer L in §2 when used as a form). For g=0 the bound is trivial. Suppose g≠0.

Now g has degree n−k−1, so s≥k+1≥2. Choose S of size n−k−1 with coefficient c_S≠0 in g and two different indices a,b outside S. The scalar vectors v_i satisfy a common nonzero homogeneous quadratic form Q on V. Indeed identify V with the quotient of (R_n(F_p))_1 by the multiplication kernel of g, and send a class of u to the coefficient of x_{S∪{a,b}} in u²g. This is well defined since replacing u by u+w with wg=0 leaves u²g unchanged. It is zero at each v_i because x_i²=0; its value at v_a+v_b is 2c_S≠0. The characteristic p is odd. Hence the number of zeros is at most 2p^{s−1} by the elementary degree-two zero bound over F_p. This quadratic concerns the projected product g in its own prime-field algebra, so no unproved multiplicativity of ℓ is used.

If s>(log n)/(2 log p), (9) bounds the conditional probability by O(n^{-η_0}), where η_0=−log α_p/(2 log p)>0. Assume s≤(log n)/(2 log p). Let M=ceil(C_2 log(n+1)) large enough so that (1−δ)^M=O(n^{-3}) (if δ=1 this is immediate). Call a scalar vector class v heavy if its multiplicity among v_1,...,v_n is at least M. There are at most p^s≤√n classes, so their total proportion m_h obeys
  m_h≥1−M/√n=1−o(1).                                                (13)
Let W be the F_p-span of the heavy scalar vectors in V, and r=dim W≤s. The number h of distinct heavy classes satisfies h≤p^r, and Cauchy–Schwarz on their multiplicities gives D≥m_h²/h. If r=s the quadratic zero bound gives the stronger h≤2p^{s−1}.

We bound the Fourier sum (8) by separating its dual functionals t. If t does not annihilate W, there is at least one heavy scalar vector v with t(v)≠0; every index in that class contributes a factor ≤1−δ, at least M factors altogether. Thus the total contribution of all such t to the normalized sum is at most (1−δ)^M, regardless of their number.

If t annihilates W, choose s−r vectors among the v_i whose images form a basis of V/W; such a choice exists since all v_i span V. They lie outside the heavy span unless the quotient is zero. The evaluation map from W^⊥ to F_p^{s−r} on these vectors is bijective. Dropping all the other factors from (8) for this part of the sum gives the upper bound
  p^{-s} Σ_{z∈F_p^{s−r}} (1−δ)^{|{j:z_j≠0}|}
   = p^{-r} α_p^{s−r}.
Combining both parts, exactly
  P(projected zero|G) ≤ p^{-r}α_p^{s−r}+(1−δ)^M.                  (14)
For r=0 this also follows from the full-rank estimate; for r=s it includes the t=0 contribution p^{-s}.

If r=s, D≥m_h²/(2p^{s−1}) implies p^{-s}≤(2/p)m_h^{-2}D. If r<s, D≥m_h²/p^r implies p^{-r}α_p^{s−r}≤α_p m_h^{-2}D. Therefore with a_0=max(2/p,α_p)<1 and any fixed a strictly between a_0 and 1, (13) gives a_0 m_h^{-2}≤a for all sufficiently large n. Equations (14) and (9), and the trivial zero-g case, prove (12) for η=min(η_0,1), adjusting the error constant for the finitely many smaller n. This proof is a Fourier version of the heavy-class bound: the other H-components of distinct variables in the same scalar class need not coincide. Detection of their common scalar direction 1 is enough, and no grouping of those components or spurious independence is assumed.

We next estimate collision probabilities using the projected, prime-field square-zero identity. For i≠j, equality v_i=v_j is exactly (x_i−x_j)g=0 in R_n(F_p). The identity
  Ann(x_i−x_j)=(x_i+x_j)R_n(F_p),
  R_n(F_p)/(x_i+x_j)R_n(F_p)≅R_{n−1}(F_p)
shows this is equivalent to the image of g under the quotient substitution π: x_j→−x_i being zero. The identity is the same elementary expansion used by Sun–Yang–Zeng: write A+x_iB+x_jC+x_ix_jE; the annihilator condition forces A=0,B=C, equivalent to divisibility by x_i+x_j. Because π has coefficients in F_p, it commutes with coefficientwise ℓ: π(g)=ℓ(π(G)). In the field-F algebra, π(G) is the product of the exposed n−k−1 rows in n−1 columns obtained by replacing the two entries by their difference. The merged entry stays admissible by multiplication of internal character expectations, and independence is preserved as the difference uses disjoint original variables. Hence
  P(v_i=v_j)≤Γ_ℓ(n−1,k),   E D≤1/n+Γ_ℓ(n−1,k).                   (15)
Here the new rectangle has row count n−1−k=n−k−1≥L; thus it falls within the range of the stated Γ_ℓ estimates. The zero-g probability is at most Γ_ℓ(n,k+1), also with n−k−1≥L. Taking expectation of (12), then suprema, gives
  Γ_ℓ(n,k)≤aΓ_ℓ(n−1,k)+(1−a)Γ_ℓ(n,k+1)+C_3 n^{-η},             (16)
valid whenever n−k≥L+1 and k≥1. Constants are uniform over ℓ and all entry laws, and η can be reduced to absorb 1/n.

## 5. Iteration to the projected-minor theorem

Use (10) as an initial bound for every rectangle with n−k≥L and the recurrence (16) for larger row count. For t=floor(log(n+1)) and sufficiently large n, t≤n/2. If n−k≥L+t, apply (16) for t steps, choosing the n−1 branch with probability a or the k+1 branch with probability 1−a at each step. The row count drops by exactly one at each step, so all intermediate applications are valid and the terminal row count is at least L. All first indices are at least n−t. The sum of errors is at most C_3 t(n−t)^{-η}. The terminal pair has k increased by a binomial(t,1−a) random variable; apply (10) to it and use
  E α_p^{Bin(t,1−a)}=(a+(1−a)α_p)^t.
This yields
  Γ_ℓ(n,k)≤ C_3 t(n−t)^{-η}+C_0 e^{-c_0(n−t)}
             + α_p^{k+1}(a+(1−a)α_p)^t/(1−α_p).                  (17)
If instead L≤n−k<L+t, use (10) directly, since then k>n−L−t and its geometric term is exponentially small in n up to a polynomial factor. Together these cover every k in the claimed domain. Because a+(1−a)α_p<1, (17) is O(n^{-c}) for some c>0 (absorb the logarithmic factor into a smaller power) uniformly in k and ℓ. This proves (3). No need to define a recurrence below L rows or assume that a projected empty product is nonzero.

## 6. Uniform distribution via two final rows

For completeness we prove the last two-row argument directly with the *projected* rank, not the field-F rank. Expose the first n−2 rows and G of degree n−2, and write its symmetric matrix M over F with M_{ii}=0 and M_{ij}=[x_[n]∖{i,j}]G for i≠j. For the final two rows X,Y we have exactly
  per(A)=X^T M Y.                                                  (18)
Fix any nontrivial additive character χ of F, written χ(z)=exp(2πi ℓ(z)/p) with a nonzero F_p-linear functional ℓ. Such representation follows by taking an F_p basis of the additive group and encoding each character by its p-th root phases. Let N=ℓ(M), coefficientwise entry matrix over F_p. This is the multiplication matrix by projected g=ℓ(G), from degree one over F_p to degree n−1, in the bases x_i and x_[n]∖{j}. In particular rank_{F_p}N equals dimension s of the scalar image in §3. For this exposed degree, (15) uses k=1 and Γ_ℓ(n−1,1). The row count n−2≥L for large n. By the projected-minor estimate already proved,
  E D ≤1/n+Γ_ℓ(n−1,1)≤ C n^{-c'}
for some c'>0. Since D≥p^{-s} by Cauchy–Schwarz on all scalar coordinate classes, for R=floor((c'/(2 log p)) log n),
  P(s<R)≤p^R E D = O(n^{-c'/2}).                                   (19)

Condition on G with s≥R, and choose R independent rows I of N by a deterministic rule. Consider the vector of field-prime output coordinates
  T_i(X)=ℓ((M X)_i),  i∈I.
The coefficient map on whole H-valued deviations in coordinate X_j evaluates at 1∈H to N_{ij}. As in §3, Fourier inversion on any subset J⊂I of l scalar outputs, using l independent pivot columns of N[J,*], gives a uniform atom bound α_p^l: the dual evaluation on these pivots runs bijectively over F_p^l, and nonzero evaluation at 1 detects a nontrivial internal character. This is exactly the whole-variable Fourier estimate (8)–(9) and does not require conditioning other H-components. Therefore the probability that T_I has at most floor(εR) nonzero coordinates is bounded by
  binom(R,floor(εR)) α_p^{R−floor(εR)} ≤ exp(−c_4 R)
for sufficiently small fixed ε>0, using the binary entropy inequality h(ε)+(1−ε)log α_p<0 as in the preceding papers. The union bound selects R−floor(εR) zero coordinates, a subset of independent rows, and the bound is uniform in G.

Outside this exceptional event and (19), at least floor(εR)+1 coefficients (MX)_i have ℓ((MX)_i)≠0. For each such coefficient c_i, the character z↦χ(c_i z) on H is nontrivial, since evaluating at 1 gives a nontrivial p-th root. Conditional on G,X, the expectation over the independent final row Y in (18) is a product of character expectations. Thus its modulus is at most (1−δ)^{floor(εR)+1} on the good event, and at most one always. Averaging yields
  |E χ(per(A))|≤O(n^{-c'/2})+exp(−c_4 R)+(1−δ)^{floor(εR)+1}
                =O(n^{-c_5})
for some c_5>0, since R is order log n. When δ=1 its final term is zero. Constants are uniform over the finitely many nontrivial ℓ by §2 and the rest of the proof. Fourier inversion on F bounds the TV distance from uniform by half the sum of these nontrivial character absolute values, proving (2) in the normalized model 1∈H.

Finally for general H divide every entry of A by a fixed nonzero h_0∈H. The resulting model is supported on cosets of H/h_0 with the same internal gap under the additive isomorphism, and this subspace generates F by assumption. Its permanent is h_0^{-n}per(A), and this nonzero scalar multiplication preserves the uniform law and TV distance exactly, even though the scalar depends on n. Hence (2) holds in the stated generality.

## 7. Scope and attribution

The sufficient field-generation condition includes H·H=F from [C2], and more generally any normalized H whose successive product spans reach F. It includes every fixed nonconstant law on a prime field, and every fixed law over an extension field whose support is not contained in an affine image a+bE of a proper subfield. This is a natural strong sufficient-condition result in the direction of the extension-field difficulty in Hunter–Kwan–Sauermann; we do not claim necessity for arbitrary shifted or heterogeneous laws. A law supported on a scalar multiple of a proper subfield with zero shift provides a counterexample to universal full-field uniformity without restrictions, since the permanent remains in a scaled proper subfield. Other shifted cases are not classified. Fields, H and internal gap are fixed; no sharp diminishing-gap or sparse threshold result is asserted. Characteristic two is excluded.

References:
- Z. Hunter, M. Kwan, L. Sauermann, *Permanents of random matrices over finite fields*, arXiv:2603.15856v1, §1.1, Theorem 1.4 and its subsequent Remark, §§2–3, https://arxiv.org/abs/2603.15856. Their nonconstant prime-field partial bounds and discussion of the difficulty for general extension-field laws are credited, together with the use of sums of many independent variables to obtain mixing.
- S. Sun, Y. Yang, J. Zeng, *Asymptotic Uniformity of Permanents of Random Matrices over Finite Fields of Odd Characteristic*, arXiv:2608.06391v2, Theorem 1.2, Corollary 1.3, Lemmas 2.1–2.2 and 3.1–3.2, https://arxiv.org/abs/2608.06391v2. Their uniform-entry theorem, square-zero encoding, quadratic and collision recurrence constitute the direct algebraic antecedents.
- [C1] Blake Stone, *Permanent universality for nonuniform independent entries over odd finite fields*, 31 December 2026. Full ambient additive Fourier gap, heavy-class conditional recurrence and last-two-row argument.
- [C2] Blake Stone, *Permanental nonvanishing and universality for entries supported on proper additive subspaces*, 31 December 2026. Additive heavy span, proper-support rectangular nonvanishing, whole-variable Fourier rank bound, and square uniformity when H·H=F.

The distinctive new mechanism here is monitoring a projected scalar product ℓ(G), with a short field-generation bootstrap, a prime-field collision recurrence and whole-variable Fourier heavy-class estimate for that projected product. Targeted exact own-repository and public proof ledgers before the parent work had no matching source; direct current and historical searches locate the uniform-entry theorem and the original nonuniform partial theorem but no field-generation projected recurrence. The algebraic collision identity and classical Fourier estimates are explicitly credited and are not asserted to be new.

Latest direct prior: M. M. Khodabandeh and I. Shinkar, *Exponential Equidistribution of the Permanent in Odd Characteristic*, arXiv:2612.20484v1, 13 December 2026 (manuscript dated 15 December), https://arxiv.org/pdf/2612.20484v1 . Their actual main theorem is for uniformly and independently sampled entries on the entire odd finite field and gives the stronger uniform-entry exponential zero-probability error C(1/√q+1/(2q))^n above 1/q. It does not classify nonuniform laws or proper affine support cosets. The uniform-entry rate in the present work is therefore not the strongest known; our scope is the nonuniform distribution theorem. The actual current Sun–Yang–Zeng v2 (August 17 manuscript) likewise treats only uniform entries. Exact recent and historical searches for nonuniform permanent laws, affine/subfield support, and these source IDs found this uniform-only advance and the original partial nonuniform results, not the stated nonuniform scope.