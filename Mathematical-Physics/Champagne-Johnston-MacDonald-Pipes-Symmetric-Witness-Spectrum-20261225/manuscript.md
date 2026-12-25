# Sharp negative eigenvalue counts for compressed partial transposes: rank-one theorem and symmetric-supported witnesses

Candidate mathematical manuscript, 25 December 2026. Independent mathematical audit and priority review required. No external verification or first-priority claim.

## 1. Original questions and results

Champagne, Johnston, MacDonald and Pipes, *Spectral properties of symmetric quantum states and symmetric entanglement witnesses*, Linear Algebra Appl. 649 (2022), 273–300, DOI 10.1016/j.laa.2022.05.004, arXiv:2108.10405v1, study symmetric entanglement witnesses. Let `F` be the tensor swap on `C^d ⊗ C^d`, and let `P=(I+F)/2` project orthogonally onto the symmetric subspace `S=Sym²(C^d)`. Partial transpose Γ is taken in the second tensor factor in the standard basis. For a positive semidefinite matrix X on the full tensor space, write

```
W(X) = (P X^Γ P)|_S .
```

This is a symmetric entanglement witness in the paper's terminology: its quadratic form is nonnegative on z⊗z for every z. An additional decomposability requirement in their Definition 1 is that X be supported on S, i.e. PXP=X (they also allow a positive term Y supported on S). Throughout, negative eigenvalues mean strictly negative ones, counted with multiplicity; n_-(W) denotes their number.

The original paper's Corollary 1 computes the maximal negative-eigenvalue count for W(vv*) when v is a real symmetric vector as floor(d²/4). It then relaxes the reality and symmetry conditions. Its Section 3, Figure 1 and accompanying text give numerical lower bounds 1,3,5,8,12,16,21,26,30,37,... for d=2,3,..., coinciding with floor(d²/3) through d=8 and below that candidate bound thereafter, both for arbitrary complex v and for either one of the two relaxed classes v real, or v complex symmetric. No exact upper matching these lower bounds is proved there. Separately their Theorem 6 shows that a general X≥0 can attain d(d−1)/2 negative eigenvalues, and Section 6(f) expressly asks whether the same holds with PXP=X. Their examples up to d≈12 and d=4 displayed matrix motivate this question.

**Theorem 1 (full rank-one extremum).** For every d≥1 and every v∈C^d ⊗ C^d,

```
n_-(W(vv*)) ≤ floor(d²/3).
```

Equality can be attained by complex symmetric v. It can also be attained by real v, not necessarily symmetric. Both constructions can use matrices with rational real and imaginary entries before optional normalization. Consequently the same sharp maximum applies to each of the three classes (arbitrary complex, complex symmetric, and arbitrary real) investigated numerically in Figure 1. In contrast the real symmetric class retains the prior floor(d²/4) bound.

**Theorem 2 (answer to Section 6(f)).** For each d≥2 there is X≥0 supported on S for which

```
spec W(X) = { (d−1)/d, multiplicity d ;
              −1/d, multiplicity d(d−1)/2 }.
```

One can take X real rational, rank d−1. Alternatively, X may be chosen complex Hermitian of rank ceil((d−1)/2), with exactly the same compressed spectrum. Thus the known universal maximum d(d−1)/2 is attained even with genuine symmetric-support decomposability (Y=0). Dimension d=1 is trivial. This is an upper bound on sufficient factor rank, not a claim of minimal factor rank for attaining maximal negativity.

## 2. Rank one as two Hermitian tensor squares

Write v=Σ_{a,b} V_{ab} e_a⊗e_b for its coefficient matrix V. There is no symmetry or reality assumption on V in the following calculation. In row and column indices (a,b),(c,d), entry of (vv*)^Γ is V_{ad} \overline{V_{cb}}. The same entry of (V⊗V*)F is V_{ad}(V*)_{bc}=V_{ad}\overline{V_{cb}}. Therefore

```
(vv*)^Γ = (V⊗V*)F .
```

On S, F acts as the identity. Also F(V⊗V*)F=V*⊗V. Since PF=FP=P, compression of V⊗V* equals compression of its tensor-factor reverse, and

```
W(vv*) = P (V⊗V* + V*⊗V) P / 2 |_S .
```

Define Hermitian matrices A=(V+V*)/2 and B=(V−V*)/(2i), so V=A+iB and the average tensor product reduces to A⊗A+B⊗B. Both squares commute with F and preserve S. We thus need precisely the following linear algebra statement, which is stronger in its clarity of scope than a restriction to symmetric v:

**Lemma 3.** For all Hermitian d×d matrices A,B,

```
n_-((A⊗A+B⊗B)|_Sym²) ≤ floor(d²/3).
```

Importantly, A,B need not commute, be positive semidefinite, or possess common eigenvectors in the usual Euclidean inner product.

## 3. A generic indefinite Hermitian pencil

We prove Lemma 3 first for A invertible and T=A^{-1}B having simple complex spectrum. These pairs are dense among Hermitian pairs. Indeed det A and the discriminant of det(B−zA), viewed as polynomials in real independent coordinates of Hermitian A,B, are not identically zero (take A=I, B real diagonal distinct). Their product's nonzero set is dense. All arguments below may therefore rely on these two generic conditions and then pass to a limit via the lower semicontinuity of the number of strictly negative eigenvalues: a negative-definite subspace for a limiting Hermitian form remains negative-definite for nearby matrices with sufficiently small operator norm perturbation.

Let E be an invertible matrix of right eigenvectors of T over C and let D=diag(λ_1,...,λ_d) with TE=ED. Since A,B Hermitian,

```
T* A = B = A T .
```

Set C=E*AE. It is Hermitian and invertible. From the identity above,

```
D* C = C D,
C_{ij} (\bar λ_i − λ_j) = 0 .
```

Thus a nonzero entry in row i can occur only at an index j with λ_j=bar λ_i. Because C is invertible, such an index exists for every i; simplicity makes it unique. Define σ(i)=j. It is an involution. It fixes precisely the real eigenvalues and exchanges members of each nonreal conjugate pair. In particular C is a Hermitian weighted permutation matrix, with only nonzero C_{σ(i),i} in column i. Denote this entry a_i, so a_{σ(i)}=bar a_i and all a_i are nonzero. For each fixed index i, a_i is real. The transformed B is

```
E*BE = C D .
```

The invertible map E⊗E commutes with F and restricts to an invertible map on S. Congruence of the form A⊗A+B⊗B by it preserves the negative inertia, and the congruent operator is

```
M = (C⊗C + (CD)⊗(CD))|_S .
```

No unitary diagonalization of T or Euclidean orthogonality of E is asserted. This is Hermitian congruence, not similarity; the indefinite metric is essential.

Use the orthonormal symmetric basis indexed by unordered pairs {i,j} allowing i=j: b_{ii}=e_i⊗e_i and b_{ij}=(e_i⊗e_j+e_j⊗e_i)/sqrt(2) for i<j. Directly,

```
M b_{ij} = a_i a_j (1+λ_i λ_j) b_{σ(i),σ(j)}
```

where unordered notation allows either ordering. There is no normalization factor lost: different indices remain different after σ, and coincident ones remain coincident. The Hermitian matrix M therefore splits into disjoint blocks indexed by the orbits of the induced involution on unordered pairs.

An orbit of length two gives the 2×2 Hermitian block with zero diagonal and off-diagonal entries z,bar z. Its eigenvalues are ±|z|. It contributes at most one strictly negative eigenvalue, even if z=0.

The fixed unordered pairs have two types:

* If i,j both fixed by σ, the coefficient is the real number a_i a_j (1+λ_i λ_j). For i=j it is positive. For distinct i,j it is the dot product of the two nonzero real plane vectors u_i=(a_i,a_i λ_i) and u_j=(a_j,a_j λ_j).
* If i,j are the two members of one nonreal conjugate pair, the coefficient is |a_i|²(1+|λ_i|²)>0.

There are no other fixed pairs: σ fixes a singleton i precisely when its eigenvalue is real; a two-element multiset fixed under σ either consists entirely of fixed indices or exactly contains both members of one two-cycle.

Let f=#fixed indices, r=#nonreal conjugate pairs. Then d=f+2r. In the second type there are r fixed pairs, while fixed pairs of first type number f(f+1)/2. So the number of length-two orbits is exactly

```
( d(d+1)/2 − f(f+1)/2 − r ) / 2 = rf+r².
```

All possible further negative eigenvalues correspond to strictly negative Euclidean dot products among the f plane vectors. Form a graph on these vectors with edges at negative dot products. It has no 4-clique: after normalizing four nonzero vectors and arranging their directions cyclically around the circle, each successive angular gap would have to be >π/2 by pairwise negative dot products, yet four gaps sum to 2π. Directions coinciding are not adjacent. Thus by Turán's theorem for K4-free graphs the number of negative dot products is at most floor(f²/3), attained for the balanced complete tripartite graph. This application includes f=0,1,2. We obtain

```
n_-(M) ≤ rf+r² + floor(f²/3)
       ≤ floor( (f+2r)² / 3 )
       = floor(d²/3).
```

For the second inequality, the difference between (f+2r)²/3 and rf+r²+f²/3 is (rf+r²)/3≥0, and the left integer bound can be floored. This establishes the generic case; the density/semicontinuity argument above proves Lemma 3 for arbitrary A,B, including singular pencils, repeated eigenvalues, and nonsemisimple pencils.

## 4. Exact attainability in both relaxed rank-one classes

For complex symmetric v choose diagonal V with its d diagonal entries divided into three groups of sizes as balanced as possible. Use values 1,−1+2i,−1−2i in the three groups. Then real symmetric diagonal A and B have (A_ii,B_ii) equal to (1,0),(−1,2),(−1,−2). Dot products within each group are positive, between distinct groups are strictly negative. Thus W(vv*) is diagonal on the symmetric basis and has exactly the number of cross-group unordered pairs, namely floor(d²/3), negative eigenvalues. Entries of V have integer real and imaginary parts. This proves attainment in complex symmetric and arbitrary complex classes.

To attain the bound for real V, choose balanced group sizes (a,b,b) with d=a+2b: if d=3k use a=b=k; if d=3k+1 use a=k+1,b=k; if d=3k+2 use a=k,b=k+1. All are nonnegative integers. Let

```
V = I_a ⊕ G ⊕ ... ⊕ G   (b copies),
G = [ −1   2
      −2  −1 ] .
```

This real integer matrix need not be symmetric. Its Hermitian real and imaginary parts are A=I_a ⊕ (−I_2)^⊕b and B=0_a ⊕ ((G−G^T)/(2i))^⊕b. Each B block is Hermitian with eigenvalues ±2. A and B commute and can be simultaneously unitarily diagonalized by independent 2×2 unitary diagonalizations of B. The paired eigenvalue vectors (A_ii,B_ii) after this diagonalization are exactly (1,0), (−1,2), (−1,−2) with multiplicities (a,b,b). Unitary U⊗U preserves S, and the same dot-product argument yields floor(d²/3) negative eigenvalues. d=1,2 are covered (allow empty groups). Normalizing v to norm one if desired merely multiplies W by a positive scalar, preserving inertia.

The case real symmetric V has B=0, so A real symmetric diagonalization yields scalar products with opposite signs negative and at most floor(d²/4) such products. This is precisely the already-known Corollary 1, not a new result.

For comparison with the original Figure 1, the exact values for d=2,...,11 are 1,3,5,8,12,16,21,27,33,40 if interpreted literally as floor(d²/3). The source numerical list actually reads 1,3,5,8,12,16,21,26,30,37,...; it is strictly below the sharp bound starting at d=9, illustrating the incompleteness of random search, rather than identical at all dimensions. Our exact diagonal block constructions attain the full bound at every dimension.

## 5. Symmetric-supported positive X attaining the universal witness bound

Define the isometry J:C^d→S by J e_i=e_i⊗e_i. For any Hermitian positive semidefinite d×d matrix G, let X=J G J*. Then X≥0 and PXP=X. Expansion gives

```
X = Σ_{i,j} G_ij |ii><jj|,
X^Γ = Σ_{i,j} G_ij |ij><ji|.
```

Consequently the compressed W(X) has eigenvalues G_ii on e_i⊗e_i, and Re(G_ij) on b_ij for i<j. Indeed X^Γ leaves the two-dimensional span of |ij>,|ji> invariant, with off-diagonal coefficients G_ij and its conjugate; compression onto the symmetric one-dimensional line gives their arithmetic mean. Distinct unordered pairs are uncoupled.

Choose G=I_d−(1/d) 11^T, the orthogonal projector onto the real sum-zero hyperplane. It is real rational PSD of rank d−1. Its diagonal elements are (d−1)/d, its off-diagonal elements −1/d. The resulting X has exactly the stated spectrum in Theorem 2 and meets the original support requirement. This produces the maximum permitted by the general witness bound n_-≤d(d−1)/2 from Lovitz–Johnston (2020), already cited in the source. We do not claim to rederive that universal witness bound.

A smaller sufficient complex rank is possible by exploiting the fact only Re(G) affects the compression. Take a real d×(d−1) matrix R with orthonormal columns spanning the sum-zero hyperplane, so RR^T=I−11^T/d. Pair consecutive columns R_{2j−1},R_{2j} into complex vectors z_j=R_{2j−1}+iR_{2j}; if d−1 is odd, take the final unpaired column as a real vector. Set Z=[z_j], a d×ceil((d−1)/2) matrix, and G=ZZ*. Then G≥0 and Re G=RR^T. Its rank is exactly ceil((d−1)/2), since the paired complex column vectors are linearly independent (apply transpose of R to a putative complex linear relation, then read odd coordinates). Hence X=J G J* retains the spectrum with the claimed smaller rank. This rank need not be the minimum among all constructions; only availability is proved.

For d=1 the maximum negative count is zero; any supported PSD X has it, and the zero projector construction also gives zero.

## 6. Scope, limitations and priority

The original Section 6(f) asks whether Theorem 6 may be strengthened to require X=PXP; Theorem 2 gives a constructive affirmative answer for every d. Its proof does not require the source's suggested alternate strategy of strengthening their Lemma 3 for entire symmetric entangled subspaces. This specific stronger lemma is not asserted. The general upper bound for all symmetric witnesses is prior Lovitz–Johnston, and Theorem 6 without support was already proved in the source. Theorem 1 answers the rank-one numerical maximum problem from Section 3 in the unrestricted vector class as well as both relaxed classes. It does not address the rest of the inverse spectral problem, other Section 6 clauses, or all intermediate-rank exact extrema. We make no new claim for the original real symmetric class.

Direct source checked in arXiv:2108.10405v1, https://arxiv.org/html/2108.10405 and source PDF pp. 7–8, 18–20. Journal DOI verified. The source's definition of decomposability PXP=X and PYP=Y is important; our construction has Y=0. Classical matrix inertia under congruence, elementary generalized Hermitian pencil orthogonality, and Turán's theorem are established ingredients. The rank-one pencil argument and explicit diagonal-supported construction are the contributions being reviewed.

Direct World Research State catalog screened 12447 papers, 12637 versions on December 25, 2026: exact source identifier 2108.10405 returned exactly WRS-P003156-v1 (four spectral tests fail for absolute symmetric PPT, addressing Section 6(d)) and WRS-P011678-v1 (sharp negative eigenvalue bounds for two-fermion witnesses, Section 6(a)). Broad witness terms and full-text Champagne symmetric negative eigenvalues revealed these two adjacent works only in relevant results, not the symmetric compressed rank-one or supported full-rank construction. TruReturing has independent Lean-tagged result for Section 6(c), two-qubit witness spectra, also not the present statements. The symmetric-absolute-PPT-versus-separable question Section 6(e) already has explicit counterexamples arXiv:2411.16461v2, also separate. None of these other clauses is claimed here.

Direct Hexagon 9514 works, exact source identifier and symmetric entanglement witness search both zero. Direct Evidence Press published-release metadata index 454 papers contained no match for Champagne, 2108.10405, symmetric entanglement witness or symmetric quantum states. Internal GitHub blakestone-x/math exact source and author searches zero nontechnical matches; broad witness phrase returns unrelated science counts. Conventional source/author search produced the original paper and TruReturing result above, not an exact rank-one or supported construction prior. These screens are provisional negative evidence, not established publication priority.

## References

* G. Champagne, N. Johnston, M. MacDonald, L. Pipes, Spectral properties of symmetric quantum states and symmetric entanglement witnesses, LAA 649 (2022) 273–300, DOI10.1016/j.laa.2022.05.004, arXiv:2108.10405v1.
* B. Lovitz and N. Johnston, Entangled subspaces and generic local state discrimination with pre-shared entanglement, arXiv:2010.02876, source's Corollary 15 for universal negative-eigenvalue bound.
* P. Turán, On an extremal problem in graph theory (1941), classical all-clique-free graph edge bound.
* R.A. Horn and C.R. Johnson, Matrix Analysis, Cambridge, standard Hermitian inertia and Kronecker identities.
